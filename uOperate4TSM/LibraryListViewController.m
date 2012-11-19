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
#import "KeyLabelValue.h"
#import "Server.h"
#import "SVProgressHUD.h"

#import "OperationItemActionParametersViewController.h"
#import "OperationItemAction.h"
#import "OperationItemActionParameterGroup.h"
#import "OperationItemActionParameter.h"
#import "OperationItemActionParameterValue.h"
#import "OperationItemActionParameterComplexValue.h"

@implementation LibraryListViewController

- (id)init {
    self = [super init];
    if (self) {
        self.title = [Common localizedString:@"Libraries" withLocalisationPrefix:@"LibraryListViewController"];
        self.sortItems = [Library entitySortColumnTitles];
        [[self sortView] setSortItems:self.sortItems];
    }
    return self;
}

- (void)fetchOperationItemsWithBlock:(void (^)(id data))block {
    [SVProgressHUD show];
    [[OperationsStore sharedStore] loadLibrariesForServer:self.currentServer
                                 withRequestIdentifier:self
                                              andBlock:^(id data, NSError *error) {
          if (!error) {
              [SVProgressHUD dismiss];
              if (block) {
                  block(data);
              }
          } else {
              [SVProgressHUD dismiss];
              UTAlertView *alert = [[UTAlertView alloc]initSimpleErrorDialogWithMessage:[error localizedDescription] onOk:^{
                  if (block) {
                      block(data);
                  }
              }];
              [alert show];
          }
      }];
    
    //return [[OperationsStore sharedStore]fetchLibrariesForServer:self.currentServer];
}


- (NSArray *)operationItemActionsForSelectedOperationItems {
    if (!self.currentActions) {
        self.currentActions = [[NSArray alloc] init];
        self.currentActions = [Library operationItemActionsForOperationItems:[self selectedItems] 
                                                                andVersion:[[self currentServer] version]];
    }
    return self.currentActions;
} 

#pragma mark - SortViewDelegate

- (void)sortView:(SortView *)sortView didSelectSortItemAtIndex:(NSInteger)index withDirection:(SortDirection)sortDirection{
    [super sortView:sortView didSelectSortItemAtIndex:index withDirection:sortDirection];
    KeyLabelValue *item = [self.sortItems objectAtIndex:index];
    if (item) {
        [[self sourceItems] sortUsingDescriptors:[Library sortDescriptorsForKey:[item key] sortDirection:sortDirection]];
        [[self tableView] reloadData];
    }       
}

- (NSString *)keyPrefixForSavedSortParameters {
    return @"Library";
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
        if ([parameterToValidate.parameterValue.operationItemActionParameterValue.content isEqualToString:@"Bulk"]
            && ![library.libraryType isEqualToString:@"SCSI"]) {
            parameterToValidate.parameterValue = nil;
        }
    }
    
    // volume_name: only if SEARCH=No/not set
    parameterToValidate = [operationItemAction operationItemActionParameterForName:@"volume_name"];
    if (parameterToValidate) {
        OperationItemActionParameter *searchParam = [operationItemAction operationItemActionParameterForName:@"SEARCH"];
        NSString *searchValue = searchParam.parameterValue.operationItemActionParameterValue.content;
        if (searchParam.hasValidParameterValue && searchValue && ![searchValue isEqualToString:@"No"]) {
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
            && ([searchParam.parameterValue.operationItemActionParameterValue.content isEqualToString:@"Yes"]
                || [searchParam.parameterValue.operationItemActionParameterValue.content isEqualToString:@"Bulk"]
                || [statusParam.parameterValue.operationItemActionParameterValue.content isEqualToString:@"SCRatch"])) {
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
        if ([library.libraryType isEqualToString:@"SCSI"]) {
            OperationItemActionParameter *searchParam = [operationItemAction operationItemActionParameterForName:@"SEARCH"];
            [parameterToValidate operationItemActionValueWithContent:@"No" isVisible:
             !(searchParam.hasValidParameterValue &&
               ([searchParam.parameterValue.operationItemActionParameterValue.content isEqualToString:@"Yes"]
               || [searchParam.parameterValue.operationItemActionParameterValue.content isEqualToString:@"Bulk"]))];
        }
        
        // Yes and STATus=CLEaner not possible
        OperationItemActionParameter *statusParam = [operationItemAction operationItemActionParameterForName:@"STATus"];
        [parameterToValidate operationItemActionValueWithContent:@"Yes" isVisible:
         ! (statusParam.hasValidParameterValue
            && [statusParam.parameterValue.operationItemActionParameterValue.content isEqualToString:@"CLEaner"])];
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

- (void)operationItemActionParametersViewController:(OperationItemActionParametersViewController *)actionParametersViewController didChangeOperationItemActionParametersOfOperationItemAction:(OperationItemAction *)operationItemAction {
    
    if (operationItemAction) {
        [operationItemAction saveChoosenParameterValuesAsUserDefault];
        // DO something
        //        XLog(@"Done with operationItemAction %@", [operationItemAction name]);
    } else {
        //        XLog(@"Cancel");
    }
    
    [self dismissModalViewControllerAnimated:YES];
}


#pragma mark - TableView

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (self.hasNoResults) {
        return self.emptyResultCell;
    }
    
    OperationItemCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    [cell setDelegate:self];
    
    // DUMMY!!
    if (indexPath.row % 2 == 0) {
       [cell setHideProcessIndicatorButton:YES]; 
    } else {
       [cell setHideProcessIndicatorButton:NO];  
    }
    
    Library *library = [[self sourceItems] objectAtIndex:[indexPath row]];
    [[cell headlineLabel]setText:[library libraryName]];
    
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
    //    UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
    Library *selectedLibrary = [[self sourceItems] objectAtIndex:indexPath.row];
    
    [self selectTableViewCellForCurrentItem:selectedLibrary forMaxiumSelectionCount:1 atIndexPath:indexPath];
    
    // Update status bar
    [self updateStatusBarItemStatistic];

    // TODO: Async!
    self.currentActions = nil;
    self.currentActions = [self operationItemActionsForSelectedOperationItems];
    [self enableActionButton:([self.currentActions count] > 0)];
}

@end
