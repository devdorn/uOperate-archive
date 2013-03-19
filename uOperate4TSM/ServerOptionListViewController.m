//
//  ServerOptionListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 14.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "ServerOptionListViewController.h"
#import "ServerOption.h"

@implementation ServerOptionListViewController

- (id)init {
    self = [super init];
    if (self) {
        self.sourceItemClass = [ServerOption class];
        self.title = [Common localizedString:@"ServerOptions" withLocalisationPrefix:@"ServerOptionListViewController"];
        [self initSortView];
    }
    return self;
}

#pragma mark - TableView

- (NSInteger)maximumSelectionCount {
    return 1;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *superCell = [super tableView:tableView cellForRowAtIndexPath:indexPath];
    if (superCell) {
        return superCell;
    }
    
    OperationItemCell *cell = [tableView dequeueReusableCellWithIdentifier:OperationItemCell.cellIdentifier];
    
    [cell setDelegate:self];
    [cell setAccessoryType:UITableViewCellAccessoryCheckmark];
    
    ServerOption *serverOption = [[self sourceItems] objectAtIndex:[indexPath row]];
    cell.accessibilityLabel = serverOption.title;
    cell.accessibilityValue = [Common accessibilityValueForObject:serverOption staticValue:nil];
    
    cell.infoButton.hidden = YES;
    
    [[cell headlineLabel]setText:serverOption.optionName];
    [[cell subline1Label]setText:serverOption.optionValue];
    
    if ([[self selectedItems] containsObject:serverOption]) {
        [self selectCell:cell];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];
        [self deselectCell:cell];
    }
    
    return cell;
}
@end
