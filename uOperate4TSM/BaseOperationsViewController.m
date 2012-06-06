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
@synthesize toolbarView = _toolbarView;
@synthesize toolbarViewLabel = _toolbarViewLabel;

- (id)init {
    self = [super init];
    if (self) {
        // refresh Button
        [self setRefreshButton:[[UIBarButtonItem alloc] 
                                initWithBarButtonSystemItem:UIBarButtonSystemItemRefresh
                                target:self
                                action:@selector(refreshData:)]];    
        [[self navigationItem] setRightBarButtonItem:[self refreshButton]];
        
        // action Button
        [self setActionButton:[[UIBarButtonItem alloc]
                               initWithBarButtonSystemItem:UIBarButtonSystemItemAction 
                               target:self 
                               action:@selector(chooseAction:)]];
        
        // center View
        [self setToolbarView:[[UIView alloc] initWithFrame:CGRectMake(0, 10, 200, 20)]];
        [[self toolbarView] setBackgroundColor:[UIColor clearColor]];
        
        // label for Center view
        [self setToolbarViewLabel: [[UILabel alloc] initWithFrame:CGRectMake(0, 0,[self toolbarView].frame.size.width, 
                                                                                [self toolbarView].frame.size.height)]];
        [[self toolbarViewLabel] setBackgroundColor:[UIColor clearColor]];
        [[self toolbarViewLabel] setFont:[UIFont systemFontOfSize:14.0]];
//        [[self toolbarViewLabel] setTextAlignment:UITextAlignmentCenter];
        
        // TODO: different colors for different colored toolbars (iPad / iPhone)
        //[[self toolbarViewLabel] setTextColor:[UIColor colorWithRed:255/0.0 green:255/0.0 blue:255.0/50.0 alpha:0.5]];
        [[self toolbarViewLabel] setTextColor:[UIColor blackColor]];
//        [[self toolbarViewLabel] setShadowColor:[UIColor blackColor]];
//        [[self toolbarViewLabel] setShadowOffset:CGSizeMake(1.0, 1.0)];
        
        [[self toolbarView] addSubview:[self toolbarViewLabel]];
        
        UIBarButtonItem *spacer1 = [[UIBarButtonItem alloc] 
                                    initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace 
                                    target:nil 
                                    action:nil];
        
        UIBarItem *view = [[UIBarButtonItem alloc] initWithCustomView:[self toolbarView]];


//        UIBarButtonItem *spacer2 = [[UIBarButtonItem alloc] 
//                                    initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace 
//                                    target:nil 
//                                    action:nil];

        [self setToolbarItems:[NSArray arrayWithObjects:view, spacer1, [self actionButton], nil] animated:YES];
    }
    return self;
}
- (void)chooseAction:(id)sender{ /*to override*/}
- (void)refreshData:(id)sender{ /*to override*/}

- (void)setToolbarMessage:(NSString *)message {
    [[self toolbarViewLabel] setText:message];
}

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
    if (indexPath.row % 2 != 0) {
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
*/

@end
