//
//  DomainsMenuViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.04.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "DomainsMenuViewController.h"
#import "Domain.h"

@implementation DomainsMenuViewController

- (id)init {
    self = [super initWithStyle:UITableViewStyleGrouped];
    if (self) {
        self.sourceItemClass = [Domain class];
        self.title = [Common localizedString:@"Domains" withLocalisationPrefix:@"DomainsMenuViewController"];
    }
    return self;
}

@end
