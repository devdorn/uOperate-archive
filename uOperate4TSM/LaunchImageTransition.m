//
//  LaunchImageTransition.m
//  Created by http://github.com/iosdeveloper
//

// TODO: make it work!!

#import "LaunchImageTransition.h"

@implementation LaunchImageTransition

- (id)initWithViewController:(UIViewController *)controller animation:(UIModalTransitionStyle)transition {
	return [self initWithViewController:controller animation:transition delay:0.0];
}

- (id)initWithViewController:(UIViewController *)controller animation:(UIModalTransitionStyle)transition delay:(NSTimeInterval)seconds {
	self = [super init];
	
	if (self) {
		NSDictionary *infoDictionary = [[NSBundle mainBundle] infoDictionary];
		
		NSString *launchImageFile = [infoDictionary objectForKey:@"UILaunchImageFile"];
		
		NSString *launchImageFileSpecific = ((Common.isIPad) ?
        [infoDictionary objectForKey:@"UILaunchImageFile~ipad"]
        :[infoDictionary objectForKey:@"UILaunchImageFile~iphone"]);
        
		if (launchImageFile != nil) {
			[self.view addSubview:[[UIImageView alloc] initWithImage:[UIImage imageNamed:launchImageFile]]];
		} else if (launchImageFileSpecific != nil) {
			[self.view addSubview:[[UIImageView alloc] initWithImage:[UIImage imageNamed:launchImageFileSpecific]]];
		} else {
			[self.view addSubview:[[UIImageView alloc] initWithImage:[UIImage imageNamed:@"Default.png"]]];
		}
		
		[controller setModalTransitionStyle:transition];
		
		[NSTimer scheduledTimerWithTimeInterval:seconds target:self selector:@selector(timerFireMethod:) userInfo:controller repeats:NO];
	}
	
	return self;
}

- (void)timerFireMethod:(NSTimer *)theTimer {
    [self presentViewController:[theTimer userInfo] animated:YES completion:NULL];
}

@end