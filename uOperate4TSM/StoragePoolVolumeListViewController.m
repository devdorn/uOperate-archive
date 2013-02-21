//
//  StoragePoolVolumeListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 21.02.13.
//  Copyright (c) 2013 UrwTec GmbH. All rights reserved.
//

#import "StoragePoolVolumeListViewController.h"
#import "StoragePoolVolume.h"

@implementation StoragePoolVolumeListViewController

- (id)initWithStoragePool:(StoragePool *)storagePool {
    self = [super init];
    if (self) {
        self.currentStoragePool = storagePool;
        self.sourceItemClass = [StoragePoolVolume class];
        self.title =
        [NSString stringWithFormat:@"%@ (%@)",[Common localizedString:@"StoragePoolVolumes"
         withLocalisationPrefix:@"StoragePoolVolumeListViewController"], storagePool.storagePoolName];
        
        [self initSortView];
    }
    return self;
}

#pragma mark - OperationItemActionParametersViewControllerDelegate

- (BOOL)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController evaluateOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction withChangedParameter:(OperationItemActionParameter *)parameter{
    
    BOOL result = YES;
    return result;
}

#pragma mark - TableView

- (NSInteger)maximumSelectionCount {
    return [self.sourceItems count];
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
    
    StoragePoolVolume *storagePoolVolume = [[self sourceItems] objectAtIndex:[indexPath row]];
    cell.accessibilityLabel = storagePoolVolume.title;
    cell.accessibilityValue = [Common accessibilityValueForObject:storagePoolVolume staticValue:nil];
    
    NSMutableArray *headlineTexts = [[NSMutableArray alloc]initWithObjects:storagePoolVolume.storagePoolName, storagePoolVolume.volumeName, nil];
    [[cell headlineLabel]setText:[headlineTexts componentsJoinedByString:@", "]];
    
//    NSMutableArray *subline1Texts = [[NSMutableArray alloc]initWithObjects:storagePoolVolume.??, storagePoolVolume.?? ,nil];
//    [[cell subline1Label]setText:[subline1Texts componentsJoinedByString:@", "]];
//    
//    NSMutableArray *subline2Texts = [[NSMutableArray alloc]initWithObjects:storagePoolVolume.??, storagePoolVolume.??, nil];
//    [[cell subline2Label]setText:[subline2Texts componentsJoinedByString:@", "]];
    
    if ([[self selectedItems] containsObject:storagePoolVolume]) {
        [self selectCell:cell];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];
        [self deselectCell:cell];
    }
    
    return cell;
}

@end
