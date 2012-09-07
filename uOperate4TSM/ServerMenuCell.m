//
//  ServerMenuCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 07.09.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ServerMenuCell.h"
#import "UIColor+Hex.h"

@implementation ServerMenuCell

- (id)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
        self.backgroundView = [[UIView alloc] initWithFrame:self.frame];
        self.backgroundView.backgroundColor = [UIColor clearColor];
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
    UIColor *textColor = (selected) ? [UIColor colorWithHex:0x2D3030] : [UIColor whiteColor];
    
    self.headlineLabel.textColor = textColor;
    self.subline1Label.textColor = textColor;
    self.subline2Label.textColor = textColor;
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
    UIImage *backgroundImage;
    if (selected) {
        backgroundImage = [UIImage imageNamed:@"server_bg_bright"];
    } else {
        backgroundImage = [UIImage imageNamed:@"server_bg_dark"];
    }
    self.backgroundImageView.image = backgroundImage;
    [self setTextColorSelected:selected];
}

@end
