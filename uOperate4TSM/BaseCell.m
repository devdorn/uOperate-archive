//
//  ActionParameterCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 08.10.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "BaseCell.h"
#import "ColoredAccessory.h"

@implementation BaseCell

- (id)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        UIView *bgView = [[UTThemeManager sharedTheme] simpleCellBackgroundView];
        self.backgroundView = bgView;
        self.backgroundColor = [UIColor clearColor];
        
        self.textLabel.textColor = [[UTThemeManager sharedTheme]cellLabelTextColor];
        self.detailTextLabel.textColor = [[UTThemeManager sharedTheme]cellDetailLabelTextColor];
        self.selectedBackgroundView = [[UIView alloc] initWithFrame:self.frame];
        self.selectedBackgroundView.backgroundColor = [[UTThemeManager sharedTheme]highlightColor];
    }
    return self;
}

- (void)setAccessoryType:(UITableViewCellAccessoryType)accessoryType {
    switch (accessoryType) {
        case UITableViewCellAccessoryCheckmark:{
            self.accessoryView = [[UTThemeManager sharedTheme]accessoryViewCheckMarkSmall];
            break;
        }
        case UITableViewCellAccessoryDisclosureIndicator: {
            self.accessoryView = [ColoredAccessory accessoryWithColor:self.textLabel.textColor];
            break;
        }
        default: {
            self.accessoryView = nil;
            [super setAccessoryType:accessoryType];
            break;
        }
    }
}

- (void)setSelectedStyle:(id)selected {
    if ([selected boolValue]) {
        self.backgroundView.backgroundColor = [[UTThemeManager sharedTheme] selectedCellBackgroundColor];
        self.accessoryType = UITableViewCellAccessoryCheckmark;
        self.textLabel.textColor = [[UTThemeManager sharedTheme]selectedCellLabelTextColor];
        self.detailTextLabel.textColor = [[UTThemeManager sharedTheme]selectedCellLabelTextColor];
    } else {
        self.backgroundView.backgroundColor = [[UTThemeManager sharedTheme] backgroundColorForSimpleCell];
        self.accessoryType = UITableViewCellAccessoryNone;
        self.textLabel.textColor = [[UTThemeManager sharedTheme]cellLabelTextColor];
        self.detailTextLabel.textColor = [[UTThemeManager sharedTheme]cellLabelTextColor];
    }
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated{
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

@end
