//
//  ThreeTextLinesWithImageTableView.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ThreeTextLinesWithImageTableViewCell.h"
#import "Helper.h"

@implementation ThreeTextLinesWithImageTableViewCell
@synthesize disabled = _disabled;
@synthesize rightImageView;
@synthesize headlineLabel;
@synthesize subline1Label;
@synthesize subline2Label;

- (void)setDisabled:(BOOL)disable {
    if (disable) {
        [self setSelectionStyle:UITableViewCellEditingStyleNone];
        UIColor *altCellColor = [UIColor colorWithWhite:0.1 alpha:0.4];
        [headlineLabel setTextColor:altCellColor];
        [subline1Label setTextColor:altCellColor];
        [subline1Label setTextColor:altCellColor];
        _disabled = YES;
    }
}

@end
