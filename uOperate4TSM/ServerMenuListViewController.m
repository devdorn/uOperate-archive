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
#import "Servers.h"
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

#import "SVProgressHUD.h"

#define kLastServerName @"LastServerName"
#define kLastPanelIndex @"LastPanelIndex"

@interface ServerMenuListViewController  () {
    UIViewController<UISplitViewControllerDelegate>  *_detailsViewController;
    BOOL _dataRefreshStarted;
    BOOL _dataChanged;
    BOOL _chooseServerDialogAlreadyOpen;
    BOOL _initView;
}
@property (nonatomic, readonly) BOOL canAutorotate;

@end


@implementation ServerMenuListViewController

- (id)initWithStyle:(UITableViewStyle)style {
    self = [super initWithStyle:style];
    if (self) {
        self.title = @"TSM Server";
        self.tableView.rowHeight = ServerMenuCell.rowHeight;
        self.tableView.backgroundView = [[UTThemeManager sharedTheme] backgroundImageViewForServerMenu];
    }
    return self;
}

- (void)viewDidLoad{
    [super viewDidLoad];
    
    UINib *nib = [UINib nibWithNibName:ServerMenuCell.nibName bundle:nil];
    [[self tableView] registerNib:nib forCellReuseIdentifier:ServerMenuCell.cellIdentifier];
    
    _initView = YES;
    
    [self initToolbar];
    [self refreshData];
    
    _initView = NO;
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
    UIBarButtonItem *settingsButton = [[UTThemeManager sharedTheme] settingsBarButtonWithTarget:self action:@selector(showSettings:)];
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
                      initWithImage:[[UTThemeManager sharedTheme]addBarButtonImageForState:UIControlStateNormal]
                      style:UIBarButtonItemStylePlain
                      target:self
                      action:@selector(showAddServerDialog:)];
    
    [[self navigationItem] setRightBarButtonItem:self.addButton];
}

- (void)saveServerList{
    [[OperationsStore sharedStore] saveServerListAsUserDefault:self.sourceItems];
}

#pragma mark -

- (void)edit:(id)sender {
    [self setEditing:YES animated:YES];
    [self.navigationItem setLeftBarButtonItem:self.doneButton animated:NO];
    [self.navigationItem setRightBarButtonItem:nil animated:YES];
}

- (void)done:(id)sender {
    [self setEditing:NO animated:YES];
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
     [self.navigationItem setRightBarButtonItem:self.addButton animated:YES];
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
    if (Common.isIPad) {
        // UIInterfaceOrientationIsPortrait(self.interfaceOrientation) &&
        // TODO: in iOS, the method of presenting a new Viewcontroller (in UIInterfaceOrientationIsPortrait)  crashes, so we just put theServerlist in the current NavigationController since we find a solution....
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
                            self.title, (((Server *)self.selectedItem).title) ?: @"-"];
    
    [[currentVCItem leftBarButtonItem] setTitle:buttonText];
    
    // Tell new view controller to use left bar button item of current nav item
    [[viewController navigationItem] setLeftBarButtonItem:[currentVCItem leftBarButtonItem] animated:YES];
    
    // Remove the bar button item from the current view controller's nav item
    [currentVCItem setLeftBarButtonItem:nil animated:YES];
}

- (void)showProgressHud:(BOOL)show {
    if (_initView) {
        if (show) {
            [SVProgressHUD show];
        } else {
            [SVProgressHUD dismiss];
        }
    } else {
        [SVProgressHUD dismiss];
    }
}

#pragma mark - Actions
- (void)refreshData {
    if (_initView) {
        Servers *servers = [[OperationsStore sharedStore] loadLocalServers];
        self.sourceItems = servers.list;
        [[self tableView] reloadData];
    }
    
    if (!_dataRefreshStarted) {
        _dataRefreshStarted = YES;
        [self showProgressHud:YES];
        [[OperationsStore sharedStore] loadLocalServerListWithRequestIdentifier:self andBlock:^(id data, NSError *error) {
            if (!error) {
                [self showProgressHud:NO];
                [self doneLoadingTableViewData];
                self.sourceItems = data;
                _dataChanged = NO;
                _dataRefreshStarted = NO;
                [[self tableView] reloadData];
                [self refreshView];
            } else {
                [self showProgressHud:NO];
                [self doneLoadingTableViewData];
                _dataChanged = NO;
                _dataRefreshStarted = NO;
                UTAlertView *alert = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{
                    [self refreshView];
                }];
                [alert show];
            }
        }];
    }
}

- (void)reloadTableViewDataSource {
    [super reloadTableViewDataSource];
    [self refreshData];
}

- (void)refreshView {
    // refresh view after get back from network call
    [self initSegmentedControl];
    [self initNavigationBar];
    
    [self setSavedServerAsSelectedItem];

    if (self.sourceItems.count) {
        self.tableView.scrollEnabled = YES;
    } else {
        self.tableView.scrollEnabled = NO;
        // no server, choose one!
        if (!_chooseServerDialogAlreadyOpen) {
            _chooseServerDialogAlreadyOpen = YES;
            [self showAddServerDialog:self];
        }
    }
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
    _chooseServerDialogAlreadyOpen = NO;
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
    // disable swipe to delete, because we loose selection
    // TODO: research, why we loose selection for swipe to delete!
    if (self.isEditing) {
        return UITableViewCellEditingStyleDelete;
    }
    return UITableViewCellEditingStyleNone;
}

- (void)tableView:(UITableView *)tableView moveRowAtIndexPath:(NSIndexPath *)sourceIndexPath toIndexPath:(NSIndexPath *)destinationIndexPath {
    [self.sourceItems moveObjectFromIndex:[sourceIndexPath row]
                       toIndex:[destinationIndexPath row]];
    _dataChanged = YES;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    ServerMenuCell *cell = [tableView dequeueReusableCellWithIdentifier:ServerMenuCell.cellIdentifier];
    
    Server *server = [self.sourceItems objectAtIndex:[indexPath row]];
    [cell setStatusAppearanceForServerStatus:server.status];
    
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


- (void)loadView {
    [super loadView];
    // we need this to get the same top space, as the OperationItemTables (see BaseOperationItemListViewController...) on the right
    // side of the split view
    if (Common.isIPad) {
        self.tableView.tableHeaderView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, 4.0f)];
    }
}

- (BOOL)canAutorotate {
    return (self.selectedItem != nil);
}

#pragma mark -
// iOS6
- (BOOL)shouldAutorotate {
    return self.canAutorotate;
}

// iOS6
- (NSUInteger)supportedInterfaceOrientations {
    if (!self.canAutorotate && Common.isIPad) {
        return UIInterfaceOrientationMaskLandscape;
    }
    return [super supportedInterfaceOrientations];
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    // if there is no server choosen, than we don't want to see an empty detail view in Portrait mode
    if (!self.canAutorotate && Common.isIPad) {
        return UIInterfaceOrientationIsLandscape(interfaceOrientation);
    }
    return [super shouldAutorotateToInterfaceOrientation:interfaceOrientation];
}

@end
