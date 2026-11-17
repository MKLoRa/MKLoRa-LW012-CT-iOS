//
//  MKAEBleSettingsController.m
//  MKLoRaWAN-AE_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKAEBleSettingsController.h"

#import "MKAEBleSettingsModel.h"

@implementation MKAEBleSettingsController

- (instancetype)init {
    if (self = [super init]) {
        MKAEBleSettingsModel *model = [[MKAEBleSettingsModel alloc] init];
        model.settingsController = self;
        self.protocol = model;
    }
    return self;
}

@end
