//
//  StoragePoolsMenuForStorageSpaceTriggerViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 08.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "StoragePoolsMenuForStoragePoolSpaceTriggerViewController.h"
#import "StoragePoolSpaceTriggerListViewController.h"

@implementation StoragePoolsMenuForStoragePoolSpaceTriggerViewController

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    StoragePoolSpaceTriggerListViewController *controller = [[StoragePoolSpaceTriggerListViewController alloc] initWithStoragePool:[self.sourceItems objectAtIndex:indexPath.row]];
    [[self navigationController] pushViewController:controller animated:YES];
    [tableView deselectRowAtIndexPath:indexPath animated:NO];
}

@end
