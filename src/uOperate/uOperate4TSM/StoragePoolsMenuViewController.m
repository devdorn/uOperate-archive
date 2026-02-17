//
//  StoragePoolsMenuViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.02.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "StoragePoolsMenuViewController.h"
#import "StoragePool.h"

@implementation StoragePoolsMenuViewController

- (id)init {
    self = [super initWithStyle:UITableViewStyleGrouped];
    if (self) {
        self.sourceItemClass = [StoragePool class];
        self.title = [Common localizedString:@"StoragePools" withLocalisationPrefix:@"StoragePoolsMenuViewController"];
    }
    return self;
}

@end
