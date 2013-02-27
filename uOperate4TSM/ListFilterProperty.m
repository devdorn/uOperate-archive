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
        if (filterProperty.filterValues.count) {
            [result setObject:filterProperty.filterValues forKey:filterProperty.name];
        }
    }
    return result;
}

+ (PossibleFilterValue *)findPossibleFilterValueWithValue:(NSString *)value inArray:(NSMutableArray *)values {
    // find possibleFilterValue with current val
    NSUInteger foundIdx = [values indexOfObjectPassingTest:^BOOL(id obj, NSUInteger idx, BOOL *stop) {
        if ([((PossibleFilterValue *)obj).filterValue isEqualToString:value]) {
            *stop = YES;
            return YES;
        }
        return NO;
    }];
    
    if (foundIdx != NSNotFound) {
        return [values objectAtIndex:foundIdx];
    }
    return nil;
}

+ (NSMutableArray *)valuesForPossibleFilterValues:(NSMutableArray *)possibleFilterValues {
    NSMutableArray *values = [[NSMutableArray alloc] init];
    for (PossibleFilterValue *val in possibleFilterValues) {
        [values addObject:val.filterValue];
    }
    return values;
}

- (NSMutableArray *)valuesForCurrentPossibleFilterValues {
    NSMutableArray *values = [[NSMutableArray alloc] init];
    for (PossibleFilterValue *val in self.possibleFilterValues) {
        [values addObject:val.filterValue];
    }
    return values;
}

- (PossibleFilterValue *)findPossibleFilterValueWithValue:(NSString *)value {
    return [ListFilterProperty findPossibleFilterValueWithValue:value inArray:self.possibleFilterValues];
}

- (PossibleFilterValue *)possibleFilterValueForCurrentValue {
    return [self findPossibleFilterValueWithValue:self.filterValue];
}

- (NSMutableArray *)possibleFilterValuesForCurrentValues {
    NSMutableArray *values = [[NSMutableArray alloc] init];
    for (NSString *val in self.filterValues) {
        PossibleFilterValue *possibleFilterValue = [self findPossibleFilterValueWithValue:val];
        if (possibleFilterValue) {
            [values addObject:possibleFilterValue];
        }
    }
    return values;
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
        [copy setMultiselect:self.multiselect];
    }
    
    return copy;
}

#pragma mark - NSCoding

- (void)encodeWithCoder:(NSCoder *)encoder {
    // we don't want to archive possible values here because it could be dynamic values
    // and we don't want to archiv anything other than Name and Value
    [encoder encodeObject:self.name forKey:@"name"];
    [encoder encodeObject:self.filterValues forKey:@"filterValues"];
    [encoder encodeBool:self.multiselect forKey:@"multiselect"];
}

- (id)initWithCoder:(NSCoder *)decoder {
    if((self = [super init])) {
        // we don't want to archive possible values here because it could be dynamic values
        // and we don't want to archiv anything other than Name and Value
        self.name = [decoder decodeObjectForKey:@"name"];
        self.filterValues = [decoder decodeObjectForKey:@"filterValues"];
        self.multiselect = [decoder decodeBoolForKey:@"multiselect"];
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


#pragma mark - PossibleFilterValue

@implementation PossibleFilterValue

- (id)initWithTitle:(NSString *)title filterValue:(NSString *)filterValue {
    self = [super init];
    if (self) {
        self.title = title;
        self.filterValue = filterValue;
    }
    return self;
}

- (id)initWithFilterValue:(NSString *)filterValue {
    return [self initWithTitle:filterValue filterValue:filterValue];
}


#pragma mark NSCopying

- (id)copyWithZone:(NSZone *)zone {
    id copy = [[[self class] alloc] init];
    
    if (copy) {
        [copy setTitle:self.title];
        [copy setFilterValue:self.filterValue];
    }
    return copy;
}


#pragma mark -

- (BOOL)isEqual:(id)object {
    if (![object isKindOfClass:[PossibleFilterValue class]]) {
        return NO;
    }
    
    PossibleFilterValue *obj = object;
    BOOL result = [self.title isEqualToString:obj.title];
    
    return result;
}

@end
