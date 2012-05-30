//
//  LabelValueView.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 29.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "LabelValueView.h"

@implementation LabelValueView

- (id)initWithLabelAndValueCollection:(NSDictionary *)labelAndValues andFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    
    if (self) {
        CGFloat horizontalSpace = 50.0;
        CGFloat verticalSpace = 5.0;

        CGFloat currentX = 10.0;
        CGFloat currentY = 10.0;
        
        CGFloat maxWidth = 0.0;

        for (NSString *label in labelAndValues) {
            
            UILabel *textLabel = [[UILabel alloc] initWithFrame:CGRectMake(currentX, currentY, 0, 0)];
            [textLabel setText: [label stringByAppendingString:@": "]];
            [textLabel setFont:[UIFont boldSystemFontOfSize:12.0]];
            [textLabel sizeToFit];
            CGSize textLabelSize = textLabel.frame.size;
            [self addSubview:textLabel];
            // save max width for later repositioning of valueLabel
            if (maxWidth < textLabelSize.width) {
                maxWidth = textLabelSize.width;
            }
            currentX += textLabelSize.width + horizontalSpace;
            
            UILabel *valueLabel = [[UILabel alloc] initWithFrame:CGRectMake(currentX, currentY, 0, 0)];
            [valueLabel setText:[labelAndValues objectForKey:label]];
            [valueLabel setFont:[UIFont systemFontOfSize:12.0]];
            [valueLabel sizeToFit];

            NSLog(@"*******%@********", valueLabel.text);
            NSLog(@"self.frame.size.width: %f", self.frame.size.width);
            NSLog(@"frame.size.width: %f", frame.size.width);
            NSLog(@"currentX: %f", currentX);
            NSLog(@"valueLabel.frame.size.width: %f", valueLabel.frame.size.width);
            NSLog(@"valueLabel.frame.size.height: %f", valueLabel.frame.size.height);
            NSLog(@"*****************");

            // if the current size of the label don't fit in the free space: shrink the lable width 
            // and do linebreaks
            if ((currentX + valueLabel.frame.size.width >= self.frame.size.width)) {
                 CGFloat freeSpace = self.frame.size.width - currentX - 10.0;
                [self shrinkAndRepositionLabel:valueLabel fromX:currentX toWidth:freeSpace];
            }
            
            [self addSubview:valueLabel];

            // reset
            currentX = 10.0;
            // going down
            currentY += valueLabel.frame.size.height + verticalSpace; 
        }
        
        // new x, based on the widest textLabel
        CGFloat newX = maxWidth + horizontalSpace;

        // no we have to adjust the value labels again to left align 
        for(UIView *view in self.subviews)
        {
            if([view isKindOfClass:[UILabel class]])
            {
                UILabel *label = (UILabel *)view;
//                NSLog(@"*******%@********", label.text);
//                NSLog(@"%f == %f",label.frame.origin.x, currentX);

                // only labels that don't start at the left startpoint
                if (label.frame.origin.x != currentX) {

                    // new position
                    [view setFrame:CGRectMake(newX, view.frame.origin.y, view.frame.size.width, view.frame.size.height)];
                    // does it fit?
                    if ((newX + label.frame.size.width >= self.frame.size.width)) {
                        CGFloat freeSpace = self.frame.size.width - newX - 10.0;
                        [self shrinkAndRepositionLabel:label fromX:newX toWidth:freeSpace];
                    }
                }
            } 
        }
    }
    
    return self;
}

- (void)shrinkAndRepositionLabel:(UILabel *)label fromX:(CGFloat)currentX toWidth:(CGFloat)availableSpace{

    int shrinkTimes = floorf(label.frame.size.width / availableSpace);
    NSLog(@"shrinkTimes: %d", shrinkTimes);
    
    if (shrinkTimes <= 0) {
        return;
    }
    
    label.frame = CGRectMake(label.frame.origin.x, label.frame.origin.y, label.frame.size.width - (currentX + label.frame.size.width - self.frame.size.width) - 10.0, label.frame.size.height) 
    ;
    [label setLineBreakMode: UILineBreakModeWordWrap];
    
    CGFloat defaultLabelHeight = label.frame.size.height;
    
    while (shrinkTimes > 0) {
        
        [label setNumberOfLines:[label numberOfLines] + 1];
        label.frame = CGRectMake(label.frame.origin.x, label.frame.origin.y, label.frame.size.width, label.frame.size.height + defaultLabelHeight) 
        ;
        
        //currentY += valueLabel.frame.size.height + verticalSpace;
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
