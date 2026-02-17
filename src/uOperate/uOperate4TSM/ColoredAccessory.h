//
//  ColoredAccessory.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 08.10.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

//see: http://www.cocoanetics.com/2010/10/custom-colored-disclosure-indicators/

@interface ColoredAccessory : UIControl {
    UIColor *_accessoryColor;
	UIColor *_highlightedColor;
}

@property (nonatomic, retain) UIColor *accessoryColor;
@property (nonatomic, retain) UIColor *highlightedColor;

+ (ColoredAccessory *)accessoryWithColor:(UIColor *)color;

@end
