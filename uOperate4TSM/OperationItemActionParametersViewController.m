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

@synthesize tableView = _tableView;
@synthesize delegate = _delegate;
@synthesize operationItemAction = _operationItemAction;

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

    [self validateParameters];
}

- (void)viewWillUnload {
    [super viewWillUnload];
}

-(void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    
    // let the responsable Controller (hopefully the guy we got the OperationItemAction in the first place) handle 
    // connected parameter checks and let him disable parameters if necessary
    if ([self delegate]
        && [[self delegate] conformsToProtocol:@protocol(OperationItemActionParametersViewControllerDelegate)]) {
        [[self delegate] operationItemActionParametersViewController:self evaluateOperationItemActionParametersOfOperationItemAction:[self operationItemAction]];
        
        [[self tableView] reloadData];
    }
    
    self.sectionInfoTitleLabel.text = NSLocalizedString(@"Command to be executed", @"Header Infosection in ActionParameter Dialog");   
    self.sectionInfoContent = self.operationItemAction.executionCommand;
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

- (void)validateParameters {
    BOOL isValid = NO;
    
    //   XLog(@"changed value, current value count = %d", [[operationItemActionParameter parameterValues] count]);
    if (self.delegate
        && [self.delegate conformsToProtocol:@protocol(OperationItemActionParametersViewControllerDelegate)]
        && [self.delegate respondsToSelector:@selector(operationItemActionParametersViewController:canAcceptOperationItemActionParameterValuesOfOperationItemAction:)] ) {
        isValid = [self.delegate operationItemActionParametersViewController:self
              canAcceptOperationItemActionParameterValuesOfOperationItemAction:self.operationItemAction];
    }
    
    if (isValid) {
        [_doneButton setEnabled:YES];
    } else {
        [_doneButton setEnabled:NO];
    }
}

- (void)parameterValueChanged:(NSNotification *)notification {
//    XLog();
    
    OperationItemActionParameter *parameter =  [[notification userInfo] objectForKey:kOperationItemActionParameter];
    
    for (OperationItemActionParameter *param in parameter.parameterValue.operationItemActionParameters) {
//        XLog(@"parameter = %@", parameter.name);
    }
    
    for (OperationItemActionParameterValue *val in parameter.parameterValue.operationItemActionParameterValues) {
//        XLog(@"parameterValues content= %@", val.content);
    }
    
    [self validateParameters];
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
- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    NSString *sectionTitle = [[[[self operationItemAction] parameterGroups] objectAtIndex:section] title];
    if (section == 0) {
        NSMutableArray *multibleTitels = [[NSMutableArray alloc] init];
        for (OperationItem *opItem in self.operationItemAction.operationItems) {
            [multibleTitels addObject:opItem.title];
        }
        
        return [NSString stringWithFormat:@"%@%@", 
                [multibleTitels componentsJoinedByString:@", "], 
                (sectionTitle.length > 0)
                ? [NSString stringWithFormat:@"\n%@", sectionTitle]  
                : @""];
    }
   return sectionTitle;
}

- (NSString *)tableView:(UITableView *)tableView titleForFooterInSection:(NSInteger)section {
   return [[[[self operationItemAction] parameterGroups] objectAtIndex:section] information]; 
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return [[[self operationItemAction] parameterGroups] count];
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
    
    if (parameter.isRootParameter && !parameter.hasValidParameterValue) {
        cell.detailTextLabel.textColor = [UIColor redColor];
    } else {
        cell.detailTextLabel.textColor = DEFAULT_CELL_DETAIL_TEXT_COLOR;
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

-(void)dealloc {
    self.delegate = nil;
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

@end
