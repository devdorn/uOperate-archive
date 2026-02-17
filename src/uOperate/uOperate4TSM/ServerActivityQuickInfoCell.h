//
//  ServerActivityQuickInfoCell.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 26.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

@protocol ServerActivityQuickInfoCellDelegate <NSObject>

- (void)cancel:(id)sender forCellAtIndexPath:(NSIndexPath *)indexPath;
- (void)reply:(id)sender forCellAtIndexPath:(NSIndexPath *)indexPath;
- (void)follow:(id)sender forCellAtIndexPath:(NSIndexPath *)indexPath;
- (NSIndexPath *)indexPathForCell:(UITableViewCell *)cell;

@end

@interface ServerActivityQuickInfoCell : UITableViewCell

@property (nonatomic, weak) id<ServerActivityQuickInfoCellDelegate> delegate;

@property (weak, nonatomic) IBOutlet UILabel *headlineLabel;
@property (weak, nonatomic) IBOutlet UITextView *contentTextView;
@property (weak, nonatomic) IBOutlet UIButton *replyButton;
@property (weak, nonatomic) IBOutlet UIButton *cancelButton;
@property (weak, nonatomic) IBOutlet UIButton *followButton;
@property (weak, nonatomic) IBOutlet UIImageView *statusImageView;
@property (weak, nonatomic) IBOutlet UIActivityIndicatorView *activityIndicatorView;

- (IBAction)cancel:(id)sender;
- (IBAction)reply:(id)sender;
- (IBAction)follow:(id)sender;

- (void)showActivity:(BOOL)show;

+ (CGFloat)rowHeight;
+ (NSString *)cellIdentifier;
+ (NSString *)nibName;

@end
