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
                                     [NSString stringWithFormat:@"Avail.Space(MB):%d", tsmDatabase.availableSpace],
                                     [NSString stringWithFormat:@"Capacity(MB):%d", tsmDatabase.assignedCapacity],
                                     nil];
    [[cell headlineLabel]setText:[headlineTexts componentsJoinedByString:@", "]];
    
    NSMutableArray *subline1Texts = [[NSMutableArray alloc]initWithObjects:
                                     [NSString stringWithFormat:@"Max. Extension(MB):%d", tsmDatabase.maximumExtension],
                                     [NSString stringWithFormat:@"Max. Reduction(MB):%d", tsmDatabase.maximumReduction],
                                     [NSString stringWithFormat:@"Page Size:%d", tsmDatabase.pageSize],
                                     nil];
    [[cell subline1Label]setText:[subline1Texts componentsJoinedByString:@", "]];
    
    NSMutableArray *subline2Texts = [[NSMutableArray alloc]initWithObjects:
                                     [NSString stringWithFormat:@"Usable Pages:%d", tsmDatabase.totalUsablePages],
                                     [NSString stringWithFormat:@"Used Pages:%d", tsmDatabase.usedPages],
                                     [NSString stringWithFormat:@"Pct.Util.(%%):%@", tsmDatabase.pctUtil],
                                     [NSString stringWithFormat:@"Max Pct. Util.(%%):%@", tsmDatabase.maxPctUtil],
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
