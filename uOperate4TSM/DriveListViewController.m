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

#import "OperationItemActionParametersViewController.h"
#import "OperationItemAction.h"
#import "OperationItemActionParameterGroup.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"

@implementation DriveListViewController

- (id)init {
    self = [super init];
    if (self) {
        [self setTitle:@"Drives"];
        _sortItems = [Drive entitySortColumnTitles];
        [self setSortView:[[SortView alloc] initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, 60.0) 
                                             andSortItems:_sortItems]];
        [[self sortView] setDelegate:self];
        [[self view] addSubview:[self sortView]];
        
        [[self sortView] triggerSortWithCurrentValues];
    }
    return self;
}

- (void)refreshData:(id)sender {
//    XLog(@"%@", NSStringFromSelector(_cmd));  
    [self setSourceItems:[[OperationsStore sharedStore]fetchDrivesForServer:[self currentServer]]];
    // test if sortview is ready (isn't the case on load of view (see init))
    if ([self sortView]) {
        [[self sortView] triggerSortWithCurrentValues];        
    }
}

- (NSArray *)operationItemActionsForSelectedOperationItems {
    return [Drive operationItemActionsForOperationItems:[self selectedItems] 
                                             andVersion:[[self currentServer] version]];
} 

#pragma mark - SortViewDelegate

- (void)sortView:(SortView *)sortView didSelectSortItemAtIndex:(NSInteger)index withDirection:(SortDirection)sortDirection{
   // XLog(@"Sort witdh %d %@", index, sortDirection);
    
    KeyLabelValue *item = [_sortItems objectAtIndex:index];
    if (item) {
      //  XLog(@"Found: %@, sort by %@", [item label], [item key]);
        [[self sourceItems] sortUsingDescriptors:[Drive sortDescriptorsForKey:[item key] sortDirection:sortDirection]];
        [[self tableView] reloadData];
    }       
}

- (NSString *)keyPrefixForSavedSortParameters {
    return @"Drives";
}

#pragma mark - OperationItemActionParametersViewControllerDelegate

- (void)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController didChangeOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction {

    if (operationItemAction) {
        // DO something
        XLog(@"Done with operationItemAction %@", [operationItemAction name]);
    }else {
        XLog(@"Cancel");
    }
    
    [self dismissModalViewControllerAnimated:YES];

}

- (BOOL)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionPropertiesViewController canAcceptOperationItemActionParameterValuesOfOperationItemAction:(OperationItemAction *)operationItemAction {
   
    for (OperationItemActionParameterGroup *group in operationItemAction.parameterGroups) {
        for (OperationItemActionParameter *param in group.parameters) {
            XLog(@"Validate Values of: %@", [param name]);
        }
    }
    return YES;
}


#pragma mark - TableView

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return [[self sourceItems] count];
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
    Drive *selectedDrive = [[self sourceItems] objectAtIndex:indexPath.row];
    
    if ([cell accessoryType] == UITableViewCellAccessoryCheckmark) {
        [[self selectedItems] removeObject:selectedDrive];
        [cell setAccessoryType:UITableViewCellAccessoryNone];
    }else {
        [[self selectedItems] addObject:selectedDrive];
        [cell setAccessoryType:UITableViewCellAccessoryCheckmark];
    }

    // Update status bar
    [self setToolbarMessage:[NSString stringWithFormat:@"%d/%d", [[self sourceItems] count], [[self selectedItems] count]]];

    NSArray *actions = [self operationItemActionsForSelectedOperationItems];
    [self enableActionButton:([actions count] > 0)];
    
    [tableView deselectRowAtIndexPath:indexPath animated:YES]; 
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    OperationItemCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    
    [cell setDelegate:self];
    [cell setAccessoryType:UITableViewCellAccessoryCheckmark];
    
    Drive *drive = [[self sourceItems] objectAtIndex:[indexPath row]];

    UIImage *statusImage = [UIImage imageNamed:[NSString stringWithFormat:@"status-%d.png", [drive isOnline]]];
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
        [cell setAccessoryType:UITableViewCellAccessoryCheckmark];    
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];    
    }
    
    return cell;
}

@end
