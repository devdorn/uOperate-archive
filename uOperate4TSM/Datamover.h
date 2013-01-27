//
//  Datamover.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "OperationItem.h"

@interface Datamover : OperationItem

@property (nonatomic, copy) NSString *dataFormat;
@property (nonatomic, copy) NSString *hLAddress;
@property (nonatomic, strong) NSDate *lastUpdate;
@property (nonatomic, copy) NSString *lastUpdateBy;
@property (nonatomic, copy) NSString *lLAddress;
@property (nonatomic, copy) NSString *moverName;
@property (nonatomic, copy) NSString *moverType;
@property (nonatomic, getter = isOnline) BOOL online;
@property (nonatomic, copy) NSString *userName;
@property (nonatomic, copy) NSString *password;

@end
