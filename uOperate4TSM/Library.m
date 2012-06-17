//
//  Library.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 17.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "Library.h"
#import "KeyLabelValue.h"

@implementation Library

@synthesize acsId = _acsId;
@synthesize autolabel = _autolabel;
@synthesize externalMgr = _externalMgr;
@synthesize lanfree = _lanfree;
@synthesize lastUpdate = _lastUpdate;
@synthesize lastUpdateBy = _lastUpdateBy;
@synthesize libraryName = _libraryName;
@synthesize librarySerial = _librarySerial;
@synthesize libraryType = _libraryType;
@synthesize obeyMountRetention = _obeyMountRetention;
@synthesize primaryLibMgr = _primaryLibMgr;
@synthesize privateCategory = _privateCategory;
@synthesize relabelScratch = _relabelScratch;
@synthesize scratchCategory = _scratchCategory;
@synthesize shared = _shared;
@synthesize wormscratchCat = _wormscratchCat;
@synthesize WWNNumber = _WWNNumber;


- (NSString *)title {
    return [self libraryName];
}
- (void)setTitel:(NSString *)titel {
    [self setLibraryName:titel];
}


- (NSArray *)lableValueListFromObject {
    NSMutableArray *result = [NSMutableArray array];    
    // TBD!
    return result;
}

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [NSMutableArray array];    
    // TBD!    
    return result;
}

+ (NSArray *)sortDescriptorsforKey:(NSString *)key sortDirection:(SortDirection)sortDirection {
    NSMutableArray *result = [NSMutableArray array];
    // TBD!
    return result;
}


@end
