//
//  ServerListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationsPanelViewController.h"
#import "OperationsMenu.h"
#import "MenuGroup.h"
#import "MenuOperation.h"
#import "Server.h"

@implementation OperationsPanelViewController

@synthesize operationsMenu = _operationsMenu;
@synthesize currentServer = _currentServer;

- (id)initWithOperationsMenu:(OperationsMenu *)operationsMenu andStyle:(UITableViewStyle)style {
//    XLog(@"%@", NSStringFromSelector(_cmd));
    self = [super initWithStyle:style];
    if (self) {
        [self setOperationsMenu:operationsMenu];
        [self setCurrentServer:[operationsMenu currentServer]];
    }
    return self;
}

- (id)init {
    return [self initWithOperationsMenu:[[OperationsMenu alloc]init] andStyle:UITableViewStyleGrouped];
}

- (id)initWithStyle:(UITableViewStyle)style {
    return [self init];
}

-(void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    
    // shorter Headline for iPhone
    NSString *mainTitle = (Common.isIPad) ? @"Operational Panel" : @"OP";
    NSString *serverName = [[self currentServer] serverName];        
    NSString *headline = [NSString stringWithFormat:@"%@ (%@)", serverName, mainTitle];
    
   [self setTitle:headline];
}

- (void)setOperationsMenu:(OperationsMenu *)operationsMenu {
    _operationsMenu = operationsMenu;
    [[self tableView] reloadData];
}

#pragma mark - Split view
- (void)splitViewController:(UISplitViewController *)splitController willHideViewController:(UIViewController *)viewController withBarButtonItem:(UIBarButtonItem *)barButtonItem forPopoverController:(UIPopoverController *)popoverController {
    NSString *buttonText = [NSString stringWithFormat:@"%@ (%@)",
                            [viewController title],
                            [[self currentServer] serverName]];
    barButtonItem.title = buttonText;
    [self.navigationItem setLeftBarButtonItem:barButtonItem animated:YES];
}

- (void)splitViewController:(UISplitViewController *)splitController willShowViewController:(UIViewController *)viewController invalidatingBarButtonItem:(UIBarButtonItem *)barButtonItem {
    // Called when the view is shown again in the split view, invalidating the button and popover controller.
    [self.navigationItem setLeftBarButtonItem:nil animated:YES];
}


#pragma mark - Table view data source

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    MenuGroup *menuGroup = [[self operationsMenu] menuGroupForSectionIndex:section];
    return [menuGroup title];
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return [[[self operationsMenu] menuGroups] count];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    MenuGroup *menuGroup = [[[self operationsMenu] menuGroups] objectAtIndex:section];
    return [[menuGroup menuOperations] count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *cellIdentifier = @"MenuCell";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:cellIdentifier];
    
    if(cell == nil){
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:cellIdentifier];  
        [cell setAccessoryType:UITableViewCellAccessoryDisclosureIndicator];
    }
    
    MenuOperation *menuOperation = [[self operationsMenu] menuOperationForIndexPath:indexPath];
    [[cell textLabel] setText:[menuOperation title]];
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    // get the next view controller "generic". Hopfully we can go with this
    MenuOperation *menuOperation = [[self operationsMenu] menuOperationForIndexPath:indexPath];
    UIViewController *detailController = [[self operationsMenu] viewControllerForMenuOperation:menuOperation];
    
    if (detailController) {
        [[self navigationController] pushViewController:detailController animated:YES];
    }else {
        // Temporary!
        //        UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Not found!" 
        //                                                        message:[NSString stringWithFormat:@"No view available for operation: %@", [menuOperation title]] 
        //                                                       delegate:nil 
        //                                              cancelButtonTitle:@"OK" 
        //                                              otherButtonTitles:nil];
        //        [alert show];
    }
    
    [tableView deselectRowAtIndexPath:indexPath animated:YES]; 
}

@end