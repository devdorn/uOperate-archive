//
//  OperationItemActionParameterValuesViewController.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 20.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "BaseViewController.h"

@class OperationItemActionParameter;
@class OperationItemActionParameterValuesViewController;

@protocol OperationItemActionParameterValuesViewControllerDelegate <NSObject> 

-(void)operationItemActionParameterValuesViewController:(OperationItemActionParameterValuesViewController *)operationItemActionParameterValuesViewController 
                  didChangeOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter;

@end


@interface OperationItemActionParameterValuesViewController : BaseViewController <UITableViewDataSource, UITableViewDelegate, UITextFieldDelegate>  {

}

@property (weak, nonatomic) IBOutlet UITableView *tableView;
@property (weak, nonatomic) IBOutlet UIView *infoSectionView;

@property (nonatomic, strong) OperationItemActionParameter *operationItemActionParameter;
@property (nonatomic, strong) NSMutableArray *selectedItems;
@property (nonatomic, weak) id<OperationItemActionParameterValuesViewControllerDelegate> delegate;

- (void)setSelectedItem:(NSIndexPath *)selectedItem; 
- (NSIndexPath *)selectedItem;

- (id)initWithOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter;

@end
