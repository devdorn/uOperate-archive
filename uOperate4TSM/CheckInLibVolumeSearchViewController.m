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
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterComplexValue.h"

@implementation CheckInLibVolumeSearchViewController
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

    CGFloat tableHeight = 240.0f;
    if (!Common.isIPad) {
        tableHeight = 250.0f;
    }

    CGRect tableFrame = CGRectMake(0, 0, self.contentView.frame.size.width, tableHeight);
    self.tableView.frame = tableFrame;

    CGRect volumesFrame = CGRectMake(margin, tableFrame.size.height, 
                                     self.contentView.frame.size.width - margin * 2, 
                                     volRangeAndVolListViewHeight);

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
    UITableViewCell *cell = [self.tableView dequeueReusableCellWithIdentifier:identifier];
    
    if (!cell) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
    }
    
    OperationItemActionParameterValue *value = [self.operationItemActionParameter.validPossibleValues objectAtIndex:indexPath.row];
    cell.textLabel.text = value.content;
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    OperationItemActionParameterValue *paramValue = [self.operationItemActionParameter.validPossibleValues objectAtIndex:indexPath.row];

    // uncheck handling
    if ([self didUncheckTableViewCellForOperationItemActionParameterValue:paramValue atIndexPath:indexPath]) {
        return;
    }    
    
    // check handling
    [self selectCellAtIndexPath:indexPath];
    [[[self operationItemActionParameter] parameterValue] setOperationItemActionParameterValue:paramValue];
    [self valueChanged];
    
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
}
@end
