//
//  OperationItemActionsLogCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 26.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionsLogCell.h"

@implementation OperationItemActionsLogCell
@synthesize headlineLabel = _headlineLabel;
@synthesize contentTextView = _contentTextView;
@synthesize activityIndicatorView = _activityIndicatorView;
@synthesize statusView = _statusView;
@synthesize replyButton = _replyButton;
@synthesize cancelButton = _cancelButton;

- (id)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        // Initialization code
        [self.activityIndicatorView stopAnimating];
    }
    return self;
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}


- (IBAction)cancel:(id)sender {
}

- (IBAction)reply:(id)sender {
}
@end
