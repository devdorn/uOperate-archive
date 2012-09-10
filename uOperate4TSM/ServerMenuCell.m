//
//  ServerMenuCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 07.09.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ServerMenuCell.h"

@implementation ServerMenuCell

+ (CGFloat)rowHeight {
    return 73.0;
}

+ (NSString *)cellIdentifier {
    return @"ServerMenuCell";
}

+ (NSString *)nibName {
    return @"ServerMenuCell";
}


- (id)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
        self.backgroundView = [[UIView alloc] initWithFrame:self.frame];
        self.backgroundView.backgroundColor = [UIColor clearColor];
        self.backgroundImageView.image = [[UTThemeManager sharedTheme] backgroundImageForServerMenuSelected:NO];
    }
    return self;
}

- (void)willTransitionToState:(UITableViewCellStateMask)state {
    [super willTransitionToState:state];
    if (
        ((state & UITableViewCellStateShowingEditControlMask)
        == UITableViewCellStateShowingEditControlMask)

        ||
        
        (state & UITableViewCellStateShowingDeleteConfirmationMask)
        == UITableViewCellStateShowingDeleteConfirmationMask)
        
    {
        self.statusImageView.hidden = YES;
    } else {
        self.statusImageView.hidden = NO;
    }
}

- (void)setTextColorSelected:(BOOL)selected {
    UIColor *textColor = [[UTThemeManager sharedTheme] textColorForServerMenuSelected:selected];
    if (textColor) {
        self.headlineLabel.textColor = textColor;
        self.subline1Label.textColor = textColor;
        self.subline2Label.textColor = textColor;
    }
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
    UIImage *bgImage = [[UTThemeManager sharedTheme] backgroundImageForServerMenuSelected:selected];

    if (bgImage) {
        self.backgroundImageView.image = bgImage;
    }
    [self setTextColorSelected:selected];
}


- (void)setStatusAppearanceForServerStatus:(ServerStatus) status {
    self.statusImageView.image = [self imageForServerStatus:status];
}

- (UIImage *)imageForServerStatus:(ServerStatus)serverStatus {
    UIImage *result;
    switch (serverStatus) {
            
        case ServerStatusError:{
            result = [UIImage imageNamed:@"server_menu_status_icon_red"];
            break;
        }
            
        case ServerStatusOK:{
            result = [UIImage imageNamed:@"server_menu_status_icon_green"];
            break;
        }
            
        case ServerStatusWarning:{
            result = [UIImage imageNamed:@"server_menu_status_icon_yellow"];
            break;
        }
            
    }
    return result;
}

@end
