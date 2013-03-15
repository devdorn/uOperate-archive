//
//  test.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 17.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseOperationItem.h"
#define ERROR_STRING @"'%@' must be implemented in subclasses of OperationItemDetail."

@implementation BaseOperationItem

+ (NSArray *)entitySortColumnTitles {
    [NSException raise:@"Unimplemented"
                format:ERROR_STRING, NSStringFromSelector(_cmd)];
    return [NSArray array];
}

+ (NSArray *)entityFilterProperties {
    return nil;
}

+ (NSArray *)sortDescriptorsForKey:(NSString *)key sortDirection:(SortDirection)sortDirection {
    NSSortDescriptor *currentDescriptor = [[NSSortDescriptor alloc] initWithKey:key
                                                                      ascending: (sortDirection == SortDirectionAscending)];
    NSMutableArray *result = [NSMutableArray array];
    
    [result addObject:currentDescriptor];
    
    return result;
}

+ (OperationItemType)operationItemTypeForClass {
    return OperationItemTypeUnknown;
}

+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSNumber *)version {
    [NSException raise:@"Unimplemented"
                format:ERROR_STRING, NSStringFromSelector(_cmd)];
    return [NSArray array];
}

- (NSArray *)labelValueListFromObject {
    [NSException raise:@"Unimplemented"
                format:ERROR_STRING, NSStringFromSelector(_cmd)];
    return [NSArray array];
}

- (OperationItemType)operationItemType {
    [NSException raise:@"Unimplemented"
                format:ERROR_STRING, NSStringFromSelector(_cmd)];
    return OperationItemTypeUnknown;
}

- (NSString *)additionalParameterValuesForAction:(OperationItemAction *)operationItemAction {
    return nil;
}

- (NSArray *)customExecutionCommandsForAction:(OperationItemAction *)operationItemAction {
    return nil;
}

- (NSString *)contextStringForAction:(OperationItemAction *)operationItemAction {
    return nil;
}

#pragma mark -

- (BOOL)isEqual:(id)object {
    if (![object isKindOfClass:[BaseOperationItem class]]) {
        return NO;
    }
    
    BaseOperationItem *operationItem = object;
    
    BOOL result = [self.itemKeys isEqualToDictionary:operationItem.itemKeys];
    return result;
}

- (NSString *)description {
    return [self toString];
}

@end


