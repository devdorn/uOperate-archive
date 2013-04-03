//
//  ManagementClassListViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.04.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "BaseOperationItemListViewController.h"
#import "PolicySet.h"

@interface ManagementClassListViewController : BaseOperationItemListViewController

@property (nonatomic, strong) PolicySet *currentPolicySet;

- (id)initWithPolicySet:(PolicySet *)policySet;

@end
