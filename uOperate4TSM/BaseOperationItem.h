//
//  OperationsDetail.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseUOperateModel.h"
#import "TsmServer.h"
#import "ListFilterProperty.h"
#import "OperationItemAction.h"


@interface BaseOperationItem : BaseUOperateModel

@property (nonatomic, weak) TsmServer *server;
@property (nonatomic, strong) NSDictionary *itemKeys;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, readonly) OperationItemType operationItemType;
@property (nonatomic, copy) NSString *name;

+ (NSArray *)sortDescriptorsForKey:(NSString *)key sortDirection:(SortDirection)sortDirection;
+ (NSArray *)entitySortColumnTitles;
+ (NSArray *)entityFilterProperties;
+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSString *)version;
+ (OperationItemType)operationItemTypeForClass;

- (NSArray *)labelValueListFromObject;
- (NSString *)additionalParameterValuesForAction:(OperationItemAction *)operationItemAction;
- (NSString *)contextStringForAction:(OperationItemAction *)operationItemAction;
- (NSArray *)customExecutionCommandsForAction:(OperationItemAction *)operationItemAction;
@end