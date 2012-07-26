//
//  VolRangeAndVolListView.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 06.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "RoundedRectView.h"

#define volRangeAndVolListViewHeight 187.0f

#define kVolume @"Volume"
#define kVOLRange @"VOLRange"
#define kVOLList @"VOLList"

@class VolRangeAndVolListView;

@protocol VolRangeAndVolListViewDelegate <NSObject>
- (BOOL)VolRangeAndVolListView:(VolRangeAndVolListView *)volRangeAndVolListView shouldReturnWithText:(NSString *)text;
- (void)showLibraryVolumesControllerWithVolumesRepresentationMode:(LibraryVolumesSelectionMode)libraryVolumesSelectionMode  andSelectedLibraryVolumes:(NSArray *)selectedItems;
@end

@interface VolRangeAndVolListView : RoundedRectView <UITextFieldDelegate> 

@property (weak, nonatomic) IBOutlet UILabel *titleLabel;
@property (weak, nonatomic) IBOutlet UISegmentedControl *segmentedControl;
@property (weak, nonatomic) IBOutlet UITextField *volumesTextField;
@property (weak, nonatomic) IBOutlet UITextView *infoTextView;
@property (weak, nonatomic) IBOutlet UIButton *volumesListButton;
@property (nonatomic) BOOL showVolumeSelection;
@property (nonatomic) BOOL showVolumesListButton;
@property (nonatomic, copy) NSString *value;
@property (nonatomic, copy) NSString *volume;
@property (nonatomic, copy) NSString *volRange;
@property (nonatomic, copy) NSString *volList;
@property (nonatomic, weak) id <VolRangeAndVolListViewDelegate> delegate;
@property (nonatomic, getter = isEnabled) BOOL enabled;


- (IBAction)changeVolumesRepresentationMode:(id)sender;
- (IBAction)showVolumesList:(id)sender;



@end