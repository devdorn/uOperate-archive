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
#import "TsmServer.h"
#import "SVProgressHUD.h"
#import "BaseUITableViewController.h"

#import "OperationItemActionParametersViewController.h"
#import "OperationItemAction.h"
#import "OperationItemActionParameterGroup.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"

@implementation DriveListViewController

- (id)init {
    self = [super init];
    if (self) {
        self.sourceItemClass = [Drive class];
        self.title = [Common localizedString:@"Drives" withLocalisationPrefix:@"DriveListViewController"];
        self.sortItems = [self.sourceItemClass entitySortColumnTitles];
        [[self sortView] setSortItems:self.sortItems];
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

    UIImage *statusImage = [[UTThemeManager sharedTheme]statusImageForStatus:drive.isOnline];
    [[cell rightImageView] setImage:statusImage];
    [cell setHideProcessIndicatorButton:!drive.hasRunningProcesses];
    
    NSMutableArray *headlineTexts = [[NSMutableArray alloc]initWithObjects:[drive libraryName], [drive driveName], nil];
    [[cell headlineLabel]setText:[headlineTexts componentsJoinedByString:@", "]];

    // DUMMY > Test to show Volume Symbol if Volume in Drive!
//    NSInteger tag = 815;
//    UILabel *volumeSymbolLabel  = (UILabel *)[cell viewWithTag:tag];
//    if (volumeSymbolLabel) {
//        [volumeSymbolLabel removeFromSuperview];
//        volumeSymbolLabel = nil;
//    }
//
//    if (drive.volumeName) {
//        volumeSymbolLabel = [[UILabel alloc] init];
//        volumeSymbolLabel.tag = tag;
//        volumeSymbolLabel.text = @"v";
//        UIFont *urwTecSymbol = [UIFont fontWithName:@"UrwTec Symbol" size:36.0];
//        volumeSymbolLabel.backgroundColor = [UIColor clearColor];
//        [volumeSymbolLabel setFont:urwTecSymbol];
////        volumeSymbolLabel.textColor = [UIColor blueColor];
////        volumeSymbolLabel.autoresizingMask = UIViewAutoresizingFlexibleLeftMargin;
//        volumeSymbolLabel.frame = CGRectMake(cell.frame.origin.x, cell.frame.origin.y, 18.0, 15.0);
//        [cell addSubview:volumeSymbolLabel];
//    }
    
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

    self.currentActions = [self operationItemActionsForSelectedOperationItems];
    [self enableActionButton:([self.currentActions count] > 0)];
}

@end
