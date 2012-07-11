//
//  CheckInLibVolumeSearchViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 06.07.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "CheckInLibVolumeSearchViewController.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"
#import "VolRangeAndVolListView.h"

@implementation CheckInLibVolumeSearchViewController
@synthesize tableView = _tableView;
@synthesize volumesView = _volumesView;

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

//    CGFloat sizeRatio = 0.55f;
    CGFloat tableHeight = 240.0f;
    if (!Common.isIPad) {
//        sizeRatio = 0.60f;
        tableHeight = 250.0f;
    }

    //CGRect tableFrame = CGRectMake(0, 0, self.contentView.frame.size.width, roundf(self.contentView.frame.size.height * sizeRatio));
    CGRect tableFrame = CGRectMake(0, 0, self.contentView.frame.size.width, tableHeight);
    XLog(@"tableFrame :%@", NSStringFromCGRect(tableFrame));
    
//    CGRect volumesFrame = CGRectMake(margin, tableFrame.size.height, 
//                                     self.contentView.frame.size.width - margin * 2, 
//                                     self.contentView.frame.size.height - tableFrame.size.height);

    CGRect volumesFrame = CGRectMake(margin, tableFrame.size.height, 
                                     self.contentView.frame.size.width - margin * 2, 
                                     volRangeAndVolListViewHeight);

    
    self.tableView = [[UITableView alloc] initWithFrame:tableFrame style:UITableViewStyleGrouped];
    self.tableView.delegate = self;
    self.tableView.dataSource = self;
    self.tableView.backgroundColor = [UIColor clearColor];
    
   [[self contentView] addSubview:self.tableView];

    self.volumesView = [[VolRangeAndVolListView alloc] initWithFrame:volumesFrame];
    
//    self.volumesView.backgroundColor = [UIColor greenColor];
//    self.sectionView.backgroundColor = [UIColor yellowColor];
//    self.contentView.backgroundColor = [UIColor blueColor];
    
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
    UITableViewCell *cell = [self.tableView dequeueReusableCellWithIdentifier:identifier];
    
    if (!cell) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
    }
    
    OperationItemActionParameterValue *value = [self.operationItemActionParameter.validPossibleValues objectAtIndex:indexPath.row];
    cell.textLabel.text = value.content;
    
    return cell;
}

@end
