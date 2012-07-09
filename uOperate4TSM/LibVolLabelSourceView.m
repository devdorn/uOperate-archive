//
//  LabelSourceView.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 09.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "LibVolLabelSourceView.h"

@implementation LibVolLabelSourceView
@synthesize tableView;
@synthesize vollistLabel;
@synthesize vollistTextField;
@synthesize vollistInfoLabel;

- (id)initWithFrame:(CGRect)frame {
    NSArray *arrayOfViews = [[NSBundle mainBundle] loadNibNamed:@"LibVolLabelSourceView"
                                                          owner:nil
                                                        options:nil];
    if ([arrayOfViews count] < 1){
        return nil;
    }
    
    LibVolLabelSourceView *newView = [arrayOfViews objectAtIndex:0];
    [newView setFrame:frame];
    
    self = newView;
    
    return self;
}

- (void)awakeFromNib {
    [super awakeFromNib];
}

- (void)dealloc {
    self.tableView = nil;
    self.vollistLabel = nil;
    self.vollistTextField = nil;
    self.vollistInfoLabel = nil;
}

@end
