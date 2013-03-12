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

#pragma mark - TableView

- (NSInteger)maximumSelectionCount {
    return self.sourceItems.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    UITableViewCell *messageCell = [self handleMessageCell];
    if (messageCell) {
        return messageCell;
    }
    
    UITableViewCell *loadMoreCell = [self handleLoadMoreCellWithIndexPath:indexPath];
    if (loadMoreCell) {
        return loadMoreCell;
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
