//
//  DriveListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "DriveListViewController.h"
#import "OperationsStore.h"
#import "Drive.h"
#import "OperationItemCell.h"
#import "KeyLabelValue.h"
#import "Server.h"
#import "SVProgressHUD.h"

#import "OperationItemActionParametersViewController.h"
#import "OperationItemAction.h"
#import "OperationItemActionParameterGroup.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"

@implementation DriveListViewController

- (id)init {
    self = [super init];
    if (self) {
        self.title = [Common localizedString:@"Drives" withLocalisationPrefix:@"DriveListViewController"];
        self.sortItems = [Drive entitySortColumnTitles];
        [[self sortView] setSortItems:self.sortItems];
    }
    return self;
}

- (void)fetchOperationItemsWithBlock:(void (^)(id data))block {
    [SVProgressHUD show];
    [[OperationsStore sharedStore] loadDrivesForServer:self.currentServer
                                 withRequestIdentifier:self
                                              andBlock:^(id data, NSError *error) {
        if (!error) {
            [SVProgressHUD dismiss];
            if (block) {
                block(data);
            }
        } else {
            UTAlertView *alert = [[UTAlertView alloc]initWithDefaultSingleOkButtonAndTitle:@"Error" message:[error localizedDescription] onOk:^{
                if (block) {
                    block(data);
                }
                            }];
            [SVProgressHUD dismiss];
            [alert show];
        }
    }];
    
//    return [[OperationsStore sharedStore]fetchDrivesForServer:self.currentServer];
}

- (NSArray *)operationItemActionsForSelectedOperationItems {
    if (!self.currentActions) {
        self.currentActions = [[NSArray alloc] init];
        self.currentActions = [Drive operationItemActionsForOperationItems:[self selectedItems] 
                                                     andVersion:[[self currentServer] version]];
    }
    return self.currentActions;
} 

#pragma mark - SortViewDelegate

- (void)sortView:(SortView *)sortView didSelectSortItemAtIndex:(NSInteger)index withDirection:(SortDirection)sortDirection{
    [super sortView:sortView didSelectSortItemAtIndex:index withDirection:sortDirection];
    KeyLabelValue *item = [self.sortItems objectAtIndex:index];
    if (item) {
        [[self sourceItems] sortUsingDescriptors:[Drive sortDescriptorsForKey:[item key] sortDirection:sortDirection]];
        [[self tableView] reloadData];
    }       
}

- (NSString *)keyPrefixForSavedSortParameters {
    return @"Drives";
}

#pragma mark - OperationItemActionParametersViewControllerDelegate

- (BOOL)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController evaluateOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction withChangedParameter:(OperationItemActionParameter *)parameter{
    return YES;
}

- (void)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController didChangeOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction {
//    XLog();
    // values are set, in this method we have to call the real process
    
    if (operationItemAction) {
        // DO something
        [operationItemAction saveChoosenParameterValuesAsUserDefault];
//        XLog(@"Done with operationItemAction %@", [operationItemAction name]);
    } else {
//        XLog(@"Cancel");
    }
    
    [self dismissModalViewControllerAnimated:YES];
}


#pragma mark - TableView

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (self.hasNoResults) {
        return self.emptyResultCell;
    }

    OperationItemCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    
    [cell setDelegate:self];
    [cell setAccessoryType:UITableViewCellAccessoryCheckmark];
    
    Drive *drive = [[self sourceItems] objectAtIndex:[indexPath row]];

    UIImage *statusImage = [[UTThemeManager sharedTheme]statusImageForStatus:drive.isOnline];
    [[cell rightImageView] setImage:statusImage];
    
    // DUMMY!!
    if (indexPath.row % 2 == 0) {
        [cell setHideProcessIndicatorButton:YES]; 
    } else {
        [cell setHideProcessIndicatorButton:NO]; 
    }
    
    NSMutableArray *headlineTexts = [[NSMutableArray alloc]initWithObjects:[drive libraryName], [drive driveName], nil];
    [[cell headlineLabel]setText:[headlineTexts componentsJoinedByString:@", "]];

    NSMutableArray *subline1Texts = [[NSMutableArray alloc]initWithObjects:[drive deviceType], [drive elementId], [drive acsDriveId], nil];
    [[cell subline1Label]setText:[subline1Texts componentsJoinedByString:@", "]];

    NSMutableArray *subline2Texts = [[NSMutableArray alloc]initWithObjects:[drive driveSerial], [drive driveState], nil];
    [[cell subline2Label]setText:[subline2Texts componentsJoinedByString:@", "]];

    if ([[self selectedItems] containsObject:drive]) {
        [self selectCell:cell];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];    
        [self deselectCell:cell];
    }
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    Drive *selectedDrive = [[self sourceItems] objectAtIndex:indexPath.row];
    
    [self selectTableViewCellForCurrentItem:selectedDrive 
                    forMaxiumSelectionCount:[self.sourceItems count] 
                                atIndexPath:indexPath];    
    // Update status bar
    [self updateStatusBarItemStatistic];

    // TODO: Async!
    self.currentActions = nil;
    self.currentActions = [self operationItemActionsForSelectedOperationItems];
    [self enableActionButton:([self.currentActions count] > 0)];
}

@end
