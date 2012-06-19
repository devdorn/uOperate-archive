//
//  DriveListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "DriveListViewController.h"
#import "OperationalStore.h"
#import "Default1Cell.h"
#import "Drive.h"
#import "OperationItem.h"
#import "SortView.h"
#import "KeyLabelValue.h"

#import "ActionParametersViewController.h"

@implementation DriveListViewController

- (id)init {
    self = [super init];
    if (self) {
        [self setTitle:@"Drives"];
        _currentDriveAction = DriveActionNone;
        _sortBarButton = [[UIBarButtonItem alloc] 
                                initWithBarButtonSystemItem:UIBarButtonSystemItemOrganize
                                target:self
                                action:@selector(toggleSortBar:)];        
        [[self navigationItem] setRightBarButtonItems:[NSArray arrayWithObjects:
                                                       [self refreshButton], _sortBarButton, nil] 
                                             animated:YES];
        _sortItems = [Drive entitySortColumnTitles];
        _sortView = [[SortView alloc] initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, 60.0) 
                                       andSortItems:_sortItems];
        _sortView.delegate = self;
        [[self view] addSubview:_sortView];
        [_sortView triggerSortWithCurrentValues];
    }
    return self;
}

- (void)toggleSortBar:(id)sender {
    if (_sortView.isHidden) {
        [_sortView setHidden:NO animated:YES];
    } else {
        [_sortView setHidden:YES animated:YES];
    }
}

- (void)refreshData:(id)sender {
//    XLog(@"%@", NSStringFromSelector(_cmd));  
    _sourceItems = [[OperationalStore sharedStore]fetchDrivesForServer:[self currentServer]];
    // test if sortview is ready (isn't the case on load of view (see init))
    if (_sortView) {
        [_sortView triggerSortWithCurrentValues];        
    }
}

#pragma mark - SortViewDelegate
- (void)sortView:(SortView *)sortView didSelectSortItemAtIndex:(NSInteger)index withDirection:(SortDirection)sortDirection{
   // XLog(@"Sort witdh %d %@", index, sortDirection);
    
    KeyLabelValue *item = [_sortItems objectAtIndex:index];
    if (item) {
      //  XLog(@"Found: %@, sort by %@", [item label], [item key]);
        [_sourceItems sortUsingDescriptors:[Drive sortDescriptorsForKey:[item key] sortDirection:sortDirection]];
        [[self tableView] reloadData];
    }       
}

- (void)sortView:(SortView *)sortView didHide:(BOOL)hide {
//    XLog(@"%@", NSStringFromSelector(_cmd));  
    CGRect tableFrame = self.tableView.frame;
    [[self tableView]setFrame:CGRectMake(tableFrame.origin.x, 
                                         0, 
                                         tableFrame.size.width, 
                                         tableFrame.size.height)];
}

- (void)sortView:(SortView *)sortView didShowWithRect:(CGRect)rect {
//    XLog(@"%@", NSStringFromSelector(_cmd)); 
//    XLog(@"frame with %f, height %f", rect.size.width, rect.size.height);
    
    CGRect tableFrame = self.tableView.frame;
    [[self tableView]setFrame:CGRectMake(tableFrame.origin.x, 
                                         rect.size.height + rect.origin.y, 
                                         tableFrame.size.width, 
                                         tableFrame.size.height)];
}

#pragma mark - Actions

- (void)chooseAction:(id)sender {
//    XLog(@"%@", NSStringFromSelector(_cmd));
    int selected = [[self selectedItems] count];
      
    UIActionSheet *actionSheet = [[UIActionSheet alloc] initWithTitle:[NSLocalizedString(@"Choose Action", @"Headline for ActionSheet") stringByAppendingString:@":"]
                                                        delegate:self
                                               cancelButtonTitle:nil
                                          destructiveButtonTitle:nil
                                               otherButtonTitles:nil];
   
    [actionSheet setTag:ActionsDialogTagNumber];
    [actionSheet setActionSheetStyle:UIActionSheetStyleBlackTranslucent];
    
    // dynamic build of buttons
    // Btw: cancel is only shown on iPhone. This is by design!
    
    int maxCount = 5;
    for (int i = 0; i < maxCount; i++) {
        if (i < 2 && selected > 0) {
            [actionSheet addButtonWithTitle:[NSString stringWithFormat:@"Set %d Drive(s) Offline", selected]];
            [actionSheet addButtonWithTitle:[NSString stringWithFormat:@"Set %d Drive(s) Online", selected]];
            i = 1;
            continue;
        }
        
        [actionSheet addButtonWithTitle:[NSString stringWithFormat:@"Action for operation %d", i]];
        // Last Button
        if (i + 1 == maxCount) {
            // done, add last Button "Cancel"
            [actionSheet addButtonWithTitle:@"Cancel"];
            //set index cancel button (in the set of dynamic buttons)
            [actionSheet setCancelButtonIndex:maxCount];
        }
        
    }
    if ([actionSheet numberOfButtons] > 0) {
        [actionSheet showFromBarButtonItem:[self actionButton] animated:YES];
    }
}

- (NSArray *)operationItemActionsForSelectedOperationItems {
    // DUMMY!!!
    return [NSArray arrayWithObjects:@"Set Drive(s) Offline", @"Set Drive(s) Online", nil];
}


#pragma mark - ActionPropertiesViewControllerDelegate

- (void)actionPropertiesViewController:(ActionParametersViewController *)actionPropertiesViewController
                    didChangeProperties:(NSArray *)properties {

    if (properties) {
        // DO something
        XLog(@"Done with Properties %d", [properties count]);
    }else {
        XLog(@"Cancel");
    }
    
    [self dismissModalViewControllerAnimated:YES];
}

- (BOOL)actionPropertiesViewController:(ActionParametersViewController *)actionPropertiesViewController 
    canAcceptValuesOfActionsProperties:(NSArray *)properties {
    
    for (id obj in properties) {
        XLog(@"Validate Values of: %@", obj);
    }
    
    return YES;
}

#pragma mark - ActionSheetDelegate

- (void)actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex {
//    XLog(@"%@ Button Index: %d", NSStringFromSelector(_cmd), buttonIndex);

    // Identifier the actions
    if ([actionSheet tag] == ActionsDialogTagNumber) {
         _currentDriveAction = buttonIndex;
        if (_currentDriveAction == DriveActionSetOffline 
            || _currentDriveAction == DriveActionSetOnline) { // online / offline
           [self dialogOKCancelWithTitle:@"Proceed with action?"];
        } else { // TestDialogs
            if ([actionSheet cancelButtonIndex] != buttonIndex) {
                NSArray *arr = [[NSArray alloc] 
                                      initWithObjects:
                                      @"Value1",
                                      @"Value2",
                                      @"Value3",
                                      @"Value4",
                                      nil];
                
                ActionParametersViewController *dummy = [[ActionParametersViewController alloc] initWithActionProperties:arr];
                [dummy setTitle:[actionSheet buttonTitleAtIndex:buttonIndex]];
                [dummy setDelegate:self];
                
                UINavigationController *navigationController = [[UINavigationController alloc]
                                                                initWithRootViewController:dummy];

                [navigationController setModalPresentationStyle:UIModalPresentationFormSheet];
                [navigationController setModalTransitionStyle:UIModalTransitionStyleCoverVertical];
                
                [self presentViewController:navigationController animated:YES completion: nil];
            }
        }
    } else if (buttonIndex == 0) { // OK!
        for (Drive *drive in [self selectedItems]) {
            if (_currentDriveAction == DriveActionSetOffline) {
                [drive setOnline:NO];
            }else if (_currentDriveAction == DriveActionSetOnline) {
                [drive setOnline:YES];
            }
        }
//        if ([[self selectedItems] count] > 0) {
//            [[self tableView]reloadData];
//        }
//        [[self selectedItems] removeAllObjects];
    }
}

#pragma mark - OperationsViewControllerDataSource

- (OperationItem *)operationsViewController:(UIViewController *)viewController 
             operationItemForRowAtIndexPath:(NSIndexPath *)indexPath {
     return [_sourceItems objectAtIndex:[indexPath row]];
}

#pragma mark - TableView

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return [_sourceItems count];
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
    Drive *selectedDrive = [_sourceItems objectAtIndex:indexPath.row];
    
    if ([cell accessoryType] == UITableViewCellAccessoryCheckmark) {
        [[self selectedItems] removeObject:selectedDrive];
        [cell setAccessoryType:UITableViewCellAccessoryNone];
    }else {
        [[self selectedItems] addObject:selectedDrive];
        [cell setAccessoryType:UITableViewCellAccessoryCheckmark];
    }

    // Update status bar
    [self setToolbarMessage:[NSString stringWithFormat:@"%d/%d", [_sourceItems count], [[self selectedItems] count]]];

    NSArray *actions = [self operationItemActionsForSelectedOperationItems];
    [self enableActionButton:([actions count] > 0)];
    
    [tableView deselectRowAtIndexPath:indexPath animated:YES]; 
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    Default1Cell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    
    [cell setController:self];
    [cell setTableView:tableView];
    [cell setAccessoryType:UITableViewCellAccessoryCheckmark];
    
    Drive *drive = [_sourceItems objectAtIndex:[indexPath row]];

    UIImage *statusImage = [UIImage imageNamed:[NSString stringWithFormat:@"status-%d.png", [drive isOnline]]];
    [[cell rightImageView] setImage:statusImage];
    
    // DUMMY!!
    if (indexPath.row % 2 == 0) {
        int num = rand();
        if (num % 2 == 0) {
            [[cell additionalInfoLabel] setText:@"waiting..."];
            [[cell additionalInfoLabel] setTextColor:[UIColor yellowColor]];
            [[cell additionalInfoLabel] setShadowColor:[UIColor grayColor]];
            [[cell additionalInfoLabel] setShadowOffset:CGSizeMake(0.2, 0.2)];
        } else {
            [[cell additionalInfoLabel] setText:@"running..."];
            [[cell additionalInfoLabel] setTextColor:[UIColor greenColor]];
            [[cell additionalInfoLabel] setShadowColor:[UIColor grayColor]];
            [[cell additionalInfoLabel] setShadowOffset:CGSizeMake(0.2, 0.2)];
        }
    } else {
        [[cell additionalInfoLabel] setText:@""];
    }
    
    if ([[[cell additionalInfoLabel]text]length] > 0) {
        [cell setHideAdditionalInfoLabel:NO];
    }else {
        [cell setHideAdditionalInfoLabel:YES];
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

- (void)didRotateFromInterfaceOrientation:(UIInterfaceOrientation)fromInterfaceOrientation {
    [super didRotateFromInterfaceOrientation:fromInterfaceOrientation];
    
    CGRect frame = [self returnSplitViewDetailFrameSizeFromUIViewController:self forInterfaceOrientation:self.interfaceOrientation];
    
    [_sortView setFrame:frame];
    [_sortView adjustLayoutToInterfaceOrientation:fromInterfaceOrientation];
}

@end
