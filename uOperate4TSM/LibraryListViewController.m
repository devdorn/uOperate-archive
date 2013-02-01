//
//  LibraryListViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 17.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "LibraryListViewController.h"
#import "OperationsStore.h"
#import "Library.h"
#import "OperationItemCell.h"
#import "TsmServer.h"
#import "SVProgressHUD.h"

#import "OperationItemAction.h"
#import "OperationItemActionParameterGroup.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"
#import "OperationItemActionParameterComplexValue.h"

@implementation LibraryListViewController

- (id)init {
    self = [super init];
    if (self) {
        self.sourceItemClass = [Library class];
        self.title = [Common localizedString:@"Libraries" withLocalisationPrefix:@"LibraryListViewController"];
        [self initSortView];
    }
    return self;
}

#pragma mark - Validation

- (BOOL)evaluateCheckinLibVolAction:(OperationItemAction *)operationItemAction {
    BOOL result = YES;
    OperationItemActionParameter *parameterToValidate;
    Library *library = ((Library *)[operationItemAction.operationItems objectAtIndex:0]);
    
    parameterToValidate = [operationItemAction operationItemActionParameterForName:@"SEARCH"];
    if (parameterToValidate) {
        // Library type handling at this point only for better testability ("should" never be possible to get bulk for none SCSI Libraries)
        // and in this case we don't have pre-defined values, so the type check isn't done on creation of the actions (operationItemActionsForOperationItems...)
        if ([Common string:parameterToValidate.parameterValue.operationItemActionParameterValue.content isEqualToString:@"Bulk"]
            && ![Common string:library.libraryType isEqualToString:@"SCSI"]) {
            parameterToValidate.parameterValue = nil;
        }
    }
    
    // volume_name: only if SEARCH=No/not set
    parameterToValidate = [operationItemAction operationItemActionParameterForName:@"volume_name"];
    if (parameterToValidate) {
        OperationItemActionParameter *searchParam = [operationItemAction operationItemActionParameterForName:@"SEARCH"];
        NSString *searchValue = searchParam.parameterValue.operationItemActionParameterValue.content;
        if (searchParam.hasValidParameterValue
            && searchValue
            && ![Common string:searchValue isEqualToString:@"No"]) {
            parameterToValidate.parameterValue = nil;
            parameterToValidate.hidden = YES;
            parameterToValidate.validParameterValue = YES;
        } else {
            parameterToValidate.hidden = NO;
            // we need a value
            parameterToValidate.validParameterValue = (parameterToValidate.parameterValue.operationItemActionParameterValue != nil);
            result &= parameterToValidate.validParameterValue;
        }
    }
    
    // Owner: Status=Scratch / Search=Yes/Bulk not possibble
    parameterToValidate = [operationItemAction operationItemActionParameterForName:@"OWNer"];
    if (parameterToValidate) {
        OperationItemActionParameter *searchParam = [operationItemAction operationItemActionParameterForName:@"SEARCH"];
        OperationItemActionParameter *statusParam = [operationItemAction operationItemActionParameterForName:@"STATus"];
        if (searchParam.hasValidParameterValue
            && statusParam.hasValidParameterValue
            && ([Common string:searchParam.parameterValue.operationItemActionParameterValue.content isEqualToString:@"Yes"]
                || [Common string:searchParam.parameterValue.operationItemActionParameterValue.content isEqualToString:@"Bulk"]
                || [Common string:searchParam.parameterValue.operationItemActionParameterValue.content isEqualToString:@"SCRatch"])) {
            parameterToValidate.parameterValue = nil;
            parameterToValidate.hidden = YES;
        } else {
            parameterToValidate.hidden = NO;
        }
    }
    
    // CHECKLabel
    parameterToValidate = [operationItemAction operationItemActionParameterForName:@"CHECKLabel"];
    if (parameterToValidate) {
        // No and SEARCH=Yes/Bulk not for libraries typ SCSI
        if ([Common string:library.libraryType isEqualToString:@"SCSI"]) {
            OperationItemActionParameter *searchParam = [operationItemAction operationItemActionParameterForName:@"SEARCH"];
            [parameterToValidate operationItemActionValueWithContent:@"No" isVisible:
             !(searchParam.hasValidParameterValue &&
               ([Common string:searchParam.parameterValue.operationItemActionParameterValue.content isEqualToString:@"Yes"]
                ||
                [Common string:searchParam.parameterValue.operationItemActionParameterValue.content isEqualToString:@"Bulk"]))];
        }
        
        // Yes and STATus=CLEaner not possible
        OperationItemActionParameter *statusParam = [operationItemAction operationItemActionParameterForName:@"STATus"];
        [parameterToValidate operationItemActionValueWithContent:@"Yes" isVisible:
         ! (statusParam.hasValidParameterValue
            && [Common string:statusParam.parameterValue.operationItemActionParameterValue.content isEqualToString:@"CLEaner"])];
    }
    
    // SWAP: only with volume_name
    parameterToValidate = [operationItemAction operationItemActionParameterForName:@"SWAP"];
    if (parameterToValidate) {
        OperationItemActionParameter *volumeName = [operationItemAction operationItemActionParameterForName:@"volume_name"];
        parameterToValidate.hidden = !(volumeName.hasValidParameterValue
                                       && volumeName.parameterValue.operationItemActionParameterValue.content);
    }
    
    return result;
}

- (BOOL)evaluateLabelLibVolAction:(OperationItemAction *)operationItemAction {
    BOOL result = YES;
    OperationItemActionParameter *parameterToValidate;

    // SEARCH: VOLRange or VOLList is mandatory
    parameterToValidate = [operationItemAction operationItemActionParameterForName:@"SEARCH"];
    if (parameterToValidate) {
        if (parameterToValidate.parameterValue.operationItemActionParameterValue.content) {
            NSArray *parameterParts = [parameterToValidate.parameterValue.operationItemActionParameterValue.content componentsSeparatedByString:(@" ")];
            parameterToValidate.validParameterValue = (parameterParts.count == 2);
            result &= parameterToValidate.validParameterValue;
        } else {
            parameterToValidate.validParameterValue = YES;
            result &= parameterToValidate.validParameterValue;
        }
    }
    
    // volume_name: only if SEARCH=not set
    // here we have kinda problem, we have to check, if search is still valid
    parameterToValidate = [operationItemAction operationItemActionParameterForName:@"volume_name"];
    if (parameterToValidate) {
        OperationItemActionParameter *searchParam = [operationItemAction operationItemActionParameterForName:@"SEARCH"];
        if (searchParam.hasValidParameterValue && searchParam.parameterValue.operationItemActionParameterValue.content) {
            parameterToValidate.parameterValue = nil;
            parameterToValidate.hidden = YES;
            parameterToValidate.validParameterValue = YES;
        } else {
            parameterToValidate.hidden = NO;
            // we need a value ??
            parameterToValidate.validParameterValue = (parameterToValidate.parameterValue.operationItemActionParameterValue.content != nil);
            result &= parameterToValidate.validParameterValue;
        }
    }
    
    return result;
}

#pragma mark - OperationItemActionParametersViewControllerDelegate
- (BOOL)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController evaluateOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction withChangedParameter:(OperationItemActionParameter *)parameter{
    // Attention parameter value would be cleaned if !parameter.hasValidParameterValue
    // and therefore the parameter has NO Value. But this happens after evaluating in this method.
    // This means, that the current parameter value maybe only temporary, so always check
    // hasValidParameterValue if you want to work with parameter values!
    
    BOOL result = YES;
    
    // ### checkin libvolume ###
    if ([Common string:operationItemAction.name isEqualToString:@"CHECKIn LIBVolume"]) {
        result &= [self evaluateCheckinLibVolAction:operationItemAction];
    }
    
    // ### checkout libvolume ###
    // no validation
    
    // ### checkin libvolume ###
    if ([Common string:operationItemAction.name isEqualToString:@"LABEL LIBVolume"]) {
        result &= [self evaluateLabelLibVolAction:operationItemAction];
    }
    
    return result;
}


- (void)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController needsDataForOperationItemActionParameter:(OperationItemActionParameter *)parameter
                              withBlock:(void (^)(id data, NSError * error))block {
    
    if ([Common string:parameter.dataSourceKey isEqualToString:kDataSourceKeyServerList]) {
        [[OperationsStore sharedStore] loadServersWithRequestIdentifier:self
                                                          andBlock:^(id data, NSError *error)
         {
             block(data, error);
         }];
    } else {
        block(nil, [self errorForWrongDataSourceKey:parameter.dataSourceKey]);
    }
}

#pragma mark - TableView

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
    
    Library *library = [[self sourceItems] objectAtIndex:[indexPath row]];
    cell.accessibilityLabel = library.title;
    cell.accessibilityValue = [Common accessibilityValueForObject:library staticValue:nil];
    
    [[cell headlineLabel]setText:[library libraryName]];
    [cell setHideProcessIndicatorButton:!library.hasRunningProcesses];

    NSMutableArray *subline1Texts = [[NSMutableArray alloc]initWithObjects:[library libraryType], [library primaryLibMgr], [library externalMgr], nil];
    [[cell subline1Label]setText:[subline1Texts componentsJoinedByString:@", "]];
    
    [[cell subline2Label]setText:[library librarySerial]];
    
    if ([[self selectedItems] containsObject:library]) {
        [self selectCell:cell];
    } else {
        [cell setAccessoryType:UITableViewCellAccessoryNone];    
        [self deselectCell:cell];
    }
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if ([self handleLoadMoreActionWithIndexPath:indexPath]) {
        return;
    }

    Library *selectedItem = [[self sourceItems] objectAtIndex:indexPath.row];
    
    [self selectTableViewCellForCurrentItem:selectedItem
                    forMaxiumSelectionCount:1
                                atIndexPath:indexPath];
    
    // Update status bar
    [self updateStatusBarItemStatistic];

    self.currentActions = [self operationItemActionsForSelectedOperationItems];
    [self enableActionButton:([self.currentActions count] > 0)];
}

@end
