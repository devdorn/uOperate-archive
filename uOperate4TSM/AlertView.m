//
//  AlertView.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 19.10.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "AlertView.h"
#import "DefaultButton.h"
#import "UIView+Size.h"

@implementation AlertView

- (id)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        // Initialization code
        self.backgroundView = [[UTThemeManager sharedTheme] alertBackgroundImageView];
        UILabel *label = [[UILabel alloc] initWithFrame:CGRectMake(10.0, 10.0, 100.0, 40.0)];
        label.text = @"Test, Test, Test, Test, Test";
        [self addSubview:label];
        
        DefaultButton *cancelButton = [[DefaultButton alloc] initWithFrame:CGRectMake(10.0, (self.height - 10.0) - 32.0, 100.0, 32.0)];
        [[UTThemeManager sharedTheme]setColorsForButtonStates:cancelButton];
        [cancelButton setTitle:@"cancel" forState:UIControlStateNormal];
        [cancelButton addTarget:self action:@selector(cancel:) forControlEvents:UIControlEventTouchUpInside];
        
        [self addSubview:cancelButton];
    }
    return self;
}

- (void)cancel:(id)sender {
    [self hide];
}

@end
