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
    return [NumericSelectViewCell numberWithString:[self numberText]];
}

- (void)setValue:(NSNumber *)value {
    [[self numericTextField] setText:[value stringValue]];
}

+ (NSNumber *)numberWithString:(NSString *)string {
    NSNumberFormatter * f = [[NSNumberFormatter alloc] init];
    return [f numberFromString:string];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

- (void)layoutSubviews {
    [super layoutSubviews];
}

@end
