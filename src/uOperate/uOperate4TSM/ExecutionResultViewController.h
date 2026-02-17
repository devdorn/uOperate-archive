//
//  ExecutionResultViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 01.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseUITableViewController.h"

@interface ExecutionResultViewController : BaseUITableViewController<UIGestureRecognizerDelegate>

- (id)initWithTitle:(NSString *)title andResults:(NSArray *)resultData;

@end
