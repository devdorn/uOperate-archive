//
//  StoragePoolSpaceTriggerViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 08.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItemListViewController.h"
#import "StoragePool.h"

@interface StoragePoolSpaceTriggerListViewController : BaseOperationItemListViewController

@property (nonatomic, strong) StoragePool *currentStoragePool;

- (id)initWithStoragePool:(StoragePool *)storagePool;

@end
