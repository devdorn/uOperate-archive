//
//  CollocationGroup.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 10.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItem.h"

@interface CollocationGroup : BaseOperationItem

@property (nonatomic, copy) NSString *collocationGroupName;
@property (nonatomic, copy) NSString *collocationGroupDescription;
@property (nonatomic, strong) NSDate *lastUpdate;
@property (nonatomic, copy) NSString *lastUpdateBy;
@property (nonatomic, copy) NSString *nodeName;

@end
