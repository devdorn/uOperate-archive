//
//  StoragePoolVolumeListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.02.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "StoragePoolVolumeListViewController.h"
#import "StoragePoolVolume.h"

@implementation StoragePoolVolumeListViewController

- (id)initWithStoragePool:(StoragePool *)storagePool {
    self = [super init];
    if (self) {
        self.currentStoragePool = storagePool;
        self.currentServer = storagePool.server;
        self.sourceItemClass = [StoragePoolVolume class];
        self.title =
        [NSString stringWithFormat:@"%@ (%@)",[Common localizedString:@"StoragePoolVolumes"
         withLocalisationPrefix:@"StoragePoolVolumeListViewController"], storagePool.storagePoolName];
        
        [self initSortView];
    }
    return self;
}

#pragma mark - OperationItemActionParametersViewControllerDelegate

- (BOOL)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController evaluateOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction withChangedParameter:(OperationItemActionParameter *)parameter{
    
    BOOL result = [super operationItemActionParametersViewController:actionParametersViewController evaluateOperationItemActionParametersOfOperationItemAction:operationItemAction withChangedParameter:parameter];
    
    // ### Formatsize mandatory validation check ###
    if ([Common string:operationItemAction.name isEqualToString:@"DEFine Volume"]) {
        OperationItemActionParameter *formatsize =  [operationItemAction operationItemActionParameterForName:@"Formatsize"];
        OperationItemActionParameter *numberofvolumes =  [operationItemAction operationItemActionParameterForName:@"Numberofvolumes"];
        if (numberofvolumes.hasContent ||
            ([Common string:self.currentStoragePool.deviceClassName isEqualToString:@"DISK"]
             || [Common string:self.currentStoragePool.deviceClassName isEqualToString:@"FILE"])) {
            formatsize.required = YES;
        } else {
            formatsize.required = NO;
        }
        formatsize.validParameterValue = (formatsize.required && !formatsize.hasContent);
        result &= formatsize.validParameterValue;
    }
    
    // ### show activedatapools if active data == yes
    if ([Common string:operationItemAction.name isEqualToString:@"RESTORE Volume"]) {
        OperationItemActionParameter *activeDataOnly = [operationItemAction operationItemActionParameterForName:@"ACTIVEDATAOnly"];
        OperationItemActionParameter *activeDataPool = [operationItemAction operationItemActionParameterForName:@"ACTIVEDATAPool"];
        if ([Common string:activeDataOnly.content isEqualToString:@"Yes"]) {
            activeDataPool.hidden = NO;
        } else {
            activeDataPool.parameterValue = nil;
            activeDataPool.hidden = YES;
        }
    }
    
    // ### Update Volume check at least on value is set
    if ([Common string:operationItemAction.name isEqualToString:@"UPDate Volume"]) {
        OperationItemActionParameter *access = [operationItemAction operationItemActionParameterForName:@"ACCess"];
        OperationItemActionParameter *location = [operationItemAction operationItemActionParameterForName:@"Location"];
        
        access.validParameterValue = (access.hasContent || location.hasContent);
        location.validParameterValue = (access.hasContent || location.hasContent);
        
        result &= (access.validParameterValue || location.validParameterValue);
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
                 if ([Common string:actionName isEqualToString:@"RESTORE Volume"]
                     || [Common string:actionName isEqualToString:@"MOVe Data"]) {
                     // same dataformat
                     filteredData = [[Common filterArray:data withKey:@"storagePoolDataFormat" hasValue:self.currentStoragePool.storagePoolDataFormat] mutableCopy];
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
    [[OperationsStore sharedStore] loadStoragePoolVolumesForServer:self.currentServer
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
    self.currentActions = [StoragePoolVolume operationItemActionsForOperationItems:self.selectedItems withStoragePool:self.currentStoragePool andVersion:self.currentServer.version];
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
    
    StoragePoolVolume *storagePoolVolume = [[self sourceItems] objectAtIndex:[indexPath row]];
    cell.accessibilityLabel = storagePoolVolume.title;
    
    NSMutableString *aVal = [[Common accessibilityValueForObject:storagePoolVolume staticValue:nil] mutableCopy];
    // we need aditional Information from StoragePool to test volume
    [aVal appendFormat: @";storagePoolType=%@", self.currentStoragePool.storagePoolType];
//    [aVal appendFormat: @";deviceClassName=%@", self.currentStoragePool.deviceClassName];
    [aVal appendFormat: @";deviceClassAccessStrategie=%u", self.currentStoragePool.deviceClassAccessStrategie];
    [aVal appendFormat: @";reclamationType=%@", self.currentStoragePool.reclamationType];
    
    cell.accessibilityValue = aVal;
    
    NSMutableArray *headlineTexts = [[NSMutableArray alloc]initWithObjects:storagePoolVolume.volumeName,
                                     storagePoolVolume.volumeStatus, storagePoolVolume.deviceClassName, nil];
    [[cell headlineLabel]setText:[headlineTexts componentsJoinedByString:@", "]];
    
    NSMutableArray *subline1Texts = [[NSMutableArray alloc]initWithObjects:
                                     [NSString stringWithFormat:@"Est. Capacity(MB):%@", storagePoolVolume.estimatedCapacity],
                                     [NSString stringWithFormat:@"Utilized(%%):%@", storagePoolVolume.pctUtil],
                                     [NSString stringWithFormat:@"Access:%@", storagePoolVolume.access],
                                     nil];
   [[cell subline1Label]setText:[subline1Texts componentsJoinedByString:@", "]];

    NSMutableArray *subline2Texts = [[NSMutableArray alloc]initWithObjects:
                                     [NSString stringWithFormat:@"Write Errors:%d", storagePoolVolume.numberOfWriteErrors],
                                     [NSString stringWithFormat:@"Read Errors:%d", storagePoolVolume.numberOfReadErrors],
                                     [NSString stringWithFormat:@"Times Mounted:%d", storagePoolVolume.numberOfTimesMounted],
                                     nil];
    [[cell subline2Label]setText:[subline2Texts componentsJoinedByString:@", "]];
    
    if ([[self selectedItems] containsObject:storagePoolVolume]) {
        [self selectCell:cell];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];
        [self deselectCell:cell];
    }
    
    return cell;
}

@end
