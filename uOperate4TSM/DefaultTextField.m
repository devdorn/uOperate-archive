//
//  DefaultTextField.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 16.10.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "DefaultTextField.h"

@implementation DefaultTextField

- (id)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        // Initialization code
    }
    return self;
}

// we need to set insets, because iOS does them only
// with border style UITextBorderStyleBezel and UITextBorderStyleRoundedRect
- (CGRect)textRectForBounds:(CGRect)bounds{
    CGRect result = [super textRectForBounds:bounds];
    if (self.borderStyle == UITextBorderStyleNone
        || self.borderStyle == UITextBorderStyleLine) {
       result = CGRectInset([super textRectForBounds:bounds], 5.0f, 0.0f);
    }
    return result;
}

- (CGRect)editingRectForBounds:(CGRect)bounds{
    CGRect result = [super editingRectForBounds:bounds];
    if (self.borderStyle == UITextBorderStyleNone
        || self.borderStyle == UITextBorderStyleLine) {
        result = CGRectInset([super editingRectForBounds:bounds], 5.0f, 0.0f);
    }
    return result;
}


/*
// Only override drawRect: if you perform custom drawing.
// An empty implementation adversely affects performance during animation.
- (void)drawRect:(CGRect)rect
{
    // Drawing code
}
*/

@end
