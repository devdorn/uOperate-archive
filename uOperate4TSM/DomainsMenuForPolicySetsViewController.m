//
//  DomainsMenuForPolicySetsViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.04.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "DomainsMenuForPolicySetsViewController.h"
#import "PolicySetListViewController.h"

@implementation DomainsMenuForPolicySetsViewController

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    PolicySetListViewController *controller = [[PolicySetListViewController alloc] initWithDomain:[self.sourceItems objectAtIndex:indexPath.row]];
    [[self navigationController] pushViewController:controller animated:YES];
    [tableView deselectRowAtIndexPath:indexPath animated:NO];
}

@end
