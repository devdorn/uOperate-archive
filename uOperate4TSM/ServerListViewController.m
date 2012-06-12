//
//  ServerListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 08.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ServerListViewController.h"
#import "OperationalStore.h"
#import "Server.h"
#import "ThreeTextLinesWithImageCell.h"

#import "OperationsMenu.h"
#import "OperationsPanelListViewController.h"
#import "MessagePanelViewController.h"
#import "StatusPanelViewController.h"
#import "SettingsListViewController.h"
#import "PanelsMenuListViewController.h"

#define CellIdentifier @"ThreeTextLinesWithImageCell"

@implementation ServerListViewController
@synthesize currentServer = _currentServer;

#pragma mark - Initializer

- (id)initWithStyle:(UITableViewStyle)style {
    self = [super initWithStyle:UITableViewStylePlain];
    if (self) {
        [self setTitle:@"TSM Server"];
        [[self tableView] setRowHeight:ThreeTextLinesWithImageCellHeight];
        UITabBarItem *operationsItem = [[UITabBarItem alloc] initWithTitle:@"TSM Server" image:[UIImage imageNamed:@"server_black"] tag:10];
        [self setTabBarItem:operationsItem];

        [self initNavigationBar];
        [self fetchEntries];
    }
    return self;
}

- (void)viewDidLoad{
    XLog(@"%@", NSStringFromSelector(_cmd));   
    [super viewDidLoad];
    
    // Load the NIB files
    UINib *nib = [UINib nibWithNibName:@"ThreeTextLinesWithImageCell" bundle:nil];
    
    // Register this NIB which contains the cell
    [[self tableView] registerNib:nib forCellReuseIdentifier:CellIdentifier];
}

-(void)viewDidAppear:(BOOL)animated {
    // select the current Server in the Table
    // TODO: Maybe just save the selected cell in UserDefaults? At this point, we onle want to recreate the selection, after Tabs changed... 
    if (Common.isIPad && [self currentServer]) {
        [self selectCurrentServerTableViewCell];
    }
}

- (void)selectCurrentServerTableViewCell {
    
    NSMutableArray *serverList = [[OperationalStore sharedStore] localServer];
    NSInteger idx = [serverList indexOfObject:[self currentServer]];
    NSIndexPath *indexPath = [NSIndexPath indexPathForRow:idx inSection:0];
    // show the selection
    [[self tableView] selectRowAtIndexPath:indexPath animated:NO
                            scrollPosition:UITableViewScrollPositionMiddle];
    // do the selection
    // NOPE: doesn't feel right! We loose the current navigation, if we do that!
    // [self selectServerAtIndexPath:indexPath];
}

//- (void)initToolbar {
//    // Toolbar
//    UIBarButtonItem *settingsButton = [[UIBarButtonItem alloc] 
//                                      initWithImage:[UIImage imageNamed:@"gear"] style:UIBarButtonItemStylePlain
//                                      target:self 
//                                      action:@selector(showSettings:)];
//    [self setToolbarItems:[NSArray arrayWithObject:settingsButton]];
//}

//- (void)showSettings:(id)sender {
//    SettingsListViewController *settingsController = [[SettingsListViewController alloc] initWithStyle:UITableViewStyleGrouped];
//    [[self navigationController] pushViewController:settingsController animated:YES];
//    
//// nice animation, but maybe to much?
////    [UIView beginAnimations: @"ShowSettings"context: nil];
////    [UIView setAnimationCurve: UIViewAnimationCurveEaseInOut];
////    [UIView setAnimationDuration:0.75];
////    [self.navigationController pushViewController:settingsController animated:NO];
////    [UIView setAnimationTransition:UIViewAnimationTransitionFlipFromRight forView:self.navigationController.view cache:NO];
////    [UIView commitAnimations];
//
//    
////    [UIView transitionWithView:[self view]
////                      duration:0.75
////                       options:UIViewAnimationOptionTransitionFlipFromLeft | UIViewAnimationOptionCurveEaseInOut
////                    animations:^{ 
////                       
////                    }
////                    completion:^(BOOL finished){
////                     [self.navigationController pushViewController:settingsController animated:YES]; 
////                    }];
//
//}


- (void)initNavigationBar {
    // Edit button
    [[self navigationItem] setLeftBarButtonItem:[self editButtonItem]];
    
    // Add Button
    UIBarButtonItem *addButton = [[UIBarButtonItem alloc] 
                                  initWithBarButtonSystemItem:UIBarButtonSystemItemAdd
                                  target:self
                                  action:@selector(showNewServerList:)];  
    [[self navigationItem] setRightBarButtonItem:addButton];
}

- (void)viewWillAppear:(BOOL)animated {
    //[[self navigationController] setToolbarHidden:NO];
    
//    
//    if (self.tabBarController) {
//        self.tabBarController.title = [self title];
//    }

    // Coloring
//    [[[self navigationController] toolbar] setTintColor:[UIColor grayColor]];
//    [[[self navigationController] navigationBar] setTintColor:[UIColor grayColor]];
    [super viewWillAppear:animated];
}

- (void)viewWillDisappear:(BOOL)animated {
    [[self navigationController] setToolbarHidden:YES];
    [super viewWillDisappear:animated];
}

#pragma mark - Actions

- (void)showNewServerList:(id)sender {
    XLog(@"%@", NSStringFromSelector(_cmd));    
}

- (void)fetchEntries {
    _serverList = [[OperationalStore sharedStore] localServer];
    [[self tableView] reloadData];
}

#pragma mark - View functions

//- (void)transferBarButtonToViewController:(UIViewController *)viewController {
//    // Get the navigation controller in the detail spot of the split view controller 
//    UINavigationController *nvc = [[[self splitViewController] viewControllers] 
//                                   objectAtIndex:1];
//    
//    // Get the root view controller out of that nav controller
//    UIViewController *currentVC = [[nvc viewControllers] objectAtIndex:0];
//    
//    // If it's the same view controller, let's not do anything
//    if (viewController == currentVC)
//        return;
//    
//    // Get that view controller's navigation item 
//    UINavigationItem *currentVCItem = [currentVC navigationItem];
//    
//    // Tell new view controller to use left bar button item of current nav item 
//    [[viewController navigationItem] setLeftBarButtonItem:[currentVCItem leftBarButtonItem]];
//    
//    // Remove the bar button item from the current view controller's nav item
//    [currentVCItem setLeftBarButtonItem:nil];
//}

#pragma mark - UITabBarControllerDelegate
- (void)tabBarController:(UITabBarController *)tabBarController didSelectViewController:(UIViewController *)viewController {
    XLog(@"%@", NSStringFromSelector(_cmd));    
    _selectedViewController = viewController;
}

#pragma mark - UISplitViewDelegate

- (void)splitViewController:(UISplitViewController *)svc 
     willHideViewController:(UIViewController *)aViewController 
          withBarButtonItem:(UIBarButtonItem *)barButtonItem 
       forPopoverController:(UIPopoverController *)pc {
//        XLog(@"%@", NSStringFromSelector(_cmd));    
    if (_selectedViewController) {
        [[_selectedViewController.tabBarController navigationItem] setLeftBarButtonItem:barButtonItem];
    }
}

- (void)splitViewController:(UISplitViewController *)svc 
     willShowViewController:(UIViewController *)aViewController 
  invalidatingBarButtonItem:(UIBarButtonItem *)barButtonItem {
//     XLog(@"%@", NSStringFromSelector(_cmd));    
    if (_selectedViewController.tabBarController) {
        if (barButtonItem == [[_selectedViewController.tabBarController navigationItem] leftBarButtonItem]) {
            [[_selectedViewController.tabBarController navigationItem] setLeftBarButtonItem:nil];
        }
    }
}

#pragma mark - Table view data source
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return [_serverList count];
}

- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath {
    if (editingStyle == UITableViewCellEditingStyleDelete) {
        Server *selectedServer = [_serverList objectAtIndex:[indexPath row]];
        if (selectedServer != [self currentServer]) {
            [_serverList removeObject:selectedServer];
            [tableView deleteRowsAtIndexPaths:[NSArray arrayWithObject:indexPath] withRowAnimation:UITableViewRowAnimationFade];
        }
    }
}

- (UITableViewCellEditingStyle)tableView:(UITableView *)tableView editingStyleForRowAtIndexPath:(NSIndexPath *)indexPath { 
    // do not delete current selected Server!
    Server *selectedServer = [_serverList objectAtIndex:[indexPath row]];
    if (selectedServer == [self currentServer]) {
        return UITableViewCellEditingStyleNone;
    }
    return UITableViewCellEditingStyleDelete; 
}  

- (void)tableView:(UITableView *)tableView moveRowAtIndexPath:(NSIndexPath *)sourceIndexPath toIndexPath:(NSIndexPath *)destinationIndexPath {
    XLog(@"%@", NSStringFromSelector(_cmd));    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    ThreeTextLinesWithImageCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    
    Server *server = [_serverList objectAtIndex:[indexPath row]];
    UIImage *statusImage = [UIImage imageNamed:[NSString stringWithFormat:@"server-status-%d.png", [server status]]];
    [cell setDisabled:NO];
    [[cell rightImageView] setImage:statusImage];
    
    [[cell headlineLabel] setText:[server serverName]];
    [[cell subline1Label] setText:[server hostName]];
    
    NSMutableArray *roleTexts = [NSMutableArray array];
    for (id obj in [server roles]) {
        ServerRole role = [obj intValue];
        [roleTexts addObject:[Server serverRoleToString:role]];
    }
    
    [[cell subline2Label] setText:[roleTexts componentsJoinedByString:@", "]];
    
    return cell;
}

- (void)selectServerAtIndexPath:(NSIndexPath *)indexPath {
    XLog(@"%@", NSStringFromSelector(_cmd));    
    // get server from index
    Server *currentServer = [_serverList objectAtIndex:[indexPath row]]; 
      
    if (![self splitViewController]){
        PanelsMenuListViewController *panelsMenuController = [[PanelsMenuListViewController alloc] initWithServer:currentServer andStyle:UITableViewStyleGrouped];
        [[self navigationController] pushViewController:panelsMenuController animated:YES];
        // keep, don't know what best here: [tableView deselectRowAtIndexPath:indexPath animated:YES]; 
    } else {
        // Only in SplitView Environment, we have to save the current Server (eg. for check if editing is possible
        [self setCurrentServer:currentServer];

        OperationsMenu *operationsMenu = [[OperationsMenu alloc] initWithServer: currentServer];
        OperationsPanelListViewController *operationsViewController = [[OperationsPanelListViewController alloc] 
                                                                       initWithOperationsMenu:operationsMenu 
                                                                       andStyle:UITableViewStyleGrouped];
        MessagePanelViewController *messageViewController = [[MessagePanelViewController alloc] initWithServer: currentServer];
        StatusPanelViewController *statusViewController = [[StatusPanelViewController alloc] initWithServer: currentServer];

        
        UITabBarController *tabBarController = [[UITabBarController alloc] init];
        [tabBarController setViewControllers:[NSArray arrayWithObjects:operationsViewController, 
                                              messageViewController, statusViewController, nil]];
        [tabBarController setDelegate:self];
        
        if (!_selectedViewController) {
            [tabBarController setSelectedIndex:0];    
            _selectedViewController = operationsViewController;
        } else {
            [tabBarController setSelectedIndex:[[tabBarController viewControllers] indexOfObject:_selectedViewController]];
        }
        
        XLog(@"Selected Index %d", [tabBarController selectedIndex]);
        
        // We need a Button for Portrait mode!
        // TBD!!!!
//       [self transferBarButtonToViewController:_selectedViewController];

        _detailsNavigationController = [[UINavigationController alloc]initWithRootViewController:tabBarController];
        NSArray *viewControllers = [NSArray arrayWithObjects:self.navigationController, _detailsNavigationController, nil];        
        [[self splitViewController] setViewControllers:viewControllers];        
        [[self splitViewController] setDelegate:self];
    }
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [self selectServerAtIndexPath:indexPath];
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    // if there is no server choosen, than we don't want to see an empty Detail View
    if (Common.isIPad && ![self currentServer]) {
        //return interfaceOrientation == UIInterfaceOrientationLandscapeRight;
        return UIInterfaceOrientationIsLandscape(interfaceOrientation);
    }
    return [super shouldAutorotateToInterfaceOrientation:interfaceOrientation];    
}


@end
