//
//  PolicySetsMenuForManagementClassesViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.04.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "PolicySetsMenuForManagementClassesViewController.h"
#import "PolicySet.h"
#import "ManagementClassListViewController.h"

@implementation PolicySetsMenuForManagementClassesViewController

- (id)initWithDomain:(Domain *)domain {
    self = [super init];
    if (self) {
        self.currentDomain = domain;
    }
    return self;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    PolicySet *policySet = [self.sourceItems objectAtIndex:indexPath.row];
    policySet.domain = self.currentDomain;
    
    ManagementClassListViewController *controller = [[ManagementClassListViewController alloc] initWithPolicySet:policySet];
    [[self navigationController] pushViewController:controller animated:YES];
    [tableView deselectRowAtIndexPath:indexPath animated:NO];
}

@end
