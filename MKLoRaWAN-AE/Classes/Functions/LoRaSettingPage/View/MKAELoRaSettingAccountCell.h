//
//  MKAELoRaSettingAccountCell.h
//  MKLoRaWAN-AE_Example
//
//  Created by aa on 2026/9/8.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <MKBaseModuleLibrary/MKBaseCell.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKAELoRaSettingAccountCellModel : NSObject

@property (nonatomic, copy)NSString *account;

@end

@protocol MKAELoRaSettingAccountCellDelegate <NSObject>

- (void)ae_loRaSettingAccountCell_logoutBtnPressed;

@end

@interface MKAELoRaSettingAccountCell : MKBaseCell

@property (nonatomic, strong)MKAELoRaSettingAccountCellModel *dataModel;

@property (nonatomic, weak)id <MKAELoRaSettingAccountCellDelegate>delegate;

+ (MKAELoRaSettingAccountCell *)initCellWithTableView:(UITableView *)tableView;

@end

NS_ASSUME_NONNULL_END
