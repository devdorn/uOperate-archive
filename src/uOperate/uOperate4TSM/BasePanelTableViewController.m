//
//  BasePanelViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 14.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BasePanelTableViewController.h"
#import "ServerActivitiesQuickInfoViewController.h"
#import "PopoverBackgroundView.h"

@implementation BasePanelTableViewController
@synthesize currentServer = _currentServer;

- (id)initWithServer:(TsmServer *)server andStyle:(UITableViewStyle)style {
    self = [super initWithStyle:style];
    if (self) {
        [self setCurrentServer:server];
        
        self.actionLogButton = [[UIBarButtonItem alloc]
                                initWithImage:[[UTThemeManager sharedTheme]processLogBarButtonImageForState:UIControlStateNormal]
                                style:UIBarButtonItemStylePlain
                                target:self
                                action:@selector(showServerActivitiesInfo:event:)];
        self.actionLogButton.accessibilityLabel = @"Action log";
        [[self navigationItem] setRightBarButtonItem:self.actionLogButton];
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

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [self hidePopover];
}

- (void)showServerActivitiesInfo:(id)sender event:(UIEvent*)event {
    UIImage *selected = [[UTThemeManager sharedTheme]processLogBarButtonImageForState:UIControlStateSelected];
    UIImage *normal = [[UTThemeManager sharedTheme]processLogBarButtonImageForState:UIControlStateNormal];
    
    if ([self.actionLogButton.image isEqual:normal]) {
        if (Common.isIPad) {
            // iPhone don't need a "selected state", because the screens are fullscreen size...
            self.actionLogButton.image = selected;
        }
        
        // workarround, because we need a sender with "bounds", which BarButton doesn't have
        // [[event.allTouches anyObject] view]
        [self showServerActivities:sender];
    } else {
        if (Common.isIPad) {
            self.actionLogButton.image = normal;
            [self hidePopover];
        }
    }
}

- (void)showServerActivities:(id)sender {
    CGSize frameSize = ((Common.isIPad) ? CGSizeMake(400, 500)
                        : CGSizeMake([self view].frame.size.width, [self view].frame.size.height));
    
    // Create a new DetailViewController and set its item
    ServerActivitiesQuickInfoViewController *detailController = [[ServerActivitiesQuickInfoViewController alloc] initWithServer:self.currentServer andFrame:CGRectMake(0, 0, frameSize.width, frameSize.height)];
    
    [self presentPopoverControllerWithViewController:detailController sender:sender];
}

- (void)presentPopoverControllerWithViewController:(UIViewController *)viewController sender:(id)sender  {
    UINavigationController *navController = [[UINavigationController alloc]initWithRootViewController:viewController];
    
    if (Common.isIPad) {
        // Make a rectangle that the frame of the button relative to
        // our table view
        BOOL isBarbutton = NO;
        CGRect rect;
        if ([sender respondsToSelector:@selector(bounds)]) {
            rect = [[self view] convertRect:[sender bounds] fromView:sender];
        } else {
            if ([sender isKindOfClass:[UIBarButtonItem class]]) {
                isBarbutton = YES;
            } else {
                return;
            }
        }
        
        if (self.infoPopover && self.infoPopover.isPopoverVisible) {
            [self hidePopover];
            return;
        }
        
        [self setInfoPopover:[[UIPopoverController alloc] initWithContentViewController:navController]];
        self.infoPopover.delegate = self;
        
        // we must reset background for the popovers with special BackgroundView
        [navController.navigationBar setBackgroundImage:nil forBarMetrics:UIBarMetricsDefault];
        
        [[self infoPopover] setPopoverBackgroundViewClass:[PopoverBackgroundView class]];
        // we had problems with sizing of the action popover (to small if we use the views size), wich is a ButtonTableView. The popoverContentSize fits, but is to small for eg. ProcessLog PopOver.
        // get the MAX size is the easiest workarround for now.
        [[self infoPopover] setPopoverContentSize:CGSizeMake(MAX(self.infoPopover.popoverContentSize.width, viewController.view.frame.size.width),                                                             viewController.view.frame.size.height)];
        
        if (isBarbutton) {
            [[self infoPopover] presentPopoverFromBarButtonItem:sender
                                       permittedArrowDirections:UIPopoverArrowDirectionAny
                                                       animated:YES];
            
        } else {
            [[self infoPopover] presentPopoverFromRect:rect
                                                inView:[self view]
                              permittedArrowDirections:UIPopoverArrowDirectionAny
                                              animated:YES];
        }
    } else {
        [self presentViewController:navController animated:YES completion:NULL];
    }
}

- (void)hidePopover {
    if (self.infoPopover && self.infoPopover.isPopoverVisible) {
        [self.infoPopover dismissPopoverAnimated: YES];
    }
    self.actionLogButton.image = [[UTThemeManager sharedTheme]processLogBarButtonImageForState:UIControlStateNormal];
}


#pragma mark - PopOverDelegate
- (void)popoverControllerDidDismissPopover:(UIPopoverController *)popoverController {
    self.actionLogButton.image = [[UTThemeManager sharedTheme]processLogBarButtonImageForState:UIControlStateNormal];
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
@end
