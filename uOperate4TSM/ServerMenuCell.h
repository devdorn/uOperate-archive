//
//  ServerMenuCell.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 07.09.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "TsmServer.h"

@interface ServerMenuCell : UITableViewCell
@property (weak, nonatomic) IBOutlet UILabel *headlineLabel;
@property (weak, nonatomic) IBOutlet UILabel *subline1Label;
@property (weak, nonatomic) IBOutlet UILabel *subline2Label;
@property (weak, nonatomic) IBOutlet UIImageView *statusImageView;
@property (weak, nonatomic) IBOutlet UIImageView *backgroundImageView;
@property (weak, nonatomic) IBOutlet UIImageView *backgroundStructureImageView;

+ (CGFloat)rowHeight;
+ (NSString *)cellIdentifier;
+ (NSString *)nibName;

- (void)setStatusAppearanceForServerStatus:(TsmServerStatus)status;

@end
