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
#import "TsmServer.h"
#import "OperationsMenuCell.h"
#import "SVProgressHUD.h"
#import "OperationsStore.h"

@implementation OperationsPanelViewController

- (id)initWithServer:(TsmServer *)server andStyle:(UITableViewStyle)style {
    self = [super initWithServer:server andStyle:style];
    if (self) {
        
    }
    return self;
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    
    // shorter Headline for iPhone
    NSString *mainTitle = (Common.isIPad)
    ? [Common localizedStringWithLocalisationPrefix:@"OperationsPanelViewController.title.1"]
    : [Common localizedStringWithLocalisationPrefix:@"OperationsPanelViewController.title.2"];
    NSString *serverName = [[self currentServer] title];        
    NSString *headline = [NSString stringWithFormat:@"%@ (%@)", serverName, mainTitle];
    
   [self setTitle:headline];
    
    [self refreshData];
}

- (void)viewDidLoad {
    [super viewDidLoad];
}

- (void)refreshData {
    if (self.isLoading) return;
    
    [SVProgressHUD show];
    self.loading = YES;
    [[OperationsStore sharedStore] loadCapabilityIdentifiersForServer:self.currentServer
                                                withRequestIdentifier:self
                                                             andBlock:^(id data, NSError *error) {
        if (!error) {
            self.loading = NO;
            self.sourceItems = data;
            self.operationsMenu = [[OperationsMenu alloc] initWithServer:self.currentServer
                                                andCapabilityIdentifiers:data];
            [[self tableView] reloadData];
            [SVProgressHUD dismiss];
        } else {
            self.loading = NO;
            [SVProgressHUD dismiss];
            UTAlertView *alert = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{
                
            }];
            [alert show];
        }
    }];
}

#pragma mark - Table view data source

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    UIView *headerView =  [UTThemeManager tableView:self.tableView viewForHeaderWithSectionTitle:[self tableView:tableView titleForHeaderInSection:section]];
    if (Common.isIPad) {
        // TODO: why is this label different to (all!) other grouped table labels??
        UILabel *titleLabel =  (UILabel *)[headerView viewWithTag:150471];
        if (titleLabel) {
            titleLabel.frame = CGRectMake(titleLabel.frame.origin.x + 10.0f, titleLabel.frame.origin.y, titleLabel.frame.size.width, titleLabel.frame.size.height);
        }
    }
    return headerView;
}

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
    OperationsMenuCell *cell = [tableView dequeueReusableCellWithIdentifier:cellIdentifier];
    
    if(cell == nil){
        cell = [[OperationsMenuCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:cellIdentifier];
        [cell setAccessoryType:UITableViewCellAccessoryDisclosureIndicator];
    }
    
    MenuOperation *menuOperation = [[self operationsMenu] menuOperationForIndexPath:indexPath];
    [[cell textLabel] setText:[menuOperation title]];
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    // get the next view controller "generic". Hopefully we can go with this
    MenuOperation *menuOperation = [[self operationsMenu] menuOperationForIndexPath:indexPath];
    UIViewController *detailController = [[self operationsMenu] viewControllerForMenuOperation:menuOperation];
    
    if (detailController) {
        [[self navigationController] pushViewController:detailController animated:YES];
    }
    
    [tableView deselectRowAtIndexPath:indexPath animated:NO];
}

@end