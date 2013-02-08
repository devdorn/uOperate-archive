//
//  PathListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 07.01.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "PathListViewController.h"
#import "Path.h"
#import "OperationItemAction.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"
#import "OperationItemActionParameterComplexValue.h"
#import "OperationsStore.h"

@implementation PathListViewController

- (id)init {
    self = [super init];
    if (self) {
        self.sourceItemClass = [Path class];
        self.title = [Common localizedString:@"Paths" withLocalisationPrefix:@"PathListViewController"];
        [self initSortView];
    }
    return self;
}

#pragma mark - OperationItemActionParametersViewControllerDelegate

- (BOOL)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController evaluateOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction withChangedParameter:(OperationItemActionParameter *)parameter{
    
    BOOL result = YES;
    
    // ### UPDate PATH mandatory check ###
    if ([Common string:operationItemAction.name isEqualToString:@"UPDate PATH"]) {
        Path *currentItem = [self.selectedItems objectAtIndex:0];
        OperationItemActionParameter *parameterToValidate = [operationItemAction operationItemActionParameterForName:@"LIBRary"];
        if (parameterToValidate
            && [Common string:currentItem.destionationType isEqualToString:@"DRive"]) {
                parameterToValidate.validParameterValue = (parameterToValidate.parameterValue.operationItemActionParameterValue.content != nil);
                result &= parameterToValidate.validParameterValue;
         }
    }
    
    return result;
}

- (void)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController needsDataForOperationItemActionParameter:(OperationItemActionParameter *)parameter
                                          withBlock:(void (^)(id data, NSError * error))block {
    
    if ([Common string:parameter.dataSourceKey isEqualToString:kDataSourceKeyLibraryList]) {
        [[OperationsStore sharedStore] loadOperationItemsForServer:self.currentServer
                                              withOperationItemTyp:OperationItemTypeLibrary
                                                 withRequestFilter:self.requestFilter
                                             withRequestIdentifier:self
                                                          andBlock:^(id data, NSUInteger recordCount,  NSError *error)
         {
             block(data, error);
         }];
    } else {
        block(nil, [self errorForWrongDataSourceKey:parameter.dataSourceKey]);
    }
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
    
    Path *path = [[self sourceItems] objectAtIndex:[indexPath row]];
    cell.accessibilityLabel = path.title;
    cell.accessibilityValue = [Common accessibilityValueForObject:path staticValue:nil];
    
     bool isOnline = [Common string: path.online isEqualToString:@"yes"];
    
    UIImage *statusImage = [[UTThemeManager sharedTheme]statusImageForStatus:isOnline];
    [[cell rightImageView] setImage:statusImage];
    [cell setHideProcessIndicatorButton:YES];
    
    NSMutableArray *headlineTexts = [[NSMutableArray alloc]initWithObjects:path.sourceName, path.sourceType, nil];
    [[cell headlineLabel]setText:[headlineTexts componentsJoinedByString:@", "]];
    
    NSMutableArray *subline1Texts = [[NSMutableArray alloc]initWithObjects:path.destinationName, path.destionationType ,nil];
    [[cell subline1Label]setText:[subline1Texts componentsJoinedByString:@", "]];
    
    NSMutableArray *subline2Texts = [[NSMutableArray alloc]initWithObjects:path.libraryName, path.device, nil];
    [[cell subline2Label]setText:[subline2Texts componentsJoinedByString:@", "]];
    
    if ([[self selectedItems] containsObject:path]) {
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

    Path *selectedItem = [[self sourceItems] objectAtIndex:indexPath.row];
    
    [self selectTableViewCellForCurrentItem:selectedItem
                    forMaxiumSelectionCount:[self.sourceItems count]
                                atIndexPath:indexPath];
    // Update status bar
    [self updateStatusBarItemStatistic];
    
    self.currentActions = [self operationItemActionsForSelectedOperationItems];
    [self enableActionButton:([self.currentActions count] > 0)];
}

@end
