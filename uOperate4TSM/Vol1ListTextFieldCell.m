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

- (void)setRawValue:(NSString *)rawValue {
    NSArray *components = [rawValue componentsSeparatedByString:(@"=")];
    
    if (components.count == 2) {
        self.value = [components objectAtIndex:1];
    } else {
        self.value = rawValue;        
    }
}

- (NSString *)value {
    if (!self.textField.text.length) {
        return nil;
    }
    return [NSString stringWithFormat:@"VOLList=%@", self.textField.text];
}

@end
