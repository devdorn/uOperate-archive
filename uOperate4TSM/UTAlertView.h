//
//  AlertView.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 19.10.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "UTPopup.h"

typedef void (^UTAlertViewOkBlock)();
typedef void (^UTAlertViewCancelBlock)();

@interface UTAlertView : UTPopup

@property (nonatomic, copy) UTAlertViewOkBlock okBlock;
@property (nonatomic, copy) UTAlertViewCancelBlock cancelBlock;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *message;

- (id)initWithTitle:(NSString *)title
                            message:(NSString *)message
                  cancelButtonTitle:(NSString *)cancelButtonTitle
                  okButtonTitle:(NSString *)okButtonTitle
                          onOk:(UTAlertViewOkBlock)ok
                           onCancel:(UTAlertViewCancelBlock)cancel;

- (id)initWithDefaultOkCancelButtonsAndTitle:(NSString *)title
                                     message:(NSString *)message
                                        onOk:(UTAlertViewOkBlock)ok
                                    onCancel:(UTAlertViewCancelBlock)cancel;

- (id)initWithDefaultSingleOkButtonAndTitle:(NSString *)title
                                     message:(NSString *)message
                                        onOk:(UTAlertViewOkBlock)ok;

- (id)initSimpleErrorDialogWithMessage:(NSString *)message
                                  onOk:(UTAlertViewOkBlock)ok;

@end
