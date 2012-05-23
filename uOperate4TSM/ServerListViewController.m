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
#import "ThreeTextLinesWithImageTableViewCell.h"

#define CellIdentifier @"ThreeTextLinesWithImageTableViewCell"

@implementation ServerListViewController

#pragma mark - Initializer

- (void) viewDidLoad{
    
    [super viewDidLoad];
    
    // Load the NIB files
    UINib *nib = [UINib nibWithNibName:@"ThreeTextLinesWithImageTableViewCell" bundle:nil];
    
    // Register this NIB which contains the cell
    [[self tableView] registerNib:nib forCellReuseIdentifier:CellIdentifier];
}

- (id)init
{
    self = [super initWithStyle:UITableViewStylePlain];
    if (self) {
        [self setTitle:@"TSM Server"];
        [[self tableView] setRowHeight:ThreeTextLinesWithImageTableViewCellHeight];
        [self initNavigationBar];
        [self fetchEntries];
    }
    return self;
}

- (id)initWithStyle:(UITableViewStyle)style {
    return [self init];
}


- (void)initNavigationBar {
    
    // Edit button
    [[self navigationItem] setLeftBarButtonItem:[self editButtonItem]];
    
    // Add Button
    UIBarButtonItem *addButton = [[UIBarButtonItem alloc] 
                                  initWithBarButtonSystemItem:UIBarButtonSystemItemAdd
                                  target:self
                                  action:@selector(showNewServerList:)];        
    [[self navigationItem] setRightBarButtonItem:addButton];
}

#pragma mark - Actions

- (void)refreshList:(id)sender {
    NSLog(@"%@", NSStringFromSelector(_cmd));
}

- (void)showNewServerList:(id)sender {
    NSLog(@"%@", NSStringFromSelector(_cmd));    
}

- (void)fetchEntries {
    _serverList = [[OperationalStore sharedStore] localServer];
    [[self tableView] reloadData];
}

#pragma mark - View functions

- (void)transferBarButtonToViewController:(UIViewController *)vc
{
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

#pragma mark - Table view data source

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return [_serverList count];
}

- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath
{
    if (editingStyle == UITableViewCellEditingStyleDelete) {
        Server *selevtedServer = [_serverList objectAtIndex:[indexPath row]];
        [_serverList removeObject:selevtedServer];
        [tableView deleteRowsAtIndexPaths:[NSArray arrayWithObject:indexPath] withRowAnimation:UITableViewRowAnimationFade];
    }
}

- (void)tableView:(UITableView *)tableView moveRowAtIndexPath:(NSIndexPath *)sourceIndexPath toIndexPath:(NSIndexPath *)destinationIndexPath
{
   NSLog(@"%@", NSStringFromSelector(_cmd));    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {

    ThreeTextLinesWithImageTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];

    Server *server = [_serverList objectAtIndex:[indexPath row]];
    if ([server status] == ServerStatusUndefined) {
        [cell setDisabled:YES];
    }else {
        UIImage *statusImage = [UIImage imageNamed:[NSString stringWithFormat:@"server-status-%d.png", [server status]]];
        [[cell rightImageView] setImage:statusImage];
    }

    [[cell headlineLabel] setText:[server serverName]];
    [[cell subline1Label] setText:[server hostName]];

    NSMutableArray *roleTexts = [NSMutableArray array];
    for (id obj in [server roles]) {
        ServerRole role = [obj intValue];
        [roleTexts addObject:[Server serverRoleToString:role]];
    }

    [[cell subline2Label] setText:[roleTexts componentsJoinedByString:@", "]];
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    NSLog(@"%@", NSStringFromSelector(_cmd));
    
    ThreeTextLinesWithImageTableViewCell *selectedCell = (ThreeTextLinesWithImageTableViewCell *)[[self tableView] cellForRowAtIndexPath:indexPath];
    if ([selectedCell isDisabled]) {
        return;
    }

    // get server from index
    Server *selectedServer = [_serverList objectAtIndex:[indexPath row]];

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


@end
