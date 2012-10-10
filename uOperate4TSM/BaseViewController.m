//
//  BaseViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 24.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseViewController.h"

@implementation BaseViewController

- (void)viewDidLoad {
    [super viewDidLoad];
	// Do any additional setup after loading the view.
}

- (void)viewDidUnload {
    [super viewDidUnload];
    // Release any retained subviews of the main view.
}

#pragma mark - Cell Helper

- (void)selectCell:(UITableViewCell *)cell {
//        [cell setAccessoryType:UITableViewCellAccessoryCheckmark];
    //    if ([cell isMemberOfClass:[UITableViewCell class]]) {
//
//        [[cell textLabel] setTextColor:[[UTThemeManager sharedTheme]selectedCellLabelTextColor]];
//    } else {
//        // the cell implements some styl logic
//        cell.selected = YES;
//    }
    if ([cell respondsToSelector:@selector(setSelectedStyle:)]) {
        [cell performSelector:@selector(setSelectedStyle:) withObject:@"YES"];
    }
}

- (void)deselectCell:(UITableViewCell *)cell {
//        [cell setAccessoryType:UITableViewCellAccessoryNone];
    if ([cell respondsToSelector:@selector(setSelectedStyle:)]) {
        [cell performSelector:@selector(setSelectedStyle:) withObject:@"NO"];
    }

//    if ([cell isMemberOfClass:[UITableViewCell class]]) {
//
//        [[cell textLabel] setTextColor:[[UTThemeManager sharedTheme]cellLabelTextColor]];
//    } else {
//        // the cell implements some styl logic
//        cell.selected = NO;
//    }
}

- (CGRect)returnSplitViewDetailFrameSizeFromUIViewController:(UIViewController * )viewController forInterfaceOrientation:(UIInterfaceOrientation)orientation {
    CGRect frame;
    if (Common.isIPad) {
        // set max size iPad
        frame = CGRectMake(0, 0, 1024, 768);
    } else {
        frame = CGRectMake(0, 0, 320, 480);
    }
    
    // CHECK:	LANDSCAPE
    if ( (orientation == UIInterfaceOrientationLandscapeLeft) 
        || (orientation == UIInterfaceOrientationLandscapeRight)) {
        if (viewController.splitViewController) {
            // get the size from MasterView in Split view
            UIView *master = [[[[self splitViewController] viewControllers]objectAtIndex:0]view];
            frame = CGRectMake(0, 0, frame.size.width - master.frame.size.width, master.frame.size.height);
        }
    } else {
        if (viewController.splitViewController) {
            frame = CGRectMake(0, 0, 768, 1004);
        }
    }	
//    XLog(@"Viewcontroller: %@ frame with %f, height %f", self.title, frame.size.width, frame.size.height);
    return frame;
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

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    if (Common.isIPad) {
        return YES;
    }
    return interfaceOrientation == UIInterfaceOrientationPortrait;    
}

@end
