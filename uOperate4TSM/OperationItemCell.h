//
//  OperationItemCell.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//
#import <UIKit/UIKit.h>

@protocol OperationItemCellDelegate <NSObject>

- (void)showItemInfo:(id)sender forCellAtIndexPath:(NSIndexPath *)indexPath;
- (void)showItemProcessesInfo:(id)sender forCellAtIndexPath:(NSIndexPath *)indexPath;
- (NSIndexPath *)indexPathForCell:(UITableViewCell *)cell;

@end

@interface OperationItemCell : UITableViewCell

@property (weak, nonatomic) id controller;
@property (nonatomic, weak) id<OperationItemCellDelegate> delegate;
@property (nonatomic) BOOL hideInfoButton;
@property (nonatomic) BOOL hideProcessIndicatorButton;
@property (nonatomic, getter=isSimpleStyle) BOOL simpleCellStyle;

@property (weak, nonatomic) IBOutlet UILabel *headlineLabel;
@property (weak, nonatomic) IBOutlet UILabel *subline1Label;
@property (weak, nonatomic) IBOutlet UILabel *subline2Label;
@property (weak, nonatomic) IBOutlet UILabel *symbolLabel;
@property (weak, nonatomic) IBOutlet UIImageView *rightImageView;
@property (weak, nonatomic) IBOutlet UIButton *infoButton;
@property (weak, nonatomic) IBOutlet UIButton *processInfoButton;

- (IBAction)showItemInfo:(id)sender;
- (IBAction)showProcessInfo:(id)sender;
- (void)setSelectedStyle:(id)selected;
- (BOOL)isCheckmarked;
- (void)setIsCheckmarked:(BOOL)check;

+ (CGFloat)rowHeight;
+ (NSString *)cellIdentifier;
+ (NSString *)nibName;

@end
