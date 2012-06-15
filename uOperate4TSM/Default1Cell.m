//
//  ThreeTextLinesWithInfoRHImageCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "Default1Cell.h"

@implementation Default1Cell

@synthesize disabled = _disabled;
@synthesize headlineLabel;
@synthesize subline1Label;
@synthesize subline2Label;
@synthesize rightImageView;
@synthesize infoButton;
@synthesize controller;
@synthesize tableView;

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
    } else if ((state & UITableViewCellStateDefaultMask) == UITableViewCellStateDefaultMask) {
        [[self rightImageView] setHidden:NO];
    }
}


@end
