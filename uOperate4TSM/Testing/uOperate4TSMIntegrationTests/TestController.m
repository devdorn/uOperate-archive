//
//  TestController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.12.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "TestController.h"
#import "KIFTestScenario+Common.h"
#import "KIFTestScenario+Library.h"
#import "KIFTestScenario+Path.h"
#import "KIFTestScenario+StoragePool.h"
#import "KIFTestScenario+StoragePoolVolume.h"

#define currentServer  @"Server_2"

@implementation TestController

- (void)initializeScenarios {
    [self addScenario:[KIFTestScenario scenarioToReset]];

//    [self initializeSettingsTests];
//    [self initializeLibraryTests];
//    [self initializePathTests];
//    [self initializeStoragePoolTests];
    [self initializeStoragePoolVolumeTests];
}

#pragma mark - library tests
- (void)initializeLibraryTests {
    [self initializeLibrarySortTests];
    [self initializeLibraryTestsToEnsureActions];
    [self initializeLibraryActionTests];
}

- (void)initializeLibraryTestsToEnsureActions {
    NSString *selectedLibrary = @"Library Name_0";
    NSString *menu = @"Libraries";
    
    // select library menu
    [self addScenario:[KIFTestScenario scenarioToShowOperationItemListForMenueName:menu withServer:currentServer]];

    // check for actions on current library
    [self addScenario:[KIFTestScenario libraryScenarioToTestLibraryTypeDependentActionsWithOperationItem:selectedLibrary]];

    // test for action on library with type Manual
    [self addScenario:[KIFTestScenario libraryScenarioToTestLibraryTypeDependentActionsWithOperationItem:@"Library Name_160"]];
}

- (void)initializeLibrarySortTests {
    /* Test sort */
    
    NSString *menu = @"Libraries";

    // select library menu
    [self addScenario:[KIFTestScenario scenarioToShowOperationItemListForMenueName:menu withServer:currentServer]];
    // sort
    [self addScenario:[KIFTestScenario scenarionToSortListWithName:menu byColumn:@"Primary Mgr." withDirection:SortDirectionDescending]];
    [self addScenario:[KIFTestScenario scenarionToSortListWithName:menu byColumn:@"Library Name" withDirection:SortDirectionAscending]];

}

- (void)initializeLibraryActionTests {
    NSString *menu = @"Libraries";
    
    // select menu
    [self addScenario:[KIFTestScenario scenarioToShowOperationItemListForMenueName:menu withServer:currentServer]];

    NSString *selectedItem;
    
    // ACSLS
    selectedItem = @"Library Name_0";
    [self initializeLibraryScenarioForActionsWithLibrary:selectedItem];
    
    // SCSI
    selectedItem = @"Library Name_10";
    [self initializeLibraryScenarioForActionsWithLibrary:selectedItem];
    
    // 349x
    selectedItem = @"Library Name_100";
    [self initializeLibraryScenarioForActionsWithLibrary:selectedItem];
    
    // Manual (only label)
    selectedItem = @"Library Name_160";
    [self initializeLibraryScenarioForActionsWithLibrary:selectedItem];

}

- (void)initializeLibraryScenarioForActionsWithLibrary:(NSString *)libraryName {
    // test actions
    // Library Name_160 > MANUAL > only label libvolume possible
    if (![libraryName isEqualToString:@"Library Name_160"]) {
        [self addScenario:[KIFTestScenario libraryScenarioToTestPropertiesForAction:@"checkin libvolume"
                                                                  withOperationItem:libraryName]];
        [self addScenario:[KIFTestScenario libraryScenarioToTestPropertiesForAction:@"checkout libvolume"
                                                                  withOperationItem:libraryName]];
        
    }
    [self addScenario:[KIFTestScenario libraryScenarioToTestPropertiesForAction:@"label libvolume"
                                                              withOperationItem:libraryName]];
}

#pragma mark - path tests
- (void)initializePathTests {
    NSString *menu = @"Paths";
    
    // select menu
    [self addScenario:[KIFTestScenario scenarioToShowOperationItemListForMenueName:menu withServer:currentServer]];
    
    NSString *selectedItem;
    
    // desttype DRive
    selectedItem = @"Source Name_0 Destination Name_0";
    [self addScenario:[KIFTestScenario pathScenarioToTestPropertiesForAction:@"update path"
                                                              withOperationItem:selectedItem]];
    
    // desttype LIBRary
    selectedItem = @"Source Name_100 Destination Name_100";
    [self addScenario:[KIFTestScenario pathScenarioToTestPropertiesForAction:@"update path"
                                                              withOperationItem:selectedItem]];
}

#pragma mark - storagepool tests
- (void)initializeStoragePoolTests {
    NSString *menu = @"Storagepools";
    
// select menu
    [self addScenario:[KIFTestScenario scenarioToShowOperationItemListForMenueName:menu withServer:currentServer]];
    
//  check labels
    [self initializeStoragePoolScenariosToTestDetailLabelsForStoragePools];

//  check actions
    [self initializeStoragePoolScenariosToTestActionsForStoragePools];
    
//  check action properties
    [self initializeStoragePoolScenariosToTestActionPropertiesForStoragePools];
}

- (void)initializeStoragePoolScenariosToTestDetailLabelsForStoragePools {
    NSString *selectedItem;
    
    // ensure detail labels
    //  Pooltype primary accessStrategy: seqential
    selectedItem = @"Test_P_S_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDetailLabelsForItem:selectedItem]];
    
    //  Pooltype primary accessStrategy: random
    selectedItem = @"Test_P_R_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDetailLabelsForItem:selectedItem]];
    
    //  Pooltype !primary accessStrategy: seqential
    selectedItem = @"Test_C_S_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDetailLabelsForItem:selectedItem]];
    
    //  Pooltype !primary accessStrategy: random
    selectedItem = @"Test_AD_S_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDetailLabelsForItem:selectedItem]];
}

- (void)initializeStoragePoolScenariosToTestActionsForStoragePools {
    NSString *selectedItem;
    
    //  Pooltype primary
    // dataformat native or nonblock
    // > dataformat !netappdump, !celeradump, !ndmpdum
    selectedItem = @"Test_P_S_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    selectedItem = @"Test_P_S_NONblock";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    
    selectedItem = @"Test_P_R_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    selectedItem = @"Test_P_R_NONblock";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    
    // dataformat !native and !nonblock
    // > dataformat netappdump, celeradump, ndmpdum
    selectedItem = @"Test_P_S_NDMPDump";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    
    selectedItem = @"Test_P_S_NETAPPDump";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    
    selectedItem = @"Test_P_S_CELERADump";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    
    selectedItem = @"Test_P_R_NDMPDump";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    
    selectedItem = @"Test_P_R_NETAPPDump";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    
    selectedItem = @"Test_P_R_CELERADump";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    
    
    //  Pooltype !primary
    selectedItem = @"Test_C_S_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    selectedItem = @"Test_AD_S_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    selectedItem = @"Test_C_R_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    selectedItem = @"Test_AD_R_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    
    
    //  Devclass centera
    selectedItem = @"Test_C_S_NATive_CENTERA";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    selectedItem = @"Test_AD_S_NATive_CENTERA";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    selectedItem = @"Test_P_S_NATive_CENTERA";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    
    selectedItem = @"Test_C_R_NATive_CENTERA";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    selectedItem = @"Test_AD_R_NATive_CENTERA";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    selectedItem = @"Test_P_R_NATive_CENTERA";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestDependentActionsWithOperationItem:selectedItem]];
}

- (void)initializeStoragePoolScenariosToTestActionPropertiesForStoragePools {
    NSString *selectedItem;
    NSString *action;

    action = @"backup storagepool";

    selectedItem = @"Test_P_R_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestPropertiesForAction:action withOperationItem:selectedItem]];
    selectedItem = @"Test_P_S_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestPropertiesForAction:action withOperationItem:selectedItem]];

    action = @"copy active data";
    
    selectedItem = @"Test_P_R_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestPropertiesForAction:action withOperationItem:selectedItem]];
    selectedItem = @"Test_P_S_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestPropertiesForAction:action withOperationItem:selectedItem]];
    
    action = @"restore storagepool";

    selectedItem = @"Test_P_S_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestPropertiesForAction:action withOperationItem:selectedItem]];

    action = @"update storagepool";
    
    // POOLTYPE=PRimary, ACCESS_STRATEGY=random
    selectedItem = @"Test_P_R_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestPropertiesForAction:action withOperationItem:selectedItem]];
    selectedItem = @"Test_P_R_NDMPDump";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestPropertiesForAction:action withOperationItem:selectedItem]];

    // POOLTYPE=PRimary, ACCESS_STRATEGY=sequential
    selectedItem = @"Test_P_S_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestPropertiesForAction:action withOperationItem:selectedItem]];
    selectedItem = @"Test_P_S_NONblock";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestPropertiesForAction:action withOperationItem:selectedItem]];
    selectedItem = @"Test_P_S_NDMPDump";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestPropertiesForAction:action withOperationItem:selectedItem]];
    selectedItem = @"Test_P_S_NETAPPDump";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestPropertiesForAction:action withOperationItem:selectedItem]];
    selectedItem = @"Test_P_S_CELERADump";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestPropertiesForAction:action withOperationItem:selectedItem]];
    selectedItem = @"Test_P_S_NATive_FILE";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestPropertiesForAction:action withOperationItem:selectedItem]];
    selectedItem = @"Test_P_S_NATive_CENTERA";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestPropertiesForAction:action withOperationItem:selectedItem]];

    // Copy and Active data Storagepool
    selectedItem = @"Test_C_S_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestPropertiesForAction:action withOperationItem:selectedItem]];
    selectedItem = @"Test_AD_S_NATive";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestPropertiesForAction:action withOperationItem:selectedItem]];
    selectedItem = @"Test_C_S_NATive_FILE";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestPropertiesForAction:action withOperationItem:selectedItem]];
    selectedItem = @"Test_AD_S_NATive_FILE";
    [self addScenario:[KIFTestScenario storagePoolScenarioToTestPropertiesForAction:action withOperationItem:selectedItem]];
}

#pragma mark - storagepool volume tests

- (void)initializeStoragePoolVolumeTests {
    NSString *menu = @"Storagepool Volumes";
    
    // select menu of storagePools
    [self addScenario:[KIFTestScenario scenarioToShowOperationItemListForMenueName:menu withServer:currentServer]];

    //  check labels
    [self initializeStoragePoolVolumeScenariosToTestDetailLabelsForStoragePoolVolumes];
    
    //  check actions
    [self initializeStoragePoolVolumeScenariosToTestActionsForStoragePoolVolumes];
    
    //  check action properties
    [self initializeStoragePoolVolumeScenariosToTestActionPropertiesForStoragePoolVolumes];
}

- (void)initializeStoragePoolVolumeScenariosToTestDetailLabelsForStoragePoolVolumes {
    NSString *selectedItem;
    NSString *firstItem = @"Test_Vol1:STG:";
    
    // DevClass = 3592
    NSString *storagePool = @"Test_P_S_NATive";
    // select storage pool
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToSelectStoragePool:storagePool]];
    // ensure detail labels
    selectedItem = [NSString stringWithFormat:@"%@%@", firstItem, storagePool];
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToTestDetailLabelsForItem:selectedItem]];
    // go back
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToGoBackToStoragePools]];

    // DevClass = LTO
    storagePool = @"Test_P_R_NATive";
    // select storage pool
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToSelectStoragePool:storagePool]];
    // ensure detail labels
    selectedItem = [NSString stringWithFormat:@"%@%@", firstItem, storagePool];
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToTestDetailLabelsForItem:selectedItem]];
    // go back
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToGoBackToStoragePools]];
    
    // No Devclass LTO or 3592
    storagePool = @"Test_P_S_NONblock";
    // select storage pool
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToSelectStoragePool:storagePool]];
    // ensure detail labels
    selectedItem = [NSString stringWithFormat:@"%@%@", firstItem, storagePool];
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToTestDetailLabelsForItem:selectedItem]];
    // go back
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToGoBackToStoragePools]];
}

- (void)initializeStoragePoolVolumeScenariosToTestActionsForStoragePoolVolumes {
    NSString *selectedItem;
    NSString *firstItem = @"Test_Vol1:STG:";
    NSString *storagePool;
    
    // reclamationType = @"SNAPlock"
    storagePool = @"Test_P_S_NATive";
    // select storage pool
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToSelectStoragePool:storagePool]];
    selectedItem = [NSString stringWithFormat:@"%@%@", firstItem, storagePool];
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    // go back
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToGoBackToStoragePools]];

    // !reclamationType = @"SNAPlock" and DataFormat NonBlock
    storagePool = @"Test_P_S_NONblock";
    // select storage pool
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToSelectStoragePool:storagePool]];
    selectedItem = [NSString stringWithFormat:@"%@%@", firstItem, storagePool];;
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    // go back
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToGoBackToStoragePools]];
    
    // No DataFormat Nativ or NonBlock
    storagePool = @"Test_P_S_NDMPDump";
    // select storage pool
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToSelectStoragePool:storagePool]];
    selectedItem = [NSString stringWithFormat:@"%@%@", firstItem, storagePool];
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    // go back
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToGoBackToStoragePools]];
    
    // non Primary!
    storagePool = @"Test_C_S_NATive";
    // select storage pool
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToSelectStoragePool:storagePool]];
    selectedItem = [NSString stringWithFormat:@"%@%@", firstItem, storagePool];
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    // go back
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToGoBackToStoragePools]];
    
    // primary random
    storagePool = @"Test_P_R_NONblock";
    // select storage pool
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToSelectStoragePool:storagePool]];
    selectedItem = [NSString stringWithFormat:@"%@%@", firstItem, storagePool];
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    // go back
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToGoBackToStoragePools]];
    
    //  Devclass centera
    storagePool = @"Test_C_S_NATive_CENTERA";
    // select storage pool
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToSelectStoragePool:storagePool]];
    selectedItem = [NSString stringWithFormat:@"%@%@", firstItem, storagePool];
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    // go back
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToGoBackToStoragePools]];
    
    // NO Selection
    // select storage pool
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToSelectStoragePool:storagePool]];
    selectedItem = nil;
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToTestDependentActionsWithOperationItem:selectedItem]];
    // go back
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToGoBackToStoragePools]];
}

- (void)initializeStoragePoolVolumeScenariosToTestActionPropertiesForStoragePoolVolumes {
    NSString *selectedItem;
    NSString *action;
    NSString *firstItem = @"Test_Vol1:STG:";
    NSString *storagePool;

    // define volume is curently not available, because we connot test without selecting an item (yet)!

    action = @"define volume";
    
    // primary
    // to test volume name we have to check different deviceclasses
    // NO File/Disk > no Numberofvolumes
    storagePool = @"Test_P_S_NATive";
    // select storage pool
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToSelectStoragePool:storagePool]];
    selectedItem = [NSString stringWithFormat:@"%@%@", firstItem, storagePool];
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToTestPropertiesForAction:action withOperationItem:selectedItem nonSelect:YES]];
    // go back
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToGoBackToStoragePools]];
    
    // DeviceType File
    storagePool = @"Test_C_R_NATive_FILE";
    // select storage pool
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToSelectStoragePool:storagePool]];
    selectedItem = [NSString stringWithFormat:@"%@%@", firstItem, storagePool];
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToTestPropertiesForAction:action withOperationItem:selectedItem nonSelect:YES]];
    // go back
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToGoBackToStoragePools]];
    

    action = @"update volume";
    
    // primary
    storagePool = @"Test_P_S_NATive";
    // select storage pool
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToSelectStoragePool:storagePool]];
    selectedItem = [NSString stringWithFormat:@"%@%@", firstItem, storagePool];
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToTestPropertiesForAction:action withOperationItem:selectedItem]];
    // go back
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToGoBackToStoragePools]];
    
    // copy
    storagePool = @"Test_C_S_NATive";
    // select storage pool
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToSelectStoragePool:storagePool]];
    selectedItem = [NSString stringWithFormat:@"%@%@", firstItem, storagePool];
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToTestPropertiesForAction:action withOperationItem:selectedItem]];
    // go back
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToGoBackToStoragePools]];
    
    
    action = @"restore volume";
    storagePool = @"Test_P_S_NATive";
    // select storage pool
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToSelectStoragePool:storagePool]];
    selectedItem = [NSString stringWithFormat:@"%@%@", firstItem, storagePool];
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToTestPropertiesForAction:action withOperationItem:selectedItem]];
    // go back
    [self addScenario:[KIFTestScenario storagePoolVolumeScenarioToGoBackToStoragePools]];
}

#pragma mark - settings test
- (void)initializeSettingsTests {
    [self addScenario:[KIFTestScenario scenarioToTestSettingsPopUp]];
}

@end
