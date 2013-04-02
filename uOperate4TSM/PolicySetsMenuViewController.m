//
//  PolicySetsMenuViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.04.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "PolicySetsMenuViewController.h"
#import "PolicySet.h"

@implementation PolicySetsMenuViewController

- (id)init {
    self = [super initWithStyle:UITableViewStyleGrouped];
    if (self) {
        self.sourceItemClass = [PolicySet class];
        self.title = [Common localizedString:@"PolicySets" withLocalisationPrefix:@"PolicySetsMenuViewController"];
    }
    return self;
}

@end
