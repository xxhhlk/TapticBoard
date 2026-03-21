#import <UIKit/UIKit.h>
#import <CoreFoundation/CoreFoundation.h>

static UIImpactFeedbackGenerator *feedbackGenerator = nil;
static NSInteger currentStyle = 3; // default Soft

// 前向声明
static void initFeedbackGenerator(void);

static NSInteger lastLoadedStyle = -1;

static void loadPreferences() {
    // 使用 CFPreferencesCopyAppValue 读取偏好设置，利用系统缓存机制
    CFNumberRef styleNum = (CFNumberRef)CFPreferencesCopyAppValue(
        CFSTR("tapticStyle"),
        CFSTR("com.xxhhlk.tapticboard")
    );
    
    if (styleNum) {
        NSInteger newStyle;
        CFNumberGetValue(styleNum, kCFNumberNSIntegerType, &newStyle);
        CFRelease(styleNum);
        
        // 如果设置发生变化，重置反馈生成器，下次按键时重新初始化
        if (newStyle != lastLoadedStyle) {
            currentStyle = newStyle;
            lastLoadedStyle = newStyle;
            // 释放旧的生成器，下次按键触发时重新初始化
            feedbackGenerator = nil;
        }
    }
}

// CFNotificationCenter 回调函数
static void PreferencesChangedCallback(CFNotificationCenterRef center,
                                        void *observer,
                                        CFNotificationName name,
                                        const void *object,
                                        CFDictionaryRef userInfo) {
    loadPreferences();
}

static void initFeedbackGenerator() {
    if (feedbackGenerator != nil) {
        return;
    }
    
    UIImpactFeedbackStyle feedbackStyle;
    switch (currentStyle) {
        case 0:
            feedbackStyle = UIImpactFeedbackStyleLight;
            break;
        case 1:
            feedbackStyle = UIImpactFeedbackStyleMedium;
            break;
        case 2:
            feedbackStyle = UIImpactFeedbackStyleHeavy;
            break;
        case 3:
            feedbackStyle = UIImpactFeedbackStyleSoft;
            break;
        case 4:
            feedbackStyle = UIImpactFeedbackStyleRigid;
            break;
        default:
            feedbackStyle = UIImpactFeedbackStyleMedium;
            break;
    }
    
    feedbackGenerator = [[UIImpactFeedbackGenerator alloc] initWithStyle:feedbackStyle];
    [feedbackGenerator prepare];
}

// 私有类声明
@interface _UIKeyboardFeedbackGenerator : NSObject
- (void)_playFeedbackForActionType:(long long)arg1 withCustomization:(id)arg2;
@end

%hook _UIKeyboardFeedbackGenerator

- (void)_playFeedbackForActionType:(long long)arg1 withCustomization:(id)arg2 {
    %orig;
    
    if (!feedbackGenerator) {
        initFeedbackGenerator();
    }
    
    [feedbackGenerator impactOccurred];
    [feedbackGenerator prepare];
}

%end

%ctor {
    @autoreleasepool {
        NSString *processName = [[NSProcessInfo processInfo] processName];
        
        // 只过滤明显不相关的系统守护进程
        if ([processName isEqualToString:@"backboardd"] ||
            [processName isEqualToString:@"CommCenter"] ||
            [processName isEqualToString:@"wifid"]) {
            return;
        }
        
        // 只加载偏好设置，不初始化反馈生成器
        loadPreferences();
        
        // 使用 CFNotificationCenter 监听设置变化通知（跨进程，立即生效）
        CFNotificationCenterAddObserver(
            CFNotificationCenterGetDarwinNotifyCenter(),
            NULL,
            PreferencesChangedCallback,
            CFSTR("com.xxhhlk.tapticboard.preferencesChanged"),
            NULL,
            CFNotificationSuspensionBehaviorDeliverImmediately
        );
    }
}
