//
//  BackupRestoreNode.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "BaseOperationItem.h"

@interface BackupRestoreNode : BaseOperationItem

@property (nonatomic, strong) NSDate *backupDate;
@property (nonatomic, copy) NSString *className;
@property (nonatomic, strong) NSDate *deactivateDate;
@property (nonatomic) NSInteger filespaceId;
@property (nonatomic, copy) NSString *filespaceName;
@property (nonatomic, copy) NSString *fileState;
@property (nonatomic, copy) NSString *hLName;
@property (nonatomic, copy) NSString *lLName;
@property (nonatomic, copy) NSString *nodeName;
@property (nonatomic, strong) NSDecimalNumber *objectId;
@property (nonatomic, copy) NSString *objectType;
@property (nonatomic, copy) NSString *owner;

@end