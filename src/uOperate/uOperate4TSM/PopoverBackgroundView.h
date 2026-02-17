//
//  PopoverBackgroundView.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 11.09.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface PopoverBackgroundView : UIPopoverBackgroundView {
    UIImageView *_borderImageView;
    UIImageView *_arrowView;
    CGFloat _arrowOffset;
    UIPopoverArrowDirection _arrowDirection;
}

+ (UIEdgeInsets)contentViewInsets;

@end
