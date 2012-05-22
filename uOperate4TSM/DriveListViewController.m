//
//  DriveListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "DriveListViewController.h"

#define UITableViewCellEditingStyleMultiSelect (3)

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
    
    UIBarButtonItem *refreshButton = [[UIBarButtonItem alloc] 
                                      initWithBarButtonSystemItem:UIBarButtonSystemItemRefresh 
                                      target:self 
                                      action:@selector(refreshList:)];
    
    _actionButton = [[UIBarButtonItem alloc]
                                    initWithBarButtonSystemItem:UIBarButtonSystemItemAction 
                                                           target:self 
                                                           action:@selector(chooseAction:)];

    UIBarButtonItem *spacer = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace target:nil action:nil];
    
    [self setToolbarItems:[NSArray arrayWithObjects:refreshButton, spacer, _actionButton, nil] animated:YES];
}

#pragma mark - Actions

- (void)refreshList:(id)sender {
    NSLog(@"%@", NSStringFromSelector(_cmd));
}

- (void)chooseAction:(id)sender {
    NSLog(@"%@", NSStringFromSelector(_cmd));
    int selected = [_selectedDrives count];
    // cancel is only shown on iPhone. This is by design!
    UIActionSheet *action = [[UIActionSheet alloc] initWithTitle:@"Choose Action:"
                                                        delegate:self
                                               cancelButtonTitle:@"Cancel"
                                          destructiveButtonTitle:[NSString stringWithFormat:@"Set %d Drive(s) Offline", selected]
                                               otherButtonTitles:[NSString stringWithFormat:@"Set %d Drive(s) Online", selected], @"Sort Drives", nil];
    
    [action showFromBarButtonItem:_actionButton animated:YES];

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
    
    // Sort
    if (_currentDriveAction == DriveActionSort) {
        
        // Open Sort?
        
    } else if (_currentDriveAction == DriveActionSetOffline 
               || _currentDriveAction == DriveActionSetOnline) { // online / offline

        BOOL setOffline = (_currentDriveAction == DriveActionSetOffline);
        NSString *message = [NSString stringWithFormat:@"Do you really want to set the selected %d Drive(s) %@?",[_selectedDrives count], (setOffline) ? @"offline" : @"online"];
        
        UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Selected Drives" message:message delegate:self cancelButtonTitle:@"Cancel" otherButtonTitles:@"OK", nil];
        [alert show];
    }
    
}


#pragma mark - View functions

- (void)viewWillAppear:(BOOL)animated {
    [[self navigationController] setToolbarHidden:NO];
}

- (void) viewWillDisappear:(BOOL)animated {
    [[self navigationController] setToolbarHidden:YES];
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
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:cellIdentifier]; 
    }
    
    [[cell textLabel] setText:@"Drives, TBD"];
    
    if ([_selectedDrives containsObject:indexPath]) {
        [cell setAccessoryType:UITableViewCellAccessoryCheckmark];    
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];    
    }
    
    return cell;
}

// Testcode leave for later!!
/*
 - (UITableViewCellEditingStyle)tableView:(UITableView *)tableView editingStyleForRowAtIndexPath:(NSIndexPath *)indexPath {
 return UITableViewCellEditingStyleMultiSelect;
 }
 
 - (void)switchEditing {
 [self.tableView setEditing:![self.tableView isEditing]];
 [self.tableView reloadData]; // force reload to reset selection style
 }
 
 - (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
 if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad) {
 return YES;
 }
 return interfaceOrientation == UIInterfaceOrientationPortrait;    
 }
 */
@end
