//
//  PolicySetListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.04.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "PolicySetListViewController.h"
#import "PolicySet.h"


@implementation PolicySetListViewController

- (id)initWithDomain:(Domain *)domain {
    self = [super init];
    if (self) {
        self.currentDomain = domain;
        self.currentServer = domain.server;
        self.sourceItemClass = [PolicySet class];
        self.title =
        [NSString stringWithFormat:@"%@ (%@)",[Common localizedString:@"PolicySets"
                                               withLocalisationPrefix:@"PolicySetListViewController"], domain.domainName];
        
        [self initSortView];
    }
    return self;
}
@end
