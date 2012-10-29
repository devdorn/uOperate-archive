//
//  BaseViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 24.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface BaseViewController : UIViewController

@property (nonatomic, strong) UIView *backgroundView;

- (void)selectCell:(UITableViewCell *)cell;
- (void)deselectCell:(UITableViewCell *)cell;

@end
