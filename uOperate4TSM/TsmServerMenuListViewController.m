//
//  ServerListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 08.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "TsmServerMenuListViewController.h"
#import "OperationsStore.h"
#import "TsmServer.h"
#import "TsmServers.h"
#import "ServerMenuCell.h"

#import "OperationsMenu.h"
#import "OperationsPanelViewController.h"
#import "MessagesPanelViewController.h"
#import "StatusPanelViewController.h"
#import "SettingsListViewController.h"
#import "PanelsMenuListViewController.h"

#import "SettingsStoreUserDefaults.h"
#import "TsmServerListViewController.h"
#import "EmptyPanelViewController.h"

#import "SVProgressHUD.h"

#define kLastServerId @"LastServerId"
#define kLastPanelIndex @"LastPanelIndex"

@interface TsmServerMenuListViewController  () {
    UIViewController<UISplitViewControllerDelegate>  *_detailsViewController;
    BOOL _dataRefreshStarted;
    BOOL _dataChanged;
    BOOL _chooseServerDialogAlreadyOpen;
    BOOL _panelLoaded;
}
@property (nonatomic, readonly) BOOL canAutorotate;
@end

@implementation TsmServerMenuListViewController

- (id)initWithStyle:(UITableViewStyle)style {
    self = [super initWithStyle:style];
    if (self) {
        self.title = [Common localizedString:@"title" withLocalisationPrefix:@"TsmServerMenuListViewController"];
        self.tableView.rowHeight = ServerMenuCell.rowHeight;
        self.tableView.backgroundView = [[UTThemeManager sharedTheme] backgroundImageViewForServerMenu];
    }
    return self;
}

- (void)viewDidLoad{
    [super viewDidLoad];
    
    UINib *nib = [UINib nibWithNibName:ServerMenuCell.nibName bundle:nil];
    [[self tableView] registerNib:nib forCellReuseIdentifier:ServerMenuCell.cellIdentifier];
    
    [self initToolbar];
    [self refreshDataWithPull:NO];
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [[self navigationController] setToolbarHidden:NO animated:YES];
    [self selectCurrentServerTableViewCell];
}

- (void)setSavedServerAsSelectedItem {
    // select the current saved server in the table
    if (Common.isIPad) {
        TsmServer *savedServer;
        
        if(self.sourceItems.count) {
            NSString *lastServerId = [[SettingsStoreUserDefaults sharedStore] objectForKey:kLastServerId];
            if (lastServerId) {
                savedServer = [OperationsStore serverWithId:lastServerId fromDataSource:self.sourceItems];
            }
            
            if (!savedServer) {
                savedServer = [self.sourceItems objectAtIndex:0];
            }
        }

        // reopen panels if the selection changed
        BOOL reopenPanels = ![self.selectedItem isEqual:savedServer];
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
    settingsButton.accessibilityLabel = @"Settings";
    [self setToolbarItems:[NSArray arrayWithObject:settingsButton]];
}

- (void)initNavigationBar {
    // Left side
    if (!self.editButton) {
        self.editButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemEdit target:self action:@selector(edit:)];
        self.editButton.accessibilityLabel = @"Edit server list";
    }
    
    if (!self.doneButton) {
        self.doneButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone target:self action:@selector(done:)];
        self.doneButton.accessibilityLabel = @"Done edit server list";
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
    self.addButton.accessibilityLabel = @"Add server";
    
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
        [self refreshView];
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
    TsmServerListViewController *serverController = [[TsmServerListViewController alloc]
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
                                            [Common localizedString:@"Operational Panel" withLocalisationPrefix:@"TsmServerMenuListViewController"],
                                            [Common localizedString:@"Messages Panel"
                                             withLocalisationPrefix:@"TsmServerMenuListViewController"],
                                            [Common localizedString:@"Status Panel"
                                             withLocalisationPrefix:@"TsmServerMenuListViewController"]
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
    if (!self.selectedItem || !self.sourceItems.count) {
        return;
    }
    
    NSInteger idx = [self.sourceItems indexOfObject:self.selectedItem];
    
    NSIndexPath *indexPath = [NSIndexPath indexPathForRow:idx inSection:0];
    // show the selection
    [[self tableView] selectRowAtIndexPath:indexPath animated:NO
                            scrollPosition:UITableViewScrollPositionNone];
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
                            self.title, (((TsmServer *)self.selectedItem).title) ?: @"-"];
    
    [[currentVCItem leftBarButtonItem] setTitle:buttonText];
    
    // Tell new view controller to use left bar button item of current nav item
    [[viewController navigationItem] setLeftBarButtonItem:[currentVCItem leftBarButtonItem] animated:YES];
    
    // Remove the bar button item from the current view controller's nav item
    [currentVCItem setLeftBarButtonItem:nil animated:YES];
}

#pragma mark - Actions
- (void)refreshDataWithPull:(BOOL)pullToRefresh {
    if (!pullToRefresh) {
        TsmServers *servers = [[OperationsStore sharedStore] loadLocalServers];
        self.sourceItems = servers.list;
        [[self tableView] reloadData];
    }
    
    if (!_dataRefreshStarted) {
        _dataRefreshStarted = YES;
        if (!pullToRefresh) {
            [SVProgressHUD show];
        }
        [[OperationsStore sharedStore] loadLocalServerListWithRequestIdentifier:self andBlock:^(id data, NSError *error) {
            if (!error) {
                if (pullToRefresh) {
                    [self doneLoadingTableViewData];
                } else {
                    [SVProgressHUD dismiss];
                }
                self.sourceItems = data;
                _dataChanged = NO;
                _dataRefreshStarted = NO;
                [[self tableView] reloadData];
                [self refreshView];
            } else {
                if (pullToRefresh) {
                    [self doneLoadingTableViewData];
                } else {
                    [SVProgressHUD dismiss];
                }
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
    [self refreshDataWithPull:YES];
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
    _panelLoaded = NO;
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
                OperationsPanelViewController *operationsViewController = [[OperationsPanelViewController alloc]
                                  initWithServer:self.selectedItem andStyle:UITableViewStyleGrouped];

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
        _panelLoaded = YES;
    }
}

#pragma mark - ServerListViewControllerDelegate
- (void)serverlistViewController:(TsmServerListViewController *)serverListViewController changedServerSelection:(BOOL)changed {
    _chooseServerDialogAlreadyOpen = NO;
    if ([self.presentedViewController isEqual:serverListViewController.navigationController]) {
        [self dismissViewControllerAnimated:YES completion:NULL];
    } else {
        [serverListViewController.navigationController popViewControllerAnimated:YES];
    }
    
    if (changed) {
        [self refreshDataWithPull:NO];
    }
}

#pragma mark - Table view data source

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return [self.sourceItems count];
}

- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath {
    if (editingStyle == UITableViewCellEditingStyleDelete) {
        TsmServer *selectedServer = [self.sourceItems objectAtIndex:[indexPath row]];
        NSString *lastServerId = [[SettingsStoreUserDefaults sharedStore] objectForKey:kLastServerId];
        if ([selectedServer.itemId isEqualToString:lastServerId]) {
            [[SettingsStoreUserDefaults sharedStore] setObject:nil forKey:kLastServerId];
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
    
    TsmServer *server = [self.sourceItems objectAtIndex:[indexPath row]];
    [cell setStatusAppearanceForServerStatus:server.status];

    cell.accessibilityLabel = server.title;

    [[cell headlineLabel] setText:[server title]];
    [[cell subline1Label] setText:[server hostName]];
    
    NSMutableArray *roleTexts = [NSMutableArray array];
    for (id obj in [server roles]) {
        TsmServerRole role = [obj intValue];
        [roleTexts addObject:[TsmServer serverRoleToString:role]];
    }
    
    [[cell subline2Label] setText:[roleTexts componentsJoinedByString:@", "]];
    
    return cell;
}

- (void)selectServerAtIndexPath:(NSIndexPath *)indexPath {
    TsmServer *currentServer = [self.sourceItems objectAtIndex:[indexPath row]]; 

    [[SettingsStoreUserDefaults sharedStore] setObject:[currentServer itemId] forKey:kLastServerId];
    [[SettingsStoreUserDefaults sharedStore] synchronize];
    
    if (![self splitViewController]){
        PanelsMenuListViewController *panelsMenuController = [[PanelsMenuListViewController alloc] initWithServer:currentServer andStyle:UITableViewStyleGrouped];
        [[self navigationController] pushViewController:panelsMenuController animated:YES];
    } else {
        self.selectedItem = currentServer;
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
