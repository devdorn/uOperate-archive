//
//  ServerScriptListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 14.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "ServerScriptListViewController.h"
#import "ServerScript.h"

@implementation ServerScriptListViewController

- (id)init {
    self = [super init];
    if (self) {
        self.sourceItemClass = [ServerScript class];
        self.title = [Common localizedString:@"ServerScripts" withLocalisationPrefix:@"ServerScriptListViewController"];
        [self initSortView];
    }
    return self;
}

#pragma mark - TableView

- (NSInteger)maximumSelectionCount {
    return self.sourceItems.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *superCell = [super tableView:tableView cellForRowAtIndexPath:indexPath];
    if (superCell) {
        return superCell;
    }
    
    OperationItemCell *cell = [tableView dequeueReusableCellWithIdentifier:OperationItemCell.cellIdentifier];
    
    [cell setDelegate:self];
    [cell setAccessoryType:UITableViewCellAccessoryCheckmark];
    
    ServerScript *serverScript = [[self sourceItems] objectAtIndex:[indexPath row]];
    cell.accessibilityLabel = serverScript.title;
    cell.accessibilityValue = [Common accessibilityValueForObject:serverScript staticValue:nil];
    
    [[cell headlineLabel]setText:serverScript.scriptName];
    [[cell subline1Label]setText:serverScript.scriptDescription];
    
    if ([[self selectedItems] containsObject:serverScript]) {
        [self selectCell:cell];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];
        [self deselectCell:cell];
    }
    
    return cell;
}

@end
