//
//  VolRangeAndVolListView.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 06.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "VolRangeAndVolListView.h"

@implementation VolRangeAndVolListView
@synthesize titleLabel;
@synthesize segmentedControl;
@synthesize volumesTextField;
@synthesize infoTextView;
@synthesize toplevelSubView;

- (id)initWithFrame:(CGRect)frame {
    NSArray *arrayOfViews = [[NSBundle mainBundle] loadNibNamed:@"VolRangeAndVolListView"
                                                          owner:nil
                                                        options:nil];
    if ([arrayOfViews count] < 1){
        return nil;
    }
    
    VolRangeAndVolListView *newView = [arrayOfViews objectAtIndex:0];
    [newView setFrame:frame];
    
    self = newView;
    return self;
}


- (IBAction)changeVolumesRepresentationMode:(id)sender {
    XLog();
}

- (IBAction)showVolumesList:(id)sender {
    XLog();
}

- (void)dealloc {
    self.titleLabel = nil;
    self.segmentedControl = nil;
    self.volumesTextField = nil;
    self.infoTextView = nil;
    self.toplevelSubView = nil;
}
@end
