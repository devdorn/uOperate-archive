//
//  ThreeTextLinesWithInfoRHImageCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "Default1Cell.h"
#define MARGIN 10.0f

@implementation Default1Cell

@synthesize headlineLabel;
@synthesize subline1Label;
@synthesize subline2Label;
@synthesize rightImageView;
@synthesize infoButton;
@synthesize additionalInfoLabel;
@synthesize controller;
@synthesize tableView;
@synthesize disabled = _disabled;
@synthesize hideInfoButton = _hideInfoButton;
@synthesize hideAdditionalInfoLabel = _hideAddtionalInfoLabel;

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

- (void)setHideAdditionalInfoLabel:(BOOL)hide {
    CGFloat x = self.additionalInfoLabel.frame.origin.x;
    if (hide) {
        if (!_hideAddtionalInfoLabel) {
            headlineLabel.frame = [Common frame:headlineLabel.frame expantToRight:x + self.additionalInfoLabel.frame.size.width];
            subline1Label.frame = [Common frame:subline1Label.frame expantToRight:x + self.additionalInfoLabel.frame.size.width];
            subline2Label.frame = [Common frame:subline2Label.frame expantToRight:x + self.additionalInfoLabel.frame.size.width];
        }
    } else {
        if (_hideAddtionalInfoLabel) {
            headlineLabel.frame = [Common frame:headlineLabel.frame expantToRight:x - (_defaultLabelWidth + MARGIN)];
            subline1Label.frame = [Common frame:subline1Label.frame expantToRight:x - (_defaultLabelWidth + MARGIN)];
            subline2Label.frame = [Common frame:subline2Label.frame expantToRight:x - (_defaultLabelWidth + MARGIN)];
        }
    }
    [[self additionalInfoLabel] setHidden:hide];
    _hideAddtionalInfoLabel = hide;
}


- (IBAction)showInfo:(id)sender {
//    XLog(@"%@", NSStringFromSelector(_cmd));    
    NSIndexPath *indexPath = [[self tableView] indexPathForCell:self];
    
    if (indexPath) {
        NSString *selector = NSStringFromSelector(_cmd);
        selector = [selector stringByAppendingString:@"atIndexPath:"];
        
        SEL newSelector = NSSelectorFromString(selector);
        
        if ([[self controller] respondsToSelector:newSelector]) {
            //ignore Warning. 
            [[self controller] performSelector:newSelector 
                                    withObject:sender 
                                    withObject:indexPath];
        }
    }
}

- (void)setDisabled:(BOOL)disable {
    if (disable) {
        [self setSelectionStyle:UITableViewCellSelectionStyleNone];
        UIColor *altCellColor = [UIColor colorWithWhite:0.1 alpha:0.4];
        [headlineLabel setTextColor:altCellColor];
        [subline1Label setTextColor:altCellColor];
        [subline1Label setTextColor:altCellColor];
        [additionalInfoLabel setTextColor:altCellColor];
        _disabled = YES;
    }else {
        [self setSelectionStyle:UITableViewCellSelectionStyleBlue];
        [headlineLabel setTextColor:DEFAULT_TEXT_COLOR];
        [subline1Label setTextColor:DEFAULT_TEXT_COLOR];
        [subline1Label setTextColor:DEFAULT_TEXT_COLOR];
        [additionalInfoLabel setTextColor:DEFAULT_TEXT_COLOR];
        _disabled = NO;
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


@end
