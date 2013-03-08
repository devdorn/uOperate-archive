//
//  StoragePoolsMenuForStoragePoolVolumesViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 08.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "StoragePoolsMenuForStoragePoolVolumesViewController.h"
#import "StoragePoolVolumeListViewController.h"

@implementation StoragePoolsMenuForStoragePoolVolumesViewController

- (RequestFilter *)requestFilter {
    RequestFilter *result = [super requestFilter];

    // get all data
    result.pageSize = 0;
    result.pageIndex = 0;
    return result;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    StoragePoolVolumeListViewController *controller = [[StoragePoolVolumeListViewController alloc] initWithStoragePool:[self.sourceItems objectAtIndex:indexPath.row]];
    [[self navigationController] pushViewController:controller animated:YES];
    [tableView deselectRowAtIndexPath:indexPath animated:NO];
}


@end
