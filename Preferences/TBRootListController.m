#import "TBRootListController.h"
#import <Preferences/PSSpecifier.h>
#import <UIKit/UIKit.h>

@implementation TBRootListController

- (NSArray *)specifiers {
    if (!_specifiers) {
        _specifiers = [self loadSpecifiersFromPlistName:@"TapticBoard" target:self];
    }
    return _specifiers;
}

// 当设置值改变时触发触觉反馈预览
- (void)setPreferenceValue:(id)value specifier:(PSSpecifier *)specifier {
    [super setPreferenceValue:value specifier:specifier];
    
    // 触发对应风格的触觉反馈
    if ([specifier.identifier isEqualToString:@"tapticStyle"]) {
        [self previewHapticForStyle:[value integerValue]];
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
