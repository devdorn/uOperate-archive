//
//  StoragePoolVolumeListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.02.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItemListViewController.h"
#import "StoragePool.h"

@interface StoragePoolVolumeListViewController : BaseOperationItemListViewController

@property (nonatomic, strong) StoragePool *currentStoragePool;

- (id)initWithStoragePool:(StoragePool *)storagePool;

@end
