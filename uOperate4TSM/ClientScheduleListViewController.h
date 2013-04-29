//
//  ClientScheduleListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.04.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseOperationItemListViewController.h"
#import "Domain.h"

@interface ClientScheduleListViewController : BaseOperationItemListViewController

@property (nonatomic, strong) Domain *currentDomain;

- (id)initWithDomain:(Domain *)domain;

@end
