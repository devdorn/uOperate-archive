//
//  ThreeTextLinesWithImageTableView.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ThreeTextLinesWithImageCell.h"

@implementation ThreeTextLinesWithImageCell
@synthesize disabled = _disabled;
@synthesize rightImageView;
@synthesize headlineLabel;
@synthesize subline1Label;
@synthesize subline2Label;

- (void)setDisabled:(BOOL)disable {
    if (disable) {
        [self setSelectionStyle:UITableViewCellSelectionStyleNone];
        UIColor *altCellColor = [UIColor colorWithWhite:0.1 alpha:0.4];
        [headlineLabel setTextColor:altCellColor];
        [subline1Label setTextColor:altCellColor];
        [subline1Label setTextColor:altCellColor];
        _disabled = YES;
    }else {
        [self setSelectionStyle:UITableViewCellSelectionStyleBlue];
        [headlineLabel setTextColor:DEFAULT_TEXT_COLOR];
        [subline1Label setTextColor:DEFAULT_TEXT_COLOR];
        [subline1Label setTextColor:DEFAULT_TEXT_COLOR];
        _disabled = NO;
    }
}

- (void)willTransitionToState:(UITableViewCellStateMask)state {
    
    [super willTransitionToState:state];
    
    if ((state & UITableViewCellStateShowingDeleteConfirmationMask) == UITableViewCellStateShowingDeleteConfirmationMask) {
        [[self rightImageView] setHidden:YES];
    }else if ((state & UITableViewCellStateDefaultMask) == 
                  UITableViewCellStateDefaultMask) {
        [[self rightImageView] setHidden:NO];
    }
}

@end
