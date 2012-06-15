//
//  ThreeTextLinesWithInfoRHImageCell.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//
#import <UIKit/UIKit.h>

#define Default1CellHeight 70.0

typedef enum {
    Default1CellStyleDefault,	// Info Button left, 3 Lines (1 Headline) one additional info label and one right Image
    Default1CellStyleValue1	// as Default w/o info Button and add. info label
} Default1CellStyle;

@interface Default1Cell : UITableViewCell {
    CGFloat _defaultLabelWidth;
}

@property (weak, nonatomic) UITableView *tableView;
@property (weak, nonatomic) id controller;
@property (nonatomic, getter = isDisabled) BOOL disabled;
@property (nonatomic) BOOL hideInfoButton;
@property (nonatomic) BOOL hideAdditionalInfoLabel;

@property (weak, nonatomic) IBOutlet UILabel *headlineLabel;
@property (weak, nonatomic) IBOutlet UILabel *subline1Label;
@property (weak, nonatomic) IBOutlet UILabel *subline2Label;
@property (weak, nonatomic) IBOutlet UIImageView *rightImageView;
@property (weak, nonatomic) IBOutlet UIButton *infoButton;
@property (weak, nonatomic) IBOutlet UILabel *additionalInfoLabel;

- (IBAction)showInfo:(id)sender;

@end
