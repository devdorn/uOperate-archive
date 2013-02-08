//
//  DatamoverListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 07.01.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "DatamoverListViewController.h"
#import "Datamover.h"

@implementation DatamoverListViewController

- (id)init {
    self = [super init];
    if (self) {
        self.sourceItemClass = [Datamover class];
        self.title = [Common localizedString:@"Datamovers" withLocalisationPrefix:@"DatamoverListViewController"];
        [self initSortView];
    }
    return self;
}

#pragma mark - OperationItemActionParametersViewControllerDelegate

- (BOOL)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController evaluateOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction withChangedParameter:(OperationItemActionParameter *)parameter{
    return YES;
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
    
    Datamover *datamover = [[self sourceItems] objectAtIndex:[indexPath row]];
    cell.accessibilityLabel = datamover.title;
    cell.accessibilityValue = [Common accessibilityValueForObject:datamover staticValue:nil];
    
    bool isOnline = [Common string: datamover.online isEqualToString:@"yes"];
    
    UIImage *statusImage = [[UTThemeManager sharedTheme]statusImageForStatus:isOnline];
    [[cell rightImageView] setImage:statusImage];
    [cell setHideProcessIndicatorButton:YES];
    
    [[cell headlineLabel]setText:datamover.moverName];
    
    NSMutableArray *subline1Texts = [[NSMutableArray alloc]initWithObjects:datamover.moverType, nil];
    [[cell subline1Label]setText:[subline1Texts componentsJoinedByString:@", "]];
    
    NSMutableArray *subline2Texts = [[NSMutableArray alloc]initWithObjects:datamover.hLAddress, datamover.lLAddress, nil];
    [[cell subline2Label]setText:[subline2Texts componentsJoinedByString:@", "]];
    
    if ([[self selectedItems] containsObject:datamover]) {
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

    Datamover *selectedItem = [[self sourceItems] objectAtIndex:indexPath.row];
    
    [self selectTableViewCellForCurrentItem:selectedItem
                    forMaxiumSelectionCount:[self.sourceItems count]
                                atIndexPath:indexPath];
    // Update status bar
    [self updateStatusBarItemStatistic];
    
    self.currentActions = [self operationItemActionsForSelectedOperationItems];
    [self enableActionButton:([self.currentActions count] > 0)];
}

@end
