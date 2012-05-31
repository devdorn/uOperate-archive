//
//  LabelValueView.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "LabelValueView.h"
#import "LabelValue.h"

#define Label_Height 15

@implementation LabelValueView

- (id)initWithLabelAndValueCollection:(NSArray *)labelAndValues andFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    
    if (self) {
        [self setBackgroundColor:[UIColor whiteColor]];

        CGFloat horizontalSpace = 10.0;
        CGFloat verticalSpace = 5.0;

        CGFloat currentX = DEFAULT_MARGIN_RIGHT;
        CGFloat currentY = DEFAULT_MARGIN_TOP;
        
        CGFloat maxWidth = 0.0;

        for (LabelValue *lv in labelAndValues) {
            UILabel *textLabel = [[UILabel alloc] initWithFrame:CGRectMake(currentX, currentY, 0, 0)];
            [textLabel setText: [[lv label] stringByAppendingString:@": "]];
            [textLabel setFont:[UIFont boldSystemFontOfSize:12.0]];
            [textLabel setTextColor:[UIColor blackColor]];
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
            [valueLabel setText:[Helper converToString:[lv value]]];
            [valueLabel setFont:[UIFont systemFontOfSize:12.0]];
            [textLabel setTextColor:[UIColor blackColor]];
            [valueLabel setBackgroundColor:[UIColor clearColor]];
            [valueLabel setAdjustsFontSizeToFitWidth:NO];
            [valueLabel sizeToFit];

            // if the current size of the label don't fit in the free space: shrink the lable width 
            // and do linebreaks
            if ((currentX + valueLabel.frame.size.width >= self.frame.size.width)) {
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

        // DUMMY, to unsave! Only Test!!
//        UILabel *lastLabel = [[self subviews] lastObject];
//        _bottomRightCorner = CGPointMake(lastLabel.frame.size.width + lastLabel.frame.origin.x, 
//                                         lastLabel.frame.size.height +
//                                         lastLabel.frame.origin.y);

        
        // adjust the size
//        if (self.frame.size.height < _bottomRightCorner.y + kBottomMargin) {
//            [self setFrame:CGRectMake(self.frame.origin.x, 
//                                      self.frame.origin.y, 
//                                      self.frame.size.width, _bottomRightCorner.y + kBottomMargin)];
//        }
    }
    
    return self;
}

- (CGPoint)bottomRightCorner {
    return _bottomRightCorner;
}

- (void)leftAlignValueLabelsFromStart:(CGFloat)start ignoreXPosition:(CGFloat)ignorePosition{
    // no we have to adjust the value labels again to left align 
    CGFloat horizontalAdjustment = 0.0;
    
    for(UIView *view in self.subviews)
    {
        if([view isKindOfClass:[UILabel class]])
        {
            UILabel *label = (UILabel *)view;
            NSLog(@"*******%@********", label.text);
            NSLog(@"%f == %f",label.frame.origin.x, ignorePosition);
            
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
                
//                NSLog(@"LastObject is last on screen: %@", ([[self subviews] lastObject] == label) ? @"YES": @"NO");
                _bottomRightCorner = CGPointMake(label.frame.size.width + label.frame.origin.x, 
                                                 label.frame.size.height +
                                                 label.frame.origin.y);
            }
        } 
    }
}

- (void)shrinkAndRepositionLabel:(UILabel *)label fromX:(CGFloat)currentX toWidth:(CGFloat)availableSpace{

    int shrinkTimes = floorf(label.frame.size.width / availableSpace);
    NSLog(@"shrinkTimes of %@: %d", label.text, shrinkTimes);
    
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

- (id)initWithFrame:(CGRect)frame
{
    @throw [NSException exceptionWithName:@"Wrong initialize" 
                                   reason:@"Use initWithLabelAndValueCollection:" 
                                 userInfo:nil];
}


@end
