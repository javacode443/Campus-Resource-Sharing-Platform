-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl6228294
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `cl6228294`
--

/*!40000 DROP DATABASE IF EXISTS `cl6228294`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl6228294` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl6228294`;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'swiper1','file/swiperPicture1.jpg'),(2,'swiper2','file/swiperPicture2.jpg'),(3,'swiper3','file/swiperPicture3.jpg');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussziliaofenxiang`
--

DROP TABLE IF EXISTS `discussziliaofenxiang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussziliaofenxiang` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='资料分享评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussziliaofenxiang`
--

LOCK TABLES `discussziliaofenxiang` WRITE;
/*!40000 ALTER TABLE `discussziliaofenxiang` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussziliaofenxiang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussziyuanwendang`
--

DROP TABLE IF EXISTS `discussziyuanwendang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussziyuanwendang` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='资源文档评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussziyuanwendang`
--

LOCK TABLES `discussziyuanwendang` WRITE;
/*!40000 ALTER TABLE `discussziyuanwendang` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussziyuanwendang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forum`
--

DROP TABLE IF EXISTS `forum`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `forum` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) DEFAULT NULL COMMENT '帖子标题',
  `content` longtext NOT NULL COMMENT '帖子内容',
  `parentid` bigint(20) DEFAULT NULL COMMENT '父节点id',
  `username` varchar(200) DEFAULT NULL COMMENT '用户名',
  `avatarurl` longtext COMMENT '头像',
  `isdone` varchar(200) DEFAULT NULL COMMENT '状态',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8 COMMENT='评论互动';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forum`
--

LOCK TABLES `forum` WRITE;
/*!40000 ALTER TABLE `forum` DISABLE KEYS */;
INSERT INTO `forum` VALUES (31,'2023-12-19 03:46:19','帖子标题1','帖子内容1',0,'用户名1','file/forumAvatarurl1.jpg,file/forumAvatarurl2.jpg,file/forumAvatarurl3.jpg','开放',1),(32,'2023-12-19 03:46:19','帖子标题2','帖子内容2',0,'用户名2','file/forumAvatarurl2.jpg,file/forumAvatarurl3.jpg,file/forumAvatarurl4.jpg','开放',2),(33,'2023-12-19 03:46:19','帖子标题3','帖子内容3',0,'用户名3','file/forumAvatarurl3.jpg,file/forumAvatarurl4.jpg,file/forumAvatarurl5.jpg','开放',3),(34,'2023-12-19 03:46:19','帖子标题4','帖子内容4',0,'用户名4','file/forumAvatarurl4.jpg,file/forumAvatarurl5.jpg,file/forumAvatarurl6.jpg','开放',4),(35,'2023-12-19 03:46:19','帖子标题5','帖子内容5',0,'用户名5','file/forumAvatarurl5.jpg,file/forumAvatarurl6.jpg,file/forumAvatarurl7.jpg','开放',5),(36,'2023-12-19 03:46:19','帖子标题6','帖子内容6',0,'用户名6','file/forumAvatarurl6.jpg,file/forumAvatarurl7.jpg,file/forumAvatarurl8.jpg','开放',6);
/*!40000 ALTER TABLE `forum` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `huodongxinxi`
--

DROP TABLE IF EXISTS `huodongxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `huodongxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `huodongmingcheng` varchar(200) NOT NULL COMMENT '活动名称',
  `huodongtupian` longtext COMMENT '活动图片',
  `huodongshijian` datetime NOT NULL COMMENT '活动时间',
  `huodongdidian` varchar(200) NOT NULL COMMENT '活动地点',
  `huodongxiangqing` longtext COMMENT '活动详情',
  `fabushijian` datetime DEFAULT NULL COMMENT '发布时间',
  `faburen` varchar(200) DEFAULT NULL COMMENT '发布人',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `storeupnum` int(11) DEFAULT NULL COMMENT '收藏数量',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=127 DEFAULT CHARSET=utf8 COMMENT='活动信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `huodongxinxi`
--

LOCK TABLES `huodongxinxi` WRITE;
/*!40000 ALTER TABLE `huodongxinxi` DISABLE KEYS */;
INSERT INTO `huodongxinxi` VALUES (121,'2023-12-19 03:46:19','活动名称1','file/huodongxinxiHuodongtupian1.jpg,file/huodongxinxiHuodongtupian2.jpg,file/huodongxinxiHuodongtupian3.jpg','2023-12-19 11:46:19','活动地点1','活动详情1','2023-12-19 11:46:19','发布人1',1,1),(122,'2023-12-19 03:46:19','活动名称2','file/huodongxinxiHuodongtupian2.jpg,file/huodongxinxiHuodongtupian3.jpg,file/huodongxinxiHuodongtupian4.jpg','2023-12-19 11:46:19','活动地点2','活动详情2','2023-12-19 11:46:19','发布人2',2,2),(123,'2023-12-19 03:46:19','活动名称3','file/huodongxinxiHuodongtupian3.jpg,file/huodongxinxiHuodongtupian4.jpg,file/huodongxinxiHuodongtupian5.jpg','2023-12-19 11:46:19','活动地点3','活动详情3','2023-12-19 11:46:19','发布人3',3,3),(124,'2023-12-19 03:46:19','活动名称4','file/huodongxinxiHuodongtupian4.jpg,file/huodongxinxiHuodongtupian5.jpg,file/huodongxinxiHuodongtupian6.jpg','2023-12-19 11:46:19','活动地点4','活动详情4','2023-12-19 11:46:19','发布人4',4,4),(125,'2023-12-19 03:46:19','活动名称5','file/huodongxinxiHuodongtupian5.jpg,file/huodongxinxiHuodongtupian6.jpg,file/huodongxinxiHuodongtupian7.jpg','2023-12-19 11:46:19','活动地点5','活动详情5','2023-12-19 11:46:19','发布人5',5,5),(126,'2023-12-19 03:46:19','活动名称6','file/huodongxinxiHuodongtupian6.jpg,file/huodongxinxiHuodongtupian7.jpg,file/huodongxinxiHuodongtupian8.jpg','2023-12-19 11:46:19','活动地点6','活动详情6','2023-12-19 11:46:19','发布人6',6,6);
/*!40000 ALTER TABLE `huodongxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiaoshi`
--

DROP TABLE IF EXISTS `jiaoshi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiaoshi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiaoshigonghao` varchar(200) NOT NULL COMMENT '教师工号',
  `jiaoshimima` varchar(200) NOT NULL COMMENT '教师密码',
  `jiaoshixingming` varchar(200) NOT NULL COMMENT '教师姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `lianxidianhua` varchar(200) DEFAULT NULL COMMENT '联系电话',
  PRIMARY KEY (`id`),
  UNIQUE KEY `jiaoshigonghao` (`jiaoshigonghao`)
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8 COMMENT='教师';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiaoshi`
--

LOCK TABLES `jiaoshi` WRITE;
/*!40000 ALTER TABLE `jiaoshi` DISABLE KEYS */;
INSERT INTO `jiaoshi` VALUES (61,'2023-12-19 03:46:19','教师工号1','123456','教师姓名1','file/jiaoshiTouxiang1.jpg','男','19819881111'),(62,'2023-12-19 03:46:19','教师工号2','123456','教师姓名2','file/jiaoshiTouxiang2.jpg','男','19819881112'),(63,'2023-12-19 03:46:19','教师工号3','123456','教师姓名3','file/jiaoshiTouxiang3.jpg','男','19819881113'),(64,'2023-12-19 03:46:19','教师工号4','123456','教师姓名4','file/jiaoshiTouxiang4.jpg','男','19819881114'),(65,'2023-12-19 03:46:19','教师工号5','123456','教师姓名5','file/jiaoshiTouxiang5.jpg','男','19819881115'),(66,'2023-12-19 03:46:19','教师工号6','123456','教师姓名6','file/jiaoshiTouxiang6.jpg','男','19819881116');
/*!40000 ALTER TABLE `jiaoshi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext COMMENT '菜单',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='菜单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'2023-12-19 03:46:19','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-form\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"},{\"appFrontIcon\":\"cuIcon-full\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"管理员\",\"menuJump\":\"列表\",\"tableName\":\"users\"},{\"appFrontIcon\":\"cuIcon-form\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"fontClass\":\"icon-common32\",\"menu\":\"轮播图管理\",\"unicode\":\"&#xee66;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-discover\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"评论互动\",\"tableName\":\"forum\"}],\"fontClass\":\"icon-common15\",\"menu\":\"评论互动\",\"unicode\":\"&#xedfc;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-phone\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"学生统计\",\"首页总数\",\"首页统计\"],\"menu\":\"学生\",\"menuJump\":\"列表\",\"tableName\":\"xuesheng\"},{\"appFrontIcon\":\"cuIcon-explore\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"首页总数\"],\"menu\":\"教师\",\"menuJump\":\"列表\",\"tableName\":\"jiaoshi\"}],\"fontClass\":\"icon-user1\",\"menu\":\"用户管理\",\"unicode\":\"&#xef97;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"资料类型\",\"menuJump\":\"列表\",\"tableName\":\"ziliaoleixing\"},{\"appFrontIcon\":\"cuIcon-pic\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"资料浏览量\",\"查看评论\",\"首页总数\",\"首页统计\"],\"menu\":\"资料分享\",\"menuJump\":\"列表\",\"tableName\":\"ziliaofenxiang\"}],\"fontClass\":\"icon-common4\",\"menu\":\"资料分享管理\",\"unicode\":\"&#xedab;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-circle\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"文档类型\",\"menuJump\":\"列表\",\"tableName\":\"wendangleixing\"},{\"appFrontIcon\":\"cuIcon-clothes\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"资源收藏量\",\"资源浏览量\",\"查看评论\",\"首页总数\",\"首页统计\"],\"menu\":\"资源文档\",\"menuJump\":\"列表\",\"tableName\":\"ziyuanwendang\"}],\"fontClass\":\"icon-common19\",\"menu\":\"资源文档管理\",\"unicode\":\"&#xee00;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"活动信息\",\"menuJump\":\"列表\",\"tableName\":\"huodongxinxi\"}],\"fontClass\":\"icon-common39\",\"menu\":\"活动信息管理\",\"unicode\":\"&#xeeba;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-explore\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-common2\",\"menu\":\"评论互动\",\"menuJump\":\"列表\",\"tableName\":\"forum\",\"unicode\":\"&#xeda4;\"}],\"fontClass\":\"icon-common2\",\"menu\":\"评论互动\",\"unicode\":\"&#xeda4;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"查看\"],\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"menu\":\"新闻资讯管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-clothes\",\"buttons\":[\"查看\"],\"menu\":\"资料分享\",\"menuJump\":\"列表\",\"tableName\":\"ziliaofenxiang\"}],\"menu\":\"资料分享管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"查看\"],\"menu\":\"资源文档\",\"menuJump\":\"列表\",\"tableName\":\"ziyuanwendang\"}],\"menu\":\"资源文档管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-camera\",\"buttons\":[\"查看\"],\"menu\":\"活动信息\",\"menuJump\":\"列表\",\"tableName\":\"huodongxinxi\"}],\"menu\":\"活动信息管理\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-pic\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"menu\":\"资料分享\",\"menuJump\":\"列表\",\"tableName\":\"ziliaofenxiang\"}],\"fontClass\":\"icon-common4\",\"menu\":\"资料分享管理\",\"unicode\":\"&#xedab;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-copy\",\"buttons\":[\"查看\"],\"menu\":\"我的收藏\",\"menuJump\":\"1\",\"tableName\":\"storeup\"}],\"fontClass\":\"icon-common46\",\"menu\":\"我的收藏管理\",\"unicode\":\"&#xef3d;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-copy\",\"buttons\":[\"查看\"],\"menu\":\"我的关注\",\"menuJump\":\"41\",\"tableName\":\"storeup\"}],\"fontClass\":\"icon-common14\",\"menu\":\"我的关注管理\",\"unicode\":\"&#xedfb;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-discover\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"我的发布\",\"menuJump\":\"14\",\"tableName\":\"forum\"}],\"fontClass\":\"icon-common15\",\"menu\":\"评论互动\",\"unicode\":\"&#xedfc;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-explore\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-common2\",\"menu\":\"评论互动\",\"menuJump\":\"列表\",\"tableName\":\"forum\",\"unicode\":\"&#xeda4;\"}],\"fontClass\":\"icon-common2\",\"menu\":\"评论互动\",\"unicode\":\"&#xeda4;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"查看\"],\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"menu\":\"新闻资讯管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-clothes\",\"buttons\":[\"查看\"],\"menu\":\"资料分享\",\"menuJump\":\"列表\",\"tableName\":\"ziliaofenxiang\"}],\"menu\":\"资料分享管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"查看\"],\"menu\":\"资源文档\",\"menuJump\":\"列表\",\"tableName\":\"ziyuanwendang\"}],\"menu\":\"资源文档管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-camera\",\"buttons\":[\"查看\"],\"menu\":\"活动信息\",\"menuJump\":\"列表\",\"tableName\":\"huodongxinxi\"}],\"menu\":\"活动信息管理\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"roleName\":\"学生\",\"tableName\":\"xuesheng\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-clothes\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"menu\":\"资源文档\",\"menuJump\":\"列表\",\"tableName\":\"ziyuanwendang\"}],\"fontClass\":\"icon-common19\",\"menu\":\"资源文档管理\",\"unicode\":\"&#xee00;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"活动信息\",\"menuJump\":\"列表\",\"tableName\":\"huodongxinxi\"}],\"fontClass\":\"icon-common39\",\"menu\":\"活动信息管理\",\"unicode\":\"&#xeeba;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-explore\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"fontClass\":\"icon-common2\",\"menu\":\"评论互动\",\"menuJump\":\"列表\",\"tableName\":\"forum\",\"unicode\":\"&#xeda4;\"}],\"fontClass\":\"icon-common2\",\"menu\":\"评论互动\",\"unicode\":\"&#xeda4;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"查看\"],\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"menu\":\"新闻资讯管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-clothes\",\"buttons\":[\"查看\"],\"menu\":\"资料分享\",\"menuJump\":\"列表\",\"tableName\":\"ziliaofenxiang\"}],\"menu\":\"资料分享管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"查看\"],\"menu\":\"资源文档\",\"menuJump\":\"列表\",\"tableName\":\"ziyuanwendang\"}],\"menu\":\"资源文档管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-camera\",\"buttons\":[\"查看\"],\"menu\":\"活动信息\",\"menuJump\":\"列表\",\"tableName\":\"huodongxinxi\"}],\"menu\":\"活动信息管理\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"是\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"教师\",\"tableName\":\"jiaoshi\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `news` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) NOT NULL COMMENT '标题',
  `introduction` longtext COMMENT '简介',
  `picture` longtext NOT NULL COMMENT '图片',
  `content` longtext NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8 COMMENT='公告信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (41,'2023-12-19 03:46:19','这是标题1','这是简介1','file/newsPicture1.jpg','这是内容1'),(42,'2023-12-19 03:46:19','这是标题2','这是简介2','file/newsPicture2.jpg','这是内容2'),(43,'2023-12-19 03:46:19','这是标题3','这是简介3','file/newsPicture3.jpg','这是内容3'),(44,'2023-12-19 03:46:19','这是标题4','这是简介4','file/newsPicture4.jpg','这是内容4'),(45,'2023-12-19 03:46:19','这是标题5','这是简介5','file/newsPicture5.jpg','这是内容5'),(46,'2023-12-19 03:46:19','这是标题6','这是简介6','file/newsPicture6.jpg','这是内容6');
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) DEFAULT NULL COMMENT 'refid',
  `tablename` varchar(200) DEFAULT NULL COMMENT '表名',
  `name` varchar(200) NOT NULL COMMENT '名称',
  `picture` longtext NOT NULL COMMENT '图片',
  `type` varchar(200) DEFAULT NULL COMMENT '类型(1:收藏,21:赞,22:踩,31:竞拍参与,41:关注)',
  `inteltype` varchar(200) DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) DEFAULT NULL COMMENT '备注',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='我的收藏';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) NOT NULL COMMENT '用户名',
  `password` varchar(200) NOT NULL COMMENT '密码',
  `role` varchar(200) DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2023-12-19 03:46:19','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wendangleixing`
--

DROP TABLE IF EXISTS `wendangleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wendangleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `wendangleixing` varchar(200) DEFAULT NULL COMMENT '文档类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=107 DEFAULT CHARSET=utf8 COMMENT='文档类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wendangleixing`
--

LOCK TABLES `wendangleixing` WRITE;
/*!40000 ALTER TABLE `wendangleixing` DISABLE KEYS */;
INSERT INTO `wendangleixing` VALUES (101,'2023-12-19 03:46:19','文档类型1'),(102,'2023-12-19 03:46:19','文档类型2'),(103,'2023-12-19 03:46:19','文档类型3'),(104,'2023-12-19 03:46:19','文档类型4'),(105,'2023-12-19 03:46:19','文档类型5'),(106,'2023-12-19 03:46:19','文档类型6');
/*!40000 ALTER TABLE `wendangleixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `xuesheng`
--

DROP TABLE IF EXISTS `xuesheng`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `xuesheng` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `xuehao` varchar(200) NOT NULL COMMENT '学号',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `xueshengxingming` varchar(200) NOT NULL COMMENT '学生姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  `nianji` varchar(200) DEFAULT NULL COMMENT '年级',
  `jifen` double DEFAULT NULL COMMENT '积分',
  PRIMARY KEY (`id`),
  UNIQUE KEY `xuehao` (`xuehao`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8 COMMENT='学生';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `xuesheng`
--

LOCK TABLES `xuesheng` WRITE;
/*!40000 ALTER TABLE `xuesheng` DISABLE KEYS */;
INSERT INTO `xuesheng` VALUES (51,'2023-12-19 03:46:19','学号1','123456','学生姓名1','file/xueshengTouxiang1.jpg','男','19819881111','大一',1),(52,'2023-12-19 03:46:19','学号2','123456','学生姓名2','file/xueshengTouxiang2.jpg','男','19819881112','大一',2),(53,'2023-12-19 03:46:19','学号3','123456','学生姓名3','file/xueshengTouxiang3.jpg','男','19819881113','大一',3),(54,'2023-12-19 03:46:19','学号4','123456','学生姓名4','file/xueshengTouxiang4.jpg','男','19819881114','大一',4),(55,'2023-12-19 03:46:19','学号5','123456','学生姓名5','file/xueshengTouxiang5.jpg','男','19819881115','大一',5),(56,'2023-12-19 03:46:19','学号6','123456','学生姓名6','file/xueshengTouxiang6.jpg','男','19819881116','大一',6);
/*!40000 ALTER TABLE `xuesheng` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ziliaofenxiang`
--

DROP TABLE IF EXISTS `ziliaofenxiang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ziliaofenxiang` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `ziliaomingcheng` varchar(200) NOT NULL COMMENT '资料名称',
  `fengmian` longtext COMMENT '封面',
  `ziliaoleixing` varchar(200) NOT NULL COMMENT '资料类型',
  `ziliaojianjie` longtext COMMENT '资料简介',
  `ziliaowenjian` longtext NOT NULL COMMENT '资料文件',
  `jifen` double DEFAULT NULL COMMENT '获得积分',
  `fenxiangshijian` datetime DEFAULT NULL COMMENT '分享时间',
  `xuehao` varchar(200) DEFAULT NULL COMMENT '学号',
  `xueshengxingming` varchar(200) DEFAULT NULL COMMENT '学生姓名',
  `clicknum` int(11) DEFAULT NULL COMMENT '点击次数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=87 DEFAULT CHARSET=utf8 COMMENT='资料分享';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ziliaofenxiang`
--

LOCK TABLES `ziliaofenxiang` WRITE;
/*!40000 ALTER TABLE `ziliaofenxiang` DISABLE KEYS */;
INSERT INTO `ziliaofenxiang` VALUES (81,'2023-12-19 03:46:19','资料名称1','file/ziliaofenxiangFengmian1.jpg,file/ziliaofenxiangFengmian2.jpg,file/ziliaofenxiangFengmian3.jpg','资料类型1','资料简介1','',1,'2023-12-19 11:46:19','学号1','学生姓名1',1),(82,'2023-12-19 03:46:19','资料名称2','file/ziliaofenxiangFengmian2.jpg,file/ziliaofenxiangFengmian3.jpg,file/ziliaofenxiangFengmian4.jpg','资料类型2','资料简介2','',2,'2023-12-19 11:46:19','学号2','学生姓名2',3),(83,'2023-12-19 03:46:19','资料名称3','file/ziliaofenxiangFengmian3.jpg,file/ziliaofenxiangFengmian4.jpg,file/ziliaofenxiangFengmian5.jpg','资料类型3','资料简介3','',3,'2023-12-19 11:46:19','学号3','学生姓名3',3),(84,'2023-12-19 03:46:19','资料名称4','file/ziliaofenxiangFengmian4.jpg,file/ziliaofenxiangFengmian5.jpg,file/ziliaofenxiangFengmian6.jpg','资料类型4','资料简介4','',4,'2023-12-19 11:46:19','学号4','学生姓名4',4),(85,'2023-12-19 03:46:19','资料名称5','file/ziliaofenxiangFengmian5.jpg,file/ziliaofenxiangFengmian6.jpg,file/ziliaofenxiangFengmian7.jpg','资料类型5','资料简介5','',5,'2023-12-19 11:46:19','学号5','学生姓名5',5),(86,'2023-12-19 03:46:19','资料名称6','file/ziliaofenxiangFengmian6.jpg,file/ziliaofenxiangFengmian7.jpg,file/ziliaofenxiangFengmian8.jpg','资料类型6','资料简介6','',6,'2023-12-19 11:46:19','学号6','学生姓名6',6);
/*!40000 ALTER TABLE `ziliaofenxiang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ziliaoleixing`
--

DROP TABLE IF EXISTS `ziliaoleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ziliaoleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `ziliaoleixing` varchar(200) DEFAULT NULL COMMENT '资料类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=77 DEFAULT CHARSET=utf8 COMMENT='资料类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ziliaoleixing`
--

LOCK TABLES `ziliaoleixing` WRITE;
/*!40000 ALTER TABLE `ziliaoleixing` DISABLE KEYS */;
INSERT INTO `ziliaoleixing` VALUES (71,'2023-12-19 03:46:19','资料类型1'),(72,'2023-12-19 03:46:19','资料类型2'),(73,'2023-12-19 03:46:19','资料类型3'),(74,'2023-12-19 03:46:19','资料类型4'),(75,'2023-12-19 03:46:19','资料类型5'),(76,'2023-12-19 03:46:19','资料类型6');
/*!40000 ALTER TABLE `ziliaoleixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ziyuanwendang`
--

DROP TABLE IF EXISTS `ziyuanwendang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ziyuanwendang` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `ziyuanmingcheng` varchar(200) NOT NULL COMMENT '资源名称',
  `fengmian` longtext COMMENT '封面',
  `wendangleixing` varchar(200) NOT NULL COMMENT '文档类型',
  `ziyuanjianjie` longtext COMMENT '资源简介',
  `ziyuanxiazai` longtext NOT NULL COMMENT '资源下载',
  `fabushijian` datetime DEFAULT NULL COMMENT '发布时间',
  `jiaoshigonghao` varchar(200) DEFAULT NULL COMMENT '教师工号',
  `jiaoshixingming` varchar(200) DEFAULT NULL COMMENT '教师姓名',
  `storeupnum` int(11) DEFAULT NULL COMMENT '收藏数量',
  `clicknum` int(11) DEFAULT NULL COMMENT '点击次数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=117 DEFAULT CHARSET=utf8 COMMENT='资源文档';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ziyuanwendang`
--

LOCK TABLES `ziyuanwendang` WRITE;
/*!40000 ALTER TABLE `ziyuanwendang` DISABLE KEYS */;
INSERT INTO `ziyuanwendang` VALUES (111,'2023-12-19 03:46:19','资源名称1','file/ziyuanwendangFengmian1.jpg,file/ziyuanwendangFengmian2.jpg,file/ziyuanwendangFengmian3.jpg','文档类型1','资源简介1','','2023-12-19 11:46:19','教师工号1','教师姓名1',1,1),(112,'2023-12-19 03:46:19','资源名称2','file/ziyuanwendangFengmian2.jpg,file/ziyuanwendangFengmian3.jpg,file/ziyuanwendangFengmian4.jpg','文档类型2','资源简介2','','2023-12-19 11:46:19','教师工号2','教师姓名2',2,2),(113,'2023-12-19 03:46:19','资源名称3','file/ziyuanwendangFengmian3.jpg,file/ziyuanwendangFengmian4.jpg,file/ziyuanwendangFengmian5.jpg','文档类型3','资源简介3','','2023-12-19 11:46:19','教师工号3','教师姓名3',3,3),(114,'2023-12-19 03:46:19','资源名称4','file/ziyuanwendangFengmian4.jpg,file/ziyuanwendangFengmian5.jpg,file/ziyuanwendangFengmian6.jpg','文档类型4','资源简介4','','2023-12-19 11:46:19','教师工号4','教师姓名4',4,4),(115,'2023-12-19 03:46:19','资源名称5','file/ziyuanwendangFengmian5.jpg,file/ziyuanwendangFengmian6.jpg,file/ziyuanwendangFengmian7.jpg','文档类型5','资源简介5','','2023-12-19 11:46:19','教师工号5','教师姓名5',5,5),(116,'2023-12-19 03:46:19','资源名称6','file/ziyuanwendangFengmian6.jpg,file/ziyuanwendangFengmian7.jpg,file/ziyuanwendangFengmian8.jpg','文档类型6','资源简介6','','2023-12-19 11:46:19','教师工号6','教师姓名6',6,6);
/*!40000 ALTER TABLE `ziyuanwendang` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2023-12-19 15:09:48
