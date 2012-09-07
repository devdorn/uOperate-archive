//
//  ServerListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 08.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ServerMenuListViewController.h"
#import "OperationsStore.h"
#import "Server.h"
#import "ServerMenuCell.h"

#import "OperationsMenu.h"
#import "OperationsPanelViewController.h"
#import "MessagesPanelViewController.h"
#import "StatusPanelViewController.h"
#import "SettingsListViewController.h"
#import "PanelsMenuListViewController.h"

#import "SettingsStoreUserDefaults.h"
#import "ServerListViewController.h"
#import "EmptyPanelViewController.h"

#define CellIdentifier @"ServerMenuCell"
#define kLastServerName @"LastServerName"
#define kLastPanelIndex @"LastPanelIndex"

@implementation ServerMenuListViewController

- (id)initWithStyle:(UITableViewStyle)style {
    self = [super initWithStyle:style];
    if (self) {
        self.title = @"TSM Server";
        [[self tableView] setRowHeight:ServerMenuCellHeight];
        
        UIImage *bgImage = [UIImage imageNamed:@"rack"];
        UIImageView *imageView = [[UIImageView alloc] initWithImage:bgImage];
        self.tableView.backgroundView = imageView;
    }
    return self;
}

- (void)viewDidLoad{
    [super viewDidLoad];
    
    UINib *nib = [UINib nibWithNibName:@"ServerMenuCell" bundle:nil];
    [[self tableView] registerNib:nib forCellReuseIdentifier:CellIdentifier];
    
    [self initToolbar];
    [self refreshData];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [[self navigationController] setToolbarHidden:NO animated:YES];
    if (self.sourceItems.count == 0) {
        [self refreshData];
    }
    [self refreshView];
}

- (void)setSavedServerAsSelectedItem {
    // select the current saved server in the table
    if (Common.isIPad) {
        Server *savedServer;
        
        if(self.sourceItems.count) {
            NSString *lastServerName = [[SettingsStoreUserDefaults sharedStore] objectForKey:kLastServerName];
            if (lastServerName) {
                savedServer = [OperationsStore serverWithName:lastServerName fromDataSource:self.sourceItems];
            }
            
            if (!savedServer) {
                savedServer = [self.sourceItems objectAtIndex:0];
            }
        }

        // reopen panels if the selection changed or we haven't init our segmented control yet
        BOOL reopenPanels =  ![self.selectedItem isEqual:savedServer] || !_segmentedControl;
        self.selectedItem = savedServer;

        if (self.selectedItem) {
            [self selectCurrentServerTableViewCell];
        }
        
        if (reopenPanels) {
            [self showPanel:nil];
        }
    }
}

- (void)initToolbar {
    UIBarButtonItem *settingsButton = [[UIBarButtonItem alloc] 
                                       initWithImage:[UIImage imageNamed:@"settings_toolbar.png"] style:UIBarButtonItemStylePlain
                                       target:self 
                                       action:@selector(showSettings:)];
    [self setToolbarItems:[NSArray arrayWithObject:settingsButton]];
}

- (void)initNavigationBar {
    // Left side
    if (!self.editButton) {
        self.editButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemEdit target:self action:@selector(edit:)];
    }
    
    if (!self.doneButton) {
        self.doneButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone target:self action:@selector(done:)];
    }
    
    // set Edit/done button
    if (self.sourceItems.count) {
        if (self.tableView.isEditing) {
            self.navigationItem.leftBarButtonItem = self.doneButton;
        } else {
            self.navigationItem.leftBarButtonItem = self.editButton;
            // re-adjust selection
            [self setSavedServerAsSelectedItem];
        }
    } else {
        self.navigationItem.leftBarButtonItem = nil;
    }
    
    // Right side
    // set Add Button
    self.addButton = [[UIBarButtonItem alloc]
                                  initWithBarButtonSystemItem:UIBarButtonSystemItemAdd
                                  target:self
                                  action:@selector(showAddServerDialog:)];
    
    [[self navigationItem] setRightBarButtonItem:self.addButton];
}

- (void)saveServerList{
    [[OperationsStore sharedStore] saveServerListAsUserDefault:self.sourceItems];
}


#pragma mark - LogInViewControllerDelegate

- (void)logInViewController:(AuthenticationViewController *)logInViewController didFinishLogin:(id)token {
//    XLog();
    [self dismissViewControllerAnimated:YES completion:^{
        // TODO: do we need the token at this point? Better be only in login controller?
        // TODO: check, if we have server configured / check anything we need to run the application
        // TODO: better do this anywhere else. don't repeat yourself!

        // we need to refresh the data without reloading all views. We want to preserve the current state!
//        [self refreshView];
    }];
}

#pragma mark -

- (void)edit:(id)sender {
    [self.tableView setEditing:YES animated:YES];
    [self.navigationItem setLeftBarButtonItem:self.doneButton animated:NO];
}

- (void)done:(id)sender {
    [self.tableView setEditing:NO animated:YES];
    if (_dataChanged) {
        [self saveServerList];
        // TODO: if we use real network access to get the data, this must be solved in another way!
        // little delay to get animations time to end .....
        [self performSelector: @selector(refreshData) withObject:nil afterDelay: 0.3f];
        [self performSelector: @selector(refreshView) withObject:nil afterDelay: 0.5f];
    } else {
        // re-select
        [self setSavedServerAsSelectedItem];
    }
     [self.navigationItem setLeftBarButtonItem:self.editButton animated:NO];
}

- (void)showSettings:(id)sender {
    SettingsListViewController *settingsController = [[SettingsListViewController alloc] initWithStyle:UITableViewStyleGrouped];
    
    UINavigationController *navController = [[UINavigationController alloc] initWithRootViewController:settingsController];
    
    [navController setModalPresentationStyle:UIModalPresentationFormSheet];
    [navController setModalTransitionStyle:UIModalTransitionStyleCoverVertical];
    
    [self presentViewController:navController animated:YES completion:NULL];
}

- (void)showAddServerDialog:(id)sender {
    ServerListViewController *serverController = [[ServerListViewController alloc]
                                                  initWithSelectedServers:self.sourceItems
                                                  andStyle:UITableViewStylePlain];
    serverController.delegate = self;
    
    // for whatever reason it's not possible to show a modal controller with currentContext,
    // if we are in the master view of a SplitViewController presented portrait
    if (UIInterfaceOrientationIsPortrait(self.interfaceOrientation) && Common.isIPad) {
        [self.navigationController pushViewController:serverController animated:YES];
    } else {
       UINavigationController *navController = [[UINavigationController alloc] initWithRootViewController:serverController];
       [navController setModalPresentationStyle:UIModalPresentationCurrentContext];
       [navController setModalTransitionStyle:UIModalTransitionStyleCoverVertical];
       [self presentViewController:navController animated:YES completion:NULL];
    }
}

- (void)initSegmentedControl {
    if (!Common.isIPad) {
        return;
    }
    
    if (self.sourceItems.count) {
        _segmentedControl = [[UISegmentedControl alloc] 
                             initWithItems:[NSArray arrayWithObjects:
                                            [Common localizedString:@"Operational Panel" withLocalisationPrefix:@"ServerMenuListViewController"],
                                            [Common localizedString:@"Messages Panel"
                                             withLocalisationPrefix:@"ServerMenuListViewController"],
                                            [Common localizedString:@"Status Panel"
                                             withLocalisationPrefix:@"ServerMenuListViewController"]
                                            , nil]];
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
    NSInteger idx = [self.sourceItems indexOfObject:self.selectedItem];
    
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
                            self.title, ((Server *)self.selectedItem).title];
    [[currentVCItem leftBarButtonItem] setTitle:buttonText];
    
    // Tell new view controller to use left bar button item of current nav item 
    [[viewController navigationItem] setLeftBarButtonItem:[currentVCItem leftBarButtonItem] animated:YES];
    
    // Remove the bar button item from the current view controller's nav item
    [currentVCItem setLeftBarButtonItem:nil animated:YES];
}

#pragma mark - Actions
- (void)refreshData {
    // TODO: this is actual a server call (network!) : do indicators!
    // start indicators
    // call async data fetch
    
    if (!_dataRefreshStarted) {
        _dataRefreshStarted = YES;
        [[UIApplication sharedApplication] pushNetworkActivity];
        self.sourceItems = [[OperationsStore sharedStore] fetchLocalServerList];
        [[self tableView] reloadData];
        _dataChanged = NO;
        _dataRefreshStarted = NO;
        [[UIApplication sharedApplication] popNetworkActivity];
    }
}

- (void)refreshView {
    // refresh view after get back from network call
    if (self.sourceItems.count) {
        self.tableView.scrollEnabled = YES;
    } else {
        self.tableView.scrollEnabled = NO;
    }

    [self initSegmentedControl];
    [self initNavigationBar];
    
    [self setSavedServerAsSelectedItem];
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
                OperationsMenu *operationsMenu = [[OperationsMenu alloc] initWithServer: self.selectedItem];
                OperationsPanelViewController *operationsViewController = [[OperationsPanelViewController alloc] 
                                                                               initWithOperationsMenu:operationsMenu 
                                                                               andStyle:UITableViewStyleGrouped];    
                [[operationsViewController navigationItem] setTitleView:_segmentedControl];
                [_segmentedControl setSelectedSegmentIndex:0];
                _detailsViewController = operationsViewController;
                break;
            }
            case 1: {
                MessagesPanelViewController *messageViewController = [[MessagesPanelViewController alloc]
                                                                      initWithServer:self.selectedItem];
                [[messageViewController navigationItem] setTitleView:_segmentedControl];
                [_segmentedControl setSelectedSegmentIndex:1];
                _detailsViewController = messageViewController;
                break;
            }
            case 2: {
                StatusPanelViewController *statusViewController = [[StatusPanelViewController alloc]
                                                                   initWithServer: self.selectedItem];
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

#pragma mark - ServerListViewControllerDelegate
- (void)serverlistViewController:(ServerListViewController *)serverListViewController changedServerSelection:(BOOL)changed {
    if ([self.presentedViewController isEqual:serverListViewController.navigationController]) {
        [self dismissViewControllerAnimated:YES completion:NULL];
    } else {
        [serverListViewController.navigationController popViewControllerAnimated:YES];
    }
    
    if (changed) {
        [self refreshData];
        [self refreshView];
    }
}

#pragma mark - Table view data source
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return [self.sourceItems count];
}

- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath {
    if (editingStyle == UITableViewCellEditingStyleDelete) {
        Server *selectedServer = [self.sourceItems objectAtIndex:[indexPath row]];
        NSString *lastServerName = [[SettingsStoreUserDefaults sharedStore] objectForKey:kLastServerName];
        if ([selectedServer.serverName isEqualToString:lastServerName]) {
            [[SettingsStoreUserDefaults sharedStore] setObject:nil forKey:kLastServerName];
            [[SettingsStoreUserDefaults sharedStore] synchronize];
        }
        
        [self.sourceItems removeObject:selectedServer];
        [tableView deleteRowsAtIndexPaths:[NSArray arrayWithObject:indexPath] withRowAnimation:UITableViewRowAnimationLeft];
        _dataChanged = YES;
    }
}

- (UITableViewCellEditingStyle)tableView:(UITableView *)tableView editingStyleForRowAtIndexPath:(NSIndexPath *)indexPath { 
    return UITableViewCellEditingStyleDelete;
}  

- (void)tableView:(UITableView *)tableView moveRowAtIndexPath:(NSIndexPath *)sourceIndexPath toIndexPath:(NSIndexPath *)destinationIndexPath {
    [self.sourceItems moveObjectFromIndex:[sourceIndexPath row]
                       toIndex:[destinationIndexPath row]];
    _dataChanged = YES;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    ServerMenuCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    // TODO: use this, if we want to edit a Server!
    //cell.accessoryType = UITableViewCellAccessoryDetailDisclosureButton;
    if (![self splitViewController]) {
        cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
    }
    
    Server *server = [self.sourceItems objectAtIndex:[indexPath row]];
    [[cell statusImageView] setImage:[self imageForServerStatus:server.status]];
    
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

- (UIImage *)imageForServerStatus:(ServerStatus)serverStatus {
    UIImage *result;
    switch (serverStatus) {
        case ServerStatusOK:{
            result = [UIImage imageNamed:@"server_status_icon_green"];
            break;
        }
        case ServerStatusWarning:{
            result = [UIImage imageNamed:@"server_status_icon_yellow"];
            break;
        }
        case ServerStatusError:{
            result = [UIImage imageNamed:@"server_status_icon_red"];
            break;
        }


    }
    return result;
}

- (void)selectServerAtIndexPath:(NSIndexPath *)indexPath {
    Server *currentServer = [self.sourceItems objectAtIndex:[indexPath row]]; 
    self.selectedItem = currentServer;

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
    // if there is no server choosen, than we don't want to see an empty detail view in Portrait mode
    if (Common.isIPad && !self.selectedItem) {
        return UIInterfaceOrientationIsLandscape(interfaceOrientation);
    }
    return [super shouldAutorotateToInterfaceOrientation:interfaceOrientation];    
}

@end
