//
//  ThreeTextLinesWithRHLabelCell.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//
#import <UIKit/UIKit.h>

#define ThreeTextLinesWithRHLabelCellHeight 70.0

@interface ThreeTextLinesWithRHLabelCell : UITableViewCell

@property (weak, nonatomic) UITableView *tableView;
@property (weak, nonatomic) id controller;

@property (weak, nonatomic) IBOutlet UILabel *headlineLabel;
@property (weak, nonatomic) IBOutlet UILabel *subline1Label;
@property (weak, nonatomic) IBOutlet UILabel *subline2Label;
@property (weak, nonatomic) IBOutlet UILabel *rightLabel;
@property (weak, nonatomic) IBOutlet UIButton *infoButton;

- (IBAction)showInfo:(id)sender;

@end
