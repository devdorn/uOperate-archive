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

        monthParam.hidden = !enhanced;
        dayOfMonthParam.hidden = !enhanced;
        weekOfMonthParam.hidden = !enhanced;

        
        if (!enhanced) {
            monthParam.parameterValue = nil;
            dayOfMonthParam.parameterValue = nil;
            weekOfMonthParam.parameterValue = nil;
        } else {
            // validation weekOfMonth in enhanced mode
            OperationItemActionParameter *dayOfweek = [operationItemAction operationItemActionParameterForName:@"DAYofweek"];
            weekOfMonthParam.validParameterValue = YES;
            if ([Common string:dayOfweek.content isEqualToString:@"WEEKDay"]
                || [Common string:dayOfweek.content isEqualToString:@"WEEKEnd"]) {
                weekOfMonthParam.validParameterValue = ([Common string:weekOfMonthParam.content isEqualToString:@"FIrst"]
                                                        || [Common string:weekOfMonthParam.content isEqualToString:@"Last"]);
            }
        }
    }
    
    return result;
}

#pragma mark - Overrides
- (void)postCommands:(NSArray *)commands withBlock:(void (^)(id, NSError *))block {
    NSMutableArray *newCommands = [[NSMutableArray alloc] init];
    for (NSString *commandString in commands) {
        [newCommands addObject:[commandString stringByAppendingString:@" Type=Administrative"]];
    }
    
    [super postCommands:newCommands withBlock:block];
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
