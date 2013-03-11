//
//  TsmDatabaseVolumeListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 11.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "TsmDatabaseVolumeListViewController.h"
#import "TsmDatabaseVolume.h"

@implementation TsmDatabaseVolumeListViewController

- (id)init {
    self = [super init];
    if (self) {
        self.sourceItemClass = [TsmDatabaseVolume class];
        self.title = [Common localizedString:@"TsmDatabaseVolumes" withLocalisationPrefix:@"TsmDatabaseVolumeListViewController"];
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
    
    TsmDatabaseVolume *tsmDatabaseVolume = [[self sourceItems] objectAtIndex:[indexPath row]];
    cell.accessibilityLabel = tsmDatabaseVolume.title;
    cell.accessibilityValue = [Common accessibilityValueForObject:tsmDatabaseVolume staticValue:nil];
    
    NSMutableArray *headlineTexts = [[NSMutableArray alloc]initWithObjects:
                                     [NSString stringWithFormat:@"1. Copy: %@", tsmDatabaseVolume.cpy1Name],
                                     tsmDatabaseVolume.cpy1Status, nil];
    [[cell headlineLabel]setText:[headlineTexts componentsJoinedByString:@", "]];
    
    if (tsmDatabaseVolume.cpy2Name.length > 0) {
        NSMutableArray *subline1Texts = [[NSMutableArray alloc]initWithObjects:
                                         [NSString stringWithFormat:@"2. Copy: %@", tsmDatabaseVolume.cpy2Name] ,nil];
        [[cell subline1Label]setText:[subline1Texts componentsJoinedByString:@", "]];
    }
    
    if (tsmDatabaseVolume.cpy3Name.length > 0) {
        NSMutableArray *subline2Texts = [[NSMutableArray alloc]initWithObjects:
                                         [NSString stringWithFormat:@"3. Copy: %@", tsmDatabaseVolume.cpy3Name] ,nil];
        [[cell subline2Label]setText:[subline2Texts componentsJoinedByString:@", "]];
    }

    if ([[self selectedItems] containsObject:tsmDatabaseVolume]) {
        [self selectCell:cell];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];
        [self deselectCell:cell];
    }
    
    return cell;
}

@end
