//
//  test.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 17.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItem.h"
#define ERROR_STRING @"'%@' must be implemented in subclasses of OperationItemDetail."

@implementation OperationItem

+ (NSArray *)entitySortColumnTitles {
    [NSException raise:@"Unimplemented"
                format:ERROR_STRING, NSStringFromSelector(_cmd)];
    return [NSArray array];
}

+ (NSArray *)entityFilterProperties {
    return nil;
}

+ (NSArray *)sortDescriptorsForKey:(NSString *)key sortDirection:(SortDirection)sortDirection{
    [NSException raise:@"Unimplemented"
                format:ERROR_STRING, NSStringFromSelector(_cmd)];
    return [NSArray array];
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

#pragma mark -

- (BOOL)isEqual:(id)object {
    if (![object isKindOfClass:[OperationItem class]]) {
        return NO;
    }
    
    OperationItem *operationItem = object;
    
    // TODO: compair itemKeys for equality!
    
    BOOL result = [self.name isEqualToString:operationItem.name];
    return result;
}

- (NSString *)description {
    return [self toString];
}

@end


