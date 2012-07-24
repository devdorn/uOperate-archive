//
//  LabelSourceView.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 09.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "VolListTextFieldCell.h"

@implementation VolListTextFieldCell
@synthesize vollistLabel;
@synthesize cellHeight;
@synthesize textField;

- (void)setRawValue:(NSString *)rawValue {
    NSArray *components = [rawValue componentsSeparatedByString:(@"=")];
    
    if (components.count == 2) {
        self.value = [components objectAtIndex:1];
    }
}

- (NSString *)value {
    if (!self.textField.text.length) {
        return nil;
    }
    return [NSString stringWithFormat:@"VOLList=%@", self.textField.text];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.backgroundColor = [UIColor colorWithRed: 247.0/255.0 green: 247.0/255.0 blue: 247.0/255.0 alpha:1.0];
}

@end
