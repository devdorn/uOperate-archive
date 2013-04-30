//
//  OperationItemActionParametersViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionParametersViewController.h"
#import "OperationItemAction.h"
#import "OperationItemActionParameterGroup.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"
#import "BaseOperationItemActionParameterValuesViewController.h"
#import "OperationItemActionParameterValuesViewController.h"
#import "OperationItemActionParameterComplexValue.h"
#import "BaseCell.h"

@implementation OperationItemActionParametersViewController

- (id)initWithOperationItemAction:(OperationItemAction *)operationItemAction {
    self = [self init];
    if (self) {
        [self setOperationItemAction:operationItemAction];
        [self setTitle:[[self operationItemAction] title]];
    }
    return self;
}

- (void)loadView {
    [super loadView];
    
    self.tableView = [[UITableView alloc] initWithFrame:self.contentView.frame style:UITableViewStyleGrouped];
    self.tableView.autoresizingMask = (UIViewAutoresizingFlexibleHeight | UIViewAutoresizingFlexibleWidth);
    
    self.tableView.delegate = self;
    self.tableView.dataSource = self;
    // we have our own background in the baseclass
    self.tableView.backgroundView = nil;
    
    [[self contentView] addSubview:self.tableView];
    
    _cancelButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemCancel
                                                                  target:self
                                                                  action:@selector(cancel:)];
    [[self navigationItem] setLeftBarButtonItem:_cancelButton animated:YES];
    _cancelButton.accessibilityLabel = @"Cancel parameter editing";
    
    self.executeButton = [[UIBarButtonItem alloc] initWithTitle:
                   [Common localizedStringWithLocalisationPrefix:@"OperationItemActionParametersViewController.executeButton.text"] style:UIBarButtonItemStylePlain target:self action:@selector(done:)];
    [self.executeButton setEnabled:NO];
    self.executeButton.accessibilityLabel = @"Execute action disabled";
    
    [[self navigationItem] setRightBarButtonItem:self.executeButton animated:YES];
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

    BOOL isValid = YES;
    
    // let the responsable Controller (hopefully the guy we got the OperationItemAction in the first place) handle
    // connected parameter checks and let him disable parameters if necessary
    for (OperationItemActionParameterGroup *g in self.operationItemAction.parameterGroups) {
        for (OperationItemActionParameter *p in g.visibleParameters) {
           isValid &= [self validateParametersWithChangedParameter:p];
        }
    }

    self.executeButton.enabled =  isValid;
    
    if (self.executeButton.isEnabled) {
        self.executeButton.accessibilityLabel = @"Execute action";
    } else {
        self.executeButton.accessibilityLabel = @"Execute action disabled";
    }

    // deletes nil values and set invalid values to nil
    // TODO: really necessary?
//    [self.operationItemAction cleanValuesForParameters];

    [[self tableView] reloadData];
    
    self.sectionInfoTitleLabel.text = [Common localizedStringWithLocalisationPrefix:@"OperationItemActionParametersViewController.sectionInfoTitleLabel.text"];

    NSString *commandString;
    
    // ask for custom comand
    if (self.delegate
        && [self.delegate conformsToProtocol:@protocol(OperationItemActionParametersViewControllerDelegate)]
        && [self.delegate respondsToSelector:@selector(customCommandsForOperationItemActionParametersViewController:andOperationItemAction:)]) {
       NSArray *commands =   [self.delegate customCommandsForOperationItemActionParametersViewController:self andOperationItemAction:self.operationItemAction];
        
        if (commands.count) {
            commandString = [commands componentsJoinedByString:@"\n"];
        }
    }
    
    if (!commandString) {
        // get the real command
        commandString = [self.operationItemAction.executionCommands componentsJoinedByString:@"\n"];
    }
    
    self.sectionInfoContent = commandString;
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    [[self navigationController] setToolbarHidden:YES animated:YES];
}

- (NSMutableDictionary *)sectionFooters {
    if (!_sectionFooters) {
        _sectionFooters = [[NSMutableDictionary alloc] init];
    }
    return _sectionFooters;
}

- (NSMutableDictionary *)sectionHeaders {
    if (!_sectionHeaders) {
        _sectionHeaders = [[NSMutableDictionary alloc] init];
    }
    return _sectionHeaders;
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

- (BOOL)validateParametersWithChangedParameter:(OperationItemActionParameter *)parameter {
    BOOL isValid = NO;
    
     if (self.delegate
        && [self.delegate conformsToProtocol:@protocol(OperationItemActionParametersViewControllerDelegate)]
         && [self.delegate respondsToSelector:@selector(operationItemActionParametersViewController:evaluateOperationItemActionParametersOfOperationItemAction:withChangedParameter:)])
     {
            
       isValid = [self.delegate operationItemActionParametersViewController:self evaluateOperationItemActionParametersOfOperationItemAction:[self operationItemAction]
         withChangedParameter:parameter];

       isValid = self.operationItemAction.isValidForExecution && isValid;
     }
    
    return isValid;
}

- (void)parameterValueChanged:(NSNotification *)notification {
    OperationItemActionParameter *parameter =  [[notification userInfo] objectForKey:kOperationItemActionParameter];
    
    self.executeButton.enabled =  [self validateParametersWithChangedParameter:parameter];
    
    if (self.executeButton.isEnabled) {
        self.executeButton.accessibilityLabel = @"Execute action";
    } else {
        self.executeButton.accessibilityLabel = @"Execute action disabled";
    }
    [[self tableView] reloadData];
}

- (void)needsDataForOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter
                                       withBlock:(void (^)(id data, NSError * error))block {
    
    if (self.delegate
        && [self.delegate conformsToProtocol:@protocol(OperationItemActionParametersViewControllerDelegate)]
        && [self.delegate respondsToSelector:@selector(operationItemActionParametersViewController:needsDataForOperationItemActionParameter:withBlock:)]) {
        
        [self.delegate operationItemActionParametersViewController:self needsDataForOperationItemActionParameter:operationItemActionParameter withBlock:block];
    }
}

- (BOOL)evaluateOperationItemActionParameterWithChangedParameter:(OperationItemActionParameter *)parameter {
    return [self.delegate operationItemActionParametersViewController:self
           evaluateOperationItemActionParametersOfOperationItemAction:[self operationItemAction]
                                                 withChangedParameter:parameter];
}

#pragma mark -

+ (UITableViewCell*)tableView:(UITableView *)tableView dequeueReusableCellWithIdentifier:(NSString*)identifier {
    BaseCell *cell = [tableView dequeueReusableCellWithIdentifier:identifier];
    
    if (cell) {
        return cell;
    }
    
	cell = [[BaseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:identifier];
    return cell;
}

#pragma mark - TableViewDelegate

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
   UIView *view = [UTThemeManager tableView:self.tableView viewForHeaderWithSectionTitle:[self tableView:tableView titleForHeaderInSection:section]];
    if (view) {
        [self.sectionHeaders setObject:view forKey:[NSNumber numberWithInt:section]];
        return view.frame.size.height;
    }
    return UITableViewAutomaticDimension;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    return [self.sectionHeaders objectForKey:[NSNumber numberWithInt:section]];
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    NSString *sectionTitle = [[[[self operationItemAction] visibleParameterGroups] objectAtIndex:section] title];
    if (section == 0) {
        NSString *operationItemTitle;
        if (self.operationItemAction.operationItems.count) {
            operationItemTitle = (self.operationItemAction.operationItems.count > 1)
            ? [Common localizedStringWithLocalisationPrefix:@"OperationItemActionParametersViewController.MultipleSelectionTitle"]
            : [[self.operationItemAction.operationItems objectAtIndex:0] title];
        } else {
            operationItemTitle = @"";
        }
        
        sectionTitle =  [NSString stringWithFormat:@"%@%@",
                         operationItemTitle,
                         (sectionTitle.length > 0)
                         ? [NSString stringWithFormat:@"\n%@", sectionTitle]
                                                  : @""];
        
    }
   return sectionTitle;
}

- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section {
    UIView *view = [UTThemeManager tableView:self.tableView viewForFooterWithText:[self tableView:tableView titleForFooterInSection:section]];
    if (view) {
        [self.sectionFooters setObject:view forKey:[NSNumber numberWithInt:section]];
        return view.frame.size.height;
    }
    return UITableViewAutomaticDimension;
}

- (UIView *)tableView:(UITableView *)tableView viewForFooterInSection:(NSInteger)section {
    return [self.sectionFooters objectForKey:[NSNumber numberWithInt:section]];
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
    cell.accessibilityLabel = [parameter name];
    
    if ([Common string:cellType isEqualToString:kDynamicListParameter]) {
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
    cell.accessibilityValue = cell.detailTextLabel.text;
    
    if (parameter.isDisabled) {
        [cell setAccessoryType:UITableViewCellAccessoryNone];
    }
    
    if (!parameter.hasValidParameterValue) {
        cell.detailTextLabel.textColor = [[UTThemeManager sharedTheme]validationWarningColor];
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
        [tableView deselectRowAtIndexPath:indexPath animated:NO];
        return;
    }
    
    BaseOperationItemActionParameterValuesViewController *valuesController;
    
    if (param.customValuesControllerName) {
        Class myClass = NSClassFromString(param.customValuesControllerName);
        valuesController = [(BaseOperationItemActionParameterValuesViewController *) [myClass alloc] initWithOperationItemActionParameter:param];
    } else {
        valuesController = [[OperationItemActionParameterValuesViewController alloc] initWithOperationItemActionParameter:param];
    }

    valuesController.delegate = self;
    
    [[self navigationController] pushViewController:valuesController animated:YES];
    [tableView deselectRowAtIndexPath:indexPath animated:NO];
}

- (void)dealloc {
    self.delegate = nil;
   [[NSNotificationCenter defaultCenter] removeObserver:self];
}

#pragma mark-

- (void)willRotateToInterfaceOrientation:(UIInterfaceOrientation)toInterfaceOrientation duration:(NSTimeInterval)duration {
    // only on iPhone the rotation makes a difference in the visualisation!
    if (!Common.isIPad) {
        [self.tableView reloadData];
    }
}


@end
