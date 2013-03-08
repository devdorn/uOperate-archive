//
//  StoragePoolSpaceTrigger.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 07.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItem.h"
#import "StoragePool.h"

@interface StoragePoolSpaceTrigger : BaseOperationItem

@property (nonatomic) NSInteger fullPercentage;
@property (nonatomic) NSInteger expansionPercentage;
@property (nonatomic, copy) NSString *expansionPrefix;
@property (nonatomic, copy) NSString *storagePoolName;

/* from storage pool*/
@property (nonatomic, copy) NSString *reclamationType;
@property (nonatomic, copy) NSString *deviceClassName;

@property (nonatomic, strong) NSDate *lastUpdate;
@property (nonatomic, copy) NSString *lastUpdateBy;

@end
