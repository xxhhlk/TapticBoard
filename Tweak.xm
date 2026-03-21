#import <UIKit/UIKit.h>
#import <CoreFoundation/CoreFoundation.h>

static UIImpactFeedbackGenerator *feedbackGenerator;
static NSInteger currentStyle = 3; // default Soft

static void loadPreferences() {
    NSDictionary *prefs = [[NSDictionary alloc] initWithContentsOfFile:@"/var/mobile/Library/Preferences/com.xxhhlk.tapticboard.plist"];
    if (prefs) {
        NSNumber *styleNum = prefs[@"tapticStyle"];
        if (styleNum) {
            currentStyle = [styleNum intValue];
        }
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
        loadPreferences();
    }
    
    [feedbackGenerator impactOccurred];
    [feedbackGenerator prepare];
}

%end

%ctor {
    @autoreleasepool {
        // 检查进程名，避免在 SpringBoard 中加载
        NSString *processName = [[NSProcessInfo processInfo] processName];
        if ([processName rangeOfString:@"SpringBoard"].location != NSNotFound) {
            return;
        }
        
        loadPreferences();
        
        // 监听键盘显示通知
        [[NSNotificationCenter defaultCenter] addObserverForName:@"_UIKeyboardWillShowNotification" 
                                                        object:nil 
                                                         queue:[NSOperationQueue mainQueue] 
                                                    usingBlock:^(NSNotification *note) {
            loadPreferences();
        }];
    }
}
