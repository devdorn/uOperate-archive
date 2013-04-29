//
//  DomainsMenuForClientSchedulesViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.04.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "DomainsMenuForClientSchedulesViewController.h"
#import "ClientScheduleListViewController.h"

@implementation DomainsMenuForClientSchedulesViewController

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    ClientScheduleListViewController *controller = [[ClientScheduleListViewController alloc] initWithDomain:[self.sourceItems objectAtIndex:indexPath.row]];
    [[self navigationController] pushViewController:controller animated:YES];
    [tableView deselectRowAtIndexPath:indexPath animated:NO];
}

@end
