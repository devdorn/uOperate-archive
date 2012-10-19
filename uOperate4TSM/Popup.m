//
//  Popup.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 19.10.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "Popup.h"
#import <QuartzCore/QuartzCore.h>

@interface Popup ()
@property(nonatomic, strong) UIWindow *window;
@property(nonatomic) UIDeviceOrientation currentOrientation;
@property(nonatomic, getter = isStartOrientation) BOOL startOrientation;
@end

@implementation Popup

- (id)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        
        [[UIDevice currentDevice] beginGeneratingDeviceOrientationNotifications];
        [[NSNotificationCenter defaultCenter] addObserver: self selector: @selector(deviceOrientationDidChange:) name: UIDeviceOrientationDidChangeNotification object: nil];

        self.startOrientation = YES;

        // Shadow
        // see: http://stackoverflow.com/questions/10044227/custom-uipopoverbackgroundview-no-drop-shadow
        
        self.layer.shouldRasterize = YES;
        
        self.layer.cornerRadius = 5.0f;
        self.layer.masksToBounds = NO;
        self.layer.shadowColor = [UIColor whiteColor].CGColor;
        self.layer.shadowOpacity = 0.3;
        self.layer.shadowRadius = 60;
        self.layer.shadowOffset = CGSizeMake(-10.0f, 10.0f);
        
        [self setNeedsLayout];
        
    }
    return self;
}

- (void) show {
	[self showAnimated:YES];
}


- (void)showAnimated:(BOOL)animated {
	self.window = [[UIWindow alloc] initWithFrame:[[UIScreen mainScreen] bounds]];

    self.window.windowLevel = UIWindowLevelAlert;
    self.window.backgroundColor = [UIColor clearColor];
	
	self.center = CGPointMake(CGRectGetMidX(self.window.bounds), CGRectGetMidY(self.window.bounds));
	
	[self.window addSubview:self];
	[self.window makeKeyAndVisible];
	
	if (animated) {
		self.window.transform = CGAffineTransformMakeScale(0.5, 0.5);
		self.window.alpha = 0.0f;
		
		__block UIWindow *animationWindow = self.window;
		
		[UIView animateWithDuration:0.3f delay:0.0f options:UIViewAnimationCurveEaseIn animations:^() {
			animationWindow.transform = CGAffineTransformMakeScale(1.0f, 1.0f);
			animationWindow.alpha = 1.0f;
		} completion:nil];
	}
}

- (void)hide {
	[self hideAnimated:YES];
}

- (void)hideAnimated:(BOOL)animated {
    self.window.backgroundColor = [UIColor clearColor];
    
	if (animated) {
		__block UIWindow *animationWindow = self.window;
		
		[UIView animateWithDuration:0.3f delay:0.0f options:UIViewAnimationCurveEaseOut animations:^() {
			animationWindow.transform = CGAffineTransformMakeScale(0.5f, 0.5f);
			animationWindow.alpha = 0.0f;
		} completion:^(BOOL finished) {
            self.window.hidden = YES;
            self.window = nil;
        }];
	} else {
		self.window.hidden = YES;
		self.window = nil;
	}
}

- (void)setBackgroundView:(UIView *)view {
    _backgroundView = view;
    _backgroundView.frame = self.frame;
    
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
    
    // Ignoring specific orientations
    if (orientation == UIDeviceOrientationFaceUp || orientation == UIDeviceOrientationFaceDown || orientation == UIDeviceOrientationUnknown || self.currentOrientation == orientation) {
        return;
    }

    // Responding only to changes in landscape or portrait
    self.currentOrientation = orientation;
    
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
    [[UIDevice currentDevice] endGeneratingDeviceOrientationNotifications];
    [[NSNotificationCenter defaultCenter]removeObserver:self];
}

@end
