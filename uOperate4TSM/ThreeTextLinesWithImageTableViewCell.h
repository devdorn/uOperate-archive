//
//  ThreeTextLinesWithImageTableView.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

#define ThreeTextLinesWithImageTableViewCellHeight 70.0

@interface ThreeTextLinesWithImageTableViewCell : UITableViewCell

@property (nonatomic, getter = isDisabled) BOOL disabled;
@property (weak, nonatomic) IBOutlet UIImageView *rightImageView;
@property (weak, nonatomic) IBOutlet UILabel *headlineLabel;
@property (weak, nonatomic) IBOutlet UILabel *subline1Label;
@property (weak, nonatomic) IBOutlet UILabel *subline2Label;

@end
