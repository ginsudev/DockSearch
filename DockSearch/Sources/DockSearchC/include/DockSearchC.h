//
//  DockSearchC.h
//  DockSearch
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

#pragma mark - Applications

@interface SBApplication : NSObject
@property (nonatomic, readonly, nullable) NSString *bundleIdentifier;
@property (nonatomic, readonly, nullable) NSString *displayName;
@end

@interface SBApplicationController : NSObject
+ (nullable instancetype)sharedInstance;
- (nullable SBApplication *)applicationWithBundleIdentifier:(NSString *)bundleIdentifier;
@end

@interface SpringBoard : UIApplication
@end

@interface SearchUIDefaultBrowserAppIconImage : NSObject
+ (nullable NSString *)defaultBrowserBundleIdentifier;
@end

#pragma mark - Search bar

@interface SBHSearchTextField : UISearchTextField
- (void)setAlignmentBehavior:(long long)behavior animated:(BOOL)animated;
- (CGRect)_frameForLeftViewWithinBounds:(CGRect)bounds alignment:(long long)alignment;
@end

/// The search bar from App Library.
@interface SBHSearchBar : UIView
@property (nonatomic, strong, readonly) SBHSearchTextField *searchTextField;
@property (nonatomic, readonly, nullable) UIView *backgroundView;
- (instancetype)initWithFrame:(CGRect)frame;
- (void)setShowsCancelButton:(BOOL)shows animated:(BOOL)animated;
- (void)textFieldDidBeginEditing:(UITextField *)textField;
- (void)textFieldDidEndEditing:(UITextField *)textField;
- (BOOL)textFieldShouldReturn:(UITextField *)textField;
- (void)_cancelButtonTapped:(nullable id)sender; // `_cancelButtonWasHit:` in older versions of DockSearch, gone by iOS 16.5
@end

@interface MTMaterialView : UIView
@end

@interface UIView (DockSearch)
- (void)mt_removeAllVisualStyling;
- (void)_setBackground:(nullable id)background; // iOS 26+. The view's glass
@end

#pragma mark - Home Screen

@interface SBDockIconListView : UIView
@property (nonatomic) UIEdgeInsets additionalLayoutInsets;
@end

@interface SBHRootFolderVisualConfiguration : NSObject
@property (nonatomic, readonly) CGFloat dockBackgroundViewCornerRadius;
@end

@interface SBDockView : UIView
@property (nonatomic, readonly, nullable) SBDockIconListView *dockListView;
@property (nonatomic, readonly, nullable) UIView *backgroundView;
@property (nonatomic, readonly) UIRectEdge dockEdge;
- (BOOL)isDockInset; // Whether it's a rounded panel, not edge to edge as on iPhones with a Home button
- (nullable SBHRootFolderVisualConfiguration *)_visualConfiguration;
@end

@interface SBRootFolderView : UIView
@property (nonatomic, readonly, nullable) SBDockView *dockView; // Nil when the dock floats, as on iPad
@end

@interface SBRootFolderController : UIViewController
@property (nonatomic, readonly, nullable) SBRootFolderView *rootFolderView;
@end

@interface SBIconScrollView : UIScrollView
@end

@interface SBSearchScrollView : UIScrollView
@end

#pragma mark - Lock Screen

@interface CSCoverSheetViewController : UIViewController
@end

NS_ASSUME_NONNULL_END
