//
//  StoragePoolSpaceTriggerViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 08.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "StoragePoolSpaceTriggerListViewController.h"
#import "StoragePoolSpaceTrigger.h"

@interface  StoragePoolSpaceTriggerListViewController()
{
    NSArray *_cachedStoragePools;
}
@end

@implementation StoragePoolSpaceTriggerListViewController

- (id)init {
    self = [super init];
    if (self) {
        self.sourceItemClass = [StoragePoolSpaceTrigger class];
        self.title = [Common localizedString:@"StoragePoolSpaceTriggers" withLocalisationPrefix:@"StoragePoolSpaceTriggerListViewController"];
        [self initSortView];
    }
    return self;
}


#pragma mark - OperationItemActionParametersViewControllerDelegate

- (BOOL)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController evaluateOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction withChangedParameter:(OperationItemActionParameter *)parameter{
    
    BOOL result = [super operationItemActionParametersViewController:actionParametersViewController evaluateOperationItemActionParametersOfOperationItemAction:operationItemAction withChangedParameter:parameter];
    
    // check for selected StoragePool
    // check for Format DISK
    // handle EXPansionprefix
    if([Common string:operationItemAction.name isEqualToString:@"DEFine SPACETrigger STG"]
       || [Common string:operationItemAction.name isEqualToString:@"UPDate SPACETrigger"]) {
        if (parameter && [Common string:parameter.name isEqualToString:@"STGPOOL"]) {
            if (parameter.hasContent && _cachedStoragePools.count) {
                NSUInteger idx =  [_cachedStoragePools indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
                    if ([Common string:((StoragePool *)obj).storagePoolName isEqualToString:parameter.content]) {
                        *stop = YES;
                        return YES;
                    }
                    return NO;
                }];
                
                if (idx != NSNotFound) {
                    StoragePool *pool = [_cachedStoragePools objectAtIndex:idx];
                    OperationItemActionParameter *parameterToValidate = [operationItemAction operationItemActionParameterForName:@"EXPansionprefix"];
                    if ([Common string:pool.deviceClassName isEqualToString:@"DISK"]) {
                        parameterToValidate.parameterValue = nil;
                        parameterToValidate.hidden = NO;
                    } else {
                        parameterToValidate.hidden = YES;
                    }
                }
            }
        }
    }
    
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
                 
                 _cachedStoragePools = filteredData;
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
    cell.accessibilityValue = [Common accessibilityValueForObject:storagePoolSpaceTrigger staticValue:nil];

    [[cell headlineLabel]setText:storagePoolSpaceTrigger.storagePoolName];
    
    NSMutableArray *subline1Texts = [[NSMutableArray alloc]initWithObjects:
                                     [NSString stringWithFormat:@"Full (%%): %d", storagePoolSpaceTrigger.fullPercentage],
                                     [NSString stringWithFormat:@"Expansion (%%): %d", storagePoolSpaceTrigger.expansionPercentage], nil];
    [[cell subline1Label]setText:[subline1Texts componentsJoinedByString:@", "]];
    
    NSMutableArray *subline2Texts = [[NSMutableArray alloc]initWithObjects:
                                     [NSString stringWithFormat:@"Prefix: %@", storagePoolSpaceTrigger.expansionPrefix],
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
