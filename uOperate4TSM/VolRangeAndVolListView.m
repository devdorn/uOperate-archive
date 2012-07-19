//
//  VolRangeAndVolListView.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 06.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "VolRangeAndVolListView.h"

#define kVolume @"Volume"
#define kVOLRange @"VOLRange"
#define kVOLList @"VOLList"

@implementation VolRangeAndVolListView
@synthesize titleLabel;
@synthesize segmentedControl;
@synthesize volumesTextField;
@synthesize infoTextView;
@synthesize volumesListButton;
@synthesize showVolumeSelection = _showVolumeSelection;
@synthesize showVolumesListButton = _showVolumesListButton;
@synthesize volume = _volume;
@synthesize volRange = _volRange;
@synthesize volList = _volList;
@synthesize delegate = _delegate;
@synthesize enabled = _enabled;

- (id)initWithFrame:(CGRect)frame {
    // manual nib loading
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

- (void)setEnabled:(BOOL)enabled {
    self.titleLabel.enabled = enabled;
    self.segmentedControl.enabled = enabled;
    self.volumesTextField.enabled = enabled;
    self.volumesListButton.enabled = enabled;
}

- (void)setValue:(NSString *)value {
    if (!value) {
        self.segmentedControl.selectedSegmentIndex = 0;
        self.volumesTextField.text = nil;
        return;
    }

    // split text
    // e.g. VOLRange=100,200
    NSArray *parts = [value componentsSeparatedByString:@"="];
    if (parts.count == 2) {
       NSString *volumeMode = [parts objectAtIndex:0];
        self.volumesTextField.text = [Common stringWithOutSpaces:[parts objectAtIndex:1]];
        NSUInteger selectedIndex = 0;        
        // can't get the segments arg!!
        if ([volumeMode isEqualToString:kVolume]) {
            self.volume = self.volumesTextField.text;
            selectedIndex = (self.showVolumeSelection) ? 0 : UISegmentedControlNoSegment;
        } else if ([volumeMode isEqualToString:kVOLRange]) {
            self.volRange = self.volumesTextField.text;
            selectedIndex = (self.showVolumeSelection) ? 1 : 0;
        } else if ([volumeMode isEqualToString:kVOLList]) {
            self.volList = self.volumesTextField.text;
            selectedIndex = (self.showVolumeSelection) ? 2 : 1;
        } else {
            selectedIndex = UISegmentedControlNoSegment;
        }
        
        self.segmentedControl.selectedSegmentIndex = selectedIndex;
    }
}

- (NSString *)value {
    NSString *result;
    if (self.volumesTextField.text.length) {
        result = [NSString stringWithFormat:@"%@=%@", [self volumeModeForSelectedSegment], self.volumesTextField.text];
    }
    return [Common stringWithOutSpaces:result];
}

- (NSString *)volumeModeForSelectedSegment {
    NSString *result;
    switch (self.segmentedControl.selectedSegmentIndex) {
        case 0: {
            result = (self.showVolumeSelection) ? kVolume : kVOLRange;
            break;
        }
        case 1: {
            result = (self.showVolumeSelection) ? kVOLRange : kVOLList;            
            break;
        }
        case 2: {
            result = kVOLList;
            break;
        }
        default:
            break;
    }
    return result;
}

- (void)hideVolumesListButton {
    self.volumesTextField.frame = CGRectMake(self.volumesTextField.frame.origin.x, 
                                             self.volumesTextField.frame.origin.y, 
                                             self.titleLabel.frame.size.width,
                                             self.volumesTextField.frame.size.height);
    self.volumesListButton.hidden = YES;
    
}

- (void)clearValues {
    self.volume = nil;
    self.volRange = nil;
    self.volList = nil;
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
//    XLog();
    
    NSString *volumeMode = [self volumeModeForSelectedSegment];
    NSString *value = textField.text;
    [self clearValues];
    
    if ([volumeMode isEqualToString:kVolume]) {
        self.volume = value;
    } else if ([volumeMode isEqualToString:kVOLRange]) {
        self.volRange = value;
    } else if ([volumeMode isEqualToString:kVOLList]) {
        self.volList = value;
    }
    
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(VolRangeAndVolListViewDelegate) ]) {
       return [self.delegate VolRangeAndVolListView:self shouldReturnWithText:value];
    }
    
    return YES;
}


- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string {
    return YES;
    
    BOOL valid;

    // TBD > NO characters
    
    if (string.length == 0) {
        valid = NO;
    } else {
        
// TBD : Regex for "string,string" and "string, string,..."
        
//        NSString *mode = [self volumeModeForSelectedSegment];
//        NSString *newString = [self.volumesTextField.text stringByReplacingCharactersInRange:range withString:string];
//        
//        if ([mode isEqualToString:kVOLRange]) {
//            valid =  ([newString componentsSeparatedByString:@","].count == 2);
//        } else if ([mode isEqualToString:kVOLList]) {
//            valid =  ([newString componentsSeparatedByString:@","].count >= 2);            
//        } else {
//            // ?? must be volume
//            valid =  YES;
//        }
        
    }
    
    // TBD: better validation error display
    
    if (valid) {
        self.backgroundColor = _cellBackgroundColor;  
    } else {
        self.backgroundColor = [UIColor redColor];
    }
    
    return YES;
}

- (IBAction)changeVolumesRepresentationMode:(id)sender {
//    XLog();
    
    NSString *volumeMode = [self volumeModeForSelectedSegment];
    NSString *value;
    if ([volumeMode isEqualToString:kVolume]) {
        value = self.volume;
    } else if ([volumeMode isEqualToString:kVOLRange]) {
        value = self.volRange;
    } else if ([volumeMode isEqualToString:kVOLList]) {
        value = self.volList;
    }
    
    self.volumesTextField.text = value;
}

- (IBAction)showVolumesList:(id)sender {
    XLog();
}

- (void)awakeFromNib {
    [super awakeFromNib];
    
     _cellBackgroundColor = self.backgroundColor;
    
    self.titleLabel.text = NSLocalizedString(@"VOLRange and VOLList", @"Title for VolRangeAndVolListView");
    self.volumesTextField.placeholder = NSLocalizedString(@"volume list or volume range", @"Placeholdertext VolRangeAndVolListView");
    self.infoTextView.text = NSLocalizedString(@"VOLRange or VOLList are only available for SEARCH=YES and mutually exclusive.\nFormat for VOLRange: first-vol, lastvol\nFormat for VOLList: vol-1,vol2...", @"Info for VolRangeAndVolListView");
    self.volumesTextField.delegate = self;
    
    // extended version with listbutton (tbd!)
    if (!self.showVolumesListButton) {
        [self hideVolumesListButton];
    }

    // manual segment handling!!
    [self.segmentedControl removeAllSegments];
    NSUInteger index = -1;
    if (self.showVolumeSelection) {
        [self.segmentedControl insertSegmentWithTitle:kVolume atIndex:++index animated:NO]; 
        self.volumesTextField.placeholder = NSLocalizedString(@"volume, volume list or volume range", @"Placeholdertext VolRangeAndVolListView");
    }
    [self.segmentedControl insertSegmentWithTitle:kVOLRange atIndex:++index animated:NO];
    [self.segmentedControl insertSegmentWithTitle:kVOLList atIndex:++index animated:NO];
    [self.segmentedControl setSelectedSegmentIndex:0];
}

- (void)dealloc {
    self.titleLabel = nil;
    self.segmentedControl = nil;
    self.volumesTextField = nil;
    self.infoTextView = nil;
    self.volumesListButton = nil;
    self.delegate = nil;
}
@end
