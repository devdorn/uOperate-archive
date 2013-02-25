//
//  ListFilterProperty.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 24.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ListFilterProperty.h"

@implementation ListFilterProperty

- (id)initWithName:(NSString *)name filterValue:(NSString *)filterValue {
    
    self = [super init];
    if (self) {
        self.name = name;
        self.title = name;
        self.filterValue = filterValue;
    }
    return self;
}

- (id)initWithName:(NSString *)name filterValue:(NSString *)filterValue andPossibleFilterValues:(NSMutableArray *)possibleFilterValues {

    self = [super init];
    if (self) {
        self.name = name;
        self.title = name;
        self.filterValue = filterValue;
        self.possibleFilterValues = possibleFilterValues;
    }
    return self;
}

- (NSString *)filterValue {
    if (self.filterValues.count) {
        return [self.filterValues objectAtIndex:0];
    }
    return nil;
}

- (void)setFilterValue:(NSString *)filterValue {
    self.filterValues = [[NSMutableArray alloc] init];
    if (filterValue) {
        [self.filterValues addObject:filterValue];
    }
}

+ (NSDictionary *)dictionaryForListFilterPropertiesWithValues:(NSArray *)listFilterProperties {
    NSMutableDictionary *result = [[NSMutableDictionary alloc] init];
    
    for (ListFilterProperty *filterProperty in listFilterProperties) {
        if (filterProperty.filterValue) {
            [result setObject:filterProperty.filterValue forKey:filterProperty.name];    
        }
    }
    return result;
}

#pragma mark NSCopying 

- (id)copyWithZone:(NSZone *)zone {
    id copy = [[[self class] alloc] init];
    
    if (copy) {
        [copy setTitle:self.title];
        [copy setName:self.name];
        [copy setPossibleFilterValues:self.possibleFilterValues];
        [copy setFilterValues:self.filterValues];
        [copy setValidationExpressions:[[NSMutableArray alloc] initWithArray:self.validationExpressions copyItems:YES]];
    }
    
    return copy;
}

#pragma mark - NSCoding

- (void)encodeWithCoder:(NSCoder *)encoder {
    // we don't want to archive possible values here because it could be dynamic values
    // and we don't want to archiv anything other than Name and Value
    [encoder encodeObject:self.name forKey:@"name"];
    [encoder encodeObject:self.filterValues forKey:@"filterValues"];
}

- (id)initWithCoder:(NSCoder *)decoder {
    if((self = [super init])) {
        // we don't want to archive possible values here because it could be dynamic values
        // and we don't want to archiv anything other than Name and Value
        self.name = [decoder decodeObjectForKey:@"name"];
        self.filterValues = [decoder decodeObjectForKey:@"filterValues"];
    }
    return self;
}

#pragma mark -

- (BOOL)isEqual:(id)object {
    if (![object isKindOfClass:[ListFilterProperty class]]) {
        return NO;
    }
    
    ListFilterProperty *prop = object;
    BOOL result = [self.name isEqualToString:prop.name];
    
    return result;
}

@end
