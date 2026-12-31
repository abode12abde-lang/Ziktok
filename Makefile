TARGET := iphone:clang:12.5:12.0
ARCHS := arm64
INSTALL_TARGET_PROCESSES := TikTokShell

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME = TikTokShell

TikTokShell_FILES = main.mm
TikTokShell_FRAMEWORKS = UIKit WebKit Foundation
TikTokShell_CFLAGS = -fobjc-arc
TikTokShell_LDFLAGS = -framework UIKit -framework WebKit
TikTokShell_CODESIGN_FLAGS = -Sentitlements.plist

include $(THEOS_MAKE_PATH)/application.mk
