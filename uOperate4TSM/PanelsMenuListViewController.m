//
//  PanelsMenuListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 12.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "PanelsMenuListViewController.h"
#import "Server.h"

#import "OperationsMenu.h"
#import "OperationsPanelViewController.h"
#import "MessagesPanelViewController.h"
#import "StatusPanelViewController.h"
#import "SettingsListViewController.h"
#import "BaseCell.h"

@implementation PanelsMenuListViewController

- (id)initWithServer:(Server *)server andStyle:(UITableViewStyle)style {
    self = [super initWithStyle:style];
    if (self) {
        [self setCurrentServer:server];
        [self setTitle:[NSString stringWithFormat:
                       [Common localizedStringWithLocalisationPrefix:@"PanelsMenuListViewController.title"],
                        self.currentServer.title]];
        
        _panelNames = [[NSMutableArray alloc] initWithObjects:
                       [Common localizedString:@"Operational Panel"
                        withLocalisationPrefix:@"PanelsMenuListViewController"],
                       [Common localizedString:@"Messages Panel"
                        withLocalisationPrefix:@"PanelsMenuListViewController"],
                       [Common localizedString:@"Status Panel"
                        withLocalisationPrefix:@"PanelsMenuListViewController"],
                       nil];
    }
    return self;
}

- (void)viewDidAppear:(BOOL)animated {
    [[self navigationController] setToolbarHidden:YES animated:YES];
    [super viewDidAppear:animated];
}

#pragma mark - TableView Delegate
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return [_panelNames count];
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    UIViewController *viewController = nil;
    
    switch (indexPath.row) {
        case 0: {
             OperationsMenu *operationsMenu = [[OperationsMenu alloc] initWithServer:[self currentServer]];
             
             viewController = [[OperationsPanelViewController alloc] 
                                initWithOperationsMenu:operationsMenu 
                                andStyle:UITableViewStyleGrouped];
             break;
         }
         case 1: {
             viewController = [[MessagesPanelViewController alloc] initWithServer: [self currentServer]];
             break;
         }
         case 2: {
             viewController = [[StatusPanelViewController alloc] initWithServer: [self currentServer]];
             break;
         }
        default:
            break;
    }

    if (viewController) {
        [[self navigationController] pushViewController:viewController animated:YES];
    }
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *cellIdentifier = @"PanelCell";
    BaseCell *cell = [tableView dequeueReusableCellWithIdentifier:cellIdentifier];
    
    if (!cell) {
        cell = [[BaseCell alloc]initWithStyle:UITableViewCellStyleDefault reuseIdentifier:cellIdentifier];
        [cell setAccessoryType:UITableViewCellAccessoryDisclosureIndicator];
    }
    
    NSString *panelName = [_panelNames objectAtIndex:indexPath.row];
    [[cell textLabel] setText:panelName];
    
    return cell;
}

@end
