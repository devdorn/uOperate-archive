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


- (void) awakeFromNib {
    [super awakeFromNib];
    self.titleLabel.text = NSLocalizedString(@"VOLRange and VOLList", @"Title for VolRangeAndVolListView");
    self.volumesTextField.placeholder = NSLocalizedString(@"volume list or volume range", @"Placeholdertext VolRangeAndVolListView");
    self.infoTextView.text = NSLocalizedString(@"VOLRange or VOLList TBD!!!!", @"Info for VolRangeAndVolListView");
}


- (IBAction)changeVolumesRepresentationMode:(id)sender {
}

- (IBAction)showVolumesList:(id)sender {
}

- (void)dealloc {
    self.titleLabel = nil;
    self.segmentedControl = nil;
    self.volumesTextField = nil;
    self.infoTextView = nil;
    self.toplevelSubView = nil;
}
@end
