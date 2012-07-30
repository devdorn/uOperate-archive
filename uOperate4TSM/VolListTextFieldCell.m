//
//  LabelSourceView.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 09.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "VolListTextFieldCell.h"
#import "KeyedTextField.h"

@implementation VolListTextFieldCell
@synthesize formatDescription;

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


+ (NSNumber *)cellHeight {
    return @56.0f;
}


- (void)layoutSubviews {
    [super layoutSubviews];
    self.backgroundColor = DEFAULT_GROUPED_CELL_BACKGROUND_COLOR;
    self.formatDescription.text = NSLocalizedString(@"Format for VOLList: vol-1,vol-2...", nil);
}

@end
