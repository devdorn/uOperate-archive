//
//  ManagementClassesMenuViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.04.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "ManagementClassesMenuViewController.h"
#import "ManagementClass.h"

@implementation ManagementClassesMenuViewController

- (id)initWithPolicySet:(PolicySet *)policySet {
    self = [super init];
    if (self) {
        self.sourceItemClass = [ManagementClass class];
        self.currentPolicySet = policySet;
        self.title = [Common localizedString:@"ManagementClasses" withLocalisationPrefix:@"ManagementClassesMenuViewController"];
    }
    return self;
}

@end
