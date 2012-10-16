//
//  PopoverBackgroundView.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 11.09.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "PopoverBackgroundView.h"
#import <QuartzCore/QuartzCore.h>

#define CONTENT_INSET 10.0f
#define CAP_INSET 24.0f
#define ARROW_BASE 26.0f
#define ARROW_HEIGHT 21.0f

@implementation PopoverBackgroundView

-(id)initWithFrame:(CGRect)frame{
    if (self = [super initWithFrame:frame]) {
        _borderImageView = [[UIImageView alloc] initWithImage:[[UIImage imageNamed:@"popover_border"] resizableImageWithCapInsets:UIEdgeInsetsMake(CAP_INSET,CAP_INSET,CAP_INSET,CAP_INSET)]];

        _arrowView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"popover_arrow"]];

        [self addSubview:_borderImageView];
        [self addSubview:_arrowView];
        
        // Shadow
        // see: http://stackoverflow.com/questions/10044227/custom-uipopoverbackgroundview-no-drop-shadow
        
        _borderImageView.layer.shouldRasterize = YES;
        
        _borderImageView.layer.cornerRadius = 5.0f;
        _borderImageView.layer.masksToBounds = NO;
        _borderImageView.layer.shadowColor = [UIColor blackColor].CGColor;
        _borderImageView.layer.shadowOpacity = 0.6;
        _borderImageView.layer.shadowRadius = 30;
        _borderImageView.layer.shadowOffset = CGSizeMake(-10.0f, 10.0f);

    }
    return self;
}

- (CGFloat)arrowOffset {
    return _arrowOffset;
}

- (void)setArrowOffset:(CGFloat)arrowOffset {
    _arrowOffset = arrowOffset;
}

- (UIPopoverArrowDirection)arrowDirection {
    return _arrowDirection;
}

- (void)setArrowDirection:(UIPopoverArrowDirection)arrowDirection {
    _arrowDirection = arrowDirection;
}

+ (UIEdgeInsets)contentViewInsets{
    return UIEdgeInsetsMake(CONTENT_INSET, CONTENT_INSET, CONTENT_INSET, CONTENT_INSET);
}

+ (CGFloat)arrowHeight{
    return ARROW_HEIGHT;
}

+ (CGFloat)arrowBase{
    return ARROW_BASE;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat _height = self.frame.size.height;
    CGFloat _width = self.frame.size.width;
    CGFloat _left = 0.0;
    CGFloat _top = 0.0;
    CGFloat _coordinate = 0.0;
    CGAffineTransform _rotation = CGAffineTransformIdentity;
    BOOL noRetina = (self.layer.contentsScale == 1.0);
    // don't ask. At this point we have an image wich otherwise will not work on non-retina
    CGFloat _border = (noRetina) ? 3.8f : 3.0f;

    switch (self.arrowDirection) {
        case UIPopoverArrowDirectionUp:
            _top += ARROW_HEIGHT;
            _height -= ARROW_HEIGHT;
            _coordinate = ((self.frame.size.width / 2) + self.arrowOffset) - (ARROW_BASE/2);
            _arrowView.frame = CGRectMake(_coordinate, _border, ARROW_BASE, ARROW_HEIGHT);
            break;
            
        case UIPopoverArrowDirectionDown:
            _height -= ARROW_HEIGHT;
            _coordinate = ((self.frame.size.width / 2) + self.arrowOffset) - (ARROW_BASE/2);
            _arrowView.frame = CGRectMake(_coordinate, _height - _border, ARROW_BASE, ARROW_HEIGHT);
            _rotation = CGAffineTransformMakeRotation( M_PI );
            break;
            
        case UIPopoverArrowDirectionLeft:
            _left += ARROW_HEIGHT;
            _width -= ARROW_HEIGHT;
            _coordinate = ((self.frame.size.height / 2) + self.arrowOffset) - (ARROW_HEIGHT/2);
            // don't ask about the 1.0 here. It's the best looking version on iPad...
            _arrowView.frame = CGRectMake(1.0, _coordinate, ARROW_BASE, ARROW_HEIGHT);
            _rotation = CGAffineTransformMakeRotation( -M_PI_2 );
            break;
            
        case UIPopoverArrowDirectionRight:
            _width -= ARROW_HEIGHT;
            _coordinate = ((self.frame.size.height / 2) + self.arrowOffset)- (ARROW_HEIGHT/2);
            _arrowView.frame = CGRectMake(_width - (2 * _border), _coordinate, ARROW_BASE, ARROW_HEIGHT);
            _rotation = CGAffineTransformMakeRotation( M_PI_2 );
            break;
            
        default:
            break;
    }

    _borderImageView.frame = CGRectMake(_left, _top, _width, _height);
    [_arrowView setTransform:_rotation];
}

@end
