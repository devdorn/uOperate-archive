//
//  NSObject+GlobalCategories.h
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 22.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

// see: http://stackoverflow.com/questions/3019709/modal-dialog-does-not-dismiss-keyboard/6268520#6268520
@interface UINavigationController (DelegateAutomaticDismissKeyboard)
- (BOOL)disablesAutomaticKeyboardDismissal;
@end

@interface UITextField (InputValidationVisualisation) 
- (void)showInputValidationVisualisationWithResult:(BOOL)validationResult;
- (void)hideInputValidationVisualisation;
@end

@interface UITextField (KeyedUITextField)
//- (void)setKey:(NSString *)key;
//- (NSString *)key;
@property (nonatomic, copy) NSString *key;
@end

@interface UIApplication (NetworkActivityIndicator)
- (void)pushNetworkActivity;
- (void)popNetworkActivity;
@end

@interface NSMutableArray (MoveArray)
- (void)moveObjectFromIndex:(NSUInteger)from toIndex:(NSUInteger)to;
@end