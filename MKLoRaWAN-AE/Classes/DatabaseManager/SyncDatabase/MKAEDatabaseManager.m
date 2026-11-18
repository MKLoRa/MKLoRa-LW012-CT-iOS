//
//  MKAEDatabaseManager.m
//

#import "MKAEDatabaseManager.h"

@implementation MKAEDatabaseManager

+ (NSString *)databaseName {
    return @"LoRaWANMTDB";
}

+ (NSString *)tableName {
    return @"LoRaWANMTTable";
}

@end
