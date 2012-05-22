//
//  MenuListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "MenuListViewController.h"
#import "MainMenu.h"
#import "MenuGroup.h"
#import "MenuOperation.h"
#import "Server.h"

@implementation MenuListViewController

@synthesize mainMenu = _mainMenu;

- (id)initWithMainMenu:(MainMenu *)mainMenu andStyle:(UITableViewStyle)style {
    NSLog(@"%@", NSStringFromSelector(_cmd));
    
    self = [super initWithStyle:style];
    if (self) {
        [self setMainMenu:mainMenu];
        
        NSString *mainTitle = @"OP";
        Server *currentServer = [[self mainMenu] currentServer];
        NSString *serverName = [currentServer serverName];        
        [self setTitle:[NSString stringWithFormat:@"%@ (%@)", serverName, mainTitle]];
    }
    return self;
}

- (id)init {
    return [self initWithMainMenu:[[MainMenu alloc]init] andStyle:UITableViewStyleGrouped];
}

- (id)initWithStyle:(UITableViewStyle)style {
    return [self init];
}

- (void)setMainMenu:(MainMenu *)mainMenu {
    _mainMenu = mainMenu;
    [[self tableView] reloadData];
}

#pragma mark - UISplitViewDelegate

- (void)splitViewController:(UISplitViewController *)svc 
     willHideViewController:(UIViewController *)aViewController 
          withBarButtonItem:(UIBarButtonItem *)barButtonItem 
       forPopoverController:(UIPopoverController *)pc {
    [barButtonItem setTitle:[aViewController title]];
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
    MenuGroup *menuGroup = [[self mainMenu] menuGroupForSectionIndex:section];
    return [menuGroup title];
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return [[[self mainMenu] menuGroups] count];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    MenuGroup *menuGroup = [[[self mainMenu] menuGroups] objectAtIndex:section];
    return [[menuGroup menuOperations] count];
}
 
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *cellIdentifier = @"MenuCell";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:cellIdentifier];
    
    if(cell == nil){
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:cellIdentifier];  
        [cell setAccessoryType:UITableViewCellAccessoryDisclosureIndicator];
    }
          
    MenuOperation *menuOperation = [[self mainMenu] menuOperationForIndexPath:indexPath];
    [[cell textLabel] setText:[menuOperation title]];
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    // get the next view controller "generic". Hopfully we can go with this
    MenuOperation *menuOperation = [[self mainMenu] menuOperationForIndexPath:indexPath];
    UIViewController *detailController = [[self mainMenu] viewControllerForMenuOperation:menuOperation];
    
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

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad) {
        return YES;
    }
    return interfaceOrientation == UIInterfaceOrientationPortrait;    
}
@end
