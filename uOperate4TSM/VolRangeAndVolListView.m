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
@synthesize volumesListButton;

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

- (void)awakeFromNib {
    [super awakeFromNib];
    self.titleLabel.text = NSLocalizedString(@"VOLRange and VOLList", @"Title for VolRangeAndVolListView");
    self.volumesTextField.placeholder = NSLocalizedString(@"volume list or volume range", @"Placeholdertext VolRangeAndVolListView");
    self.infoTextView.text = NSLocalizedString(@"VOLRange or VOLList are only available for SEARCH=YES and mutually exclusive.\nFormat for VOLRange: first-vol, lastvol\nFormat for VOLList: vol-1,vol2...", @"Info for VolRangeAndVolListView");
    
    [self hideVolumesListButton];
}

- (void)hideVolumesListButton {
    self.volumesTextField.frame = CGRectMake(self.volumesTextField.frame.origin.x, 
                                             self.volumesTextField.frame.origin.y, 
                                             self.titleLabel.frame.size.width,
                                             self.volumesTextField.frame.size.height);
    self.volumesListButton.hidden = YES;
    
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
    self.volumesListButton = nil;
}
@end
