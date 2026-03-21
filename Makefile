ARCHS = arm64e arm64
TARGET = iphone:clang:13.7:13.0
INSTALL_TARGET_PROCESSES = SpringBoard UIKitCore

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = TapticBoard

TapticBoard_FILES = Tweak.xm
TapticBoard_CFLAGS = -fobjc-arc
TapticBoard_FRAMEWORKS = UIKit AudioToolbox
TapticBoard_PRIVATE_FRAMEWORKS = CoreHaptics

SUBPROJECTS += Preferences

include $(THEOS_MAKE_PATH)/tweak.mk
include $(THEOS_MAKE_PATH)/aggregate.mk

internal-stage::
	$(ECHO_NOTHING)chmod 644 $(THEOS_STAGING_DIR)/Library/MobileSubstrate/DynamicLibraries/TapticBoard.plist$(ECHO_END)

after-install::
	install.exec "killall -9 SpringBoard"
