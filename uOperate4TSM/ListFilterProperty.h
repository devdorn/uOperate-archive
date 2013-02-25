//
//  ListFilterProperty.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 24.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface ListFilterProperty : NSObject <NSCopying, NSCoding> 

@property (nonatomic, copy) NSString *name;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *filterValue;
@property (nonatomic, strong) NSMutableArray *filterValues;
@property (nonatomic, strong) NSArray *validationExpressions;
@property (nonatomic, strong) NSMutableArray *possibleFilterValues;
@property (nonatomic, getter = isMultiselect) BOOL multiselect;

+ (NSDictionary *)dictionaryForListFilterPropertiesWithValues:(NSArray *)listFilterProperties;

- (id)initWithName:(NSString *)name filterValue:(NSString *)filterValue;
- (id)initWithName:(NSString *)name filterValue:(NSString *)filterValue andPossibleFilterValues:(NSMutableArray *)possibleFilterValues;

@end
