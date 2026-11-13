//
//  MKAEBleFixController.m
//  MKLoRaWAN-AE_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKAEBleFixController.h"
#import "MKFilterBleFixController.h"
#import "MKAEBleFixDataModel.h"

@implementation MKAEBleFixController

- (instancetype)init {
    MKAEBleFixDataModel *model = [[MKAEBleFixDataModel alloc] init];
    self = [super initWithProtocol:model];
    return self;
}

@end
