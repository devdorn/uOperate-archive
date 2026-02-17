//
//  TsmDatabaseLogVolume.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 11.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItem.h"

@interface TsmDatabaseLogVolume : BaseOperationItem

@property (nonatomic) NSInteger allocatedSpace;
@property (nonatomic) NSInteger availableSpace;
@property (nonatomic, copy) NSString *cpy1Name;
@property (nonatomic, copy) NSString *cpy1Status;
@property (nonatomic, copy) NSString *cpy2Name;
@property (nonatomic, copy) NSString *cpy2Status;
@property (nonatomic, copy) NSString *cpy3Name;
@property (nonatomic, copy) NSString *cpy3Status;
@property (nonatomic) NSInteger freeSpace;

@end