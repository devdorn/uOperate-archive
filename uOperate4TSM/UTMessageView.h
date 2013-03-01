//
//  UTMessageView.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 01.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "UTPopup.h"

@interface UTMessageView : UTPopup
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *message;

- (id)initWithFrame:(CGRect)frame title:(NSString *)title  message:(NSString *)message;

@end
