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
        _name = name;
        _title = name;
        _filterValue = filterValue;
        _filterValueInputInformation = name;
    }
    return self;
}

- (id)initWithName:(NSString *)name filterValue:(NSString *)filterValue andPossibleFilterValues:(NSMutableArray *)possibleFilterValues {

    self = [super init];
    if (self) {
        _name = name;
        _title = name;
        _filterValue = filterValue;
        _filterValueInputInformation = name;
        _possibleFilterValues = possibleFilterValues;
    }
    return self;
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
        [copy setFilterValue:self.filterValue];
        [copy setPossibleFilterValues:self.possibleFilterValues];
        [copy setValidationExpressions:[[NSMutableArray alloc] initWithArray:self.validationExpressions copyItems:YES]];
        [copy setFilterValueInputInformation:self.filterValueInputInformation];
    }
    
    return copy;
}

#pragma mark - NSCoding

- (void)encodeWithCoder:(NSCoder *)encoder {
    // we don't want to archive possible values here because it could be dynamic values
    // and we don't want to archiv anything other than Name and Value
    [encoder encodeObject:self.name forKey:@"name"];
    [encoder encodeObject:self.filterValue forKey:@"filterValue"];
}

- (id)initWithCoder:(NSCoder *)decoder {
    if((self = [super init])) {
        // we don't want to archive possible values here because it could be dynamic values
        // and we don't want to archiv anything other than Name and Value
        self.name = [decoder decodeObjectForKey:@"name"];
        self.filterValue = [decoder decodeObjectForKey:@"filterValue"];    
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
