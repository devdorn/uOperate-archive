//
//  BaseOperationsUITableViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseOperationsViewController.h"
#import "Constants.h"

@implementation BaseOperationsViewController
@synthesize currentServer = _currentServer;
@synthesize refreshButton = _refreshButton;
@synthesize actionButton = _actionButton;

- (id)init {
//    return [self initWithStyle:UITableViewStylePlain];
//}
//
//- (id)initWithStyle:(UITableViewStyle)style
//{
    self = [super init];
    if (self) {
        // Add refresh Button
        [self setRefreshButton:[[UIBarButtonItem alloc] 
                                      initWithBarButtonSystemItem:UIBarButtonSystemItemRefresh
                                      target:self
                                      action:@selector(refreshData:)]];        
        [[self navigationItem] setRightBarButtonItem:[self refreshButton]];
        
        // Toolbar
        [self setActionButton:[[UIBarButtonItem alloc]
                         initWithBarButtonSystemItem:UIBarButtonSystemItemAction 
                         target:self 
                         action:@selector(chooseAction:)]];
        
        UIBarButtonItem *spacer1 = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace target:nil action:nil];
        
//        UIBarButtonItem *spacer2 = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace target:nil action:nil];
        
        [self setToolbarItems:[NSArray arrayWithObjects:spacer1, [self actionButton], nil] animated:YES];
    }
    return self;
}
- (void)chooseAction:(id)sender{ /*to override*/}
- (void)refreshData:(id)sender{ /*to override*/}

- (void)viewWillAppear:(BOOL)animated {
  
    // we need to inform the System, so that we can ammend stuff like Serverlist, etc.
    [[NSNotificationCenter defaultCenter]  postNotificationName:NOTIFICATION_OP_VIEW_LOADED object:self];
    
    [[self navigationController] setToolbarHidden:NO];
}

- (void)viewWillDisappear:(BOOL)animated {
    [[self navigationController] setToolbarHidden:YES];
}


#pragma mark - TableViewDelegate
- (void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.row == 0 || indexPath.row % 2 == 0) {
        UIColor *altCellColor = [UIColor colorWithWhite:0.7 alpha:0.1];
        [cell setBackgroundColor:altCellColor];
    }
}

// Testcode leave for later!!
// #define UITableViewCellEditingStyleMultiSelect (3)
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
