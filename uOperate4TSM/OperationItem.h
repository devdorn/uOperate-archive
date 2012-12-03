//
//  OperationsDetail.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseUOperateModel.h"

@class TsmServer;

typedef enum OperationItemType{
    OperationItemTypeUnknown,
    OperationItemTypeLibrary,
    OperationItemTypeDrive,
    OperationItemTypeLibraryVolume
}OperationItemType;

@interface OperationItem : BaseUOperateModel

@property (nonatomic, weak) TsmServer *server;
@property (nonatomic, strong) id itemId;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, getter = hasRunningProcesses) BOOL runningProcesses;
@property (nonatomic, readonly) OperationItemType operationItemType;

+ (NSArray *)sortDescriptorsForKey:(NSString *)key sortDirection:(SortDirection)sortDirection;
+ (NSArray *)entitySortColumnTitles;
+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSString *)version;
+ (OperationItemType)operationItemTypeForClass;

- (NSArray *)labelValueListFromObject;

@end