//
//  OperationsMenuCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 08.10.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//
#import <QuartzCore/QuartzCore.h>
#import "OperationsMenuCell.h"
#import "ColoredAccessory.h"

@implementation OperationsMenuCell

- (id)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        UIView *bgView = [[UIView alloc] initWithFrame:self.frame];
        bgView.layer.borderColor = [[UTThemeManager sharedTheme] borderColorForOperationsMenuCell].CGColor;
        bgView.layer.borderWidth = 0.5f;
        bgView.backgroundColor = [[UTThemeManager sharedTheme]backgroundColorForOperationsMenuCell];
        self.backgroundView = bgView;
        self.backgroundColor = [UIColor clearColor];
        
        self.textLabel.textColor = [[UTThemeManager sharedTheme]textColorForOperationsMenuCell];
        self.selectedBackgroundView = [[UIView alloc] initWithFrame:self.frame];
        self.selectedBackgroundView.backgroundColor = [[UTThemeManager sharedTheme]highlightColor];
        
        ColoredAccessory *accessory = [ColoredAccessory accessoryWithColor:self.textLabel.textColor];
        // just in case...
//        accessory.highlightedColor = [UIColor blackColor];
        self.accessoryView =accessory;
    }
    return self;
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
}

@end
