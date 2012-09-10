//
//  LabelSourceView.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 09.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "VolListTextFieldCell.h"

@implementation VolListTextFieldCell
@synthesize formatDescription;

- (void)setRawValue:(NSString *)rawValue {
    // VOLList VOLList=11,22,33,....
    NSArray *components = [rawValue componentsSeparatedByString:(@" ")];
    
    if (components.count == 2) {
        NSArray *subComponents = [[components objectAtIndex:1] componentsSeparatedByString:(@"=")];
        if (subComponents.count == 2) {
            self.value = [subComponents objectAtIndex:1];    
        }
    }
}

- (NSString *)value {
    if (!self.textField.text.length) {
        return nil;
    }
    return [NSString stringWithFormat:@"VOLList VOLList=%@", self.textField.text];
}


+ (NSNumber *)cellHeight {
    return @56.0f;
}


- (void)layoutSubviews {
    [super layoutSubviews];
    self.backgroundColor = [[UTThemeManager sharedTheme]groupedCellBackgroundColor];
    self.formatDescription.text = [Common localizedStringWithLocalisationPrefix:@"VolListTextFieldCell.formatDescription.text"];
}

@end
