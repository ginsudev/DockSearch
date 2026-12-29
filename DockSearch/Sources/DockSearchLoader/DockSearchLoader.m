//
//  DockSearchLoader.m
//  DockSearch
//

#import <DockSearchTweak.h>

__attribute__((constructor)) static void init() {
    [DockSearchTweak setup];
}
