//
//  SettingsListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 24.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "SettingsListViewController.h"

@implementation SettingsListViewController

- (id)initWithStyle:(UITableViewStyle)style {
//    XLog(@"%@", NSStringFromSelector(_cmd));    
    self = [super initWithStyle:style];
    if (self) {
        [self setTitle:@"Settings"];
        UITabBarItem *operationsItem = [[UITabBarItem alloc] initWithTitle:@"Settings" image:[UIImage imageNamed:@"settings"] tag:10];
        [self setTabBarItem:operationsItem];
    }
    return self;
}

#pragma mark - TableView Delegate
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 2;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 2;
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    return [NSString stringWithFormat:@"Headline %d", section];
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    SettingsListViewController *settings2 = [[SettingsListViewController alloc] initWithStyle:UITableViewStyleGrouped];
    [[self navigationController] pushViewController:settings2 animated:YES];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"DummyCell"];
    
    if (!cell) {
        cell = [[UITableViewCell alloc]initWithStyle:UITableViewCellStyleDefault reuseIdentifier:@"DummyCell"];
        [cell setAccessoryType:UITableViewCellAccessoryDisclosureIndicator];
    }

    [[cell textLabel] setText:[NSString stringWithFormat:@"Test %d.%d", indexPath.section, indexPath.row]];

    return cell;
}


@end
