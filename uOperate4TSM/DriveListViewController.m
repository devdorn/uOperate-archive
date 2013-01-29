//
//  DriveListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "DriveListViewController.h"
#import "Drive.h"

@implementation DriveListViewController

- (id)init {
    self = [super init];
    if (self) {
        self.sourceItemClass = [Drive class];
        self.title = [Common localizedString:@"Drives" withLocalisationPrefix:@"DriveListViewController"];
        self.sortItems = [self.sourceItemClass entitySortColumnTitles];
        [[self sortView] setSortItems:self.sortItems];
        
        // DUMMY TEST!!!! DELETE!
        
//        self.requestFilter.pageSize = [[SettingsManager sharedManager] maxRecordsPerPage];
//        self.requestFilter.pageIndex = 5;
//        self.requestFilter.sortDirection = SortDirectionDescending;
//        NSMutableArray *listFilterProperties = [[NSMutableArray alloc] init];
//        // VolumeName
//        ListFilterProperty *volumeFilter = [[ListFilterProperty alloc] initWithName:@"volumeName" filterValue:@"Test1" andPossibleFilterValues:nil];
//        volumeFilter.title = @"Volume Name";
//        [listFilterProperties addObject:volumeFilter];
//        
//        // Status
//        ListFilterProperty *statusFilter = [[ListFilterProperty alloc] initWithName:@"status" filterValue:@"Test2" andPossibleFilterValues:[[NSMutableArray alloc] initWithObjects:@"private",@"scratch", nil]];
//        statusFilter.title = @"Status";
//        
//        [listFilterProperties addObject:statusFilter];
//        
//        self.requestFilter.filter = [ListFilterProperty dictionaryForListFilterPropertiesWithValues:listFilterProperties];
//        self.requestFilter.orderBy = @"driveName";
        
        // DUMMY TEST END!!!! DELETE!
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

    OperationItemCell *cell = [tableView dequeueReusableCellWithIdentifier:OperationItemCell.cellIdentifier];
    
    [cell setDelegate:self];
    [cell setAccessoryType:UITableViewCellAccessoryCheckmark];
    
    Drive *drive = [[self sourceItems] objectAtIndex:[indexPath row]];
    cell.accessibilityLabel = drive.title;
    cell.accessibilityValue = [Common accessibilityValueForObject:drive staticValue:nil];
    
    UIImage *statusImage = [[UTThemeManager sharedTheme]statusImageForStatus:drive.isOnline];
    [[cell rightImageView] setImage:statusImage];
    [cell setHideProcessIndicatorButton:!drive.hasRunningProcesses];
    
    NSMutableArray *headlineTexts = [[NSMutableArray alloc]initWithObjects:[drive libraryName], [drive driveName], nil];
    [[cell headlineLabel]setText:[headlineTexts componentsJoinedByString:@", "]];

    if (drive.volumeName) {
        cell.symbolLabel.hidden = NO;
        cell.symbolLabel.text = @"v";
        cell.symbolLabel.textColor = [[UTThemeManager sharedTheme] highlightColor];
    } else {
        cell.symbolLabel.hidden = YES;
    }
    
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
    Drive *selectedItem = [[self sourceItems] objectAtIndex:indexPath.row];
    
    [self selectTableViewCellForCurrentItem:selectedItem 
                    forMaxiumSelectionCount:[self.sourceItems count] 
                                atIndexPath:indexPath];    
    // Update status bar
    [self updateStatusBarItemStatistic];

    self.currentActions = [self operationItemActionsForSelectedOperationItems];
    [self enableActionButton:([self.currentActions count] > 0)];
}

@end
