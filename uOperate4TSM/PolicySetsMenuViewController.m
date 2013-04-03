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

- (id)initWithDomain:(Domain *)domain {
    self = [super init];
    if (self) {
        self.currentDomain = domain;
        self.currentServer = domain.server;
        self.sourceItemClass = [PolicySet class];
        self.title = [Common localizedString:@"PolicySets" withLocalisationPrefix:@"PolicySetsMenuViewController"];
    }
    return self;
}

- (RequestFilter *)requestFilter {
    NSString *key = @"domainName";
    RequestFilter *newfilter = [[super requestFilter] copy];
    if (![newfilter.filter objectForKey:key]) {
        [newfilter.filter setObject:@[self.currentDomain.domainName] forKey:key];
    }
    
    return newfilter;
}

@end
