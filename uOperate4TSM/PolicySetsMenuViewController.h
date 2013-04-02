//
//  PolicySetsMenuViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.04.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "OperationItemsMenuViewController.h"
#import "Domain.h"

@interface PolicySetsMenuViewController : OperationItemsMenuViewController

@property (nonatomic, strong) Domain *currentDomain;

- (id)initWithDomain:(Domain *)domain;

@end
