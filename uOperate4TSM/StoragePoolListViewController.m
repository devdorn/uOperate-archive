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
#import "OperationsStore.h"

@implementation StoragePoolListViewController

- (id)init {
    self = [super init];
    if (self) {
        self.sourceItemClass = [StoragePool class];
        self.title = [Common localizedString:@"StoragePools" withLocalisationPrefix:@"StoragePoolListViewController"];
        [self initSortView];
    }
    return self;
}

#pragma mark - OperationItemActionParametersViewControllerDelegate

- (BOOL)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController evaluateOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction withChangedParameter:(OperationItemActionParameter *)parameter{
    
    BOOL result = YES;
    
    // ### BAckup STGpool mandatory validation check ###
    if ([Common string:operationItemAction.name isEqualToString:@"BAckup STGpool"]) {
        OperationItemActionParameter *parameterToValidate =  [operationItemAction operationItemActionParameterForName:@"copy_pool_name"];
        if (parameterToValidate) {
            parameterToValidate.validParameterValue = (parameterToValidate.parameterValue.operationItemActionParameterValue.content != nil);
            result &= parameterToValidate.validParameterValue;
        }
    }
    
    // ### Restore Storagepool dependency check ###
    if ([Common string:operationItemAction.name isEqualToString:@"RESTORE STGpool"]) {
        OperationItemActionParameter *copyPoolParam =  [operationItemAction operationItemActionParameterForName:@"copy_pool_name"];
        OperationItemActionParameter *activeDataPoolParam =  [operationItemAction operationItemActionParameterForName:@"active-data_pool_name"];
        
        OperationItemActionParameter *activeData = [operationItemAction operationItemActionParameterForName:@"ACTIVEDATAOnly"];
        
        if (activeData.parameterValue
            && [Common string:activeData.parameterValue.operationItemActionParameterValue.content isEqualToString:@"Yes"]) {
            activeDataPoolParam.hidden = NO;
            
            copyPoolParam.hidden = YES;
            copyPoolParam.parameterValue.operationItemActionParameterValue = nil;
        } else {
            copyPoolParam.hidden = NO;
            
            activeDataPoolParam.hidden = YES;
            activeDataPoolParam.parameterValue.operationItemActionParameterValue = nil;
        }
    }
    
    // ### Update Storage Pool dependency check ###
    if ([Common string:operationItemAction.name isEqualToString:@"UPDate STGpool"]) {
        // COPYContinue > nur wenn COPYSTGpools vorhanden
        OperationItemActionParameter *copyContinueParam =  [operationItemAction operationItemActionParameterForName:@"COPYContinue"];
        OperationItemActionParameter *copyPoolParam =  [operationItemAction operationItemActionParameterForName:@"COPYSTGpools"];
        if (!copyPoolParam.hidden) {
            if (copyPoolParam.parameterValue.operationItemActionParameterValues.count) {
                copyContinueParam.hidden = NO;
            } else {
                copyContinueParam.hidden = YES;
                copyContinueParam.parameterValue.operationItemActionParameterValue = nil;
            }
        } else {
            copyContinueParam.hidden = YES;
            copyContinueParam.parameterValue.operationItemActionParameterValue = nil;
        }
        
        //
        // COPYSTGpools  + ACTIVEDATApools <= 3 Validation
        //
        OperationItemActionParameter *activeDataPoolParam =  [operationItemAction operationItemActionParameterForName:@"ACTIVEDATApools"];
        NSInteger maxCount = 3;
        
        // init validation
        if (!parameter) {
            result = ((copyPoolParam.parameterValue.operationItemActionParameterValues.count
                      + activeDataPoolParam.parameterValue.operationItemActionParameterValues.count) <= maxCount);
        } else {
            NSInteger parameterValueCount = parameter.parameterValue.operationItemActionParameterValues.count;
            NSInteger compareParameterValueCount = 0;
            
            if ([Common string:parameter.name isEqualToString:copyPoolParam.name]) {
                compareParameterValueCount = activeDataPoolParam.parameterValue.operationItemActionParameterValues.count;
            } else if ([Common string:parameter.name isEqualToString:activeDataPoolParam.name]) {
                compareParameterValueCount =  copyPoolParam.parameterValue.operationItemActionParameterValues.count;
            }
            parameter.validParameterValue = ((parameterValueCount + compareParameterValueCount) <= maxCount);
        }
        
        //
        // IDENTIFYPRocess == DEDUPlicate=Yes
        //
        OperationItemActionParameter *deduplicateParam =  [operationItemAction operationItemActionParameterForName:@"DEDUPlicate"];
        OperationItemActionParameter *identifyProcessParam =  [operationItemAction operationItemActionParameterForName:@"IDENTIFYPRocess"];
        
        identifyProcessParam.hidden = (deduplicateParam.hidden
                                       ||
                                        (
                                         !deduplicateParam.hidden
                                         &&
                                         ![Common string:deduplicateParam.parameterValue.operationItemActionParameterValue.content isEqualToString:@"Yes"]
                                        )
                                       );
        
    }
    
    if (parameter) {
        result &= parameter.hasValidParameterValue;
    }
    
    return result;
}

- (void)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController needsDataForOperationItemActionParameter:(OperationItemActionParameter *)parameter
                                          withBlock:(void (^)(id data, NSError * error))block {
    
    if ([Common string:parameter.dataSourceKey isEqualToString:kDataSourceKeyStoragePoolList]) {
        [[OperationsStore sharedStore] loadOperationItemsForServer:self.currentServer
                                              withOperationItemTyp:OperationItemTypeStoragePool
                                                withRequestFilter:self.requestFilter
                                             withRequestIdentifier:self
                                                          andBlock:^(id data, NSUInteger recordCount,  NSError *error)
        {
            NSMutableArray *filteredData;
            if (!error) {
                 StoragePool *selectedItem = [self.selectedItems objectAtIndex:0];
                
                // Filter data depending on current action and parameter (case insensitive ;))
                
                if ([Common string:parameter.name isEqualToString:@"active-data_pool_name"]
                    ||
                    [Common string:parameter.name isEqualToString:@"ACTIVEDATApools"]) {
                    // only Pooltype == ACTIVEdata
                    filteredData = [[Common filterArray:data withKey:@"storagePoolType" hasValue:@"activedata"] mutableCopy];
                }

                if ([Common string:parameter.name isEqualToString:@"copy_pool_name"]
                    ||
                    [Common string:parameter.name isEqualToString:@"COPYSTGpools"]) {
                    // only Pooltype == copy
                    filteredData = [[Common filterArray:data withKey:@"storagePoolType" hasValue:@"copy"] mutableCopy];
                }
                
                if ([Common string:parameter.name isEqualToString:@"NEXTstgpool"]
                    ||
                    [Common string:parameter.name isEqualToString:@"new_pool_name"]) {
                    // only Pooltype == primary
                    filteredData = [[Common filterArray:data withKey:@"storagePoolType" hasValue:@"primary"] mutableCopy];
                }
                
                // additional filter
                if ([Common string:self.currentOperationItemAction.name isEqualToString:@"RESTORE STGpool"]) {
                    filteredData = [[Common filterArray:filteredData withKey:@"storagePoolDataFormat" hasValue:selectedItem.storagePoolDataFormat] mutableCopy];
                }

                // remove the current storagePool!
                [filteredData removeObject:selectedItem];
            }

            block(filteredData, error);
        }];
    } else {
        block(nil, [self errorForWrongDataSourceKey:parameter.dataSourceKey]);
    }
}

#pragma mark - TableView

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
    if ([self handleLoadMoreActionWithIndexPath:indexPath]) {
        return;
    }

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
