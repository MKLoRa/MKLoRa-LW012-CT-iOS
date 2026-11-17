//
//  MKAEMotionModeController.m
//  MKLoRaWAN-AE_Example
//
//  Created by aa on 2021/5/24.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKAEMotionModeController.h"

#import "MKAEMotionModeModel.h"

@implementation MKAEMotionModeController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAEMotionModeModel alloc] init];
    }
    return self;
}

@end
