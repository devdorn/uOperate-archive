//
//  test.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 17.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItem.h"

@implementation OperationItem

+ (NSArray *)entitySortColumnTitles {
    [NSException raise:@"Unimplemented"
                format:[NSString stringWithFormat:@"'%@' must be implemented in subclasses of OperationItemDetail.",  NSStringFromSelector(_cmd)]];
    return [NSArray array];
}
+ (NSArray *)sortDescriptorsForKey:(NSString *)key sortDirection:(SortDirection)sortDirection{
    [NSException raise:@"Unimplemented"
                format:[NSString stringWithFormat:@"'%@' must be implemented in subclasses of OperationItemDetail.",  NSStringFromSelector(_cmd)]];
    return [NSArray array];
}
- (NSArray *)lableValueListFromObject {
    [NSException raise:@"Unimplemented"
                format:[NSString stringWithFormat:@"'%@' must be implemented in subclasses of OperationItemDetail.",  NSStringFromSelector(_cmd)]];
    return [NSArray array];
}

- (NSString *)title {
    [NSException raise:@"Unimplemented"
                format:[NSString stringWithFormat:@"'%@' must be implemented in subclasses of OperationItemDetail.",  NSStringFromSelector(_cmd)]];
    return @"";
}

- (void)setTitel:(NSString *)titel {
    [NSException raise:@"Unimplemented"
                format:[NSString stringWithFormat:@"'%@' must be implemented in subclasses of OperationItemDetail.",  NSStringFromSelector(_cmd)]];
}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSUInteger)version {
    [NSException raise:@"Unimplemented"
                format:[NSString stringWithFormat:@"'%@' must be implemented in subclasses of OperationItemDetail.",  NSStringFromSelector(_cmd)]];
    return [NSArray array];
}

@end
