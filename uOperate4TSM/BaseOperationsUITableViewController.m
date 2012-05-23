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


- (void)viewWillAppear:(BOOL)animated {
    [[self navigationController] setToolbarHidden:NO];
}

- (void) viewWillDisappear:(BOOL)animated {
    [[self navigationController] setToolbarHidden:YES];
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
