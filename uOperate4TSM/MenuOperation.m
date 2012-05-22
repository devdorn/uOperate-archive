//
//  Operation.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "MenuOperation.h"

@implementation MenuOperation

@synthesize identifier = _identifier;
@synthesize sectionIdentifier = _sectionIdentifier;
@synthesize sortOrder = _sortOrder;
@synthesize title = _title;
@synthesize viewControllerClassName = _viewControllerClassName;

#pragma mark - Init
- (id)init {
    return [self initWithIdentifier:-1 
                  sectionIdentifier:-1 
                              title:@"undefined" 
                          sortOrder:0
            andViewControllerClassName:nil];
}

- (id)initWithIdentifier:(int)identifier
       sectionIdentifier:(int)sectionIdentifier
                   title:(NSString *)operationTitle 
               sortOrder:(float)order 
andViewControllerClassName:(NSString *)className {

    self = [super init];
    
    if (self) {
        [self setIdentifier:identifier];
        [self setSectionIdentifier:sectionIdentifier];
        [self setTitle:operationTitle];
        [self setSortOrder:order];
        [self setViewControllerClassName:className];
    }
    return self;
}

@end
