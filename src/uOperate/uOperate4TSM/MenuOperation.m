//
//  Operation.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "MenuOperation.h"

@implementation MenuOperation

#pragma mark - Init
- (id)init {
    return [self initWithIdentifier:-1 
                  groupIdentifier:-1 
                              title:@"undefined" 
                          sortOrder:0
            andViewControllerClassName:nil];
}

- (id)initWithIdentifier:(int)identifier
       groupIdentifier:(int)groupIdentifier
                   title:(NSString *)operationTitle 
               sortOrder:(float)order 
andViewControllerClassName:(NSString *)className {

    self = [super init];
    
    if (self) {
        [self setIdentifier:identifier];
        [self setGroupIdentifier:groupIdentifier];
        [self setTitle:operationTitle];
        [self setSortOrder:order];
        [self setViewControllerClassName:className];
    }
    return self;
}

@end
