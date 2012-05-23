//
//  DriveListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "DriveListViewController.h"

#define ActionsDialogTagNumber 1000

@implementation DriveListViewController

-(id)initWithStyle:(UITableViewStyle)style {
    self = [super initWithStyle:style];
    if (self) {
        [self setTitle:@"Drives"];
        _selectedDrives = [NSMutableArray array];
        _currentDriveAction = DriveActionNone;
        [self initToolbar];
    }
    
    return self;
}

- (void)initToolbar {
    _actionButton = [[UIBarButtonItem alloc]
                                    initWithBarButtonSystemItem:UIBarButtonSystemItemAction 
                                                           target:self 
                                                           action:@selector(chooseAction:)];

  //  [_actionButton setEnabled:NO];
    
    UIBarButtonItem *spacer = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace target:nil action:nil];
    
    [self setToolbarItems:[NSArray arrayWithObjects:spacer, _actionButton, nil] animated:YES];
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
        [actionSheet showFromBarButtonItem:_actionButton animated:YES];
    }

}

#pragma mark - AlertView Delegate

- (void)alertView:(UIAlertView *)alertView clickedButtonAtIndex:(NSInteger)buttonIndex {
    NSLog(@"%@ Button Index: %d", NSStringFromSelector(_cmd), buttonIndex);
    if (buttonIndex == 1) { // OK
        NSString *action = nil;
        if (_currentDriveAction == DriveActionSetOffline) {
            action = @"offline";
        }else if (_currentDriveAction == DriveActionSetOnline) {
            action = @"online";
        }
        
        for (NSIndexPath *path in _selectedDrives) {
            UITableViewCell *cell = [[self tableView] cellForRowAtIndexPath:path];
            [cell setAccessoryType:UITableViewCellAccessoryNone];
            [[cell textLabel] setText:[NSString stringWithFormat:@"%@ >%@<", @"Drives, TBD", action]];
        }
        
        [_selectedDrives removeAllObjects];
    }
}

#pragma mark - ActionSheet Delegate

- (void)actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex {
    NSLog(@"%@ Button Index: %d", NSStringFromSelector(_cmd), buttonIndex);
    
    _currentDriveAction = buttonIndex;
    // Identifier th actions
    if ([actionSheet tag] == ActionsDialogTagNumber) {
        if (_currentDriveAction == DriveActionSetOffline 
            || _currentDriveAction == DriveActionSetOnline) { // online / offline
            
            //        BOOL setOffline = (_currentDriveAction == DriveActionSetOffline);
            //        NSString *message = [NSString stringWithFormat:@"Do you really want to set the selected %d Drive(s) %@?",[_selectedDrives count], (setOffline) ? @"offline" : @"online"];
            //        
            //        UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Selected Drives" message:message delegate:self cancelButtonTitle:@"Cancel" otherButtonTitles:@"OK", nil];
            //        [alert show];
            
            [self dialogOKCancelAction];
        }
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

    // for use with iPad. Because normaly iPad didn't hso the cancel Button
    [actionSheet addButtonWithTitle:@"OK"];
    [actionSheet addButtonWithTitle:@"Cancel"];
    [actionSheet setDestructiveButtonIndex:0];
//    [actionSheet setCancelButtonIndex:1];

    [actionSheet setActionSheetStyle:UIActionSheetStyleBlackTranslucent];
	[actionSheet showInView:self.view]; // show from our table view (pops up in the middle of the table)
}


#pragma mark - Table view data source

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 100;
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
    static NSString *cellIdentifier = @"ServerCell";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:cellIdentifier];
    
    if(cell == nil){
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:cellIdentifier]; 
    }
    
    [[cell textLabel] setText:@"Drives, TBD"];
    
    if ([_selectedDrives containsObject:indexPath]) {
        [cell setAccessoryType:UITableViewCellAccessoryCheckmark];    
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];    
    }
    
    return cell;
}
@end
