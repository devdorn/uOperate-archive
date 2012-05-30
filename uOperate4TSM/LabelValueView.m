//
//  LabelValueView.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "LabelValueView.h"
#import "KeyValue.h"

@implementation LabelValueView

- (id)initWithLabelAndValueCollection:(NSArray *)labelAndValues andFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    
    if (self) {
        CGFloat horizontalSpace = 10.0;
        CGFloat verticalSpace = 5.0;

        CGFloat currentX = kRightMargin;
        CGFloat currentY = kTopMargin;
        
        CGFloat maxWidth = 0.0;

        for (KeyValue *kv in labelAndValues) {
            
            UILabel *textLabel = [[UILabel alloc] initWithFrame:CGRectMake(currentX, currentY, 0, 0)];
            [textLabel setText: [[kv key] stringByAppendingString:@": "]];
            [textLabel setFont:[UIFont boldSystemFontOfSize:12.0]];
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
            [valueLabel setText:[Helper converToString:[kv value]]];
            [valueLabel setAdjustsFontSizeToFitWidth:NO];
            [valueLabel setFont:[UIFont systemFontOfSize:12.0]];
            [valueLabel sizeToFit];

//            NSLog(@"*******%@********", valueLabel.text);
//            NSLog(@"self.frame.size.width: %f", self.frame.size.width);
//            NSLog(@"frame.size.width: %f", frame.size.width);
//            NSLog(@"currentX: %f", currentX);
//            NSLog(@"valueLabel.frame.size.width: %f", valueLabel.frame.size.width);
//            NSLog(@"valueLabel.frame.size.height: %f", valueLabel.frame.size.height);
//            NSLog(@"*****************");

            // if the current size of the label don't fit in the free space: shrink the lable width 
            // and do linebreaks
            if ((currentX + valueLabel.frame.size.width >= self.frame.size.width)) {
                 CGFloat freeSpace = self.frame.size.width - currentX - kRightMargin;
                [self shrinkAndRepositionLabel:valueLabel fromX:currentX toWidth:freeSpace];
            }
            
            [self addSubview:valueLabel];

            // reset
            currentX = kLeftMargin;
            // going down
            currentY += valueLabel.frame.size.height + verticalSpace; 
        }
        
        // align value labels
        CGFloat newX = maxWidth + kLeftMargin + horizontalSpace;
        [self leftAlignValueLabelsFromStart:newX ignoreXPosition:kLeftMargin];
        
//      NSLog(@"")  self.frame.size
    }
    
    return self;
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
                    CGFloat freeSpace = self.frame.size.width - start - kRightMargin;
                    [self shrinkAndRepositionLabel:label fromX:start toWidth:freeSpace];
                    horizontalAdjustment += label.frame.size.height - oldHeight;
                }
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
    
    CGFloat defaultLabelHeight = label.frame.size.height;
    
    while (shrinkTimes > 0) {
        [label setNumberOfLines:[label numberOfLines] + 1];
        label.frame = CGRectMake(label.frame.origin.x, 
                                 label.frame.origin.y, 
                                 label.frame.size.width, 
                                 label.frame.size.height + defaultLabelHeight);
        
//        NSLog(@"Shorten valueLabel.frame.size.width: %f", label.frame.size.width);
//        NSLog(@"Shorten valueLabel.frame.size.height: %f", label.frame.size.height);
//        NSLog(@"valueLabel.numberOfLines: %d", label.numberOfLines);
        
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
