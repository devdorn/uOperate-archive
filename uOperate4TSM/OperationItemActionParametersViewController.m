//
//  OperationItemActionParametersViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "OperationItemActionParametersViewController.h"
#import "OperationItemAction.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"

#define kObserverKeyPath @"_changedActionParameters"
#define NOTSET_STRING NSLocalizedString(@"not set", @"Default value if not required")

@implementation OperationItemActionParametersViewController
@synthesize delegate = _delegate;
@synthesize operationItemAction = _operationItemAction;

- (id)initWithOperationItemAction:(OperationItemAction *)operationItemAction {
    self = [self initWithStyle:UITableViewStyleGrouped];
    if (self) {
        [self setOperationItemAction:operationItemAction];
        [self setTitle:[[self operationItemAction] title]];
        
        _changedActionParameters = [NSMutableArray array];
    }
    return self;
}


- (id)initWithStyle:(UITableViewStyle)style {
    self = [super initWithStyle:style];
    if (self) {
        _cancelButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemCancel 
                                                                      target:self 
                                                                      action:@selector(cancel:)];
        [[self navigationItem] setLeftBarButtonItem:_cancelButton];
        
        _doneButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone 
                                                                    target:self 
                                                                    action:@selector(done:)];
        [_doneButton setEnabled:NO];
        [[self navigationItem] setRightBarButtonItem:_doneButton];
    }
    return self;
}

-(void)viewWillAppear:(BOOL)animated {
    // let the responsable Controller (hopefully the guy we got the OperationItemAction in the first place) handle 
    // connected parameter checks and let him disable parameters if necessary
    if ([self delegate]
        && [[self delegate] conformsToProtocol:@protocol(OperationItemActionParametersViewControllerDelegate)]) {
        [[self delegate] operationItemActionParametersViewController:self evaluateOperationItemActionParametersOfOperationItemAction:[self operationItemAction]];
        
        [[self tableView] reloadData];
    }
}

-(void)viewDidLoad {
    self.sectionInfoTitleLabel.text = [NSString stringWithFormat:@"Command to be executed"];
    self.sectionInfoContent = @"Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec id metus purus, ut volutpat mauris. Duis ac diam mauris. Aliquam molestie metus quis ante lacinia feugiat ultrices lorem facilisis. Cras porttitor odio vitae justo varius tristique. Cras convallis nibh ut eros luctus sit amet feugiat odio congue. Suspendisse fringilla, arcu et vehicula fringilla, mauris risus ultrices nulla, ut pellentesque urna odio a nisl. Nulla nec sem sit amet arcu congue fermentum vitae a elit. Sed et orci nisl, venenatis elementum mi. Morbi ullamcorper, nunc eget venenatis hendrerit, velit felis pulvinar sapien, non tristique est nibh id orci. Morbi non elit et sapien luctus mollis. Proin ac quam at urna eleifend lacinia. Proin ornare nunc non enim rhoncus tempor. Aliquam elit mauris, vestibulum vel sollicitudin a, ornare sit amet arcu. Cras sit amet tortor id massa pulvinar blandit vel sed augue. Aenean pellentesque felis ac sapien hendrerit sagittis.";
    
    [self addObserver:self
           forKeyPath:kObserverKeyPath
              options:(NSKeyValueObservingOptionNew | NSKeyValueObservingOptionOld)
              context:NULL];
}

- (void)viewDidUnload {
    [super viewDidUnload];
    [self removeObserver:self forKeyPath:kObserverKeyPath];
}

- (void)observeValueForKeyPath:(NSString *)keyPath ofObject:(id)object change:(NSDictionary *)change context:(void *)context {
//    XLog(@"%@", NSStringFromSelector(_cmd));
    //XLog(@"it changed form %@ to %@", [change objectForKey:NSKeyValueChangeOldKey], [change objectForKey:NSKeyValueChangeNewKey]);
    
    if ((NSKeyValueChange)[change objectForKey:NSKeyValueChangeKindKey] == NSKeyValueChangeInsertion) {
        // do something
    } else if ((NSKeyValueChange)[change objectForKey:NSKeyValueChangeKindKey] == NSKeyValueChangeRemoval) {
        // do something
    }
    
//    for (id key in change) {
//        XLog(@"%@ = %@", key, [change objectForKey:key]);
//    }
    
    [self validateInput];
}

- (void)cancel:(id)sender {
    if ([self delegate] 
        && [[self delegate] conformsToProtocol:@protocol(OperationItemActionParametersViewControllerDelegate)]) {
        [[self delegate] operationItemActionParametersViewController:self didChangeOperationItemActionParametersOfOperationItemAction:nil];
    }
}

- (void)done:(id)sender {
    if ([self delegate]
        && [[self delegate] conformsToProtocol:@protocol(OperationItemActionParametersViewControllerDelegate)]) {
        [[self delegate] operationItemActionParametersViewController:self didChangeOperationItemActionParametersOfOperationItemAction:[self operationItemAction]];
    }
}

//- (void)buttonTaped:(id)sender {
//    // TBD DUMMY!
//    
//    XLog(@"%@", NSStringFromSelector(_cmd));
//
//    NSString *changedObject = [[self actionParameters] objectAtIndex:0];
//    changedObject = [changedObject stringByAppendingString:@"Changed!"];
//    
//    // Only this way kvo gets kicked!
//    [[self mutableArrayValueForKey:kObserverKeyPath] addObject:changedObject];
//}
//
//- (void)buttonRemoveTaped:(id)sender {
//    // TBD DUMMY!
//    XLog(@"%@", NSStringFromSelector(_cmd));
//    
//    if ([_changedActionParameters count] > 0) {
//        NSString *changedObject = [_changedActionParameters objectAtIndex:0];
//        
//        // Only this way kvo gets kicked!
//        [[self mutableArrayValueForKey:kObserverKeyPath] removeObject:changedObject];
//    }
//}

- (void)validateInput {
//    XLog(@"%@", NSStringFromSelector(_cmd));
    // Do validation
    if ([_changedActionParameters count] > 0
        && [[self delegate] operationItemActionParametersViewController:self 
                        canAcceptOperationItemActionParameterValuesOfOperationItemAction:[self operationItemAction]]) {
        [_doneButton setEnabled:YES];
    } else {
        [_doneButton setEnabled:NO];
    }
}

- (UITableViewCell*)dequeueReusableCellWithIdentifier:(NSString*)identifier {
    UITableViewCell *cell = [[self tableView] dequeueReusableCellWithIdentifier:identifier];
    
    if (cell) {
        return cell;
    }
    
    if ([identifier isEqualToString:kStaticParameterList]
        || [identifier isEqualToString:kDynamicParameterList]
        || [identifier isEqualToString:kNumericParameter]) {
		cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:identifier];
		cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
	}

    return cell;
}

#pragma mark - OperationItemActionParameterValuesViewControllerDelegate

- (void)operationItemActionParameterValuesViewController:(OperationItemActionParameterValuesViewController *)operationItemActionParameterValuesViewController didChangeOperationItemActionParameter:(OperationItemActionParameter *)operationItemActionParameter {
//    XLog(@"%@", NSStringFromSelector(_cmd));
    
   XLog(@"changed value, current value count = %d", [[operationItemActionParameter parameterValues] count]);

}

#pragma mark - TableViewDelegate
- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    NSString *sectionTitle = [[[[self operationItemAction] parameterGroups] objectAtIndex:section] title];
    if (section == 0) {
        return [NSString stringWithFormat:@"%@%@", 
                [[[[self operationItemAction] operationItems] objectAtIndex:0] title], 
                (sectionTitle.length > 0)
                ? [NSString stringWithFormat:@"\n\n%@", sectionTitle]  
                : @""];
    }
   return sectionTitle;
}

- (NSString *)tableView:(UITableView *)tableView titleForFooterInSection:(NSInteger)section {
   return [[[[self operationItemAction] parameterGroups] objectAtIndex:section] description]; 
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return [[[self operationItemAction] parameterGroups] count];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return [self.operationItemAction numberOfParametersInGroupAtIndex:section];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    OperationItemActionParameter *param = [[self operationItemAction] operationItemActionParameterAtIndexPath:indexPath];
    
    NSString *cellType = [param type];
    UITableViewCell *cell = [self dequeueReusableCellWithIdentifier:cellType];
    cell.textLabel.text = [param name];

    if ([cellType isEqualToString:kStaticParameterList])  {
        cell.detailTextLabel.text = [[param parameterValue] content] ?: NOTSET_STRING;
    }
    
    if ([cellType isEqualToString:kNumericParameter]) {
        // todo: numerci format
        cell.detailTextLabel.text = [NSString stringWithFormat:@"%@", ([[param parameterValue] content] ?: NOTSET_STRING)];
    }
        
    if ([cellType isEqualToString:kDynamicParameterList]) {
        cell.detailTextLabel.text = [[param parameterValues] count] > 0 
        ? [NSString stringWithFormat:@"%@...",[(OperationItemActionParameterValue *) [[param parameterValues] objectAtIndex:0] content]]
        : NOTSET_STRING; 
    }
    
    if ([param isDisabled]) {
        [cell setAccessoryType:UITableViewCellAccessoryNone];
    }
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    OperationItemActionParameter *param = [[self operationItemAction] operationItemActionParameterAtIndexPath:indexPath];
    
    if (param.isDisabled) {
        [tableView deselectRowAtIndexPath:indexPath animated:YES]; 
        return;
    }
    
    OperationItemActionParameterValuesViewController *valuesController = [[OperationItemActionParameterValuesViewController alloc] initWithOperationItemActionParameter:param];
    
    [valuesController setDelegate:self];
    
    [[self navigationController] pushViewController:valuesController animated:YES];

    [tableView deselectRowAtIndexPath:indexPath animated:YES]; 
}


-(void)dealloc {
    [self removeObserver:self forKeyPath:kObserverKeyPath];
    _delegate = nil;
}

@end
