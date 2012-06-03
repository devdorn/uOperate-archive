//
//  DriveListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "DriveListViewController.h"
#import "OperationalStore.h"
#import "ThreeTextLinesWithRHLabelCell.h"
#import "Drive.h"
#import "OperationsDetailViewController.h"
#import "UIView+Positioning.h"

#import "SortView.h"

#define ActionsDialogTagNumber 1000
#define CellIdentifier @"ThreeTextLinesWithRHLabelCell"

@implementation DriveListViewController
@synthesize tableView = _tableView;

@synthesize currentServer = _currentServer;
@synthesize refreshButton = _refreshButton;
@synthesize actionButton = _actionButton;


-(id)init {
    self = [super init];
    if (self) {
        [self setTitle:@"Drives"];
        _selectedDrives = [NSMutableArray array];
        _currentDriveAction = DriveActionNone;
        _style = UITableViewStylePlain;
        
        UIBarButtonItem *sortBarButton = [[UIBarButtonItem alloc] 
                                initWithBarButtonSystemItem:UIBarButtonSystemItemOrganize
                                target:self
                                action:@selector(toggleSortBar:)];        
        [[self navigationItem] 
         setRightBarButtonItems:[NSArray arrayWithObjects:[self refreshButton], sortBarButton, nil] animated:YES];

    }
    
    return self;
}


- (CGRect)returnSplitViewDetailFrameSizeforInterfaceOrientation:(UIInterfaceOrientation)orientation {
 
    CGRect frame;
    if (Helper.isIPad) {
        // set max size iPad
        frame = CGRectMake(0, 0, 1024, 768);
    } else {
        frame = CGRectMake(0, 0, 320, 480);
    }
    
    // CHECK:	LANDSCAPE
    if ( (orientation == UIInterfaceOrientationLandscapeLeft) 
        || (orientation == UIInterfaceOrientationLandscapeRight) )
    {
        if (self.splitViewController) {
            // get the size from MasterView in Split view
            UIView *master = [[[[self splitViewController] viewControllers]objectAtIndex:0]view];
            frame = CGRectMake(0, 0, frame.size.width - master.frame.size.width, master.frame.size.height);
        }
    }
    // CHECK:	PORTRAIT
    else
    {
        if (self.splitViewController) {
            frame = CGRectMake(0, 0, 768, 1024);
        }
    }	
 
   // NSLog(@"frame with %f, height %f", frame.size.width, frame.size.height);
    return frame;
}

- (void)loadView {
    CGRect frame = [self returnSplitViewDetailFrameSizeforInterfaceOrientation:self.interfaceOrientation];
    
    self.view = [[UIView alloc]initWithFrame:frame];
   [[self view] setBackgroundColor:[UIColor redColor]];

    // TEST
    _sortItems = [Drive returnEntitySortColumnTitles];
    _sortView = [[SortView alloc] initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, 60.0) 
                                   andSortItems:_sortItems];
    _sortView.delegate = self;
    [[self view] addSubview:_sortView];
    
    self.tableView = [[UITableView alloc] 
                      initWithFrame:self.view.frame
                      style:_style];
    
    [[self tableView] setDelegate:self];
    [[self tableView] setDataSource:self];
    [[self tableView] setRowHeight:ThreeTextLinesWithRHLabelCellHeight];
    self.tableView.autoresizingMask = (UIViewAutoresizingFlexibleHeight | UIViewAutoresizingFlexibleWidth );


    [[self view] addSubview:self.tableView];
    [self refreshData:nil];
}


- (void)toggleSortBar:(id)sender {
    // DUMMY!!
    if (_sortView.isHidden) {
        [_sortView setHidden:NO animated:YES];
    }else {
        [_sortView setHidden:YES animated:YES];
    }
}

- (void)refreshData:(id)sender {
    NSLog(@"%@", NSStringFromSelector(_cmd));  
    _driveList = [[OperationalStore sharedStore]fetchDrivesForServer:[self currentServer]];
    [[self tableView] reloadData];
}

#pragma mark - SortViewDelegate
- (void)sortView:(SortView *)sortView didSelectSortItemAtIndex:(NSInteger)index withDirection:(SortDirection)sortDirection{
    NSLog(@"Sort witdh %d %@", index, sortDirection);
    
    NSString *itemText = [_sortItems objectAtIndex:index];
    if (itemText) {
       NSLog(@"Found: %@",itemText);
    }       
}

- (void)sortView:(SortView *)sortView didHide:(BOOL)hide {
    NSLog(@"%@", NSStringFromSelector(_cmd));  
    CGRect tableFrame = self.tableView.frame;
    [[self tableView]setFrame:CGRectMake(tableFrame.origin.x, 
                                         0, 
                                         tableFrame.size.width, 
                                         tableFrame.size.height)];
}

- (void)sortView:(SortView *)sortView didShowWithRect:(CGRect)rect {
    NSLog(@"%@", NSStringFromSelector(_cmd)); 
    CGRect tableFrame = self.tableView.frame;
    [[self tableView]setFrame:CGRectMake(tableFrame.origin.x, 
                                         rect.size.height + rect.origin.y, 
                                         tableFrame.size.width, 
                                         tableFrame.size.height)];
    
}

- (void)showInfo:(id)sender atIndexPath:(NSIndexPath *)ip {
    
    // get the item for the index path
    Drive *drive = [[[OperationalStore sharedStore] fetchDrivesForServer:[self currentServer]] objectAtIndex:[ip row]];

    CGSize frameSize = ((Helper.isIPad) ? CGSizeMake(320, 400) 
                        : CGSizeMake([self view].frame.size.width, [self view].frame.size.height));
    
    // Create a new DetailViewController and set its item
    OperationsDetailViewController *detailController = [[OperationsDetailViewController alloc] initWithDetailObject:drive andFrame:CGRectMake(0, 0, frameSize.width, frameSize.height)];
    [detailController setTitle:[drive driveName]];
    
    UINavigationController *navController = [[UINavigationController alloc]initWithRootViewController:detailController];

    if (Helper.isIPad) {
        
        // Make a rectangle that the frame of the button relative to 
        // our table view
        CGRect rect = [[self view] convertRect:[sender bounds] fromView:sender];
        
        // Present a 320x500 popover 
        [[detailController view] setFrame:CGRectMake(0, 0, frameSize.width, frameSize.height)];
        
        _infoPopover = [[UIPopoverController alloc] initWithContentViewController:navController];
        [_infoPopover setDelegate:self];
        [_infoPopover setPopoverContentSize:CGSizeMake(frameSize.width, frameSize.height)];
        [_infoPopover presentPopoverFromRect:rect 
                                      inView:[self view] 
                    permittedArrowDirections:UIPopoverArrowDirectionAny 
                                    animated:YES];
    }else {
        [self presentViewController:navController animated:YES completion:nil];
    }
}

- (void)popoverControllerDidDismissPopover:(UIPopoverController *)popoverController
{
    // TBD, what else?
    _infoPopover = nil;
}

- (void)viewDidLoad {
    
    [super viewDidLoad];
    
    // Load the NIB files
    UINib *nib = [UINib nibWithNibName:@"ThreeTextLinesWithRHLabelCell" bundle:nil];
    
    // Register this NIB which contains the cell
    [[self tableView] registerNib:nib forCellReuseIdentifier:CellIdentifier];
}

- (void)viewDidUnload {
    NSLog(@"%@", NSStringFromSelector(_cmd));
}

#pragma mark - Actions

- (void)chooseAction:(id)sender {
    NSLog(@"%@", NSStringFromSelector(_cmd));
    int selected = [_selectedDrives count];
      
    UIActionSheet *actionSheet = [[UIActionSheet alloc] initWithTitle:[NSLocalizedString(@"Choose Action", @"Headline for ActionSheet") stringByAppendingString:@":"]
                                                        delegate:self
                                               cancelButtonTitle:nil
                                          destructiveButtonTitle:nil
                                               otherButtonTitles:nil];
   
    [actionSheet setTag:ActionsDialogTagNumber];
    [actionSheet setActionSheetStyle:UIActionSheetStyleBlackTranslucent];
    
    // dynamic build of buttons
    // Btw: cancel is only shown on iPhone. This is by design!
    
    int maxCount = 10;
    for (int i = 0; i < maxCount; i++) {
        if (i < 2 && selected > 0) {
            [actionSheet addButtonWithTitle:[NSString stringWithFormat:@"Set %d Drive(s) Offline", selected]];
            [actionSheet addButtonWithTitle:[NSString stringWithFormat:@"Set %d Drive(s) Online", selected]];
            i = 1;
            continue;
        }
        
        [actionSheet addButtonWithTitle:[NSString stringWithFormat:@"Action for operation %d", i]];
        // Last Button
        if (i + 1 == maxCount) {
            // done, add last Button "Cancel"
            [actionSheet addButtonWithTitle:@"Cancel"];
            //set index cancel button (in the set of dynamic buttons)
            [actionSheet setCancelButtonIndex:maxCount];
        }
        
    }
    if ([actionSheet numberOfButtons] > 0) {
        [actionSheet showFromBarButtonItem:[self actionButton] animated:YES];
    }
}

#pragma mark - ActionSheet Delegate

- (void)actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex {
    NSLog(@"%@ Button Index: %d", NSStringFromSelector(_cmd), buttonIndex);

    // Identifier the actions
    if ([actionSheet tag] == ActionsDialogTagNumber) {
         _currentDriveAction = buttonIndex;
        if (_currentDriveAction == DriveActionSetOffline 
            || _currentDriveAction == DriveActionSetOnline) { // online / offline
            
            //        BOOL setOffline = (_currentDriveAction == DriveActionSetOffline);
            //        NSString *message = [NSString stringWithFormat:@"Do you really want to set the selected %d Drive(s) %@?",[_selectedDrives count], (setOffline) ? @"offline" : @"online"];
            //        
            //        UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Selected Drives" message:message delegate:self cancelButtonTitle:@"Cancel" otherButtonTitles:@"OK", nil];
            //        [alert show];
            
            [self dialogOKCancelAction];
        }
    }else if (buttonIndex == 0) { // OK!
        for (NSIndexPath *path in _selectedDrives) {
            UITableViewCell *cell = [[self tableView] cellForRowAtIndexPath:path];
            [cell setAccessoryType:UITableViewCellAccessoryNone];
            Drive *drive = [_driveList objectAtIndex:[path row]];
            if (_currentDriveAction == DriveActionSetOffline) {
                [drive setOnline:NO];
            }else if (_currentDriveAction == DriveActionSetOnline) {
                [drive setOnline:YES];
            }
        }
        if ([_selectedDrives count] >0) {
            [[self tableView]reloadData];
        }
        [_selectedDrives removeAllObjects];
    }
}

- (void)dialogOKCancelAction
{
    // TODO: not optimal!!
    // Maybe we can build our own OK/Cancel Dialog View?
    
	// open a dialog with an OK and cancel button
	UIActionSheet *actionSheet = [[UIActionSheet alloc] initWithTitle:@"Do you really want to hurt me?"
                                                             delegate:self 
                                                    cancelButtonTitle:nil 
                                               destructiveButtonTitle:nil 
                                                    otherButtonTitles:nil];

    // for use with iPad. Because normaly iPad didn't uses the cancel Button
    [actionSheet addButtonWithTitle:@"OK"];
    [actionSheet addButtonWithTitle:@"Cancel"];
    [actionSheet setDestructiveButtonIndex:0];
    // Not for iPad because cancel button disapears!
    if(!Helper.isIPad){
        [actionSheet setCancelButtonIndex:1];
    }

    [actionSheet setActionSheetStyle:UIActionSheetStyleBlackTranslucent];


    if (self.parentViewController.tabBarController) {
        // See: http://stackoverflow.com/questions/1197746/uiactionsheet-cancel-button-strange-behaviour
        [actionSheet showInView:self.parentViewController.tabBarController.view];
    }else {
       [actionSheet showInView:self.view];
    }
}


#pragma mark - Table view data source

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return [_driveList count];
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
    ThreeTextLinesWithRHLabelCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    [cell setController:self];
    [cell setTableView:tableView];
    
    Drive *drive = [_driveList objectAtIndex:[indexPath row]];
    if ([drive isOnline]) {
        [[cell rightLabel]setText:@"online"];
    }else {
        [[cell rightLabel]setText:@"offline"];    
    }
    NSMutableArray *headlineTexts = [[NSMutableArray alloc]initWithObjects:[drive libraryName], [drive driveName], nil];
    [[cell headlineLabel]setText:[headlineTexts componentsJoinedByString:@", "]];

    NSMutableArray *subline1Texts = [[NSMutableArray alloc]initWithObjects:[drive deviceType], [drive elementId], [drive acsDriveId], nil];
    [[cell subline1Label]setText:[subline1Texts componentsJoinedByString:@", "]];

    NSMutableArray *subline2Texts = [[NSMutableArray alloc]initWithObjects:[drive driveSerial], [drive driveState], nil];
    [[cell subline2Label]setText:[subline2Texts componentsJoinedByString:@", "]];

    
    if ([_selectedDrives containsObject:indexPath]) {
        [cell setAccessoryType:UITableViewCellAccessoryCheckmark];    
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];    
    }
    
    return cell;
}


- (void)didRotateFromInterfaceOrientation:(UIInterfaceOrientation)fromInterfaceOrientation {

    // we don't want to show (and of course have to manually reposition!) the popover
    if (_infoPopover) {
        [_infoPopover dismissPopoverAnimated:YES];
    }

    //CGRect frame = [self returnSplitViewDetailFrameSizeforInterfaceOrientation:self.interfaceOrientation];
    //self.view.frame = frame;
    [_sortView adjustLayoutToInterfaceOrientation:fromInterfaceOrientation];
    
    [super didRotateFromInterfaceOrientation:fromInterfaceOrientation];
}

#pragma mark - AlertView Delegate

// TEST
/*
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
*/

@end
