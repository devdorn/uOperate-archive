//
//  Popup.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 19.10.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface UTPopup : UIView

@property (nonatomic, strong) UIView *backgroundView;

- (void) show;
- (void) showAnimated:(BOOL)animated;

- (void) hide;
- (void) hideAnimated:(BOOL)animated;

@end
