//
//  BaseOperationsUITableViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseOperationsUITableViewController.h"

#define UITableViewCellEditingStyleMultiSelect (3)

@implementation BaseOperationsUITableViewController
@synthesize currentServer = _currentServer;

- (void)viewWillAppear:(BOOL)animated {
  
    // we need to inform the System, so that we cann ammend stuff like Serverlist, etc.
    [[NSNotificationCenter defaultCenter]  postNotificationName:@"OperationsViewLoaded" object:self];

    
    [[self navigationController] setToolbarHidden:NO];
}

- (void) viewWillDisappear:(BOOL)animated {
    [[self navigationController] setToolbarHidden:YES];
}

- (void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.row == 0 || indexPath.row % 2 == 0) {
        UIColor *altCellColor = [UIColor colorWithWhite:0.7 alpha:0.1];
        [cell setBackgroundColor:altCellColor];
    }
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
