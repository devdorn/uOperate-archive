//
//  AlertView.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 19.10.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "Popup.h"

typedef void (^AlertViewOkBlock)();
typedef void (^AlertViewCancelBlock)();

@interface AlertView : Popup

@property (nonatomic, copy) AlertViewOkBlock okBlock;
@property (nonatomic, copy) AlertViewCancelBlock cancelBlock;
@property(nonatomic, copy) NSString *title;
@property(nonatomic, copy) NSString *message;

- (id)initWithTitle:(NSString *)title
                            message:(NSString *)message
                  cancelButtonTitle:(NSString *)cancelButtonTitle
                  okButtonTitle:(NSString *)okButtonTitle
                          onOk:(AlertViewOkBlock)ok
                           onCancel:(AlertViewCancelBlock)cancel;
@end
