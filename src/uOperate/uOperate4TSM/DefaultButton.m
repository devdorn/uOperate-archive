//
//  defaultButton.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 15.10.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "DefaultButton.h"
#define MinButtonSize CGSizeMake(44.0f,44.0f)

@implementation DefaultButton

- (id)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        // Initialization code
    }
    return self;
}

/*
// Only override drawRect: if you perform custom drawing.
// An empty implementation adversely affects performance during animation.
- (void)drawRect:(CGRect)rect
{
    // Drawing code
}
*/

// this makes sure, that small buttons are still touchable by setting
// the touchable area to 44pt each side.
- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event {
    CGFloat widthDelta = MinButtonSize.width - self.bounds.size.width;
    CGFloat heightDelta = MinButtonSize.height - self.bounds.size.height;
    
    CGRect bounds;

    bounds = CGRectInset(self.bounds,
                         (self.frame.size.width >= MinButtonSize.width)?:
                         -0.5 * widthDelta,
                         (self.frame.size.height >= MinButtonSize.height)?:
                         -0.5 * heightDelta);
    
    return CGRectContainsPoint(bounds, point);
}

@end
