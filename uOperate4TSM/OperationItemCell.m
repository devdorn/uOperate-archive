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

@interface OperationItemCell (){
    CGFloat _defaultLabelWidth;
    NSIndexPath *_indexPath;
    UIImageView *_deviderImageView;
    UIImageView *_statusDeviderImageView;
}

@end

@implementation OperationItemCell

+ (CGFloat)rowHeight {
    return 73.0;
}

+ (NSString *)cellIdentifier {
    return @"OperationItemCell";
}

+ (NSString *)nibName {
    return @"OperationItemCell";
}

- (void)awakeFromNib {
    [super awakeFromNib];
    _defaultLabelWidth = self.headlineLabel.frame.size.width;
    
    self.symbolLabel.hidden = YES;
    UIFont *urwTecSymbol = [UIFont fontWithName:@"UrwTec Symbol" size:36.0];
    self.symbolLabel.backgroundColor = [UIColor clearColor];
    [self.symbolLabel setFont:urwTecSymbol];

    [[UTThemeManager sharedTheme]setImagesForProcessLogButton:self.processInfoButton];
    [[UTThemeManager sharedTheme]setImagesForInfoButton:self.infoButton];
}

- (void)setSimpleCellStyle:(BOOL)simpleCellStyle {
    if (simpleCellStyle) {
        self.accessoryView = [[UTThemeManager sharedTheme] accessoryViewCheckMarkSmall];
        self.backgroundView = [[UTThemeManager sharedTheme] simpleCellBackgroundView];
        self.backgroundColor = [UIColor clearColor];
        if (_deviderImageView) {
            [_deviderImageView removeFromSuperview];
        }
    } else {
        self.accessoryView = [[UTThemeManager sharedTheme] accessoryViewCheckMarkBig];
        self.backgroundView = [[UTThemeManager sharedTheme] styledCellBackgroundView];
        if (!_deviderImageView) {
            _deviderImageView = [[UIImageView alloc]initWithImage:[[UTThemeManager sharedTheme] tableDividerImage]];
            [self.contentView addSubview:_deviderImageView];
        }
    }

    self.textLabel.textColor = [[UTThemeManager sharedTheme] cellLabelTextColor];
    self.detailTextLabel.textColor = [[UTThemeManager sharedTheme] cellDetailLabelTextColor];
    
    self.selectedBackgroundView = [[UIView alloc] initWithFrame:self.frame];
    self.selectedBackgroundView.backgroundColor = [[UTThemeManager sharedTheme] highlightColor];

    self.accessoryView.hidden = YES;
    _simpleCellStyle = simpleCellStyle;
}

- (id)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
        self.simpleCellStyle = NO;
    }
    return self;
}

- (void)layoutSubviews {
//    XLog();
    [super layoutSubviews];

    if (self.isSimpleStyle) {
        self.hideProcessIndicatorButton = YES;
    } else {
        // we need the checkmark / content stay positioned. Without the change of the width, the images would look "unsettled"
        self.contentView.width = self.width - self.accessoryView.width - DEFAULT_MARGIN_RIGHT;

        _deviderImageView.left = self.contentView.right - _deviderImageView.width;
        _deviderImageView.height = self.height;
        
        CGFloat processInfoButtonRight = _deviderImageView.left - MARGIN;
        
        // only, if we have status icons
        if (self.rightImageView.image) {
            self.rightImageView.right = _deviderImageView.right - MARGIN;
            
            if (!_statusDeviderImageView) {
                _statusDeviderImageView = [[UIImageView alloc]initWithImage:[[UTThemeManager sharedTheme]tableDividerImage]];
                [self.contentView addSubview:_statusDeviderImageView];
            }
            
            _statusDeviderImageView.left = self.rightImageView.left - (self.contentView.right - self.rightImageView.right - _statusDeviderImageView.width);
            _statusDeviderImageView.height = self.height;
            
            processInfoButtonRight = _statusDeviderImageView.left - MARGIN;
        }
    
        CGFloat maxLeft = self.processInfoButton.left;
        self.processInfoButton.right = processInfoButtonRight;
        if (!self.symbolLabel.hidden) {
            self.symbolLabel.right = self.processInfoButton.left - 5.0;
            maxLeft = self.symbolLabel.left;
        }
        
        _defaultLabelWidth =  maxLeft - 2 * MARGIN - ((!self.infoButton.isHidden) ? self.infoButton.right : 0);
        [self setLabelWidth:_defaultLabelWidth];
    }
}

- (void)setLabelWidth:(CGFloat)width {
    self.headlineLabel.width = width;
    self.subline1Label.width = width;
    self.subline2Label.width = width;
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
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(OperationItemCellDelegate)]) {
        _indexPath  = [self.delegate indexPathForCell:self];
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
    // workarround to mark the cell as "selected" beacuse the selected property in iOS has a different
    // meaning (wich one?)
    self.isCheckmarked = [selected boolValue];

    UIColor *textColor;
    UIColor *backgroundColor;
    if (self.isCheckmarked) {
        backgroundColor = [[UTThemeManager sharedTheme]selectedCellBackgroundColor];
        textColor = [[UTThemeManager sharedTheme]selectedCellLabelTextColor];
        self.accessoryView.hidden = NO;
    } else {
        // we have to "restore" the calculated color
        // we can't save this anywhere because of the reusable cell stuff...
        if (self.simpleCellStyle) {
// In case, we decide, alternating colors!            
//            backgroundColor = (self.indexPath.row % 2 == 0) ?
//            [[UTThemeManager sharedTheme] alternateCellBackgroundColor]
//            :
//            [[UTThemeManager sharedTheme] cellBackgroundColor];
            backgroundColor = [[UTThemeManager sharedTheme] cellBackgroundColor];
        } else {
            backgroundColor = (self.indexPath.row % 2 == 0) ?
            [[UTThemeManager sharedTheme] alternateBackgroundColorForOperationItemCell]
            :
            [[UTThemeManager sharedTheme] backgroundColorForOperationItemCell];
        }

        textColor = [[UTThemeManager sharedTheme]cellLabelTextColor];
        self.accessoryView.hidden = YES;
    }

    if (self.simpleCellStyle) {
        self.backgroundView.backgroundColor = backgroundColor;
    } else {
        self.backgroundColor = backgroundColor;
    }
    
    self.headlineLabel.textColor = textColor;
    self.subline1Label.textColor = textColor;
    self.subline2Label.textColor = textColor;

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


- (void)setAccessibilityLabel:(NSString *)accessibilityLabel {
    [super setAccessibilityLabel:accessibilityLabel];
    self.processInfoButton.accessibilityLabel = [NSString stringWithFormat:@"Processes for %@", accessibilityLabel];
    self.infoButton.accessibilityLabel = [NSString stringWithFormat:@"Info for %@", accessibilityLabel];
}

- (void)dealloc {
    self.headlineLabel = nil;
    self.subline1Label = nil;
    self.subline2Label = nil;
    self.rightImageView = nil;
    self.infoButton = nil;
    self.processInfoButton = nil;
    self.symbolLabel = nil;
    self.delegate = nil;
}

@end
