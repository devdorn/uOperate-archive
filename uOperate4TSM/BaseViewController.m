//
//  BaseViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 24.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseViewController.h"

@implementation BaseViewController

#pragma mark - Cell Helper

- (void)selectCell:(UITableViewCell *)cell {
    if ([cell respondsToSelector:@selector(setSelectedStyle:)]) {
        [cell performSelector:@selector(setSelectedStyle:) withObject:@"YES"];
    }
}

- (void)deselectCell:(UITableViewCell *)cell {
    if ([cell respondsToSelector:@selector(setSelectedStyle:)]) {
        [cell performSelector:@selector(setSelectedStyle:) withObject:@"NO"];
    }
}


// Attention: works only, if ViewController is NOT assigned a nib file!
- (void)loadView {
    [super loadView];
    // for whatever reason, on iPhone and iPad the view is missing 20px!!
    // wrong original size iPhone {{0, 20}, {320, 460}}
    // wrong original size iPad {{20, 0}, {748, 1024}}
    self.view.frame = CGRectMake(0, 0, self.view.frame.size.width, self.view.frame.size.height);
    
    UIImageView *backgroundView =  [[UTThemeManager sharedTheme]contentBackgroundView];
    [self.view addSubview:backgroundView ];
    [self.view sendSubviewToBack:backgroundView ];
}

#pragma -
- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
//    if (Common.isIPad) {
//        return YES;
//    }
//    return interfaceOrientation == UIInterfaceOrientationPortrait;
    return YES;
}

@end
