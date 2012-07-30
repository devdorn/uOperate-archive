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
#import "OperationItemActionParameterComplexValue.h"

#define kYes @"Yes"
#define kBulk @"Bulk"

@implementation LabelLibVolumeSearchViewController

- (id)initWithOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter {
    self = [super initWithOperationItemActionParameter:operationItemActionParameter];
    if (self) {}
    return self;
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    //last cleaning stuff
    
    if (self.operationItemActionParameter.parameterValue.operationItemActionParameterValue) {
        NSArray *parameterParts = [self.operationItemActionParameter.parameterValue.operationItemActionParameterValue.content componentsSeparatedByString:(@" ")];
        // if only one part, otherwhise we have no valid value and can delete ist
        if (parameterParts.count == 1) {
            self.operationItemActionParameter.parameterValue.operationItemActionParameterValue = nil;
            // in case, we have sub Parameters (we inherit from OperationItemActionParameterValuesViewController!)
            self.operationItemActionParameter.parameterValue.operationItemActionParameters = nil;
            [self valueChanged];
        }
    }
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self initFooterView];
}

- (void)initFooterView {
    // we have to first init the view, positioning takes place in tableViewFooter
    self.volumesView = [[VolRangeAndVolListView alloc] initWithFrame:CGRectMake(0, 0, self.tableView.frame.size.width, volRangeAndVolListViewHeight)];
    self.volumesView.delegate = self;
    
    CGFloat leftMargin = 10.0f;
    if (Common.isIPad) {
        leftMargin = 30.0f;
    }
    
    CGFloat volListMarginTop = 10.0f;
    
    _footerView = [[UIView alloc] initWithFrame:CGRectMake(DEFAULT_MARGIN_TOP, 0, self.tableView.frame.size.width, volRangeAndVolListViewHeight + DEFAULT_MARGIN_TOP + DEFAULT_MARGIN_BOTTOM + volListMarginTop)];
    
    NSString *footerTitelText = [[self operationItemActionParameter] information];
    
    if (!footerTitelText.length) {
        footerTitelText = NSLocalizedString(@"By de-selecting all values, the parameter will be ignored within the command to be executed.", @"Default Description for optional ParameterValues");
    }
    
    UIFont *labelFont = [UIFont systemFontOfSize:14.0f];
    UILabel *footerLabel = [[UILabel alloc] initWithFrame:CGRectMake(leftMargin, 0, _footerView.frame.size.width - 2 * leftMargin, 50.0f)];
    footerLabel.backgroundColor = [UIColor clearColor];
    footerLabel.numberOfLines = 0;
    footerLabel.lineBreakMode = UILineBreakModeWordWrap;
    footerLabel.font = labelFont;
    footerLabel.text = footerTitelText;
    footerLabel.textAlignment = UITextAlignmentCenter;
    footerLabel.textColor = [UIColor colorWithRed: 76.0f/255.0f green: 86.0f/255.0f blue: 108.0f/255.0f alpha:1.0];
    footerLabel.shadowColor = DEFAULT_TEXT_SHADOW_COLOR
    footerLabel.shadowOffset = DEFAULT_TEXT_SHADOW_OFFSET
    [footerLabel sizeToFit];
    
    [_footerView addSubview:footerLabel];
    
    CGRect volumesFrame = CGRectMake(leftMargin, footerLabel.frame.origin.y
                                     + footerLabel.frame.size.height + volListMarginTop,
                                     _footerView.frame.size.width - 2 * leftMargin, volRangeAndVolListViewHeight);
    self.volumesView.frame = volumesFrame;
    
    [_footerView addSubview:self.volumesView];
}

- (void)setCurrentValueWithPossibleValue:(OperationItemActionParameterValue *)possibleValue {
    if (!possibleValue) {
        self.operationItemActionParameter.parameterValue.operationItemActionParameterValue = nil;
    } else {
        // create a new container for our formatted value
        OperationItemActionParameterValue *paramValue = [[OperationItemActionParameterValue alloc] initWithType:possibleValue.type content:possibleValue.content andOperationItemActionParameter:nil];
        
        // format string to special format. We need to save more then one value here
        if (self.volumesView.value.length > 0) {
            // set new formatted content!
            paramValue.content = [NSString stringWithFormat:@"%@ %@", possibleValue.content, self.volumesView.value];
        } else {
            paramValue.content = possibleValue.content;
        }
        self.operationItemActionParameter.parameterValue.operationItemActionParameterValue = paramValue;
    }
    [self valueChanged];
}

#pragma mark - VolRangeAndVolListViewDelegate
- (BOOL)VolRangeAndVolListView:(VolRangeAndVolListView *)volRangeAndVolListView
          shouldReturnWithText:(NSString *)text {
    if (self.selectedItem) {
        [self setCurrentValueWithPossibleValue:self.selectedItem];
        [self.view endEditing:YES];
        return YES;
    }
    
    // validation?
    return NO;
}

- (OperationItemActionParameterValue *)preparedOperationItemActionValueWithContent:(NSString *)content {
    return [[OperationItemActionParameterValue alloc] initWithType:self.operationItemActionParameter.type content:content andOperationItemActionParameter:self.operationItemActionParameter];
}

- (NSArray *)additionalDataSourceItems {
    return [NSArray arrayWithObjects:
            [self preparedOperationItemActionValueWithContent:kYes],
            [self preparedOperationItemActionValueWithContent:kBulk],
            nil];
}

#pragma mark - TableView
- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section {
    if (section == 0) {
        if (!_footerView) {
            [self initFooterView];
        }
        return _footerView.frame.size.height;
    }
    return 0;
}

- (UIView *)tableView:(UITableView *)tableView viewForFooterInSection:(NSInteger)section {
    UIView *containerView;
    
    if (section == 0) {
        if (!_footerView) {
            [self initFooterView];
        }
        containerView = _footerView;
    }
    return containerView;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {

    // only section o is our playground. We need to get the sepcial value seperated
    if (indexPath.section == 0) {
        NSString *identifier = @"cell";
        UITableViewCell *cell = [self.tableView dequeueReusableCellWithIdentifier:identifier];
        
        if (!cell) {
            cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
        }
        
        OperationItemActionParameterValue *possibleValue = [self dataSourceItemAtIndexPath:indexPath];
        
        NSString *comparableValue;
        
        // get current Value
        NSString *content = self.operationItemActionParameter.parameterValue.operationItemActionParameterValue.content;
        
        if (content) {
            // check and seperate value with special formatted string
            // eg. "Yes VOLRange=100,200"
            NSArray *parameterParts = [content componentsSeparatedByString:(@" ")];
            if (parameterParts.count == 2) {
                comparableValue = [parameterParts objectAtIndex:0];
                self.volumesView.value = [parameterParts objectAtIndex:1];
            }
        }
        
        // cell has current value?
        if ([possibleValue.content isEqualToString:comparableValue]) {
            [self setSelectedItem:possibleValue];
            if ([[self selectedItems] indexOfObject:possibleValue] < [[self selectedItems] count]) {
                [self selectCell:cell];
            } else {
                [self deselectCell:cell];
            }
        }
        
        cell.textLabel.text = possibleValue.content;
        
        return cell;
        
    } else {
        return [super tableView:tableView cellForRowAtIndexPath:indexPath];
    }
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    // we only want to interfere for section 0
    if (indexPath.section == 0) {
        OperationItemActionParameterValue *possibleValue = [self dataSourceItemAtIndexPath:indexPath];
        
        self.volumesView.enabled = YES;
        
        // uncheck handling
        if ([self didUncheckTableViewCellForOperationItemActionParameterValue:possibleValue atIndexPath:indexPath]) {
            [self setCurrentValueWithPossibleValue:nil];
            return;
        }
        
        [self selectCellAtIndexPath:indexPath];
        [self setCurrentValueWithPossibleValue:possibleValue];
        
        [tableView deselectRowAtIndexPath:indexPath animated:YES];
    } else {
        [super tableView:tableView didSelectRowAtIndexPath:indexPath];
    }
}

@end
