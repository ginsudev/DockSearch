include $(THEOS)/makefiles/common.mk

BUNDLE_NAME = DockSearchPrefs

# Inherited from the root Makefile via `export PACKAGE_VERSION`.
PACKAGE_VERSION ?= 0.0.0

DockSearchPrefs_FRAMEWORKS = SwiftUI
DockSearchPrefs_FILES = $(shell find Sources/DockSearchPrefs -name '*.swift') $(shell find Sources/DockSearchPrefsC -name '*.m' -o -name '*.c' -o -name '*.mm' -o -name '*.cpp')
DockSearchPrefs_SWIFTFLAGS = -ISources/DockSearchPrefsC/include
DockSearchPrefs_INSTALL_PATH = /Library/PreferenceBundles
DockSearchPrefs_CFLAGS = -fobjc-arc -ISources/DockSearchPrefsC/include

include $(THEOS_MAKE_PATH)/bundle.mk

# Inject the package version into the staged bundle's Info.plist.
after-DockSearchPrefs-stage::
	@plutil -replace CFBundleShortVersionString -string "$(PACKAGE_VERSION)" \
		"$(THEOS_STAGING_DIR)/Library/PreferenceBundles/DockSearchPrefs.bundle/Info.plist"
	@plutil -replace CFBundleVersion -string "$(PACKAGE_VERSION)" \
		"$(THEOS_STAGING_DIR)/Library/PreferenceBundles/DockSearchPrefs.bundle/Info.plist"
