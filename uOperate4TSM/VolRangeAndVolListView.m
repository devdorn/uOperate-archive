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

- (id)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        // Initialization code
        self.titleLabel.text = NSLocalizedString(@"VOLRange and VOLList", @"Title for VolRangeAndVolListView");
        self.volumesTextField.placeholder = NSLocalizedString(@"volume list or volume range", @"Placeholdertext VolRangeAndVolListView");
        self.infoTextView.text = NSLocalizedString(@"VOLRange or VOLList TBD!!!!", @"Info for VolRangeAndVolListView");
    }
    return self;
}

- (IBAction)changeVolumesRepresentationMode:(id)sender {
}

- (IBAction)showVolumesList:(id)sender {
}
@end
