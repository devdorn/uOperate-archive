//
//  StoragePoolSpaceTriggerViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 08.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "StoragePoolSpaceTriggerListViewController.h"
#import "StoragePoolSpaceTrigger.h"

@implementation StoragePoolSpaceTriggerListViewController
- (id)initWithStoragePool:(StoragePool *)storagePool {
    self = [super init];
    if (self) {
        self.currentStoragePool = storagePool;
        self.currentServer = storagePool.server;
        self.sourceItemClass = [StoragePoolSpaceTrigger class];
        self.title =
        [NSString stringWithFormat:@"%@ (%@)",[Common localizedString:@"StoragePoolSpaceTriggers"
                                               withLocalisationPrefix:@"StoragePoolSpaceTriggerListViewController"], storagePool.storagePoolName];
        
        [self initSortView];
    }
    return self;
}

#pragma mark - OperationItemActionParametersViewControllerDelegate

- (BOOL)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController evaluateOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction withChangedParameter:(OperationItemActionParameter *)parameter{
    
    BOOL result = [super operationItemActionParametersViewController:actionParametersViewController evaluateOperationItemActionParametersOfOperationItemAction:operationItemAction withChangedParameter:parameter];
    return result;
}

- (void)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController needsDataForOperationItemActionParameter:(OperationItemActionParameter *)parameter
                                          withBlock:(void (^)(id data, NSError * error))block {
    
    if ([Common string:parameter.dataSourceKey isEqualToString:kDataSourceKeyStoragePoolList]) {
        [[OperationsStore sharedStore] loadOperationItemsForServer:self.currentServer
                                              withOperationItemTyp:OperationItemTypeStoragePool
                                                 withRequestFilter:nil
                                             withRequestIdentifier:self
                                                          andBlock:^(id data, NSUInteger recordCount, NSUInteger maxFilteredRecordCount, NSError *error)
         {
             NSMutableArray *filteredData;
             if (!error) {
                 // Filter data depending on current action and parameter (case insensitive ;))
                 NSString *actionName = actionParametersViewController.operationItemAction.name;
                 if ([Common string:actionName isEqualToString:@"DEFine SPACETrigger STG"]
                     || [Common string:actionName isEqualToString:@"UPDate SPACETrigger"]) {

                     id firstFilter =  [[Common filterArray:data withKey:@"deviceClassName" withOrValues:@[@"FILE", @"DISK"]] mutableCopy];
                     
                     filteredData =  [[Common filterArray:firstFilter withKey:@"reclamationType" hasValue:@"THRESHold"] mutableCopy];
                 }
             }
             block(filteredData, error);
         }];
    } else {
        block(nil, [self errorForWrongDataSourceKey:parameter.dataSourceKey]);
    }
}


#pragma mark - Overrides
- (void)fetchOperationItemsWithBlock:(void (^)(id data))block {
    [[OperationsStore sharedStore] loadStoragePoolSpaceTriggersForServer:self.currentServer
                                                   withStoragePool:self.currentStoragePool
                                                 withRequestFilter:self.requestFilterForReload
                                             withRequestIdentifier:self
                                                          andBlock:^(id data, NSUInteger maxRecordCount,
                                                                     NSUInteger maxFilteredRecordCount, NSError *error)
     {
         if (!error) {
             self.maxRecordCount = maxRecordCount;
             self.maxFilteredRecordCount = maxFilteredRecordCount;
             if (block) {
                 block(data);
             }
         } else {
             [SVProgressHUD dismiss];
             self.maxRecordCount = 0;
             self.maxFilteredRecordCount = 0;
             UTAlertView *alert = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{
                 if (block) {
                     block(data);
                 }
             }];
             [alert show];
         }
     }];
}

- (NSArray *)operationItemActionsForSelectedOperationItems {
    self.currentActions = [StoragePoolSpaceTrigger operationItemActionsForOperationItems:self.selectedItems withStoragePool:self.currentStoragePool andVersion:self.currentServer.version];
    return self.currentActions;
}

#pragma mark - TableView

- (NSInteger)maximumSelectionCount {
    return [self.sourceItems count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    UITableViewCell *messageCell = [self handleMessageCell];
    if (messageCell) {
        return messageCell;
    }
    
    UITableViewCell *loadMoreCell = [self handleLoadMoreCellWithIndexPath:indexPath];
    if (loadMoreCell) {
        return loadMoreCell;
    }
    
    OperationItemCell *cell = [tableView dequeueReusableCellWithIdentifier:OperationItemCell.cellIdentifier];
    
    [cell setDelegate:self];
    [cell setAccessoryType:UITableViewCellAccessoryCheckmark];
    
    StoragePoolSpaceTrigger *storagePoolSpaceTrigger = [[self sourceItems] objectAtIndex:[indexPath row]];
    cell.accessibilityLabel = storagePoolSpaceTrigger.title;
    
    NSMutableString *aVal = [[Common accessibilityValueForObject:storagePoolSpaceTrigger staticValue:nil] mutableCopy];
    // we need aditional Information from StoragePool to test volume
    [aVal appendFormat: @";storagePoolType=%@", self.currentStoragePool.storagePoolType];
    //    [aVal appendFormat: @";deviceClassName=%@", self.currentStoragePool.deviceClassName];
    [aVal appendFormat: @";deviceClassAccessStrategie=%u", self.currentStoragePool.deviceClassAccessStrategie];
    [aVal appendFormat: @";reclamationType=%@", self.currentStoragePool.reclamationType];
    
    cell.accessibilityValue = aVal;

    [[cell headlineLabel]setText:storagePoolSpaceTrigger.storagePoolName];
    
    NSMutableArray *subline1Texts = [[NSMutableArray alloc]initWithObjects:
                                     [NSString stringWithFormat:@"Full(%%):%d", storagePoolSpaceTrigger.fullPercentage],
                                     [NSString stringWithFormat:@"Expansion(%%):%d", storagePoolSpaceTrigger.expansionPercentage], nil];
    [[cell subline1Label]setText:[subline1Texts componentsJoinedByString:@", "]];
    
    NSMutableArray *subline2Texts = [[NSMutableArray alloc]initWithObjects:
                                     [NSString stringWithFormat:@"Prefix:%@", storagePoolSpaceTrigger.expansionPrefix],
                                     nil];
    
    [[cell subline2Label]setText:[subline2Texts componentsJoinedByString:@", "]];
    
    if ([[self selectedItems] containsObject:storagePoolSpaceTrigger]) {
        [self selectCell:cell];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];
        [self deselectCell:cell];
    }
    
    return cell;
}
@end
