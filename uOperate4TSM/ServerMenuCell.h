//
//  ServerMenuCell.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 07.09.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

#define ServerMenuCellHeight 73.0

@interface ServerMenuCell : UITableViewCell
@property (weak, nonatomic) IBOutlet UILabel *headlineLabel;
@property (weak, nonatomic) IBOutlet UILabel *subline1Label;
@property (weak, nonatomic) IBOutlet UILabel *subline2Label;
@property (weak, nonatomic) IBOutlet UIImageView *statusImageView;
@property (weak, nonatomic) IBOutlet UIImageView *backgroundImageView;

@end
