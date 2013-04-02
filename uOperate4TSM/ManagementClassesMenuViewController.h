//
//  ManagementClassesMenuViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 02.04.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "OperationItemsMenuViewController.h"
#import "PolicySet.h"
@interface ManagementClassesMenuViewController : OperationItemsMenuViewController

@property (nonatomic, strong) PolicySet *currentPolicySet;

- (id)initWithPolicySet:(PolicySet *)policySet;

@end
