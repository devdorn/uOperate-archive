//
//  LabelValueView.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface LabelValueView : UIView
{
    CGPoint _bottomRightCorner;
}

- (id)initWithLabelAndValueCollection:(NSArray *)labelAndValues andFrame:(CGRect)frame;
- (CGPoint)bottomRightCorner;
@end
