//
//  ActionPropertyViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseViewController.h"
#import "ActionParametersViewControllerDelegate.h"

@interface ActionParametersViewController : BaseViewController {
    UIBarButtonItem *_cancelButton;
    UIBarButtonItem *_doneButton;
    NSMutableArray *_changedActionProperties;
}

- (id)initWithActionProperties:(NSArray *)actionProperties;
@property (nonatomic, weak) id<ActionParametersViewControllerDelegate> delegate;
@property (nonatomic, strong) NSArray *actionProperties;

@end
