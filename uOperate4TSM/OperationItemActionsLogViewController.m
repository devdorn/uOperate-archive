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
@synthesize operationItemLogItems = _operationItemLogItems;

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
                                                       completion:nil];
}

#pragma mark - OperationItemActionsLogCellDelegate

- (NSIndexPath *)indexPathForCell:(UITableViewCell *)cell {
//    XLog(@"%@", NSStringFromSelector(_cmd));  
    return [[self tableView] indexPathForCell:cell];
}

- (void)cancelProcess:(id)sender forCellAtIndexPath:(NSIndexPath *)indexPath {
//    XLog(@"%@", NSStringFromSelector(_cmd));      
    OperationItemActionLogEntry *logEntry = [[self operationItemLogItems] objectAtIndex:indexPath.row];
    XLog(@"cancel process for entry: %@", logEntry.operationItemName);      
}

- (void)replyProcess:(id)sender forCellAtIndexPath:(NSIndexPath *)indexPath {
//    XLog(@"%@", NSStringFromSelector(_cmd));          
    OperationItemActionLogEntry *logEntry = [[self operationItemLogItems] objectAtIndex:indexPath.row];
    XLog(@"reply process for entry: %@", logEntry.operationItemName);      
}

#pragma mark - TableViewDelegate

-(CGFloat)tableView:(UITableView*)tableView heightForHeaderInSection:(NSInteger)section {
    // we need this do get the little gab between the cells (except for the first header)
    if(section == 0)
        return 6.0;
    return 1.0;
}

-(CGFloat)tableView:(UITableView*)tableView heightForFooterInSection:(NSInteger)section {
    // we need this do get the little gab between the cells
    return 1.0;
}


-(UIView*)tableView:(UITableView*)tableView viewForHeaderInSection:(NSInteger)section {
    // we need this do get the little gab between the cells
    return [[UIView alloc] initWithFrame:CGRectMake(0, 0, 0, 0)];
}

-(UIView*)tableView:(UITableView*)tableView viewForFooterInSection:(NSInteger)section {
    // we need this do get the little gab between the cells
    return [[UIView alloc] initWithFrame:CGRectMake(0, 0, 0, 0)];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
     // we use section in case of rows do get the little gab between the cells
    return 1;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
     // we use section in case of rows do get the little gab between the cells
    return self.operationItemLogItems.count;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return ActionsLogCellHeight;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    OperationItemActionsLogCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    cell.delegate = self;
    
    // we use section in case of rows!
    OperationItemActionLogEntry *logEntry = [[self operationItemLogItems] objectAtIndex:indexPath.section];
    
    // TBD!
    cell.headlineLabel.text = [NSString stringWithFormat:@"%@, %@", logEntry.operationItemActionName, logEntry.operationItemName];
    cell.contentTextView.text = @"Lorem ipsum dolor sit amet, consectetur adipiscing elit. Fusce condimentum venenatis molestie. Aliquam pellentesque cursus augue eget ultricies. Donec gravida massa sit amet nisi lacinia vel semper libero hendrerit. Aenean eget diam vitae dui molestie commodo vel vitae sapien. Nullam at leo sed sapien dignissim convallis eget eleifend ipsum. Nunc ornare, diam eget faucibus adipiscing, tortor magna bibendum libero, ac hendrerit diam risus vitae diam. Donec elit enim, hendrerit eget adipiscing a, varius vel neque. Curabitur eget est nec arcu pellentesque pellentesque quis sit amet nunc. Proin velit risus, vehicula et venenatis laoreet, accumsan ac justo. Phasellus varius faucibus odio nec dapibus. Sed ac porttitor turpis. Morbi in nibh quis augue consequat hendrerit.";
    
    UIImage *statusImage = [UIImage imageNamed:[NSString stringWithFormat:@"status-%d.png", logEntry.actionStatus]];
    UIImageView *imageView = [[UIImageView alloc] initWithImage:statusImage];
    [cell.statusView addSubview:imageView];
    if (logEntry.actionStatus == OperationItemActionStatusWaiting) {
        cell.replyButton.hidden = NO;
    }
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [self.tableView deselectRowAtIndexPath:indexPath animated:NO];
}

@end
