//
//  DomainsMenuForManagementClassesViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.04.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "DomainsMenuForManagementClassesViewController.h"
#import "PolicySetsMenuForManagementClassesViewController.h"

@implementation DomainsMenuForManagementClassesViewController

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    PolicySetsMenuForManagementClassesViewController *controller = [[PolicySetsMenuForManagementClassesViewController alloc] initWithDomain:[self.sourceItems objectAtIndex:indexPath.row]];
    [[self navigationController] pushViewController:controller animated:YES];
    [tableView deselectRowAtIndexPath:indexPath animated:NO];
}

@end
