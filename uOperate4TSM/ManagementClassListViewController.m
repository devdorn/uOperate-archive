//
//  ManagementClassListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.04.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "ManagementClassListViewController.h"
#import "ManagementClass.h"

@implementation ManagementClassListViewController

- (id)initWithPolicySet:(PolicySet *)policySet {
    self = [super init];
    if (self) {
        self.currentPolicySet = policySet;
        self.currentServer = policySet.server;
        self.sourceItemClass = [ManagementClass class];
        self.title =
        [NSString stringWithFormat:@"%@ (%@)",[Common localizedString:@"ManagementClasses"
                                               withLocalisationPrefix:@"ManagementClassListViewController"], policySet.setName];
        
        [self initSortView];
    }
    return self;
}

@end
