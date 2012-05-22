//
//  ServerListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 18.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ServerListViewController.h"
#import "OperationalStore.h"
#import "Server.h"
#import "MenuListViewController.h"
#import "MainMenu.h"

@implementation ServerListViewController

#pragma mark - Initializer

- (id)initWithStyle:(UITableViewStyle)style
{
    self = [super initWithStyle:style];
    if (self) {
        [self setTitle:@"TSM Server"];

        [self initNavigationBar];
        [self initToolbar];
        [self fetchEntries];
    }
    return self;
}

- (void)initNavigationBar {
    
    // Edit button
    UIBarButtonItem *editButton = [[UIBarButtonItem alloc] 
                                   initWithBarButtonSystemItem:UIBarButtonSystemItemEdit 
                                   target:self 
                                   action:@selector(editServerList:)];        
    [[self navigationItem] setLeftBarButtonItem:editButton];
    
    // Add Button
    UIBarButtonItem *addButton = [[UIBarButtonItem alloc] 
                                  initWithBarButtonSystemItem:UIBarButtonSystemItemAdd
                                  target:self
                                  action:@selector(showNewServerList:)];        
    [[self navigationItem] setRightBarButtonItem:addButton];
}

- (void)initToolbar {
    // Toolbar
    UIBarButtonItem *refreshButton = [[UIBarButtonItem alloc] 
                                      initWithBarButtonSystemItem:UIBarButtonSystemItemRefresh 
                                      target:self 
                                      action:@selector(refreshServerList:)];

    
    NSString *updateText = @"Updated 99.99.99 99:99";
    UIFont *updateFont =  [UIFont fontWithName:@"Helvetica-Bold" size:12];
    CGSize textSize = [updateText sizeWithFont:updateFont];
    
    UILabel *lastRefreshLabel = [[UILabel alloc] initWithFrame:CGRectMake(0.0, 11.0, textSize.width, textSize.height)];
    [lastRefreshLabel setFont:updateFont];
    [lastRefreshLabel setBackgroundColor:[UIColor clearColor]];
    [lastRefreshLabel setTextColor:[UIColor lightGrayColor]];
    [lastRefreshLabel setText:updateText];
    [lastRefreshLabel setTextAlignment:UITextAlignmentCenter];
    
    UIBarButtonItem *lastRefreshItem = [[UIBarButtonItem alloc] initWithCustomView:lastRefreshLabel];
    
    UIBarButtonItem *spacer1 = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace target:nil action:nil];
    
    UIBarButtonItem *spacer2 = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace target:nil action:nil];        
    
    [self setToolbarItems:[NSArray arrayWithObjects:refreshButton, spacer1, lastRefreshItem, spacer2, nil] animated:YES];

}

#pragma mark - Actions

- (void)refreshServerList:(id)sender {
    NSLog(@"%@", NSStringFromSelector(_cmd));
}

- (void)showNewServerList:(id)sender {
    NSLog(@"%@", NSStringFromSelector(_cmd));    
}

- (void)editServerList:(id)sender {
    NSLog(@"%@", NSStringFromSelector(_cmd));
}

- (void)fetchEntries {
    serverList = [[OperationalStore sharedStore] localServer];
    [[self tableView] reloadData];
}

- (void)transferBarButtonToViewController:(UIViewController *)vc {
    // Get the navigation controller in the detail spot of the split view controller 
    UINavigationController *nvc = [[[self splitViewController] viewControllers] 
                                   objectAtIndex:1];
    
    // Get the root view controller out of that nav controller
    UIViewController *currentVC = [[nvc viewControllers] objectAtIndex:0];
    
    // If it's the same view controller, let's not do anything
    if (vc == currentVC)
        return;
    
    // Get that view controller's navigation item 
    UINavigationItem *currentVCItem = [currentVC navigationItem];
    
    // Tell new view controller to use left bar button item of current nav item 
    [[vc navigationItem] setLeftBarButtonItem:[currentVCItem leftBarButtonItem]];
    
    // Remove the bar button item from the current view controller's nav item
    [currentVCItem setLeftBarButtonItem:nil];
}

#pragma mark - View functions

- (void)viewWillAppear:(BOOL)animated {
    [[self navigationController] setToolbarHidden:NO];
}

- (void) viewWillDisappear:(BOOL)animated {
    [[self navigationController] setToolbarHidden:YES];
}

#pragma mark - Table view data source

- (void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath {
    if (indexPath.row == 0 || indexPath.row%2 == 0) {
        UIColor *altCellColor = [UIColor colorWithWhite:0.7 alpha:0.1];
        cell.backgroundColor = altCellColor;
    }
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return [serverList count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *cellIdentifier = @"ServerCell";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:cellIdentifier];
    
    if(cell == nil){
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:cellIdentifier];    
    }
    
    Server *server = [serverList objectAtIndex:[indexPath row]];
    [[cell textLabel] setText:[server serverName]];
    NSString *subText = [server hostName];
    for (id obj in [server roles]) {
        ServerRole role = [obj intValue];
        // TODO: Format subtext. Use Labels and a custom cell.
        subText = [subText stringByAppendingString:[NSString stringWithFormat:@", %@", [Server serverRoleToString:role]]];
    }
    
    [[cell detailTextLabel] setText:subText];
    
    UIImage *statusImage = [UIImage imageNamed:[NSString stringWithFormat:@"server-status-%d.png", [server status]]];
    [[cell imageView] setImage:statusImage];
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    NSLog(@"%@", NSStringFromSelector(_cmd));

    // get server from index
    Server *selectedServer = [serverList objectAtIndex:[indexPath row]];

    MainMenu *mainMenu = [[MainMenu alloc] initWithServer:selectedServer];
    MenuListViewController *menuController = [[MenuListViewController alloc] 
                                              initWithMainMenu:mainMenu 
                                              andStyle:UITableViewStyleGrouped];
        
    if (![self splitViewController]){
        [[self navigationController] pushViewController:menuController animated:YES];
        [tableView deselectRowAtIndexPath:indexPath animated:YES]; 
    }else {
        [self transferBarButtonToViewController:menuController];
        UINavigationController *nav = 
        [[UINavigationController alloc] initWithRootViewController:menuController];
        NSArray *vcs = [NSArray arrayWithObjects:[self navigationController], nav, nil];        
        [[self splitViewController] setViewControllers:vcs];        
        [[self splitViewController] setDelegate:menuController];
    }
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad) {
        return YES;
    }
    return interfaceOrientation == UIInterfaceOrientationPortrait;    
}

@end
