//
//  ServerScriptItemDetailListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 14.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "ServerScriptItemDetailListViewController.h"
#import "ServerScript.h"
#import "ServerScriptCommand.h"

@interface ServerScriptItemDetailListViewController() {
    CGRect _frame;
}

@end

@implementation ServerScriptItemDetailListViewController

- (id)initWithDetailObject:(BaseOperationItem *)detailObject andFrame:(CGRect)frame {
    self = [super initWithDetailObject:detailObject andFrame:frame];
    if (self) {
        _frame = frame;
    }
    return self;
}


- (void)loadView {
    [super loadView];
    
    NSMutableArray *lines = [[NSMutableArray alloc]init];
    if ([self.detailObject isKindOfClass:[ServerScript class]]) {
        for (ServerScriptCommand *cmd in ((ServerScript *)self.detailObject).serverScriptCommands) {
            
            NSString *command = (cmd.command == nil) ? @"" : cmd.command;
            // with 0000 number format for line
//            [lines addObject:[NSString stringWithFormat:@"%04d %@", cmd.lineNumber, command]];
            [lines addObject:(cmd.command == nil) ? @"" : command];
        }
    }
    
    UIFont *nonPropFont = [UIFont fontWithName:@"Courier" size:14];
    
    CGFloat startPos = self.labelView.contentSize.height + DEFAULT_MARGIN_BOTTOM;
    CGRect textViewFrame = CGRectMake(self.labelView.left + DEFAULT_MARGIN_LEFT,
                                      startPos,
                                      self.labelView.width - (DEFAULT_MARGIN_LEFT + DEFAULT_MARGIN_RIGHT),
                                      lines.count * nonPropFont.pointSize * 1.5);

    UITextView *textView = [[UITextView alloc] initWithFrame:textViewFrame];
    textView.font = nonPropFont;
    textView.text = [lines componentsJoinedByString:@"\n"];
    textView.editable = NO;
    [self.scrollView addSubview:textView];

    // reset sizes (Baseclass should have done some adjustments
    // which we don't want here!
    self.scrollView.contentSize =  CGSizeMake(self.labelView.contentSize.width, textView.bottom);
    if (self.scrollView.contentSize.height > self.labelView.height) {
        self.labelView.height = self.scrollView.contentSize.height + DEFAULT_MARGIN_BOTTOM;    
    }
    
    if (Common.isIPad) {
        if (self.view.height < _frame.size.height) {
            self.view.height = _frame.size.height;
        }
        
        if (self.view.width < _frame.size.width) {
            self.view.width = _frame.size.width;
        }
        if ((self.scrollView.contentSize.height + AdditionalPopUpHeight) < _frame.size.height) {
            self.view.frame = CGRectMake(_frame.origin.x, _frame.origin.y, _frame.size.width, self.scrollView.contentSize.height + AdditionalPopUpHeight);
        }
    }
}

@end
