//
//  ServerListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 08.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ServerListViewController.h"
#import "AppDelegate.h"
#import "OperationalStore.h"
#import "Server.h"
#import "Default1Cell.h"

#import "OperationsMenu.h"
#import "OperationsPanelViewController.h"
#import "MessagesPanelViewController.h"
#import "StatusPanelViewController.h"
#import "SettingsListViewController.h"
#import "PanelsMenuListViewController.h"

#import "SettingsListViewController.h"

#define CellIdentifier @"Default1Cell"
#define LastServerName @"LastServerName"

@implementation ServerListViewController
@synthesize currentServer = _currentServer;

#pragma mark - Initializer

- (id)initWithStyle:(UITableViewStyle)style {
    self = [super initWithStyle:UITableViewStylePlain];
    if (self) {
        [self setTitle:@"TSM Server"];
        [[self tableView] setRowHeight:Default1CellHeight];
        [[self tableView] setClearsContextBeforeDrawing:NO];
//        UITabBarItem *operationsItem = [[UITabBarItem alloc] initWithTitle:@"TSM Server" image:[UIImage imageNamed:@"server_black"] tag:10];
//        [self setTabBarItem:operationsItem];
         
        // TODO: remember Tab 
        // Remember Server
        [self initSegmentedControl];
        [self initNavigationBar];
//      Settings?
//        [self initToolbar];
        [self fetchEntries];
        
    }
    return self;
}

- (void)viewDidLoad{
    XLog(@"%@", NSStringFromSelector(_cmd));   
    [super viewDidLoad];
    
    // Load the NIB files
    UINib *nib = [UINib nibWithNibName:@"Default1Cell" bundle:nil];
    
    // Register this NIB which contains the cell
    [[self tableView] registerNib:nib forCellReuseIdentifier:CellIdentifier];
}

-(void)viewDidAppear:(BOOL)animated {
     [super viewDidAppear:animated];
    // select the current Server in the Table
    // TODO: Maybe just save the selected cell in UserDefaults? At this point, we onle want to recreate the selection, after Tabs changed... 
    if (Common.isIPad && ![self currentServer]) {
        // Get Server the data
        NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
        NSString *lastServerName = [defaults objectForKey:LastServerName];
        Server *savedServer;
        if (lastServerName) {
            savedServer = [OperationalStore serverWithName:lastServerName fromDataSource:_serverList];    
        } else {
            savedServer = [_serverList objectAtIndex:0];
        }
        
        if (savedServer) {
            [self setCurrentServer:savedServer];
            [self selectCurrentServerTableViewCell];
        }
    }
}

- (void)viewWillAppear:(BOOL)animated {
    [[self navigationController] setToolbarHidden:NO];
    [super viewWillAppear:animated];
}

- (void)viewWillDisappear:(BOOL)animated {
    [[self navigationController] setToolbarHidden:YES];
    [super viewWillDisappear:animated];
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
    [self selectServerAtIndexPath:indexPath];
}

- (void)initToolbar {
    UIBarButtonItem *settingsButton = [[UIBarButtonItem alloc] 
                                       initWithImage:[UIImage imageNamed:@"gear"] style:UIBarButtonItemStylePlain
                                       target:self 
                                       action:@selector(showSettings:)];
    [self setToolbarItems:[NSArray arrayWithObject:settingsButton]];
}

- (void)showSettings:(id)sender {
    SettingsListViewController *settingsController = [[SettingsListViewController alloc] initWithStyle:UITableViewStyleGrouped];
    [settingsController setModalPresentationStyle:UIModalPresentationCurrentContext];
    [settingsController setModalTransitionStyle:UIModalTransitionStyleCoverVertical];
    
    [self presentViewController:settingsController animated:YES completion:NULL];
}

- (void)initSegmentedControl {
    _segmentedControl = [[UISegmentedControl alloc] 
                         initWithItems:[NSArray arrayWithObjects:@"Operational Panel", @"Messages Panel", @"Status Panel", nil]];
    [_segmentedControl setSegmentedControlStyle:UISegmentedControlStyleBar];
    [_segmentedControl addTarget:self
                          action:@selector(showPanel:)
                forControlEvents:UIControlEventValueChanged];
    [_segmentedControl setSelectedSegmentIndex:0];
}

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

- (void)transferBarButtonToViewController:(UIViewController *)viewController
{
    // Get the navigation controller in the detail spot of the split view controller 
    UINavigationController *nvc = [[[self splitViewController] viewControllers] 
                                   objectAtIndex:1];
    
    // Get the root view controller out of that nav controller
    UIViewController *currentVC = [[nvc viewControllers] objectAtIndex:0];
    
    // If it's the same view controller, let's not do anything
    if (viewController == currentVC)
        return;
    
    // Get that view controller's navigation item 
    UINavigationItem *currentVCItem = [currentVC navigationItem];
    
    // Tell new view controller to use left bar button item of current nav item 
    [[viewController navigationItem] setLeftBarButtonItem:[currentVCItem leftBarButtonItem]];
    
    // Remove the bar button item from the current view controller's nav item
    [currentVCItem setLeftBarButtonItem:nil];
}


#pragma mark - Actions

- (void)showNewServerList:(id)sender {
    XLog(@"%@", NSStringFromSelector(_cmd));    
}

- (void)fetchEntries {
    _serverList = [[OperationalStore sharedStore] localServer];
    [[self tableView] reloadData];
}

- (void)showPanel:(id)sender {
    XLog(@"%@", NSStringFromSelector(_cmd));    
    
    UISegmentedControl *control = sender;
    NSInteger selectedIndex = [control selectedSegmentIndex];
    XLog(@"%d selected", selectedIndex);    

    [self initSegmentedControl];
    
    switch (selectedIndex) {
        case 0:{
            OperationsMenu *operationsMenu = [[OperationsMenu alloc] initWithServer: [self currentServer]];
            OperationsPanelViewController *operationsViewController = [[OperationsPanelViewController alloc] 
                                                                           initWithOperationsMenu:operationsMenu 
                                                                           andStyle:UITableViewStyleGrouped];    
            [[operationsViewController navigationItem] setTitleView:_segmentedControl];
            [_segmentedControl setSelectedSegmentIndex:0];
            _detailsNavigationController = [[UINavigationController alloc]initWithRootViewController:operationsViewController];
            break;
        }
        case 1: {
            MessagesPanelViewController *messageViewController = [[MessagesPanelViewController alloc] initWithServer:[self currentServer]];
            [[messageViewController navigationItem] setTitleView:_segmentedControl];
            [_segmentedControl setSelectedSegmentIndex:1];
            _detailsNavigationController = [[UINavigationController alloc]initWithRootViewController:messageViewController];
            break;
        }
        case 2: {
            StatusPanelViewController *statusViewController = [[StatusPanelViewController alloc] initWithServer: [self currentServer]];
            [[statusViewController navigationItem] setTitleView:_segmentedControl];
            [_segmentedControl setSelectedSegmentIndex:2];
            _detailsNavigationController = [[UINavigationController alloc]initWithRootViewController:statusViewController];
            break;
        }
        default:
            break;
    }
    
    if ([self splitViewController]){
        NSArray *viewControllers = [NSArray arrayWithObjects:self.navigationController, _detailsNavigationController, nil];        
        [[self splitViewController] setViewControllers:viewControllers];        
        [[self splitViewController] setDelegate:self];
    }
}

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
    if (_detailsNavigationController.visibleViewController && 
        ![[_detailsNavigationController.visibleViewController navigationItem] leftBarButtonItem]) {
        [[_detailsNavigationController.visibleViewController navigationItem] setLeftBarButtonItem:barButtonItem];
    }
}

- (void)splitViewController:(UISplitViewController *)svc 
     willShowViewController:(UIViewController *)aViewController 
  invalidatingBarButtonItem:(UIBarButtonItem *)barButtonItem {
    //     XLog(@"%@", NSStringFromSelector(_cmd));    
    if (_detailsNavigationController.visibleViewController) {
        if (barButtonItem == [[_detailsNavigationController.visibleViewController navigationItem] leftBarButtonItem]) {
            [[_detailsNavigationController.visibleViewController navigationItem] setLeftBarButtonItem:nil];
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
    Default1Cell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    [cell setHideInfoButton:YES];
    [cell setHideAdditionalInfoLabel:YES];
    
    Server *server = [_serverList objectAtIndex:[indexPath row]];
    UIImage *statusImage = [UIImage imageNamed:[NSString stringWithFormat:@"status-%d.png", [server status]]];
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
    [self setCurrentServer:currentServer];

    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults]; 
    [defaults setObject:[currentServer serverName] forKey:LastServerName];
    
    if (![self splitViewController]){
        PanelsMenuListViewController *panelsMenuController = [[PanelsMenuListViewController alloc] initWithServer:currentServer andStyle:UITableViewStyleGrouped];
        [[self navigationController] pushViewController:panelsMenuController animated:YES];
        // keep, don't know what best here: [tableView deselectRowAtIndexPath:indexPath animated:YES]; 
    } else {
        [self showPanel:nil];
    }
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [self selectServerAtIndexPath:indexPath];
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    // if there is no server choosen, than we don't want to see an empty Detail View
    if (Common.isIPad && !_detailsNavigationController) {
        //return interfaceOrientation == UIInterfaceOrientationLandscapeRight;
        return UIInterfaceOrientationIsLandscape(interfaceOrientation);
    }
    return [super shouldAutorotateToInterfaceOrientation:interfaceOrientation];    
}


@end
