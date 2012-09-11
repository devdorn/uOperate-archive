//
//  StartViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 15.08.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "StartViewController.h"
#import "OperationsStore.h"
#import "SettingsStoreUserDefaults.h"

// DUMMY
#import "CredentialStore.h"

@implementation StartViewController

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) {
        // Custom initialization
        self.view.backgroundColor = [UIColor redColor];
        self.title = @"Start!";
    }
    return self;
}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];

    // DUMMY!!!
    [self didFinishedStartSequence];
    
    //[[CredentialStore sharedStore] resetCredentials];
    
    // TODO: check registration
    // for now, we only set a flag
//    BOOL registered = [[SettingsStoreUserDefaults sharedStore] boolForKey:@"uOperateRegistered"];
//    if(!registered) {
//        [self checkRegistration];
//    } else {
//        [self didFinishedStartSequence];
//    }
    
    // TODO: check authentication
    // [self checkAuthentication];
}


- (void)checkRegistration {
    if (YES) {
        RegistrationViewController *registrationController = [[RegistrationViewController alloc] init];
        registrationController.modalPresentationStyle = UIModalPresentationFormSheet;
        registrationController.delegate = self;
        [self presentViewController:registrationController animated:YES completion:NULL];
    }
}

- (void)checkAuthentication {
    dummy = YES;
    if (!dummy) {
//        AuthenticationController *loginController = [[AuthenticationController alloc] init];
//        loginController.delegate = self;
//        loginController.modalPresentationStyle = UIModalPresentationFormSheet;
//        [self presentViewController:loginController animated:YES completion:NULL];
    } else {
        [self checkServer];
    }
}

- (void)checkServer {
    NSMutableArray *localServers = [[OperationsStore sharedStore]fetchLocalServerList];
    
    if (localServers.count == 0) {
        ServerListViewController *serverController = [[ServerListViewController alloc]
                                                      initWithSelectedServers:localServers
                                                      andStyle:UITableViewStylePlain];
        serverController.delegate = self;
        
        UINavigationController *navController = [[UINavigationController alloc] initWithRootViewController:serverController];
        [navController setModalPresentationStyle:UIModalPresentationFormSheet];
        [self presentViewController:navController animated:YES completion:NULL];
    } else {
        [self didFinishedStartSequence];
    }
}

- (void)didFinishedStartSequence {
    if (self.delegate
        && [self.delegate conformsToProtocol:@protocol(StartViewControllerDelegate)]
        && [self.delegate respondsToSelector:@selector(startViewControllerDidFinishStartSequence:)]) {
        [self.delegate startViewControllerDidFinishStartSequence:self];
    }
}

#pragma mark - RegistrationViewControllerDelegate
- (void)registrationViewController:(RegistrationViewController *)registrationViewController didRegisterWithResult:(BOOL)result {

    // TODO
    XLog(@"Result = %@", [Common localizedBoolean:result]);

    if (result) {
        [self dismissViewControllerAnimated:YES completion:NULL];
    }
}

#pragma mark - LogInViewControllerDelegate

- (void)logInViewController:(AuthenticationViewController *)logInViewController didFinishLogin:(id)token {
//    XLog();
    
    dummy = YES;
    
    [self dismissViewControllerAnimated:YES completion:^{
        // TODO: do we need the token at this point? Better be only in login controller?
        // TODO: check, if we have server configured / check anything we need to run the application
        // if everthing is ok, tell delegate
        BOOL result;
        result = (token != nil);
        if (result) {
            [self checkServer];
        } else {
            // Error!
        }
    }];
}


#pragma mark - ServerListViewControllerDelegate

- (void)serverlistViewController:(ServerListViewController *)serverListViewController changedServerSelection:(BOOL)changed {
    NSMutableArray *localServers = [[OperationsStore sharedStore]fetchLocalServerList];
    
    if (localServers.count > 0) {
        [self dismissViewControllerAnimated:YES completion:^{
            [self didFinishedStartSequence];
        }];
    }
}

#pragma mark -
- (void)viewDidUnload {
    [super viewDidUnload];
    self.delegate = nil;
}


@end
