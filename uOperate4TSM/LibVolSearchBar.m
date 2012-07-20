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
@synthesize statusButton;
@synthesize ownerButton;
@synthesize searchTextField;
@synthesize searchButton;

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
}

- (IBAction)showOwnerSelection:(id)sender {
}

- (IBAction)showStatusSelection:(id)sender {
}


- (void)layoutSubviews {
    [super layoutSubviews];
    // add searchbar icon
//    self.searchTextField.leftView

}

- (void)awakeFromNib {
    [super awakeFromNib];
}


- (void)dealloc {
    self.headlineLabel = nil;
    self.statusButton = nil;
    self.ownerButton = nil;
    self.searchTextField = nil;
    self.searchButton = nil;
}
@end
