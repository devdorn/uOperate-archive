//
//  test.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 17.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItem.h"
#define ERROR_TEXT @"'%@' must be implemented in subclasses of OperationItemDetail."

@implementation OperationItem

+ (NSArray *)entitySortColumnTitles {
    [NSException raise:@"Unimplemented"
                format:[NSString stringWithFormat:ERROR_TEXT,  NSStringFromSelector(_cmd)]];
    return [NSArray array];
}
+ (NSArray *)sortDescriptorsForKey:(NSString *)key sortDirection:(SortDirection)sortDirection{
    [NSException raise:@"Unimplemented"
                format:[NSString stringWithFormat:ERROR_TEXT,  NSStringFromSelector(_cmd)]];
    return [NSArray array];
}
- (NSArray *)lableValueListFromObject {
    [NSException raise:@"Unimplemented"
                format:[NSString stringWithFormat:ERROR_TEXT,  NSStringFromSelector(_cmd)]];
    return [NSArray array];
}

- (NSString *)title {
    [NSException raise:@"Unimplemented"
                format:[NSString stringWithFormat:ERROR_TEXT,  NSStringFromSelector(_cmd)]];
    return @"";
}

- (void)setTitel:(NSString *)titel {
    [NSException raise:@"Unimplemented"
                format:[NSString stringWithFormat:ERROR_TEXT,  NSStringFromSelector(_cmd)]];
}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSNumber *)version {
    [NSException raise:@"Unimplemented"
                format:[NSString stringWithFormat:ERROR_TEXT,  NSStringFromSelector(_cmd)]];
    return [NSArray array];
}

- (OperationItemType)operationItemType {
    [NSException raise:@"Unimplemented"
                format:[NSString stringWithFormat:ERROR_TEXT,  NSStringFromSelector(_cmd)]];
    return OperationItemTypeUnknown;
}

@end


