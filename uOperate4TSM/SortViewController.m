//
//  SortViewControler.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 31.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "SortViewController.h"

@implementation SortViewController

@synthesize delegate = _delegate;
@synthesize sortItems = _sortItems;
@synthesize currentSortDirection = _currentSortDirection;
@synthesize startIndex = _startIndex;

- (id)initWithSortItems:(NSMutableArray *)sortItems startSortItemIndex:(NSInteger *)index 
  andStartSortDirection:(SortDirection)sortDirection {
    
    self = [super init];
    
    if (self) {
        // TBD!
        _sortItems = sortItems;
        _currentSortDirection = sortDirection;
        _startIndex = index;
    }
    return self;
}

// Default first item sort Ascending
- (id)initWithSortItems:(NSMutableArray *)sortItems {
    return [self initWithSortItems:sortItems 
              startSortItemIndex:0 
             andStartSortDirection:SortDirectionAscending];
}

@end
