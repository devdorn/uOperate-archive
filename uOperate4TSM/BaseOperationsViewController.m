//
//  BaseOperationsUITableViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseOperationsViewController.h"
#import "Constants.h"
#import "Default1Cell.h"

@implementation BaseOperationsViewController

@synthesize tableView = _tableView;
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
        
        // Different colors for different colored toolbars (iPad / iPhone)
        //[[self toolbarViewLabel] setTextColor:[UIColor colorWithRed:255/0.0 green:255/0.0 blue:255.0/50.0 alpha:0.5]];
        [[self toolbarViewLabel] setTextColor: (Common.isIPad) ? [UIColor blackColor] : [UIColor whiteColor]];
        //        [[self toolbarViewLabel] setShadowColor:[UIColor blackColor]];
        //        [[self toolbarViewLabel] setShadowOffset:CGSizeMake(1.0, 1.0)];
        
        [[self toolbarView] addSubview:[self toolbarViewLabel]];
        
        UIBarButtonItem *spacer1 = [[UIBarButtonItem alloc] 
                                    initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace 
                                    target:nil 
                                    action:nil];
        
        UIBarItem *view = [[UIBarButtonItem alloc] initWithCustomView:[self toolbarView]];
        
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
    [[self navigationController] setToolbarHidden:NO];
}

- (void)viewWillDisappear:(BOOL)animated {
    [[self navigationController] setToolbarHidden:YES];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    // Load the NIB files
    UINib *nib = [UINib nibWithNibName:@"Default1Cell" bundle:nil];
    
    // Register this NIB which contains the cell
    [[self tableView] registerNib:nib forCellReuseIdentifier:CellIdentifier];
}

- (void)loadView {
    [super loadView];
    
    CGRect frame = [self returnSplitViewDetailFrameSizeFromUIViewController:self forInterfaceOrientation:self.interfaceOrientation];
    
    self.view = [[UIView alloc]initWithFrame:frame];
    [[self view] setBackgroundColor:[UIColor redColor]];
    
    self.tableView = [[UITableView alloc] initWithFrame:self.view.frame style:UITableViewStylePlain];
    
    [[self tableView] setDelegate:self];
    [[self tableView] setDataSource:self];
    [[self tableView] setRowHeight:Default1CellHeight];
    self.tableView.autoresizingMask = (UIViewAutoresizingFlexibleHeight | UIViewAutoresizingFlexibleWidth);
    
    [[self view] addSubview:self.tableView];
    [self refreshData:nil];
}


#pragma mark - TableViewDelegate
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 0;
}

// Row display. Implementers should *always* try to reuse cells by setting each cell's reuseIdentifier and querying for available reusable cells with dequeueReusableCellWithIdentifier:
// Cell gets various attributes set automatically based on table (separators) and data source (accessory views, editing controls)

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    Default1Cell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    return cell;
}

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
