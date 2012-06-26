//
//  BaseOperationsUITableViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationsViewController.h"
#import "OperationItemDetailViewController.h"
#import "OperationItemActionsLogViewController.h"
#import "OperationItemAction.h"
#import "OperationsProcessStore.h"

@implementation OperationsViewController

@synthesize tableView = _tableView;
@synthesize currentServer = _currentServer;
@synthesize refreshButton = _refreshButton;
@synthesize actionButton = _actionButton;
@synthesize toolbarView = _toolbarView;
@synthesize toolbarViewLabel = _toolbarViewLabel;
@synthesize infoPopover = _infoPopover;
@synthesize selectedItems = _selectedItems;
@synthesize sourceItems = _sourceItems;

- (id)init {
    self = [super init];
    if (self) {
         _selectedItems = [NSMutableArray array];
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
        
        [self enableActionButton:NO];
        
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

- (void)enableActionButton:(BOOL)enable {
    [[self actionButton] setEnabled:enable];
}

- (void)refreshData:(id)sender { 
    /*to override*/
    [NSException raise:@"Unimplemented"
                format:[NSString stringWithFormat:@"'%@' must be implemented in subclasses of BaseOperationsViewController.",  NSStringFromSelector(_cmd)]];
}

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
    UINib *nib = [UINib nibWithNibName:@"OperationItemCell" bundle:nil];
    
    // Register this NIB which contains the cell
    [[self tableView] registerNib:nib forCellReuseIdentifier:CellIdentifier];
}

- (void)loadView {
    [super loadView];
    
    // for whatever reason, on iPhone the view is missing 20px!!
    // XLog(@"Framesize: %@", NSStringFromCGRect(self.view.frame));
    // {{0, 20}, {320, 460}}
    if (!Common.isIPad) {
        [[self view] setFrame:CGRectMake(0, 0, 320, 480)]; 
    }
    
    [[self view] setBackgroundColor:[UIColor redColor]];
    
    self.tableView = [[UITableView alloc] initWithFrame:self.view.frame style:UITableViewStylePlain];
    
    [[self tableView] setDelegate:self];
    [[self tableView] setDataSource:self];
    [[self tableView] setRowHeight:OperationItemCellHeight];
    self.tableView.autoresizingMask = (UIViewAutoresizingFlexibleHeight | UIViewAutoresizingFlexibleWidth);
    
    [[self view] addSubview:self.tableView];
    [self refreshData:nil];
}

- (void)presentPopoverControllerWithOperationItem:(OperationItem *)operationItem sender:(id)sender andViewController:(UIViewController *)viewController {
    
    UINavigationController *navController = [[UINavigationController alloc]initWithRootViewController:viewController];
    
    if (Common.isIPad) {
        // Make a rectangle that the frame of the button relative to 
        // our table view
        CGRect rect = [[self view] convertRect:[sender bounds] fromView:sender];
        
        // Present a 320x400 popover 
       // [[viewController view] setFrame:CGRectMake(0, 0, frameSize.width, frameSize.height)];
        
        [self setInfoPopover:[[UIPopoverController alloc] initWithContentViewController:navController]];
        [[self infoPopover] setDelegate:self];
        [[self infoPopover] setPopoverContentSize:CGSizeMake(viewController.view.frame.size.width, 
                                                             viewController.view.frame.size.height)];
        [[self infoPopover] presentPopoverFromRect:rect 
                                            inView:[self view] 
                          permittedArrowDirections:UIPopoverArrowDirectionAny 
                                          animated:YES];
    } else {
        [self presentViewController:navController animated:YES completion:nil];
    }
    
}

#pragma mark - OperationItemCellDelegate

- (NSIndexPath *)indexPathForCell:(UITableViewCell *)cell {
//    XLog(@"%@", NSStringFromSelector(_cmd));  
    return [[self tableView] indexPathForCell:cell];
}

- (void)showItemInfo:(id)sender forCellAtIndexPath:(NSIndexPath *)indexPath {
//    XLog(@"%@", NSStringFromSelector(_cmd));  
    // get the item for the index path
    OperationItem *detail = [self operationsViewController:self operationItemForRowAtIndexPath:indexPath];
    
    CGSize frameSize = ((Common.isIPad) ? CGSizeMake(320, 400) 
                        : CGSizeMake([self view].frame.size.width, [self view].frame.size.height));
    
    // Create a new DetailViewController and set its item
    OperationItemDetailViewController *detailController = [[OperationItemDetailViewController alloc] initWithDetailObject:detail andFrame:CGRectMake(0, 0, frameSize.width, frameSize.height)];
    
    [detailController setTitle:[detail title]];
    [self presentPopoverControllerWithOperationItem:detail sender:sender andViewController:detailController];
}

- (void)showItemProcessesInfo:(id)sender forCellAtIndexPath:(NSIndexPath *)indexPath {
     XLog(@"%@", NSStringFromSelector(_cmd));     
    
    OperationItem *detail = [self operationsViewController:self operationItemForRowAtIndexPath:indexPath];
    
    CGSize frameSize = ((Common.isIPad) ? CGSizeMake(600, 520) 
                        : CGSizeMake([self view].frame.size.width, [self view].frame.size.height));
    
    NSMutableArray *logEntries =  [[OperationsProcessStore sharedStore] fetchCurrentProcessesForOperationItem:detail];

    // Create a new DetailViewController and set its item
    OperationItemActionsLogViewController *detailController = [[OperationItemActionsLogViewController alloc] initWithOperationItemLogItems:logEntries andFrame:CGRectMake(0, 0, frameSize.width, frameSize.height)];
    
    [detailController setTitle:[detail title]];
    [self presentPopoverControllerWithOperationItem:detail sender:sender andViewController:detailController];

}

- (NSArray *)operationItemActionsForSelectedOperationItems {
    [NSException raise:@"Unimplemented"
                format:[NSString stringWithFormat:@"'%@' must be implemented in subclasses of BaseOperationsViewController.",  NSStringFromSelector(_cmd)]];
    return [NSArray array];
}

- (void)chooseAction:(id)sender {
    UIActionSheet *actionSheet = [[UIActionSheet alloc] initWithTitle:[NSLocalizedString(@"Choose Action", @"Headline for ActionSheet") stringByAppendingString:@":"]
                                                             delegate:self
                                                    cancelButtonTitle:nil
                                               destructiveButtonTitle:nil
                                                    otherButtonTitles:nil];
    
    [actionSheet setTag:ActionsDialogTagNumber];
    [actionSheet setActionSheetStyle:UIActionSheetStyleBlackTranslucent];
    NSArray *actions = [self operationItemActionsForSelectedOperationItems];
    for (OperationItemAction *action in actions) {
        [actionSheet addButtonWithTitle:[action title]];
    }
        
    [actionSheet addButtonWithTitle:NSLocalizedString(@"Cancel", "Cancel")];
    [actionSheet setCancelButtonIndex:[actions count]];

    
    if ([actionSheet numberOfButtons] > 0) {
        [actionSheet showFromBarButtonItem:[self actionButton] animated:YES];
    }
}


- (void)dialogOKCancelWithTitle:(NSString *)title {
    // TODO: not optimal!!
    // Maybe we can build our own OK/Cancel Dialog View?
    
	// open a dialog with an OK and cancel button
	UIActionSheet *actionSheet = [[UIActionSheet alloc] initWithTitle:title
                                                             delegate:self 
                                                    cancelButtonTitle:nil 
                                               destructiveButtonTitle:nil 
                                                    otherButtonTitles:nil];
    
    // for use with iPad. Because normaly iPad didn't uses the cancel Button
    [actionSheet addButtonWithTitle:@"OK"];
    [actionSheet addButtonWithTitle:@"Cancel"];
    [actionSheet setDestructiveButtonIndex:0];
    // Not for iPad because cancel button disapears!
    if(!Common.isIPad){
        [actionSheet setCancelButtonIndex:1];
    }
    
    [actionSheet setActionSheetStyle:UIActionSheetStyleBlackTranslucent];
    
    // See: http://stackoverflow.com/questions/1197746/uiactionsheet-cancel-button-strange-behaviour
    //[actionSheet showInView:self.parentViewController.tabBarController.view];
    // THIS IS A BETTER SOLUTION: WORKS EVERYWHERE
    [actionSheet showInView:[self.view.window.subviews objectAtIndex:0]];
}


#pragma mark - OperationsViewControllerDataSource

- (OperationItem *)operationsViewController:(UIViewController *)viewController 
             operationItemForRowAtIndexPath:(NSIndexPath *)indexPath {
    return ([self sourceItems]) ? [[self sourceItems] objectAtIndex:[indexPath row]] : nil;
}

#pragma mark - ActionPropertiesViewControllerDelegate

- (void)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController didChangeOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction {
    [NSException raise:@"Unimplemented"
                format:[NSString stringWithFormat:@"'%@' must be implemented in subclasses of BaseOperationsViewController.",  NSStringFromSelector(_cmd)]];
}

- (BOOL)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionPropertiesViewController canAcceptOperationItemActionParameterValuesOfOperationItemAction:(OperationItemAction *)operationItemAction {
    [NSException raise:@"Unimplemented"
                format:[NSString stringWithFormat:@"'%@' must be implemented in subclasses of BaseOperationsViewController.",  NSStringFromSelector(_cmd)]];
    
    return YES;
}


#pragma mark - TableViewDelegate
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 0;
}

// Row display. Implementers should *always* try to reuse cells by setting each cell's reuseIdentifier and querying for available reusable cells with dequeueReusableCellWithIdentifier:
// Cell gets various attributes set automatically based on table (separators) and data source (accessory views, editing controls)

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    OperationItemCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    return cell;
}

- (void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.row % 2 != 0) {
        UIColor *altCellColor = [UIColor colorWithWhite:0.7 alpha:0.1];
        [cell setBackgroundColor:altCellColor];
    }
}

- (void)didRotateFromInterfaceOrientation:(UIInterfaceOrientation)fromInterfaceOrientation {
    [super didRotateFromInterfaceOrientation:fromInterfaceOrientation];
    // we don't want to show (and of course have to manually reposition!) the popover
    if ([self infoPopover]) {
        [[self infoPopover] dismissPopoverAnimated:YES];
    }
}


//- (void)pushViewController:(UIViewController *)viewController withTransition:(UIViewAnimationTransition)transition {
//    [UIView animateWithDuration:0.75
//                     animations:^{
//                         [UIView setAnimationCurve:UIViewAnimationCurveEaseInOut];
//                         [self.navigationController pushViewController:viewController animated:NO];
//                         [UIView setAnimationTransition:transition forView:self.navigationController.view cache:NO];
//                     }];
//}

//- (void)popViewController:(UIViewController *)viewController {
//    [UIView animateWithDuration:0.75
//                     animations:^{
//                         [UIView setAnimationCurve:UIViewAnimationCurveEaseInOut];
//                         [UIView setAnimationTransition:UIViewAnimationTransitionFlipFromLeft forView:self.navigationController.view cache:NO];
//                     }];
//    [self.navigationController popViewControllerAnimated:NO];
//}


@end
