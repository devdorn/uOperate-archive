//
//  TsmDatabaseLogListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 11.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "TsmDatabaseLogListViewController.h"
#import "TsmDatabaseLog.h"

@implementation TsmDatabaseLogListViewController

- (id)init {
    self = [super init];
    if (self) {
        self.sourceItemClass = [TsmDatabaseLog class];
        self.title = [Common localizedString:@"TsmDatabaseLogs" withLocalisationPrefix:@"TsmDatabaseLogListViewController"];
        [self initSortView];
    }
    return self;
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
    
    TsmDatabaseLog *tsmDatabaseLog = [[self sourceItems] objectAtIndex:[indexPath row]];
    cell.accessibilityLabel = tsmDatabaseLog.title;
    cell.accessibilityValue = [Common accessibilityValueForObject:tsmDatabaseLog staticValue:nil];
    
    NSMutableArray *headlineTexts = [[NSMutableArray alloc]initWithObjects:
                                     [NSString stringWithFormat:@"Avail.Space (MB): %d", tsmDatabaseLog.availableSpace],
                                     [NSString stringWithFormat:@"Capacity(MB): %d", tsmDatabaseLog.assignedCapacity],
                                     nil];
    [[cell headlineLabel]setText:[headlineTexts componentsJoinedByString:@", "]];
    
    NSMutableArray *subline1Texts = [[NSMutableArray alloc]initWithObjects:
                                     [NSString stringWithFormat:@"Max. Extension (MB): %d", tsmDatabaseLog.maximumExtension],
                                     [NSString stringWithFormat:@"Max. Reduction (MB): %d", tsmDatabaseLog.maximumReduction],
                                     [NSString stringWithFormat:@"Page Size: %d", tsmDatabaseLog.pageSize],
                                     nil];
    [[cell subline1Label]setText:[subline1Texts componentsJoinedByString:@", "]];
    
    NSMutableArray *subline2Texts = [[NSMutableArray alloc]initWithObjects:
                                     [NSString stringWithFormat:@"Usable Pages: %d", tsmDatabaseLog.totalUsablePages],
                                     [NSString stringWithFormat:@"Used Pages: %d", tsmDatabaseLog.usedPages],
                                     [NSString stringWithFormat:@"Pct.Util. (%%): %@", tsmDatabaseLog.pctUtil],
                                     [NSString stringWithFormat:@"Max Pct. Util. (%%): %@", tsmDatabaseLog.maxPctUtil],
                                     nil];
    
    [[cell subline2Label]setText:[subline2Texts componentsJoinedByString:@", "]];
    
    if ([[self selectedItems] containsObject:tsmDatabaseLog]) {
        [self selectCell:cell];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];
        [self deselectCell:cell];
    }
    
    return cell;
}

@end
