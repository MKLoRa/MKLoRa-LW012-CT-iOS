//
//  MKAEPeriodicModeController.m
//  MKLoRaWAN-AE_Example
//
//  Created by aa on 2021/5/24.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKAEPeriodicModeController.h"

#import "MKAEPeriodicModeModel.h"

@implementation MKAEPeriodicModeController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAEPeriodicModeModel alloc] init];
    }
    return self;
}

@end
