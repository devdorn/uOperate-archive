//
//  NumericSelectViewCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "NumericSelectViewCell.h"

@implementation NumericSelectViewCell
@synthesize numericTextField;

- (id)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        // Initialization code
    }
    return self;
}

- (NSString *)numberText {
    return [[self numericTextField] text];
}

- (NSNumber *)value {
    NSNumber *result;
    if ([self numberText]) {
        NSNumberFormatter * f = [[NSNumberFormatter alloc] init];
        result = [f numberFromString:[self numberText]];
    }
    return result;
}

- (void)setValue:(NSNumber *)value {
    [[self numericTextField] setText:[value stringValue]];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

- (void)layoutSubviews {
    [super layoutSubviews];
}

@end
