//
//  AsynchronousApiCallDelegate.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 20.08.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import <Foundation/Foundation.h>

@protocol AsynchronousApiCallDelegate <NSObject>

- (void)didLoadObjects:(NSArray *)objects;
- (void)didFailWithError:(NSError *)error;

@end
