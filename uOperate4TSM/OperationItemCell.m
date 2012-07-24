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

@synthesize headlineLabel;
@synthesize subline1Label;
@synthesize subline2Label;
@synthesize rightImageView;
@synthesize infoButton;
@synthesize processIndicatorButton;
@synthesize controller;
@synthesize tableView;
@synthesize hideInfoButton = _hideInfoButton;
@synthesize hideProcessIndicatorButton = _hideProcessIndicatorButton;
@synthesize delegate = _delegate;

- (id)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
        _defaultLabelWidth = headlineLabel.frame.size.width;
    }
    return self;
}

- (void)setHideInfoButton:(BOOL)hide {
    CGFloat x = self.infoButton.frame.origin.x;
    if (hide) {
        if (!_hideInfoButton) {
            headlineLabel.frame = [Common frame:headlineLabel.frame expantToLeft:x];
            subline1Label.frame = [Common frame:subline1Label.frame expantToLeft:x];
            subline2Label.frame = [Common frame:subline2Label.frame expantToLeft:x];
        }
    } else {
        if (_hideInfoButton) {
            headlineLabel.frame = [Common frame:headlineLabel.frame expantToLeft:x + self.infoButton.frame.size.width + MARGIN];
            subline1Label.frame = [Common frame:subline1Label.frame expantToLeft:x + self.infoButton.frame.size.width + MARGIN];
            subline2Label.frame = [Common frame:subline2Label.frame expantToLeft:x + self.infoButton.frame.size.width + MARGIN];
        }
    }
    [[self infoButton] setHidden:hide];
     _hideInfoButton = hide;
}

- (void)setHideProcessIndicatorButton:(BOOL)hide {
    CGFloat x = self.processIndicatorButton.frame.origin.x;
    if (hide) {
        if (!_hideProcessIndicatorButton) {
            headlineLabel.frame = [Common frame:headlineLabel.frame expantToRight:x + self.processIndicatorButton.frame.size.width];
            subline1Label.frame = [Common frame:subline1Label.frame expantToRight:x + self.processIndicatorButton.frame.size.width];
            subline2Label.frame = [Common frame:subline2Label.frame expantToRight:x + self.processIndicatorButton.frame.size.width];
        }
    } else {
        if (_hideProcessIndicatorButton) {
            headlineLabel.frame = [Common frame:headlineLabel.frame expantToRight:x - (_defaultLabelWidth + MARGIN)];
            subline1Label.frame = [Common frame:subline1Label.frame expantToRight:x - (_defaultLabelWidth + MARGIN)];
            subline2Label.frame = [Common frame:subline2Label.frame expantToRight:x - (_defaultLabelWidth + MARGIN)];
        }
    }
    [[self processIndicatorButton] setHidden:hide];
    _hideProcessIndicatorButton = hide;
}

- (NSIndexPath *)indexPath {
//    XLog(@"%@", NSStringFromSelector(_cmd));    
    if (!_indexPath) {
        if (self.delegate && [self.delegate conformsToProtocol:@protocol(OperationItemCellDelegate)]) {
            _indexPath  = [self.delegate indexPathForCell:self];
        }
    }
    return _indexPath;
}

- (IBAction)showItemInfo:(id)sender {
//    XLog(@"%@", NSStringFromSelector(_cmd));    
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(OperationItemCellDelegate)]) {
        [self.delegate showItemInfo:sender forCellAtIndexPath:[self indexPath]];
    }
}

- (IBAction)showProcessInfo:(id)sender {
//    XLog(@"%@", NSStringFromSelector(_cmd));        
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
