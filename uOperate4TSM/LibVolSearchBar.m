//
//  LibVolSearchBar.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 20.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "LibVolSearchBar.h"

@implementation LibVolSearchBar
@synthesize headlineLabel;
@synthesize statusSelectButton;
@synthesize serverSelectButton;
@synthesize searchTextField;
@synthesize searchButton;
@synthesize delegate = _delegate;

- (id)initWithFrame:(CGRect)frame {
    // manual nib loading
    NSArray *arrayOfViews = [[NSBundle mainBundle] loadNibNamed:@"LibVolSearchBar"
                                                          owner:nil
                                                        options:nil];
    if ([arrayOfViews count] < 1){
        return nil;
    }
    
    LibVolSearchBar *newView = [arrayOfViews objectAtIndex:0];
    [newView setFrame:frame];
    
    self = newView;
    return self;
}

- (IBAction)search:(id)sender {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(LibVolSearchBarDelegate)]) {
        [self endEditing:YES];
        [self.delegate libVolSearchBar:self searchButtonClicked:sender];
    }
}

- (IBAction)showStatusSelection:(id)sender {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(LibVolSearchBarDelegate)]) {
        [self.delegate libVolSearchBar:self statusSelectionButtonClicked:sender];
    }
}

- (IBAction)showServerSelection:(id)sender {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(LibVolSearchBarDelegate)]) {
        [self.delegate libVolSearchBar:self serverSelectionButtonClicked:sender];
    }
}

#pragma mark - UITextFieldDelegate

- (void)textFieldDidEndEditing:(UITextField *)textField {
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(LibVolSearchBarDelegate)]) {
        [self.delegate libVolSearchBar:self volumeSearchFieldDidEndEditing:textField];
    }
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    [self search:self.searchButton];
    return YES;
}

#pragma mark - 

- (void)layoutSubviews {
    [super layoutSubviews];
    // TBD: add searchbar icon ?
    self.searchTextField.delegate = self;
}

- (void)awakeFromNib {
    [super awakeFromNib];
}

- (void)dealloc {
    self.headlineLabel = nil;
    self.statusSelectButton = nil;
    self.serverSelectButton = nil;
    self.searchTextField = nil;
    self.searchButton = nil;
    self.delegate = nil;
}
@end
