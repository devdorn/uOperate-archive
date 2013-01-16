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
#import "BaseCell.h"
#import "Library.h"
#import "UIView+Size.h"

#define kYes @"Yes"
#define kBulk @"Bulk"

@implementation LabelLibVolumeSearchViewController

- (id)initWithOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter {
    self = [super initWithOperationItemActionParameter:operationItemActionParameter];
    if (self) {}
    return self;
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
        footerTitelText = [Common localizedStringWithLocalisationPrefix:@"LabelLibVolumeSearchViewController.footerTitelText"];
    }
    
    UIFont *labelFont = [[UTThemeManager sharedTheme]fontOfSize:14.0f];
    CGFloat labelWidth = _footerView.frame.size.width - 2 * leftMargin;
    UILabel *footerLabel =[[UILabel alloc] initWithFrame:CGRectMake(leftMargin, 0, labelWidth, CGFLOAT_MIN)];

    footerLabel.text = footerTitelText;
    footerLabel.font = labelFont;
    footerLabel.backgroundColor = [UIColor clearColor];
    footerLabel.textColor = [[UTThemeManager sharedTheme]tableFooterTextColor];
    footerLabel.textAlignment = UITextAlignmentCenter;
    footerLabel.numberOfLines = 0;
    footerLabel.lineBreakMode = UILineBreakModeWordWrap;

    [footerLabel sizeToFit];
    
    // re-set the width
    footerLabel.width = labelWidth;
    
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
    }
    
    [self.view endEditing:YES];
    return YES;
    
    //    // validation?
    //    return NO;
}


- (BOOL)shouldInsertBulk {
    Library *currentLibray = [self.operationItemActionParameter.operationItems objectAtIndex:0];
    return [Common string:currentLibray.libraryType isEqualToString:@"SCSI"];
}

- (NSArray *)additionalSourceItems {
    NSMutableArray *result = [NSMutableArray arrayWithObjects:
                              [self.operationItemActionParameter operationItemActionValueWithContent:kYes],
                              nil];
    
    if ([self shouldInsertBulk]) {
        [result addObject:[self.operationItemActionParameter operationItemActionValueWithContent:kBulk]];
    }
    
    return result;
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

    // only section 0 is our playground. We need to get the sepcial value seperated
    if (indexPath.section == 0) {
        static NSString *identifier = @"cell";
        BaseCell *cell = [self.tableView dequeueReusableCellWithIdentifier:identifier];
        
        if (!cell) {
            cell = [[BaseCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
        }
        
        OperationItemActionParameterValue *possibleValue = [self sourceItemAtIndexPath:indexPath];
        
        NSString *comparableValue;
        
        // get current Value
        NSString *content = self.operationItemActionParameter.parameterValue.operationItemActionParameterValue.content;
        
        if (content) {
            // check and seperate value with special formatted string
            // eg. "Yes VOLRange=100,200"
            NSArray *parameterParts = [content componentsSeparatedByString:(@" ")];
            comparableValue = [parameterParts objectAtIndex:0];
            if (parameterParts.count == 2) {
                self.volumesView.value = [parameterParts objectAtIndex:1];
            }
        }
        
        // cell has current value?
        if ([Common string:possibleValue.content isEqualToString:comparableValue]) {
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
        OperationItemActionParameterValue *possibleValue = [self sourceItemAtIndexPath:indexPath];
        
        self.volumesView.enabled = YES;
        
        // uncheck handling
        if ([self didUncheckTableViewCellForOperationItemActionParameterValue:possibleValue atIndexPath:indexPath]) {
            [self setCurrentValueWithPossibleValue:nil];
            return;
        }
        
        [self selectCellAtIndexPath:indexPath];
        [self setCurrentValueWithPossibleValue:possibleValue];
        
        [tableView deselectRowAtIndexPath:indexPath animated:NO];
    } else {
        [super tableView:tableView didSelectRowAtIndexPath:indexPath];
    }
}

@end
