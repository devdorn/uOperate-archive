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
        CGFloat horizontalSpace = 5.0;
        CGFloat verticalSpace = 5.0;

        CGFloat offsetHeight = 0.0;
        CGFloat offsetWidth = 0.0;
        CGFloat currentX = 10.0;
        CGFloat currentY = 10.0;
        
        for (NSString *label in labelAndValues) {
            
            UILabel *textLabel = [[UILabel alloc] initWithFrame:CGRectMake(currentX, currentY, 0, 0)];
            [textLabel setText: [label stringByAppendingString:@":"]];
            [textLabel setFont:[UIFont boldSystemFontOfSize:12.0]];
            [textLabel sizeToFit];
            CGSize textLabelSize = textLabel.frame.size;
            [self addSubview:textLabel];

            currentX += textLabelSize.width + horizontalSpace;
            
            UILabel *valueLabel = [[UILabel alloc] initWithFrame:CGRectMake(currentX, currentY, 0, 0)];
            [valueLabel setText:[labelAndValues objectForKey:label]];
            [valueLabel setFont:[UIFont systemFontOfSize:12.0]];
            [valueLabel sizeToFit];
            [valueLabel setLineBreakMode: UILineBreakModeMiddleTruncation];

            CGSize valueLabelSize = valueLabel.frame.size;

            if (currentX + valueLabel.frame.size.width > self.frame.size.width) {
                valueLabel.frame = CGRectMake(valueLabel.frame.origin.x, valueLabel.frame.origin.y, valueLabel.frame.size.width - (currentX + valueLabelSize.width - self.frame.size.width) - 10.0, valueLabel.frame.size.height) 
                ;
            }
            
            [self addSubview:valueLabel];

            // reset
            currentX = 10.0;
            
            // TODO: make even. Max Size for Label and Value (maybe 50/50?)
//            if (frame.size.height < offsetHeight + textLabelSize.height + verticalSpace) {
//                offsetHeight += textLabelSize.height + verticalSpace;
//            }
//            
//            if (frame.size.width < offsetWidth + textLabelSize.width + horizontalSpace) {
//                offsetWidth += textLabelSize.width + horizontalSpace;
//            }
//            
            currentY += valueLabelSize.height + verticalSpace; 
        }

        frame.size.height += offsetHeight;
        frame.size.width += offsetWidth;
    }
    
    return self;
}

- (id)initWithFrame:(CGRect)frame
{
    @throw [NSException exceptionWithName:@"Wrong initialize" 
                                   reason:@"Use initWithLabelAndValueCollection:" 
                                 userInfo:nil];
}


@end
