//
//  Popup.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 19.10.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface UTPopup : UIView

typedef void (^UTPopupAnimationBlock)(UTPopup * view);

@property (nonatomic, strong) UIView *backgroundView;
@property (nonatomic, copy) UTPopupAnimationBlock showAnimationBlock;
@property (nonatomic, copy) UTPopupAnimationBlock hideAnimationBlock;
@property (nonatomic, readonly) UIDeviceOrientation currentOrientation;

- (void) show;
- (void) showAnimated:(BOOL)animated;

- (void) hide;
- (void) hideAnimated:(BOOL)animated;

- (void)hideWindow;

@end
