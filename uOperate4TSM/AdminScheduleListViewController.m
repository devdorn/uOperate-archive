//
//  AdminScheduleListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 12.03.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "AdminScheduleListViewController.h"
#import "AdminSchedule.h"

@implementation AdminScheduleListViewController

- (id)init {
    self = [super init];
    if (self) {
        self.sourceItemClass = [AdminSchedule class];
        self.title = [Common localizedString:@"AdminSchedules" withLocalisationPrefix:@"AdminScheduleListViewController"];
        [self initSortView];
    }
    return self;
}


#pragma mark - OperationItemActionParametersViewControllerDelegate

- (BOOL)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController evaluateOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction withChangedParameter:(OperationItemActionParameter *)parameter{
    
    BOOL result = [super operationItemActionParametersViewController:actionParametersViewController evaluateOperationItemActionParametersOfOperationItemAction:operationItemAction withChangedParameter:parameter];
    
    if([Common string:operationItemAction.name isEqualToString:@"DEFine SCHedule"]
       || [Common string:operationItemAction.name isEqualToString:@"UPDate SCHedule"]) {
        OperationItemActionParameter *schedStyle = [operationItemAction operationItemActionParameterForName:@"SCHEDStyle"];
        BOOL enhanced = [Common string:schedStyle.content isEqualToString:@"Enhanced"];
        
        OperationItemActionParameter *monthParam = [operationItemAction operationItemActionParameterForName:@"MONth"];
        OperationItemActionParameter *dayOfMonthParam = [operationItemAction operationItemActionParameterForName:@"DAYOFMonth"];

        OperationItemActionParameter *weekOfMonthParam = [operationItemAction operationItemActionParameterForName:@"WEEKofmonth"];

        if (!enhanced) {
            monthParam.parameterValue = nil;
            dayOfMonthParam.parameterValue = nil;
            weekOfMonthParam.parameterValue = nil;
        }
        
        monthParam.hidden = !enhanced;
        dayOfMonthParam.hidden = !enhanced;
        weekOfMonthParam.hidden = !enhanced;
    }
    
    return result;
}

#pragma mark - Overrides

// this is only to add a default paramter for every action (normaly we do this in the operationItem
// additionalParameterValuesForAction: Method. But this works only, if we had selected OperationItems
// in this case we have the define action, without selected Operation Items.
// TODO: find a better way for Default Parameter!
- (void)postCommandWithBlock:(void (^)(id data, NSError * error))block {
    if (self.currentOperationItemAction && self.currentOperationItemAction.executionCommand.length) {
        [SVProgressHUD show];
        
        __block NSMutableArray *results = [[NSMutableArray alloc] init];
        __block NSError *executionError;
        __block NSInteger commandExecutions = self.currentOperationItemAction.executionCommands.count;
        __block NSInteger commandExecutionsCounter = 0;
        
        void (^executeCommand) (id data, NSError *error) = ^(id data, NSError *error) {
            if (data) {
                commandExecutionsCounter++;
                [results addObject:data];
                if (commandExecutionsCounter == commandExecutions) {
                    block(results, error);
                    
                    if (self.currentOperationItemAction.isCreateAction
                        || self.currentOperationItemAction.isDeleteAction) {
                        // Reload all data! We have a new Item or some are gone...
                        [self refreshData];
                    } else {
                        // reload only selected items!
                        [self refreshSelectedData];
                    }

                    [SVProgressHUD dismiss];
                }
            } else {
                if (error && !executionError) {
                    executionError = error;
                    block(nil, executionError);
                    [SVProgressHUD dismiss];
                }
            }
        };
        
        for (NSString *commandString in self.currentOperationItemAction.executionCommands) {
            ActionCommand *command = [[ActionCommand alloc] init];
            command.serverId = self.currentServer.serverId;
            command.commandString = [commandString stringByAppendingString:@" Type=Administrative"];
            
            [[OperationsStore sharedStore] executeCommand:command forServer:self.currentServer withRequestIdentifier:self andBlock:executeCommand];
        }
    }
}

#pragma mark - TableView

- (NSInteger)maximumSelectionCount {
    return self.sourceItems.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *superCell = [super tableView:tableView cellForRowAtIndexPath:indexPath];
    if (superCell) {
        return superCell;
    }
    
    OperationItemCell *cell = [tableView dequeueReusableCellWithIdentifier:OperationItemCell.cellIdentifier];
    
    [cell setDelegate:self];
    [cell setAccessoryType:UITableViewCellAccessoryCheckmark];
    
    AdminSchedule *adminSchedule = [[self sourceItems] objectAtIndex:[indexPath row]];
    cell.accessibilityLabel = adminSchedule.title;
    cell.accessibilityValue = [Common accessibilityValueForObject:adminSchedule staticValue:nil];

    bool isOnline = [Common string: adminSchedule.active isEqualToString:@"yes"];
    
    UIImage *statusImage = [[UTThemeManager sharedTheme]statusImageForStatus:isOnline];
    [[cell rightImageView] setImage:statusImage];
    
    NSMutableArray *headlineTexts = [[NSMutableArray alloc]initWithObjects:
                                     adminSchedule.scheduleName,
                                     nil];
    [[cell headlineLabel]setText:[headlineTexts componentsJoinedByString:@", "]];
    
    NSMutableArray *subline1Texts = [[NSMutableArray alloc]initWithObjects:
                                     adminSchedule.scheduleDescription,
                                     adminSchedule.command,
                                     nil];
    [[cell subline1Label]setText:[subline1Texts componentsJoinedByString:@", "]];
    
    NSMutableArray *subline2Texts = [[NSMutableArray alloc]initWithObjects:
                                     adminSchedule.startDateAsString,
                                     adminSchedule.startTimeAsString,
                                     [NSString stringWithFormat:@"Duration: %d", adminSchedule.duration],
                                     [NSString stringWithFormat:@"Period: %d", adminSchedule.period],
                                     adminSchedule.dayOfWeek,
                                     nil];
    
    [[cell subline2Label]setText:[subline2Texts componentsJoinedByString:@", "]];
    
    if ([[self selectedItems] containsObject:adminSchedule]) {
        [self selectCell:cell];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];
        [self deselectCell:cell];
    }
    
    return cell;
}
@end
