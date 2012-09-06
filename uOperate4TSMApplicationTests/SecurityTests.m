//
//  SecurityTests.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 03.09.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "SecurityTests.h"

@implementation SecurityTests

- (void)setUp {
    [super setUp];
    self.appDelegate =  AppDelegate.sharedAppDelegate;
}

- (void)testEncrypt {
    [self encrypt];
}

- (void)encrypt {
//    NSString *certPath = [[NSBundle mainBundle] pathForResource:@"client" ofType:@"p12"];
//    SecCertificateRef myCertificate = nil;
//    
//    NSData *certificateData = [[NSData alloc] initWithContentsOfFile:certPath];
//    myCertificate = SecCertificateCreateWithData(kCFAllocatorDefault, (__bridge CFDataRef)certificateData);
//    
//    SecPolicyRef myPolicy = SecPolicyCreateBasicX509();
//    SecTrustRef myTrust;
//    SecTrustCreateWithCertificates(myCertificate, myPolicy, &myTrust);
//    SecKeyRef publicKey = SecTrustCopyPublicKey(myTrust);
//    
//    
//    
//    uint8_t *pPlainText = (uint8_t*)"This is a test";
//    uint8_t aCipherText[1024];
//    size_t iCipherLength = 1024;
//    OSStatus status = SecKeyEncrypt(publicKey,
//                                    kSecPaddingPKCS1,
//                                    pPlainText,
//                                    strlen( (char*)pPlainText ) + 1,
//                                    aCipherText,
//                                    &iCipherLength);
//    Xlog(@"%@", status);
 
}


OSStatus extractIdentityAndTrust(CFDataRef inPKCS12Data, SecIdentityRef *identity, SecTrustRef *trust){
    OSStatus securityError = errSecSuccess;
    
    
    CFStringRef password = CFSTR("Abcd1234");
    const void *keys[] =   { kSecImportExportPassphrase };
    const void *values[] = { password };
    CFDictionaryRef optionsDictionary = CFDictionaryCreate(
                                                           NULL, keys,
                                                           values, 1,
                                                           NULL, NULL);
    CFArrayRef items = CFArrayCreate(NULL, 0, 0, NULL);
    securityError = SecPKCS12Import(inPKCS12Data, optionsDictionary, &items);
    
    if (securityError == 0) {
        CFDictionaryRef myIdentityAndTrust = CFArrayGetValueAtIndex (items, 0);
        const void *tempIdentity = NULL;
        tempIdentity = CFDictionaryGetValue (myIdentityAndTrust, kSecImportItemIdentity);
        *identity = (SecIdentityRef)tempIdentity;
        const void *tempTrust = NULL;
        tempTrust = CFDictionaryGetValue (myIdentityAndTrust, kSecImportItemTrust);
        *trust = (SecTrustRef)tempTrust;
    }
    
    if (optionsDictionary) {
        CFRelease(optionsDictionary);
    }
    
    return securityError;
}



- (void)testAppDelegate {
    STAssertNotNil(_appDelegate, @"Cannot find the application delegate");
}

- (void)tearDown {
    // Tear-down code here.
    [super tearDown];
}

@end
