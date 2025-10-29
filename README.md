## 项目名称
> 基于mysqldump工具实现备份mysql远程主机数据库到sql脚本



## 运行条件
> 列出运行该项目所必须的条件和相关依赖  
* 条件一：安装mysql客户端：apt install mysql-client-core-8.0，安装后检查是否有mysqldump
* 条件二：需要安装jq工具，对json文件进行解析
* 条件三：检查shell文件运行权限



## 运行说明
> 说明如何运行和使用你的项目，建议给出具体的步骤说明
* 操作一：配置config/mysql-config.json文件，host：mysql主机地址（ip或域名），port：mysql主机端口，username：mysql主机用户名，password：mysql主机密码，databases：需要备份的数据库名称集合
* 操作二：赋予mysql.sh文件权限 chmod +x mysql.sh
* 操作三：执行./mysql.sh 



## 测试说明
> 1.0 版本



## 技术架构
> shell、mysql、mysqldump


## 协作者
> 269448445@qq.com

## 建议
> 搭配流水线、定时任务等实现定时备份或触发备份
