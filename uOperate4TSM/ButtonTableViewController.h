//
//  ButtonTableViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 12.09.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

@class ButtonTableViewController;

typedef void(^ButtonTableViewControllerClickedButtonBlock)(ButtonTableViewController *buttonController, NSInteger buttonIndex);
typedef void(^ButtonTableViewControllerResizedBlock)(ButtonTableViewController *buttonController, CGRect frame);

@interface ButtonTableViewController : UITableViewController

- (id)initWithButtonTextList:(NSArray *)buttonTextList;
- (void)resizeView;

@property (nonatomic, strong) NSArray *buttonTextList;
@property (nonatomic, copy) ButtonTableViewControllerClickedButtonBlock onDidClickedButton;
@property (nonatomic, copy) ButtonTableViewControllerResizedBlock onDidResized;
@property (nonatomic, readonly) CGFloat cellHeight;

@end
