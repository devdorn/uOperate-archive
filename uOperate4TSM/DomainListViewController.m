//
//  DomainListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.04.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "DomainListViewController.h"
#import "Domain.h"

@implementation DomainListViewController

- (id)init {
    self = [super init];
    if (self) {
        self.sourceItemClass = [Domain class];
        self.title = [Common localizedString:@"Domains" withLocalisationPrefix:@"DomainListViewController"];
        [self initSortView];
    }
    return self;
}


#pragma mark - OperationItemActionParametersViewControllerDelegate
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
                 if ([Common string:actionName isEqualToString:@"DEFine DOmain"]
                     || [Common string:actionName isEqualToString:@"UPDate DOmain"]) {
                     // same dataformat
                     filteredData = [[Common filterArray:data withKey:@"storagePoolType" hasValue:@"activedata"] mutableCopy];
                 }
             }
             block(filteredData, error);
         }];
    } else {
        block(nil, [self errorForWrongDataSourceKey:parameter.dataSourceKey]);
    }
}

#pragma mark - TableView

- (NSInteger)maximumSelectionCount {
    return [self.sourceItems count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *superCell = [super tableView:tableView cellForRowAtIndexPath:indexPath];
    if (superCell) {
        return superCell;
    }
    
    OperationItemCell *cell = [tableView dequeueReusableCellWithIdentifier:OperationItemCell.cellIdentifier];
    
    [cell setDelegate:self];
    [cell setAccessoryType:UITableViewCellAccessoryCheckmark];
    
    Domain *domain = [[self sourceItems] objectAtIndex:[indexPath row]];
    cell.accessibilityLabel = domain.title;
    cell.accessibilityValue = [Common accessibilityValueForObject:domain staticValue:nil];
    
    [[cell headlineLabel]setText:domain.domainName];
    [[cell subline1Label]setText:domain.domainDescription];
    
    if ([[self selectedItems] containsObject:domain]) {
        [self selectCell:cell];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];
        [self deselectCell:cell];
    }
    
    return cell;
}

@end
