//
//  ActionPropertyViewController.m
//  uOperate4TSM
//
//  Created by Bernhard Dorn on 13.06.12.
//  Copyright (c) 2012 UrwTec GmbH. All rights reserved.
//

#import "ActionPropertiesViewController.h"

#define kObserverKeyPath @"_changedActionProperties"

@implementation ActionPropertiesViewController
@synthesize delegate = _delegate;
@synthesize actionProperties = _actionProperties;

- (id)initWithActionProperties:(NSArray *)actionProperties {
    self = [super init];
    if (self) {
        [self setActionProperties:actionProperties];
        _changedActionProperties = [NSMutableArray array];
        
        _cancelButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemCancel 
                                                                                      target:self 
                                                                                      action:@selector(cancel:)];
        [[self navigationItem] setLeftBarButtonItem:_cancelButton];
        
        _doneButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone 
                                                                                    target:self 
                                                                                    action:@selector(done:)];
        [_doneButton setEnabled:NO];
        [[self navigationItem] setRightBarButtonItem:_doneButton];
        
        
        [self setModalPresentationStyle: UIModalPresentationFormSheet];

        [self addObserver:self
                forKeyPath:kObserverKeyPath
                   options:(NSKeyValueObservingOptionNew | NSKeyValueObservingOptionOld)
                   context:NULL];

    }
    return self;
}

- (void)observeValueForKeyPath:(NSString *)keyPath ofObject:(id)object change:(NSDictionary *)change context:(void *)context {
    XLog(@"%@", NSStringFromSelector(_cmd));
    //XLog(@"it changed form %@ to %@", [change objectForKey:NSKeyValueChangeOldKey], [change objectForKey:NSKeyValueChangeNewKey]);
    
    if ((NSKeyValueChange)[change objectForKey:NSKeyValueChangeKindKey] == NSKeyValueChangeInsertion) {
        // do something
    } else if ((NSKeyValueChange)[change objectForKey:NSKeyValueChangeKindKey] == NSKeyValueChangeRemoval) {
        // do something
    }
    
//    for (id key in change) {
//        XLog(@"%@ = %@", key, [change objectForKey:key]);
//    }
    
    [self validateInput];
}

- (id)init {
    NSArray *arr = [NSArray array];
    return [self initWithActionProperties:arr];
}

- (void)cancel:(id)sender {
    if ([self delegate]) {
        [[self delegate] actionPropertiesViewController:self didChangeProperties:nil];
    }
}

- (void)done:(id)sender {
    if ([self delegate]) {
        [[self delegate] actionPropertiesViewController:self didChangeProperties:_changedActionProperties];
    }
}

- (void)buttonTaped:(id)sender {
    // TBD DUMMY!
    
    XLog(@"%@", NSStringFromSelector(_cmd));

    NSString *changedObject = [[self actionProperties] objectAtIndex:0];
    changedObject = [changedObject stringByAppendingString:@"Changed!"];
    
    // Only this way kvo gets kicked!
    [[self mutableArrayValueForKey:kObserverKeyPath] addObject:changedObject];
}

- (void)buttonRemoveTaped:(id)sender {
    // TBD DUMMY!
    XLog(@"%@", NSStringFromSelector(_cmd));
    
    if ([_changedActionProperties count] > 0) {
        NSString *changedObject = [_changedActionProperties objectAtIndex:0];
        
        // Only this way kvo gets kicked!
        [[self mutableArrayValueForKey:kObserverKeyPath] removeObject:changedObject];
    }
}

- (void)validateInput {
//    XLog(@"%@", NSStringFromSelector(_cmd));
    // Do validation
    if ([_changedActionProperties count] > 0
        && [[self delegate] actionPropertiesViewController:self 
                        canAcceptValuesOfActionsProperties:_changedActionProperties]) {
        [_doneButton setEnabled:YES];
    } else {
        [_doneButton setEnabled:NO];
    }
}

- (void)loadView {
    // TBD Dummy!!!
    
    CGRect screenFrame = [[UIScreen mainScreen] applicationFrame];
    UIView *view = [[UIView alloc] initWithFrame:screenFrame];
    [view setBackgroundColor:[UIColor whiteColor]];
    
    NSMutableString *text = [[NSMutableString alloc] init];
    for (id obj in [self actionProperties]) {
        [text appendFormat:@"%@\n", obj];
    }

    UITextView *textView = [[UITextView alloc] initWithFrame:CGRectMake(0, 0, 100, 60)];
    [textView setText:text];
    [textView setScrollEnabled:YES];
    [view addSubview:textView];


    UIButton *btn = [UIButton buttonWithType:UIButtonTypeRoundedRect];
    [btn setFrame:CGRectMake(0, 100, 100, 44)];

    [btn setTitle:@"Hit ME!" forState:UIControlStateNormal];
    [btn addTarget:self action:@selector(buttonTaped:) forControlEvents:UIControlEventTouchUpInside];
    [view addSubview:btn];
    
    UIButton *btn2 = [UIButton buttonWithType:UIButtonTypeRoundedRect];
    [btn2 setFrame:CGRectMake(0, 150, 100, 44)];
    
    [btn2 setTitle:@"Remove ME!" forState:UIControlStateNormal];
    [btn2 addTarget:self action:@selector(buttonRemoveTaped:) forControlEvents:UIControlEventTouchUpInside];
    [view addSubview:btn2];
    
    
    [self setView:view];
}


-(void)dealloc {
    _delegate = nil;
    [self removeObserver:self forKeyPath:kObserverKeyPath];
}

@end
