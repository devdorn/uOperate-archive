//
//  Popup.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 19.10.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "UTPopup.h"
#import <QuartzCore/QuartzCore.h>

@interface UTPopup ()
@property(nonatomic, strong) UIWindow *window;
@property(nonatomic, getter = isStartOrientation) BOOL startOrientation;
@end

@implementation UTPopup

- (id)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        
        [[NSNotificationCenter defaultCenter] addObserver: self selector: @selector(deviceOrientationDidChange:) name: UIDeviceOrientationDidChangeNotification object: nil];
        [[UIDevice currentDevice] beginGeneratingDeviceOrientationNotifications];

        self.startOrientation = YES;
        
        self.showAnimationBlock = ^(UTPopup *view) {
            view.window.transform = CGAffineTransformMakeScale(0.5, 0.5);
            view.window.alpha = 0.0f;
            
            __block UIWindow *animationWindow = view.window;
            
            [UIView animateWithDuration:0.2f delay:0.0f options:UIViewAnimationCurveEaseInOut animations:^() {
                animationWindow.transform = CGAffineTransformMakeScale(1.0f, 1.0f);
                animationWindow.alpha = 1.0f;
            } completion:^(BOOL finished) {}];
        };
        
        self.hideAnimationBlock = ^(UTPopup *view) {
            __block UIWindow *animationWindow = view.window;
            
            [UIView animateWithDuration:0.3f delay:0.0f options:UIViewAnimationCurveEaseOut animations:^() {
                animationWindow.transform = CGAffineTransformMakeScale(0.5f, 0.5f);
                animationWindow.alpha = 0.0f;
            } completion:^(BOOL finished) {
                [view hideWindow];
            }];
        };
        
        self.backgroundView = [[UIView alloc]initWithFrame:self.frame];
        self.backgroundView.backgroundColor = [UIColor blackColor];
    }
    return self;
}

- (void)hideWindow {
    self.window.hidden = YES;
    self.window = nil;
}

- (void)show {
	[self showAnimated:YES];
}

- (void)showAnimated:(BOOL)animated {
    [self setNeedsLayout];
    
	self.window = [[UIWindow alloc] initWithFrame:[[UIScreen mainScreen] bounds]];

    self.window.windowLevel = UIWindowLevelAlert;
    self.window.backgroundColor = [UIColor clearColor];
	
	self.center = CGPointMake(CGRectGetMidX(self.window.bounds), CGRectGetMidY(self.window.bounds));
	
	[self.window addSubview:self];
	[self.window makeKeyAndVisible];
	
	if (animated) {
        if (self.showAnimationBlock) {
            self.showAnimationBlock(self);
        }
	}
}

- (void)hide {
	[self hideAnimated:YES];
}

- (void)hideAnimated:(BOOL)animated {
    self.window.backgroundColor = [UIColor clearColor];
    
	if (animated && self.hideAnimationBlock) {
        self.hideAnimationBlock(self);
    } else {
		self.window.hidden = YES;
		self.window = nil;
	}
}

- (void)setShadowForView:(UIView *)view {
    view.layer.shouldRasterize = YES;
    view.layer.masksToBounds = NO;
    view.layer.shadowColor = [UIColor blackColor].CGColor;
    view.layer.shadowOpacity = 0.8;
    view.layer.shadowRadius = 30;
}

- (void)setBackgroundView:(UIView *)view {
    _backgroundView = view;
    _backgroundView.autoresizingMask = UIViewAutoresizingFlexibleHeight | UIViewAutoresizingFlexibleWidth;
    
    // don't set shadow if already set
    if (_backgroundView.layer.shadowOpacity == 0) {
        [self setShadowForView:_backgroundView];
    }
    
    [self addSubview:_backgroundView];
    [self sendSubviewToBack:_backgroundView];
}

- (void)deviceOrientationDidChange:(NSNotification *)notification {
    [self setNeedsLayout];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    // Obtaining the current device orientation
    UIDeviceOrientation orientation = [[UIDevice currentDevice] orientation];
    
    if (orientation == UIDeviceOrientationUnknown
        || (orientation == UIDeviceOrientationFaceUp
        || orientation == UIDeviceOrientationFaceDown)) {
        // fallback
        orientation = [[UIApplication sharedApplication] statusBarOrientation];
    } else if (self.currentOrientation == orientation) {
        // Ignoring specific orientations
        return;
    }
        
    _currentOrientation = orientation;
    
    if (self.isStartOrientation) {
        [self rotateToInterfaceOrientation:self.currentOrientation];
        self.startOrientation = NO;
    } else {
        [UIView animateWithDuration:0.4f delay:0.0f options:UIViewAnimationCurveEaseInOut animations:^() {
            [self rotateToInterfaceOrientation:self.currentOrientation];
        } completion:nil];
    }
}

- (void)rotateToInterfaceOrientation:(UIInterfaceOrientation) interfaceOrientation  {
//        self.transform = CGAffineTransformIdentity;
    if (interfaceOrientation == UIInterfaceOrientationPortrait) {
        self.transform = CGAffineTransformMakeRotation([Common degreesToRadians:0]);
    } else if (interfaceOrientation == UIInterfaceOrientationLandscapeLeft){
        self.transform = CGAffineTransformMakeRotation([Common degreesToRadians:-90]);
    } else if (interfaceOrientation == UIInterfaceOrientationPortraitUpsideDown){
        self.transform = CGAffineTransformMakeRotation([Common degreesToRadians:180]);
    } else if (interfaceOrientation == UIInterfaceOrientationLandscapeRight){
        self.transform = CGAffineTransformMakeRotation([Common degreesToRadians:90]);
    }
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter]removeObserver:self];
    [[UIDevice currentDevice] endGeneratingDeviceOrientationNotifications];
}

@end
