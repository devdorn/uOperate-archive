//
//  DriveListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "DriveListViewController.h"
#import "OperationalStore.h"
#import "ThreeTextLinesWithRHLabelCell.h"
#import "Drive.h"
#import "OperationDetailViewController.h"

#define ActionsDialogTagNumber 1000
#define CellIdentifier @"ThreeTextLinesWithRHLabelCell"

@implementation DriveListViewController

-(id)initWithStyle:(UITableViewStyle)style {
    self = [super initWithStyle:style];
    if (self) {
        [self setTitle:@"Drives"];
        _selectedDrives = [NSMutableArray array];
        _currentDriveAction = DriveActionNone;
        
        [[self tableView] setRowHeight:ThreeTextLinesWithRHLabelCellHeight];
        [self refreshData:nil];
    }
    
    return self;
}
- (void)refreshData:(id)sender {
    NSLog(@"%@", NSStringFromSelector(_cmd));    
    _driveList = [[OperationalStore sharedStore]fetchDrivesForServer:[self currentServer]];
    [[self tableView] reloadData];
}

- (void)showInfo:(id)sender atIndexPath:(NSIndexPath *) ip{
    
 //   NSLog(@"Going to show the info for %@", ip);
    
    // get the item for the index path
    Drive *drive = [[[OperationalStore sharedStore] fetchDrivesForServer:[self currentServer]] objectAtIndex:[ip row]];

    CGSize frameSize = CGSizeMake(320, 480);
    
    // Create a new DetailViewController and set its item
    OperationDetailViewController *detailController = [[OperationDetailViewController alloc] initWithDetailObject:drive andFrame:CGRectMake(0, 0, frameSize.width, frameSize.height)];
    [detailController setTitle:[drive driveName]];
    
    UINavigationController *navController = [[UINavigationController alloc]initWithRootViewController:detailController];

//    [navController setModalPresentationStyle:UIModalPresentationFormSheet];
//    [navController setModalTransitionStyle:UIModalTransitionStyleCoverVertical];
    
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad) {
        
        // Make a rectangle that the frame of the button relative to 
        // our table view
        CGRect rect = [[self view] convertRect:[sender bounds] fromView:sender];
        
        // Present a 320x500 popover 
        // TBD!!!
        [[detailController view] setFrame:CGRectMake(0, 0, frameSize.width, frameSize.height)];
        
        _infoPopover = [[UIPopoverController alloc] initWithContentViewController:navController];
        [_infoPopover setDelegate:self];
        [_infoPopover setPopoverContentSize:CGSizeMake(320, 480)];
        [_infoPopover presentPopoverFromRect:rect 
                                      inView:[self view] 
                    permittedArrowDirections:UIPopoverArrowDirectionAny 
                                    animated:YES];
    }else {
        [self presentViewController:navController animated:YES completion:nil];
    }
}

- (void)popoverControllerDidDismissPopover:(UIPopoverController *)popoverController
{
    _infoPopover = nil;
}

- (void)viewDidLoad {
    
    [super viewDidLoad];
    
    // Load the NIB files
    UINib *nib = [UINib nibWithNibName:@"ThreeTextLinesWithRHLabelCell" bundle:nil];
    
    // Register this NIB which contains the cell
    [[self tableView] registerNib:nib forCellReuseIdentifier:CellIdentifier];
}

#pragma mark - Actions

- (void)chooseAction:(id)sender {
    NSLog(@"%@", NSStringFromSelector(_cmd));
    int selected = [_selectedDrives count];
    // cancel is only shown on iPhone. This is by design!
      
    UIActionSheet *actionSheet = [[UIActionSheet alloc] initWithTitle:[NSLocalizedString(@"Choose Action", @"Headline for ActionSheet") stringByAppendingString:@":"]
                                                        delegate:self
                                               cancelButtonTitle:nil
                                          destructiveButtonTitle:nil
                                               otherButtonTitles:nil];
   
    [actionSheet setTag:ActionsDialogTagNumber];
    [actionSheet setActionSheetStyle:UIActionSheetStyleBlackTranslucent];
    
    //dynamic build of buttons
    int maxCount = 10;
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

#pragma mark - AlertView Delegate

// TEST
//- (void)alertView:(UIAlertView *)alertView clickedButtonAtIndex:(NSInteger)buttonIndex {
//    NSLog(@"%@ Button Index: %d", NSStringFromSelector(_cmd), buttonIndex);
//    if (buttonIndex == 1) { // OK
//        NSString *action = nil;
//        if (_currentDriveAction == DriveActionSetOffline) {
//            action = @"offline";
//        }else if (_currentDriveAction == DriveActionSetOnline) {
//            action = @"online";
//        }
//        
//        for (NSIndexPath *path in _selectedDrives) {
//            UITableViewCell *cell = [[self tableView] cellForRowAtIndexPath:path];
//            [cell setAccessoryType:UITableViewCellAccessoryNone];
//            [[cell textLabel] setText:[NSString stringWithFormat:@"%@ >%@<", @"Drives, TBD", action]];
//        }
//        
//        [_selectedDrives removeAllObjects];
//    }
//}

#pragma mark - ActionSheet Delegate

- (void)actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex {
    NSLog(@"%@ Button Index: %d", NSStringFromSelector(_cmd), buttonIndex);
    
    // Identifier the actions
    if ([actionSheet tag] == ActionsDialogTagNumber) {
         _currentDriveAction = buttonIndex;
        if (_currentDriveAction == DriveActionSetOffline 
            || _currentDriveAction == DriveActionSetOnline) { // online / offline
            
            //        BOOL setOffline = (_currentDriveAction == DriveActionSetOffline);
            //        NSString *message = [NSString stringWithFormat:@"Do you really want to set the selected %d Drive(s) %@?",[_selectedDrives count], (setOffline) ? @"offline" : @"online"];
            //        
            //        UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Selected Drives" message:message delegate:self cancelButtonTitle:@"Cancel" otherButtonTitles:@"OK", nil];
            //        [alert show];
            
            [self dialogOKCancelAction];
        }
    }else if (buttonIndex == 0) { // OK!
        for (NSIndexPath *path in _selectedDrives) {
            UITableViewCell *cell = [[self tableView] cellForRowAtIndexPath:path];
            [cell setAccessoryType:UITableViewCellAccessoryNone];
            Drive *drive = [_driveList objectAtIndex:[path row]];
            if (_currentDriveAction == DriveActionSetOffline) {
                [drive setOnline:NO];
            }else if (_currentDriveAction == DriveActionSetOnline) {
                [drive setOnline:YES];
            }
        }
        if ([_selectedDrives count] >0) {
            [[self tableView]reloadData];
        }
        [_selectedDrives removeAllObjects];
    }
}

- (void)dialogOKCancelAction
{
    // TODO: not optimal!!
    // iPad don't show cancel Button. This button is black
	// open a dialog with an OK and cancel button
	UIActionSheet *actionSheet = [[UIActionSheet alloc] initWithTitle:@"Do you really want to hurt me?"
                                                             delegate:self 
                                                    cancelButtonTitle:nil 
                                               destructiveButtonTitle:nil 
                                                    otherButtonTitles:nil];

    // for use with iPad. Because normaly iPad didn't uses the cancel Button
    [actionSheet addButtonWithTitle:@"OK"];
    [actionSheet addButtonWithTitle:@"Cancel"];
    [actionSheet setDestructiveButtonIndex:0];
    // -> Not for iPad because cancel button disapears! >>[actionSheet setCancelButtonIndex:1];

    [actionSheet setActionSheetStyle:UIActionSheetStyleBlackTranslucent];
	[actionSheet showInView:self.view]; // show from our table view (pops up in the middle of the table)
}


#pragma mark - Table view data source

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return [_driveList count];
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
    if ([cell accessoryType] == UITableViewCellAccessoryCheckmark) {
        [_selectedDrives removeObject:indexPath];
        [cell setAccessoryType:UITableViewCellAccessoryNone];
    }else {
        [_selectedDrives addObject:indexPath];
        [cell setAccessoryType:UITableViewCellAccessoryCheckmark];
    }

    [tableView deselectRowAtIndexPath:indexPath animated:YES]; 
    NSLog(@"%d selected", [_selectedDrives count]);
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    ThreeTextLinesWithRHLabelCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    [cell setController:self];
    [cell setTableView:tableView];
    
    Drive *drive = [_driveList objectAtIndex:[indexPath row]];
    if ([drive isOnline]) {
        [[cell rightLabel]setText:@"online"];
    }else {
        [[cell rightLabel]setText:@"offline"];    
    }
    NSMutableArray *headlineTexts = [[NSMutableArray alloc]initWithObjects:[drive libraryName], [drive driveName], nil];
    [[cell headlineLabel]setText:[headlineTexts componentsJoinedByString:@", "]];

    NSMutableArray *subline1Texts = [[NSMutableArray alloc]initWithObjects:[drive deviceType], [drive elementId], [drive acsDriveId], nil];
    [[cell subline1Label]setText:[subline1Texts componentsJoinedByString:@", "]];

    NSMutableArray *subline2Texts = [[NSMutableArray alloc]initWithObjects:[drive driveSerial], [drive driveState], nil];
    [[cell subline2Label]setText:[subline2Texts componentsJoinedByString:@", "]];

    
    if ([_selectedDrives containsObject:indexPath]) {
        [cell setAccessoryType:UITableViewCellAccessoryCheckmark];    
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];    
    }
    
    return cell;
}
@end
