ARCHS = arm64e arm64
TARGET = iphone:clang:13.7:13.0

include $(THEOS)/makefiles/common.mk

BUNDLE_NAME = TapticBoard
TapticBoard_FILES = TBRootListController.m
TapticBoard_INSTALL_PATH = /Library/PreferenceBundles
TapticBoard_FRAMEWORKS = UIKit Social
TapticBoard_PRIVATE_FRAMEWORKS = Preferences
TapticBoard_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/bundle.mk

internal-stage::
	$(ECHO_NOTHING)mkdir -p $(THEOS_STAGING_DIR)/Library/PreferenceLoader/Preferences$(ECHO_END)
	$(ECHO_NOTHING)cp entry.plist $(THEOS_STAGING_DIR)/Library/PreferenceLoader/Preferences/TapticBoard.plist$(ECHO_END)
	$(ECHO_NOTHING)chmod 644 $(THEOS_STAGING_DIR)/Library/PreferenceLoader/Preferences/TapticBoard.plist$(ECHO_END)
	$(ECHO_NOTHING)cp Info.plist $(THEOS_STAGING_DIR)/Library/PreferenceBundles/TapticBoard.bundle/Info.plist$(ECHO_END)
	$(ECHO_NOTHING)chmod 644 $(THEOS_STAGING_DIR)/Library/PreferenceBundles/TapticBoard.bundle/Info.plist$(ECHO_END)
	$(ECHO_NOTHING)cp TapticBoard.plist $(THEOS_STAGING_DIR)/Library/PreferenceBundles/TapticBoard.bundle/TapticBoard.plist$(ECHO_END)
	$(ECHO_NOTHING)chmod 644 $(THEOS_STAGING_DIR)/Library/PreferenceBundles/TapticBoard.bundle/TapticBoard.plist$(ECHO_END)
	$(ECHO_NOTHING)cp icon@2x.png $(THEOS_STAGING_DIR)/Library/PreferenceBundles/TapticBoard.bundle/icon@2x.png$(ECHO_END)
	$(ECHO_NOTHING)chmod 644 $(THEOS_STAGING_DIR)/Library/PreferenceBundles/TapticBoard.bundle/icon@2x.png$(ECHO_END)
	$(ECHO_NOTHING)cp paypal@2x.png $(THEOS_STAGING_DIR)/Library/PreferenceBundles/TapticBoard.bundle/paypal@2x.png$(ECHO_END)
	$(ECHO_NOTHING)chmod 644 $(THEOS_STAGING_DIR)/Library/PreferenceBundles/TapticBoard.bundle/paypal@2x.png$(ECHO_END)
	$(ECHO_NOTHING)cp twitter@2x.png $(THEOS_STAGING_DIR)/Library/PreferenceBundles/TapticBoard.bundle/twitter@2x.png$(ECHO_END)
	$(ECHO_NOTHING)chmod 644 $(THEOS_STAGING_DIR)/Library/PreferenceBundles/TapticBoard.bundle/twitter@2x.png$(ECHO_END)
