//
//  MKAEFilterByRawDataModel.m
//  MKLoRaWAN-AE_Example
//
//  Created by aa on 2024/7/2.
//  Copyright © 2024 aadyx2007@163.com. All rights reserved.
//

#import "MKAEFilterByRawDataModel.h"

#import "MKMacroDefines.h"

#import <UIKit/UIKit.h>

#import "MKAEInterface.h"
#import "MKAEInterface+MKAEConfig.h"

#import "MKFilterByBeaconController.h"
#import "MKFilterByUIDController.h"
#import "MKFilterByURLController.h"
#import "MKFilterByTLMController.h"
#import "MKFilterByBXPButtonController.h"
#import "MKFilterByBXPTagController.h"
#import "MKFilterByPirController.h"
#import "MKFilterByTofController.h"
#import "MKFilterByOtherController.h"

#import "MKAEFilterByBeaconModel.h"
#import "MKAEFilterByUIDModel.h"
#import "MKAEFilterByURLModel.h"
#import "MKAEFilterByTLMModel.h"
#import "MKAEFilterByBXPButtonModel.h"
#import "MKAEFilterByBXPTagModel.h"
#import "MKAEFilterByPirModel.h"
#import "MKAEFilterByTofModel.h"
#import "MKAEFilterByOtherModel.h"

@interface MKAEFilterByRawDataModel ()

@property (nonatomic, strong)dispatch_queue_t readQueue;

@property (nonatomic, strong)dispatch_semaphore_t semaphore;

@end

@implementation MKAEFilterByRawDataModel

- (instancetype)init {
    self = [super init];
    if (self) {
        _pageTitle = @"Filter by Raw Data";
    }
    return self;
}

#pragma mark - MKAEFilterByRawDataProtocol

- (NSArray<NSNumber *> *)supportedRawDataTypesForSection2 {
    return @[@(mk_filterByRawDataType_BXPButton),
             @(mk_filterByRawDataType_BXPTag),
             @(mk_filterByRawDataType_PIR),
             @(mk_filterByRawDataType_TOF),
             @(mk_filterByRawDataType_Other)];
}

- (void)pushFilterControllerForRawType:(mk_filterByRawDataType)rawType
                          navController:(UINavigationController *)navController {
    switch (rawType) {
        case mk_filterByRawDataType_iBeacon: {
            MKFilterByBeaconController *vc = [[MKFilterByBeaconController alloc] init];
            MKAEFilterByBeaconModel *model = [[MKAEFilterByBeaconModel alloc] init];
            model.pageType = mk_filterByBeaconPageType_beacon;
            model.pageTitle = @"iBeacon Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_EddystoneUID: {
            MKFilterByUIDController *vc = [[MKFilterByUIDController alloc] init];
            MKAEFilterByUIDModel *model = [[MKAEFilterByUIDModel alloc] init];
            model.pageTitle = @"Eddystone-UID Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_EddystoneURL: {
            MKFilterByURLController *vc = [[MKFilterByURLController alloc] init];
            MKAEFilterByURLModel *model = [[MKAEFilterByURLModel alloc] init];
            model.pageTitle = @"Eddystone-URL Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_EddystoneTLM: {
            MKFilterByTLMController *vc = [[MKFilterByTLMController alloc] init];
            MKAEFilterByTLMModel *model = [[MKAEFilterByTLMModel alloc] init];
            model.pageTitle = @"Eddystone-TLM Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_BXPBeacon: {
            MKFilterByBeaconController *vc = [[MKFilterByBeaconController alloc] init];
            MKAEFilterByBeaconModel *model = [[MKAEFilterByBeaconModel alloc] init];
            model.pageType = mk_filterByBeaconPageType_bxpBeacon;
            model.pageTitle = @"BXP-iBeacon Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_BXPButton: {
            MKFilterByBXPButtonController *vc = [[MKFilterByBXPButtonController alloc] init];
            MKAEFilterByBXPButtonModel *model = [[MKAEFilterByBXPButtonModel alloc] init];
            model.pageTitle = @"BXP-Button Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_BXPTag: {
            MKFilterByBXPTagController *vc = [[MKFilterByBXPTagController alloc] init];
            MKAEFilterByBXPTagModel *model = [[MKAEFilterByBXPTagModel alloc] init];
            model.pageTitle = @"BXP-T&S";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_PIR: {
            MKFilterByPirController *vc = [[MKFilterByPirController alloc] init];
            MKAEFilterByPirModel *model = [[MKAEFilterByPirModel alloc] init];
            model.pageTitle = @"MK-PIR Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_TOF: {
            MKFilterByTofController *vc = [[MKFilterByTofController alloc] init];
            MKAEFilterByTofModel *model = [[MKAEFilterByTofModel alloc] init];
            model.pageTitle = @"MK-TOF Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        case mk_filterByRawDataType_Other: {
            MKFilterByOtherController *vc = [[MKFilterByOtherController alloc] init];
            MKAEFilterByOtherModel *model = [[MKAEFilterByOtherModel alloc] init];
            model.pageTitle = @"Other Type Filter";
            vc.protocol = model;
            [navController pushViewController:vc animated:YES];
            return;
        }
        default:
            break;
    }
}

- (void)configBXPDeviceInfoStatus:(BOOL)isOn
                         sucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock {
    [MKAEInterface ae_configFilterByBXPDeviceInfoStatus:isOn sucBlock:^{
        self.bxpDeviceInfo = isOn;
        if (sucBlock) sucBlock();
    } failedBlock:failedBlock];
}

- (void)configBXPAccStatus:(BOOL)isOn
                  sucBlock:(void (^)(void))sucBlock
               failedBlock:(void (^)(NSError *error))failedBlock {
    [MKAEInterface ae_configBXPAccFilterStatus:isOn sucBlock:^{
        self.bxpAcc = isOn;
        if (sucBlock) sucBlock();
    } failedBlock:failedBlock];
}

- (void)configBXPTHStatus:(BOOL)isOn
                 sucBlock:(void (^)(void))sucBlock
              failedBlock:(void (^)(NSError *error))failedBlock {
    [MKAEInterface ae_configBXPTHFilterStatus:isOn sucBlock:^{
        self.bxpTH = isOn;
        if (sucBlock) sucBlock();
    } failedBlock:failedBlock];
}

- (void)readDataWithSucBlock:(void (^)(void))sucBlock failedBlock:(void (^)(NSError *error))failedBlock {
    dispatch_async(self.readQueue, ^{
        if (![self readFilterByRawDataStatus]) {
            [self operationFailedBlockWithMsg:@"Read Data Error" block:failedBlock];
            return;
        }
        moko_dispatch_main_safe(^{
            if (sucBlock) {
                sucBlock();
            }
        });
    });
}

#pragma mark - interface

- (BOOL)readFilterByRawDataStatus {
    __block BOOL success = NO;
    [MKAEInterface ae_readFilterTypeStatusWithSucBlock:^(id  _Nonnull returnData) {
        success = YES;
        self.iBeacon = [returnData[@"result"][@"iBeacon"] boolValue];
        self.uid = [returnData[@"result"][@"uid"] boolValue];
        self.url = [returnData[@"result"][@"url"] boolValue];
        self.tlm = [returnData[@"result"][@"tlm"] boolValue];
        self.bxpBeacon = [returnData[@"result"][@"bxp_beacon"] boolValue];
        self.bxpDeviceInfo = [returnData[@"result"][@"bxp_deviceInfo"] boolValue];
        self.bxpAcc = [returnData[@"result"][@"bxp_acc"] boolValue];
        self.bxpTH = [returnData[@"result"][@"bxp_th"] boolValue];
        self.bxpButton = [returnData[@"result"][@"bxp_button"] boolValue];
        self.bxpTag = [returnData[@"result"][@"bxp_ts"] boolValue];
        self.pir = [returnData[@"result"][@"bxp_pir"] boolValue];
        self.tof = [returnData[@"result"][@"bxp_tof"] boolValue];
        self.other = [returnData[@"result"][@"other"] boolValue];
        dispatch_semaphore_signal(self.semaphore);
    } failedBlock:^(NSError * _Nonnull error) {
        dispatch_semaphore_signal(self.semaphore);
    }];
    dispatch_semaphore_wait(self.semaphore, DISPATCH_TIME_FOREVER);
    return success;
}

#pragma mark - private method
- (void)operationFailedBlockWithMsg:(NSString *)msg block:(void (^)(NSError *error))block {
    moko_dispatch_main_safe(^{
        NSError *error = [[NSError alloc] initWithDomain:@"FilterByRawDataParams"
                                                    code:-999
                                                userInfo:@{@"errorInfo":msg}];
        block(error);
    })
}

#pragma mark - getter
- (dispatch_semaphore_t)semaphore {
    if (!_semaphore) {
        _semaphore = dispatch_semaphore_create(0);
    }
    return _semaphore;
}

- (dispatch_queue_t)readQueue {
    if (!_readQueue) {
        _readQueue = dispatch_queue_create("FilterByRawDataQueue", DISPATCH_QUEUE_SERIAL);
    }
    return _readQueue;
}

@end
