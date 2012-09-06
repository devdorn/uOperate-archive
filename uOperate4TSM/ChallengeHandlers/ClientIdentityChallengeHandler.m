/*
    File:       ClientIdentityChallengeHandler.m

    Contains:   Handles HTTPS client identity challenges.

    Written by: DTS

    Copyright:  Copyright (c) 2011 Apple Inc. All Rights Reserved.

    Disclaimer: IMPORTANT: This Apple software is supplied to you by Apple Inc.
                ("Apple") in consideration of your agreement to the following
                terms, and your use, installation, modification or
                redistribution of this Apple software constitutes acceptance of
                these terms.  If you do not agree with these terms, please do
                not use, install, modify or redistribute this Apple software.

                In consideration of your agreement to abide by the following
                terms, and subject to these terms, Apple grants you a personal,
                non-exclusive license, under Apple's copyrights in this
                original Apple software (the "Apple Software"), to use,
                reproduce, modify and redistribute the Apple Software, with or
                without modifications, in source and/or binary forms; provided
                that if you redistribute the Apple Software in its entirety and
                without modifications, you must retain this notice and the
                following text and disclaimers in all such redistributions of
                the Apple Software. Neither the name, trademarks, service marks
                or logos of Apple Inc. may be used to endorse or promote
                products derived from the Apple Software without specific prior
                written permission from Apple.  Except as expressly stated in
                this notice, no other rights or licenses, express or implied,
                are granted by Apple herein, including but not limited to any
                patent rights that may be infringed by your derivative works or
                by other works in which the Apple Software may be incorporated.

                The Apple Software is provided by Apple on an "AS IS" basis. 
                APPLE MAKES NO WARRANTIES, EXPRESS OR IMPLIED, INCLUDING
                WITHOUT LIMITATION THE IMPLIED WARRANTIES OF NON-INFRINGEMENT,
                MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, REGARDING
                THE APPLE SOFTWARE OR ITS USE AND OPERATION ALONE OR IN
                COMBINATION WITH YOUR PRODUCTS.

                IN NO EVENT SHALL APPLE BE LIABLE FOR ANY SPECIAL, INDIRECT,
                INCIDENTAL OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED
                TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE,
                DATA, OR PROFITS; OR BUSINESS INTERRUPTION) ARISING IN ANY WAY
                OUT OF THE USE, REPRODUCTION, MODIFICATION AND/OR DISTRIBUTION
                OF THE APPLE SOFTWARE, HOWEVER CAUSED AND WHETHER UNDER THEORY
                OF CONTRACT, TORT (INCLUDING NEGLIGENCE), STRICT LIABILITY OR
                OTHERWISE, EVEN IF APPLE HAS BEEN ADVISED OF THE POSSIBILITY OF
                SUCH DAMAGE.

*/

#import "ClientIdentityChallengeHandler.h"
#import "CredentialStore.h"


@interface ClientIdentityChallengeHandler ()

@property (nonatomic, strong, readwrite) UIAlertView *alertView;

@end

@implementation ClientIdentityChallengeHandler

+ (void)registerHandlers
    // Called by the handler registry within ChallengeHandler to request that the 
    // concrete subclass register itself.
{
    [ChallengeHandler registerHandlerClass:[self class] forAuthenticationMethod:NSURLAuthenticationMethodClientCertificate];
}

- (void)dealloc
{
    assert(self.alertView == nil);
}

#pragma mark * View management

@synthesize alertView      = _alertView;

- (void)_clientIdentityResolvedWithIdentity:(SecIdentityRef)identity
    // Some common code that's called in a variety of places to finally 
    // resolve the challenge.
{
    // identity may be NULL
    NSURLCredential *           credential;

    // If we got an identity, create a credential for that identity.
    
    credential = nil;
    if (identity != NULL) {
        NSURLCredentialPersistence  persistence;

        // TODO: which credential persistance???
        persistence = NSURLCredentialPersistenceForSession;
        credential = [NSURLCredential credentialWithIdentity:identity certificates:nil persistence:persistence];
        assert(credential != nil);
    }
    
    // Pass the final credential to the base class's stop code (which in turn 
    // tells us to tear down our UI) and then tell our delegate.
    
    [self stopWithCredential:credential];
    [self.delegate challengeHandlerDidFinish:self];
}

- (void)bringUpView
    // Displays the authentication user interface.  
{
    NSArray *   identities;
    NSUInteger  identityCount;

    identities = [CredentialStore sharedStore].identities;
    assert(identities != nil);
    
    identityCount = identities.count;
    // TODO: more than one Identity is not possible!!
    if (identityCount > 1) {
        identityCount = 2;
    }
    
    switch (identityCount) {
        case 0: {
            // If there are no available identities, we just fail.
            
            assert(self.alertView == nil);
            self.alertView = [[UIAlertView alloc] initWithTitle:@"THIS WEBSITE REQUIRES AN IDENTITY" 
                message:@"THE REQUIRED IDENTITY IS NOT INSTALLED."
                delegate:self 
                cancelButtonTitle:@"DISMISS" 
                otherButtonTitles:nil
            ];
            assert(self.alertView != nil);

            [self.alertView show];

            // continues in -alertView:clickedButtonAtIndex:
        } break;
        case 1: {
            SecIdentityRef              identity;

            // If there's only one available identity, that's gotta be the right one.
            
            identity = (__bridge SecIdentityRef) [identities objectAtIndex:0];
            assert( (identity != NULL) && (CFGetTypeID(identity) == SecIdentityGetTypeID()) );

            [self _clientIdentityResolvedWithIdentity:identity];
        } break;
    }
}

- (void)tearDownView
// Hides the authentication user interface.
{
    assert((self.alertView == nil) );
    
    // Tear down the view controller if it's up.
    
//    if (self.viewController != nil) {
//        self.viewController.delegate = nil;
//        
//        if (self.viewController.parentViewController != nil) {
//            [self.parentViewController dismissModalViewControllerAnimated:NO];
//        }
//        self.viewController = nil;
//    }
    
    // Tear down our alert view if it's up.
    
    if (self.alertView != nil) {
        self.alertView.delegate = nil;  // Just in case we get hit by the same sort of problem
        // that we saw in the view controller case, as described
        // in -[AuthenticationChallengeHandler _tearDownView].
        [self.alertView dismissWithClickedButtonIndex:self.alertView.cancelButtonIndex animated:NO];
        self.alertView = nil;
    }
}
- (void)alertView:(UIAlertView *)alertView clickedButtonAtIndex:(NSInteger)buttonIndex
    // An alert view delegate callback that's called when the alert is dismissed.  
    // As we only use the alert view to display errors, we also respond to this 
    // by failing (calling -_clientIdentityResolvedWithIdentity: with nil).
{
    #pragma unused(alertView)
    #pragma unused(buttonIndex)
    assert(alertView == self.alertView);
    assert(buttonIndex == 0);
    [self _clientIdentityResolvedWithIdentity:NULL];
}

#pragma mark * Override points

- (void)didStart
// Called by our base class to tell us to create our UI.
{
    [super didStart];
    [self bringUpView];
}

- (void)willFinish
// Called by our base class to tell us to tear down our UI.
{
    [super willFinish];
    [self tearDownView];
}

@end
