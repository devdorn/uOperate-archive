//
//  StoragePoolListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 14.01.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "StoragePoolListViewController.h"
#import "StoragePool.h"
#import "OperationItemAction.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"
#import "OperationItemActionParameterComplexValue.h"

@implementation StoragePoolListViewController

- (id)init {
    self = [super init];
    if (self) {
        self.sourceItemClass = [StoragePool class];
        self.title = [Common localizedString:@"StoragePools" withLocalisationPrefix:@"StoragePoolListViewController"];
        self.sortItems = [self.sourceItemClass entitySortColumnTitles];
        [[self sortView] setSortItems:self.sortItems];
    }
    return self;
}

#pragma mark - OperationItemActionParametersViewControllerDelegate

- (BOOL)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController evaluateOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction withChangedParameter:(OperationItemActionParameter *)parameter{
    
    BOOL result = YES;
    
    // ### BAckup STGpool mandatory check ###
    if ([Common string:operationItemAction.name isEqualToString:@"BAckup STGpool"]) {
        OperationItemActionParameter *parameterToValidate =  [operationItemAction operationItemActionParameterForName:@"copy_pool_name"];
        if (parameterToValidate) {
            parameterToValidate.validParameterValue = (parameterToValidate.parameterValue.operationItemActionParameterValue.content != nil);
            result &= parameterToValidate.validParameterValue;
        }
    }
    
    return result;
}

#pragma mark - TableView

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    UITableViewCell *messageCell = [self handleMessageCell];
    if (messageCell) {
        return messageCell;
    }
    
    OperationItemCell *cell = [tableView dequeueReusableCellWithIdentifier:OperationItemCell.cellIdentifier];
    
    [cell setDelegate:self];
    [cell setAccessoryType:UITableViewCellAccessoryCheckmark];
    
    StoragePool *storagePool = [[self sourceItems] objectAtIndex:[indexPath row]];
    cell.accessibilityLabel = storagePool.title;
    cell.accessibilityValue = [Common accessibilityValueForObject:storagePool staticValue:nil];
    
    [cell setHideProcessIndicatorButton:!storagePool.hasRunningProcesses];
    
    NSMutableArray *headlineTexts = [[NSMutableArray alloc]initWithObjects:storagePool.storagePoolName, storagePool.storagePoolType, nil];
    [[cell headlineLabel]setText:[headlineTexts componentsJoinedByString:@", "]];
    
    NSMutableArray *subline1Texts = [[NSMutableArray alloc]initWithObjects:storagePool.deviceClassName,
                                     [NSString stringWithFormat:@"%@MB", storagePool.estimatedCapacity],
                                     [NSString stringWithFormat:@"Util:%@%%", storagePool.pctUtil],
                                     [NSString stringWithFormat:@"Migr:%@%%", storagePool.pctMigr], nil];
    [[cell subline1Label]setText:[subline1Texts componentsJoinedByString:@", "]];

    [[cell subline2Label]setText:storagePool.storagePoolDescription];
    
    if ([[self selectedItems] containsObject:storagePool]) {
        [self selectCell:cell];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];
        [self deselectCell:cell];
    }
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    StoragePool *selectedItem = [[self sourceItems] objectAtIndex:indexPath.row];
    
    [self selectTableViewCellForCurrentItem:selectedItem
                    forMaxiumSelectionCount:1
                                atIndexPath:indexPath];
    // Update status bar
    [self updateStatusBarItemStatistic];
    
    self.currentActions = [self operationItemActionsForSelectedOperationItems];
    [self enableActionButton:([self.currentActions count] > 0)];
}

@end
