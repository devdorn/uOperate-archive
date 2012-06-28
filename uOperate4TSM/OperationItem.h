//
//  OperationsDetail.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

typedef enum OperationItemType{
    OperationItemTypeUnknown,
    OperationItemTypeLibrary,
    OperationItemTypeDrive,
}OperationItemType;

@protocol OperationItem <NSObject>
+ (NSArray *)sortDescriptorsForKey:(NSString *)key sortDirection:(SortDirection)sortDirection;
+ (NSArray *)entitySortColumnTitles;
+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSNumber *)version;

- (NSArray *)lableValueListFromObject;
- (NSString *)title;
- (void)setTitel:(NSString *)titel;

- (OperationItemType)operationItemType;

@end

@interface OperationItem : NSObject<OperationItem>
@end