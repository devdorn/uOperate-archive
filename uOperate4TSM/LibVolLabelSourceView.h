//
//  LabelSourceView.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 09.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

#define libVolLabelSourceViewHeight 238.0f

@interface LibVolLabelSourceView : UIView

@property (weak, nonatomic) IBOutlet UITableView *tableView;
@property (weak, nonatomic) IBOutlet UILabel *vollistLabel;
@property (weak, nonatomic) IBOutlet UITextField *vollistTextField;
@property (weak, nonatomic) IBOutlet UILabel *vollistInfoLabel;

@end
