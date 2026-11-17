//
//  MKAEStandbyModeModelController.m
//  MKLoRaWAN-AE_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKAEStandbyModeModelController.h"

#import "MKAEStandbyModeModel.h"

@implementation MKAEStandbyModeModelController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAEStandbyModeModel alloc] init];
    }
    return self;
}

@end
