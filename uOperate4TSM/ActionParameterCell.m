//
//  ActionParameterCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 08.10.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ActionParameterCell.h"
#import "ColoredAccessory.h"

@implementation ActionParameterCell

- (id)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        UIView *bgView = [[UIView alloc] initWithFrame:self.frame];
        bgView.layer.borderColor = [[UTThemeManager sharedTheme] borderColorForActionParameterCell].CGColor;
        bgView.layer.borderWidth = 0.5f;
        bgView.backgroundColor = [[UTThemeManager sharedTheme]backgroundColorForActionParameterCell];
        self.backgroundView = bgView;
        self.backgroundColor = [UIColor clearColor];
        
        self.textLabel.textColor = [[UTThemeManager sharedTheme]textColorForActionParameterCell];
        self.detailTextLabel.textColor = [[UTThemeManager sharedTheme]textColorForActionParameterCell];
        self.selectedBackgroundView = [[UIView alloc] initWithFrame:self.frame];
        self.selectedBackgroundView.backgroundColor = [[UTThemeManager sharedTheme]highlightColor];
        
        ColoredAccessory *accessory = [ColoredAccessory accessoryWithColor:self.textLabel.textColor];
        // just in case...
        self.accessoryView = accessory;
    }
    return self;
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated{
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

@end
