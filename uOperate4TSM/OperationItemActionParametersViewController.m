//
//  OperationItemActionParametersViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionParametersViewController.h"
#import "OperationItem.h"
#import "OperationItemAction.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"
#import "BaseOperationItemActionParameterValuesViewController.h"
#import "OperationItemActionParameterValuesViewController.h"
#import "OperationItemActionParameterComplexValue.h"

@implementation OperationItemActionParametersViewController

- (id)initWithOperationItemAction:(OperationItemAction *)operationItemAction {
    self = [self init];
    if (self) {
        _cancelButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemCancel 
                                                                      target:self 
                                                                      action:@selector(cancel:)];
        [[self navigationItem] setLeftBarButtonItem:_cancelButton animated:YES];
        
        _doneButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone 
                                                                    target:self 
                                                                    action:@selector(done:)];
        [_doneButton setEnabled:NO];
        [[self navigationItem] setRightBarButtonItem:_doneButton animated:YES];

        [self setOperationItemAction:operationItemAction];
        [self setTitle:[[self operationItemAction] title]];
    }
    return self;
}

- (void)loadView {
    [super loadView];
    
    self.tableView = [[UITableView alloc] initWithFrame:self.contentView.frame style:UITableViewStyleGrouped];
    self.tableView.delegate = self;
    self.tableView.dataSource = self;
    self.tableView.backgroundColor = [UIColor clearColor];
    
    [[self contentView] addSubview:self.tableView];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    // we need to knwo when taped outside
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(parameterValueChanged:) 
                                                 name:NOTIFICATION_OP_IAPV_CHANGED
                                               object:nil];
}

- (void)viewWillUnload {
    [super viewWillUnload];
}

-(void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];

    // let the responsable Controller (hopefully the guy we got the OperationItemAction in the first place) handle
    // connected parameter checks and let him disable parameters if necessary
    [self validateParametersWithChangedParameter:nil];
    // deletes nil values and set invalid values to nil
    [self.operationItemAction cleanValuesForParameters];

    [[self tableView] reloadData];
    
    self.sectionInfoTitleLabel.text = [Common localizedStringWithLocalisationPrefix:@"OperationItemActionParametersViewController.sectionInfoTitleLabel.text"];
    self.sectionInfoContent = self.operationItemAction.executionCommand;
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [[self navigationController] setToolbarHidden:YES animated:YES];
}

- (void)cancel:(id)sender {
    if (self.delegate
        && [self.delegate conformsToProtocol:@protocol(OperationItemActionParametersViewControllerDelegate)]
        && [self.delegate respondsToSelector:@selector(operationItemActionParametersViewController:didChangeOperationItemActionParametersOfOperationItemAction:)]) {
        [self.delegate operationItemActionParametersViewController:self didChangeOperationItemActionParametersOfOperationItemAction:nil];
    }
}

- (void)done:(id)sender {
    if (self.delegate
        && [self.delegate conformsToProtocol:@protocol(OperationItemActionParametersViewControllerDelegate)]
        && [self.delegate respondsToSelector:@selector(operationItemActionParametersViewController:didChangeOperationItemActionParametersOfOperationItemAction:)]) {
        [self.delegate operationItemActionParametersViewController:self didChangeOperationItemActionParametersOfOperationItemAction:self.operationItemAction];
    }
}

- (void)validateParametersWithChangedParameter:(OperationItemActionParameter *)parameter {
    BOOL isValid = NO;
    
     if (self.delegate
        && [self.delegate conformsToProtocol:@protocol(OperationItemActionParametersViewControllerDelegate)]
         && [self.delegate respondsToSelector:@selector(operationItemActionParametersViewController:evaluateOperationItemActionParametersOfOperationItemAction:withChangedParameter:)]) {
            
       isValid = [self.delegate operationItemActionParametersViewController:self evaluateOperationItemActionParametersOfOperationItemAction:[self operationItemAction]
         withChangedParameter:parameter];
    }
    
    if (isValid) {
        [_doneButton setEnabled:YES];
    } else {
        [_doneButton setEnabled:NO];
    }
}

- (void)parameterValueChanged:(NSNotification *)notification {
    OperationItemActionParameter *parameter =  [[notification userInfo] objectForKey:kOperationItemActionParameter];
    
    [self validateParametersWithChangedParameter:parameter];
    [[self tableView] reloadData];
}

#pragma mark -

+ (UITableViewCell*)tableView:(UITableView *)tableView dequeueReusableCellWithIdentifier:(NSString*)identifier {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:identifier];
    
    if (cell) {
        return cell;
    }
    
	cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:identifier];
    cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;

    return cell;
}

#pragma mark - TableViewDelegate
- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    return [UTThemeManager tableView:self.tableView viewForHeaderWithSectionTitle:[self tableView:tableView titleForHeaderInSection:section]];
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    NSString *sectionTitle = [[[[self operationItemAction] visibleParameterGroups] objectAtIndex:section] title];
    if (section == 0) {
        NSMutableArray *multibleTitels = [[NSMutableArray alloc] init];
        for (OperationItem *opItem in self.operationItemAction.operationItems) {
            [multibleTitels addObject:opItem.title];
        }
        
        sectionTitle =  [NSString stringWithFormat:@"%@%@",
                [multibleTitels componentsJoinedByString:@", "], 
                (sectionTitle.length > 0)
                ? [NSString stringWithFormat:@"\n%@", sectionTitle]  
                : @""];
    }
   return sectionTitle;
}

- (NSString *)tableView:(UITableView *)tableView titleForFooterInSection:(NSInteger)section {
   return [[[[self operationItemAction] visibleParameterGroups] objectAtIndex:section] information];
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return [[[self operationItemAction] visibleParameterGroups] count];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return [self.operationItemAction numberOfParametersInGroupAtIndex:section];
}

+ (UITableViewCell *)tableView:(UITableView *)tableView cellForOperationItemActionParameter:(OperationItemActionParameter *) parameter andIndexPath:(NSIndexPath *)indexPath {
    
    NSString *cellType = [parameter type];
    UITableViewCell *cell = [OperationItemActionParametersViewController tableView:tableView dequeueReusableCellWithIdentifier:cellType];
    cell.textLabel.text = [parameter name];
    
    if ([cellType isEqualToString:kDynamicListParameter]) {
        cell.detailTextLabel.text = [[[parameter parameterValue] operationItemActionParameterValues] count] > 0 
        ? [NSString stringWithFormat:@"%@...",[(OperationItemActionParameterValue *) [[[parameter parameterValue] operationItemActionParameterValues] objectAtIndex:0] content]]
        : NOTSET_STRING; 
    // Parameter with values and "sub parameters"
    } else if ([[[parameter parameterValue] operationItemActionParameterValue] content]
               && [[[parameter parameterValue] operationItemActionParameters] count] > 0) {
        cell.detailTextLabel.text = @"...";
    } else {
        cell.detailTextLabel.text = [[[parameter parameterValue] operationItemActionParameterValue] content] ?: NOTSET_STRING;
    }
    
    if (parameter.isDisabled) {
        [cell setAccessoryType:UITableViewCellAccessoryNone];
    }
    
    if (!parameter.hasValidParameterValue) {
//      TODO: optically better solution for invalid value!
//        UIView *lineView = [[UIView alloc] initWithFrame:CGRectMake(0, 30.0, 10.0, 1)];
//        lineView.backgroundColor = [UIColor redColor];
//        lineView.autoresizingMask = UIViewAutoresizingFlexibleWidth;
//        [cell.contentView addSubview:lineView];
        cell.detailTextLabel.textColor = [UIColor redColor];
    } else {
        cell.detailTextLabel.textColor = [[UTThemeManager sharedTheme]cellDetailLabelTextColor];
    }
    return cell;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    OperationItemActionParameter *param = [[self operationItemAction] operationItemActionParameterAtIndexPath:indexPath];

    return [OperationItemActionParametersViewController tableView:tableView cellForOperationItemActionParameter:param andIndexPath:indexPath];
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    OperationItemActionParameter *param = [[self operationItemAction] operationItemActionParameterAtIndexPath:indexPath];
    
    if (param.isDisabled) {
        [tableView deselectRowAtIndexPath:indexPath animated:YES]; 
        return;
    }
    
    BaseOperationItemActionParameterValuesViewController *valuesController;
    
    if (param.customValuesControllerName) {
        Class myClass = NSClassFromString(param.customValuesControllerName);
        valuesController = [(BaseOperationItemActionParameterValuesViewController *) [myClass alloc] initWithOperationItemActionParameter:param];
    } else {
        valuesController = [[OperationItemActionParameterValuesViewController alloc] initWithOperationItemActionParameter:param];
    }

    [[self navigationController] pushViewController:valuesController animated:YES];
    [tableView deselectRowAtIndexPath:indexPath animated:YES]; 
}

- (void)viewDidUnload {
    [super viewDidUnload];
    self.delegate = nil;
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

@end
