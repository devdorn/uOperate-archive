//
//  ThreeTextLinesWithInfoRHImageCell.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//
#import <UIKit/UIKit.h>

#define Default1CellHeight 70.0

@interface Default1Cell : UITableViewCell

@property (weak, nonatomic) UITableView *tableView;
@property (weak, nonatomic) id controller;
@property (nonatomic, getter = isDisabled) BOOL disabled;

@property (weak, nonatomic) IBOutlet UILabel *headlineLabel;
@property (weak, nonatomic) IBOutlet UILabel *subline1Label;
@property (weak, nonatomic) IBOutlet UILabel *subline2Label;
@property (weak, nonatomic) IBOutlet UIImageView *rightImageView;
@property (weak, nonatomic) IBOutlet UIButton *infoButton;

- (IBAction)showInfo:(id)sender;

@end
