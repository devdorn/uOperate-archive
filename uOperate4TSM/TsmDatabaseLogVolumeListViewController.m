//
//  TsmDatabaseLogVolumeListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 11.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "TsmDatabaseLogVolumeListViewController.h"
#import "TsmDatabaseLogVolume.h"

@implementation TsmDatabaseLogVolumeListViewController

- (id)init {
    self = [super init];
    if (self) {
        self.sourceItemClass = [TsmDatabaseLogVolume class];
        self.title = [Common localizedString:@"TsmDatabaseLogVolumes" withLocalisationPrefix:@"TsmDatabaseLogVolumeListViewController"];
        [self initSortView];
    }
    return self;
}

#pragma mark - TableView

- (NSInteger)maximumSelectionCount {
    return self.sourceItems.count;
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
    
    TsmDatabaseLogVolume *tsmDatabaseLogVolume = [[self sourceItems] objectAtIndex:[indexPath row]];
    cell.accessibilityLabel = tsmDatabaseLogVolume.title;
    cell.accessibilityValue = [Common accessibilityValueForObject:tsmDatabaseLogVolume staticValue:nil];
    
    NSMutableArray *headlineTexts = [[NSMutableArray alloc]initWithObjects:
                                     [NSString stringWithFormat:@"1. Copy: %@", tsmDatabaseLogVolume.cpy1Name],
                                     tsmDatabaseLogVolume.cpy1Status, nil];
    [[cell headlineLabel]setText:[headlineTexts componentsJoinedByString:@", "]];
    
    if (tsmDatabaseLogVolume.cpy2Name.length > 0) {
        NSMutableArray *subline1Texts = [[NSMutableArray alloc]initWithObjects:
                                         [NSString stringWithFormat:@"2. Copy: %@", tsmDatabaseLogVolume.cpy2Name] ,nil];
        [[cell subline1Label]setText:[subline1Texts componentsJoinedByString:@", "]];
    }
    
    if (tsmDatabaseLogVolume.cpy3Name.length > 0) {
        NSMutableArray *subline2Texts = [[NSMutableArray alloc]initWithObjects:
                                         [NSString stringWithFormat:@"3. Copy: %@", tsmDatabaseLogVolume.cpy3Name] ,nil];
        [[cell subline2Label]setText:[subline2Texts componentsJoinedByString:@", "]];
    }
    
    if ([[self selectedItems] containsObject:tsmDatabaseLogVolume]) {
        [self selectCell:cell];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];
        [self deselectCell:cell];
    }
    
    return cell;
}

@end
