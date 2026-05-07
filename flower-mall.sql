/*
 Navicat Premium Data Transfer

 Source Server         : flower-mall
 Source Server Type    : MySQL
 Source Server Version : 50731 (5.7.31-log)
 Source Host           : localhost:3306
 Source Schema         : flower-mall

 Target Server Type    : MySQL
 Target Server Version : 50731 (5.7.31-log)
 File Encoding         : 65001

 Date: 10/01/2024 11:18:12
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for address
-- ----------------------------
DROP TABLE IF EXISTS `address`;
CREATE TABLE `address`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '地址',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '电话',
  `user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名称',
  `userid` int(11) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of address
-- ----------------------------
INSERT INTO `address` VALUES (4, '浙江杭州', '11111111111', 'zrq', 5);
INSERT INTO `address` VALUES (5, '浙江湖州', '12345678912', 'aaa', 8);
INSERT INTO `address` VALUES (6, '浙江湖州', '1816726590', 'zrq', 5);

-- ----------------------------
-- Table structure for cart
-- ----------------------------
DROP TABLE IF EXISTS `cart`;
CREATE TABLE `cart`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `goods_id` int(11) NOT NULL COMMENT '商品id',
  `num` int(11) NULL DEFAULT NULL COMMENT '商品数量',
  `userid` int(11) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 36 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cart
-- ----------------------------
INSERT INTO `cart` VALUES (27, 10, 1, 4);
INSERT INTO `cart` VALUES (28, 11, 1, 7);
INSERT INTO `cart` VALUES (32, 14, 1, 5);
INSERT INTO `cart` VALUES (33, 16, 1, 1);

-- ----------------------------
-- Table structure for category
-- ----------------------------
DROP TABLE IF EXISTS `category`;
CREATE TABLE `category`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '编码',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of category
-- ----------------------------
INSERT INTO `category` VALUES (1, '生日鲜花', 'mall-064559');
INSERT INTO `category` VALUES (2, '爱情鲜花', 'mall-565076');
INSERT INTO `category` VALUES (3, '送长辈', 'mall-187401');
INSERT INTO `category` VALUES (4, '送亲友', 'mall-147051');
INSERT INTO `category` VALUES (5, '商务活动', 'mall-438007');

-- ----------------------------
-- Table structure for collect
-- ----------------------------
DROP TABLE IF EXISTS `collect`;
CREATE TABLE `collect`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '商品名称',
  `goodsid` int(11) NOT NULL COMMENT '商品id',
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '图片',
  `userid` int(11) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `goodsid`(`goodsid`, `userid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of collect
-- ----------------------------
INSERT INTO `collect` VALUES (5, '热门鲜花10', 11, 'http://localhost:9090/file/de9239e64fd54cddb3e8ff71abe61f94.jpg', 1);
INSERT INTO `collect` VALUES (6, '热门鲜花9', 12, 'http://localhost:9090/file/6ec768ed7e3c435c82d65c4fdec58fca.jpg', 1);
INSERT INTO `collect` VALUES (8, '热门鲜花2', 19, 'http://localhost:9090/file/dccb95b1026446ae8b6ff8dc7ef90b97.jpg', 4);
INSERT INTO `collect` VALUES (10, '绚烂极光/欧若拉玫瑰19枝', 16, 'http://localhost:9090/file/ffc7546cc284461b9eadda4acfb5ab19.jpg', 5);
INSERT INTO `collect` VALUES (12, '星辰大海/19枝', 14, 'http://localhost:9090/file/30b7c9a7b88748fda857a8b5ae00d7f7.jpg', 5);

-- ----------------------------
-- Table structure for goods
-- ----------------------------
DROP TABLE IF EXISTS `goods`;
CREATE TABLE `goods`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `price` decimal(10, 2) NOT NULL COMMENT '价格',
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '图片',
  `descpription` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '描述',
  `nums` int(111) NULL DEFAULT NULL COMMENT '库存',
  `status` tinyint(1) NULL DEFAULT 0 COMMENT '状态',
  `unit` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '库存单位',
  `category` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '分类',
  `date` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '生产日期',
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '编码',
  `recommend` tinyint(1) NULL DEFAULT NULL COMMENT '推荐',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 24 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of goods
-- ----------------------------
INSERT INTO `goods` VALUES (9, '粉色康乃馨16枝、浅粉满天星3枝、尤加利10枝', 199.00, 'http://localhost:9090/file/c357b1831fa74d158431365ef91cef79.jpg', '只有你最知道，那些成长中眼泪和欢笑，这些点点滴滴专属我们之间小密秘，变成我们一辈子的感恩密码。', 9998, 1, '个', '送长辈', '2023-04-01', 'G-895651221', 0);
INSERT INTO `goods` VALUES (10, '韩式系列/一路向阳', 199.00, 'http://localhost:9090/file/cc80408be82e4ab2929d6d1af16c4c06.jpg', '以秋色和暖阳为设计主题，打造全新韩式系列，在凛冽冬日，你的爱就像一束阳光，照进了我的心中！', 9998, 1, '个', '生日鲜花', '2023-04-01', 'G-895658972', 1);
INSERT INTO `goods` VALUES (11, '韩式系列/温柔以待', 199.00, 'http://localhost:9090/file/ebaba151085948768512fefe8cdc0d13.jpg', '温柔的人，都是人间宝藏', 9997, 1, '个', '送长辈', '2023-04-01', 'G-895658973', 1);
INSERT INTO `goods` VALUES (12, '用心爱你', 199.00, 'http://localhost:9090/file/e190fa4629fc4c53bb9edb089475a2ff.jpg', '不管时空怎么转变，世界怎么改变，你的爱总在我心间。', 9998, 1, '个', '爱情鲜花', '2023-04-01', 'G-895658974', 1);
INSERT INTO `goods` VALUES (13, '午后红茶/凡尔赛玫瑰16枝（加大款）', 199.00, 'http://localhost:9090/file/26cffb2179974048a31fd91b7af7f48e.jpg', '爱是一杯浓郁的午后红茶', 9999, 1, '个', '爱情鲜花', '2023-04-01', 'G-895658975', 0);
INSERT INTO `goods` VALUES (14, '星辰大海/19枝', 199.00, 'http://localhost:9090/file/30b7c9a7b88748fda857a8b5ae00d7f7.jpg', ' 送给你的希望是星辰和大海', 9996, 1, '个', '爱情鲜花', '2023-04-01', 'G-895658976', 1);
INSERT INTO `goods` VALUES (15, '爱你四季/渐变彩虹花束-36枝', 199.00, 'http://localhost:9090/file/c5778668cafe4d54b3ebcd9fd3a5bd80.jpg', '每一天都比昨天更爱你', 9995, 1, '个', '爱情鲜花', '2023-04-01', 'G-895658977', 0);
INSERT INTO `goods` VALUES (16, '绚烂极光/欧若拉玫瑰19枝', 199.00, 'http://localhost:9090/file/ffc7546cc284461b9eadda4acfb5ab19.jpg', '北极光与我，都会在黎明破晓前出现', 9998, 1, '个', '爱情鲜花', '2023-04-01', 'G-895658978', 0);
INSERT INTO `goods` VALUES (17, '初心如一/粉玫瑰款', 199.00, 'http://localhost:9090/file/e00d46773faa4a3c8416826b4f6fe9d8.jpg', ' 一心一意，初心不变', 9998, 1, '个', '爱情鲜花', '2023-04-01', 'G-895658979', 0);
INSERT INTO `goods` VALUES (18, '深情挚爱/33枝', 199.00, 'http://localhost:9090/file/de44292c68cb44e3abf3001f341a522a.jpg', ' 许你三生三世，可伴朝朝暮暮', 9999, 1, '个', '商务活动', '2023-04-01', 'G-895658910', 1);
INSERT INTO `goods` VALUES (19, '初心如一/红玫瑰款', 199.00, 'http://localhost:9090/file/386670f55bb34bec86a0756157f4f69c.jpg', '一心一意，初心不变', 9999, 1, '个', '送亲友', '2023-04-01', 'G-895658911', 1);
INSERT INTO `goods` VALUES (20, '健康长久', 486.00, 'http://localhost:9090/file/9b7b9bc678444b33868a5f629994044f.jpg', '时光时光慢些吧，不想让你再变老啦~我愿用我一切，换你岁月长留', 188, 1, '个', '送长辈', '2023-11-26', 'G-94767591', 1);
INSERT INTO `goods` VALUES (21, '韩式花篮/阳光使者', 287.00, 'http://localhost:9090/file/ddf9ee64f88d468fac8a500ffc7cfc13.jpg', '你逆光而来，配得上这世间所有的温柔美好', 200, 1, '个', '送长辈', '2023-12-01', 'G-01535299', 1);
INSERT INTO `goods` VALUES (22, '韩式系列/幸福相伴', 388.00, 'http://localhost:9090/file/f4b27660aa994b67a87ceb70fac48198.jpg', '深情不及久伴，厚爱无需多言', 356, 1, '个', '送长辈', '2023-11-29', 'G-12723629', NULL);
INSERT INTO `goods` VALUES (23, '金色暖阳', 246.00, 'http://localhost:9090/file/532b88041afa46d9aebdfebe5ce25473.jpg', '心有暖阳，满目芬芳', 456, 1, '个', '送长辈', '2023-11-26', 'G-89259626', 0);

-- ----------------------------
-- Table structure for lun
-- ----------------------------
DROP TABLE IF EXISTS `lun`;
CREATE TABLE `lun`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片',
  `link` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '商品链接',
  `goods_id` int(11) NOT NULL COMMENT '商品id',
  `goods_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '商品名称',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of lun
-- ----------------------------
INSERT INTO `lun` VALUES (1, 'http://localhost:9090/file/0861d46cbbb440a1af095722eae5fd69.png', '/front/detail?id=14', 14, '星辰大海/19枝');
INSERT INTO `lun` VALUES (3, 'http://localhost:9090/file/e58667a2d18e4e52b6756dee4cb8b85d.png', '/front/detail?id=9', 9, '粉色康乃馨16枝、浅粉满天星3枝、尤加利10枝');

-- ----------------------------
-- Table structure for notice
-- ----------------------------
DROP TABLE IF EXISTS `notice`;
CREATE TABLE `notice`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  `create_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '创建时间',
  `user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '创建人',
  `userid` int(11) NOT NULL COMMENT '创建人id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of notice
-- ----------------------------
INSERT INTO `notice` VALUES (1, '限时优惠！', '限时优惠！限时优惠！', '2023-03-07 19:11:50', 'admin', 1);
INSERT INTO `notice` VALUES (2, '活动多多', '活动多多活动多多', '2023-03-07 19:12:01', 'admin', 1);

-- ----------------------------
-- Table structure for order_item
-- ----------------------------
DROP TABLE IF EXISTS `order_item`;
CREATE TABLE `order_item`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) NOT NULL COMMENT '订单id',
  `goods_id` int(11) NOT NULL COMMENT '商品id',
  `num` int(11) NULL DEFAULT NULL COMMENT '商品数量',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '商品单价',
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '商品图片',
  `goods_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '商品名称',
  `comment` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of order_item
-- ----------------------------
INSERT INTO `order_item` VALUES (14, 12, 9, 1, 199.00, 'http://localhost:9090/file/dccb95b1026446ae8b6ff8dc7ef90b97.jpg', '热门鲜花112', '');
INSERT INTO `order_item` VALUES (15, 12, 11, 1, 199.00, 'http://localhost:9090/file/de9239e64fd54cddb3e8ff71abe61f94.jpg', '热门鲜花10', NULL);
INSERT INTO `order_item` VALUES (16, 12, 12, 1, 199.00, 'http://localhost:9090/file/6ec768ed7e3c435c82d65c4fdec58fca.jpg', '热门鲜花9', NULL);
INSERT INTO `order_item` VALUES (17, 12, 15, 1, 199.00, 'http://localhost:9090/file/39ecb1a226694b39877a5e0691933c56.jpg', '热门鲜花5', NULL);
INSERT INTO `order_item` VALUES (18, 12, 15, 3, 199.00, 'http://localhost:9090/file/39ecb1a226694b39877a5e0691933c56.jpg', '热门鲜花5', NULL);
INSERT INTO `order_item` VALUES (19, 13, 11, 1, 199.00, 'http://localhost:9090/file/de9239e64fd54cddb3e8ff71abe61f94.jpg', '热门鲜花10', NULL);
INSERT INTO `order_item` VALUES (20, 14, 12, 1, 199.00, 'http://localhost:9090/file/6ec768ed7e3c435c82d65c4fdec58fca.jpg', '热门鲜花9', '好');
INSERT INTO `order_item` VALUES (21, 15, 14, 2, 199.00, 'http://localhost:9090/file/30b7c9a7b88748fda857a8b5ae00d7f7.jpg', '星辰大海/19枝', '很好看');
INSERT INTO `order_item` VALUES (22, 16, 14, 1, 199.00, 'http://localhost:9090/file/30b7c9a7b88748fda857a8b5ae00d7f7.jpg', '星辰大海/19枝', '确实很好看');
INSERT INTO `order_item` VALUES (23, 17, 10, 1, 199.00, 'http://localhost:9090/file/cc80408be82e4ab2929d6d1af16c4c06.jpg', '韩式系列/一路向阳', NULL);
INSERT INTO `order_item` VALUES (24, 18, 17, 1, 199.00, 'http://localhost:9090/file/e00d46773faa4a3c8416826b4f6fe9d8.jpg', '初心如一/粉玫瑰款', NULL);
INSERT INTO `order_item` VALUES (25, 19, 16, 1, 199.00, 'http://localhost:9090/file/ffc7546cc284461b9eadda4acfb5ab19.jpg', '绚烂极光/欧若拉玫瑰19枝', NULL);

-- ----------------------------
-- Table structure for orders
-- ----------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `orderno` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '订单编号',
  `total` decimal(10, 2) NOT NULL COMMENT '总金额',
  `userid` int(11) NOT NULL COMMENT '用户id',
  `status` int(1) NULL DEFAULT NULL COMMENT '状态',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `pay_time` datetime NULL DEFAULT NULL COMMENT '付款时间',
  `payno` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '付款编号',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '地址',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '电话',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 20 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of orders
-- ----------------------------
INSERT INTO `orders` VALUES (14, '20231121804690', 199.00, 5, 7, '2023-11-21 13:20:00', NULL, NULL, '浙江杭州', '11111111111');
INSERT INTO `orders` VALUES (15, '20231209899392', 398.00, 5, 5, '2023-12-09 17:05:00', NULL, NULL, '浙江杭州', '11111111111');
INSERT INTO `orders` VALUES (16, '20231210205716', 199.00, 8, 5, '2023-12-10 14:33:00', NULL, NULL, '浙江湖州', '12345678912');
INSERT INTO `orders` VALUES (17, '20231218154319', 199.00, 5, 3, '2023-12-18 17:22:00', NULL, NULL, '浙江杭州', '11111111111');
INSERT INTO `orders` VALUES (18, '20231218875314', 199.00, 5, 2, '2023-12-18 17:23:00', NULL, NULL, '浙江杭州', '11111111111');
INSERT INTO `orders` VALUES (19, '20231218367384', 199.00, 5, 1, '2023-12-18 17:23:17', NULL, NULL, '浙江杭州', '11111111111');

-- ----------------------------
-- Table structure for praise
-- ----------------------------
DROP TABLE IF EXISTS `praise`;
CREATE TABLE `praise`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `goodsid` int(11) NOT NULL,
  `userid` int(11) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `goodsid`(`goodsid`, `userid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of praise
-- ----------------------------
INSERT INTO `praise` VALUES (5, 9, 2);
INSERT INTO `praise` VALUES (6, 9, 3);
INSERT INTO `praise` VALUES (9, 11, 5);
INSERT INTO `praise` VALUES (7, 12, 3);
INSERT INTO `praise` VALUES (8, 12, 5);
INSERT INTO `praise` VALUES (13, 14, 5);
INSERT INTO `praise` VALUES (11, 16, 5);

-- ----------------------------
-- Table structure for sys_dict
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict`;
CREATE TABLE `sys_dict`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '类型',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 281 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dict
-- ----------------------------
INSERT INTO `sys_dict` VALUES (1, 'user', 'el-icon-user', 'icon');
INSERT INTO `sys_dict` VALUES (2, 'house', 'el-icon-house', 'icon');
INSERT INTO `sys_dict` VALUES (3, 'menu', 'el-icon-menu', 'icon');
INSERT INTO `sys_dict` VALUES (4, 's-custom', 'el-icon-s-custom', 'icon');
INSERT INTO `sys_dict` VALUES (5, 's-grid', 'el-icon-s-grid', 'icon');
INSERT INTO `sys_dict` VALUES (6, 'document', 'el-icon-document', 'icon');
INSERT INTO `sys_dict` VALUES (7, 'coffee', 'el-icon-coffee\r\n', 'icon');
INSERT INTO `sys_dict` VALUES (8, 's-marketing', 'el-icon-s-marketing', 'icon');
INSERT INTO `sys_dict` VALUES (9, 'phone-outline', 'el-icon-phone-outline', 'icon');
INSERT INTO `sys_dict` VALUES (10, 'platform-eleme', 'el-icon-platform-eleme', 'icon');
INSERT INTO `sys_dict` VALUES (11, 'eleme', 'el-icon-eleme', 'icon');
INSERT INTO `sys_dict` VALUES (12, 'delete-solid', 'el-icon-delete-solid', 'icon');
INSERT INTO `sys_dict` VALUES (13, 'delete', 'el-icon-delete', 'icon');
INSERT INTO `sys_dict` VALUES (14, 's-tools', 'el-icon-s-tools', 'icon');
INSERT INTO `sys_dict` VALUES (15, 'setting', 'el-icon-setting', 'icon');
INSERT INTO `sys_dict` VALUES (16, 'user-solid', 'el-icon-user-solid', 'icon');
INSERT INTO `sys_dict` VALUES (17, 'phone', 'el-icon-phone', 'icon');
INSERT INTO `sys_dict` VALUES (18, 'more', 'el-icon-more', 'icon');
INSERT INTO `sys_dict` VALUES (19, 'more-outline', 'el-icon-more-outline', 'icon');
INSERT INTO `sys_dict` VALUES (20, 'star-on', 'el-icon-star-on', 'icon');
INSERT INTO `sys_dict` VALUES (21, 'star-off', 'el-icon-star-off', 'icon');
INSERT INTO `sys_dict` VALUES (22, 's-goods', 'el-icon-s-goods', 'icon');
INSERT INTO `sys_dict` VALUES (23, 'goods', 'el-icon-goods', 'icon');
INSERT INTO `sys_dict` VALUES (24, 'warning', 'el-icon-warning', 'icon');
INSERT INTO `sys_dict` VALUES (25, 'warning-outline', 'el-icon-warning-outline', 'icon');
INSERT INTO `sys_dict` VALUES (26, 'question', 'el-icon-question', 'icon');
INSERT INTO `sys_dict` VALUES (27, 'info', 'el-icon-info', 'icon');
INSERT INTO `sys_dict` VALUES (28, 'remove', 'el-icon-remove', 'icon');
INSERT INTO `sys_dict` VALUES (29, 'circle-plus', 'el-icon-circle-plus', 'icon');
INSERT INTO `sys_dict` VALUES (30, 'success', 'el-icon-success', 'icon');
INSERT INTO `sys_dict` VALUES (31, 'error', 'el-icon-error', 'icon');
INSERT INTO `sys_dict` VALUES (32, 'zoom-in', 'el-icon-zoom-in', 'icon');
INSERT INTO `sys_dict` VALUES (33, 'zoom-out', 'el-icon-zoom-out', 'icon');
INSERT INTO `sys_dict` VALUES (34, 'remove-outline', 'el-icon-remove-outline', 'icon');
INSERT INTO `sys_dict` VALUES (35, 'circle-plus-outline', 'el-icon-circle-plus-outline', 'icon');
INSERT INTO `sys_dict` VALUES (36, 'circle-check', 'el-icon-circle-check', 'icon');
INSERT INTO `sys_dict` VALUES (37, 'circle-close', 'el-icon-circle-close', 'icon');
INSERT INTO `sys_dict` VALUES (38, 's-help', 'el-icon-s-help', 'icon');
INSERT INTO `sys_dict` VALUES (39, 'help', 'el-icon-help', 'icon');
INSERT INTO `sys_dict` VALUES (40, 'minus', 'el-icon-minus', 'icon');
INSERT INTO `sys_dict` VALUES (41, 'plus', 'el-icon-plus', 'icon');
INSERT INTO `sys_dict` VALUES (42, 'check', 'el-icon-check', 'icon');
INSERT INTO `sys_dict` VALUES (43, 'close', 'el-icon-close', 'icon');
INSERT INTO `sys_dict` VALUES (44, 'picture', 'el-icon-picture', 'icon');
INSERT INTO `sys_dict` VALUES (45, 'picture-outline', 'el-icon-picture-outline', 'icon');
INSERT INTO `sys_dict` VALUES (46, 'picture-outline-round', 'el-icon-picture-outline-round', 'icon');
INSERT INTO `sys_dict` VALUES (47, 'upload', 'el-icon-upload', 'icon');
INSERT INTO `sys_dict` VALUES (48, 'upload2', 'el-icon-upload2', 'icon');
INSERT INTO `sys_dict` VALUES (49, 'download', 'el-icon-download', 'icon');
INSERT INTO `sys_dict` VALUES (50, 'camera-solid', 'el-icon-camera-solid', 'icon');
INSERT INTO `sys_dict` VALUES (51, 'camera', 'el-icon-camera', 'icon');
INSERT INTO `sys_dict` VALUES (52, 'video-camera-solid', 'el-icon-video-camera-solid', 'icon');
INSERT INTO `sys_dict` VALUES (53, 'video-camera', 'el-icon-video-camera', 'icon');
INSERT INTO `sys_dict` VALUES (54, 'message-solid', 'el-icon-message-solid', 'icon');
INSERT INTO `sys_dict` VALUES (55, 'bell', 'el-icon-bell', 'icon');
INSERT INTO `sys_dict` VALUES (56, 's-cooperation', 'el-icon-s-cooperation', 'icon');
INSERT INTO `sys_dict` VALUES (57, 's-order', 'el-icon-s-order', 'icon');
INSERT INTO `sys_dict` VALUES (58, 's-platform', 'el-icon-s-platform', 'icon');
INSERT INTO `sys_dict` VALUES (59, 's-fold', 'el-icon-s-fold', 'icon');
INSERT INTO `sys_dict` VALUES (60, 's-unfold', 'el-icon-s-unfold', 'icon');
INSERT INTO `sys_dict` VALUES (61, 's-operation', 'el-icon-s-operation', 'icon');
INSERT INTO `sys_dict` VALUES (62, 's-promotion', 'el-icon-s-promotion', 'icon');
INSERT INTO `sys_dict` VALUES (63, 's-home', 'el-icon-s-home', 'icon');
INSERT INTO `sys_dict` VALUES (64, 's-release', 'el-icon-s-release', 'icon');
INSERT INTO `sys_dict` VALUES (65, 's-ticket', 'el-icon-s-ticket', 'icon');
INSERT INTO `sys_dict` VALUES (66, 's-management', 'el-icon-s-management', 'icon');
INSERT INTO `sys_dict` VALUES (67, 's-open', 'el-icon-s-open', 'icon');
INSERT INTO `sys_dict` VALUES (68, 's-shop', 'el-icon-s-shop', 'icon');
INSERT INTO `sys_dict` VALUES (69, 's-flag', 'el-icon-s-flag', 'icon');
INSERT INTO `sys_dict` VALUES (70, 's-comment', 'el-icon-s-comment', 'icon');
INSERT INTO `sys_dict` VALUES (71, 's-finance', 'el-icon-s-finance', 'icon');
INSERT INTO `sys_dict` VALUES (72, 's-claim', 'el-icon-s-claim', 'icon');
INSERT INTO `sys_dict` VALUES (73, 's-opportunity', 'el-icon-s-opportunity', 'icon');
INSERT INTO `sys_dict` VALUES (74, 's-data', 'el-icon-s-data', 'icon');
INSERT INTO `sys_dict` VALUES (75, 's-check', 'el-icon-s-check', 'icon');
INSERT INTO `sys_dict` VALUES (76, 'share', 'el-icon-share', 'icon');
INSERT INTO `sys_dict` VALUES (77, 'd-caret', 'el-icon-d-caret', 'icon');
INSERT INTO `sys_dict` VALUES (78, 'caret-left', 'el-icon-caret-left', 'icon');
INSERT INTO `sys_dict` VALUES (79, 'caret-right', 'el-icon-caret-right', 'icon');
INSERT INTO `sys_dict` VALUES (80, 'caret-bottom', 'el-icon-caret-bottom', 'icon');
INSERT INTO `sys_dict` VALUES (81, 'caret-top', 'el-icon-caret-top', 'icon');
INSERT INTO `sys_dict` VALUES (82, 'bottom-left', 'el-icon-bottom-left', 'icon');
INSERT INTO `sys_dict` VALUES (83, 'bottom-right', 'el-icon-bottom-right', 'icon');
INSERT INTO `sys_dict` VALUES (84, 'back', 'el-icon-back', 'icon');
INSERT INTO `sys_dict` VALUES (85, 'right', 'el-icon-right', 'icon');
INSERT INTO `sys_dict` VALUES (86, 'bottom', 'el-icon-bottom', 'icon');
INSERT INTO `sys_dict` VALUES (87, 'top', 'el-icon-top', 'icon');
INSERT INTO `sys_dict` VALUES (88, 'top-left', 'el-icon-top-left', 'icon');
INSERT INTO `sys_dict` VALUES (89, 'top-right', 'el-icon-top-right', 'icon');
INSERT INTO `sys_dict` VALUES (90, 'arrow-left', 'el-icon-arrow-left', 'icon');
INSERT INTO `sys_dict` VALUES (91, 'arrow-right', 'el-icon-arrow-right', 'icon');
INSERT INTO `sys_dict` VALUES (92, 'arrow-down', 'el-icon-arrow-down', 'icon');
INSERT INTO `sys_dict` VALUES (93, 'arrow-up', 'el-icon-arrow-up', 'icon');
INSERT INTO `sys_dict` VALUES (94, 'd-arrow-left', 'el-icon-d-arrow-left', 'icon');
INSERT INTO `sys_dict` VALUES (95, 'd-arrow-right', 'el-icon-d-arrow-right', 'icon');
INSERT INTO `sys_dict` VALUES (96, 'video-pause', 'el-icon-video-pause', 'icon');
INSERT INTO `sys_dict` VALUES (97, 'video-play', 'el-icon-video-play', 'icon');
INSERT INTO `sys_dict` VALUES (98, 'refresh', 'el-icon-refresh', 'icon');
INSERT INTO `sys_dict` VALUES (99, 'refresh-right', 'el-icon-refresh-right', 'icon');
INSERT INTO `sys_dict` VALUES (100, 'refresh-left', 'el-icon-refresh-left', 'icon');
INSERT INTO `sys_dict` VALUES (101, 'finished', 'el-icon-finished', 'icon');
INSERT INTO `sys_dict` VALUES (102, 'sort', 'el-icon-sort', 'icon');
INSERT INTO `sys_dict` VALUES (103, 'sort-up', 'el-icon-sort-up', 'icon');
INSERT INTO `sys_dict` VALUES (104, 'sort-down', 'el-icon-sort-down', 'icon');
INSERT INTO `sys_dict` VALUES (105, 'rank', 'el-icon-rank', 'icon');
INSERT INTO `sys_dict` VALUES (106, 'loading', 'el-icon-loading', 'icon');
INSERT INTO `sys_dict` VALUES (107, 'view', 'el-icon-view', 'icon');
INSERT INTO `sys_dict` VALUES (108, 'c-scale-to-original', 'el-icon-c-scale-to-original', 'icon');
INSERT INTO `sys_dict` VALUES (109, 'date', 'el-icon-date', 'icon');
INSERT INTO `sys_dict` VALUES (110, 'edit', 'el-icon-edit', 'icon');
INSERT INTO `sys_dict` VALUES (111, 'edit-outline', 'el-icon-edit-outline', 'icon');
INSERT INTO `sys_dict` VALUES (112, 'folder', 'el-icon-folder', 'icon');
INSERT INTO `sys_dict` VALUES (113, 'folder-opened', 'el-icon-folder-opened', 'icon');
INSERT INTO `sys_dict` VALUES (114, 'folder-add', 'el-icon-folder-add', 'icon');
INSERT INTO `sys_dict` VALUES (115, 'folder-remove', 'el-icon-folder-remove', 'icon');
INSERT INTO `sys_dict` VALUES (116, 'folder-delete', 'el-icon-folder-delete', 'icon');
INSERT INTO `sys_dict` VALUES (117, 'folder-checked', 'el-icon-folder-checked', 'icon');
INSERT INTO `sys_dict` VALUES (118, 'tickets', 'el-icon-tickets', 'icon');
INSERT INTO `sys_dict` VALUES (119, 'document-remove', 'el-icon-document-remove', 'icon');
INSERT INTO `sys_dict` VALUES (120, 'document-delete', 'el-icon-document-delete', 'icon');
INSERT INTO `sys_dict` VALUES (121, 'document-copy', 'el-icon-document-copy', 'icon');
INSERT INTO `sys_dict` VALUES (122, 'document-checked', 'el-icon-document-checked', 'icon');
INSERT INTO `sys_dict` VALUES (123, 'document-add', 'el-icon-document-add', 'icon');
INSERT INTO `sys_dict` VALUES (124, 'printer', 'el-icon-printer', 'icon');
INSERT INTO `sys_dict` VALUES (125, 'paperclip', 'el-icon-paperclip', 'icon');
INSERT INTO `sys_dict` VALUES (126, 'takeaway-box', 'el-icon-takeaway-box', 'icon');
INSERT INTO `sys_dict` VALUES (127, 'search', 'el-icon-search', 'icon');
INSERT INTO `sys_dict` VALUES (128, 'monitor', 'el-icon-monitor', 'icon');
INSERT INTO `sys_dict` VALUES (129, 'attract', 'el-icon-attract', 'icon');
INSERT INTO `sys_dict` VALUES (130, 'mobile', 'el-icon-mobile', 'icon');
INSERT INTO `sys_dict` VALUES (131, 'scissors', 'el-icon-scissors', 'icon');
INSERT INTO `sys_dict` VALUES (132, 'umbrella', 'el-icon-umbrella', 'icon');
INSERT INTO `sys_dict` VALUES (133, 'headset', 'el-icon-headset', 'icon');
INSERT INTO `sys_dict` VALUES (134, 'brush', 'el-icon-brush', 'icon');
INSERT INTO `sys_dict` VALUES (135, 'mouse', 'el-icon-mouse', 'icon');
INSERT INTO `sys_dict` VALUES (136, 'coordinate', 'el-icon-coordinate', 'icon');
INSERT INTO `sys_dict` VALUES (137, 'magic-stick', 'el-icon-magic-stick', 'icon');
INSERT INTO `sys_dict` VALUES (138, 'reading', 'el-icon-reading', 'icon');
INSERT INTO `sys_dict` VALUES (139, 'data-line', 'el-icon-data-line', 'icon');
INSERT INTO `sys_dict` VALUES (140, 'data-board', 'el-icon-data-board', 'icon');
INSERT INTO `sys_dict` VALUES (141, 'pie-chart', 'el-icon-pie-chart', 'icon');
INSERT INTO `sys_dict` VALUES (142, 'data-analysis', 'el-icon-data-analysis', 'icon');
INSERT INTO `sys_dict` VALUES (143, 'collection-tag', 'el-icon-collection-tag', 'icon');
INSERT INTO `sys_dict` VALUES (144, 'film', 'el-icon-film', 'icon');
INSERT INTO `sys_dict` VALUES (145, 'suitcase', 'el-icon-suitcase', 'icon');
INSERT INTO `sys_dict` VALUES (146, 'suitcase-1', 'el-icon-suitcase-1', 'icon');
INSERT INTO `sys_dict` VALUES (147, 'receiving', 'el-icon-receiving', 'icon');
INSERT INTO `sys_dict` VALUES (148, 'collection', 'el-icon-collection', 'icon');
INSERT INTO `sys_dict` VALUES (149, 'files', 'el-icon-files', 'icon');
INSERT INTO `sys_dict` VALUES (150, 'notebook-1', 'el-icon-notebook-1', 'icon');
INSERT INTO `sys_dict` VALUES (151, 'notebook-2', 'el-icon-notebook-2', 'icon');
INSERT INTO `sys_dict` VALUES (152, 'toilet-paper', 'el-icon-toilet-paper', 'icon');
INSERT INTO `sys_dict` VALUES (153, 'office-building', 'el-icon-office-building', 'icon');
INSERT INTO `sys_dict` VALUES (154, 'school', 'el-icon-school', 'icon');
INSERT INTO `sys_dict` VALUES (155, 'table-lamp', 'el-icon-table-lamp', 'icon');
INSERT INTO `sys_dict` VALUES (156, 'no-smoking', 'el-icon-no-smoking', 'icon');
INSERT INTO `sys_dict` VALUES (157, 'smoking', 'el-icon-smoking', 'icon');
INSERT INTO `sys_dict` VALUES (158, 'shopping-cart-full', 'el-icon-shopping-cart-full', 'icon');
INSERT INTO `sys_dict` VALUES (159, 'shopping-cart-1', 'el-icon-shopping-cart-1', 'icon');
INSERT INTO `sys_dict` VALUES (160, 'shopping-cart-2', 'el-icon-shopping-cart-2', 'icon');
INSERT INTO `sys_dict` VALUES (161, 'shopping-bag-1', 'el-icon-shopping-bag-1', 'icon');
INSERT INTO `sys_dict` VALUES (162, 'shopping-bag-2', 'el-icon-shopping-bag-2', 'icon');
INSERT INTO `sys_dict` VALUES (163, 'sold-out', 'el-icon-sold-out', 'icon');
INSERT INTO `sys_dict` VALUES (164, 'sell', 'el-icon-sell', 'icon');
INSERT INTO `sys_dict` VALUES (165, 'present', 'el-icon-present', 'icon');
INSERT INTO `sys_dict` VALUES (166, 'box', 'el-icon-box', 'icon');
INSERT INTO `sys_dict` VALUES (167, 'bank-card', 'el-icon-bank-card', 'icon');
INSERT INTO `sys_dict` VALUES (168, 'money', 'el-icon-money', 'icon');
INSERT INTO `sys_dict` VALUES (169, 'coin', 'el-icon-coin', 'icon');
INSERT INTO `sys_dict` VALUES (170, 'wallet', 'el-icon-wallet', 'icon');
INSERT INTO `sys_dict` VALUES (171, 'discount', 'el-icon-discount', 'icon');
INSERT INTO `sys_dict` VALUES (172, 'price-tag', 'el-icon-price-tag', 'icon');
INSERT INTO `sys_dict` VALUES (173, 'news', 'el-icon-news', 'icon');
INSERT INTO `sys_dict` VALUES (174, 'guide', 'el-icon-guide', 'icon');
INSERT INTO `sys_dict` VALUES (175, 'male', 'el-icon-male', 'icon');
INSERT INTO `sys_dict` VALUES (176, 'female', 'el-icon-female', 'icon');
INSERT INTO `sys_dict` VALUES (177, 'thumb', 'el-icon-thumb', 'icon');
INSERT INTO `sys_dict` VALUES (178, 'cpu', 'el-icon-cpu', 'icon');
INSERT INTO `sys_dict` VALUES (179, 'link', 'el-icon-link', 'icon');
INSERT INTO `sys_dict` VALUES (180, 'connection', 'el-icon-connection', 'icon');
INSERT INTO `sys_dict` VALUES (181, 'open', 'el-icon-open', 'icon');
INSERT INTO `sys_dict` VALUES (182, 'turn-off', 'el-icon-turn-off', 'icon');
INSERT INTO `sys_dict` VALUES (183, 'set-up', 'el-icon-set-up', 'icon');
INSERT INTO `sys_dict` VALUES (184, 'chat-round', 'el-icon-chat-round', 'icon');
INSERT INTO `sys_dict` VALUES (185, 'chat-line-round', 'el-icon-chat-line-round', 'icon');
INSERT INTO `sys_dict` VALUES (186, 'chat-square', 'el-icon-chat-square', 'icon');
INSERT INTO `sys_dict` VALUES (187, 'chat-dot-round', 'el-icon-chat-dot-round', 'icon');
INSERT INTO `sys_dict` VALUES (188, 'chat-dot-square', 'el-icon-chat-dot-square', 'icon');
INSERT INTO `sys_dict` VALUES (189, 'chat-line-square', 'el-icon-chat-line-square', 'icon');
INSERT INTO `sys_dict` VALUES (190, 'message', 'el-icon-message', 'icon');
INSERT INTO `sys_dict` VALUES (191, 'postcard', 'el-icon-postcard', 'icon');
INSERT INTO `sys_dict` VALUES (192, 'position', 'el-icon-position', 'icon');
INSERT INTO `sys_dict` VALUES (193, 'turn-off-microphone', 'el-icon-turn-off-microphone', 'icon');
INSERT INTO `sys_dict` VALUES (194, 'microphone', 'el-icon-microphone', 'icon');
INSERT INTO `sys_dict` VALUES (195, 'close-notification', 'el-icon-close-notification', 'icon');
INSERT INTO `sys_dict` VALUES (196, 'bangzhu', 'el-icon-bangzhu', 'icon');
INSERT INTO `sys_dict` VALUES (197, 'time', 'el-icon-time', 'icon');
INSERT INTO `sys_dict` VALUES (198, 'odometer', 'el-icon-odometer', 'icon');
INSERT INTO `sys_dict` VALUES (199, 'crop', 'el-icon-crop', 'icon');
INSERT INTO `sys_dict` VALUES (200, 'aim', 'el-icon-aim', 'icon');
INSERT INTO `sys_dict` VALUES (201, 'switch-button', 'el-icon-switch-button', 'icon');
INSERT INTO `sys_dict` VALUES (202, 'full-screen', 'el-icon-full-screen', 'icon');
INSERT INTO `sys_dict` VALUES (203, 'copy-document', 'el-icon-copy-document', 'icon');
INSERT INTO `sys_dict` VALUES (204, 'mic', 'el-icon-mic', 'icon');
INSERT INTO `sys_dict` VALUES (205, 'stopwatch', 'el-icon-stopwatch', 'icon');
INSERT INTO `sys_dict` VALUES (206, 'medal-1', 'el-icon-medal-1', 'icon');
INSERT INTO `sys_dict` VALUES (207, 'medal', 'el-icon-medal', 'icon');
INSERT INTO `sys_dict` VALUES (208, 'trophy', 'el-icon-trophy', 'icon');
INSERT INTO `sys_dict` VALUES (209, 'trophy-1', 'el-icon-trophy-1', 'icon');
INSERT INTO `sys_dict` VALUES (210, 'first-aid-kit', 'el-icon-first-aid-kit', 'icon');
INSERT INTO `sys_dict` VALUES (211, 'discover', 'el-icon-discover', 'icon');
INSERT INTO `sys_dict` VALUES (212, 'place', 'el-icon-place', 'icon');
INSERT INTO `sys_dict` VALUES (213, 'location', 'el-icon-location', 'icon');
INSERT INTO `sys_dict` VALUES (214, 'location-outline', 'el-icon-location-outline', 'icon');
INSERT INTO `sys_dict` VALUES (215, 'location-information', 'el-icon-location-information', 'icon');
INSERT INTO `sys_dict` VALUES (216, 'add-location', 'el-icon-add-location', 'icon');
INSERT INTO `sys_dict` VALUES (217, 'delete-location', 'el-icon-delete-location', 'icon');
INSERT INTO `sys_dict` VALUES (218, 'map-location', 'el-icon-map-location', 'icon');
INSERT INTO `sys_dict` VALUES (219, 'alarm-clock', 'el-icon-alarm-clock', 'icon');
INSERT INTO `sys_dict` VALUES (220, 'timer', 'el-icon-timer', 'icon');
INSERT INTO `sys_dict` VALUES (221, 'watch-1', 'el-icon-watch-1', 'icon');
INSERT INTO `sys_dict` VALUES (222, 'watch', 'el-icon-watch', 'icon');
INSERT INTO `sys_dict` VALUES (223, 'lock', 'el-icon-lock', 'icon');
INSERT INTO `sys_dict` VALUES (224, 'unlock', 'el-icon-unlock', 'icon');
INSERT INTO `sys_dict` VALUES (225, 'key', 'el-icon-key', 'icon');
INSERT INTO `sys_dict` VALUES (226, 'service', 'el-icon-service', 'icon');
INSERT INTO `sys_dict` VALUES (227, 'mobile-phone', 'el-icon-mobile-phone', 'icon');
INSERT INTO `sys_dict` VALUES (228, 'bicycle', 'el-icon-bicycle', 'icon');
INSERT INTO `sys_dict` VALUES (229, 'truck', 'el-icon-truck', 'icon');
INSERT INTO `sys_dict` VALUES (230, 'ship', 'el-icon-ship', 'icon');
INSERT INTO `sys_dict` VALUES (231, 'basketball', 'el-icon-basketball', 'icon');
INSERT INTO `sys_dict` VALUES (232, 'football', 'el-icon-football', 'icon');
INSERT INTO `sys_dict` VALUES (233, 'soccer', 'el-icon-soccer', 'icon');
INSERT INTO `sys_dict` VALUES (234, 'baseball', 'el-icon-baseball', 'icon');
INSERT INTO `sys_dict` VALUES (235, 'wind-power', 'el-icon-wind-power', 'icon');
INSERT INTO `sys_dict` VALUES (236, 'light-rain', 'el-icon-light-rain', 'icon');
INSERT INTO `sys_dict` VALUES (237, 'lightning', 'el-icon-lightning', 'icon');
INSERT INTO `sys_dict` VALUES (238, 'heavy-rain', 'el-icon-heavy-rain', 'icon');
INSERT INTO `sys_dict` VALUES (239, 'sunrise', 'el-icon-sunrise', 'icon');
INSERT INTO `sys_dict` VALUES (240, 'sunrise-1', 'el-icon-sunrise-1', 'icon');
INSERT INTO `sys_dict` VALUES (241, 'sunset', 'el-icon-sunset', 'icon');
INSERT INTO `sys_dict` VALUES (242, 'sunny', 'el-icon-sunny', 'icon');
INSERT INTO `sys_dict` VALUES (243, 'cloudy', 'el-icon-cloudy', 'icon');
INSERT INTO `sys_dict` VALUES (244, 'partly-cloudy', 'el-icon-partly-cloudy', 'icon');
INSERT INTO `sys_dict` VALUES (245, 'cloudy-and-sunny', 'el-icon-cloudy-and-sunny', 'icon');
INSERT INTO `sys_dict` VALUES (246, 'moon', 'el-icon-moon', 'icon');
INSERT INTO `sys_dict` VALUES (247, 'moon-night', 'el-icon-moon-night', 'icon');
INSERT INTO `sys_dict` VALUES (248, 'dish', 'el-icon-dish', 'icon');
INSERT INTO `sys_dict` VALUES (249, 'dish-1', 'el-icon-dish-1', 'icon');
INSERT INTO `sys_dict` VALUES (250, 'food', 'el-icon-food', 'icon');
INSERT INTO `sys_dict` VALUES (251, 'chicken', 'el-icon-chicken', 'icon');
INSERT INTO `sys_dict` VALUES (252, 'fork-spoon', 'el-icon-fork-spoon', 'icon');
INSERT INTO `sys_dict` VALUES (253, 'knife-fork', 'el-icon-knife-fork', 'icon');
INSERT INTO `sys_dict` VALUES (254, 'burger', 'el-icon-burger', 'icon');
INSERT INTO `sys_dict` VALUES (255, 'tableware', 'el-icon-tableware', 'icon');
INSERT INTO `sys_dict` VALUES (256, 'sugar', 'el-icon-sugar', 'icon');
INSERT INTO `sys_dict` VALUES (257, 'dessert', 'el-icon-dessert', 'icon');
INSERT INTO `sys_dict` VALUES (258, 'ice-cream', 'el-icon-ice-cream', 'icon');
INSERT INTO `sys_dict` VALUES (259, 'hot-water', 'el-icon-hot-water', 'icon');
INSERT INTO `sys_dict` VALUES (260, 'water-cup', 'el-icon-water-cup', 'icon');
INSERT INTO `sys_dict` VALUES (261, 'coffee-cup', 'el-icon-coffee-cup', 'icon');
INSERT INTO `sys_dict` VALUES (262, 'cold-drink', 'el-icon-cold-drink', 'icon');
INSERT INTO `sys_dict` VALUES (263, 'goblet', 'el-icon-goblet', 'icon');
INSERT INTO `sys_dict` VALUES (264, 'goblet-full', 'el-icon-goblet-full', 'icon');
INSERT INTO `sys_dict` VALUES (265, 'goblet-square', 'el-icon-goblet-square', 'icon');
INSERT INTO `sys_dict` VALUES (266, 'goblet-square-full', 'el-icon-goblet-square-full', 'icon');
INSERT INTO `sys_dict` VALUES (267, 'refrigerator', 'el-icon-refrigerator', 'icon');
INSERT INTO `sys_dict` VALUES (268, 'grape', 'el-icon-grape', 'icon');
INSERT INTO `sys_dict` VALUES (269, 'watermelon', 'el-icon-watermelon', 'icon');
INSERT INTO `sys_dict` VALUES (270, 'cherry', 'el-icon-cherry', 'icon');
INSERT INTO `sys_dict` VALUES (271, 'apple', 'el-icon-apple', 'icon');
INSERT INTO `sys_dict` VALUES (272, 'pear', 'el-icon-pear', 'icon');
INSERT INTO `sys_dict` VALUES (273, 'orange', 'el-icon-orange', 'icon');
INSERT INTO `sys_dict` VALUES (274, 'ice-tea', 'el-icon-ice-tea', 'icon');
INSERT INTO `sys_dict` VALUES (275, 'ice-drink', 'el-icon-ice-drink', 'icon');
INSERT INTO `sys_dict` VALUES (276, 'milk-tea', 'el-icon-milk-tea', 'icon');
INSERT INTO `sys_dict` VALUES (277, 'potato-strips', 'el-icon-potato-strips', 'icon');
INSERT INTO `sys_dict` VALUES (278, 'lollipop', 'el-icon-lollipop', 'icon');
INSERT INTO `sys_dict` VALUES (279, 'ice-cream-square', 'el-icon-ice-cream-square', 'icon');
INSERT INTO `sys_dict` VALUES (280, 'ice-cream-round', 'el-icon-ice-cream-round', 'icon');

-- ----------------------------
-- Table structure for sys_file
-- ----------------------------
DROP TABLE IF EXISTS `sys_file`;
CREATE TABLE `sys_file`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文件名称',
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '文件类型',
  `size` bigint(20) NOT NULL COMMENT '文件大小(kb)',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '下载链接',
  `md5` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '文件md5',
  `is_delete` tinyint(1) NULL DEFAULT 0 COMMENT '是否删除',
  `enable` tinyint(1) NULL DEFAULT 1 COMMENT '是否禁用链接',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 57 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_file
-- ----------------------------
INSERT INTO `sys_file` VALUES (1, 'duo5.jpg', 'jpg', 26, 'http://localhost:9090/file/c2634573d85f4c22b6c2e08848438c79.jpg', 'f17ddeb7a3212b413df7d622886fd0b2', 0, 1);
INSERT INTO `sys_file` VALUES (2, 'duo5.jpg', 'jpg', 26, 'http://localhost:9090/file/c2634573d85f4c22b6c2e08848438c79.jpg', 'f17ddeb7a3212b413df7d622886fd0b2', 0, 1);
INSERT INTO `sys_file` VALUES (4, '18-蜜蜂.png', 'png', 13, 'http://localhost:9090/file/54e5e1621b5847829209e0a51da521a6.png', '101739081545294b36ca01121976721e', 1, 1);
INSERT INTO `sys_file` VALUES (5, 'cebd0402901642bd.jpg', 'jpg', 10, 'http://localhost:9090/file/45923b156b714658bfa1e80eb8a89eb1.jpg', 'd373eb8144df9347d81b2b55691c9fcb', 0, 1);
INSERT INTO `sys_file` VALUES (6, '8135dd7a72c82693.jpg', 'jpg', 19, 'http://localhost:9090/file/1ce82600fd084028a18faf2cabe4b3c6.jpg', 'a663c8083e562eae7ebc8b2490ee8e06', 0, 1);
INSERT INTO `sys_file` VALUES (7, '4af460798255d686.jpg', 'jpg', 27, 'http://localhost:9090/file/48ad40ca95a04a4f997d85bf0c753ab9.jpg', '81a540a58698409cab9a78fbe3fc6317', 0, 1);
INSERT INTO `sys_file` VALUES (8, '8135dd7a72c82693.jpg', 'jpg', 19, 'http://localhost:9090/file/1ce82600fd084028a18faf2cabe4b3c6.jpg', 'a663c8083e562eae7ebc8b2490ee8e06', 0, 1);
INSERT INTO `sys_file` VALUES (9, 'a19ac803a92a40f1.jpg', 'jpg', 12, 'http://localhost:9090/file/8f0712e99ab34985afabd36235a7ec2d.jpg', '0a305a060162abe3dbcf4beab0d9c553', 0, 1);
INSERT INTO `sys_file` VALUES (10, 'cebd0402901642bd.jpg', 'jpg', 10, 'http://localhost:9090/file/45923b156b714658bfa1e80eb8a89eb1.jpg', 'd373eb8144df9347d81b2b55691c9fcb', 0, 1);
INSERT INTO `sys_file` VALUES (11, 'cebd0402901642bd.jpg', 'jpg', 10, 'http://localhost:9090/file/45923b156b714658bfa1e80eb8a89eb1.jpg', 'd373eb8144df9347d81b2b55691c9fcb', 0, 1);
INSERT INTO `sys_file` VALUES (12, 'a19ac803a92a40f1.jpg', 'jpg', 12, 'http://localhost:9090/file/8f0712e99ab34985afabd36235a7ec2d.jpg', '0a305a060162abe3dbcf4beab0d9c553', 0, 1);
INSERT INTO `sys_file` VALUES (13, '1342839d10e1f234.jpg', 'jpg', 24, 'http://localhost:9090/file/c4a543f6d397499eb6a4f6b4da1af074.jpg', '20516ab066d15aaa49f512f53039937c', 0, 1);
INSERT INTO `sys_file` VALUES (14, '3365b57875e0979a.jpg', 'jpg', 41, 'http://localhost:9090/file/743df821ee54456e886d59602821336d.jpg', '1ea3013dccf019193f348bb6aceccede', 0, 1);
INSERT INTO `sys_file` VALUES (16, 'u=2579696790,6680206&fm=253&fmt=auto&app=138&f=PNG.webp', 'webp', 92, 'http://localhost:9090/file/821aa724b4254cdabbac7df5701317cf.webp', '5eb8381fd791010ee5fa0b084042eda0', 0, 1);
INSERT INTO `sys_file` VALUES (17, 'v2-66672db58d976e6e095e08a180d1d530_r.jpg', 'jpg', 80, 'http://localhost:9090/file/d5c385850bcc416686d4cf319bf37e7e.jpg', '0d4423a175ed5ac1c689c952b408b6bc', 0, 1);
INSERT INTO `sys_file` VALUES (18, '100335951.jpg.middle.jpg', 'jpg', 37, 'http://localhost:9090/file/3f56cef4bf5a43c4965aa1785ee366e4.jpg', '79792db79303571f4697d754c8d30308', 0, 1);
INSERT INTO `sys_file` VALUES (19, '131329981.png', 'png', 316, 'http://localhost:9090/file/6c1aa7cc1c93440da568b0fb54189919.png', '0ef366c69e5680f16c25fc5e7ac019bc', 0, 1);
INSERT INTO `sys_file` VALUES (20, 'duo5.jpg', 'jpg', 26, 'http://localhost:9090/file/c2634573d85f4c22b6c2e08848438c79.jpg', 'f17ddeb7a3212b413df7d622886fd0b2', 0, 1);
INSERT INTO `sys_file` VALUES (21, '122121211.jpg', 'jpg', 33, 'http://localhost:9090/file/2ecee4e5624848009e1f1da3fe46908c.jpg', '06baad89133eedfdc4a7cd08001f6699', 0, 1);
INSERT INTO `sys_file` VALUES (22, '1213123213.jpg', 'jpg', 10, 'http://localhost:9090/file/585ba582ddde4ac2a3e56a097bfa21ca.jpg', '75ea040ecc58b96bc2f5290daf215105', 0, 1);
INSERT INTO `sys_file` VALUES (26, '1_06397444435104820_220.jpg', 'jpg', 15, 'http://localhost:9090/file/dccb95b1026446ae8b6ff8dc7ef90b97.jpg', 'd167bafc5e496ed08c10057d54474b29', 0, 1);
INSERT INTO `sys_file` VALUES (27, '06240222369866618.jpg', 'jpg', 192, 'http://localhost:9090/file/7cd37d3531a244539f07349baf8ad5e7.jpg', '762e04b780ec83ea5a16f49770466bae', 0, 1);
INSERT INTO `sys_file` VALUES (28, '1_06461355050418415_220.jpg', 'jpg', 15, 'http://localhost:9090/file/2ff606572fa84e08b1e543c1f4ccf941.jpg', '980a8f9ec763212d57c6e4ce1481339c', 0, 1);
INSERT INTO `sys_file` VALUES (29, '1_06343303246160255_220.jpg', 'jpg', 19, 'http://localhost:9090/file/de9239e64fd54cddb3e8ff71abe61f94.jpg', 'a6516d0fea89a0949cc947edfb03e653', 0, 1);
INSERT INTO `sys_file` VALUES (30, '1_07115667710636232_220.jpg', 'jpg', 14, 'http://localhost:9090/file/6ec768ed7e3c435c82d65c4fdec58fca.jpg', 'ebc7e0d029bed31a662ffb3ffb9af466', 0, 1);
INSERT INTO `sys_file` VALUES (31, '1_06785648175821077_220.jpg', 'jpg', 22, 'http://localhost:9090/file/ed76f0ace37b494280bca468ecb809d7.jpg', '91b8b07da38a91da033090f6c8d43539', 0, 1);
INSERT INTO `sys_file` VALUES (32, '1_06966790583433625_220.jpg', 'jpg', 20, 'http://localhost:9090/file/813e662f0d1c4c7296014ea506534790.jpg', 'b96dd2c8e1b554ea99f00bf8d8f9e04d', 0, 1);
INSERT INTO `sys_file` VALUES (33, '1_06433314624952615_220.jpg', 'jpg', 22, 'http://localhost:9090/file/39ecb1a226694b39877a5e0691933c56.jpg', '7d94a44c7f66436ec4e45e0369e4b764', 0, 1);
INSERT INTO `sys_file` VALUES (37, '1.jpg', 'jpg', 30, 'http://localhost:9090/file/4b283c878d314980881030aac6856568.jpg', '2a61148e574d9371319a466d9fcab6af', 0, 1);
INSERT INTO `sys_file` VALUES (38, '2.jpg', 'jpg', 143, 'http://localhost:9090/file/386670f55bb34bec86a0756157f4f69c.jpg', 'deec7276997d8081a0aec90c42d10cee', 0, 1);
INSERT INTO `sys_file` VALUES (39, '1.jpg', 'jpg', 30, 'http://localhost:9090/file/4b283c878d314980881030aac6856568.jpg', '2a61148e574d9371319a466d9fcab6af', 0, 1);
INSERT INTO `sys_file` VALUES (40, '23_birthday_pc.jpg', 'jpg', 158, 'http://localhost:9090/file/0fa73e6a8e334e5dbdd85d97fb099efd.jpg', '9fc3ea5d67792fad66fd940a0aab250c', 0, 1);
INSERT INTO `sys_file` VALUES (41, 'tp1.jpg', 'jpg', 143, 'http://localhost:9090/file/386670f55bb34bec86a0756157f4f69c.jpg', 'deec7276997d8081a0aec90c42d10cee', 0, 1);
INSERT INTO `sys_file` VALUES (42, 'tp2.jpg', 'jpg', 69, 'http://localhost:9090/file/de44292c68cb44e3abf3001f341a522a.jpg', 'aff6c2329f44204773ff10872ddbc28b', 0, 1);
INSERT INTO `sys_file` VALUES (43, 'tp3.jpg', 'jpg', 130, 'http://localhost:9090/file/e00d46773faa4a3c8416826b4f6fe9d8.jpg', '5999fed4de22db8aacab0c789a52044d', 0, 1);
INSERT INTO `sys_file` VALUES (44, 'tp4.jpg', 'jpg', 73, 'http://localhost:9090/file/ffc7546cc284461b9eadda4acfb5ab19.jpg', '6b4da981f79c2f43103272bd0118d99e', 0, 1);
INSERT INTO `sys_file` VALUES (45, 'tp5.jpg', 'jpg', 85, 'http://localhost:9090/file/c5778668cafe4d54b3ebcd9fd3a5bd80.jpg', 'c9e573f9225afeb2b8f6eda0ba2a4916', 0, 1);
INSERT INTO `sys_file` VALUES (46, 'tp6.jpg', 'jpg', 39, 'http://localhost:9090/file/30b7c9a7b88748fda857a8b5ae00d7f7.jpg', '030745d85ba608550c9ba4ad8aaa444f', 0, 1);
INSERT INTO `sys_file` VALUES (47, 'tp7.jpg', 'jpg', 90, 'http://localhost:9090/file/26cffb2179974048a31fd91b7af7f48e.jpg', 'f305d543b377b671af63bd37145ab106', 0, 1);
INSERT INTO `sys_file` VALUES (48, 'tp8.jpg', 'jpg', 37, 'http://localhost:9090/file/e190fa4629fc4c53bb9edb089475a2ff.jpg', 'ac12465af5c38f9643894c07d0fb9183', 0, 1);
INSERT INTO `sys_file` VALUES (49, 'tp9.jpg', 'jpg', 40, 'http://localhost:9090/file/ebaba151085948768512fefe8cdc0d13.jpg', '09611018e8bb3d8def713ef505dd0929', 0, 1);
INSERT INTO `sys_file` VALUES (50, 'tp10.jpg', 'jpg', 40, 'http://localhost:9090/file/cc80408be82e4ab2929d6d1af16c4c06.jpg', 'c4272a4117d32706ec886e732166c510', 0, 1);
INSERT INTO `sys_file` VALUES (51, 'tp11.jpg', 'jpg', 32, 'http://localhost:9090/file/c357b1831fa74d158431365ef91cef79.jpg', '25ff7483eb3bb14e0828aad3d23775c6', 0, 1);
INSERT INTO `sys_file` VALUES (52, 'tp12.jpg', 'jpg', 26, 'http://localhost:9090/file/9b7b9bc678444b33868a5f629994044f.jpg', 'ad0de4d11f68d908034bc75090d9a01f', 0, 1);
INSERT INTO `sys_file` VALUES (53, 'tp13.jpg', 'jpg', 55, 'http://localhost:9090/file/ddf9ee64f88d468fac8a500ffc7cfc13.jpg', 'a270500e895cd3794dd83e00eff601ee', 0, 1);
INSERT INTO `sys_file` VALUES (54, 'tp14.jpg', 'jpg', 107, 'http://localhost:9090/file/f4b27660aa994b67a87ceb70fac48198.jpg', '81459110e369435aff88b047fcf262a6', 0, 1);
INSERT INTO `sys_file` VALUES (55, 'tp15.jpg', 'jpg', 104, 'http://localhost:9090/file/532b88041afa46d9aebdfebe5ce25473.jpg', '42e3d4de572d54973238a9690713bef3', 0, 1);
INSERT INTO `sys_file` VALUES (56, '2.jpg', 'jpg', 1415, 'http://localhost:9090/file/847297eb811b45e7ad21126f55cbfd7a.jpg', '6d56fbebd24177355962e92cc59d98f8', 0, 1);

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '路径',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '图标',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '描述',
  `pid` int(11) NULL DEFAULT NULL COMMENT '父级id',
  `page_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '页面路径',
  `sort_num` int(11) NULL DEFAULT NULL COMMENT '排序',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 22 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (4, '系统管理', NULL, 'el-icon-s-grid', NULL, NULL, NULL, 9999);
INSERT INTO `sys_menu` VALUES (5, '用户管理', '/user', 'el-icon-user', NULL, 4, 'User', 301);
INSERT INTO `sys_menu` VALUES (6, '角色管理', '/role', 'el-icon-s-custom', NULL, 4, 'Role', 302);
INSERT INTO `sys_menu` VALUES (7, '菜单管理', '/menu', 'el-icon-menu', NULL, 4, 'Menu', 303);
INSERT INTO `sys_menu` VALUES (8, '文件管理', '/file', 'el-icon-document', NULL, 4, 'File', 304);
INSERT INTO `sys_menu` VALUES (10, '主页', '/home', 'el-icon-house', NULL, NULL, 'Home', 0);
INSERT INTO `sys_menu` VALUES (11, '商品管理', '/goods', 'el-icon-menu', NULL, NULL, 'Goods', 999);
INSERT INTO `sys_menu` VALUES (12, '轮播图管理', '/lun', 'el-icon-menu', NULL, NULL, 'Lun', 1);
INSERT INTO `sys_menu` VALUES (13, '购物车管理', '/cart', 'el-icon-menu', NULL, NULL, 'Cart', 999);
INSERT INTO `sys_menu` VALUES (14, '订单管理', '/orders', 'el-icon-menu', NULL, NULL, 'Orders', 999);
INSERT INTO `sys_menu` VALUES (15, '评论管理', '/orderItem', 'el-icon-menu', NULL, NULL, 'OrderItem', 999);
INSERT INTO `sys_menu` VALUES (18, '商品分类管理', '/category', 'el-icon-menu', NULL, NULL, 'Category', 2);
INSERT INTO `sys_menu` VALUES (19, '收藏管理', '/collect', 'el-icon-menu', NULL, NULL, 'Collect', 999);
INSERT INTO `sys_menu` VALUES (20, '公告管理', '/notice', 'el-icon-menu', NULL, NULL, 'Notice', 999);
INSERT INTO `sys_menu` VALUES (21, '地址管理', '/address', 'el-icon-menu', NULL, NULL, 'Address', 999);

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '名称',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '描述',
  `flag` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '唯一标识',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '管理员', '管理员', 'ROLE_ADMIN');
INSERT INTO `sys_role` VALUES (2, '普通用户', '普通用户', 'ROLE_USER');

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `role_id` int(11) NOT NULL COMMENT '角色id',
  `menu_id` int(11) NOT NULL COMMENT '菜单id',
  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '角色菜单关系表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (1, 4);
INSERT INTO `sys_role_menu` VALUES (1, 5);
INSERT INTO `sys_role_menu` VALUES (1, 6);
INSERT INTO `sys_role_menu` VALUES (1, 7);
INSERT INTO `sys_role_menu` VALUES (1, 8);
INSERT INTO `sys_role_menu` VALUES (1, 10);
INSERT INTO `sys_role_menu` VALUES (1, 11);
INSERT INTO `sys_role_menu` VALUES (1, 12);
INSERT INTO `sys_role_menu` VALUES (1, 14);
INSERT INTO `sys_role_menu` VALUES (1, 15);
INSERT INTO `sys_role_menu` VALUES (1, 18);
INSERT INTO `sys_role_menu` VALUES (1, 19);
INSERT INTO `sys_role_menu` VALUES (1, 20);
INSERT INTO `sys_role_menu` VALUES (1, 21);
INSERT INTO `sys_role_menu` VALUES (2, 10);
INSERT INTO `sys_role_menu` VALUES (3, 10);
INSERT INTO `sys_role_menu` VALUES (3, 11);
INSERT INTO `sys_role_menu` VALUES (3, 12);
INSERT INTO `sys_role_menu` VALUES (3, 14);
INSERT INTO `sys_role_menu` VALUES (3, 15);
INSERT INTO `sys_role_menu` VALUES (3, 16);
INSERT INTO `sys_role_menu` VALUES (3, 17);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '昵称',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '电话',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '地址',
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `avatar_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '头像',
  `role` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 'admin', 'admin', '管理员', 'admin@qq.com', '18167265690', '浙江杭州', NULL, 'http://localhost:9090/file/2ecee4e5624848009e1f1da3fe46908c.jpg', 'ROLE_ADMIN');
INSERT INTO `sys_user` VALUES (5, 'zrq', '123', 'zrq', '140328389@qq.com', '18167265690', NULL, '2023-11-21 13:16:32', 'http://localhost:9090/file/4b283c878d314980881030aac6856568.jpg', 'ROLE_USER');
INSERT INTO `sys_user` VALUES (8, 'aaa', '123', 'aaa', NULL, NULL, NULL, '2023-12-10 11:39:17', 'http://localhost:9090/file/847297eb811b45e7ad21126f55cbfd7a.jpg', 'ROLE_USER');

SET FOREIGN_KEY_CHECKS = 1;
