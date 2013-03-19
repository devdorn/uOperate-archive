//
//  ServerGroupListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 19.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "ServerGroupListViewController.h"
#import "ServerGroup.h"

@implementation ServerGroupListViewController

- (id)init {
    self = [super init];
    if (self) {
        self.sourceItemClass = [ServerGroup class];
        self.title = [Common localizedString:@"ServerGroups" withLocalisationPrefix:@"ServerGroupListViewController"];
        [self initSortView];
    }
    return self;
}

#pragma mark - OperationItemActionParametersViewControllerDelegate

- (void)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController needsDataForOperationItemActionParameter:(OperationItemActionParameter *)parameter
                                          withBlock:(void (^)(id data, NSError * error))block {
    
    if ([Common string:parameter.dataSourceKey isEqualToString:kDataSourceKeyGroupMemberNameList]) {
        [[OperationsStore sharedStore] loadOperationItemsForServer:self.currentServer
                                              withOperationItemTyp:OperationItemTypeGroupMemberName
                                                 withRequestFilter:nil
                                             withRequestIdentifier:self
                                                          andBlock:^(id data, NSUInteger recordCount, NSUInteger maxFilteredRecordCount, NSError *error)
         {
             block(data, error);
         }];
    } else {
        block(nil, [self errorForWrongDataSourceKey:parameter.dataSourceKey]);
    }
}

#pragma mark - TableView

- (NSInteger)maximumSelectionCount {
    return self.sourceItems.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *superCell = [super tableView:tableView cellForRowAtIndexPath:indexPath];
    if (superCell) {
        return superCell;
    }
    
    OperationItemCell *cell = [tableView dequeueReusableCellWithIdentifier:OperationItemCell.cellIdentifier];
    
    [cell setDelegate:self];
    [cell setAccessoryType:UITableViewCellAccessoryCheckmark];
    
    ServerGroup *serverGroup = [[self sourceItems] objectAtIndex:[indexPath row]];
    cell.accessibilityLabel = serverGroup.title;
    cell.accessibilityValue = [Common accessibilityValueForObject:serverGroup staticValue:nil];
    
    [[cell headlineLabel]setText:serverGroup.groupName];
    [[cell subline1Label]setText:serverGroup.groupDescription];
    [[cell subline2Label]setText:serverGroup.groupMembersAsFormatedString];
    
    if ([[self selectedItems] containsObject:serverGroup]) {
        [self selectCell:cell];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];
        [self deselectCell:cell];
    }
    
    return cell;
}

@end
