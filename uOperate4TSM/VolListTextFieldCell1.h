//
//  LabelSourceView.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 09.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "FormFieldTableViewCell.h"

//#define vollistTextFieldCellHeight 56.0f

@interface VolListTextFieldCell : FormFieldTableViewCell 

@property (nonatomic) NSInteger cellHeight;
@property (weak, nonatomic) IBOutlet UILabel *vollistLabel;
@end
