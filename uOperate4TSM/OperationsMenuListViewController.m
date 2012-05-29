//
//  MenuListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationsMenuListViewController.h"
#import "OperationsMenu.h"
#import "MenuGroup.h"
#import "MenuOperation.h"
#import "Server.h"
#import "Constants.h"

@implementation OperationsMenuListViewController

@synthesize operationsMenu = _operationsMenu;

- (id)initWithOperationsMenu:(OperationsMenu *)operationsMenu andStyle:(UITableViewStyle)style {
    NSLog(@"%@", NSStringFromSelector(_cmd));
    
    self = [super initWithStyle:style];
    if (self) {
        [self setOperationsMenu:operationsMenu];
        // shorter Headline for iPhone
        NSString *mainTitle = ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad) ? @"Operational Panel" : @"OP";
        Server *currentServer = [[self operationsMenu] currentServer];
        NSString *serverName = [currentServer serverName];        
        [self setTitle:[NSString stringWithFormat:@"%@ (%@)", serverName, mainTitle]];
    }
    return self;
}

- (id)init {
    return [self initWithOperationsMenu:[[OperationsMenu alloc]init] andStyle:UITableViewStyleGrouped];
}

- (id)initWithStyle:(UITableViewStyle)style {
    return [self init];
}

-(void)viewDidAppear:(BOOL)animated {
    // Only for iPhone. Show Tabbar (could be hidden from other views)
    [[NSNotificationCenter defaultCenter]  postNotificationName:NOTIFICATION_SHOW_BASE_TABBAR object:self userInfo:[NSDictionary dictionaryWithObject:[NSNumber numberWithBool:NO] forKey:kShowTabbar]];
}

- (void)setOperationsMenu:(OperationsMenu *)operationsMenu {
    _operationsMenu = operationsMenu;
    [[self tableView] reloadData];
}

#pragma mark - UISplitViewDelegate

- (void)splitViewController:(UISplitViewController *)svc 
     willHideViewController:(UIViewController *)aViewController 
          withBarButtonItem:(UIBarButtonItem *)barButtonItem 
       forPopoverController:(UIPopoverController *)pc {
    // Tabbar don't has a title, so we have to rout to selected viewController
    UIViewController *theViewContoller = aViewController;
    
    if ([aViewController class] == [UITabBarController class]) {
        UITabBarController *tabBar = (UITabBarController *) aViewController;
        theViewContoller = [tabBar selectedViewController];
    }
    [barButtonItem setTitle:[theViewContoller title]];
    [[self navigationItem] setLeftBarButtonItem:barButtonItem];
}

- (void)splitViewController:(UISplitViewController *)svc 
     willShowViewController:(UIViewController *)aViewController 
  invalidatingBarButtonItem:(UIBarButtonItem *)barButtonItem {
    if (barButtonItem == [[self navigationItem] leftBarButtonItem]) {
        [[self navigationItem] setLeftBarButtonItem:nil];
    }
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
    
//    NSLog(@"Cell font is %@", cell.textLabel.font);

    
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
        UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Not found!" 
                                                        message:[NSString stringWithFormat:@"No view available for operation: %@", [menuOperation title]] 
                                                       delegate:nil 
                                              cancelButtonTitle:@"OK" 
                                              otherButtonTitles:nil];
        [alert show];
    }

    [tableView deselectRowAtIndexPath:indexPath animated:YES]; 
}

@end
