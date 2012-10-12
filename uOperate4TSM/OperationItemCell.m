//
//  OperationItemCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemCell.h"
#import "UIView+Size.h"

#define MARGIN 10.0f

@implementation OperationItemCell

-(void)awakeFromNib {
    [super awakeFromNib];
    _defaultLabelWidth = self.headlineLabel.frame.size.width;

    self.selectedBackgroundView = [[UIView alloc] initWithFrame:self.frame];
    self.selectedBackgroundView.backgroundColor = [[UTThemeManager sharedTheme]highlightColor];
    
    self.backgroundView = [[UTThemeManager sharedTheme]styledCellBackgroundView];
    
    self.accessoryView = [[UTThemeManager sharedTheme]accessoryViewCheckMarkBig];
    self.accessoryView.hidden = YES;
    
    [[UTThemeManager sharedTheme]setImagesForProcessLogButton:self.processInfoButton];
    [[UTThemeManager sharedTheme]setImagesForInfoButton:self.infoButton];
}

- (id)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
    }
    return self;
}

- (void)layoutSubviews {
//    XLog();
    [super layoutSubviews];

    if (self.isSimpleStyle) {
        self.backgroundView = nil;
        self.hideProcessIndicatorButton = YES;
    } else {
        // we need the checkmark / content stay positioned. Without the change of the width, the images would look "unsettled"
        self.contentView.width = self.width - self.accessoryView.width - DEFAULT_MARGIN_RIGHT;

        UIImageView *deviderImageView = [[UIImageView alloc]initWithImage:[[UTThemeManager sharedTheme]tableDividerImage]];
        deviderImageView.left = self.contentView.right - deviderImageView.width;
        deviderImageView.height = self.height;
        
        [self.contentView addSubview:deviderImageView];
        
        CGFloat processInfoButtonRight = deviderImageView.left - MARGIN;
        
        // only, if we have status icons
        if (self.rightImageView.image) {
            self.rightImageView.right = deviderImageView.right - MARGIN;
            
            UIImageView *statusDeviderImageView = [[UIImageView alloc]initWithImage:[[UTThemeManager sharedTheme]tableDividerImage]];
            statusDeviderImageView.left = self.rightImageView.left - (self.contentView.right - self.rightImageView.right - statusDeviderImageView.width);
            statusDeviderImageView.height = self.height;
            
            [self.contentView addSubview:statusDeviderImageView];
            
            processInfoButtonRight = statusDeviderImageView.left - MARGIN;
        }
    
        self.processInfoButton.right = processInfoButtonRight;
        
    }
}

- (void)setHideInfoButton:(BOOL)hide {
    CGFloat x = self.infoButton.frame.origin.x;
    if (hide) {
        if (!_hideInfoButton) {
            self.headlineLabel.frame = [Common frame:self.headlineLabel.frame expantToLeft:x];
            self.subline1Label.frame = [Common frame:self.subline1Label.frame expantToLeft:x];
            self.subline2Label.frame = [Common frame:self.subline2Label.frame expantToLeft:x];
        }
    } else {
        if (_hideInfoButton) {
            self.headlineLabel.frame = [Common frame:self.headlineLabel.frame expantToLeft:x + self.infoButton.frame.size.width + MARGIN];
            self.subline1Label.frame = [Common frame:self.subline1Label.frame expantToLeft:x + self.infoButton.frame.size.width + MARGIN];
            self.subline2Label.frame = [Common frame:self.subline2Label.frame expantToLeft:x + self.infoButton.frame.size.width + MARGIN];
        }
    }
    [[self infoButton] setHidden:hide];
     _hideInfoButton = hide;
}

- (void)setHideProcessIndicatorButton:(BOOL)hide {
    CGFloat x = self.processInfoButton.frame.origin.x;
    if (hide) {
        if (!_hideProcessIndicatorButton) {
            self.headlineLabel.frame = [Common frame:self.headlineLabel.frame expantToRight:x + self.processInfoButton.frame.size.width];
            self.subline1Label.frame = [Common frame:self.subline1Label.frame expantToRight:x + self.processInfoButton.frame.size.width];
            self.subline2Label.frame = [Common frame:self.subline2Label.frame expantToRight:x + self.processInfoButton.frame.size.width];
        }
    } else {
        if (_hideProcessIndicatorButton) {
            self.headlineLabel.frame = [Common frame:self.headlineLabel.frame expantToRight:x - (_defaultLabelWidth + MARGIN)];
            self.subline1Label.frame = [Common frame:self.subline1Label.frame expantToRight:x - (_defaultLabelWidth + MARGIN)];
            self.subline2Label.frame = [Common frame:self.subline2Label.frame expantToRight:x - (_defaultLabelWidth + MARGIN)];
        }
    }
    [[self processInfoButton] setHidden:hide];
    _hideProcessIndicatorButton = hide;
}


- (NSIndexPath *)indexPath {
    if (!_indexPath) {
        if (self.delegate && [self.delegate conformsToProtocol:@protocol(OperationItemCellDelegate)]) {
            _indexPath  = [self.delegate indexPathForCell:self];
        }
    }
    return _indexPath;
}

- (IBAction)showItemInfo:(id)sender {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(OperationItemCellDelegate)]) {
        [self.delegate showItemInfo:sender forCellAtIndexPath:[self indexPath]];
    }
}

- (IBAction)showProcessInfo:(id)sender {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(OperationItemCellDelegate)]) {
        [self.delegate showItemProcessesInfo:sender forCellAtIndexPath:[self indexPath]];
    }
}

- (void)willTransitionToState:(UITableViewCellStateMask)state {
    [super willTransitionToState:state];
    if ((state & UITableViewCellStateShowingDeleteConfirmationMask) == UITableViewCellStateShowingDeleteConfirmationMask) {
        [[self rightImageView] setHidden:YES];
    } else if ((state & UITableViewCellStateDefaultMask) == UITableViewCellStateDefaultMask) {
        [[self rightImageView] setHidden:NO];
    }
}

- (BOOL)isCheckmarked {
    return (self.tag == 815);
}
- (void)setIsCheckmarked:(BOOL)check {
    self.tag = ((check) ? 815 : 0);
}

- (void)setSelectedStyle:(id)selected {
//    XLog(@"selected = %@", [Common localizedBoolean:selected]);
    // workarround to mark the cell as "selected" beacuse the selected property in iOS has a different
    // meaning (wich one?)
    self.isCheckmarked = [selected boolValue];

    if (self.isCheckmarked) {
        self.backgroundColor = [[UTThemeManager sharedTheme]selectedCellBackgroundColor];
        self.headlineLabel.textColor = [[UTThemeManager sharedTheme]selectedCellLabelTextColor];
        self.subline1Label.textColor = [[UTThemeManager sharedTheme]selectedCellLabelTextColor];
        self.subline2Label.textColor = [[UTThemeManager sharedTheme]selectedCellLabelTextColor];
        self.accessoryView.hidden = NO;
    } else {
        // we have to "restore" the calculated color
        // we can't save this anywhere because of the reusable cell stuff...
        _currentColor = (self.indexPath.row % 2 == 0) ?
        [[UTThemeManager sharedTheme] alternateBackgroundColorForOperationItemCell]
        :
        [[UTThemeManager sharedTheme] backgroundColorForOperationItemCell];

        self.backgroundColor = _currentColor;
        self.headlineLabel.textColor = [[UTThemeManager sharedTheme]cellLabelTextColor];
        self.subline1Label.textColor = [[UTThemeManager sharedTheme]cellLabelTextColor];
        self.subline2Label.textColor = [[UTThemeManager sharedTheme]cellLabelTextColor];
        self.accessoryView.hidden = YES;
    }
    
    [self setSelectedStateForImages:self.isCheckmarked];
}

- (void)setHighlighted:(BOOL)highlighted animated:(BOOL)animated {
//    XLog();
    [super setHighlighted:highlighted animated:animated];
    self.infoButton.highlighted = NO;
    self.processInfoButton.highlighted = NO;
    // ok, this seems a little strange (I know!). But since we couldn't save the "selected" state
    // in the cell, and we don't want to change any controller logic for specific cells,....
    // short: when ios want's to highlight a cell, that means the cell is "selected" in our case
    // sorry for another workarround :(
    if (self.isCheckmarked) {
        [self setSelectedStateForImages:!highlighted];
    }
}

- (void)setSelectedStateForImages:(BOOL)selected {
//    XLog(@"selected = %@", [Common localizedBoolean:selected]);
    if (selected) {
        [self.processInfoButton setImage:[[UTThemeManager sharedTheme]processLogButtonImageForState:UIControlStateSelected] forState:UIControlStateNormal];
        [self.infoButton setImage:[[UTThemeManager sharedTheme]infoButtonImageForState:UIControlStateSelected] forState:UIControlStateNormal];
    } else {
        [self.processInfoButton setImage:[[UTThemeManager sharedTheme]processLogButtonImageForState:UIControlStateNormal] forState:UIControlStateNormal];
        [self.infoButton setImage:[[UTThemeManager sharedTheme]infoButtonImageForState:UIControlStateNormal] forState:UIControlStateNormal];
    }
}

- (void)dealloc {
    self.headlineLabel = nil;
    self.subline1Label = nil;
    self.subline2Label = nil;
    self.rightImageView = nil;
    self.infoButton = nil;
    self.processInfoButton = nil;
    self.delegate = nil;
}

@end
