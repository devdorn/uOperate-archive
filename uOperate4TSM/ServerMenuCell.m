//
//  ServerMenuCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 07.09.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ServerMenuCell.h"

@implementation ServerMenuCell
@synthesize backgroundStructureImageView;

+ (CGFloat)rowHeight {
    return 73.0;
}

+ (NSString *)cellIdentifier {
    return @"ServerMenuCell";
}

+ (NSString *)nibName {
    return @"ServerMenuCell";
}

-(void)awakeFromNib {
    [super awakeFromNib];
    self.backgroundView = [[UIView alloc] initWithFrame:self.frame];
    self.backgroundView.backgroundColor = [UIColor clearColor];
    self.backgroundImageView.image = [[UTThemeManager sharedTheme] backgroundImageForServerMenuCellSelected:NO];
    self.backgroundStructureImageView.image = [[UTThemeManager sharedTheme] backgroundImageForServerMenuCellStructured];
}

- (id)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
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
    [[UTThemeManager sharedTheme]setColorsForServerMenuLabel:self.headlineLabel selected:selected];
    [[UTThemeManager sharedTheme]setColorsForServerMenuLabel:self.subline1Label selected:selected];
    [[UTThemeManager sharedTheme]setColorsForServerMenuLabel:self.subline2Label selected:selected];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
    UIImage *bgImage = [[UTThemeManager sharedTheme] backgroundImageForServerMenuCellSelected:selected];

    if (bgImage) {
        self.backgroundImageView.image = bgImage;
    }
    [self setTextColorSelected:selected];
}

- (void)setStatusAppearanceForServerStatus:(TsmServerStatus) status {
    self.statusImageView.image = [[UTThemeManager sharedTheme]serverStatusImageForStatus:status];
    self.statusImageView.hidden = NO;
}

- (void)layoutSubviews {
    [super layoutSubviews];
}

- (void)dealloc {
    self.headlineLabel = nil;
    self.subline1Label = nil;
    self.subline2Label = nil;
    self.statusImageView = nil;
    self.backgroundImageView = nil;
    self.backgroundStructureImageView = nil;
}

@end
