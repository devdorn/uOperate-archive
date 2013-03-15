//
//  ServerScriptCommandViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 15.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "BaseOperationItemActionParameterValuesViewController.h"

@interface ServerScriptCommandViewController : BaseOperationItemActionParameterValuesViewController<UITextViewDelegate>

@property (nonatomic, strong) UITextView *textView;

@end
