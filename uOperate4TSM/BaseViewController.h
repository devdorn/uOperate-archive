//
//  BaseViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 24.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface BaseViewController : UIViewController

//- (CGRect)returnSplitViewDetailFrameSizeFromUIViewController:(UIViewController * )viewController forInterfaceOrientation:(UIInterfaceOrientation)orientation;

- (void)selectCell:(UITableViewCell *)cell;
- (void)deselectCell:(UITableViewCell *)cell;

@end
