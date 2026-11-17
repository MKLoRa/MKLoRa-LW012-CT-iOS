//
//  MKAEManDownController.m
//  MKLoRaWAN-AE_Example
//
//  Created by aa on 2021/5/25.
//  Copyright © 2021 aadyx2007@163.com. All rights reserved.
//

#import "MKAEManDownController.h"

#import "MKAEManDownDataModel.h"

@implementation MKAEManDownController

- (instancetype)init {
    if (self = [super init]) {
        self.protocol = [[MKAEManDownDataModel alloc] init];
    }
    return self;
}

@end
