//
//  OperationItemActionsLogCell.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 26.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

@protocol OperationItemActionsLogCellDelegate <NSObject>

- (void)cancelProcess:(id)sender forCellAtIndexPath:(NSIndexPath *)indexPath;
- (void)replyProcess:(id)sender forCellAtIndexPath:(NSIndexPath *)indexPath;
- (NSIndexPath *)indexPathForCell:(UITableViewCell *)cell;

@end

@interface OperationItemActionsLogCell : UITableViewCell

@property (nonatomic, weak) id<OperationItemActionsLogCellDelegate> delegate;

@property (weak, nonatomic) IBOutlet UILabel *headlineLabel;
@property (weak, nonatomic) IBOutlet UITextView *contentTextView;
@property (weak, nonatomic) IBOutlet UIButton *replyButton;
@property (weak, nonatomic) IBOutlet UIButton *cancelButton;
@property (weak, nonatomic) IBOutlet UIImageView *statusImageView;
@property (weak, nonatomic) IBOutlet UIActivityIndicatorView *activityIndicatorView;

- (IBAction)cancel:(id)sender;
- (IBAction)reply:(id)sender;

- (void)showActivity:(BOOL)show;

+ (CGFloat)rowHeight;
+ (NSString *)cellIdentifier;
+ (NSString *)nibName;

@end
