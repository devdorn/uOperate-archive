//
//  OperationItemActionsLog.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 26.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionsLogViewController.h"
#import "OperationItemActionsLogCell.h"

#define CellIdentifier @"OperationItemActionsLogCell"

@implementation OperationItemActionsLogViewController
@synthesize actionLogItems = _actionLogItems;

- (void)viewDidLoad {
    [super viewDidLoad];
    
    // Load the NIB files
    UINib *nib = [UINib nibWithNibName:@"OperationItemActionsLogCell" bundle:nil];
    
    // Register this NIB which contains the cell
    [[self tableView] registerNib:nib forCellReuseIdentifier:CellIdentifier];
}


#pragma mark - TableViewDelegate
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.actionLogItems.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    OperationItemActionsLogCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    
    // TBD!
    return cell;
}

@end
