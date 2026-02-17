//
//  LabelValueView.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "LabelValueView.h"
#import "KeyLabelValue.h"

#define Label_Height 15

@implementation LabelValueView

- (id)initWithLabelAndValueCollection:(NSArray *)labelAndValues andFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    
    if (self) {
        [self setBackgroundColor:[[UTThemeManager sharedTheme]backgroundColorForInformationView]];
        
        if (!labelAndValues) {
            return self;
        }
        
        CGFloat horizontalSpace = 10.0;
        CGFloat verticalSpace = 5.0;

        CGFloat currentX = DEFAULT_MARGIN_RIGHT;
        CGFloat currentY = DEFAULT_MARGIN_TOP;
        
        CGFloat maxWidth = 0.0;

        for (KeyLabelValue *lv in labelAndValues) {
            UILabel *textLabel = [[UILabel alloc] initWithFrame:CGRectMake(currentX, currentY, 0, 0)];
            [textLabel setText: [[lv label] stringByAppendingString:@": "]];
            [textLabel setFont:[[UTThemeManager sharedTheme]boldFontOfSize:12.0f]];
            [textLabel setTextColor:[[UTThemeManager sharedTheme]textColorForInformationView]];
            [textLabel setBackgroundColor:[UIColor clearColor]];
            [textLabel setAdjustsFontSizeToFitWidth:NO];
            [textLabel sizeToFit];
            CGSize textLabelSize = textLabel.frame.size;
            [self addSubview:textLabel];
            // save max width for later repositioning of valueLabel
            if (maxWidth < textLabelSize.width) {
                maxWidth = textLabelSize.width;
            }
            currentX += textLabelSize.width + horizontalSpace;
            
            UILabel *valueLabel = [[UILabel alloc] initWithFrame:CGRectMake(currentX, currentY, 0, 0)];
            if (lv.value && ![lv.value isEqual:@""]) {
                [valueLabel setText:[Common convertToString:[lv value]]];
            } else {
                // o.k., we need a litle space to get the correct formatting, if no value is given!
                [valueLabel setText:@" "];
            }
            [valueLabel setFont:[[UTThemeManager sharedTheme]fontOfSize:12.0f]];
            [valueLabel setTextColor:[[UTThemeManager sharedTheme]textColorForInformationView]];
            [valueLabel setBackgroundColor:[UIColor clearColor]];
            [valueLabel setAdjustsFontSizeToFitWidth:NO];
            [valueLabel sizeToFit];

            // if the current size of the label don't fit in the free space: shrink the lable width 
            // and do linebreaks
            if ((currentX + valueLabel.frame.size.width + DEFAULT_MARGIN_RIGHT >= self.frame.size.width)) {
                CGFloat freeSpace = self.frame.size.width - currentX - DEFAULT_MARGIN_RIGHT;
                [self shrinkAndRepositionLabel:valueLabel fromX:currentX toWidth:freeSpace];
            }
            
            [self addSubview:valueLabel];

            // reset
            currentX = DEFAULT_MARGIN_LEFT;
            // going down
            currentY += valueLabel.frame.size.height + verticalSpace; 
        }
        
        // align value labels
        CGFloat newX = maxWidth + DEFAULT_MARGIN_LEFT + horizontalSpace;
        [self leftAlignValueLabelsFromStart:newX ignoreXPosition:DEFAULT_MARGIN_LEFT];
    }
    return self;
}

- (CGSize)contentSize {
    return CGSizeMake(_bottomRightCorner.x, _bottomRightCorner.y);
}

- (void)leftAlignValueLabelsFromStart:(CGFloat)start ignoreXPosition:(CGFloat)ignorePosition{
    // no we have to adjust the value labels again to left align 
    CGFloat horizontalAdjustment = 0.0;
    
    for(UIView *view in self.subviews) {
        if([view isKindOfClass:[UILabel class]]) {
            UILabel *label = (UILabel *)view;
//            XLog(@"*******%@********", label.text);
//            XLog(@"%f == %f",label.frame.origin.x, ignorePosition);
//            
            if (horizontalAdjustment > 0) {
                [label setFrame:CGRectMake(label.frame.origin.x, 
                                          label.frame.origin.y + horizontalAdjustment, 
                                          label.frame.size.width, 
                                          label.frame.size.height)];
            }
            
            // only labels that don't start at the left startpoint
            if (label.frame.origin.x != ignorePosition) {
                // new position
                [label setFrame:CGRectMake(start, label.frame.origin.y, label.frame.size.width, label.frame.size.height)];
                // does it fit?
                if ((start + label.frame.size.width >= self.frame.size.width)) {
                    CGFloat oldHeight = label.frame.size.height;
                    CGFloat freeSpace = self.frame.size.width - start - DEFAULT_MARGIN_RIGHT;
                    [self shrinkAndRepositionLabel:label fromX:start toWidth:freeSpace];
                    horizontalAdjustment += label.frame.size.height - oldHeight;
                }
                
//                XLog(@"LastObject is last on screen: %@", ([[self subviews] lastObject] == label) ? @"YES": @"NO");
                _bottomRightCorner = CGPointMake(label.frame.size.width + label.frame.origin.x, 
                                                 label.frame.size.height +
                                                 label.frame.origin.y);
            }
        } 
    }
}

- (void)shrinkAndRepositionLabel:(UILabel *)label fromX:(CGFloat)currentX toWidth:(CGFloat)availableSpace{
    int shrinkTimes = floorf(label.frame.size.width / availableSpace);
    if (shrinkTimes <= 0) {
        return;
    }
    
    label.frame = CGRectMake(label.frame.origin.x, 
                             label.frame.origin.y, 
                             label.frame.size.width - (currentX + label.frame.size.width - self.frame.size.width) - 10.0, 
                             label.frame.size.height);
    [label setLineBreakMode: UILineBreakModeWordWrap];
    
    while (shrinkTimes > 0) {
        [label setNumberOfLines:[label numberOfLines] + 1];
        label.frame = CGRectMake(label.frame.origin.x, 
                                 label.frame.origin.y, 
                                 label.frame.size.width, 
                                 label.frame.size.height + Label_Height);
        shrinkTimes--;
    }
    
}

- (id)initWithFrame:(CGRect)frame {
    @throw [NSException exceptionWithName:@"Wrong initialize" 
                                   reason:@"Use initWithLabelAndValueCollection:" 
                                 userInfo:nil];
}


@end
