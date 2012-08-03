//
//  BasePanelViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 14.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BasePanelViewController.h"
#import "Server.h"
#import "ServerMenuListViewController.h"

@implementation BasePanelViewController
@synthesize currentServer = _currentServer;

- (id)initWithServer:(Server *)server andStyle:(UITableViewStyle)style {
    self = [super initWithStyle:style];
    if (self) {
        [self setCurrentServer:server];
   }
    return self;
}

- (id)init {
    return [self initWithServer:nil andStyle:UITableViewStylePlain];
}

- (id)initWithStyle:(UITableViewStyle)style {
    return [self init];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [[self navigationController] setToolbarHidden:YES animated:YES];
}

#pragma mark - Split view
- (void)splitViewController:(UISplitViewController *)splitController willHideViewController:(UIViewController *)viewController withBarButtonItem:(UIBarButtonItem *)barButtonItem forPopoverController:(UIPopoverController *)popoverController {
    NSString *buttonText = [NSString stringWithFormat:@"%@ (%@)",
                            [viewController title],
                            [[self currentServer] title]];
    barButtonItem.title = buttonText;
    [self.navigationItem setLeftBarButtonItem:barButtonItem animated:YES];
}

- (void)splitViewController:(UISplitViewController *)splitController willShowViewController:(UIViewController *)viewController invalidatingBarButtonItem:(UIBarButtonItem *)barButtonItem {
    // Called when the view is shown again in the split view, invalidating the button and popover controller.
    [self.navigationItem setLeftBarButtonItem:nil animated:YES];
}

//- (void)splitViewController:(UISplitViewController *)svc popoverController:(UIPopoverController *)pc willPresentViewController:(UIViewController *)aViewController {
//}

@end
