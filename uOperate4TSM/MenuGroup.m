//
//  MenuSection.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "MenuGroup.h"

@implementation MenuGroup

@synthesize identifier = _identifier;
@synthesize title = _title;
@synthesize sortOrder = _sortOrder;
@synthesize menuOperations = _menuOperations;

#pragma mark - Init
- (id)init {
    return [self initWithIdentifier:-1 
                              title:@"undefined" 
                          sortOrder:0.0 
                  andMenuOperations:[[NSMutableArray alloc]init]];
}

- (id)initWithIdentifier:(int)identifier 
                   title:(NSString *)groupTitle 
               sortOrder:(float)order 
       andMenuOperations:(NSMutableArray *)operations {
    self = [super init];
    
    if (self) {
        [self setIdentifier:identifier];
        [self setTitle:groupTitle];
        [self setSortOrder:order];
        [self setMenuOperations:operations];
    }
    
    return self;
}

@end
