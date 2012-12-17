//
//  ServerListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 31.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "TsmServerListViewController.h"
#import "OperationsStore.h"
#import "TsmServer.h"
#import "SVProgressHUD.h"

@interface TsmServerListViewController () {
    BOOL _canAutorotate;
}
@end

@implementation TsmServerListViewController

- (id)initWithSelectedServers:(NSMutableArray *)selectedServers andStyle:(UITableViewCellStyle)style {
    self = [super initWithStyle:style];
    if (self) {
        self.title = [Common localizedStringWithLocalisationPrefix:@"ServerListViewController.title"];
        self.tableView.rowHeight = OperationItemCell.rowHeight;
        self.showAlternateCellColoring = YES;
        self.tableView.separatorStyle = UITableViewCellSeparatorStyleNone;

        self.selectedItems = [[NSMutableArray alloc] initWithArray:selectedServers copyItems:YES];
        self.doneButton.enabled =  (self.selectedItems.count > 0);
        _canAutorotate = (self.selectedItems.count > 0);
    }
    return self;
}

- (id)initWithStyle:(UITableViewStyle)style {
    return [self initWithSelectedServers:nil andStyle:style];
}

- (void)refreshData {
    if (self.isLoading) return;
    
    [SVProgressHUD show];
    self.loading = YES;
    [[OperationsStore sharedStore] loadServersWithRequestIdentifier:self andBlock:^(id data, NSError *error) {
        if (!error) {
            self.loading = NO;
            self.sourceItems = data;
            [[self tableView] reloadData];
            [SVProgressHUD dismiss];
        } else {
            self.loading = NO;
            [SVProgressHUD dismiss];
            UTAlertView *alert = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{
                [self cancel:self];
            }];
            [alert show];
        }
    }];
}

- (void)cancelRequest {
    self.loading = NO;
    [SVProgressHUD dismiss];
    [[OperationsStore sharedStore]cancelRequestWithRequestIdentifier:self];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    if (Common.isIPad) {
        [[self navigationController] setToolbarHidden:NO animated:YES];
    }
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    // We use the "OperationItemCell"
    UINib *nib = [UINib nibWithNibName:OperationItemCell.nibName bundle:nil];
    
    // Register this NIB which contains the cell
    [[self tableView] registerNib:nib forCellReuseIdentifier:OperationItemCell.cellIdentifier];
    
    self.cancelButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemCancel
                                                                      target:self
                                                                      action:@selector(cancel:)];
    self.cancelButton.accessibilityLabel = @"Cancel adding server";
    [[self navigationItem] setLeftBarButtonItem:self.cancelButton animated:YES];
    
    self.doneButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone
                                                                    target:self
                                                                    action:@selector(done:)];
    self.doneButton.accessibilityLabel = @"Done adding server";
    
    [[self navigationItem] setRightBarButtonItems:[NSArray arrayWithObjects:self.doneButton, nil]
                                         animated:YES];
    
    [self refreshData];
}

- (void)endDialogWithBOOL:(BOOL)changed {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(ServerListViewControllerDelegate)]) {
        [self.delegate serverlistViewController:self changedServerSelection:changed];
    } else {
        if (self.parentViewController) {
            [self.parentViewController dismissViewControllerAnimated:YES completion:NULL];
        } else {
            [[self navigationController] popViewControllerAnimated:YES];
        }
    }
}

- (void)cancel:(id)sender {
    [self cancelRequest];
    [self endDialogWithBOOL:NO];
}

- (void)done:(id)sender {
    [[OperationsStore sharedStore] saveServerListAsUserDefault:self.selectedItems];
    [self endDialogWithBOOL:YES];
}

#pragma mark - OperationItemCellDelegate
- (NSIndexPath *)indexPathForCell:(UITableViewCell *)cell {
    return [[self tableView] indexPathForCell:cell];
}

// we don't need this information, only for the delegate
- (void)showItemInfo:(id)sender forCellAtIndexPath:(NSIndexPath *)indexPath {}
- (void)showItemProcessesInfo:(id)sender forCellAtIndexPath:(NSIndexPath *)indexPath {}

#pragma mark - Table view data source
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    UITableViewCell *messageCell = [self handleMessageCell];
    if (messageCell) {
        return messageCell;
    }
    
    OperationItemCell *cell = [tableView dequeueReusableCellWithIdentifier:OperationItemCell.cellIdentifier];
    [cell setAccessoryType:UITableViewCellAccessoryCheckmark];
    [cell setHideInfoButton:YES];
    [cell setHideProcessIndicatorButton:YES];
    cell.delegate = self;
    
    TsmServer *server = [self.sourceItems objectAtIndex:[indexPath row]];
    cell.accessibilityLabel = server.title;
    
    [[cell headlineLabel] setText:[server title]];
    [[cell subline1Label] setText:[server hostName]];
    
    NSMutableArray *roleTexts = [NSMutableArray array];
    for (id obj in [server roles]) {
        TsmServerRole role = [obj intValue];
        [roleTexts addObject:[TsmServer serverRoleToString:role]];
    }
    
    [[cell subline2Label] setText:[roleTexts componentsJoinedByString:@", "]];
    
    if ([[self selectedItems] containsObject:server]) {
        [self selectCell:cell];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];
        [self deselectCell:cell];
    }
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    TsmServer *selectedServer = [[self sourceItems] objectAtIndex:indexPath.row];
    
    [self selectTableViewCellForCurrentItem:selectedServer
                    forMaxiumSelectionCount:[self.sourceItems count]
                                atIndexPath:indexPath];

    self.doneButton.enabled =  (self.selectedItems.count > 0);
}

- (void)dealloc {
    self.delegate = nil;
}

#pragma mark -
// iOS6
- (BOOL)shouldAutorotate {
    return _canAutorotate;
}

// iOS6
- (NSUInteger)supportedInterfaceOrientations {
    if (!_canAutorotate && Common.isIPad) {
        return UIInterfaceOrientationMaskLandscape;
    }
    return [super supportedInterfaceOrientations];
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    // if there is no server choosen, than we don't want to see an empty detail view in Portrait mode
    if (!_canAutorotate && Common.isIPad) {
        return UIInterfaceOrientationIsLandscape(interfaceOrientation);
    }
    return [super shouldAutorotateToInterfaceOrientation:interfaceOrientation];
}

@end
