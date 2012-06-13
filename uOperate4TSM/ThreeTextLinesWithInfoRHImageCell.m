//
//  ThreeTextLinesWithInfoRHImageCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ThreeTextLinesWithInfoRHImageCell.h"

@implementation ThreeTextLinesWithInfoRHImageCell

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

@end
