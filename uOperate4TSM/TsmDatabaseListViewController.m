//
//  TsmDatabaseListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 11.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "TsmDatabaseListViewController.h"
#import "TsmDatabase.h"

@implementation TsmDatabaseListViewController

- (id)init {
    self = [super init];
    if (self) {
        self.sourceItemClass = [TsmDatabase class];
        self.title = [Common localizedString:@"TsmDatabase" withLocalisationPrefix:@"TsmDatabaseListViewController"];
        [self initSortView];
    }
    return self;
}


- (void)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController needsDataForOperationItemActionParameter:(OperationItemActionParameter *)parameter
                                          withBlock:(void (^)(id data, NSError * error))block {
    
    if ([Common string:parameter.dataSourceKey isEqualToString:kDataSourceKeyDeviceClassList]) {
        [[OperationsStore sharedStore] loadOperationItemsForServer:self.currentServer
                                              withOperationItemTyp:OperationItemTypeDeviceclass
                                                 withRequestFilter:nil
                                             withRequestIdentifier:self
                                                          andBlock:^(id data, NSUInteger recordCount, NSUInteger maxFilteredRecordCount, NSError *error)
         {
             NSMutableArray *filteredData;
             if (!error) {
                 // Filter data depending on current action and parameter (case insensitive ;))
                 NSString *actionName = actionParametersViewController.operationItemAction.name;
                 if ([Common string:actionName isEqualToString:@"BAckup DB"]
                     || [Common string:actionName isEqualToString:@"DEFine DBBackuptrigger"]) {
                     // same dataformat
                     filteredData = [[Common filterArray:data withKey:@"deviceClassAccessStrategie" hasValue:[NSNumber numberWithInt:DeviceClassAccessStrategieSequential]] mutableCopy];
                     
                     NSMutableArray *notPredicates = [[NSMutableArray alloc]init];
                     NSString *key = @"deviceClassName";
                     [notPredicates addObject:[NSPredicate predicateWithFormat:@"%K != %@", key, @"NAS"]];
                     [notPredicates addObject:[NSPredicate predicateWithFormat:@"%K != %@", key, @"CENTERA"]];
                     
                     NSPredicate *filter = [NSCompoundPredicate andPredicateWithSubpredicates:notPredicates];
                     filteredData =  [[filteredData filteredArrayUsingPredicate:filter] mutableCopy];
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
    return 1;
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
    
    TsmDatabase *tsmDatabase = [[self sourceItems] objectAtIndex:[indexPath row]];
    cell.accessibilityLabel = tsmDatabase.title;
    cell.accessibilityValue = [Common accessibilityValueForObject:tsmDatabase staticValue:nil];
    
    NSMutableArray *headlineTexts = [[NSMutableArray alloc]initWithObjects:
                                     [NSString stringWithFormat:@"Avail.Space (MB): %d", tsmDatabase.availableSpace],
                                     [NSString stringWithFormat:@"Capacity (MB): %d", tsmDatabase.assignedCapacity],
                                     nil];
    [[cell headlineLabel]setText:[headlineTexts componentsJoinedByString:@", "]];
    
    NSMutableArray *subline1Texts = [[NSMutableArray alloc]initWithObjects:
                                     [NSString stringWithFormat:@"Max. Extension (MB): %d", tsmDatabase.maximumExtension],
                                     [NSString stringWithFormat:@"Max. Reduction (MB): %d", tsmDatabase.maximumReduction],
                                     [NSString stringWithFormat:@"Page Size: %d", tsmDatabase.pageSize],
                                     nil];
    [[cell subline1Label]setText:[subline1Texts componentsJoinedByString:@", "]];
    
    NSMutableArray *subline2Texts = [[NSMutableArray alloc]initWithObjects:
                                     [NSString stringWithFormat:@"Usable Pages: %d", tsmDatabase.totalUsablePages],
                                     [NSString stringWithFormat:@"Used Pages: %d", tsmDatabase.usedPages],
                                     [NSString stringWithFormat:@"Pct.Util. (%%): %@", tsmDatabase.pctUtil],
                                     [NSString stringWithFormat:@"Max Pct. Util. (%%): %@", tsmDatabase.maxPctUtil],
                                     nil];
    
    [[cell subline2Label]setText:[subline2Texts componentsJoinedByString:@", "]];
    
    if ([[self selectedItems] containsObject:tsmDatabase]) {
        [self selectCell:cell];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];
        [self deselectCell:cell];
    }
    
    return cell;
}

@end
