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
@synthesize lanFree = _lanFree;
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
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc]initWithLabel:@"Library Name" andValue:self.libraryName],
                              [[KeyLabelValue alloc]initWithLabel:@"Library Type" andValue:self.libraryType],
                              [[KeyLabelValue alloc]initWithLabel:@"ACS Id" andValue:[NSNumber numberWithInt:self.acsId]],
                              [[KeyLabelValue alloc]initWithLabel:@"Private Category" andValue:[NSNumber numberWithInt:self.privateCategory]],
                              [[KeyLabelValue alloc]initWithLabel:@"Scratch Category" andValue:[NSNumber numberWithInt:self.scratchCategory]],
                              [[KeyLabelValue alloc]initWithLabel:@"WORM Scratch Category" andValue:[NSNumber numberWithInt:self.wormscratchCat]],
                              [[KeyLabelValue alloc]initWithLabel:@"External Manager" andValue:self.externalMgr],
                              [[KeyLabelValue alloc]initWithLabel:@"Shared" andValue:[Common localizedBoolean:self.isShared]],
                              [[KeyLabelValue alloc]initWithLabel:@"LanFree" andValue:[Common localizedBoolean:self.isLanFree]],
                              [[KeyLabelValue alloc]initWithLabel:@"ObeyMountRetention" andValue:[Common localizedBoolean:self.isObeyMountRetention]],
                              [[KeyLabelValue alloc]initWithLabel:@"Primary Library Manager" andValue:self.primaryLibMgr],
                              [[KeyLabelValue alloc]initWithLabel:@"WWN" andValue:self.WWNNumber],
                              [[KeyLabelValue alloc]initWithLabel:@"Serial Number" andValue:self.librarySerial],
                              [[KeyLabelValue alloc]initWithLabel:@"AutoLabel" andValue:self.autolabel],
                              [[KeyLabelValue alloc]initWithLabel:@"Relabel Scratch" andValue:[Common localizedBoolean:self.isRelabelScratch]],
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update by" andValue:self.lastUpdateBy],                                                            
                              [[KeyLabelValue alloc]initWithLabel:@"Last Update Date/Time" andValue:self.lastUpdate],
                              nil];    

    return result;
}

+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc] initWithKey:@"libraryName" andLabel:@"Library Name"],
                              [[KeyLabelValue alloc] initWithKey:@"libraryType" andLabel:@"Library Typ"],
                              [[KeyLabelValue alloc] initWithKey:@"primaryLibMgr" andLabel:@"Primary Mgr."],
                              [[KeyLabelValue alloc] initWithKey:@"externalMgr" andLabel:@"External Mgr."],
                              [[KeyLabelValue alloc] initWithKey:@"librarySerial" andLabel:@"Library Serial"],
                              nil];
    
    return result;  
    return result;
}

+ (NSArray *)sortDescriptorsForKey:(NSString *)key sortDirection:(SortDirection)sortDirection {
    BOOL sortAscending = (sortDirection == SortDirectionAscending);
    
    NSSortDescriptor *baseDescriptor1 = [[NSSortDescriptor alloc] initWithKey:@"libraryName"
                                                                    ascending:sortAscending];
    NSSortDescriptor *currentDescriptor = [[NSSortDescriptor alloc] initWithKey:key
                                                                      ascending: (sortDirection == SortDirectionAscending)];
    NSMutableArray *result = [NSMutableArray array];

    // ignore basDisciptor in current sort request
    if (key != @"libraryName") {
        [result addObject:currentDescriptor];
    }
    
    [result addObject:baseDescriptor1];

    return result;
}

// TBD!!
+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItem {
    NSMutableArray *result = [NSMutableArray array];
    
    // libray Actions can only performed on one library at the time
    
    
    return result;
}


@end
