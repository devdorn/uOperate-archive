//
//  LibVolSearchBar.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 20.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

#define libVolSearachBarHeight 75.0f

@class LibVolSearchBar;

@protocol LibVolSearchBarDelegate <NSObject>

@optional
- (void)libVolSearchBar:(LibVolSearchBar *)libvolSearchBar searchButtonClicked:(id)sender;
- (void)libVolSearchBar:(LibVolSearchBar *)libvolSearchBar serverSelectionButtonClicked:(id)sender;
- (void)libVolSearchBar:(LibVolSearchBar *)libvolSearchBar statusSelectionButtonClicked:(id)sender;
- (void)libVolSearchBar:(LibVolSearchBar *)libvolSearchBar volumeSearchFieldDidEndEditing:(UITextField *)textField;
@end

@interface LibVolSearchBar : UIView <UITextFieldDelegate>
@property (weak, nonatomic) IBOutlet UILabel *headlineLabel;
@property (weak, nonatomic) IBOutlet UIButton *statusSelectButton;
@property (weak, nonatomic) IBOutlet UIButton *serverSelectButton;
@property (weak, nonatomic) IBOutlet UITextField *searchTextField;
@property (weak, nonatomic) IBOutlet UIButton *searchButton;

@property (nonatomic, weak) id <LibVolSearchBarDelegate>delegate;

- (IBAction)search:(id)sender;
- (IBAction)showServerSelection:(id)sender;
- (IBAction)showStatusSelection:(id)sender;

@end
