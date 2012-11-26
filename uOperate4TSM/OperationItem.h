//
//  OperationsDetail.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseUOperateModel.h"

@class Server;

typedef enum OperationItemType{
    OperationItemTypeUnknown,
    OperationItemTypeLibrary,
    OperationItemTypeDrive,
    OperationItemTypeLibraryVolume
}OperationItemType;

@protocol OperationItem <NSObject, BaseUOperateModel>

@property (nonatomic, weak) Server *server;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, getter = hasRunningProcesses) BOOL runningProcesses;

+ (NSArray *)sortDescriptorsForKey:(NSString *)key sortDirection:(SortDirection)sortDirection;
+ (NSArray *)entitySortColumnTitles;
+ (NSArray *)operationItemActionsForOperationItems:(NSArray *)operationItems andVersion:(NSString *)version;

- (NSArray *)labelValueListFromObject;
- (OperationItemType)operationItemType;

@end

@interface OperationItem : NSObject<OperationItem>
@end