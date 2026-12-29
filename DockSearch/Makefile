MODULES = shook

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = DockSearch

DockSearch_PRIVATE_FRAMEWORKS = SpringBoard SpringBoardHome CoverSheet SearchUI MaterialKit
DockSearch_FILES = $(shell find Sources/DockSearch -name '*.swift')
DockSearch_FILES += $(shell find Sources/DockSearchC -name '*.m' -o -name '*.c' -o -name '*.mm' -o -name '*.cpp')
DockSearch_FILES += $(shell find Sources/DockSearchLoader -name '*.m' -o -name '*.c' -o -name '*.mm' -o -name '*.cpp')
DockSearch_SWIFTFLAGS = -ISources/DockSearchC/include
DockSearch_CFLAGS = -fobjc-arc -ISources/DockSearchC/include -ISources/DockSearchLoader/include

include $(THEOS_MAKE_PATH)/tweak.mk
