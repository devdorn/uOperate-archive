//
//  OperationItemActionsLog.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 26.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionsLogViewController.h"
#import "OperationItemActionsLogCell.h"
#import "OperationItemActionLogEntry.h"

#define CellIdentifier @"OperationItemActionsLogCell"

@implementation OperationItemActionsLogViewController

- (id)initWithOperationItemLogItems:(NSMutableArray *)operationItemLogItems andFrame:(CGRect)frame {
    self = [super initWithStyle:UITableViewStyleGrouped];
    if (self) {
        _operationItemLogItems = operationItemLogItems;
        self.view.frame = frame;
        // iPhones need "done" Button
        if (!Common.isIPad) {
            UIBarButtonItem *doneItem = [[UIBarButtonItem alloc]initWithBarButtonSystemItem:UIBarButtonSystemItemDone target:self action:@selector(done:)];
            [[self navigationItem] setLeftBarButtonItem:doneItem];
        }
        self.tableView.allowsSelection = NO;
    }
    return self;
}

- (id)initWithOperationItemLogItems:(NSMutableArray *)operationItemLogItems {
    return [self initWithOperationItemLogItems:[NSMutableArray array] andFrame:self.view.frame];
}

- (id)init {
    return [self initWithOperationItemLogItems:[NSMutableArray array]];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    // Load the NIB files
    UINib *nib = [UINib nibWithNibName:@"OperationItemActionsLogCell" bundle:nil];
    
    // Register this NIB which contains the cell
    [[self tableView] registerNib:nib forCellReuseIdentifier:CellIdentifier];
}

- (void)done:(id)sender {
    [[self presentingViewController]dismissViewControllerAnimated:YES                                                       
                                                       completion:NULL];
}

#pragma mark - OperationItemActionsLogCellDelegate

- (NSIndexPath *)indexPathForCell:(UITableViewCell *)cell {
    return [[self tableView] indexPathForCell:cell];
}

- (void)cancelProcess:(id)sender forCellAtIndexPath:(NSIndexPath *)indexPath {
    OperationItemActionLogEntry *logEntry = [[self operationItemLogItems] objectAtIndex:indexPath.row];
    XLog(@"cancel process for entry: %@", logEntry.processItemTitle);      
}

- (void)replyProcess:(id)sender forCellAtIndexPath:(NSIndexPath *)indexPath {
    OperationItemActionLogEntry *logEntry = [[self operationItemLogItems] objectAtIndex:indexPath.row];
    XLog(@"reply process for entry: %@", logEntry.processItemTitle);      
}

#pragma mark - TableViewDelegate

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.operationItemLogItems.count;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return ActionsLogCellHeight;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    OperationItemActionsLogCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (indexPath.row % 2 == 0) {
        [cell setBackgroundColor:[[UTThemeManager sharedTheme] alternateCellBackgroundColor]];
    } else {
        [cell setBackgroundColor:[[UTThemeManager sharedTheme] cellBackgroundColor]];
    }

    cell.delegate = self;
    
    OperationItemActionLogEntry *logEntry = [[self operationItemLogItems] objectAtIndex:indexPath.row];
    
    cell.headlineLabel.text = [NSString stringWithFormat:@"%@, %@", logEntry.processItemTitle, logEntry.processDescription];
    cell.contentTextView.text = logEntry.processStatusText;
    
    UIImage *statusImage = [[UTThemeManager sharedTheme]statusImageForStatus:logEntry.processStatus];
    [cell.statusImageView setImage:statusImage];
    if (logEntry.processStatus == ProcessStatusWaiting) {
        cell.replyButton.hidden = NO;
    }
    
    return cell;
}

@end
