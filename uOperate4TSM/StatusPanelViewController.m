//
//  MessagePanelViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.05.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "StatusPanelViewController.h"
#import "TsmServer.h"
#import "SVProgressHUD.h"
#import "OperationsStore.h"
#import "UIView+Size.h"


@implementation StatusPanelViewController

- (id)initWithServer:(TsmServer *)server {
    self = [super initWithServer:server];
    if (self) {
        [self refreshData];
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
}

- (void)refreshData {
    if (self.isLoading) return;
    if (self.currentServer.status == TsmServerStatusError) return;
    
    [SVProgressHUD show];
    self.loading = YES;
    
    ActionCommand *command = [[ActionCommand alloc] init];
    command.serverId = self.currentServer.serverId;
    command.commandString = @"query system";
    
    [[OperationsStore sharedStore] executeCommand:command
                                         forServer:self.currentServer
                             withRequestIdentifier:self
                                          andBlock:^(id data, NSError *error) {
         if (!error) {
             self.loading = NO;
             [SVProgressHUD dismiss];
             ActionCommand *resultCommand = data;
             self.systemMessageTextView.text = resultCommand.resultString;
         } else {
             self.loading = NO;
             [SVProgressHUD dismiss];
             self.systemMessageTextView.text = [error localizedDescription];
             UTAlertView *alert = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{}];
             [alert show];
         }
     }];
}

- (void)loadView {
    [super loadView];
    
    UIFont *nonPropFont = [UIFont fontWithName:@"Courier" size:14];
    CGRect textViewFrame = self.view.frame;
                                    /*CGRectMake(DEFAULT_MARGIN_LEFT,
                                      DEFAULT_MARGIN_TOP,
                                      self.view.width - (DEFAULT_MARGIN_LEFT + DEFAULT_MARGIN_RIGHT),
                                      self.view.height - (DEFAULT_MARGIN_TOP + DEFAULT_MARGIN_BOTTOM));*/

    self.systemMessageTextView = [[UITextView alloc] initWithFrame:textViewFrame];
    self.systemMessageTextView.font = nonPropFont;
    self.systemMessageTextView.editable = NO;
    
//    self.systemMessageTextView.width -= (DEFAULT_MARGIN_LEFT + DEFAULT_MARGIN_RIGHT);
//    self.systemMessageTextView.height -= (DEFAULT_MARGIN_TOP + DEFAULT_MARGIN_BOTTOM);
//    self.systemMessageTextView.left -= DEFAULT_MARGIN_LEFT;
//    self.systemMessageTextView.right -=DEFAULT_MARGIN_RIGHT;
    
    
    [self.view addSubview:self.systemMessageTextView];
}


@end
