#!/bin/sh

# 定义配置文件路径1
CONFIG_FILE="./config/mysql-config.json"
BACKUP_DIR="/home/mysql"
# 检查配置文件是否存在
if [ ! -f "$CONFIG_FILE" ]; then
    echo "错误: 配置文件 $CONFIG_FILE 不存在"
    exit 1
fi
# 检查备份目录是否存在，不存在则创建
if [ ! -d "$BACKUP_DIR" ]; then
    echo "备份目录 $BACKUP_DIR 不存在，正在创建..."
    mkdir -p "$BACKUP_DIR"
    echo "备份目录 $BACKUP_DIR 创建成功"
fi
# 获取当前时间戳
TIMESTAMP=$(date +"%F_%T")

# 使用 jq 读取配置文件中的每个配置项
jq -c '.[]' "$CONFIG_FILE" | while read -r config; do
    HOST=$(echo "$config" | jq -r '.host')
    PORT=$(echo "$config" | jq -r '.port')
    USERNAME=$(echo "$config" | jq -r '.username')
    PASSWORD=$(echo "$config" | jq -r '.password')
    DATABASES=$(echo "$config" | jq -r '.databases[]')
    echo $PASSWORD
    # 遍历每个数据库并执行备份
    for DATABASE in $DATABASES; do
        # 构建备份文件名
        BACKUP_FILE="$BACKUP_DIR/$DATABASE/${HOST}_${DATABASE}_${TIMESTAMP}.sql"
        # 检查备份目录子目录是否存在，不存在则创建
        BACKUP_DIR_CHILDREN="$BACKUP_DIR/$DATABASE"
        if [ ! -d $BACKUP_DIR_CHILDREN ]; then
            echo "备份目录 $BACKUP_DIR_CHILDREN 不存在，正在创建..."
            mkdir -p "$BACKUP_DIR_CHILDREN"
            echo "备份目录 $BACKUP_DIR_CHILDREN 创建成功"
        fi
        # 执行 mysqldump 并检查结果
        if mysqldump -h "$HOST" -u "$USERNAME" -p"$PASSWORD" --databases "$DATABASE" > "$BACKUP_FILE"; then
            echo "成功备份数据库 $DATABASE 到 $BACKUP_FILE"
        else
            echo "备份数据库 $DATABASE 失败"
        fi
    done
done


