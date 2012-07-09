//
//  CheckInLibVolumeSearchViewControllerV2.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 06.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "LabelLibVolumeSearchViewController.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"
#import "LibVolLabelSourceView.h"
#import "VolRangeAndVolListView.h"

@implementation LabelLibVolumeSearchViewController

@synthesize libVolLabelSourceView = _libVolLabelSourceView;
@synthesize volumesView = _volumesView;
@synthesize tableView = _tableView;

// TODO: Tastatur überdeckt Eingabe Feld beim iPhone!!

- (id)initWithOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter {
    self = [super initWithOperationItemActionParameter:operationItemActionParameter];
    if (self) {
    }
    return self;
}

- (void)loadView {
    [super loadView];

    BOOL isModalInFormSheet = self.navigationController.modalPresentationStyle == UIModalPresentationFormSheet;
    CGFloat margin = 10.0f;
    
    if (isModalInFormSheet) {
        margin = 30.0f;
    }

    CGFloat tableHeight = 196.0f;
    if (!Common.isIPad) {
        tableHeight = 206.0f;
    }
    
    CGRect tableFrame = CGRectMake(0, 0, self.contentView.frame.size.width, tableHeight);
    CGRect volumesFrame = CGRectMake(margin, tableFrame.size.height, 
                                     self.contentView.frame.size.width - margin * 2, 
                                     volRangeAndVolListViewHeight);
    
    
    self.tableView = [[UITableView alloc] initWithFrame:tableFrame style:UITableViewStyleGrouped];
    self.tableView.delegate = self;
    self.tableView.dataSource = self;
    self.tableView.backgroundColor = [UIColor clearColor];
    
    [[self contentView] addSubview:self.tableView];
    
    self.volumesView = [[VolRangeAndVolListView alloc] initWithFrame:volumesFrame];
    [self.contentView addSubview:self.volumesView];
    
    self.contentView.contentSize = CGSizeMake(self.contentView.frame.size.width, self.volumesView.frame.origin.y + volumesFrame.size.height);
}

#pragma mark - TableView

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
     return [self titleForSectionHeader];
}

- (NSString *)tableView:(UITableView *)tableView titleForFooterInSection:(NSInteger)section {
    return [self titleForSectionFooter];
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
   return [self.operationItemActionParameter.validPossibleValues count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    NSString *identifier = @"cell";
    UITableViewCell *cell = [self.libVolLabelSourceView.tableView dequeueReusableCellWithIdentifier:identifier];
    
    if (!cell) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
    }
    
    OperationItemActionParameterValue *value = [self.operationItemActionParameter.validPossibleValues objectAtIndex:indexPath.row];
    cell.textLabel.text = value.content;
    
    return cell;
}

@end
