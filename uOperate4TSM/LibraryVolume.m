//
//  LibraryVolume.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "LibraryVolume.h"
#import "KeyLabelValue.h"

@implementation LibraryVolume

@synthesize cleaningsLeft = _cleaningsLeft;
@synthesize devType = _devType;
@synthesize homeElement = _homeElement;
@synthesize lastUse = _lastUse;
@synthesize libraryName = _libraryName;
@synthesize mediaType = _mediaType;
@synthesize owner = _owner;
@synthesize status = _status;
@synthesize title = _title;
@synthesize volumeName = _volumeName;
@synthesize library = _library;

- (OperationItemType)operationItemType {
    return OperationItemTypeLibraryVolume;
}

- (NSString *)title {
    return [self volumeName];
}

- (void)setTitel:(NSString *)titel {
    [self setVolumeName:titel];
}

- (NSArray *)lableValueListFromObject {
   NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                            [[KeyLabelValue alloc]initWithLabel:@"Library Name" andValue:self.libraryName],
                            [[KeyLabelValue alloc]initWithLabel:@"Volume Name" andValue:self.volumeName], 
                            [[KeyLabelValue alloc]initWithLabel:@"Status" andValue:self.status],
                            [[KeyLabelValue alloc]initWithLabel:@"Owner" andValue:self.owner],
                            [[KeyLabelValue alloc]initWithLabel:@"Last Use" andValue:self.lastUse],
                            [[KeyLabelValue alloc]initWithLabel:@"Home Element" andValue:[NSNumber numberWithInt:self.homeElement]],
                             [[KeyLabelValue alloc]initWithLabel:@"Cleanings Left" andValue:[NSNumber numberWithInt:self.cleaningsLeft]],
                             [[KeyLabelValue alloc]initWithLabel:@"Device Type" andValue:self.devType],
                             [[KeyLabelValue alloc]initWithLabel:@"Media Type" andValue:self.mediaType],
                             nil];
    return result;
}

#pragma mark - Sort > Do we need?

// TBD: do we need sort? Where to put SortControl?
+ (NSArray *)entitySortColumnTitles {
    NSMutableArray *result = [[NSMutableArray alloc] initWithObjects:
                              [[KeyLabelValue alloc] initWithKey:@"libraryName" andLabel:@"Library Name"],
                              [[KeyLabelValue alloc] initWithKey:@"volumeName" andLabel:@"Volume Name"],
                              [[KeyLabelValue alloc] initWithKey:@"status" andLabel:@"Staus"],
                              [[KeyLabelValue alloc] initWithKey:@"owner" andLabel:@"Owner"],
                              [[KeyLabelValue alloc] initWithKey:@"homeElement" andLabel:@"Home Element"],
                              [[KeyLabelValue alloc] initWithKey:@"lastUse" andLabel:@"Last Use"],
                              nil];
    
    return result;
}

+ (NSArray *)sortDescriptorsForKey:(NSString *)key sortDirection:(SortDirection)sortDirection {
    
    BOOL sortAscending = (sortDirection == SortDirectionAscending);
    
    NSSortDescriptor *baseDescriptor1 = [[NSSortDescriptor alloc] initWithKey:@"libraryName"
                                                                    ascending:sortAscending];
    NSSortDescriptor *baseDescriptor2 = [[NSSortDescriptor alloc] initWithKey:@"volumeName"
                                                                    ascending:sortAscending];

    NSSortDescriptor *currentDescriptor = [[NSSortDescriptor alloc] initWithKey:key
                                                                      ascending: (sortDirection == SortDirectionAscending)];

    NSMutableArray *result = [NSMutableArray array];
    
    // special handling for BaseSort Keys
    if (key == @"volumeName") {
        [result addObject:baseDescriptor2];
        [result addObject:baseDescriptor1];
    } else {
        if (key != @"libraryName") {
            [result addObject:currentDescriptor];
        }
        [result addObject:baseDescriptor1];
        [result addObject:baseDescriptor2];
    }
    
    return result;
}

@end
