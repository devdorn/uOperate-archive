//
//  ServerListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 08.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ServerMenuListViewController.h"
#import "AppDelegate.h"
#import "OperationsStore.h"
#import "Server.h"
#import "OperationItemCell.h"

#import "OperationsMenu.h"
#import "OperationsPanelViewController.h"
#import "MessagesPanelViewController.h"
#import "StatusPanelViewController.h"
#import "SettingsListViewController.h"
#import "PanelsMenuListViewController.h"

#import "SettingsStoreUserDefaults.h"
#import "ServerListViewController.h"
#import "EmptyPanelViewController.h"

#define CellIdentifier @"OperationItemCell"
#define kLastServerName @"LastServerName"
#define kLastPanelIndex @"LastPanelIndex"

@implementation ServerMenuListViewController
@synthesize currentServer = _currentServer;

#pragma mark - Initializer

- (id)initWithStyle:(UITableViewStyle)style {
    self = [super initWithStyle:UITableViewStylePlain];
    if (self) {
        [self setTitle:@"TSM Server"];
        [[self tableView] setRowHeight:OperationItemCellHeight];

    }
    return self;
}

- (void)viewDidLoad{
//    XLog(@"%@", NSStringFromSelector(_cmd));   
    [super viewDidLoad];
    
    // Load the NIB files
    UINib *nib = [UINib nibWithNibName:@"OperationItemCell" bundle:nil];
    
    // Register this NIB which contains the cell
    [[self tableView] registerNib:nib forCellReuseIdentifier:CellIdentifier];

    [self initToolbar];
    
    [self fetchEntries];
    [self initSegmentedControl];
    [self initNavigationBar];
}

- (void)viewDidAppear:(BOOL)animated {
//    XLog(@"%@", NSStringFromSelector(_cmd));   
    [super viewDidAppear:animated];
    // select the current saved server in the table
    if(Common.isIPad) {
        if (![self currentServer]) {
            NSString *lastServerName = [[SettingsStoreUserDefaults sharedStore] objectForKey:kLastServerName];
            Server *savedServer;
            if (lastServerName) {
                savedServer = [OperationsStore serverWithName:lastServerName fromDataSource:_serverList];    
            } else {
                savedServer = [_serverList objectAtIndex:0];
            }
            [self setCurrentServer:savedServer];
            [self showPanel:nil];
        } 
        [self selectCurrentServerTableViewCell];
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

- (void)initToolbar {
    UIBarButtonItem *settingsButton = [[UIBarButtonItem alloc] 
                                       initWithImage:[UIImage imageNamed:@"settings_toolbar.png"] style:UIBarButtonItemStylePlain
                                       target:self 
                                       action:@selector(showSettings:)];
    [self setToolbarItems:[NSArray arrayWithObject:settingsButton]];
}

- (void)initNavigationBar {
    // Edit button
    if (self.sourceItems.count) {
        [[self navigationItem] setLeftBarButtonItem:[self editButtonItem] animated:YES];
    }

    // Add Button
    UIBarButtonItem *addButton = [[UIBarButtonItem alloc] 
                                  initWithBarButtonSystemItem:UIBarButtonSystemItemAdd
                                  target:self
                                  action:@selector(showNewServerList:)];  

    [[self navigationItem] setRightBarButtonItem:addButton];
}


#pragma mark -
- (void)showSettings:(id)sender {
    SettingsListViewController *settingsController = [[SettingsListViewController alloc] initWithStyle:UITableViewStyleGrouped];

    UINavigationController *navController = [[UINavigationController alloc] initWithRootViewController:settingsController];
    
    [navController setModalPresentationStyle:UIModalPresentationFormSheet];
    [navController setModalTransitionStyle:UIModalTransitionStyleCoverVertical];
    
    [self presentViewController:navController animated:YES completion:NULL];
}

- (void)showNewServerList:(id)sender {
    ServerListViewController *serverController = [[ServerListViewController alloc] initWithSelectedServers:_serverList andStyle:UITableViewStylePlain];
    // TODO: set delegate (?)
    // TODO: if iPad present in PopOver!
    [self.navigationController pushViewController:serverController animated:YES];
}

- (void)initSegmentedControl {
    if (self.sourceItems.count) {
        _segmentedControl = [[UISegmentedControl alloc] 
                             initWithItems:[NSArray arrayWithObjects:@"Operational Panel", @"Messages Panel", @"Status Panel", nil]];
        [_segmentedControl setSegmentedControlStyle:UISegmentedControlStyleBar];
        [_segmentedControl addTarget:self
                              action:@selector(showPanel:)
                    forControlEvents:UIControlEventValueChanged];
        
        NSInteger lastPanelIndex = [[SettingsStoreUserDefaults sharedStore] integerForKey:kLastPanelIndex];
        if (lastPanelIndex) {
            [_segmentedControl setSelectedSegmentIndex:lastPanelIndex];
        } else {
            [_segmentedControl setSelectedSegmentIndex:0];
        }
    }
}

- (void)selectCurrentServerTableViewCell {
    NSInteger idx = [_serverList indexOfObject:[self currentServer]];
    NSIndexPath *indexPath = [NSIndexPath indexPathForRow:idx inSection:0];
    // show the selection
    [[self tableView] selectRowAtIndexPath:indexPath animated:NO
                            scrollPosition:UITableViewScrollPositionNone];
//    XLog(@"%@ > indexpath: %@", NSStringFromSelector(_cmd), indexPath);   
    
}

- (void)transferBarButtonToViewController:(UIViewController *)viewController {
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
    
    // Change button Text
    NSString *buttonText = [NSString stringWithFormat:@"%@ (%@)",
                            [self title],
                            [[self currentServer] title]];
    [[currentVCItem leftBarButtonItem] setTitle:buttonText];
    
    // Tell new view controller to use left bar button item of current nav item 
    [[viewController navigationItem] setLeftBarButtonItem:[currentVCItem leftBarButtonItem] animated:YES];
    
    // Remove the bar button item from the current view controller's nav item
    [currentVCItem setLeftBarButtonItem:nil animated:YES];
}

#pragma mark - Actions

- (void)fetchEntries {
    _serverList = [[OperationsStore sharedStore] fetchLocalServerList];
    [[self tableView] reloadData];
}

- (void)showPanel:(id)sender {
    if (!self.sourceItems.count) {
        EmptyPanelViewController *emptyPanel = [[EmptyPanelViewController alloc] init];
        _detailsViewController = emptyPanel;
    } else {
    
        NSInteger selectedIndex = [_segmentedControl selectedSegmentIndex];
        if (sender) {
            [[SettingsStoreUserDefaults sharedStore] setInteger:selectedIndex forKey:kLastPanelIndex];
            [[SettingsStoreUserDefaults sharedStore] synchronize];
        }

        [self initSegmentedControl];
        
        switch (selectedIndex) {
            case 0:{
                OperationsMenu *operationsMenu = [[OperationsMenu alloc] initWithServer: [self currentServer]];
                OperationsPanelViewController *operationsViewController = [[OperationsPanelViewController alloc] 
                                                                               initWithOperationsMenu:operationsMenu 
                                                                               andStyle:UITableViewStyleGrouped];    
                [[operationsViewController navigationItem] setTitleView:_segmentedControl];
                [_segmentedControl setSelectedSegmentIndex:0];
                _detailsViewController = operationsViewController;
                break;
            }
            case 1: {
                MessagesPanelViewController *messageViewController = [[MessagesPanelViewController alloc] initWithServer:[self currentServer]];
                [[messageViewController navigationItem] setTitleView:_segmentedControl];
                [_segmentedControl setSelectedSegmentIndex:1];
                _detailsViewController = messageViewController;
                break;
            }
            case 2: {
                StatusPanelViewController *statusViewController = [[StatusPanelViewController alloc] initWithServer: [self currentServer]];
                [[statusViewController navigationItem] setTitleView:_segmentedControl];
                [_segmentedControl setSelectedSegmentIndex:2];
                _detailsViewController = statusViewController;
                break;
            }
            default:
                break;
        }
    }
    
    if ([self splitViewController]){
        [self transferBarButtonToViewController:_detailsViewController];
        UINavigationController *navigationController = [[UINavigationController alloc] initWithRootViewController:_detailsViewController];
        NSArray *viewControllers = [NSArray arrayWithObjects:self.navigationController, navigationController, nil];        
        [[self splitViewController] setViewControllers:viewControllers];        
        [[self splitViewController] setDelegate:_detailsViewController];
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
    OperationItemCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    // TODO: use this, if we want to edit a Server!
    //cell.accessoryType = UITableViewCellAccessoryDetailDisclosureButton;
    
    [cell setHideInfoButton:YES];
    [cell setHideProcessIndicatorButton:YES];
    
    Server *server = [_serverList objectAtIndex:[indexPath row]];
    UIImage *statusImage = [UIImage imageNamed:[NSString stringWithFormat:@"status-%d.png", [server status]]];
    [[cell rightImageView] setImage:statusImage];
    
    [[cell headlineLabel] setText:[server title]];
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
    Server *currentServer = [_serverList objectAtIndex:[indexPath row]]; 
    [self setCurrentServer:currentServer];

    [[SettingsStoreUserDefaults sharedStore] setObject:[currentServer serverName] forKey:kLastServerName];
    [[SettingsStoreUserDefaults sharedStore] synchronize];
    
    if (![self splitViewController]){
        PanelsMenuListViewController *panelsMenuController = [[PanelsMenuListViewController alloc] initWithServer:currentServer andStyle:UITableViewStyleGrouped];
        [[self navigationController] pushViewController:panelsMenuController animated:YES];
    } else {
        [self showPanel:nil];
    }
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [self selectServerAtIndexPath:indexPath];
}

#pragma mark -

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    // if there is no server choosen, than we don't want to see an empty detail view in Landscape mode
    if (Common.isIPad && ![self currentServer]) {
        return UIInterfaceOrientationIsLandscape(interfaceOrientation);
    }
    return [super shouldAutorotateToInterfaceOrientation:interfaceOrientation];    
}

@end
