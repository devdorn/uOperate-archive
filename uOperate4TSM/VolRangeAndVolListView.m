//
//  VolRangeAndVolListView.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 06.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "VolRangeAndVolListView.h"

@implementation VolRangeAndVolListView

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

- (void)setShowVolumeSelection:(BOOL)showVolumeSelection {
    _showVolumeSelection = showVolumeSelection;
    
    if (_showVolumeSelection) {
        [self.segmentedControl insertSegmentWithTitle:@"Volume" atIndex:0 animated:NO];
    } else {
        if (self.segmentedControl.numberOfSegments == 3) {
            [self.segmentedControl removeSegmentAtIndex:0 animated:NO];
        }
    }

    [self setVolumeSelectionModeDependendText];
    [self.segmentedControl setSelectedSegmentIndex:0];
}

- (void)setShowVolumesListButton:(BOOL)showVolumesListButton {
    _showVolumesListButton = showVolumesListButton;
    [self showVolumesListButton:showVolumesListButton];
}

- (void)showVolumesListButton:(BOOL)showVolumesListButton {
    if (showVolumesListButton) {
        self.volumesTextField.frame = CGRectMake(self.volumesTextField.frame.origin.x, 
                                                 self.volumesTextField.frame.origin.y, 
                                                 (self.volumesListButton.frame.origin.x - 15.0f),
                                                 self.volumesTextField.frame.size.height);
        self.volumesListButton.hidden = NO;
    } else {
        self.volumesTextField.frame = CGRectMake(self.volumesTextField.frame.origin.x, 
                                                 self.volumesTextField.frame.origin.y, 
                                                 self.titleLabel.frame.size.width,
                                                 self.volumesTextField.frame.size.height);
        self.volumesListButton.hidden = YES;
    }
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
        [self clearValues];
        return;
    }

     // split text
    // e.g. VOLRange=100,200
    NSArray *parts = [value componentsSeparatedByString:@"="];
    if (parts.count == 2) {
       LibraryVolumesSelectionMode volumeSelectionMode = [Common libraryVolumeSelectionModeForText:[parts objectAtIndex:0]];
        self.volumesTextField.text = [Common stringWithOutSpaces:[parts objectAtIndex:1]];
        NSUInteger selectedIndex = 0;
        
        [self setValue:self.volumesTextField.text forLibrayVolumesSelectionMode:volumeSelectionMode];
        
        if (volumeSelectionMode != LibraryVolumesSelectionModeNone) {
            if (self.showVolumeSelection) {
                selectedIndex = volumeSelectionMode;
            } else {
                selectedIndex = volumeSelectionMode - 1;
            }
        } else {
            selectedIndex = UISegmentedControlNoSegment;
        }
        
        self.segmentedControl.selectedSegmentIndex = selectedIndex;
    } else if (parts.count == 1){
        self.volumesTextField.text = [Common stringWithOutSpaces:[parts objectAtIndex:0]];
        [self setValue:self.volumesTextField.text forLibrayVolumesSelectionMode:LibraryVolumesSelectionModeVolumeName];
        self.segmentedControl.selectedSegmentIndex = 0;
    }
}

- (NSString *)value {
    NSString *result;
    if (self.volumesTextField.text.length) {
        if ([self libraryVolumesSelectionModeForSelectedSegment] == LibraryVolumesSelectionModeVolumeName) {
            result = self.volumesTextField.text;
        } else {
            result = [NSString stringWithFormat:@"%@=%@", [self textForSelectedSegment], self.volumesTextField.text];
        }
    }
    return [Common stringWithOutSpaces:result];
}

- (LibraryVolumesSelectionMode)libraryVolumesSelectionModeForSelectedSegment {
    LibraryVolumesSelectionMode  result = LibraryVolumesSelectionModeNone;
    switch (self.segmentedControl.selectedSegmentIndex) {
        case 0: {
            result = (self.showVolumeSelection)
            ? LibraryVolumesSelectionModeVolumeName
            : LibraryVolumesSelectionModeVOLRange;
            break;
        }
        case 1: {
            result = (self.showVolumeSelection)
            ? LibraryVolumesSelectionModeVOLRange
            : LibraryVolumesSelectionModeVOLList;
            break;
        }
        case 2: {
            result = LibraryVolumesSelectionModeVOLList;
            break;
        }
        default:
            break;
    }
    return result;
}

- (NSString *)textForSelectedSegment {
    return [Common textForLibraryVolumesSelectionMode:[self libraryVolumesSelectionModeForSelectedSegment]];
}
    
- (void)clearValues {
    self.volume = nil;
    self.volRange = nil;
    self.volList = nil;
}

- (void)setValue:(NSString *)value forLibrayVolumesSelectionMode:(LibraryVolumesSelectionMode)libraryVolumesSelectionMode {
    [self clearValues];
    
    switch (libraryVolumesSelectionMode) {
        case LibraryVolumesSelectionModeVolumeName: {
            self.volume = value;
            break;
        }
        case LibraryVolumesSelectionModeVOLRange: {
            self.volRange = value;
            break;
        }
        case LibraryVolumesSelectionModeVOLList: {
            self.volList = value;
            break;
        }
        default:
            break;
    }
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    LibraryVolumesSelectionMode volumeSelectionMode = [self libraryVolumesSelectionModeForSelectedSegment];
    NSString *value = textField.text;
    // set value
    [self setValue:value forLibrayVolumesSelectionMode:volumeSelectionMode];

    if (self.delegate && [self.delegate conformsToProtocol:@protocol(VolRangeAndVolListViewDelegate) ]) {
       return [self.delegate VolRangeAndVolListView:self shouldReturnWithText:value];
    }
    
    return YES;
}

- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string {
    return YES;
    
    BOOL valid;

    if (string.length == 0) {
        valid = NO;
    } else {
        
// TODO : Regex for "string,string" and "string, string,..."
        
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
    
    // validation error display
    if (valid) {
        [textField showInputValidationVisualisationWithResult:valid];
    } else {
        [textField hideInputValidationVisualisation];
    }
    
    return YES;
}

- (IBAction)changeVolumesSelectionMode:(id)sender {
    LibraryVolumesSelectionMode volumeMode = [self libraryVolumesSelectionModeForSelectedSegment];
    
    NSString *value;
    
    switch (volumeMode) {
        case LibraryVolumesSelectionModeVolumeName: {
            value = self.volume;
            break;
        }
        case LibraryVolumesSelectionModeVOLRange: {
            value = self.volRange;
            break;
        }
        case LibraryVolumesSelectionModeVOLList: {
            value = self.volList;
            break;
        }
            
        default:
            break;
    }
    
    self.volumesTextField.text = value;
}

- (IBAction)showVolumesList:(id)sender {
    [self endEditing:YES];
    
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(VolRangeAndVolListViewDelegate) ]) {
        [self.delegate showLibraryVolumesControllerWithVolumesRepresentationMode:[self libraryVolumesSelectionModeForSelectedSegment] andSelectedLibraryVolumes:[self.volumesTextField.text componentsSeparatedByString:@","]];
    }
}

- (void)setVolumeSelectionModeDependendText {
    if (self.segmentedControl.numberOfSegments == 3) {
        self.volumesTextField.placeholder = [Common localizedStringWithLocalisationPrefix:@"VolRangeAndVolListView.volumesTextField.placeholder.1"];
        self.titleLabel.text = [Common localizedStringWithLocalisationPrefix:@"VolRangeAndVolListView.titleLabel.text.1"];
    } else {
        self.volumesTextField.placeholder = [Common localizedStringWithLocalisationPrefix:@"VolRangeAndVolListView.volumesTextField.placeholder.2"];
        self.titleLabel.text = [Common localizedStringWithLocalisationPrefix:@"VolRangeAndVolListView.titleLabel.text.2"];
    }
    self.infoTextView.text = [Common localizedStringWithLocalisationPrefix:@"VolRangeAndVolListView.infoTextView.text"];
}

- (void)tapOut:(NSNotification *)notification {
    UIGestureRecognizer *gestureRecognizer =  [[notification userInfo] objectForKey:kGlobalGestureRecognizer];
    CGPoint point = [gestureRecognizer locationInView:self];
    
    if (!CGRectContainsPoint(self.volumesTextField.frame, point)
        && !CGRectContainsPoint(self.segmentedControl.frame, point)
        && !CGRectContainsPoint(self.volumesListButton.frame, point)
        ) {
        if (self.volumesTextField.isEditing) {
            [self textFieldShouldReturn:self.volumesTextField];            
        }
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    // we need to know when taped outside
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(tapOut:) 
                                                 name:NOTIFICATION_GLOBAL_TAP
                                               object:self.window];
}

- (void)awakeFromNib {
    [super awakeFromNib];
    
    self.volumesTextField.delegate = self;
    self.volumesTextField.leftViewMode = UITextFieldViewModeAlways;
    self.volumesTextField.accessibilityLabel = @"volume list or volume range";
    
    // manual segment handling!!
    [self.segmentedControl removeAllSegments];
    
    [self.segmentedControl insertSegmentWithTitle:
     [Common textForLibraryVolumesSelectionMode:LibraryVolumesSelectionModeVOLRange] atIndex:0 animated:NO];
    [self.segmentedControl insertSegmentWithTitle:
     [Common textForLibraryVolumesSelectionMode:LibraryVolumesSelectionModeVOLList] atIndex:1 animated:NO];
    
    [self.segmentedControl setSelectedSegmentIndex:0];
    
    self.showVolumesListButton = NO;
    self.showVolumeSelection = NO;
    
   [self setVolumeSelectionModeDependendText];
 
    // set styles
    [[UTThemeManager sharedTheme]setImagesForNextButton:self.volumesListButton];
    
    self.titleLabel.font = [[UTThemeManager sharedTheme] boldFontOfSize: 17.0f];
    self.titleLabel.backgroundColor = [UIColor clearColor];
    self.titleLabel.textColor = [[UTThemeManager sharedTheme] tableSectionHeaderTextColor];
    
    self.infoTextView.textColor = [[UTThemeManager sharedTheme]textColorForVolRangeView];
    self.backgroundColor = [[UTThemeManager sharedTheme]backgroundColorForVolRangeView];
}

- (void)dealloc {
    self.titleLabel = nil;
    self.segmentedControl = nil;
    self.volumesTextField = nil;
    self.infoTextView = nil;
    self.volumesListButton = nil;
    self.delegate = nil;
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

@end
