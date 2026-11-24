//
//  MKAEDebuggerModel.m
//  MKLoRaWAN-AE_Example
//
//  Created by aa on 2023/7/5.
//  Copyright © 2023 aadyx2007@163.com. All rights reserved.
//

#import "MKAEDebuggerModel.h"

#import "MKAECentralManager.h"
#import "MKLoRaLogDatabaseManager.h"

@interface MKAEDebuggerModel ()<mk_ae_centralManagerLogDelegate>

@property (nonatomic, copy)void (^logBlock)(NSString *log);

@end

@implementation MKAEDebuggerModel

#pragma mark - MKLoRaDebuggerPageProtocol
- (void)fetchLogDataWithSucBlock:(void (^)(NSArray<NSDictionary *> * _Nonnull))sucBlock
                     failedBlock:(void (^)(NSError * _Nonnull))failedBlock {
    [MKLoRaLogDatabaseManager readLocalLogsWithMacAddress:self.macAddress
                                               databaseName:@"MKAELogDB"
                                               tableName:@"MKAELogDataTable"
                                               sucBlock:sucBlock
                                            failedBlock:failedBlock];
}

- (void)deleteAllLogsWithSucBlock:(void (^)(void))sucBlock
                      failedBlock:(void (^)(NSError * _Nonnull))failedBlock {
    [MKLoRaLogDatabaseManager deleteDatasWithMacAddress:self.macAddress
                                             databaseName:@"MKAELogDB"
                                             tableName:@"MKAELogDataTable"
                                             sucBlock:sucBlock
                                          failedBlock:failedBlock];
}

- (void)insertLogDatas:(NSArray<NSDictionary *> *)logList
            macAddress:(NSString *)macAddress
             sucBlock:(void (^)(void))sucBlock
          failedBlock:(void (^)(NSError * _Nonnull))failedBlock {
    [MKLoRaLogDatabaseManager insertLogDatas:logList
                                macAddress:macAddress
                                  databaseName:@"MKAELogDB"
                                  tableName:@"MKAELogDataTable"
                                  sucBlock:sucBlock
                               failedBlock:failedBlock];
}

- (void)startDebuggerModeWithLogBlock:(void (^)(NSString * _Nonnull))logBlock {
    self.logBlock = logBlock;
    [MKAECentralManager shared].logDelegate = self;
    [[MKAECentralManager shared] notifyLogData:YES];
}

- (void)stopDebuggerMode {
    self.logBlock = nil;
    [[MKAECentralManager shared] notifyLogData:NO];
}

#pragma mark - mk_ae_centralManagerLogDelegate
- (void)mk_ae_receiveLog:(NSString *)deviceLog {
    if (!self.logBlock || deviceLog.length == 0) {
        return;
    }
    self.logBlock(deviceLog);
}

#pragma mark - getter
- (BOOL)isDeviceConnected {
    return ([MKAECentralManager shared].connectStatus == mk_ae_centralConnectStatusConnected);
}


#pragma mark - MKLoRaDebuggerPageProtocol optional
- (NSString *)debuggerModeStartNotificationName {
    return @"mk_ae_startDebuggerMode";
}

- (NSString *)debuggerModeStopNotificationName {
    return @"mk_ae_stopDebuggerMode";
}

- (NSString *)popToRootViewControllerNotificationName {
    return @"mk_ae_popToRootViewControllerNotification";
}

- (NSString *)peripheralConnectStateChangedNotificationName {
    return mk_ae_peripheralConnectStateChangedNotification;
}

@end
