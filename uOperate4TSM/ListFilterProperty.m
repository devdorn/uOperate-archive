//
//  ListFilterProperty.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 24.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ListFilterProperty.h"

@implementation ListFilterProperty

@synthesize name = _name;
@synthesize possibleFilterValues = _possibleFilterValues;
@synthesize filterValue = _filterValue;

- (id)initWithName:(NSString *)name filterValue:(NSString *)filterValue andPossibleFilterValues:(NSMutableArray *)possibleFilterValues {

    self = [super init];
    if (self) {
        _name = name;
        _filterValue = filterValue;
        _possibleFilterValues = possibleFilterValues;
    }
    return self;
}

+ (NSDictionary *)dictionaryForListFilterProperties:(NSArray *)listFilterProperties {
    NSMutableDictionary *result = [[NSMutableDictionary alloc] init];
    
    for (ListFilterProperty *filterProperty in listFilterProperties) {
        [result setObject:filterProperty.filterValue forKey:filterProperty.name];
    }
    return result;
}

#pragma mark NSCopying 

- (id)copyWithZone:(NSZone *)zone {
    id copy = [[[self class] alloc] init];
    
    if (copy) {
        [copy setName:self.name];
        [copy setFilterValue:self.filterValue];
        [copy setPossibleFilterValues:self.possibleFilterValues];
    }
    
    return copy;
}

#pragma mark - NSCoding

- (void)encodeWithCoder:(NSCoder *)encoder {
    [encoder encodeObject:self.name forKey:@"name"];
    [encoder encodeObject:self.filterValue forKey:@"filterValue"];
    // we don't want to archive possible Values here
    // [encoder encodeObject:self.possibleFilterValues forKey:@"possibleFilterValues"];
}

- (id)initWithCoder:(NSCoder *)decoder {
    if((self = [super init])) {
        self.name = [decoder decodeObjectForKey:@"name"];
        self.filterValue = [decoder decodeObjectForKey:@"filterValue"];    
        // we don't want to archive possible Values here
        // self.possibleFilterValues = [decoder decodeObjectForKey:@"possibleFilterValues"];
    }
    return self;
}

@end
