//
//  roundedRectView.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 25.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "RoundedRectView.h"
#import <QuartzCore/QuartzCore.h>

@implementation RoundedRectView

- (id)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        // Initialization code
    }
    return self;
}

- (void)drawRect:(CGRect)rect {
    self.clipsToBounds = YES;
    
    self.layer.cornerRadius = 10;

    self.layer.borderColor = [UIColor blackColor].CGColor;
    self.layer.borderWidth = 0.2;
}

@end
