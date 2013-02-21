//
//  StoragePoolsMenuViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.02.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "StoragePoolsMenuViewController.h"
#import "SVProgressHUD.h"
#import "OperationsStore.h"
#import "OperationsMenuCell.h"
#import "StoragePoolVolumeListViewController.h"

@implementation StoragePoolsMenuViewController

- (id)init {
    self = [super initWithStyle:UITableViewStyleGrouped];
    if (self) {
        self.title = [Common localizedString:@"StoragePools" withLocalisationPrefix:@"StoragePoolsMenuViewController"];
    }
    return self;
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [[self navigationController] setToolbarHidden:YES animated:YES];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self refreshData];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [self cancelRefreshData];
}

- (void)cancelRefreshData {
    self.loading = NO;
    [SVProgressHUD dismiss];
    [[OperationsStore sharedStore]cancelRequestWithRequestIdentifier:self];
}

- (void)refreshData {
    if (self.isLoading) return;
    if (self.currentServer.status == TsmServerStatusError) return;
    
    [SVProgressHUD show];
    self.loading = YES;
    [[OperationsStore sharedStore] loadOperationItemsForServer:self.currentServer
                                          withOperationItemTyp:OperationItemTypeStoragePool
                                             withRequestFilter:nil
                                         withRequestIdentifier:self
                                                      andBlock:^(id data, NSUInteger maxRecordCount, NSUInteger maxFilteredRecordCount, NSError *error) {
      if (!error) {
          self.sourceItems = data;
          [[self tableView] reloadData];
          [SVProgressHUD dismiss];
      } else {
          [SVProgressHUD dismiss];
          UTAlertView *alert = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{ }];
          [alert show];
      }
  }];
}

#pragma mark - Table view data source

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    UIView *headerView =  [UTThemeManager tableView:self.tableView viewForHeaderWithSectionTitle:[self tableView:tableView titleForHeaderInSection:section]];
    if (Common.isIPad) {
        UILabel *titleLabel =  (UILabel *)[headerView viewWithTag:150471];
        if (titleLabel) {
            titleLabel.frame = CGRectMake(titleLabel.frame.origin.x + 10.0f, titleLabel.frame.origin.y, titleLabel.frame.size.width, titleLabel.frame.size.height);
        }
    }
    return headerView;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.sourceItems.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *cellIdentifier = @"MenuCell";
    OperationsMenuCell *cell = [tableView dequeueReusableCellWithIdentifier:cellIdentifier];
    
    if(cell == nil){
        cell = [[OperationsMenuCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:cellIdentifier];
        [cell setAccessoryType:UITableViewCellAccessoryDisclosureIndicator];
    }
    
    [[cell textLabel] setText: [[self.sourceItems objectAtIndex:indexPath.row] title]];
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    StoragePoolVolumeListViewController *controller = [[StoragePoolVolumeListViewController alloc] initWithStoragePool:[self.sourceItems objectAtIndex:indexPath.row]];
   [[self navigationController] pushViewController:controller animated:YES];
    [tableView deselectRowAtIndexPath:indexPath animated:NO];
}

@end
