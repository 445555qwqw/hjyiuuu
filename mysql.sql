-- MySQL dump 10.13  Distrib 5.6.50, for Linux (x86_64)
--
-- Host: localhost    Database: ff
-- ------------------------------------------------------
-- Server version	5.6.50-log

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `web_auth_group`
--

DROP TABLE IF EXISTS `web_auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_auth_group` (
  `id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `title` char(100) NOT NULL DEFAULT '',
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `rules` text,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_auth_group`
--

LOCK TABLES `web_auth_group` WRITE;
/*!40000 ALTER TABLE `web_auth_group` DISABLE KEYS */;
INSERT INTO `web_auth_group` VALUES (1,'超级管理员组',1,'21,209,210,211,194,195,196,197,204,219,205,206,207,213,215,214,217,218,221,223,224,225,199,200,202,201,7,75,80,82,8,12,11,14,17,19,18,144,81,22,23,25,24,26,27,28,140,141,142,143,'),(4,'普通用户组11',1,'21,204,205,206,140,'),(5,'新增小说分享群',1,NULL);
/*!40000 ALTER TABLE `web_auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_auth_group_access`
--

DROP TABLE IF EXISTS `web_auth_group_access`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_auth_group_access` (
  `uid` mediumint(8) unsigned NOT NULL,
  `group_id` mediumint(8) unsigned NOT NULL,
  UNIQUE KEY `uid_group_id` (`uid`,`group_id`),
  KEY `uid` (`uid`),
  KEY `group_id` (`group_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_auth_group_access`
--

LOCK TABLES `web_auth_group_access` WRITE;
/*!40000 ALTER TABLE `web_auth_group_access` DISABLE KEYS */;
INSERT INTO `web_auth_group_access` VALUES (4,1);
/*!40000 ALTER TABLE `web_auth_group_access` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_auth_rule`
--

DROP TABLE IF EXISTS `web_auth_rule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_auth_rule` (
  `id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT,
  `name` char(80) NOT NULL DEFAULT '',
  `title` char(20) NOT NULL DEFAULT '',
  `type` tinyint(1) NOT NULL DEFAULT '1',
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `condition` char(100) NOT NULL DEFAULT '',
  `said` int(11) DEFAULT '0' COMMENT '0表示控制器分组名称 相关ID对应对应分组',
  `sort` int(11) DEFAULT '999',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=226 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_auth_rule`
--

LOCK TABLES `web_auth_rule` WRITE;
/*!40000 ALTER TABLE `web_auth_rule` DISABLE KEYS */;
INSERT INTO `web_auth_rule` VALUES (7,'rule/index','查看权限模块',1,1,'',126,1),(8,'rule/add','添加权限模块',1,1,'',126,5),(11,'rule/del','删除权限模块',1,1,'',126,7),(12,'rule/edit','修改权限模块',1,1,'',126,6),(14,'group/index','查看群组权限',1,1,'',74,1),(17,'group/add','添加群组权限',1,1,'',74,2),(18,'group/del','删除群组权限',1,1,'',74,4),(19,'group/edit','修改群组权限',1,1,'',74,3),(21,'center/index','主框架',1,1,'',128,1),(22,'users/index','查看用户管理',1,1,'',127,1),(23,'users/add','添加用户管理',1,1,'',127,2),(24,'users/del','删除用户管理',1,1,'',127,4),(25,'users/edit','修改用户信息',1,1,'',127,3),(26,'users/status','设置用户状态',1,1,'',127,5),(27,'users/supermanage','设置用户超管状态',1,1,'',127,6),(28,'users/addauth','设置用户群组',1,1,'',127,7),(74,'群组管理','群组管理',1,1,'',0,11),(75,'rule/addgroup','添加权限模块分类',1,1,'',126,2),(80,'rule/editgroup','修改权限模块分类',1,1,'',126,3),(81,'group/addauth','设置群组权限',1,1,'',74,6),(82,'rule/delgroup','删除权限模块分类',1,1,'',126,4),(126,'','权限管理',1,1,'',0,10),(127,'','用户管理',1,1,'',0,12),(128,'','综合项目',1,1,'',0,0),(139,'','导航管理',1,1,'',0,13),(140,'navigat/index','查看导航管理',1,1,'',139,1),(141,'navigat/del','删除导航信息',1,1,'',139,2),(142,'navigat/add','添加导航信息',1,1,'',139,3),(143,'navigat/edit','修改导航信息',1,1,'',139,4),(144,'group/addnavigat','设置导航权限',1,1,'',74,5),(193,'','支付管理',1,1,'',0,1),(194,'paylist/index','查看支付',1,1,'',193,1),(195,'paylist/add','添加支付',1,1,'',193,2),(196,'paylist/edit','修改支付',1,1,'',193,3),(197,'paylist/del','删除支付',1,1,'',193,4),(198,'','分站群组',1,1,'',0,2),(199,'substationgroup/index','查看分站群组',1,1,'',198,1),(200,'substationgroup/add','添加分站群组',1,1,'',198,2),(201,'substationgroup/edit','修改分站群组',1,1,'',198,999),(202,'substationgroup/del','删他分站群组',1,1,'',198,4),(203,'','分站管理',1,1,'',0,1),(204,'substation/index','查看分站',1,1,'',203,1),(205,'substation/add','添加分站',1,1,'',203,2),(206,'substation/edit','修改分站',1,1,'',203,3),(207,'substation/del','删除分站',1,1,'',203,4),(208,'','点卡管理',1,1,'',0,0),(209,'dianka/index','查看点卡管理',1,1,'',208,1),(210,'dianka/del','删除充值记录',1,1,'',208,2),(211,'dianka/add','添加点卡充值',1,1,'',208,999),(212,'','帐单管理',1,1,'',0,1),(213,'duizhang/index','查看帐单',1,1,'',212,1),(214,'duizhang/del','删除帐单',1,1,'',212,2),(215,'duizhang/edit','对帐',1,1,'',212,1),(216,'','系统设置',1,1,'',0,1),(217,'setup/index','查看系统设置',1,1,'',216,1),(218,'setup/edit','修改系统设置',1,1,'',216,2),(219,'substation/show','显示月分佣',1,1,'',203,1),(220,'','每日抽用',1,1,'',0,1),(221,'chouyong/index','查看每日抽拥',1,1,'',220,1),(222,'','提现管理',1,1,'',0,1),(223,'tixian/index','查看提现',1,1,'',222,1),(224,'tixian/del','删除提现',1,1,'',222,2),(225,'tixian/edit','审核提现',1,1,'',222,3);
/*!40000 ALTER TABLE `web_auth_rule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_bill`
--

DROP TABLE IF EXISTS `web_bill`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_bill` (
  `bl_id` int(11) NOT NULL AUTO_INCREMENT,
  `du_id` int(11) DEFAULT '0' COMMENT '所属分销人员',
  `su_id` int(11) DEFAULT '0' COMMENT '所属分站',
  `wxg_id` int(11) DEFAULT '0' COMMENT '所属微信营销群组',
  `su_pl_id` int(11) DEFAULT '0' COMMENT '所属支付接口',
  `bl_sncode` varchar(36) DEFAULT '' COMMENT '订单编号',
  `bl_money` float(10,2) DEFAULT '0.00' COMMENT '金额',
  `bl_addtime` datetime DEFAULT NULL COMMENT '帐单添加时间',
  `bl_zfaddtime` datetime DEFAULT NULL COMMENT '帐单支付时间',
  `bl_status` int(11) DEFAULT '1' COMMENT '1待支付 2支付完成 3支付失败',
  `bl_code` varchar(36) DEFAULT NULL COMMENT '商户号标识，多商户时好区分',
  `bl_content` varchar(255) DEFAULT NULL COMMENT '备注信息',
  `bl_scale` int(11) DEFAULT '0' COMMENT '分销比例',
  `bl_scalemoney` float(10,2) DEFAULT '0.00' COMMENT '实拿金额',
  `bl_substationmoney` float(10,2) DEFAULT '0.00' COMMENT '平台赢利金额',
  PRIMARY KEY (`bl_id`)
) ENGINE=MyISAM AUTO_INCREMENT=65 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_bill`
--

LOCK TABLES `web_bill` WRITE;
/*!40000 ALTER TABLE `web_bill` DISABLE KEYS */;
INSERT INTO `web_bill` VALUES (61,12,11,39,8,'11_39_1673094964',9.90,'2023-01-07 20:36:04',NULL,1,NULL,NULL,20,1.98,7.92),(57,12,11,39,7,'11_39_1673094308',9.90,'2023-01-07 20:25:08',NULL,1,NULL,NULL,20,1.98,7.92),(64,14,11,42,7,'11_42_1677831996',9.90,'2023-03-03 16:26:36',NULL,1,NULL,NULL,90,8.91,0.99);
/*!40000 ALTER TABLE `web_bill` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_chouyong`
--

DROP TABLE IF EXISTS `web_chouyong`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_chouyong` (
  `cy_id` int(11) NOT NULL AUTO_INCREMENT,
  `cy_date` date NOT NULL,
  `cy_money` float(10,2) NOT NULL,
  PRIMARY KEY (`cy_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_chouyong`
--

LOCK TABLES `web_chouyong` WRITE;
/*!40000 ALTER TABLE `web_chouyong` DISABLE KEYS */;
/*!40000 ALTER TABLE `web_chouyong` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_dianka`
--

DROP TABLE IF EXISTS `web_dianka`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_dianka` (
  `dk_id` int(11) NOT NULL AUTO_INCREMENT,
  `su_id` int(11) NOT NULL DEFAULT '0',
  `dk_addtime` datetime NOT NULL,
  `dk_status` int(11) NOT NULL DEFAULT '1' COMMENT '1未支付 2已支付',
  `dk_pay_time` datetime DEFAULT NULL COMMENT '支付时间',
  `dk_money` float(10,2) NOT NULL DEFAULT '0.00',
  `dk_type` int(11) NOT NULL DEFAULT '1' COMMENT '1微信 2支付宝',
  PRIMARY KEY (`dk_id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_dianka`
--

LOCK TABLES `web_dianka` WRITE;
/*!40000 ALTER TABLE `web_dianka` DISABLE KEYS */;
INSERT INTO `web_dianka` VALUES (1,1,'2022-11-01 17:39:24',2,'2022-11-01 17:39:24',10000.00,3),(2,4,'2022-11-01 22:45:32',1,NULL,100.00,2),(3,5,'2022-11-23 12:17:03',1,NULL,11.00,2),(4,6,'2022-11-23 16:43:28',2,'2022-11-23 16:43:28',5.00,3),(5,7,'2022-11-25 15:16:46',2,'2022-11-25 15:16:46',5.00,3);
/*!40000 ALTER TABLE `web_dianka` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_dianka_log`
--

DROP TABLE IF EXISTS `web_dianka_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_dianka_log` (
  `dkl_id` int(11) NOT NULL AUTO_INCREMENT,
  `dkl_money` float(10,2) NOT NULL DEFAULT '0.00',
  `dkl_addtime` datetime NOT NULL,
  `su_id` int(11) NOT NULL DEFAULT '0',
  `bl_id` int(11) NOT NULL,
  `dkl_su_id` int(11) DEFAULT '0' COMMENT '用于分别有分站时候的扣费',
  PRIMARY KEY (`dkl_id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_dianka_log`
--

LOCK TABLES `web_dianka_log` WRITE;
/*!40000 ALTER TABLE `web_dianka_log` DISABLE KEYS */;
INSERT INTO `web_dianka_log` VALUES (1,1.98,'2022-12-03 10:05:48',11,35,0),(2,1.98,'2022-12-03 10:20:02',11,33,0),(3,0.20,'2022-12-04 08:38:17',11,49,0),(4,1.98,'2023-01-07 20:36:50',11,62,0);
/*!40000 ALTER TABLE `web_dianka_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_distribution`
--

DROP TABLE IF EXISTS `web_distribution`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_distribution` (
  `du_id` int(11) NOT NULL AUTO_INCREMENT,
  `su_id` int(11) DEFAULT '0' COMMENT '所属分站',
  `dg_id` int(11) DEFAULT '0' COMMENT '所属分销群组',
  `du_money` float(10,2) DEFAULT '0.00' COMMENT '分销余额',
  `du_name` varchar(36) DEFAULT NULL COMMENT '分销帐号',
  `du_pass` varchar(36) DEFAULT NULL COMMENT '分销密码',
  `du_addtime` datetime DEFAULT NULL COMMENT '开户时间1',
  `du_status` int(11) DEFAULT '1' COMMENT '1正常 2禁用',
  `du_phone` varchar(11) DEFAULT NULL COMMENT '手机号',
  `du_zfb` varchar(60) DEFAULT NULL COMMENT '支付宝帐号',
  `du_wx` varchar(60) DEFAULT NULL COMMENT '微信帐号',
  `du_smname` varchar(10) DEFAULT NULL COMMENT '实名信息',
  `du_tmp` int(1) DEFAULT '1',
  `du_tmpstr` text,
  PRIMARY KEY (`du_id`)
) ENGINE=MyISAM AUTO_INCREMENT=15 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_distribution`
--

LOCK TABLES `web_distribution` WRITE;
/*!40000 ALTER TABLE `web_distribution` DISABLE KEYS */;
INSERT INTO `web_distribution` VALUES (12,11,8,5.14,'123456','123456','2022-12-03 09:38:27',1,'15110061124','15110061124','15110061124','可乐',1,'14,'),(14,11,12,0.00,'123','123','2023-03-03 16:21:15',1,'123','123','123','123',1,'14,');
/*!40000 ALTER TABLE `web_distribution` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_distribution_group`
--

DROP TABLE IF EXISTS `web_distribution_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_distribution_group` (
  `dg_id` int(11) NOT NULL AUTO_INCREMENT,
  `su_id` int(11) DEFAULT '0' COMMENT '所属分站',
  `dg_title` varchar(36) DEFAULT NULL COMMENT '分销群组名称',
  `dg_status` int(11) DEFAULT '1' COMMENT '1启用 2禁用',
  `dg_count` int(11) DEFAULT '90' COMMENT '分销比例',
  `dg_content` varchar(255) DEFAULT NULL COMMENT '分销群组备注',
  PRIMARY KEY (`dg_id`)
) ENGINE=MyISAM AUTO_INCREMENT=13 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_distribution_group`
--

LOCK TABLES `web_distribution_group` WRITE;
/*!40000 ALTER TABLE `web_distribution_group` DISABLE KEYS */;
INSERT INTO `web_distribution_group` VALUES (12,11,'云端码支付：m.huan.ink',1,90,'');
/*!40000 ALTER TABLE `web_distribution_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_distribution_tixian`
--

DROP TABLE IF EXISTS `web_distribution_tixian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_distribution_tixian` (
  `dt_id` int(11) NOT NULL AUTO_INCREMENT,
  `su_id` int(11) DEFAULT '0' COMMENT '所属分站',
  `du_id` int(11) DEFAULT '0' COMMENT '所属分销会员',
  `dt_addtime` datetime DEFAULT NULL COMMENT '添加时间',
  `dt_shtime` datetime DEFAULT NULL COMMENT '审核时间',
  `dt_status` int(11) DEFAULT '1' COMMENT '1审核中 2通过 3拒绝 4已支付',
  `dt_money` float(10,2) DEFAULT '0.00' COMMENT '提现金额',
  `dt_content` varchar(255) DEFAULT NULL COMMENT '审核备注',
  `dt_img` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`dt_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_distribution_tixian`
--

LOCK TABLES `web_distribution_tixian` WRITE;
/*!40000 ALTER TABLE `web_distribution_tixian` DISABLE KEYS */;
INSERT INTO `web_distribution_tixian` VALUES (1,11,12,'2023-01-07 23:18:35',NULL,1,1.00,NULL,'/upload/face/1673104713.jpeg');
/*!40000 ALTER TABLE `web_distribution_tixian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_duizhang`
--

DROP TABLE IF EXISTS `web_duizhang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_duizhang` (
  `dz_id` int(11) NOT NULL AUTO_INCREMENT,
  `su_id` int(11) NOT NULL DEFAULT '0',
  `dz_date` date NOT NULL,
  `dz_money` float(10,2) NOT NULL,
  `dz_status` int(11) NOT NULL DEFAULT '1' COMMENT '1未对帐 2已对帐',
  PRIMARY KEY (`dz_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_duizhang`
--

LOCK TABLES `web_duizhang` WRITE;
/*!40000 ALTER TABLE `web_duizhang` DISABLE KEYS */;
/*!40000 ALTER TABLE `web_duizhang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_navigat_group`
--

DROP TABLE IF EXISTS `web_navigat_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_navigat_group` (
  `ns_id` int(11) NOT NULL DEFAULT '0',
  `group_id` int(11) DEFAULT '0',
  KEY `ns_group_id` (`ns_id`,`group_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_navigat_group`
--

LOCK TABLES `web_navigat_group` WRITE;
/*!40000 ALTER TABLE `web_navigat_group` DISABLE KEYS */;
INSERT INTO `web_navigat_group` VALUES (22,1),(23,1),(24,1),(25,1),(33,1),(33,4),(34,1),(35,1),(36,1),(37,1),(38,1),(39,1),(40,1);
/*!40000 ALTER TABLE `web_navigat_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_navigat_show`
--

DROP TABLE IF EXISTS `web_navigat_show`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_navigat_show` (
  `ns_id` int(11) NOT NULL AUTO_INCREMENT,
  `sns_id` int(11) DEFAULT '0',
  `ns_title` varchar(60) DEFAULT NULL,
  `ns_icon` varchar(40) DEFAULT NULL,
  `ns_sort` int(11) DEFAULT '999',
  `ns_status` int(11) DEFAULT '1' COMMENT '1正常，为0禁用',
  `ns_controller` varchar(32) DEFAULT NULL COMMENT '控制器',
  `ns_method` varchar(62) DEFAULT NULL COMMENT '方法',
  PRIMARY KEY (`ns_id`)
) ENGINE=MyISAM AUTO_INCREMENT=42 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_navigat_show`
--

LOCK TABLES `web_navigat_show` WRITE;
/*!40000 ALTER TABLE `web_navigat_show` DISABLE KEYS */;
INSERT INTO `web_navigat_show` VALUES (22,0,'权限模块','layui-icon-cols',16,1,'rule','index'),(23,0,'群组权限','layui-icon-group',14,1,'group','index'),(24,0,'用户管理','layui-icon-friends',13,1,'users','index'),(25,0,'导航管理','layui-icon-templeate-1',15,1,'navigat','index'),(33,0,'分站管理','layui-icon-transfer',1,1,'substation','index'),(34,0,'分站群组','layui-icon-slider',2,1,'substationgroup','index'),(35,0,'支付管理','layui-icon-vercode',3,1,'paylist','index'),(36,0,'点卡充值','',4,1,'dianka','index'),(37,0,'对帐管理','',5,1,'duizhang','index'),(38,0,'系统设置','',6,1,'setup','index'),(39,0,'每日抽佣','',7,1,'chouyong','index'),(40,0,'提现管理','',8,1,'tixian','index');
/*!40000 ALTER TABLE `web_navigat_show` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_paylist`
--

DROP TABLE IF EXISTS `web_paylist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_paylist` (
  `pl_id` int(11) NOT NULL AUTO_INCREMENT,
  `pl_title` varchar(36) DEFAULT NULL COMMENT '支付名称',
  `pl_status` int(11) DEFAULT '1' COMMENT '1正常 2禁用',
  `pl_content` varchar(255) DEFAULT NULL COMMENT '备注',
  `pl_url` varchar(255) DEFAULT NULL COMMENT '申请网站',
  `pl_ico` varchar(255) DEFAULT NULL COMMENT '支付图标',
  `pl_code` varchar(30) DEFAULT NULL COMMENT '支付编码',
  `pl_actname` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`pl_id`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_paylist`
--

LOCK TABLES `web_paylist` WRITE;
/*!40000 ALTER TABLE `web_paylist` DISABLE KEYS */;
INSERT INTO `web_paylist` VALUES (3,'微信商户',1,'','https://pay.weixin.qq.com/','/upload/pay/ico/1655447979.png','payweixin','Appid|AppSecret|商户号|密钥'),(5,'云端码支付-支持个人收款码识别-微信云端免输入',1,'这里不要修改，去管理后台设置支付','http://m.huan.ink','','payoreo','Appid|秘钥');
/*!40000 ALTER TABLE `web_paylist` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_qwxgroup`
--

DROP TABLE IF EXISTS `web_qwxgroup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_qwxgroup` (
  `qwxg_id` int(11) NOT NULL AUTO_INCREMENT,
  `du_id` int(11) DEFAULT '0' COMMENT '所属分销人员',
  `su_id` int(11) DEFAULT '0' COMMENT '所属分站人员',
  `qwxg_title` varchar(255) DEFAULT NULL COMMENT '群名称',
  `qwxg_status` int(1) DEFAULT '1' COMMENT '1启用 2禁用',
  `qwxg_addtime` datetime DEFAULT '0000-00-00 00:00:00',
  `qwxg_paylists` varchar(250) DEFAULT NULL COMMENT '支付方式',
  `qwxg_paytype` int(1) DEFAULT '1' COMMENT '1单群付费  2VIP付费',
  `qwxg_money` float(10,2) DEFAULT '0.00' COMMENT 'VIP付费，',
  `qwxg_readcount` int(11) DEFAULT '1',
  PRIMARY KEY (`qwxg_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_qwxgroup`
--

LOCK TABLES `web_qwxgroup` WRITE;
/*!40000 ALTER TABLE `web_qwxgroup` DISABLE KEYS */;
INSERT INTO `web_qwxgroup` VALUES (1,2,2,'群名称内容',1,'0000-00-00 00:00:00',NULL,1,0.00,1);
/*!40000 ALTER TABLE `web_qwxgroup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_setup`
--

DROP TABLE IF EXISTS `web_setup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_setup` (
  `wxopen` int(11) NOT NULL DEFAULT '1',
  `appid` varchar(36) NOT NULL,
  `appsecret` varchar(36) NOT NULL,
  `mchid` varchar(36) NOT NULL,
  `apikey` varchar(200) NOT NULL,
  `zfbopen` int(11) DEFAULT '1',
  `zfbappid` varchar(36) NOT NULL,
  `zfbskey` text NOT NULL,
  `zfbgkey` text NOT NULL,
  `text1` text,
  `text2` text,
  `text3` text,
  `text4` text,
  `text5` text,
  `text6` text,
  `text7` text,
  `text8` text,
  `text9` text,
  `text10` text,
  `text11` text,
  `text12` text,
  `text13` text,
  `text14` text,
  `text15` text,
  `text16` text,
  `text17` text,
  `dkgg_content` varchar(255) NOT NULL,
  `wxonoff` int(11) NOT NULL DEFAULT '1'
) ENGINE=MyISAM DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_setup`
--

LOCK TABLES `web_setup` WRITE;
/*!40000 ALTER TABLE `web_setup` DISABLE KEYS */;
INSERT INTO `web_setup` VALUES (2,'wx10aecbcf31a894a1','bbbcffe18516b960b57c805695db8ab6','1','1',1,'2021001166613270','MIIEpAIBAAKCAQEAmd7dZWvviAmsdoYRBG7YdVmk6CD1x8VviBmRZ+ue3exNztdj6VAOQ7MuuL53yW9Rc0zTPLmZW2xH2NcZTVU10OHlaqJAMkDbFpujWdzEuNrj3rYDIlZlOYkVFbgbPyM9KwlhGGP6v60j3MKn3FhRT69yQqOPSn8ld5C9WZ8TZr1rb505iGA389HFU4DODYZVdhjhpXrzCXB7mUL/LnoV841y2pa+Cgg967S2nXV0M7Ux6eg+wkyYU/6zMllBKzn/59m75xOhs3AtU/cH3EaO4exEZCtX3sFie/bJLlgEwCUqQ9mfdhYm26TqUggyOhmLUbOkxecztTJuwd4foagvVwIDAQABAoIBAF9d9SSGOGi9binrwCJaPUjGbeH9g7f0k8Lr7eZV8Bol+renYeJaXuzw4pVYX8/2caofxJDPi9BRFVq9Po5isL8tM07bDyTWc7PYdO8eWMMlz7PaZajjmUuGvg2/FQwV4DSLVKWUWfZw7lhGQVndV1AnMo9A5m/KzEMF74XbhV/YMtmpX+ijVfbe8KFtX41UvaLM021QR2/GegehDIyKyhF6MOedqntUv37EjQIGZ7vyFs11i+Z/buEfzyHRQHEFrTkUpdrwDcTy+lYfKG7AoV2C5zROgjwyjlVldFFHt8AW97Wu5vt6kDzCyp5plp9qv7x1tua3ZTPDdCM8GD8tpaECgYEAzKlfcI3ZQLsma4O2tva4E3rZbS3q/d+eDk91XE+sUwf0XTVJihxl5Btc9R9/SC+EBVNuQ6tMxiqDr33szX/7EP08ekJlEg8WfXBEt9ShESyKzgRoJKAJs5NQ79y+4lXE84/GruM6S52KlRas7MeHUOd3VtJyNKVpI+ttJNJ39qcCgYEAwHfgAc01/nyfh9FAZnh16o51QfiE3e0Cj2JM63VcfvJNW6Rj8qW1fhZtDAcYLN8NgPfVt6DAEa/6KKvORVTZ0J2fxx6dx4t9GurXJaV1uu4IK7nvCWedlNRXtnLoEP2L7C3NZOO/YJnNuVoCq8MFFvf0029BKlO933VJjGakx9ECgYEAq09GxQbnCCjfUvVwVpwTnrKhFqNt5M1uFppqKTfDjcjFwdNd2A5HN3W0DLYtq3Wic3bPgDL90444pgeo1KbAuArQuaGjykb400zLKHkBzUdUdHf52FZhaH/yKqTC3t9eOWVqsG8hF7QqEPtnCddGK/Fj0jfbQrgGVvu0YzMNGVcCgYASRE5SXXOeb52EemuuTgiC9npShI+3sGLp0N6UClN5CO4moHeL9AZBrUc0OQgmWhUiBGOYRf10sEsBySyOj/sMPamIcHNxGOAKyfcZb5a44xaLb94r+lWOZojcnBNCaY36IG66AJONS4um59ARFTVKdMYbuxdoOQJwTuVoGeXRwQKBgQC/oAPE9BliEZ9Iscn6DcL0BQJMTBpvXAmSB/V06T8KDkXzfxQEGJtc1U3PL3i8XwT7WSRmR6vGufHBPhj1bRZLXxwVlBR6f7SLNv/sVOfhkGaaXU843dmGhAEXCvMkKdsLqnRHwysFhXKlUK9Q1qid38u7f4GgQvXFeFmnni8eaQ==','MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEA5YlIXuPgUIVL8EvN6/2Kc4nj9nXkkfdvRv0VHZacOshr48JDKekfSFajZLEWijn9Da+npoAh6s+GrGZi4UfCvymc0CExs9tcuGntkXkZVSksmv3PUqv2l29DVRCI9c753bO8Ktk4US1YiRbZkLSSxZi4uiBaBxQePFtwKj/qwZWdosFBRpR7OHDLNcOxFRrXSbxhxEp/cxfnmh5LAuy4OGAPr5Rj0g4K5Wyw7W1DB/0oEA3nhqupEUiDu0Z3QkjXs2Q099pd1gj96K1v0M144slZjHsy1x237wKMxd/5mh8OZjS9UqGc+rTbG7jYlAd4No3ED2iZp7Fi3cn5huuhDwIDAQAB','https://yq9pu32e9v.feishu.cn/docx/doxcn4DUuUghwu8NluJ10a6rKag','https://yq9pu32e9v.feishu.cn/docx/doxcnyG5qNQinTHj9Os0Aptch1e','https://yq9pu32e9v.feishu.cn/docx/doxcnxMpkxNfYlNw9dJPuLi4CUf','https://yq9pu32e9v.feishu.cn/docx/doxcnHg78top5eIORHT5dUwpRjb','https://yq9pu32e9v.feishu.cn/docx/doxcnq2jSaSbYrkfstVaHoDn9Pc','https://yq9pu32e9v.feishu.cn/docx/doxcnA63zwf7iWMs9WcZJLc2LOf','https://yq9pu32e9v.feishu.cn/docx/doxcnfVXmcnIrgV0BWSu3vQ9J2b','https://yq9pu32e9v.feishu.cn/docx/doxcnsaLi9Ff8wFoEeeaHm7z3mF','https://yq9pu32e9v.feishu.cn/docx/doxcnWf0nMXwUIzwrEl8tr1J4x7','https://yq9pu32e9v.feishu.cn/docx/doxcnTrGrhgEeaTtzIf9XWTdAZc','https://yq9pu32e9v.feishu.cn/docx/doxcnLumiBz0gBw5wpXYRPbponh','https://yq9pu32e9v.feishu.cn/docx/doxcn629MlmsLiLt857x3qioZme','https://yq9pu32e9v.feishu.cn/docx/doxcnuORCnzVOKqGwO31TMF90bd','https://yq9pu32e9v.feishu.cn/docx/doxcnN7KETrQIz3dIqTt0LRREKh','https://yq9pu32e9v.feishu.cn/docx/doxcnPa16EOzpVeHzyTVrUhEF4W','https://yq9pu32e9v.feishu.cn/docx/doxcnvdYVtPJlHsXj0a7xLSxwue','https://yq9pu32e9v.feishu.cn/docx/doxcneUjpzeEfrHbNX5zXKdSxYR','微信支付接口暂时关闭，请使用支付宝接口',1);
/*!40000 ALTER TABLE `web_setup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_substation`
--

DROP TABLE IF EXISTS `web_substation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_substation` (
  `su_id` int(11) NOT NULL AUTO_INCREMENT,
  `su_g_id` int(11) DEFAULT '0' COMMENT '分站所属群组',
  `su_status` int(11) DEFAULT '1' COMMENT '分站状态 1正常 2禁用 3到期',
  `su_domain` varchar(120) DEFAULT NULL COMMENT '分站域名',
  `su_title` varchar(60) DEFAULT NULL COMMENT '分站名称',
  `su_name` varchar(32) DEFAULT NULL COMMENT '分站帐号',
  `su_pass` varchar(36) DEFAULT NULL COMMENT '分站密码',
  `su_addtime` datetime DEFAULT NULL COMMENT '分站添加时间',
  `su_endtime` date DEFAULT NULL COMMENT '分站到期时间',
  `su_dk` float(10,2) NOT NULL DEFAULT '0.00' COMMENT '点卡余额',
  `su_dk_cd` int(11) NOT NULL DEFAULT '20',
  `su_s_id` int(11) DEFAULT '0',
  `su_fzonoff` int(11) DEFAULT '1',
  `su_fz_money` float(10,2) DEFAULT '0.00',
  `su_content` varchar(255) DEFAULT NULL COMMENT '备注',
  `count_daymoney` float(10,2) NOT NULL DEFAULT '0.00',
  `count_zmoney` float(10,2) NOT NULL DEFAULT '0.00',
  `count_zylmoney` float(10,2) NOT NULL DEFAULT '0.00',
  `wxonoff` int(11) NOT NULL DEFAULT '1',
  PRIMARY KEY (`su_id`)
) ENGINE=MyISAM AUTO_INCREMENT=13 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_substation`
--

LOCK TABLES `web_substation` WRITE;
/*!40000 ALTER TABLE `web_substation` DISABLE KEYS */;
INSERT INTO `web_substation` VALUES (11,8,1,'ke1.blogxy.shop','云端码支付：m.huan.ink','mengling','123456','2022-12-03 09:30:57','2053-05-03',992.86,20,0,1,0.00,'云端码支付：m.huan.ink',0.00,0.00,0.00,1);
/*!40000 ALTER TABLE `web_substation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_substation_group`
--

DROP TABLE IF EXISTS `web_substation_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_substation_group` (
  `su_g_id` int(11) NOT NULL AUTO_INCREMENT,
  `su_g_title` varchar(255) DEFAULT '36' COMMENT '分站群组名称',
  `su_g_day` int(11) DEFAULT '0' COMMENT '分站群组时间，0不限，',
  `su_g_paylist` varchar(255) DEFAULT NULL COMMENT '分站群组支付方式json保存',
  `su_g_content` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`su_g_id`)
) ENGINE=MyISAM AUTO_INCREMENT=12 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_substation_group`
--

LOCK TABLES `web_substation_group` WRITE;
/*!40000 ALTER TABLE `web_substation_group` DISABLE KEYS */;
INSERT INTO `web_substation_group` VALUES (8,'合作商',0,'3,5,','云端码支付：m.huan.ink');
/*!40000 ALTER TABLE `web_substation_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_substation_paylist`
--

DROP TABLE IF EXISTS `web_substation_paylist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_substation_paylist` (
  `su_pl_id` int(11) NOT NULL AUTO_INCREMENT,
  `su_id` int(11) DEFAULT '0' COMMENT '分站ID',
  `pl_id` int(11) DEFAULT '0' COMMENT '对应支付ID',
  `su_pl_status` int(11) DEFAULT '1' COMMENT '1启用 2禁用',
  `su_pl_content_1` varchar(255) DEFAULT NULL,
  `su_pl_content_2` varchar(255) DEFAULT NULL,
  `su_pl_content_3` varchar(255) DEFAULT NULL,
  `su_pl_content_4` varchar(255) DEFAULT NULL,
  `su_pl_content_5` varchar(255) DEFAULT NULL,
  `su_pl_content_6` varchar(255) DEFAULT NULL,
  `su_pl_content_7` varchar(255) DEFAULT NULL,
  `su_pl_content_8` varchar(255) DEFAULT NULL,
  `su_pl_content_9` varchar(255) DEFAULT NULL,
  `su_pl_content_10` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`su_pl_id`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_substation_paylist`
--

LOCK TABLES `web_substation_paylist` WRITE;
/*!40000 ALTER TABLE `web_substation_paylist` DISABLE KEYS */;
INSERT INTO `web_substation_paylist` VALUES (8,11,2,1,'201906143704','2bfff2204b940e58a332a8a5fc8da9be','','','','','','','',''),(7,11,5,1,'160447446','cbedb9aaffd604101d68d50033bf87d6','','','','','','','','');
/*!40000 ALTER TABLE `web_substation_paylist` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_substation_tixian`
--

DROP TABLE IF EXISTS `web_substation_tixian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_substation_tixian` (
  `st_id` int(11) NOT NULL AUTO_INCREMENT,
  `su_id` int(11) NOT NULL DEFAULT '0' COMMENT '所属分站',
  `su_addtime` datetime DEFAULT NULL COMMENT '添加时间',
  `su_shtime` datetime DEFAULT NULL COMMENT '审核时间',
  `st_status` int(11) DEFAULT '1' COMMENT '	1审核中 2通过 3拒绝 4已支付	',
  `su_money` float(10,2) DEFAULT '0.00' COMMENT '提现金额',
  `su_content` varchar(250) DEFAULT NULL COMMENT '审核备注',
  `su_img` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`st_id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_substation_tixian`
--

LOCK TABLES `web_substation_tixian` WRITE;
/*!40000 ALTER TABLE `web_substation_tixian` DISABLE KEYS */;
INSERT INTO `web_substation_tixian` VALUES (1,65,'2022-08-11 14:25:01','2022-08-11 14:38:45',3,1.00,'审核备注','/upload/face/1660198756.png'),(2,65,'2022-08-11 14:39:15','2022-08-11 14:41:53',4,1.94,'审核备注','/upload/face/1660199954.png'),(3,65,'2022-08-11 14:43:48','2022-08-11 14:44:06',4,1.00,'','/upload/face/1660200223.png'),(4,17,'2022-08-29 16:11:58','2022-09-01 14:00:20',4,227.00,'','/upload/face/1661760713.jpeg');
/*!40000 ALTER TABLE `web_substation_tixian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_users`
--

DROP TABLE IF EXISTS `web_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_users` (
  `u_id` int(11) NOT NULL AUTO_INCREMENT,
  `u_phone` varchar(11) DEFAULT NULL,
  `u_password` varchar(36) DEFAULT NULL,
  `u_nickname` varchar(36) DEFAULT NULL,
  `u_status` int(11) DEFAULT '1' COMMENT '1开启 2禁用',
  `u_regtime` datetime DEFAULT NULL,
  `u_this_time` datetime DEFAULT NULL,
  `u_this_ip` varchar(128) DEFAULT NULL,
  `u_last_time` datetime DEFAULT NULL,
  `u_last_ip` varchar(128) DEFAULT NULL,
  `u_count` int(11) DEFAULT '0',
  `u_supermanage` int(11) DEFAULT '1' COMMENT '1非超级管理员 2超级管理员',
  PRIMARY KEY (`u_id`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_users`
--

LOCK TABLES `web_users` WRITE;
/*!40000 ALTER TABLE `web_users` DISABLE KEYS */;
INSERT INTO `web_users` VALUES (4,'18888888888','e10adc3949ba59abbe56e057f20f883e',NULL,1,'2020-10-31 21:57:51','2023-03-03 16:21:34','121.13.130.56','2023-03-03 16:16:14','121.13.130.56',627,2);
/*!40000 ALTER TABLE `web_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_users_logs`
--

DROP TABLE IF EXISTS `web_users_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_users_logs` (
  `ul_id` int(11) NOT NULL AUTO_INCREMENT,
  `u_id` int(11) DEFAULT '0',
  `ul_addtime` datetime DEFAULT NULL,
  `ul_ip` varchar(128) DEFAULT NULL,
  `ul_type` int(11) DEFAULT '1' COMMENT '1登录 2退出 3修改密码',
  PRIMARY KEY (`ul_id`)
) ENGINE=MyISAM AUTO_INCREMENT=196 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_users_logs`
--

LOCK TABLES `web_users_logs` WRITE;
/*!40000 ALTER TABLE `web_users_logs` DISABLE KEYS */;
INSERT INTO `web_users_logs` VALUES (1,4,'2022-09-15 14:33:07','222.78.116.136',1),(2,4,'2022-09-15 14:33:29','222.78.116.136',1),(3,4,'2022-09-18 14:02:26','218.70.205.18',1),(4,4,'2022-09-18 15:22:27','120.229.186.47',1),(5,4,'2022-09-18 15:56:45','123.168.80.202',1),(6,4,'2022-09-18 16:53:42','39.128.161.87',1),(7,4,'2022-09-18 17:42:22','36.142.166.10',1),(8,4,'2022-09-18 19:18:03','180.136.48.22',1),(9,4,'2022-09-18 19:29:46','207.148.66.57',1),(10,4,'2022-09-19 22:59:50','117.152.182.44',1),(11,4,'2022-09-19 23:00:20','117.152.182.44',1),(12,4,'2022-09-20 11:40:25','111.0.121.189',1),(13,4,'2022-09-21 16:25:54','115.63.173.91',1),(14,4,'2022-09-22 10:22:09','120.219.74.118',1),(15,4,'2022-09-24 15:53:34','113.69.177.153',1),(16,4,'2022-09-25 18:47:20','223.8.26.103',1),(17,4,'2022-09-25 19:45:46','223.106.24.19',1),(18,4,'2022-09-25 22:44:46','106.80.137.78',1),(19,4,'2022-09-27 17:35:45','220.192.58.37',1),(20,4,'2022-09-28 12:31:02','115.63.171.60',1),(21,4,'2022-09-28 16:57:02','124.238.134.109',1),(22,4,'2022-09-28 16:57:18','124.238.134.109',1),(23,4,'2022-09-29 06:05:11','47.57.68.110',1),(24,4,'2022-09-29 06:05:28','47.57.68.110',1),(25,4,'2022-09-29 06:06:28','47.57.68.110',1),(26,4,'2022-09-30 22:05:03','223.87.252.215',1),(27,4,'2022-10-03 07:34:58','183.251.19.47',1),(28,4,'2022-10-04 07:43:40','103.152.220.108',1),(29,4,'2022-10-04 21:50:49','111.32.82.253',1),(30,4,'2022-10-07 19:41:22','171.115.188.85',1),(31,4,'2022-10-08 02:51:27','171.115.188.85',1),(32,4,'2022-10-09 01:31:39','120.229.149.24',1),(33,4,'2022-10-10 14:42:16','115.60.176.144',1),(34,4,'2022-10-10 15:10:06','221.14.215.159',1),(35,4,'2022-10-11 10:44:30','36.143.41.123',1),(36,4,'2022-10-11 22:03:53','115.49.110.41',1),(37,4,'2022-10-12 13:02:18','223.8.22.143',1),(38,4,'2022-10-13 20:58:07','111.22.182.103',1),(39,4,'2022-10-13 21:01:36','111.22.182.103',1),(40,4,'2022-10-14 23:09:43','114.102.133.151',1),(41,4,'2022-10-14 23:10:00','43.201.48.148',1),(42,4,'2022-10-15 21:34:13','220.173.58.26',1),(43,4,'2022-10-16 18:07:12','202.104.83.134',1),(44,4,'2022-10-16 22:42:04','36.147.119.133',1),(45,4,'2022-10-17 16:55:49','42.48.198.41',1),(46,4,'2022-10-17 16:58:45','42.48.198.41',1),(47,4,'2022-10-18 08:59:33','58.44.3.15',1),(48,4,'2022-10-19 13:36:28','222.67.225.196',1),(49,4,'2022-10-21 19:07:16','1.49.222.1',1),(50,4,'2022-10-21 22:55:11','1.49.222.1',1),(51,4,'2022-10-22 08:26:38','1.49.222.1',1),(52,4,'2022-10-23 21:13:18','103.172.41.182',1),(53,4,'2022-10-23 21:14:53','103.172.41.187',1),(54,4,'2022-10-23 21:14:54','103.172.41.182',1),(55,4,'2022-10-26 13:37:51','116.163.60.30',1),(56,4,'2022-10-27 16:14:22','60.10.139.176',1),(57,4,'2022-10-27 20:22:06','60.10.139.176',1),(58,4,'2022-10-28 21:11:45','39.180.85.145',1),(59,4,'2022-10-28 21:43:03','39.180.85.145',1),(60,4,'2022-10-28 21:43:06','39.180.85.145',1),(61,4,'2022-10-29 10:23:02','123.52.211.28',1),(62,4,'2022-10-29 10:28:03','60.10.139.176',1),(63,4,'2022-10-30 17:12:40','111.175.63.192',1),(64,4,'2022-10-30 21:53:51','183.217.191.0',1),(65,4,'2022-10-30 22:05:12','183.217.191.0',1),(66,4,'2022-11-01 00:31:28','116.252.139.153',1),(67,4,'2022-11-01 15:18:35','182.47.151.218',1),(68,4,'2022-11-01 15:21:14','182.47.151.218',1),(69,4,'2022-11-01 15:22:19','182.47.151.218',1),(70,4,'2022-11-01 16:57:47','182.47.151.218',1),(71,4,'2022-11-01 16:59:47','222.78.116.224',1),(72,4,'2022-11-01 16:59:47','222.78.116.224',1),(73,4,'2022-11-01 17:25:08','222.78.116.224',1),(74,4,'2022-11-01 17:25:08','222.78.116.224',1),(75,4,'2022-11-01 17:45:51','223.8.22.106',1),(76,4,'2022-11-01 17:55:23','36.161.10.180',1),(77,4,'2022-11-01 22:26:25','36.161.10.180',1),(78,4,'2022-11-01 22:30:19','183.199.207.74',1),(79,4,'2022-11-02 05:20:26','60.255.196.60',1),(80,4,'2022-11-02 05:20:26','60.255.196.60',1),(81,4,'2022-11-02 10:09:25','36.161.10.180',1),(82,4,'2022-11-03 00:18:59','183.199.207.74',1),(83,4,'2022-11-03 17:33:22','222.78.116.93',1),(84,4,'2022-11-03 22:00:53','61.190.182.85',1),(85,4,'2022-11-05 01:08:27','182.47.150.112',1),(86,4,'2022-11-05 12:53:31','175.42.90.80',1),(87,4,'2022-11-05 21:23:56','223.8.22.106',1),(88,4,'2022-11-06 04:13:29','120.39.188.90',1),(89,4,'2022-11-06 14:04:00','1.193.124.82',1),(90,4,'2022-11-06 14:08:46','120.39.188.90',1),(91,4,'2022-11-07 15:56:32','182.47.150.112',1),(92,4,'2022-11-07 18:12:39','203.218.145.91',1),(93,4,'2022-11-07 19:39:42','36.161.1.232',1),(94,4,'2022-11-09 21:57:32','222.78.116.93',1),(95,4,'2022-11-10 12:20:59','182.47.150.112',1),(96,4,'2022-11-10 12:21:05','182.47.150.112',1),(97,4,'2022-11-10 12:22:01','182.47.150.112',1),(98,4,'2022-11-10 20:33:17','175.11.216.251',1),(99,4,'2022-11-10 22:54:06','222.78.116.1',1),(100,4,'2022-11-11 08:15:09','222.78.116.1',1),(101,4,'2022-11-11 11:28:17','39.70.30.132',1),(102,4,'2022-11-12 14:11:41','182.150.160.182',1),(103,4,'2022-11-12 15:18:34','14.111.218.74',1),(104,4,'2022-11-12 15:19:46','101.30.138.83',1),(105,4,'2022-11-13 02:00:59','103.142.140.83',1),(106,4,'2022-11-13 06:20:15','27.156.182.148',1),(107,4,'2022-11-16 11:14:47','223.79.200.94',1),(108,4,'2022-11-16 19:08:58','183.28.5.164',1),(109,4,'2022-11-18 00:52:27','36.5.171.4',1),(110,4,'2022-11-18 01:24:01','36.161.1.232',1),(111,4,'2022-11-18 16:28:16','49.94.40.40',1),(112,4,'2022-11-20 16:36:26','222.78.116.130',1),(113,4,'2022-11-20 23:00:01','182.124.36.24',1),(114,4,'2022-11-23 10:32:51','218.18.130.55',1),(115,4,'2022-11-23 15:04:05','101.71.109.20',1),(116,4,'2022-11-23 18:53:32','183.31.66.195',1),(117,4,'2022-11-23 18:56:38','183.31.66.195',1),(118,4,'2022-11-24 12:37:56','39.149.218.220',1),(119,4,'2022-11-25 10:55:28','218.18.130.55',1),(120,4,'2022-11-25 11:32:11','223.8.26.64',1),(121,4,'2022-11-25 22:17:43','120.219.10.132',1),(122,4,'2022-11-26 11:56:30','222.78.116.130',1),(123,4,'2022-11-26 11:56:31','112.244.218.150',1),(124,4,'2022-11-26 19:04:30','113.122.160.165',1),(125,4,'2022-11-26 21:50:32','119.187.83.100',1),(126,4,'2022-11-27 18:21:41','222.78.119.87',1),(127,4,'2022-11-27 18:21:55','106.114.119.223',1),(128,4,'2022-11-28 11:09:53','222.78.116.2',1),(129,4,'2022-11-29 14:42:01','175.9.120.114',1),(130,4,'2022-11-29 15:09:29','115.200.199.155',1),(131,4,'2022-11-29 19:44:15','119.123.65.52',1),(132,4,'2022-11-30 12:23:56','183.198.162.28',1),(133,4,'2022-11-30 15:47:33','119.123.69.186',1),(134,4,'2022-12-01 14:15:13','113.15.117.245',1),(135,4,'2022-12-01 17:19:07','113.122.160.165',1),(136,4,'2022-12-01 23:27:12','223.73.216.24',1),(137,4,'2022-12-01 23:54:21','157.122.168.221',1),(138,4,'2022-12-01 23:54:54','157.122.168.221',1),(139,4,'2022-12-01 23:57:06','157.122.168.221',1),(140,4,'2022-12-01 23:58:26','157.122.168.221',1),(141,4,'2022-12-02 00:00:36','127.0.0.1',1),(142,4,'2022-12-02 00:08:36','157.122.168.221',1),(143,4,'2022-12-02 00:10:33','157.122.168.221',1),(144,4,'2022-12-02 05:03:45','14.119.186.5',1),(145,4,'2022-12-02 05:04:38','14.119.186.5',1),(146,4,'2022-12-02 05:05:15','14.119.186.5',1),(147,4,'2022-12-02 05:05:42','14.119.186.5',1),(148,4,'2022-12-02 05:05:54','14.119.186.5',1),(149,4,'2022-12-02 13:07:47','223.8.26.64',1),(150,4,'2022-12-02 20:07:14','223.88.30.217',1),(151,4,'2022-12-02 20:36:34','119.108.108.254',1),(152,4,'2022-12-03 00:41:13','120.230.119.102',1),(153,4,'2022-12-03 01:00:12','223.73.216.29',1),(154,4,'2022-12-03 01:29:19','27.30.128.128',1),(155,4,'2022-12-03 01:33:53','27.30.128.128',1),(156,4,'2022-12-03 08:09:39','112.244.35.144',1),(157,4,'2022-12-03 09:28:20','223.8.26.64',1),(158,4,'2022-12-03 09:41:32','223.8.26.64',1),(159,4,'2022-12-03 10:02:19','223.8.26.64',1),(160,4,'2022-12-03 10:02:44','222.78.116.2',1),(161,4,'2022-12-03 11:15:11','110.176.53.141',1),(162,4,'2022-12-03 11:17:56','59.53.17.140',1),(163,4,'2022-12-03 11:17:57','110.176.53.141',1),(164,4,'2022-12-03 11:19:13','59.53.17.140',1),(165,4,'2022-12-03 11:46:39','124.119.116.105',1),(166,4,'2022-12-03 11:48:59','59.53.17.140',1),(167,4,'2022-12-03 14:37:48','223.8.26.64',1),(168,4,'2022-12-03 14:50:36','223.8.26.64',1),(169,4,'2022-12-03 15:08:08','39.149.18.184',1),(170,4,'2022-12-03 15:29:43','39.149.18.184',1),(171,4,'2022-12-03 15:29:45','39.149.18.184',1),(172,4,'2022-12-03 16:26:15','110.176.52.52',1),(173,4,'2022-12-03 17:57:27','223.8.26.64',1),(174,4,'2022-12-03 19:32:15','27.186.192.201',1),(175,4,'2022-12-03 19:38:47','122.96.32.28',1),(176,4,'2022-12-03 20:25:14','112.3.149.22',1),(177,4,'2022-12-03 20:59:27','120.239.108.36',1),(178,4,'2022-12-03 20:59:30','120.239.108.36',1),(179,4,'2022-12-03 20:59:30','120.239.108.36',1),(180,4,'2022-12-03 20:59:30','120.239.108.36',1),(181,4,'2022-12-04 07:49:28','112.51.216.206',1),(182,4,'2022-12-04 07:50:44','175.5.23.123',1),(183,4,'2022-12-04 07:51:20','112.51.216.206',1),(184,4,'2022-12-04 08:16:13','27.31.215.226',1),(185,4,'2022-12-04 08:18:50','39.144.248.153',1),(186,4,'2022-12-04 08:21:10','110.82.10.190',1),(187,4,'2022-12-04 08:24:59','223.8.26.64',1),(188,4,'2022-12-04 08:59:55','36.249.215.54',1),(189,4,'2022-12-04 09:01:16','36.249.215.54',1),(190,4,'2022-12-04 09:02:34','36.249.215.54',1),(191,4,'2022-12-04 12:02:39','111.25.4.199',1),(192,4,'2023-01-05 10:34:57','182.132.137.126',1),(193,4,'2023-01-07 20:13:34','203.168.10.122',1),(194,4,'2023-03-03 16:16:14','121.13.130.56',1),(195,4,'2023-03-03 16:21:34','121.13.130.56',1);
/*!40000 ALTER TABLE `web_users_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_wxgroup`
--

DROP TABLE IF EXISTS `web_wxgroup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_wxgroup` (
  `wxg_id` int(11) NOT NULL AUTO_INCREMENT,
  `du_id` int(11) DEFAULT '0' COMMENT '所属分销人员',
  `su_id` int(11) DEFAULT '0' COMMENT '所属分站',
  `wxg_money` float(10,2) DEFAULT '8.80' COMMENT '收款金额',
  `wxg_img` varchar(255) NOT NULL,
  `wxg_title` varchar(60) DEFAULT NULL COMMENT '群名称',
  `wxg_subtitle` varchar(60) NOT NULL,
  `wxg_status` int(11) NOT NULL DEFAULT '1' COMMENT '1启用 2禁用',
  `wxg_addtime` datetime NOT NULL,
  `wxg_qjj_title` varchar(60) NOT NULL,
  `wxg_qjj_content` varchar(255) NOT NULL,
  `wxg_buttitle` varchar(120) NOT NULL,
  `wxg_redcount` varchar(9) NOT NULL DEFAULT '10万+',
  `wxg_dzcount` int(11) NOT NULL DEFAULT '324',
  `wxg_xxcount` int(11) NOT NULL DEFAULT '341',
  `wxg_kuai_title` varchar(60) NOT NULL,
  `wxg_kuai_content` text NOT NULL,
  `wxg_qunyou_content` text NOT NULL,
  `wxg_adurl` varchar(255) NOT NULL,
  `wxg_readcount` int(11) NOT NULL DEFAULT '1',
  `wxg_headfile` varchar(36) NOT NULL DEFAULT 'za',
  `wxg_kefu` varchar(120) NOT NULL,
  `wxg_content` varchar(250) DEFAULT NULL,
  `wxg_type` int(11) NOT NULL DEFAULT '1' COMMENT '1为图文 2为单图',
  `wxg_kuai_title1` varchar(60) DEFAULT NULL,
  `wxg_kuai_imgs1` text,
  `wxg_jhao` int(11) DEFAULT '1',
  `wxg_jhaoimg` varchar(250) DEFAULT NULL,
  `wxg_jhaotitle` varchar(250) DEFAULT NULL,
  `wxg_jhaocontent` varchar(250) DEFAULT NULL,
  `wxg_paylists` varchar(250) DEFAULT NULL,
  `wxonoff` int(11) NOT NULL DEFAULT '1',
  PRIMARY KEY (`wxg_id`)
) ENGINE=MyISAM AUTO_INCREMENT=43 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_wxgroup`
--

LOCK TABLES `web_wxgroup` WRITE;
/*!40000 ALTER TABLE `web_wxgroup` DISABLE KEYS */;
INSERT INTO `web_wxgroup` VALUES (39,12,11,9.90,'/upload/face/1673104434.jpeg','全网吃瓜VIP群','吃瓜VIP群',1,'2023-01-07 23:14:01','群简介','','9.9全网吃瓜VIP群','10万+',3659,665,'常见问题','副标题1----回答问题1\n副标题2----回答问题2\n副标题3----回答问题3','清澈的眼眸----真的太感谢群主了----128\n真的太感谢群主了----323\n真的太感谢群主了----666\n真的太感谢群主了----32\n真的太感谢群主了----65','/upload/face/1673095033.jpeg',27,'qq','/upload/face/1673094345.jpeg','',1,'','',1,'','','','7,',1),(42,14,11,9.90,'/upload/face/1677831760.jpeg','付费入群','付费入群',1,'2023-03-03 16:22:51','群简介','','加入群，学习更多副业知识','10万+',3659,665,'常见问题','副标题1----回答问题1\n副标题2----回答问题2\n副标题3----回答问题3','清澈的眼眸----真的太感谢群主了----128\n真的太感谢群主了----323\n真的太感谢群主了----666\n真的太感谢群主了----32\n真的太感谢群主了----65','',3,'qq','','云端码支付：m.huan.ink',1,'','',1,'','VIP专属客服','出现不能付款，不能入群等问题，请联系我！看到信息发回','7,',1);
/*!40000 ALTER TABLE `web_wxgroup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `web_wxgroup_tmp`
--

DROP TABLE IF EXISTS `web_wxgroup_tmp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `web_wxgroup_tmp` (
  `wxgt_id` int(11) NOT NULL AUTO_INCREMENT,
  `su_id` int(11) DEFAULT '0' COMMENT '所属分站',
  `wxgt_money` float(10,2) DEFAULT '8.80' COMMENT '收款金额',
  `wxgt_img` varchar(255) NOT NULL,
  `wxgt_title` varchar(60) DEFAULT NULL COMMENT '群名称',
  `wxgt_subtitle` varchar(60) NOT NULL,
  `wxgt_status` int(11) NOT NULL DEFAULT '1' COMMENT '1启用 2禁用',
  `wxgt_addtime` datetime NOT NULL,
  `wxgt_qjj_title` varchar(60) NOT NULL,
  `wxgt_qjj_content` varchar(255) NOT NULL,
  `wxgt_buttitle` varchar(120) NOT NULL,
  `wxgt_redcount` varchar(9) NOT NULL DEFAULT '10万+',
  `wxgt_dzcount` int(11) NOT NULL DEFAULT '324',
  `wxgt_xxcount` int(11) NOT NULL DEFAULT '341',
  `wxgt_kuai_title` varchar(60) NOT NULL,
  `wxgt_kuai_content` text NOT NULL,
  `wxgt_qunyou_content` text NOT NULL,
  `wxgt_adurl` varchar(255) NOT NULL,
  `wxgt_readcount` int(11) NOT NULL DEFAULT '1',
  `wxgt_headfile` varchar(36) NOT NULL DEFAULT 'za',
  `wxgt_kefu` varchar(120) NOT NULL,
  `wxgt_kuai_title1` varchar(60) DEFAULT NULL,
  `wxgt_kuai_imgs1` text,
  PRIMARY KEY (`wxgt_id`)
) ENGINE=MyISAM AUTO_INCREMENT=16 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `web_wxgroup_tmp`
--

LOCK TABLES `web_wxgroup_tmp` WRITE;
/*!40000 ALTER TABLE `web_wxgroup_tmp` DISABLE KEYS */;
INSERT INTO `web_wxgroup_tmp` VALUES (14,11,9.90,'/upload/face/1673104622.jpeg','全网吃瓜VIP群','吃瓜VIP群',1,'2023-01-07 23:17:04','群简介','','9.9全网吃瓜VIP群','10万+',3659,665,'常见问题','副标题1----回答问题1\n副标题2----回答问题2\n副标题3----回答问题3','清澈的眼眸----真的太感谢群主了----128\n真的太感谢群主了----323\n真的太感谢群主了----666\n真的太感谢群主了----32\n真的太感谢群主了----65','/upload/face/1672886233.png',1,'qq','/upload/face/1672886230.jpeg','','');
/*!40000 ALTER TABLE `web_wxgroup_tmp` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'ff'
--

--
-- Dumping routines for database 'ff'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2023-03-03 16:29:01
