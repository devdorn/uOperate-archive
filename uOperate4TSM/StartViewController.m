//
//  StartViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 15.08.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "StartViewController.h"
#import "AppDelegate.h"
#import "UIView+Size.h"

@implementation StartViewController

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) {
        // Custom initialization
        self.view.backgroundColor = [UIColor redColor];
        self.title = @"Login";
    }
    return self;
}

-(void)viewDidAppear:(BOOL)animated {
//    XLog();
    [super viewDidAppear:animated];
    // TODO: check authentication
//    XLog(@"dummy = %@", [Common localizedBoolean:dummy]);
//    dummy = YES;
    if (!dummy) {
        LogInViewController *loginController = [[LogInViewController alloc] init];
        loginController.delegate = self;
        loginController.modalPresentationStyle = UIModalPresentationFormSheet;
        [self presentViewController:loginController animated:YES completion:NULL];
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

#pragma mark - LogInViewControllerDelegate

- (void)logInViewController:(LogInViewController *)logInViewController didFinishLogin:(id)token {
    XLog();
    
    dummy = YES;
    
    [self dismissViewControllerAnimated:YES completion:^{
        // TODO: do we need the token at this point? Better be only in login controller?
        // TODO: check, if we have server configured / check anything we need to run the application
        // if everthing is ok, tell delegate
        BOOL result;
        result = (token != nil);
        if (result) {
            [self didFinishedStartSequence];
        } else {
            // Error!
        }
    }];
}



#pragma mark -
- (void)viewDidUnload {
    [super viewDidUnload];
    // Release any retained subviews of the main view.
}

-(void)dealloc {
    self.delegate = nil;
}

@end
