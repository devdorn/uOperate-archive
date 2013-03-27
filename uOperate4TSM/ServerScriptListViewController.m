//
//  ServerScriptListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 14.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "ServerScriptListViewController.h"
#import "ServerScript.h"
#import "ServerScriptItemDetailListViewController.h"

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

#pragma mark - Overrides
- (void)postCommands:(NSArray *)commands withBlock:(void (^)(id, NSError *))block {
   
    // define action
    if (self.currentOperationItemAction.identifier == 40201) {
        [super postCommands:[ServerScript customExecutionCommandsForDefineAction:self.currentOperationItemAction] withBlock:block];
    } else {
        [super postCommands:commands withBlock:block];
    }
}

#pragma mark - OperationItemActionParametersViewControllerDelegate

- (NSArray *)customCommandsForOperationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController andOperationItemAction:(OperationItemAction *)action {
    
    return [ServerScript customExecutionCommandsForDefineAction:action];
}

#pragma mark - OperationItemCellDelegate


- (void)showItemInfo:(id)sender forCellAtIndexPath:(NSIndexPath *)indexPath {
    // get the item for the index path
    BaseOperationItem *detail = [self operationItemForRowAtIndexPath:indexPath];
    
    CGSize frameSize = ((Common.isIPad) ? CGSizeMake(500, 500)
                        : CGSizeMake([self view].frame.size.width, [self view].frame.size.height));
    
    // Create a new DetailViewController and set its item
    ServerScriptItemDetailListViewController *detailController = [[ServerScriptItemDetailListViewController alloc] initWithDetailObject:detail andFrame:CGRectMake(0, 0, frameSize.width, frameSize.height)];

    [detailController setTitle:[detail title]];
    self.shouldClosePopoverOnInterfaceRotation = YES;
    [self presentPopoverControllerWithViewController:detailController sender:sender];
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
