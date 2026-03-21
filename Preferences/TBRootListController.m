#import "TBRootListController.h"
#import <Preferences/PSSpecifier.h>
#import <UIKit/UIKit.h>
#import <CoreFoundation/CoreFoundation.h>

@implementation TBRootListController

- (NSArray *)specifiers {
    if (!_specifiers) {
        _specifiers = [self loadSpecifiersFromPlistName:@"TapticBoard" target:self];
    }
    return _specifiers;
}

// 当设置值改变时触发触觉反馈预览
- (void)setPreferenceValue:(id)value specifier:(PSSpecifier *)specifier {
    // 触发对应风格的触觉反馈
    if ([specifier.identifier isEqualToString:@"tapticStyle"]) {
        NSInteger styleValue = [value integerValue];
        
        // 先保存值
        [super setPreferenceValue:value specifier:specifier];
        
        // 强制同步 plist 写入，确保其他进程能读取到最新值
        CFPreferencesSynchronize(CFSTR("com.xxhhlk.tapticboard"), kCFPreferencesCurrentUser, kCFPreferencesAnyHost);
        
        // 延迟发送通知，确保文件系统同步完成
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            CFNotificationCenterPostNotification(
                CFNotificationCenterGetDarwinNotifyCenter(),
                CFSTR("com.xxhhlk.tapticboard.preferencesChanged"),
                NULL,
                NULL,
                true
            );
        });
        
        [self previewHapticForStyle:styleValue];
    } else {
        [super setPreferenceValue:value specifier:specifier];
    }
}

- (void)previewHapticForStyle:(NSInteger)style {
    UIImpactFeedbackStyle feedbackStyle;
    switch (style) {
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
    
    UIImpactFeedbackGenerator *generator = [[UIImpactFeedbackGenerator alloc] initWithStyle:feedbackStyle];
    [generator prepare];
    [generator impactOccurred];
}

@end
