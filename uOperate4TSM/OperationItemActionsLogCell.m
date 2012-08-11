//
//  OperationItemActionsLogCell.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 26.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionsLogCell.h"
#import <QuartzCore/QuartzCore.h>

@implementation OperationItemActionsLogCell

- (id)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
    }
    return self;
}

-(void)awakeFromNib {
    [super awakeFromNib];   
    [self.activityIndicatorView stopAnimating];
    // Only Libraries use reply
    self.replyButton.hidden = YES;
    self.replyButton.titleLabel.text = [Common localizedStringWithLocalisationPrefix:@"OperationItemActionsLogCell.replyButton.titleLabel.text"];
    self.cancelButton.titleLabel.text = [Common localizedStringWithLocalisationPrefix:@"OperationItemActionsLogCell.cancelButton.titleLabel.text"];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

- (NSIndexPath *)indexPath {
    //    XLog(@"%@", NSStringFromSelector(_cmd));    
    if (!_indexPath) {
        if (self.delegate && [self.delegate conformsToProtocol:@protocol(OperationItemActionsLogCellDelegate)]) {
            _indexPath  = [self.delegate indexPathForCell:self];
        }
    }
    return _indexPath;
}

- (IBAction)cancel:(id)sender {
    //    XLog(@"%@", NSStringFromSelector(_cmd));    
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(OperationItemActionsLogCellDelegate)]) {
        [self.delegate cancelProcess:self forCellAtIndexPath:[self indexPath]];
    }
}

- (IBAction)reply:(id)sender {
    //    XLog(@"%@", NSStringFromSelector(_cmd));    
    if (self.delegate && [self.delegate conformsToProtocol:@protocol(OperationItemActionsLogCellDelegate)]) {
        [self.delegate replyProcess:self forCellAtIndexPath:[self indexPath]];
    }
}

- (void)dealloc {
    self.delegate = nil;
}
@end
