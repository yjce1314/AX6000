#!/bin/bash
# 导入 MT7986 闭源 mt_wifi / WARP / HNAT 配置，脚本内部会跑 make defconfig
./mtwifi_config/import-mtwifi-config.sh mt7986
# 可选：改默认管理地址
sed -i 's/192.168.1.1/192.168.31.1/g' package/base-files/files/bin/config_generate
# 可选：追加第三方 feeds 里才有的插件
# echo 'CONFIG_PACKAGE_luci-app-xxx=y' >> .config

