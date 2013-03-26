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

// for derived cells with nibs 
- (void)awakeFromNib {
    [super awakeFromNib];
    if (!_initialized) {
        [self initStyles];
    }
}

- (BOOL)canBecomeFirstResponder {
    return YES;
}

- (id)init {
    return [self initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
}

- (id)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        if (!_initialized) {
            [self initStyles];
        }
    }
    return self;
}

- (void)initStyles {
    UIView *bgView = [[UTThemeManager sharedTheme] simpleCellBackgroundView];
    self.backgroundView = bgView;
    
    self.textLabel.textColor = [[UTThemeManager sharedTheme]cellLabelTextColor];
    self.textLabel.backgroundColor =  [[UTThemeManager sharedTheme]cellBackgroundColor];
    
    self.detailTextLabel.textColor = [[UTThemeManager sharedTheme]cellDetailLabelTextColor];
    self.detailTextLabel.backgroundColor =  [[UTThemeManager sharedTheme]cellBackgroundColor];
    
    self.selectedBackgroundView = [[UIView alloc] initWithFrame:self.frame];
    self.selectedBackgroundView.backgroundColor = [[UTThemeManager sharedTheme]highlightColor];
    _initialized = YES;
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
    UIColor *textColor;
    if ([selected boolValue]) {
        self.backgroundView.backgroundColor = [[UTThemeManager sharedTheme] selectedCellBackgroundColor];
        self.accessoryType = UITableViewCellAccessoryCheckmark;
        textColor = [[UTThemeManager sharedTheme]selectedCellLabelTextColor];
    } else {
        self.backgroundView.backgroundColor = [[UTThemeManager sharedTheme] cellBackgroundColor];
        self.accessoryType = UITableViewCellAccessoryNone;
        textColor = [[UTThemeManager sharedTheme]cellLabelTextColor];
    }
    self.textLabel.textColor = textColor;
    self.detailTextLabel.textColor = textColor;
}

@end
