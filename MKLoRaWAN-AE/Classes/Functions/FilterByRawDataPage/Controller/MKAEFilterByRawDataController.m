//
//  MKAEFilterByRawDataController.m
//  MKLoRaWAN-AE_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKAEFilterByRawDataController.h"
#import "MKFilterByRawDataController.h"
#import "MKAEFilterByRawDataModel.h"

@implementation MKAEFilterByRawDataController

- (instancetype)init {
    MKAEFilterByRawDataModel *model = [[MKAEFilterByRawDataModel alloc] init];
    self = [super initWithProtocol:model];
    return self;
}

@end
