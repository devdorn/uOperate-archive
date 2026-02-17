//
//  PolicySetListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.04.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "BaseOperationItemListViewController.h"
#import "Domain.h"

@interface PolicySetListViewController : BaseOperationItemListViewController

@property (nonatomic, strong) Domain *currentDomain;

- (id)initWithDomain:(Domain *)domain;


@end
