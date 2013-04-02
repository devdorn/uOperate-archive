//
//  PolicySetsMenuForManagementClassesViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.04.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "PolicySetsMenuViewController.h"
#import "Domain.h"

@interface PolicySetsMenuForManagementClassesViewController : PolicySetsMenuViewController

@property (nonatomic, strong) Domain *currentDomain;

- (id)initWithDomain:(Domain *)Domain;


@end
