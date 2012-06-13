//
//  ThreeTextLinesWithRHLabelCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 23.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ThreeTextLinesWithRHLabelCell.h"

@implementation ThreeTextLinesWithRHLabelCell

@synthesize headlineLabel;
@synthesize subline1Label;
@synthesize subline2Label;
@synthesize rightLabel;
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
