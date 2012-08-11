//
//  ThreeTextLinesWithInfoRHImageCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemCell.h"
#define MARGIN 10.0f

@implementation OperationItemCell

- (id)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
        _defaultLabelWidth = self.headlineLabel.frame.size.width;
    }
    return self;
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
    CGFloat x = self.processIndicatorButton.frame.origin.x;
    if (hide) {
        if (!_hideProcessIndicatorButton) {
            self.headlineLabel.frame = [Common frame:self.headlineLabel.frame expantToRight:x + self.processIndicatorButton.frame.size.width];
            self.subline1Label.frame = [Common frame:self.subline1Label.frame expantToRight:x + self.processIndicatorButton.frame.size.width];
            self.subline2Label.frame = [Common frame:self.subline2Label.frame expantToRight:x + self.processIndicatorButton.frame.size.width];
        }
    } else {
        if (_hideProcessIndicatorButton) {
            self.headlineLabel.frame = [Common frame:self.headlineLabel.frame expantToRight:x - (_defaultLabelWidth + MARGIN)];
            self.subline1Label.frame = [Common frame:self.subline1Label.frame expantToRight:x - (_defaultLabelWidth + MARGIN)];
            self.subline2Label.frame = [Common frame:self.subline2Label.frame expantToRight:x - (_defaultLabelWidth + MARGIN)];
        }
    }
    [[self processIndicatorButton] setHidden:hide];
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

- (UILabel *)textLabel {
    return self.headlineLabel;
}

- (void)dealloc {
    self.delegate = nil;
}

@end
