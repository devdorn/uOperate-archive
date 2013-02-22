//
//  ServerActivityQuickInfoViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 26.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "BaseUITableViewController.h"
#import "ServerActivityQuickInfoCell.h"
#import "TsmServer.h"

@interface ServerActivitiesQuickInfoViewController : BaseUITableViewController <ServerActivityQuickInfoCellDelegate> 

@property (nonatomic, strong) TsmServer *currentServer;

- (id)initWithServer:(TsmServer *)server andFrame:(CGRect)frame;

@end
