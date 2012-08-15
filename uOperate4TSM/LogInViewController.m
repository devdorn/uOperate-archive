//
//  LogInViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 15.08.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "LogInViewController.h"

@implementation LogInViewController

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil {
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) {
        // Custom initialization
    }
    return self;
}

- (void)viewDidLoad{
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.
}

- (IBAction)logIn:(id)sender {
    // TODO: authenticate against server
    
    // dummy!
    id token = [[NSObject alloc] init];
    if (self.delegate
        && [self.delegate conformsToProtocol:@protocol(LogInViewControllerDelegate)]
        && [self.delegate respondsToSelector:@selector(logInViewController:didFinishLogin:)]) {
        [self.delegate logInViewController:self didFinishLogin:token];
    }
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    if (Common.isIPad) {
        return YES;
    }
    return interfaceOrientation == UIInterfaceOrientationPortrait;
}


-(void)dealloc {
    self.logInButton = nil;
    self.delegate = nil;
}

@end
