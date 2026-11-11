-- WiseLib 教材模拟数据；来源：老生发放单.xls
-- 生成规则：ISBN 去重；按书籍类型分类；金额单位为整数元；随机种子 20261111。
-- 495 条候选图书，23 个类型分类；已有记录跳过，不更新。
-- 请使用支持遇错停止的客户端执行；事务报错时回滚，不要强制继续。
-- 重复导入适用于串行执行；无 ISBN 记录以书名、作者、出版社匹配。
SET NAMES utf8mb4;
USE `wiselib`;
START TRANSACTION;

INSERT INTO `category` (`name`, `sort`)
SELECT '计算机与人工智能', 1 WHERE NOT EXISTS (SELECT 1 FROM `category` WHERE `name` = '计算机与人工智能');
INSERT INTO `category` (`name`, `sort`)
SELECT '数学与统计', 2 WHERE NOT EXISTS (SELECT 1 FROM `category` WHERE `name` = '数学与统计');
INSERT INTO `category` (`name`, `sort`)
SELECT '物理学', 3 WHERE NOT EXISTS (SELECT 1 FROM `category` WHERE `name` = '物理学');
INSERT INTO `category` (`name`, `sort`)
SELECT '电子与通信', 4 WHERE NOT EXISTS (SELECT 1 FROM `category` WHERE `name` = '电子与通信');
INSERT INTO `category` (`name`, `sort`)
SELECT '工程技术', 5 WHERE NOT EXISTS (SELECT 1 FROM `category` WHERE `name` = '工程技术');
INSERT INTO `category` (`name`, `sort`)
SELECT '化学与材料', 6 WHERE NOT EXISTS (SELECT 1 FROM `category` WHERE `name` = '化学与材料');
INSERT INTO `category` (`name`, `sort`)
SELECT '生物与医学', 7 WHERE NOT EXISTS (SELECT 1 FROM `category` WHERE `name` = '生物与医学');
INSERT INTO `category` (`name`, `sort`)
SELECT '地理与地球科学', 8 WHERE NOT EXISTS (SELECT 1 FROM `category` WHERE `name` = '地理与地球科学');
INSERT INTO `category` (`name`, `sort`)
SELECT '环境与资源', 9 WHERE NOT EXISTS (SELECT 1 FROM `category` WHERE `name` = '环境与资源');
INSERT INTO `category` (`name`, `sort`)
SELECT '经济与金融', 10 WHERE NOT EXISTS (SELECT 1 FROM `category` WHERE `name` = '经济与金融');
INSERT INTO `category` (`name`, `sort`)
SELECT '管理与物流', 11 WHERE NOT EXISTS (SELECT 1 FROM `category` WHERE `name` = '管理与物流');
INSERT INTO `category` (`name`, `sort`)
SELECT '旅游与酒店', 12 WHERE NOT EXISTS (SELECT 1 FROM `category` WHERE `name` = '旅游与酒店');
INSERT INTO `category` (`name`, `sort`)
SELECT '法律', 13 WHERE NOT EXISTS (SELECT 1 FROM `category` WHERE `name` = '法律');
INSERT INTO `category` (`name`, `sort`)
SELECT '政治与军事', 14 WHERE NOT EXISTS (SELECT 1 FROM `category` WHERE `name` = '政治与军事');
INSERT INTO `category` (`name`, `sort`)
SELECT '哲学与伦理', 15 WHERE NOT EXISTS (SELECT 1 FROM `category` WHERE `name` = '哲学与伦理');
INSERT INTO `category` (`name`, `sort`)
SELECT '教育与教学', 16 WHERE NOT EXISTS (SELECT 1 FROM `category` WHERE `name` = '教育与教学');
INSERT INTO `category` (`name`, `sort`)
SELECT '心理学', 17 WHERE NOT EXISTS (SELECT 1 FROM `category` WHERE `name` = '心理学');
INSERT INTO `category` (`name`, `sort`)
SELECT '语言与外语', 18 WHERE NOT EXISTS (SELECT 1 FROM `category` WHERE `name` = '语言与外语');
INSERT INTO `category` (`name`, `sort`)
SELECT '文学与写作', 19 WHERE NOT EXISTS (SELECT 1 FROM `category` WHERE `name` = '文学与写作');
INSERT INTO `category` (`name`, `sort`)
SELECT '历史与文化', 20 WHERE NOT EXISTS (SELECT 1 FROM `category` WHERE `name` = '历史与文化');
INSERT INTO `category` (`name`, `sort`)
SELECT '艺术与音乐', 21 WHERE NOT EXISTS (SELECT 1 FROM `category` WHERE `name` = '艺术与音乐');
INSERT INTO `category` (`name`, `sort`)
SELECT '新闻与传播', 22 WHERE NOT EXISTS (SELECT 1 FROM `category` WHERE `name` = '新闻与传播');
INSERT INTO `category` (`name`, `sort`)
SELECT '社会学与社会保障', 23 WHERE NOT EXISTS (SELECT 1 FROM `category` WHERE `name` = '社会学与社会保障');

-- 图书 1: C++程序设计教程（第3版）（通用版）; 来源 Worksheet!2；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT 'C++程序设计教程（第3版）（通用版）', '钱能', 42, 70, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '清华大学出版社', NULL, NULL, '9787302521266', 4.3, '教材：C++程序设计教程（第3版）（通用版）。来源学院：计算机科学与信息工程学院；课程：面向对象程序设计。原始定价：69.8元（Worksheet!2）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 66, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302521266');

-- 图书 2: c++面向对象程序设计（第4版）; 来源 Worksheet!3；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT 'c++面向对象程序设计（第4版）', '谭浩强', 36, 60, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '清华大学出版社', NULL, NULL, '9787302654131', 4.9, '教材：c++面向对象程序设计（第4版）。来源学院：计算机科学与信息工程学院；课程：C++程序设计。原始定价：59.9元（Worksheet!3）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 30, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302654131');

-- 图书 3: GIS空间分析(第三版）; 来源 Worksheet!4；分类 地理与地球科学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT 'GIS空间分析(第三版）', '刘湘南', 34, 56, (SELECT MIN(`id`) FROM `category` WHERE `name` = '地理与地球科学'), '科学出版社', NULL, NULL, '9787030516435', 3.8, '教材：GIS空间分析(第三版）。来源学院：地理科学学院；课程：GIS空间分析与建模。原始定价：56.0元（Worksheet!4）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 93, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787030516435');

-- 图书 4: GNSS原理及应用（第四版）; 来源 Worksheet!6；分类 地理与地球科学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT 'GNSS原理及应用（第四版）', '李天文等', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '地理与地球科学'), '科学出版社', NULL, NULL, '9787030640031', 3.6, '教材：GNSS原理及应用（第四版）。来源学院：地理科学学院；课程：卫星导航定位技术应用。原始定价：59.0元（Worksheet!6）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 19, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787030640031');

-- 图书 5: JSP程序设计（慕课版 第2版）; 来源 Worksheet!8；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT 'JSP程序设计（慕课版 第2版）', '李丕贤 郝庆华 吕云山', 48, 80, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '人民邮电出版社', NULL, NULL, '9787115590770', 4.3, '教材：JSP程序设计（慕课版 第2版）。来源学院：计算机科学与信息工程学院；课程：Java Web应用开发。原始定价：79.8元（Worksheet!8）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 71, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787115590770');

-- 图书 6: Python程序设计及应用; 来源 Worksheet!9；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT 'Python程序设计及应用', '龚沛曾 杨志强', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '高等教育出版社', NULL, NULL, '9787040567533', 4.6, '教材：Python程序设计及应用。来源学院：计算机科学与信息工程学院；课程：Python语言。原始定价：44.8元（Worksheet!9）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 46, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040567533');

-- 图书 7: Python商业数据分析; 来源 Worksheet!10；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT 'Python商业数据分析', '黄珍', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '兰州大学出版社', NULL, NULL, '9787311067342', 4.3, '教材：Python商业数据分析。来源学院：经济与管理学院；课程：商业数据分析。原始定价：49.0元（Worksheet!10）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 97, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787311067342');

-- 图书 8: 薄膜技术与薄膜材料; 来源 Worksheet!12；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '薄膜技术与薄膜材料', '田民波等', 59, 98, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '清华大学出版社', NULL, NULL, '9787302274834', 4.1, '教材：薄膜技术与薄膜材料。来源学院：物理与电子工程学院；课程：薄膜材料与半导体器件工艺。原始定价：98.0元（Worksheet!12）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 19, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302274834');

-- 图书 9: 编译原理（第5版）; 来源 Worksheet!13；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '编译原理（第5版）', '刘铭  等', 41, 68, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '电子工业出版社', NULL, NULL, '9787121476365', 5, '教材：编译原理（第5版）。来源学院：计算机科学与信息工程学院；课程：编译原理。原始定价：68.0元（Worksheet!13）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 16, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787121476365');

-- 图书 10: 标准西班牙语语法-精解与练习(初级); 来源 Worksheet!15；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '标准西班牙语语法-精解与练习(初级)', '阿拉贡内斯', 33, 55, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787513560986', 3.8, '教材：标准西班牙语语法-精解与练习(初级)。来源学院：西语学院；课程：西班牙语语法1。原始定价：55.0元（Worksheet!15）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 21, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787513560986');

-- 图书 11: 标准西班牙语语法精解与练习（中级）; 来源 Worksheet!16；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '标准西班牙语语法精解与练习（中级）', '阿拉贡内斯等', 36, 60, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787513565592', 4.2, '教材：标准西班牙语语法精解与练习（中级）。来源学院：西语学院；课程：西班牙语语法2。原始定价：60.0元（Worksheet!16）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 64, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787513565592');

-- 图书 12: 材料化学（第三版）; 来源 Worksheet!17；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '材料化学（第三版）', '李奇 陈光巨', 31, 51, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '高等教育出版社', NULL, NULL, '9787040520972', 5, '教材：材料化学（第三版）。来源学院：化学化工学院；课程：材料化学。原始定价：51.0元（Worksheet!17）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 48, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040520972');

-- 图书 13: 材料科学基础; 来源 Worksheet!19；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '材料科学基础', '刘智恩', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '西北工业大学出版社', NULL, NULL, '9787561265253', 3.9, '教材：材料科学基础。来源学院：物理与电子工程学院；课程：材料科学基础。原始定价：49.0元（Worksheet!19）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 69, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787561265253');

-- 图书 14: 财务管理学（第10版·立体化数字教材版）; 来源 Worksheet!20；分类 经济与金融
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '财务管理学（第10版·立体化数字教材版）', '王化成 刘俊彦 廖冠民', 31, 52, (SELECT MIN(`id`) FROM `category` WHERE `name` = '经济与金融'), '中国人民大学出版社', NULL, NULL, '9787300327990', 4, '教材：财务管理学（第10版·立体化数字教材版）。来源学院：经济与管理学院；课程：财务管理。原始定价：52.0元（Worksheet!20）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 31, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300327990');

-- 图书 15: 采购管理与库存控制（第3版）; 来源 Worksheet!21；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '采购管理与库存控制（第3版）', '张浩 主编', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '北京大学出版社', NULL, NULL, '9787301345719', 4, '教材：采购管理与库存控制（第3版）。来源学院：经济与管理学院；课程：采购管理与库存控制。原始定价：59.0元（Worksheet!21）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 55, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787301345719');

-- 图书 16: 产业经济学（第五版）; 来源 Worksheet!22；分类 经济与金融
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '产业经济学（第五版）', '苏东水 苏宗伟', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '经济与金融'), '高等教育出版社', NULL, NULL, '9787040548556', 4.1, '教材：产业经济学（第五版）。来源学院：经济与管理学院；课程：产业经济学。原始定价：59.0元（Worksheet!22）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 72, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040548556');

-- 图书 17: 常微分方程简明教程; 来源 Worksheet!24；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '常微分方程简明教程', '王玉文等', 29, 48, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '科学出版社', NULL, NULL, '9787030289629', 4.4, '教材：常微分方程简明教程。来源学院：数学科学学院；课程：常微分方程。原始定价：48.0元（Worksheet!24）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 95, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787030289629');

-- 图书 18: 成本会计学（第10版·立体化数字教材版）; 来源 Worksheet!36；分类 经济与金融
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '成本会计学（第10版·立体化数字教材版）', '张敏，黎来芳，于富生', 31, 52, (SELECT MIN(`id`) FROM `category` WHERE `name` = '经济与金融'), '中国人民大学出版社', NULL, NULL, '9787300328003', 4.3, '教材：成本会计学（第10版·立体化数字教材版）。来源学院：经济与管理学院；课程：成本会计。原始定价：52.0元（Worksheet!36）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 27, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300328003');

-- 图书 19: 传感器原理及工程应用（第五版）; 来源 Worksheet!39；分类 电子与通信
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '传感器原理及工程应用（第五版）', '郁有文', 29, 48, (SELECT MIN(`id`) FROM `category` WHERE `name` = '电子与通信'), '西安电子科技大学出版社', NULL, NULL, '9787560660967', 3.9, '教材：传感器原理及工程应用（第五版）。来源学院：物理与电子工程学院；课程：传感器技术。原始定价：48.0元（Worksheet!39）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 61, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787560660967');

-- 图书 20: 大气污染控制工程（第四版）; 来源 Worksheet!40；分类 环境与资源
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '大气污染控制工程（第四版）', '郝吉明  马广大  王书肖', 39, 65, (SELECT MIN(`id`) FROM `category` WHERE `name` = '环境与资源'), '高等教育出版社', NULL, NULL, '9787040555806', 3.5, '教材：大气污染控制工程（第四版）。来源学院：地理科学学院；课程：大气污染控制。原始定价：65.0元（Worksheet!40）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 44, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040555806');

-- 图书 21: 大学俄语（东方新版）（4）（学生用书）（配APP）; 来源 Worksheet!41；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '大学俄语（东方新版）（4）（学生用书）（配APP）', '张朝意等', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521326130', 3.7, '教材：大学俄语（东方新版）（4）（学生用书）（配APP）。来源学院：斯拉夫语学院；课程：基础俄语4。原始定价：45.0元（Worksheet!41）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 58, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521326130');

-- 图书 22: 大学俄语（东方新版）（7）（学生用书）（配APP）; 来源 Worksheet!42；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '大学俄语（东方新版）（7）（学生用书）（配APP）', '史铁强等', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521344615', 4.1, '教材：大学俄语（东方新版）（7）（学生用书）（配APP）。来源学院：斯拉夫语学院；课程：高级俄语3。原始定价：45.0元（Worksheet!42）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 79, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521344615');

-- 图书 23: 大学生社会实践方法与应用; 来源 Worksheet!43；分类 社会学与社会保障
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '大学生社会实践方法与应用', '李庚', 29, 48, (SELECT MIN(`id`) FROM `category` WHERE `name` = '社会学与社会保障'), '科学出版社', NULL, NULL, '9787030740663', 4.9, '教材：大学生社会实践方法与应用。来源学院：马克思主义学院；课程：社会实践与调研。原始定价：48.0元（Worksheet!43）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 34, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787030740663');

-- 图书 24: 单片机原理及应用——C51编程+Proteus仿真（第3版）; 来源 Worksheet!45；分类 电子与通信
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '单片机原理及应用——C51编程+Proteus仿真（第3版）', '张毅刚', 37, 62, (SELECT MIN(`id`) FROM `category` WHERE `name` = '电子与通信'), '高等教育出版社', NULL, NULL, '9787040564549', 4.8, '教材：单片机原理及应用——C51编程+Proteus仿真（第3版）。来源学院：物理与电子工程学院；课程：单片机系统设计。原始定价：62.0元（Worksheet!45）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 73, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040564549');

-- 图书 25: 当代中国政府与行政（第四版）（新编21世纪公共管理系列教材）; 来源 Worksheet!47；分类 政治与军事
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '当代中国政府与行政（第四版）（新编21世纪公共管理系列教材）', '魏娜  吴爱明', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '政治与军事'), '中国人民大学出版社', NULL, NULL, '9787300242446', 4.2, '教材：当代中国政府与行政（第四版）（新编21世纪公共管理系列教材）。来源学院：经济与管理学院；课程：当代中国公共行政。原始定价：49.0元（Worksheet!47）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 96, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300242446');

-- 图书 26: 当代中国政府与政治（第二版）; 来源 Worksheet!48；分类 政治与军事
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '当代中国政府与政治（第二版）', '景跃进  陈明明  肖滨', 41, 68, (SELECT MIN(`id`) FROM `category` WHERE `name` = '政治与军事'), '中国人民大学出版社', NULL, NULL, '9787300328478', 4.6, '教材：当代中国政府与政治（第二版）。来源学院：马克思主义学院；课程：当代中国政府与政治。原始定价：68.0元（Worksheet!48）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 41, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300328478');

-- 图书 27: 地方政府与政治（第二版）; 来源 Worksheet!49；分类 政治与军事
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '地方政府与政治（第二版）', '《地方政府与政治》编写组', 26, 44, (SELECT MIN(`id`) FROM `category` WHERE `name` = '政治与军事'), '高等教育出版社', NULL, NULL, '9787040500950', 3.5, '教材：地方政府与政治（第二版）。来源学院：经济与管理学院；课程：地方政府治理。原始定价：43.5元（Worksheet!49）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 44, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040500950');

-- 图书 28: 地理信息系统概论（第四版）; 来源 Worksheet!51；分类 地理与地球科学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '地理信息系统概论（第四版）', '黄杏元 、马劲松编著', 30, 50, (SELECT MIN(`id`) FROM `category` WHERE `name` = '地理与地球科学'), '高等教育出版社', NULL, NULL, '9787040614022', 4, '教材：地理信息系统概论（第四版）。来源学院：地理科学学院；课程：地理信息系统概论。原始定价：49.6元（Worksheet!51）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 84, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040614022');

-- 图书 29: 电动力学（第四版）; 来源 Worksheet!59；分类 物理学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '电动力学（第四版）', '郭硕鸿原著，黄迺本 李志兵 林琼桂修订', 26, 44, (SELECT MIN(`id`) FROM `category` WHERE `name` = '物理学'), '高等教育出版社', NULL, NULL, '9787040581713', 4.4, '教材：电动力学（第四版）。来源学院：物理与电子工程学院；课程：电动力学1。原始定价：43.8元（Worksheet!59）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 32, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040581713');

-- 图书 30: 电化学测量（胡会利）; 来源 Worksheet!64；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '电化学测量（胡会利）', '胡会利', 35, 58, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '化学工业出版社', NULL, NULL, '9787122352194', 4.3, '教材：电化学测量（胡会利）。来源学院：物理与电子工程学院；课程：电化学研究方法。原始定价：58.0元（Worksheet!64）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 58, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787122352194');

-- 图书 31: 东方大学俄语(新版第2版)(3)学生用书; 来源 Worksheet!65；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '东方大学俄语(新版第2版)(3)学生用书', '黄玫，林梅，史铁强，黄颖', 42, 70, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521354744', 4.8, '教材：东方大学俄语(新版第2版)(3)学生用书。来源学院：斯拉夫语学院；课程：基础俄语3。原始定价：70.0元（Worksheet!65）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 73, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521354744');

-- 图书 32: 动物生理学（第3版）; 来源 Worksheet!66；分类 生物与医学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '动物生理学（第3版）', '杨秀平 肖向红 李大鹏', 29, 48, (SELECT MIN(`id`) FROM `category` WHERE `name` = '生物与医学'), '高等教育出版社', NULL, NULL, '9787040428940', 3.8, '教材：动物生理学（第3版）。来源学院：生命科学与技术学院；课程：动物生理学[讲课学时]。原始定价：48.0元（Worksheet!66）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 19, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040428940');

-- 图书 33: 对外汉语教育学引论; 来源 Worksheet!68；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '对外汉语教育学引论', '刘珣', 23, 39, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '北京语言大学出版社', NULL, NULL, '9787561908747', 3.5, '教材：对外汉语教育学引论。来源学院：文学院；课程：对外汉语教学概论。原始定价：39.0元（Worksheet!68）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 90, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787561908747');

-- 图书 34: 多媒体画面艺术设计(第2版); 来源 Worksheet!69；分类 艺术与音乐
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '多媒体画面艺术设计(第2版)', '游泽清', 23, 39, (SELECT MIN(`id`) FROM `category` WHERE `name` = '艺术与音乐'), '清华大学出版社', NULL, NULL, '9787302332817', 4.3, '教材：多媒体画面艺术设计(第2版)。来源学院：教育科学学院；课程：多媒体艺术设计基础。原始定价：39.0元（Worksheet!69）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 92, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302332817');

-- 图书 35: 俄罗斯文学简史; 来源 Worksheet!70；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '俄罗斯文学简史', '任光宣', 47, 78, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '北京大学出版社', NULL, NULL, '9787301109045', 4.9, '教材：俄罗斯文学简史。来源学院：斯拉夫语学院；课程：俄罗斯文学史。原始定价：78.0元（Worksheet!70）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 33, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787301109045');

-- 图书 36: 俄语经贸合同翻译教程; 来源 Worksheet!71；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '俄语经贸合同翻译教程', '孙淑芳 刘玉宝主编；孙淑芳编', 24, 40, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787513530613', 4.3, '教材：俄语经贸合同翻译教程。来源学院：斯拉夫语学院；课程：合同法。原始定价：39.8元（Worksheet!71）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 76, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787513530613');

-- 图书 37: 俄语视听说基础教程（1）; 来源 Worksheet!72；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '俄语视听说基础教程（1）', '黄东晶', 23, 39, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521318609', 4.9, '教材：俄语视听说基础教程（1）。来源学院：斯拉夫语学院；课程：俄语视听说1。原始定价：39.0元（Worksheet!72）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 91, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521318609');

-- 图书 38: 俄语视听说基础教程（2）; 来源 Worksheet!73；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '俄语视听说基础教程（2）', '黄东晶', 23, 39, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521327311', 4.3, '教材：俄语视听说基础教程（2）。来源学院：斯拉夫语学院；课程：俄语视听说2。原始定价：39.0元（Worksheet!73）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 59, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521327311');

-- 图书 39: 俄语专业本科生教材：俄语写作教程（2）学生用书; 来源 Worksheet!74；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '俄语专业本科生教材：俄语写作教程（2）学生用书', '季元龙', 14, 23, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '上海外语教育出版社', NULL, NULL, '9787544620208', 3.8, '教材：俄语专业本科生教材：俄语写作教程（2）学生用书。来源学院：斯拉夫语学院；课程：俄语写作。原始定价：23.0元（Worksheet!74）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 44, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787544620208');

-- 图书 40: 俄语专业阅读教程1; 来源 Worksheet!75；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '俄语专业阅读教程1', '叶丽娜 金铁锋', 17, 28, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '高等教育出版社', NULL, NULL, '9787040176780', 4.7, '教材：俄语专业阅读教程1。来源学院：斯拉夫语学院；课程：俄语阅读1。原始定价：28.0元（Worksheet!75）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 74, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040176780');

-- 图书 41: 俄语专业阅读教程2; 来源 Worksheet!76；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '俄语专业阅读教程2', '刘永红 张晶', 16, 27, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '高等教育出版社', NULL, NULL, '9787040185249', 4.5, '教材：俄语专业阅读教程2。来源学院：斯拉夫语学院；课程：俄语阅读2。原始定价：27.0元（Worksheet!76）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 44, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040185249');

-- 图书 42: 儿童文学教程（第5版）; 来源 Worksheet!77；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '儿童文学教程（第5版）', '方卫平  王昆建', 25, 42, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '高等教育出版社', NULL, NULL, '9787040629651', 4.2, '教材：儿童文学教程（第5版）。来源学院：教育科学学院；课程：儿童文学。原始定价：42.0元（Worksheet!77）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 40, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040629651');

-- 图书 43: 法语综合教程3; 来源 Worksheet!78；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '法语综合教程3', '曹德明', 41, 68, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '上海外语教育出版社', NULL, NULL, '9787544667272', 3.6, '教材：法语综合教程3。来源学院：西语学院；课程：中级法语1。原始定价：68.0元（Worksheet!78）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 51, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787544667272');

-- 图书 44: 分析化学（第5版）（上册）; 来源 Worksheet!80；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '分析化学（第5版）（上册）', '华中师范大学等 编', 31, 52, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '高等教育出版社', NULL, NULL, '9787040629859', 3.6, '教材：分析化学（第5版）（上册）。来源学院：化学化工学院；课程：分析化学（化学、材料、行知）。原始定价：52.0元（Worksheet!80）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 79, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040629859');

-- 图书 45: 分析化学（第5版）（下册）; 来源 Worksheet!84；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '分析化学（第5版）（下册）', '华中师范大学等编', 34, 56, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '高等教育出版社', NULL, NULL, '9787040627237', 4.8, '教材：分析化学（第5版）（下册）。来源学院：化学化工学院；课程：分析化学（化学、材料、行知）。原始定价：56.0元（Worksheet!84）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 38, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040627237');

-- 图书 46: 分析化学实验(第5版); 来源 Worksheet!88；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '分析化学实验(第5版)', '华中师范大学等', 17, 29, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '高等教育出版社', NULL, NULL, '9787040626087', 4.4, '教材：分析化学实验(第5版)。来源学院：化学化工学院；课程：分析化学实验。原始定价：29.0元（Worksheet!88）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 99, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040626087');

-- 图书 47: 分子生物学实验指导（第4版）; 来源 Worksheet!92；分类 生物与医学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '分子生物学实验指导（第4版）', '魏群', 17, 28, (SELECT MIN(`id`) FROM `category` WHERE `name` = '生物与医学'), '高等教育出版社', NULL, NULL, '9787040556254', 5, '教材：分子生物学实验指导（第4版）。来源学院：生命科学与技术学院；课程：分子生物学[实验学时]。原始定价：28.0元（Worksheet!92）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 82, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040556254');

-- 图书 48: 概率论与数理统计 第六版; 来源 Worksheet!95；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '概率论与数理统计 第六版', '浙江大学  盛骤 谢式千  潘承毅 编  黄炜  张立新  庞天晓  崔逸凡   修订', 36, 60, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '高等教育出版社', NULL, NULL, '9787040666892', 4.4, '教材：概率论与数理统计 第六版。来源学院：计算机科学与信息工程学院；课程：概率与数理统计。原始定价：59.8元（Worksheet!95）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 59, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040666892');

-- 图书 49: 概率论与数理统计（第三版）; 来源 Worksheet!97；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '概率论与数理统计（第三版）', '姚孟臣', 23, 38, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '中国人民大学出版社', NULL, NULL, '9787300296500', 3.5, '教材：概率论与数理统计（第三版）。来源学院：经济与管理学院；课程：概率论与数理统计。原始定价：38.0元（Worksheet!97）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 41, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300296500');

-- 图书 50: 概率论与数理统计（第五版）; 来源 Worksheet!100；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '概率论与数理统计（第五版）', '浙江大学 盛骤、谢式千、潘承毅', 31, 51, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '高等教育出版社', NULL, NULL, '9787040516609', 4.2, '教材：概率论与数理统计（第五版）。来源学院：物理与电子工程学院；课程：概率论A。原始定价：51.4元（Worksheet!100）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 92, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040516609');

-- 图书 51: 高等数学（第3册）（第3版）; 来源 Worksheet!102；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '高等数学（第3册）（第3版）', '四川大学数学学院高等数学教研室', 12, 21, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '高等教育出版社', NULL, NULL, '9787040292312', 4.5, '教材：高等数学（第3册）（第3版）。来源学院：物理与电子工程学院；课程：线性代数A。原始定价：20.8元（Worksheet!102）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 20, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040292312');

-- 图书 52: 高分子化学; 来源 Worksheet!105；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '高分子化学', '潘祖仁', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '化学工业出版社', NULL, NULL, '9787122465498', 4.1, '教材：高分子化学。来源学院：化学化工学院；课程：高分子化学（2025材料）。原始定价：45.0元（Worksheet!105）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 38, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787122465498');

-- 图书 53: 高级英语（第四版）1; 来源 Worksheet!107；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '高级英语（第四版）1', '张汉熙等', 36, 60, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521335569', 3.9, '教材：高级英语（第四版）1。来源学院：西语学院；课程：高级英语阅读2。原始定价：59.9元（Worksheet!107）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 50, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521335569');

-- 图书 54: 高级英语写作教程; 来源 Worksheet!117；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '高级英语写作教程', '冀成会', 26, 43, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521317541', 5, '教材：高级英语写作教程。来源学院：西语学院；课程：英语写作3。原始定价：42.9元（Worksheet!117）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 57, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521317541');

-- 图书 55: 高中思想政治课程标准与教材分析; 来源 Worksheet!126；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '高中思想政治课程标准与教材分析', '胡田庚，高鑫', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '北京大学出版社', NULL, NULL, '9787301324943', 4.6, '教材：高中思想政治课程标准与教材分析。来源学院：马克思主义学院；课程：思想政治学科课程与教材研究。原始定价：49.0元（Worksheet!126）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 85, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787301324943');

-- 图书 56: 工程数学  线性代数  第七版; 来源 Worksheet!129；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '工程数学  线性代数  第七版', '同济大学数学科学学院', 16, 27, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '高等教育出版社', NULL, NULL, '9787040592931', 4, '教材：工程数学  线性代数  第七版。来源学院：化学化工学院；课程：线性代数。原始定价：26.8元（Worksheet!129）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 75, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040592931');

-- 图书 57: 工商导论（第二版）; 来源 Worksheet!135；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '工商导论（第二版）', '陈准民', 17, 28, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '高等教育出版社', NULL, NULL, '9787040247954', 3.5, '教材：工商导论（第二版）。来源学院：西语学院；课程：商学导论。原始定价：28.0元（Worksheet!135）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 95, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040247954');

-- 图书 58: 工作分析与评价（第6版）; 来源 Worksheet!136；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '工作分析与评价（第6版）', '萧鸣政', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '中国人民大学出版社', NULL, NULL, '9787300312484', 4.9, '教材：工作分析与评价（第6版）。来源学院：经济与管理学院；课程：人力资源规划与工作分析。原始定价：49.0元（Worksheet!136）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 47, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300312484');

-- 图书 59: 公共财政概论（第二版）; 来源 Worksheet!138；分类 经济与金融
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '公共财政概论（第二版）', '《公共财政概论》编写组', 32, 53, (SELECT MIN(`id`) FROM `category` WHERE `name` = '经济与金融'), '高等教育出版社', NULL, NULL, '9787040616255', 4.2, '教材：公共财政概论（第二版）。来源学院：经济与管理学院；课程：公共经济学。原始定价：53.0元（Worksheet!138）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 45, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040616255');

-- 图书 60: 公共危机管理概论（第二版）; 来源 Worksheet!139；分类 政治与军事
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '公共危机管理概论（第二版）', '王宏伟', 29, 48, (SELECT MIN(`id`) FROM `category` WHERE `name` = '政治与军事'), '中国人民大学出版社', NULL, NULL, '9787300291666', 4.2, '教材：公共危机管理概论（第二版）。来源学院：经济与管理学院；课程：危机管理。原始定价：48.0元（Worksheet!139）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 40, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300291666');

-- 图书 61: 公共政策导论（第五版）（数字教材版）（新编21世纪公共管理系列教材；全国优秀教材二等奖；北京高等教育精品教材）; 来源 Worksheet!140；分类 政治与军事
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '公共政策导论（第五版）（数字教材版）（新编21世纪公共管理系列教材；全国优秀教材二等奖；北京高等教育精品教材）', '谢明', 31, 52, (SELECT MIN(`id`) FROM `category` WHERE `name` = '政治与军事'), '中国人民大学出版社', NULL, NULL, '9787300284019', 4.4, '教材：公共政策导论（第五版）（数字教材版）（新编21世纪公共管理系列教材；全国优秀教材二等奖；北京高等教育精品教材）。来源学院：经济与管理学院；课程：公共政策学。原始定价：52.0元（Worksheet!140）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 78, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300284019');

-- 图书 62: 公司战略：一种以资源为基础的方法（第二版）; 来源 Worksheet!141；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '公司战略：一种以资源为基础的方法（第二版）', '（美）科利斯', 23, 38, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '东北财经大学出版社', NULL, NULL, '9787565402081', 3.5, '教材：公司战略：一种以资源为基础的方法（第二版）。来源学院：西语学院；课程：公司战略与风险管理。原始定价：38.0元（Worksheet!141）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 51, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787565402081');

-- 图书 63: 古代汉语（校订重排本）第二册; 来源 Worksheet!142；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '古代汉语（校订重排本）第二册', '王力', 14, 23, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '中华书局', NULL, NULL, '9787101132441', 4.2, '教材：古代汉语（校订重排本）第二册。来源学院：文学院；课程：古代汉语1。原始定价：23.0元（Worksheet!142）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 31, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787101132441');

-- 图书 64: 古代汉语（校订重排本）第三册; 来源 Worksheet!150；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '古代汉语（校订重排本）第三册', '王力', 19, 32, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '中华书局', NULL, NULL, '9787101132458', 4, '教材：古代汉语（校订重排本）第三册。来源学院：文学院；课程：古代汉语2。原始定价：32.0元（Worksheet!150）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 29, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787101132458');

-- 图书 65: 古代汉语（校订重排本）第四册; 来源 Worksheet!158；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '古代汉语（校订重排本）第四册', '王力', 20, 33, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '中华书局', NULL, NULL, '9787101132465', 5, '教材：古代汉语（校订重排本）第四册。来源学院：文学院；课程：古代汉语2。原始定价：33.0元（Worksheet!158）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 51, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787101132465');

-- 图书 66: 古代汉语（校订重排本）第一册; 来源 Worksheet!166；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '古代汉语（校订重排本）第一册', '王力', 13, 22, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '中华书局', NULL, NULL, '9787101132434', 4.1, '教材：古代汉语（校订重排本）第一册。来源学院：文学院；课程：古代汉语1。原始定价：22.0元（Worksheet!166）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 33, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787101132434');

-- 图书 67: 固体物理学教程; 来源 Worksheet!174；分类 物理学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '固体物理学教程', '胡建民 周胜 牛丽', 25, 42, (SELECT MIN(`id`) FROM `category` WHERE `name` = '物理学'), '高等教育出版社', NULL, NULL, '9787040577754', 4.3, '教材：固体物理学教程。来源学院：物理与电子工程学院；课程：固体物理学1。原始定价：41.8元（Worksheet!174）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 36, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040577754');

-- 图书 68: 管理信息系统（第7版）; 来源 Worksheet!179；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '管理信息系统（第7版）', '薛华成 主编，张成洪、魏忠、胥正川 参编', 41, 69, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '清华大学出版社', NULL, NULL, '9787302551140', 4.3, '教材：管理信息系统（第7版）。来源学院：教育科学学院；课程：教育管理信息系统设计与开发。原始定价：69.0元（Worksheet!179）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 81, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302551140');

-- 图书 69: 管理信息系统（第七版）; 来源 Worksheet!180；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '管理信息系统（第七版）', '黄梯云 李一军', 30, 50, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '高等教育出版社', NULL, NULL, '9787040522792', 3.6, '教材：管理信息系统（第七版）。来源学院：经济与管理学院；课程：管理信息系统。原始定价：49.9元（Worksheet!180）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 59, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040522792');

-- 图书 70: 国际金融（英文版）（第三版）; 来源 Worksheet!181；分类 经济与金融
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '国际金融（英文版）（第三版）', '刘园', 29, 48, (SELECT MIN(`id`) FROM `category` WHERE `name` = '经济与金融'), '对外经济贸易大学出版社', NULL, NULL, '9787566322319', 4.1, '教材：国际金融（英文版）（第三版）。来源学院：西语学院；课程：国际收支。原始定价：48.0元（Worksheet!181）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 16, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787566322319');

-- 图书 71: 国际金融学（第五版）; 来源 Worksheet!182；分类 经济与金融
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '国际金融学（第五版）', '杨长江 姜波克 主编', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '经济与金融'), '高等教育出版社', NULL, NULL, '9787040515398', 4.1, '教材：国际金融学（第五版）。来源学院：经济与管理学院；课程：国际金融。原始定价：45.0元（Worksheet!182）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 54, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040515398');

-- 图书 72: 国际经济学教程（第四版）; 来源 Worksheet!183；分类 经济与金融
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '国际经济学教程（第四版）', '黄卫平 彭刚', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '经济与金融'), '中国人民大学出版社', NULL, NULL, '9787300309545', 4.9, '教材：国际经济学教程（第四版）。来源学院：经济与管理学院；课程：国际经济学。原始定价：49.0元（Worksheet!183）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 15, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300309545');

-- 图书 73: 国际商法（第三版）; 来源 Worksheet!184；分类 法律
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '国际商法（第三版）', '李秀芳', 31, 52, (SELECT MIN(`id`) FROM `category` WHERE `name` = '法律'), '中国人民大学出版社', NULL, NULL, '9787300324456', 4.5, '教材：国际商法（第三版）。来源学院：经济与管理学院；课程：国际商法。原始定价：52.0元（Worksheet!184）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 45, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300324456');

-- 图书 74: 国际政治学; 来源 Worksheet!187；分类 政治与军事
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '国际政治学', '《国际政治学》编写组', 19, 32, (SELECT MIN(`id`) FROM `category` WHERE `name` = '政治与军事'), '高等教育出版社', NULL, NULL, '9787040507287', 4.5, '教材：国际政治学。来源学院：马克思主义学院；课程：国际政治学。原始定价：31.9元（Worksheet!187）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 21, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040507287');

-- 图书 75: 汉西翻译教程; 来源 Worksheet!191；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '汉西翻译教程', '于漫，张鹏，童亚星等', 36, 60, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521338171', 4.5, '教材：汉西翻译教程。来源学院：西语学院；课程：西班牙语笔译2。原始定价：60.0元（Worksheet!191）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 21, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521338171');

-- 图书 76: 汉西翻译教程; 来源 Worksheet!192；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '汉西翻译教程', '李建忠，张珂', 33, 55, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521329858', 4, '教材：汉西翻译教程。来源学院：西语学院；课程：西班牙语笔译1。原始定价：55.0元（Worksheet!192）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 43, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521329858');

-- 图书 77: 互联网经济学; 来源 Worksheet!193；分类 经济与金融
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '互联网经济学', '姚林青、程静薇、虞海侠', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '经济与金融'), '清华大学出版社', NULL, NULL, '9787302588863', 4.2, '教材：互联网经济学。来源学院：经济与管理学院；课程：互联网经济学。原始定价：49.0元（Worksheet!193）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 94, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302588863');

-- 图书 78: 化工基础（第4版）上册; 来源 Worksheet!196；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '化工基础（第4版）上册', '福建师范大学 上海师范大学', 17, 28, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '高等教育出版社', NULL, NULL, '9787040387438', 5, '教材：化工基础（第4版）上册。来源学院：化学化工学院；课程：化工基础及实验。原始定价：27.7元（Worksheet!196）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 33, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040387438');

-- 图书 79: 化工基础（第4版）下册; 来源 Worksheet!199；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '化工基础（第4版）下册', '福建师范大学 上海师范大学', 15, 26, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '高等教育出版社', NULL, NULL, '9787040398885', 4.9, '教材：化工基础（第4版）下册。来源学院：化学化工学院；课程：化工基础及实验。原始定价：25.7元（Worksheet!199）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 46, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040398885');

-- 图书 80: 环境化学（第三版）; 来源 Worksheet!202；分类 环境与资源
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '环境化学（第三版）', '孙红文 戴树桂  主编', 33, 55, (SELECT MIN(`id`) FROM `category` WHERE `name` = '环境与资源'), '高等教育出版社', NULL, NULL, '9787040638134', 4.2, '教材：环境化学（第三版）。来源学院：地理科学学院；课程：环境化学。原始定价：55.0元（Worksheet!202）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 86, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040638134');

-- 图书 81: 环境检测实训教程; 来源 Worksheet!203；分类 环境与资源
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '环境检测实训教程', '崔玉波', 35, 58, (SELECT MIN(`id`) FROM `category` WHERE `name` = '环境与资源'), '化学工业出版社', NULL, NULL, '9787122296528', 4.4, '教材：环境检测实训教程。来源学院：生命科学与技术学院；课程：环境检测技术。原始定价：58.0元（Worksheet!203）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 49, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787122296528');

-- 图书 82: 环境科学概论; 来源 Worksheet!204；分类 环境与资源
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '环境科学概论', '朱鲁生', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '环境与资源'), '中国农业出版社', NULL, NULL, '9787109214781', 3.7, '教材：环境科学概论。来源学院：地理科学学院；课程：环境科学概论。原始定价：45.0元（Worksheet!204）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 78, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787109214781');

-- 图书 83: 环境微生物学(第二版); 来源 Worksheet!205；分类 环境与资源
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '环境微生物学(第二版)', '王家玲', 25, 42, (SELECT MIN(`id`) FROM `category` WHERE `name` = '环境与资源'), '高等教育出版社', NULL, NULL, '9787040130041', 5, '教材：环境微生物学(第二版)。来源学院：地理科学学院；课程：环境微生物学。原始定价：42.3元（Worksheet!205）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 28, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040130041');

-- 图书 84: 环境微生物学（第二版）; 来源 Worksheet!206；分类 环境与资源
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '环境微生物学（第二版）', '陈兰洲 主编；刘慧，谢冰 副主编', 41, 69, (SELECT MIN(`id`) FROM `category` WHERE `name` = '环境与资源'), '武汉大学出版社', NULL, NULL, '9787307255029', 4.9, '教材：环境微生物学（第二版）。来源学院：地理科学学院；课程：环境微生物学。原始定价：69.0元（Worksheet!206）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 80, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787307255029');

-- 图书 85: 环境微生物学实验; 来源 Worksheet!207；分类 环境与资源
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '环境微生物学实验', '丁林贤,盛贻林,陈建荣', 23, 39, (SELECT MIN(`id`) FROM `category` WHERE `name` = '环境与资源'), '科学出版社', NULL, NULL, '9787030499646', 3.7, '教材：环境微生物学实验。来源学院：地理科学学院；课程：环境微生物学。原始定价：39.0元（Worksheet!207）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 62, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787030499646');

-- 图书 86: 环境影响评价（第三版）; 来源 Worksheet!208；分类 环境与资源
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '环境影响评价（第三版）', '李淑芹', 33, 55, (SELECT MIN(`id`) FROM `category` WHERE `name` = '环境与资源'), '化学工业出版社', NULL, NULL, '9787122395672', 4.4, '教材：环境影响评价（第三版）。来源学院：地理科学学院；课程：环境影响评价。原始定价：54.9元（Worksheet!208）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 44, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787122395672');

-- 图书 87: 环境噪声控制工程（第2版）（换封面）; 来源 Worksheet!209；分类 环境与资源
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '环境噪声控制工程（第2版）（换封面）', '毛东兴 洪宗辉', 19, 31, (SELECT MIN(`id`) FROM `category` WHERE `name` = '环境与资源'), '高等教育出版社', NULL, NULL, '9787040284652', 4.5, '教材：环境噪声控制工程（第2版）（换封面）。来源学院：地理科学学院；课程：噪声污染控制。原始定价：31.0元（Worksheet!209）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 60, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040284652');

-- 图书 88: 会计大数据基础; 来源 Worksheet!210；分类 经济与金融
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '会计大数据基础', '李辉', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '经济与金融'), '苏州大学出版社', NULL, NULL, '9787567236929', 3.9, '教材：会计大数据基础。来源学院：经济与管理学院；课程：会计大数据基础与分析。原始定价：45.0元（Worksheet!210）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 86, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787567236929');

-- 图书 89: 基础会计学（第三版）; 来源 Worksheet!211；分类 经济与金融
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '基础会计学（第三版）', '张劲松,谭旭红', 23, 38, (SELECT MIN(`id`) FROM `category` WHERE `name` = '经济与金融'), '科学出版社', NULL, NULL, '9787030561237', 3.6, '教材：基础会计学（第三版）。来源学院：经济与管理学院；课程：会计学基础。原始定价：38.0元（Worksheet!211）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 99, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787030561237');

-- 图书 90: 基础生态学(第4版); 来源 Worksheet!216；分类 环境与资源
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '基础生态学(第4版)', '牛翠娟 娄安如 孙儒泳 李庆芬', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '环境与资源'), '高等教育出版社', NULL, NULL, '9787040582574', 4.4, '教材：基础生态学(第4版)。来源学院：生命科学与技术学院；课程：普通生态学。原始定价：59.0元（Worksheet!216）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 54, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040582574');

-- 图书 91: 计算机操作系统（慕课版 第2版）; 来源 Worksheet!217；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '计算机操作系统（慕课版 第2版）', '汤小丹 王红玲 姜华 汤子瀛', 42, 70, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '人民邮电出版社', NULL, NULL, '9787115686572', 4.3, '教材：计算机操作系统（慕课版 第2版）。来源学院：计算机科学与信息工程学院；课程：操作系统。原始定价：69.8元（Worksheet!217）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 34, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787115686572');

-- 图书 92: 计算机操作系统教程（第5版）; 来源 Worksheet!219；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '计算机操作系统教程（第5版）', '张尧学、任炬、卢军', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '清华大学出版社', NULL, NULL, '9787302608912', 3.5, '教材：计算机操作系统教程（第5版）。来源学院：物理与电子工程学院；课程：操作系统。原始定价：59.0元（Worksheet!219）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 85, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302608912');

-- 图书 93: 计算机操作系统实验指导; 来源 Worksheet!220；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '计算机操作系统实验指导', '王红玲', 25, 42, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '人民邮电出版社', NULL, NULL, '9787115580641', 4.9, '教材：计算机操作系统实验指导。来源学院：计算机科学与信息工程学院；课程：操作系统。原始定价：42.0元（Worksheet!220）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 19, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787115580641');

-- 图书 94: 计算机辅助教学理论与实践; 来源 Worksheet!221；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '计算机辅助教学理论与实践', '李晓东 韩玲玲 袁晓蕾', 22, 37, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '高等教育出版社', NULL, NULL, '9787040464917', 5, '教材：计算机辅助教学理论与实践。来源学院：教育科学学院；课程：数字教学资源设计与开发。原始定价：36.5元（Worksheet!221）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 28, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040464917');

-- 图书 95: 计算机算法设计与分析（第6版）; 来源 Worksheet!222；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '计算机算法设计与分析（第6版）', '王晓东', 47, 79, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '电子工业出版社', NULL, NULL, '9787121508264', 3.9, '教材：计算机算法设计与分析（第6版）。来源学院：计算机科学与信息工程学院；课程：算法设计与分析。原始定价：79.0元（Worksheet!222）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 87, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787121508264');

-- 图书 96: 计算机图形学基础教程（Visual C++版）（第3版）; 来源 Worksheet!223；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '计算机图形学基础教程（Visual C++版）（第3版）', '孔令德', 39, 65, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '清华大学出版社', NULL, NULL, '9787302663065', 4.1, '教材：计算机图形学基础教程（Visual C++版）（第3版）。来源学院：计算机科学与信息工程学院；课程：计算机图形学。原始定价：64.5元（Worksheet!223）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 100, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302663065');

-- 图书 97: 计算机网络（第9版）; 来源 Worksheet!224；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '计算机网络（第9版）', '谢希仁，谢钧，邢长友', 42, 70, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '电子工业出版社', NULL, NULL, '9787121527852', 4.4, '教材：计算机网络（第9版）。来源学院：计算机科学与信息工程学院；课程：计算机网络。原始定价：69.8元（Worksheet!224）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 26, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787121527852');

-- 图书 98: 计算机组成原理（第3版）; 来源 Worksheet!225；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '计算机组成原理（第3版）', '唐朔飞', 30, 50, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '高等教育出版社', NULL, NULL, '9787040545180', 4.9, '教材：计算机组成原理（第3版）。来源学院：计算机科学与信息工程学院；课程：计算机组成原理。原始定价：50.0元（Worksheet!225）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 86, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040545180');

-- 图书 99: 教师职业道德 （第2版）; 来源 Worksheet!226；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '教师职业道德 （第2版）', '檀传宝', 24, 40, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '北京师范大学出版社', NULL, NULL, '9787303287567', 5, '教材：教师职业道德 （第2版）。来源学院：教育科学学院；课程：教师职业道德。原始定价：40.0元（Worksheet!226）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 48, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787303287567');

-- 图书 100: 教育心理学; 来源 Worksheet!227；分类 心理学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '教育心理学', '莫雷', 29, 48, (SELECT MIN(`id`) FROM `category` WHERE `name` = '心理学'), '教育科学出版社', NULL, NULL, '9787519136185', 3.6, '教材：教育心理学。来源学院：教育科学学院；课程：教育心理学。原始定价：48.0元（Worksheet!227）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 65, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787519136185');

-- 图书 101: 教育信息处理理论基础与应用; 来源 Worksheet!228；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '教育信息处理理论基础与应用', '李晓东、韩玲玲、刘明慧', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '清华大学出版社', NULL, NULL, '9787302571797', 5, '教材：教育信息处理理论基础与应用。来源学院：教育科学学院；课程：教育大数据技术。原始定价：45.0元（Worksheet!228）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 29, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302571797');

-- 图书 102: 结构化学（第2版）; 来源 Worksheet!229；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '结构化学（第2版）', '王荣顺', 18, 30, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '高等教育出版社', NULL, NULL, '9787040451832', 4.2, '教材：结构化学（第2版）。来源学院：化学化工学院；课程：结构化学。原始定价：29.7元（Worksheet!229）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 72, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040451832');

-- 图书 103: 金融学（第七版）; 来源 Worksheet!233；分类 经济与金融
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '金融学（第七版）', '曹龙骐主编； 徐晓光 郭茂佳 杨文 陈莹 陈红泉副主编', 41, 68, (SELECT MIN(`id`) FROM `category` WHERE `name` = '经济与金融'), '高等教育出版社', NULL, NULL, '9787040601343', 3.7, '教材：金融学（第七版）。来源学院：经济与管理学院；课程：金融学。原始定价：68.0元（Worksheet!233）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 36, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040601343');

-- 图书 104: 进化生物学（第4版）; 来源 Worksheet!237；分类 生物与医学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '进化生物学（第4版）', '沈银柱 黄占景 葛荣朝', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '生物与医学'), '高等教育出版社', NULL, NULL, '9787040488890', 4, '教材：进化生物学（第4版）。来源学院：生命科学与技术学院；课程：进化生物学。原始定价：45.0元（Worksheet!237）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 14, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040488890');

-- 图书 105: 近世代数（第三版）; 来源 Worksheet!238；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '近世代数（第三版）', '韩士安,林磊,杜荣', 31, 52, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '科学出版社', NULL, NULL, '9787030753120', 5, '教材：近世代数（第三版）。来源学院：数学科学学院；课程：近世代数。原始定价：52.0元（Worksheet!238）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 52, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787030753120');

-- 图书 106: 经济法学（第三版）; 来源 Worksheet!250；分类 法律
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '经济法学（第三版）', '《经济法学》编写组', 31, 52, (SELECT MIN(`id`) FROM `category` WHERE `name` = '法律'), '高等教育出版社', NULL, NULL, '9787040566055', 4.7, '教材：经济法学（第三版）。来源学院：经济与管理学院；课程：经济法。原始定价：52.0元（Worksheet!250）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 13, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040566055');

-- 图书 107: 科学社会主义概论（第二版）; 来源 Worksheet!252；分类 政治与军事
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '科学社会主义概论（第二版）', '编写组', 21, 35, (SELECT MIN(`id`) FROM `category` WHERE `name` = '政治与军事'), '人民出版社', NULL, NULL, '9787010223032', 4.8, '教材：科学社会主义概论（第二版）。来源学院：马克思主义学院；课程：科学社会主义。原始定价：35.0元（Worksheet!252）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 18, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787010223032');

-- 图书 108: 科学研究方法与论文写作（修订版）; 来源 Worksheet!256；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '科学研究方法与论文写作（修订版）', '毕润成', 36, 60, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '科学出版社', NULL, NULL, '9787030206060', 4.7, '教材：科学研究方法与论文写作（修订版）。来源学院：斯拉夫语学院；课程：学术写作与研究方法。原始定价：59.8元（Worksheet!256）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 11, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787030206060');

-- 图书 109: 跨境电商数据分析与应用; 来源 Worksheet!257；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '跨境电商数据分析与应用', '莫川川', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '电子工业出版社', NULL, NULL, '9787121477454', 4.3, '教材：跨境电商数据分析与应用。来源学院：经济与管理学院；课程：跨境数据采集与分析。原始定价：59.0元（Worksheet!257）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 80, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787121477454');

-- 图书 110: 跨文化交际（第2版）; 来源 Worksheet!258；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '跨文化交际（第2版）', '常俊跃,吕春媚,赵永青', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '北京大学出版社', NULL, NULL, '9787301326015', 4.6, '教材：跨文化交际（第2版）。来源学院：西语学院；课程：跨文化交际。原始定价：49.0元（Worksheet!258）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 72, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787301326015');

-- 图书 111: 跨文化交际概论; 来源 Worksheet!260；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '跨文化交际概论', '吴为善', 35, 58, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '商务印书馆', NULL, NULL, '9787100059244', 4.8, '教材：跨文化交际概论。来源学院：文学院；课程：跨文化交际概论。原始定价：58.0元（Worksheet!260）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 39, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787100059244');

-- 图书 112: 劳动关系学; 来源 Worksheet!262；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '劳动关系学', '王珍', 33, 56, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '西安交通大学出版社', NULL, NULL, '9787569328790', 4.8, '教材：劳动关系学。来源学院：经济与管理学院；课程：劳动关系学。原始定价：55.8元（Worksheet!262）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 17, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787569328790');

-- 图书 113: 劳动经济学（第6版）; 来源 Worksheet!263；分类 经济与金融
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '劳动经济学（第6版）', '杨河清', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '经济与金融'), '中国人民大学出版社', NULL, NULL, '9787300327952', 3.7, '教材：劳动经济学（第6版）。来源学院：经济与管理学院；课程：劳动经济学。原始定价：49.0元（Worksheet!263）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 88, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300327952');

-- 图书 114: 冷链物流管理 第2版; 来源 Worksheet!264；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '冷链物流管理 第2版', '汪利虹  冷凯君', 36, 60, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '机械工业出版社', NULL, NULL, '9787111738633', 3.7, '教材：冷链物流管理 第2版。来源学院：经济与管理学院；课程：冷链物流。原始定价：59.8元（Worksheet!264）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 53, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787111738633');

-- 图书 115: 理论力学教程（第五版）; 来源 Worksheet!266；分类 物理学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '理论力学教程（第五版）', '周衍柏', 24, 40, (SELECT MIN(`id`) FROM `category` WHERE `name` = '物理学'), '高等教育出版社', NULL, NULL, '9787040597400', 3.5, '教材：理论力学教程（第五版）。来源学院：物理与电子工程学院；课程：理论力学。原始定价：39.6元（Worksheet!266）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 59, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040597400');

-- 图书 116: 量子力学教程（第三版）; 来源 Worksheet!273；分类 物理学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '量子力学教程（第三版）', '周世勋 陈灏 原著，肖江 修订', 20, 34, (SELECT MIN(`id`) FROM `category` WHERE `name` = '物理学'), '高等教育出版社', NULL, NULL, '9787040580679', 4.1, '教材：量子力学教程（第三版）。来源学院：物理与电子工程学院；课程：量子力学1。原始定价：33.8元（Worksheet!273）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 45, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040580679');

-- 图书 117: 伦理学（第二版）; 来源 Worksheet!279；分类 哲学与伦理
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '伦理学（第二版）', '《伦理学》编写组', 23, 38, (SELECT MIN(`id`) FROM `category` WHERE `name` = '哲学与伦理'), '高等教育出版社', NULL, NULL, '9787040561562', 4.4, '教材：伦理学（第二版）。来源学院：马克思主义学院；课程：伦理学。原始定价：37.6元（Worksheet!279）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 86, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040561562');

-- 图书 118: 伦理学原理（第四版）; 来源 Worksheet!283；分类 哲学与伦理
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '伦理学原理（第四版）', '王海明 著', 58, 96, (SELECT MIN(`id`) FROM `category` WHERE `name` = '哲学与伦理'), '北京大学出版社', NULL, NULL, '9787301345238', 4.4, '教材：伦理学原理（第四版）。来源学院：经济与管理学院；课程：行政伦理学。原始定价：96.0元（Worksheet!283）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 92, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787301345238');

-- 图书 119: 马克思主义发展史（第二版）; 来源 Worksheet!284；分类 政治与军事
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '马克思主义发展史（第二版）', '《马克思主义发展史》编写组', 34, 56, (SELECT MIN(`id`) FROM `category` WHERE `name` = '政治与军事'), '高等教育出版社', NULL, NULL, '9787040554182', 4.7, '教材：马克思主义发展史（第二版）。来源学院：马克思主义学院；课程：马克思主义发展史。原始定价：56.0元（Worksheet!284）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 96, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040554182');

-- 图书 120: 马克思主义基本原理（2023年版）; 来源 Worksheet!285；分类 政治与军事
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '马克思主义基本原理（2023年版）', '本书编写组', 14, 23, (SELECT MIN(`id`) FROM `category` WHERE `name` = '政治与军事'), '高等教育出版社', NULL, NULL, '9787040599008', 4.1, '教材：马克思主义基本原理（2023年版）。来源学院：地理科学学院；课程：马克思主义基本原理。原始定价：23.0元（Worksheet!285）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 46, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040599008');

-- 图书 121: 毛泽东思想和中国特色社会主义理论体系概论（2023年版）; 来源 Worksheet!318；分类 政治与军事
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '毛泽东思想和中国特色社会主义理论体系概论（2023年版）', '本书编写组', 15, 25, (SELECT MIN(`id`) FROM `category` WHERE `name` = '政治与军事'), '高等教育出版社', NULL, NULL, '9787040599039', 4.7, '教材：毛泽东思想和中国特色社会主义理论体系概论（2023年版）。来源学院：地理科学学院；课程：毛泽东思想和中国特色社会主义理论体系概论。原始定价：25.0元（Worksheet!318）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 59, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040599039');

-- 图书 122: 贸易经济学（第四版）; 来源 Worksheet!401；分类 经济与金融
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '贸易经济学（第四版）', '柳思维 高觉民', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '经济与金融'), '高等教育出版社', NULL, NULL, '9787040555783', 3.7, '教材：贸易经济学（第四版）。来源学院：经济与管理学院；课程：贸易经济学。原始定价：49.0元（Worksheet!401）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 25, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040555783');

-- 图书 123: 美学原理（第二版）; 来源 Worksheet!403；分类 哲学与伦理
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '美学原理（第二版）', '《美学原理》编写组', 22, 37, (SELECT MIN(`id`) FROM `category` WHERE `name` = '哲学与伦理'), '高等教育出版社', NULL, NULL, '9787040500912', 4.8, '教材：美学原理（第二版）。来源学院：文学院；课程：美学。原始定价：36.5元（Worksheet!403）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 85, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040500912');

-- 图书 124: 免疫学导论（第3版）; 来源 Worksheet!409；分类 生物与医学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '免疫学导论（第3版）', '于善谦 王洪海 朱乃硕 叶荣 谢建平', 25, 42, (SELECT MIN(`id`) FROM `category` WHERE `name` = '生物与医学'), '高等教育出版社', NULL, NULL, '9787040490213', 4.7, '教材：免疫学导论（第3版）。来源学院：生命科学与技术学院；课程：免疫学导论。原始定价：42.0元（Worksheet!409）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 100, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040490213');

-- 图书 125: 免疫学实验; 来源 Worksheet!414；分类 生物与医学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '免疫学实验', '胡咏梅', 17, 28, (SELECT MIN(`id`) FROM `category` WHERE `name` = '生物与医学'), '中国农业出版社', NULL, NULL, '9787109284821', 3.8, '教材：免疫学实验。来源学院：生命科学与技术学院；课程：免疫学原理与技术。原始定价：28.0元（Worksheet!414）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 70, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787109284821');

-- 图书 126: 模拟电子技术基础简明教程（第4版）; 来源 Worksheet!416；分类 电子与通信
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '模拟电子技术基础简明教程（第4版）', '杨素行主编 杜湘瑜副主编', 37, 61, (SELECT MIN(`id`) FROM `category` WHERE `name` = '电子与通信'), '高等教育出版社', NULL, NULL, '9787040573640', 4.9, '教材：模拟电子技术基础简明教程（第4版）。来源学院：物理与电子工程学院；课程：模拟电子技术。原始定价：61.0元（Worksheet!416）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 51, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040573640');

-- 图书 127: 农村社会经济调查方法（第三版）; 来源 Worksheet!418；分类 社会学与社会保障
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '农村社会经济调查方法（第三版）', '吕亚荣', 25, 42, (SELECT MIN(`id`) FROM `category` WHERE `name` = '社会学与社会保障'), '中国人民大学出版社', NULL, NULL, '9787300321783', 5, '教材：农村社会经济调查方法（第三版）。来源学院：马克思主义学院；课程：乡村调查与创新创业实践。原始定价：42.0元（Worksheet!418）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 12, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300321783');

-- 图书 128: 农业固体废物的处理与综合利用第二版; 来源 Worksheet!419；分类 环境与资源
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '农业固体废物的处理与综合利用第二版', '边炳鑫、赵由才', 59, 98, (SELECT MIN(`id`) FROM `category` WHERE `name` = '环境与资源'), '化学工业出版社', NULL, NULL, '9787122299772', 4.4, '教材：农业固体废物的处理与综合利用第二版。来源学院：生命科学与技术学院；课程：农业废弃物资源利用。原始定价：98.0元（Worksheet!419）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 29, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787122299772');

-- 图书 129: 欧洲文化入门（第二版）; 来源 Worksheet!420；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '欧洲文化入门（第二版）', '王佐良', 22, 36, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '外语教学与研究出版社', NULL, NULL, '9787560005713', 3.5, '教材：欧洲文化入门（第二版）。来源学院：西语学院；课程：西方文明史。原始定价：35.9元（Worksheet!420）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 78, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787560005713');

-- 图书 130: 培训与开发（第5版）; 来源 Worksheet!429；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '培训与开发（第5版）', '主编：石金涛  唐宁玉', 23, 39, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '中国人民大学出版社', NULL, NULL, '9787300287676', 3.6, '教材：培训与开发（第5版）。来源学院：经济与管理学院；课程：招聘与培训管理。原始定价：39.0元（Worksheet!429）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 23, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300287676');

-- 图书 131: 平台经济学; 来源 Worksheet!431；分类 经济与金融
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '平台经济学', '主编 刘小鲁 副主编董烨然  邝仲弘  罗茸', 25, 42, (SELECT MIN(`id`) FROM `category` WHERE `name` = '经济与金融'), '中国人民大学出版社', NULL, NULL, '9787300321189', 3.6, '教材：平台经济学。来源学院：经济与管理学院；课程：平台经济学。原始定价：42.0元（Worksheet!431）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 66, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300321189');

-- 图书 132: 普通高中数学课程标准解读; 来源 Worksheet!434；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '普通高中数学课程标准解读', '教育部基础教育课程教材专家工作委员会 组织编写  史宁中 王尚志 主编', 26, 43, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '高等教育出版社', NULL, NULL, '9787040552027', 3.5, '教材：普通高中数学课程标准解读。来源学院：数学科学学院；课程：学科课程标准与教材分析。原始定价：42.8元（Worksheet!434）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 44, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040552027');

-- 图书 133: 普通物理实验（1）力学、热学部分 （第五版）; 来源 Worksheet!442；分类 物理学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '普通物理实验（1）力学、热学部分 （第五版）', '杨述武 孙迎春 沈国土', 11, 18, (SELECT MIN(`id`) FROM `category` WHERE `name` = '物理学'), '高等教育出版社', NULL, NULL, '9787040428780', 3.5, '教材：普通物理实验（1）力学、热学部分 （第五版）。来源学院：物理与电子工程学院；课程：普通物理实验1。原始定价：17.5元（Worksheet!442）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 97, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040428780');

-- 图书 134: 普通物理实验（2）电磁学部分（第五版）; 来源 Worksheet!449；分类 物理学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '普通物理实验（2）电磁学部分（第五版）', '杨述武 孙迎春 沈国土', 16, 27, (SELECT MIN(`id`) FROM `category` WHERE `name` = '物理学'), '高等教育出版社', NULL, NULL, '9787040431056', 3.5, '教材：普通物理实验（2）电磁学部分（第五版）。来源学院：物理与电子工程学院；课程：普通物理实验1。原始定价：26.6元（Worksheet!449）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 46, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040431056');

-- 图书 135: 普通物理实验（3）光学部分（第五版）; 来源 Worksheet!456；分类 物理学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '普通物理实验（3）光学部分（第五版）', '杨述武 孙迎春 沈国土', 9, 15, (SELECT MIN(`id`) FROM `category` WHERE `name` = '物理学'), '高等教育出版社', NULL, NULL, '9787040440058', 5, '教材：普通物理实验（3）光学部分（第五版）。来源学院：物理与电子工程学院；课程：普通物理实验1。原始定价：15.0元（Worksheet!456）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 10, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040440058');

-- 图书 136: 普通物理学（第八版）上册; 来源 Worksheet!463；分类 物理学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '普通物理学（第八版）上册', '主编 程守洙 江之永 修订 高景 胡其图 王祖源 钟宏杰 孙迺疆', 33, 55, (SELECT MIN(`id`) FROM `category` WHERE `name` = '物理学'), '高等教育出版社', NULL, NULL, '9787040578904', 4.1, '教材：普通物理学（第八版）上册。来源学院：化学化工学院；课程：普通物理。原始定价：55.0元（Worksheet!463）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 83, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040578904');

-- 图书 137: 气象学与气候学（第四版）; 来源 Worksheet!465；分类 地理与地球科学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '气象学与气候学（第四版）', '束炯、谢云、廉丽姝、乐群', 32, 53, (SELECT MIN(`id`) FROM `category` WHERE `name` = '地理与地球科学'), '高等教育出版社', NULL, NULL, '9787040619911', 4, '教材：气象学与气候学（第四版）。来源学院：地理科学学院；课程：气象与气候学。原始定价：53.0元（Worksheet!465）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 58, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040619911');

-- 图书 138: 区域经济学（第二版）; 来源 Worksheet!466；分类 经济与金融
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '区域经济学（第二版）', '《区域经济学》编写组', 28, 47, (SELECT MIN(`id`) FROM `category` WHERE `name` = '经济与金融'), '高等教育出版社', NULL, NULL, '9787040616187', 3.9, '教材：区域经济学（第二版）。来源学院：经济与管理学院；课程：区域经济学。原始定价：47.0元（Worksheet!466）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 31, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040616187');

-- 图书 139: 热力学·统计物理（第六版）; 来源 Worksheet!468；分类 物理学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '热力学·统计物理（第六版）', '汪志诚', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '物理学'), '高等教育出版社', NULL, NULL, '9787040520408', 4.4, '教材：热力学·统计物理（第六版）。来源学院：物理与电子工程学院；课程：热力学与统计物理1。原始定价：45.0元（Worksheet!468）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 58, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040520408');

-- 图书 140: 热学（第3版）; 来源 Worksheet!480；分类 物理学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '热学（第3版）', '钱尚武 等', 21, 36, (SELECT MIN(`id`) FROM `category` WHERE `name` = '物理学'), '高等教育出版社', NULL, NULL, '9787040440652', 4.1, '教材：热学（第3版）。来源学院：物理与电子工程学院；课程：热学。原始定价：35.8元（Worksheet!480）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 100, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040440652');

-- 图书 141: 人口、资源与环境经济学（第二版）; 来源 Worksheet!487；分类 经济与金融
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '人口、资源与环境经济学（第二版）', '《人口、资源与环境经济学》编写组', 29, 48, (SELECT MIN(`id`) FROM `category` WHERE `name` = '经济与金融'), '高等教育出版社', NULL, NULL, '9787040654370', 4.4, '教材：人口、资源与环境经济学（第二版）。来源学院：地理科学学院；课程：环境经济学。原始定价：48.0元（Worksheet!487）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 12, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040654370');

-- 图书 142: 人体及动物生理学(第5版); 来源 Worksheet!488；分类 生物与医学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '人体及动物生理学(第5版)', '孙颖郁  左明雪', 40, 66, (SELECT MIN(`id`) FROM `category` WHERE `name` = '生物与医学'), '高等教育出版社', NULL, NULL, '9787040632316', 4.6, '教材：人体及动物生理学(第5版)。来源学院：生命科学与技术学院；课程：人体及动物生理学[讲课学时]。原始定价：66.0元（Worksheet!488）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 57, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040632316');

-- 图书 143: 人体组织学与解剖学(第6版); 来源 Worksheet!494；分类 生物与医学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '人体组织学与解剖学(第6版)', '常彦忠  郭炳冉 陈红平 张育辉', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '生物与医学'), '高等教育出版社', NULL, NULL, '9787040579390', 3.5, '教材：人体组织学与解剖学(第6版)。来源学院：生命科学与技术学院；课程：人体组织学与解剖学[讲课学时]。原始定价：45.0元（Worksheet!494）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 30, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040579390');

-- 图书 144: 人体组织学与解剖学实验（第5版）; 来源 Worksheet!495；分类 生物与医学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '人体组织学与解剖学实验（第5版）', '辜清 郭炳冉 段相林', 11, 18, (SELECT MIN(`id`) FROM `category` WHERE `name` = '生物与医学'), '高等教育出版社', NULL, NULL, '9787040390100', 3.7, '教材：人体组织学与解剖学实验（第5版）。来源学院：生命科学与技术学院；课程：人体组织学与解剖学[实验学时]。原始定价：18.0元（Worksheet!495）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 55, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040390100');

-- 图书 145: 软件工程（第4版）-新封面; 来源 Worksheet!496；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '软件工程（第4版）-新封面', '齐治昌 谭庆平 宁洪', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '高等教育出版社', NULL, NULL, '9787040509601', 4.4, '教材：软件工程（第4版）-新封面。来源学院：计算机科学与信息工程学院；课程：软件工程。原始定价：59.0元（Worksheet!496）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 53, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040509601');

-- 图书 146: 商务英语翻译（英译汉）（第三版）; 来源 Worksheet!497；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '商务英语翻译（英译汉）（第三版）', '李明', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '高等教育出版社', NULL, NULL, '9787040615234', 4.8, '教材：商务英语翻译（英译汉）（第三版）。来源学院：西语学院；课程：商务翻译理论。原始定价：45.0元（Worksheet!497）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 61, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040615234');

-- 图书 147: 商务英语视听说教程3; 来源 Worksheet!498；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '商务英语视听说教程3', '姜荷梅', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '上海外语教育出版社', NULL, NULL, '9787544682381', 4.6, '教材：商务英语视听说教程3。来源学院：西语学院；课程：商务英语视听说3。原始定价：59.0元（Worksheet!498）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 52, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787544682381');

-- 图书 148: 商务智能; 来源 Worksheet!499；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '商务智能', '陈建，羊英', 41, 69, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '清华大学出版社', NULL, NULL, '9782673020250116', 4.7, '教材：商务智能。来源学院：经济与管理学院；课程：商务智能方法与应用。原始定价：69.0元（Worksheet!499）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 92, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9782673020250116');

-- 图书 149: 商业智能与科学决策; 来源 Worksheet!502；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '商业智能与科学决策', '郑展', 29, 48, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '清华大学出版社', NULL, NULL, '9787302677857', 3.9, '教材：商业智能与科学决策。来源学院：经济与管理学院；课程：人工智能与管理决策。原始定价：48.0元（Worksheet!502）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 20, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302677857');

-- 图书 150: 社会福利与社会救助; 来源 Worksheet!504；分类 社会学与社会保障
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '社会福利与社会救助', '赵营诚', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '社会学与社会保障'), '东北财经大学出版社', NULL, NULL, '9787565450044', 4.3, '教材：社会福利与社会救助。来源学院：经济与管理学院；课程：社会福利与社会救助。原始定价：45.0元（Worksheet!504）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 60, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787565450044');

-- 图书 151: 社会学概论（第二版）; 来源 Worksheet!505；分类 社会学与社会保障
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '社会学概论（第二版）', '《社会学概论》编写组', 33, 55, (SELECT MIN(`id`) FROM `category` WHERE `name` = '社会学与社会保障'), '人民出版社', NULL, NULL, '9787010227696', 4, '教材：社会学概论（第二版）。来源学院：马克思主义学院；课程：社会学。原始定价：55.0元（Worksheet!505）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 51, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787010227696');

-- 图书 152: 生理学实验(第5版); 来源 Worksheet!512；分类 生物与医学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '生理学实验(第5版)', '刘燕强 崔庚寅 主编', 23, 39, (SELECT MIN(`id`) FROM `category` WHERE `name` = '生物与医学'), '高等教育出版社', NULL, NULL, '9787040588194', 4.9, '教材：生理学实验(第5版)。来源学院：生命科学与技术学院；课程：人体及动物生理学[实验学时]。原始定价：38.6元（Worksheet!512）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 24, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040588194');

-- 图书 153: 生物分离原理及技术(欧阳平凯)（第四版）; 来源 Worksheet!520；分类 生物与医学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '生物分离原理及技术(欧阳平凯)（第四版）', '欧阳平凯、胡永红、姚忠  编著', 40, 66, (SELECT MIN(`id`) FROM `category` WHERE `name` = '生物与医学'), '化学工业出版社', NULL, NULL, '9787122473424', 4.2, '教材：生物分离原理及技术(欧阳平凯)（第四版）。来源学院：生命科学与技术学院；课程：生化分离与分析技术[讲课学时]。原始定价：66.0元（Worksheet!520）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 27, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787122473424');

-- 图书 154: 生物化学简明教程（第6版）; 来源 Worksheet!522；分类 生物与医学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '生物化学简明教程（第6版）', '魏民 张丽萍 杨建雄', 29, 48, (SELECT MIN(`id`) FROM `category` WHERE `name` = '生物与医学'), '高等教育出版社', NULL, NULL, '9787040550788', 4.7, '教材：生物化学简明教程（第6版）。来源学院：生命科学与技术学院；课程：生物化学[讲课学时]。原始定价：48.0元（Worksheet!522）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 35, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040550788');

-- 图书 155: 生物化学实验（第六版）; 来源 Worksheet!529；分类 生物与医学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '生物化学实验（第六版）', '陈钧辉', 41, 68, (SELECT MIN(`id`) FROM `category` WHERE `name` = '生物与医学'), '科学出版社', NULL, NULL, '9787030633521', 3.8, '教材：生物化学实验（第六版）。来源学院：生命科学与技术学院；课程：生物化学实验。原始定价：68.0元（Worksheet!529）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 99, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787030633521');

-- 图书 156: 生物统计学(第5版); 来源 Worksheet!536；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '生物统计学(第5版)', '杜荣骞、肖洒、贾鹏', 37, 62, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '高等教育出版社', NULL, NULL, '9787040631388', 4.6, '教材：生物统计学(第5版)。来源学院：生命科学与技术学院；课程：生物统计学。原始定价：62.0元（Worksheet!536）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 32, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040631388');

-- 图书 157: 生物制品学（周晓辉）  第三版; 来源 Worksheet!539；分类 生物与医学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '生物制品学（周晓辉）  第三版', '周晓辉、赵凯  主编  王歆  副主编', 30, 50, (SELECT MIN(`id`) FROM `category` WHERE `name` = '生物与医学'), '化学工业出版社', NULL, NULL, '9787122485014', 3.8, '教材：生物制品学（周晓辉）  第三版。来源学院：生命科学与技术学院；课程：生物制品与工艺。原始定价：49.8元（Worksheet!539）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 85, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787122485014');

-- 图书 158: 世界经济概论; 来源 Worksheet!541；分类 经济与金融
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '世界经济概论', '付美榕', 41, 68, (SELECT MIN(`id`) FROM `category` WHERE `name` = '经济与金融'), '对外经济贸易大学出版社', NULL, NULL, '9787566326836', 4.1, '教材：世界经济概论。来源学院：西语学院；课程：世界经济学概论。原始定价：68.0元（Worksheet!541）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 25, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787566326836');

-- 图书 159: 世界经济概论（第二版）; 来源 Worksheet!542；分类 经济与金融
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '世界经济概论（第二版）', '《世界经济概论》编写组', 31, 51, (SELECT MIN(`id`) FROM `category` WHERE `name` = '经济与金融'), '高等教育出版社', NULL, NULL, '9787040537307', 4.7, '教材：世界经济概论（第二版）。来源学院：西语学院；课程：世界经济学概论。原始定价：51.0元（Worksheet!542）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 100, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040537307');

-- 图书 160: 世界史#近代卷; 来源 Worksheet!543；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '世界史#近代卷', '刘新成 刘北成', 30, 50, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '高等教育出版社', NULL, NULL, '9787040222906', 4.2, '教材：世界史#近代卷。来源学院：马克思主义学院；课程：世界近代史。原始定价：49.8元（Worksheet!543）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 96, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040222906');

-- 图书 161: 市场调查与预测（第六版）; 来源 Worksheet!544；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '市场调查与预测（第六版）', '闫秀荣,王彬彬', 31, 52, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '上海财经大学出版社', NULL, NULL, '9787564247669', 3.6, '教材：市场调查与预测（第六版）。来源学院：经济与管理学院；课程：国际市场调查与预测。原始定价：52.0元（Worksheet!544）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 79, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787564247669');

-- 图书 162: 数据结构（C语言版）; 来源 Worksheet!545；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '数据结构（C语言版）', '严蔚敏', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '清华大学出版社', NULL, NULL, '9787302147510', 5, '教材：数据结构（C语言版）。来源学院：物理与电子工程学院；课程：算法与数据结构。原始定价：49.0元（Worksheet!545）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 52, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302147510');

-- 图书 163: 数据结构(C语言版·第2版); 来源 Worksheet!547；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '数据结构(C语言版·第2版)', '严蔚敏、吴伟民', 42, 70, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '清华大学出版社', NULL, NULL, '9787302703396', 4, '教材：数据结构(C语言版·第2版)。来源学院：计算机科学与信息工程学院；课程：数据结构。原始定价：69.8元（Worksheet!547）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 53, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302703396');

-- 图书 164: 数据库系统概论（第6版）; 来源 Worksheet!550；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '数据库系统概论（第6版）', '王珊 杜小勇 陈红', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '高等教育出版社', NULL, NULL, '9787040591255', 4.8, '教材：数据库系统概论（第6版）。来源学院：计算机科学与信息工程学院；课程：数据库系统原理。原始定价：59.0元（Worksheet!550）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 14, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040591255');

-- 图书 165: 数据库原理及应用（MySQL版 在线实训版）（第2版）; 来源 Worksheet!552；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '数据库原理及应用（MySQL版 在线实训版）（第2版）', '陈业斌', 42, 70, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '人民邮电出版社', NULL, NULL, '9787115673510', 4.5, '教材：数据库原理及应用（MySQL版 在线实训版）（第2版）。来源学院：计算机科学与信息工程学院；课程：数据库系统原理。原始定价：69.8元（Worksheet!552）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 87, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787115673510');

-- 图书 166: 数学教学论（第2版）; 来源 Worksheet!553；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '数学教学论（第2版）', '曹一鸣  张生春', 20, 33, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '北京师范大学出版社', NULL, NULL, '9787303215492', 4.9, '教材：数学教学论（第2版）。来源学院：数学科学学院；课程：学科教学论（数学科学学院）。原始定价：33.0元（Worksheet!553）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 65, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787303215492');

-- 图书 167: 数学物理方法(第五版); 来源 Worksheet!562；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '数学物理方法(第五版)', '梁昆淼 编  刘法 缪国庆 邵陆兵 修订', 31, 52, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '高等教育出版社', NULL, NULL, '9787040514575', 4.2, '教材：数学物理方法(第五版)。来源学院：物理与电子工程学院；课程：数学物理方法。原始定价：52.0元（Worksheet!562）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 29, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040514575');

-- 图书 168: 数字电路实验与实训教程; 来源 Worksheet!569；分类 电子与通信
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '数字电路实验与实训教程', '邓文娟,王怀平,管小明', 23, 39, (SELECT MIN(`id`) FROM `category` WHERE `name` = '电子与通信'), '中国铁道出版社', NULL, NULL, '9787113308759', 3.5, '教材：数字电路实验与实训教程。来源学院：物理与电子工程学院；课程：数字电路实验。原始定价：39.0元（Worksheet!569）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 52, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787113308759');

-- 图书 169: 数字电子技术基础简明教程（第四版）; 来源 Worksheet!571；分类 电子与通信
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '数字电子技术基础简明教程（第四版）', '余孟尝原著；丁文霞 齐明修订', 31, 52, (SELECT MIN(`id`) FROM `category` WHERE `name` = '电子与通信'), '高等教育出版社', NULL, NULL, '9787040502916', 4.1, '教材：数字电子技术基础简明教程（第四版）。来源学院：物理与电子工程学院；课程：数字电子技术。原始定价：52.0元（Worksheet!571）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 51, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040502916');

-- 图书 170: 新编地图学教程（第3版）; 来源 Worksheet!572；分类 地理与地球科学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新编地图学教程（第3版）', '毛赞猷 朱良 周占鳌 韩雪培', 33, 55, (SELECT MIN(`id`) FROM `category` WHERE `name` = '地理与地球科学'), '高等教育出版社', NULL, NULL, '9787040462685', 4.1, '教材：新编地图学教程（第3版）。来源学院：地理科学学院；课程：地图学。原始定价：54.8元（Worksheet!572）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 79, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040462685');

-- 图书 171: 高等数学(化、地、生等类专业)(第二版)（上册）; 来源 Worksheet!573；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '高等数学(化、地、生等类专业)(第二版)（上册）', '姜作廉', 18, 30, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '高等教育出版社', NULL, NULL, '9787040395457', 3.7, '教材：高等数学(化、地、生等类专业)(第二版)（上册）。来源学院：地理科学学院；课程：高等数学B1。原始定价：30.2元（Worksheet!573）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 13, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040395457');

-- 图书 172: 高等数学(化、地、生类专业)(第二版)（下册）; 来源 Worksheet!574；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '高等数学(化、地、生类专业)(第二版)（下册）', '姜作廉', 20, 33, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '高等教育出版社', NULL, NULL, '9787040430493', 4.4, '教材：高等数学(化、地、生类专业)(第二版)（下册）。来源学院：地理科学学院；课程：高等数学B2。原始定价：33.3元（Worksheet!574）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 18, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040430493');

-- 图书 173: 新时代大学进阶英语长篇阅读1; 来源 Worksheet!575；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新时代大学进阶英语长篇阅读1', '石坚，邹申，金雯', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '南京大学出版社', NULL, NULL, '9787305230868', 4.2, '教材：新时代大学进阶英语长篇阅读1。来源学院：地理科学学院；课程：大学英语1。原始定价：49.0元（Worksheet!575）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 64, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787305230868');

-- 图书 174: 新时代大学进阶英语长篇阅读2; 来源 Worksheet!576；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新时代大学进阶英语长篇阅读2', '石坚，邹申，金雯', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '南京大学出版社', NULL, NULL, '9787305230875', 3.5, '教材：新时代大学进阶英语长篇阅读2。来源学院：地理科学学院；课程：大学英语2。原始定价：49.0元（Worksheet!576）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 35, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787305230875');

-- 图书 175: 新时代大学进阶英语长篇阅读3; 来源 Worksheet!577；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新时代大学进阶英语长篇阅读3', '石坚，邹申，金雯', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '南京大学出版社', NULL, NULL, '9787305230882', 4.4, '教材：新时代大学进阶英语长篇阅读3。来源学院：地理科学学院；课程：大学英语3。原始定价：49.0元（Worksheet!577）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 84, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787305230882');

-- 图书 176: 新时代大学进阶英语长篇阅读4; 来源 Worksheet!578；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新时代大学进阶英语长篇阅读4', '石坚，邹申，金雯', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '南京大学出版社', NULL, NULL, '9787305230899', 4.6, '教材：新时代大学进阶英语长篇阅读4。来源学院：地理科学学院；课程：大学英语4。原始定价：49.0元（Worksheet!578）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 10, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787305230899');

-- 图书 177: 新思维大学英语（思政版）视听说教程1; 来源 Worksheet!579；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新思维大学英语（思政版）视听说教程1', '顾世民', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '复旦大学出版社', NULL, NULL, '9787309168563', 3.5, '教材：新思维大学英语（思政版）视听说教程1。来源学院：地理科学学院；课程：大学英语1。原始定价：59.0元（Worksheet!579）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 69, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787309168563');

-- 图书 178: 新思维大学英语（思政版）视听说教程2; 来源 Worksheet!580；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新思维大学英语（思政版）视听说教程2', '顾世民', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '复旦大学出版社', NULL, NULL, '9787309168556', 3.5, '教材：新思维大学英语（思政版）视听说教程2。来源学院：地理科学学院；课程：大学英语2。原始定价：59.0元（Worksheet!580）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 24, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787309168556');

-- 图书 179: 词达人大学英语四级词汇智慧学习手册（第二版）; 来源 Worksheet!581；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '词达人大学英语四级词汇智慧学习手册（第二版）', '王帅', 35, 58, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '上海外语教育出版社', NULL, NULL, '9787544679480', 4.6, '教材：词达人大学英语四级词汇智慧学习手册（第二版）。来源学院：地理科学学院；课程：大学英语1。原始定价：58.0元（Worksheet!581）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 36, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787544679480');

-- 图书 180: 新思维大学英语（思政版）视听说教程3; 来源 Worksheet!582；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新思维大学英语（思政版）视听说教程3', '顾世民', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '复旦大学出版社', NULL, NULL, '9787309172119', 3.5, '教材：新思维大学英语（思政版）视听说教程3。来源学院：地理科学学院；课程：大学英语3。原始定价：59.0元（Worksheet!582）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 81, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787309172119');

-- 图书 181: 新思维大学英语（思政版）视听说教程4; 来源 Worksheet!583；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新思维大学英语（思政版）视听说教程4', '顾世民', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '复旦大学出版社', NULL, NULL, '9787309172102', 3.7, '教材：新思维大学英语（思政版）视听说教程4。来源学院：地理科学学院；课程：大学英语4。原始定价：59.0元（Worksheet!583）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 13, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787309172102');

-- 图书 182: Python程序设计与人工智能; 来源 Worksheet!584；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT 'Python程序设计与人工智能', '王晨  齐惠颖', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '北京邮电大学出版社', NULL, NULL, '9787563571321', 4.2, '教材：Python程序设计与人工智能。来源学院：地理科学学院；课程：人工智能技术与工程（理工科）。原始定价：49.0元（Worksheet!584）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 91, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787563571321');

-- 图书 183: 新编普通高等学校军事课教程; 来源 Worksheet!585；分类 政治与军事
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新编普通高等学校军事课教程', '易文安 赵云', 30, 50, (SELECT MIN(`id`) FROM `category` WHERE `name` = '政治与军事'), '国防科技大学出版社', NULL, NULL, '9787567305458', 3.8, '教材：新编普通高等学校军事课教程。来源学院：地理科学学院；课程：军事理论。原始定价：49.8元（Worksheet!585）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 11, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787567305458');

-- 图书 184: 地貌学原理（第4版）; 来源 Worksheet!595；分类 地理与地球科学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '地貌学原理（第4版）', '杨景春，李有利 著', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '地理与地球科学'), '北京大学出版社', NULL, NULL, '9787301285473', 4.5, '教材：地貌学原理（第4版）。来源学院：地理科学学院；课程：地貌学。原始定价：59.0元（Worksheet!595）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 55, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787301285473');

-- 图书 185: 自然地理学(第4版)（换封面）; 来源 Worksheet!602；分类 地理与地球科学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '自然地理学(第4版)（换封面）', '伍光和 王乃昂 胡双熙 田连恕 张建明', 32, 53, (SELECT MIN(`id`) FROM `category` WHERE `name` = '地理与地球科学'), '高等教育出版社', NULL, NULL, '9787040228762', 4.4, '教材：自然地理学(第4版)（换封面）。来源学院：地理科学学院；课程：自然地理学。原始定价：52.8元（Worksheet!602）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 46, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040228762');

-- 图书 186: 普通化学（第七版）; 来源 Worksheet!605；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '普通化学（第七版）', '浙江大学普通化学教研组 编  徐端钧 方文军 聂晶晶 沈宏 修订', 30, 50, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '高等教育出版社', NULL, NULL, '9787040530339', 3.9, '教材：普通化学（第七版）。来源学院：地理科学学院；课程：普通化学。原始定价：49.8元（Worksheet!605）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 43, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040530339');

-- 图书 187: 资源科学概论（第三版）; 来源 Worksheet!643；分类 环境与资源
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '资源科学概论（第三版）', '刘成武等', 52, 86, (SELECT MIN(`id`) FROM `category` WHERE `name` = '环境与资源'), '科学出版社', NULL, NULL, '9787030832061', 4.9, '教材：资源科学概论（第三版）。来源学院：地理科学学院；课程：资源科学概论。原始定价：86.0元（Worksheet!643）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 94, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787030832061');

-- 图书 188: 有机化学简明教程; 来源 Worksheet!644；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '有机化学简明教程', '齐欣', 30, 50, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '天津大学出版社', NULL, NULL, '9787561839713', 4.2, '教材：有机化学简明教程。来源学院：地理科学学院；课程：环境有机化学。原始定价：49.8元（Worksheet!644）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 43, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787561839713');

-- 图书 189: 标准商务日语听力(第1册); 来源 Worksheet!645；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '标准商务日语听力(第1册)', '宫伟 宋岩 夏岩松 刘艺寒', 22, 36, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787513534192', 4.6, '教材：标准商务日语听力(第1册)。来源学院：东语学院；课程：日语视听说1（B）。原始定价：36.0元（Worksheet!645）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 25, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787513534192');

-- 图书 190: 新经典日本语会话教程  第一册  (第二版); 来源 Worksheet!646；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新经典日本语会话教程  第一册  (第二版)', '编者:于飞//吕萍//王猛<br/>总主编:刘利国//宫伟', 35, 58, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521310733', 3.9, '教材：新经典日本语会话教程  第一册  (第二版)。来源学院：东语学院；课程：日语会话1。原始定价：58.0元（Worksheet!646）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 23, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521310733');

-- 图书 191: 新经典日本语（第三版）会话教程（第二册）; 来源 Worksheet!647；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新经典日本语（第三版）会话教程（第二册）', '于飞，修刚，陈岩等', 47, 78, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521351217', 5, '教材：新经典日本语（第三版）会话教程（第二册）。来源学院：东语学院；课程：日语会话2。原始定价：78.0元（Worksheet!647）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 24, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521351217');

-- 图书 192: 新编日语(重排本1); 来源 Worksheet!648；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新编日语(重排本1)', '周平 陈小芬', 41, 68, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '上海外语教育出版社', NULL, NULL, '9787544681421', 4.4, '教材：新编日语(重排本1)。来源学院：东语学院；课程：基础日语1。原始定价：68.0元（Worksheet!648）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 19, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787544681421');

-- 图书 193: 新编日语 重排本2; 来源 Worksheet!649；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新编日语 重排本2', '周平，陈小芬', 41, 68, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '上海外语教育出版社', NULL, NULL, '9787544681438', 4.9, '教材：新编日语 重排本2。来源学院：东语学院；课程：基础日语2。原始定价：68.0元（Worksheet!649）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 57, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787544681438');

-- 图书 194: 新编日语 重排本3; 来源 Worksheet!650；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新编日语 重排本3', '周平，陈小芬', 41, 68, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '上海外语教育出版社', NULL, NULL, '9787544681445', 4.4, '教材：新编日语 重排本3。来源学院：东语学院；课程：基础日语3。原始定价：68.0元（Worksheet!650）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 56, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787544681445');

-- 图书 195: 新经典日本语听力教程(第一册) (第二版); 来源 Worksheet!652；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新经典日本语听力教程(第一册) (第二版)', '刘利国，宫伟等', 35, 58, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521310771', 3.8, '教材：新经典日本语听力教程(第一册) (第二版)。来源学院：东语学院；课程：日语视听说1（A）。原始定价：58.0元（Worksheet!652）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 27, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521310771');

-- 图书 196: 新经典日本语（第三版）听力教程（第二册）; 来源 Worksheet!653；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新经典日本语（第三版）听力教程（第二册）', '于飞，修刚，陈岩等', 47, 78, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521351224', 4, '教材：新经典日本语（第三版）听力教程（第二册）。来源学院：东语学院；课程：日语视听说2（A）。原始定价：78.0元（Worksheet!653）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 51, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521351224');

-- 图书 197: 韩国语视听说教程（第一册）; 来源 Worksheet!655；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '韩国语视听说教程（第一册）', '何彤梅、胡翠月', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '北京大学出版社', NULL, NULL, '9787301259306', 3.6, '教材：韩国语视听说教程（第一册）。来源学院：东语学院；课程：韩国语视听说1。原始定价：49.0元（Worksheet!655）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 36, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787301259306');

-- 图书 198: 新经典韩国语（精读教程）（2）; 来源 Worksheet!656；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新经典韩国语（精读教程）（2）', '王丹', 59, 98, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521320312', 4.4, '教材：新经典韩国语（精读教程）（2）。来源学院：东语学院；课程：基础韩国语2。原始定价：98.0元（Worksheet!656）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 100, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521320312');

-- 图书 199: 新标准韩国语（新版）（初级上）; 来源 Worksheet!657；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新标准韩国语（新版）（初级上）', '李定喜等', 47, 78, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521320718', 4.7, '教材：新标准韩国语（新版）（初级上）。来源学院：东语学院；课程：韩国语会话1。原始定价：78.0元（Worksheet!657）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 32, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521320718');

-- 图书 200: 韩国社会与文化（第2版）; 来源 Worksheet!658；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '韩国社会与文化（第2版）', '赵爱仙', 35, 58, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '北京语言大学出版社', NULL, NULL, '9787561956410', 4.1, '教材：韩国社会与文化（第2版）。来源学院：东语学院；课程：朝鲜半岛概况。原始定价：58.0元（Worksheet!658）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 90, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787561956410');

-- 图书 201: 新经典韩国语精读教程1; 来源 Worksheet!659；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新经典韩国语精读教程1', '王丹等', 59, 98, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521320114', 4.1, '教材：新经典韩国语精读教程1。来源学院：东语学院；课程：基础韩国语1。原始定价：98.0元（Worksheet!659）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 47, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521320114');

-- 图书 202: 新标准韩国语（新版）（初级下）; 来源 Worksheet!660；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新标准韩国语（新版）（初级下）', '[韩]李定喜等', 47, 78, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521325201', 3.6, '教材：新标准韩国语（新版）（初级下）。来源学院：东语学院；课程：韩国语会话2。原始定价：78.0元（Worksheet!660）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 72, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521325201');

-- 图书 203: 法理学（第二版）; 来源 Worksheet!662；分类 法律
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '法理学（第二版）', '本书编写组', 30, 50, (SELECT MIN(`id`) FROM `category` WHERE `name` = '法律'), '人民出版社', NULL, NULL, '9787010228273', 3.9, '教材：法理学（第二版）。来源学院：法学院；课程：法理学。原始定价：50.0元（Worksheet!662）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 35, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787010228273');

-- 图书 204: 刑法学（上册·总论）（第二版）; 来源 Worksheet!663；分类 法律
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '刑法学（上册·总论）（第二版）', '《刑法学》编写组', 30, 50, (SELECT MIN(`id`) FROM `category` WHERE `name` = '法律'), '高等教育出版社', NULL, NULL, '9787040590449', 4.7, '教材：刑法学（上册·总论）（第二版）。来源学院：法学院；课程：刑法学1。原始定价：49.5元（Worksheet!663）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 88, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040590449');

-- 图书 205: 刑法学（下册·各论）（第二版）; 来源 Worksheet!664；分类 法律
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '刑法学（下册·各论）（第二版）', '《刑法学》编写组', 28, 47, (SELECT MIN(`id`) FROM `category` WHERE `name` = '法律'), '高等教育出版社', NULL, NULL, '9787040609165', 3.5, '教材：刑法学（下册·各论）（第二版）。来源学院：法学院；课程：刑法学1。原始定价：47.0元（Worksheet!664）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 45, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040609165');

-- 图书 206: 法律职业伦理; 来源 Worksheet!667；分类 法律
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '法律职业伦理', '许身健 主编', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '法律'), '高等教育出版社', NULL, NULL, '9787040612097', 4.4, '教材：法律职业伦理。来源学院：法学院；课程：法律职业伦理。原始定价：45.0元（Worksheet!667）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 64, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040612097');

-- 图书 207: 习近平法治思想概论（第二版）; 来源 Worksheet!671；分类 法律
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '习近平法治思想概论（第二版）', '《习近平法治思想概论》编写组', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '法律'), '高等教育出版社', NULL, NULL, '9787040610529', 4.2, '教材：习近平法治思想概论（第二版）。来源学院：法学院；课程：习近平法治思想概论。原始定价：45.0元（Worksheet!671）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 62, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040610529');

-- 图书 208: 中国法律史; 来源 Worksheet!673；分类 法律
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国法律史', '中国政法大学编写组', 45, 75, (SELECT MIN(`id`) FROM `category` WHERE `name` = '法律'), '高等教育出版社', NULL, NULL, '9787040662863', 4.2, '教材：中国法律史。来源学院：法学院；课程：中国法律史。原始定价：75.2元（Worksheet!673）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 18, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040662863');

-- 图书 209: 普通物理学（第八版）下册; 来源 Worksheet!685；分类 物理学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '普通物理学（第八版）下册', '主编 程守洙 江之永 修订 高景 胡其图 王祖源 钟宏杰 孙迺疆', 23, 39, (SELECT MIN(`id`) FROM `category` WHERE `name` = '物理学'), '高等教育出版社', NULL, NULL, '9787040585704', 4.9, '教材：普通物理学（第八版）下册。来源学院：计算机科学与信息工程学院；课程：大学物理。原始定价：39.0元（Worksheet!685）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 77, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040585704');

-- 图书 210: 计算机系统基础 第3版; 来源 Worksheet!692；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '计算机系统基础 第3版', '袁春风 余子濠', 47, 79, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '机械工业出版社', NULL, NULL, '9787111809128', 4.6, '教材：计算机系统基础 第3版。来源学院：计算机科学与信息工程学院；课程：计算机导论。原始定价：79.0元（Worksheet!692）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 48, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787111809128');

-- 图书 211: 离散数学结构（第6版 影印版）; 来源 Worksheet!693；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '离散数学结构（第6版 影印版）', '[美]Bernard Kolman等', 39, 65, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '高等教育出版社', NULL, NULL, '9787040310450', 3.5, '教材：离散数学结构（第6版 影印版）。来源学院：计算机科学与信息工程学院；课程：离散数学(双语)。原始定价：65.0元（Worksheet!693）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 81, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040310450');

-- 图书 212: C语言程序实验与课程设计教程; 来源 Worksheet!700；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT 'C语言程序实验与课程设计教程', '于延 邹倩 主编；李红宇、范雪琴、周英 副主编', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '清华大学出版社', NULL, NULL, '9787302531302', 5, '教材：C语言程序实验与课程设计教程。来源学院：计算机科学与信息工程学院；课程：高级语言课程设计。原始定价：59.0元（Worksheet!700）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 24, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302531302');

-- 图书 213: C语言程序设计; 来源 Worksheet!709；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT 'C语言程序设计', '于延编著', 32, 53, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '清华大学出版社', NULL, NULL, '9787302705352', 3.9, '教材：C语言程序设计。来源学院：计算机科学与信息工程学院；课程：高级语言课程设计。原始定价：52.8元（Worksheet!709）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 89, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302705352');

-- 图书 214: 高等数学 第八版 上册; 来源 Worksheet!710；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '高等数学 第八版 上册', '同济大学数学科学学院', 34, 57, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '高等教育出版社', NULL, NULL, '9787040589818', 3.5, '教材：高等数学 第八版 上册。来源学院：计算机科学与信息工程学院；课程：高等数学1。原始定价：56.8元（Worksheet!710）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 61, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040589818');

-- 图书 215: 大数据技术原理与应用 ——概念、存储、处理、 分析与应用（第4版）; 来源 Worksheet!715；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '大数据技术原理与应用 ——概念、存储、处理、 分析与应用（第4版）', '林子雨', 39, 65, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '人民邮电出版社', NULL, NULL, '9787115641816', 3.5, '教材：大数据技术原理与应用 ——概念、存储、处理、 分析与应用（第4版）。来源学院：计算机科学与信息工程学院；课程：大数据技术导论。原始定价：65.0元（Worksheet!715）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 75, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787115641816');

-- 图书 216: Linux操作系统基础教程（第2版 微课版）; 来源 Worksheet!716；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT 'Linux操作系统基础教程（第2版 微课版）', '安俊秀 万里浪 田茂云', 36, 60, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '人民邮电出版社', NULL, NULL, '9787115629821', 4.1, '教材：Linux操作系统基础教程（第2版 微课版）。来源学院：计算机科学与信息工程学院；课程：大数据技术导论课程设计。原始定价：59.8元（Worksheet!716）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 100, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787115629821');

-- 图书 217: 物联网工程导论; 来源 Worksheet!723；分类 电子与通信
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '物联网工程导论', '李世明', 36, 60, (SELECT MIN(`id`) FROM `category` WHERE `name` = '电子与通信'), '电子工业出版社', NULL, NULL, '9787121451645', 4.7, '教材：物联网工程导论。来源学院：计算机科学与信息工程学院；课程：物联网工程导论。原始定价：59.9元（Worksheet!723）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 78, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787121451645');

-- 图书 218: 离散数学（第3版）; 来源 Worksheet!728；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '离散数学（第3版）', '屈婉玲 曹永知 耿素云 张立昂', 40, 66, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '高等教育出版社', NULL, NULL, '9787040616200', 4.3, '教材：离散数学（第3版）。来源学院：计算机科学与信息工程学院；课程：离散数学。原始定价：66.0元（Worksheet!728）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 41, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040616200');

-- 图书 219: 电路与电子学（第7版）; 来源 Worksheet!730；分类 电子与通信
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '电路与电子学（第7版）', '李晶皎  等', 36, 60, (SELECT MIN(`id`) FROM `category` WHERE `name` = '电子与通信'), '电子工业出版社', NULL, NULL, '9787121522550', 3.7, '教材：电路与电子学（第7版）。来源学院：计算机科学与信息工程学院；课程：电路基础。原始定价：59.8元（Worksheet!730）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 52, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787121522550');

-- 图书 220: 教育传播学; 来源 Worksheet!731；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '教育传播学', '胡钦太 胡小勇 编著', 25, 42, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '高等教育出版社', NULL, NULL, '9787040605839', 4.7, '教材：教育传播学。来源学院：教育科学学院；课程：智能时代的教育传播学。原始定价：42.0元（Worksheet!731）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 88, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040605839');

-- 图书 221: 学习科学导论（简明版）; 来源 Worksheet!732；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '学习科学导论（简明版）', '尚俊杰,裴蕾丝 主编', 40, 66, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '北京大学出版社', NULL, NULL, '9787301355619', 4.8, '教材：学习科学导论（简明版）。来源学院：教育科学学院；课程：学习科学与技术。原始定价：66.0元（Worksheet!732）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 94, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787301355619');

-- 图书 222: C程序设计教程; 来源 Worksheet!733；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT 'C程序设计教程', '谭浩强', 30, 50, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '清华大学出版社', NULL, NULL, '9787302715528', 4.5, '教材：C程序设计教程。来源学院：教育科学学院；课程：程序设计基础（C语言）。原始定价：49.9元（Worksheet!733）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 40, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302715528');

-- 图书 223: 教育统计学（第五版）; 来源 Worksheet!734；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '教育统计学（第五版）', '王孝玲', 31, 52, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '华东师范大学出版社', NULL, NULL, '9787567525542', 4.7, '教材：教育统计学（第五版）。来源学院：教育科学学院；课程：教育统计与测量。原始定价：52.0元（Worksheet!734）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 58, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787567525542');

-- 图书 224: 教师职业道德（第2版）; 来源 Worksheet!735；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '教师职业道德（第2版）', '陈大伟', 23, 38, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '高等教育出版社', NULL, NULL, '9787040585810', 4.9, '教材：教师职业道德（第2版）。来源学院：教育科学学院；课程：教师职业道德。原始定价：38.0元（Worksheet!735）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 29, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040585810');

-- 图书 225: 新编教育社会学（第三版）; 来源 Worksheet!736；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新编教育社会学（第三版）', '马和民', 36, 60, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '华东师范大学出版社', NULL, NULL, '9787576042665', 3.5, '教材：新编教育社会学（第三版）。来源学院：教育科学学院；课程：教育社会学。原始定价：59.8元（Worksheet!736）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 32, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787576042665');

-- 图书 226: 发展心理学（第5版·数字教材版）（新编21世纪心理学系列教材）; 来源 Worksheet!737；分类 心理学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '发展心理学（第5版·数字教材版）（新编21世纪心理学系列教材）', '雷雳', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '心理学'), '中国人民大学出版社', NULL, NULL, '9787300329482', 4.6, '教材：发展心理学（第5版·数字教材版）（新编21世纪心理学系列教材）。来源学院：教育科学学院；课程：发展心理学。原始定价：59.0元（Worksheet!737）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 58, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300329482');

-- 图书 227: 乐理与视唱练耳（第四版）; 来源 Worksheet!738；分类 艺术与音乐
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '乐理与视唱练耳（第四版）', '金哲', 30, 50, (SELECT MIN(`id`) FROM `category` WHERE `name` = '艺术与音乐'), '高等教育出版社', NULL, NULL, '9787040570205', 3.8, '教材：乐理与视唱练耳（第四版）。来源学院：教育科学学院；课程：乐理与视唱。原始定价：49.8元（Worksheet!738）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 76, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040570205');

-- 图书 228: 教育学原理（第二版）; 来源 Worksheet!739；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '教育学原理（第二版）', '《教育学原理》编写组', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '高等教育出版社', NULL, NULL, '9787040634594', 4.8, '教材：教育学原理（第二版）。来源学院：教育科学学院；课程：教育学原理。原始定价：45.0元（Worksheet!739）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 83, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040634594');

-- 图书 229: 中国史学史; 来源 Worksheet!740；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国史学史', '《中国史学史》编写组', 34, 57, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '高等教育出版社', NULL, NULL, '9787040508833', 4.7, '教材：中国史学史。来源学院：历史文化学院；课程：中国史学史。原始定价：57.0元（Worksheet!740）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 71, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040508833');

-- 图书 230: 中国近代史（第二版）上册; 来源 Worksheet!741；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国近代史（第二版）上册', '《中国近代史》编写组', 24, 40, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '高等教育出版社', NULL, NULL, '9787040526547', 3.6, '教材：中国近代史（第二版）上册。来源学院：历史文化学院；课程：中国近代史1。原始定价：40.3元（Worksheet!741）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 84, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040526547');

-- 图书 231: 中国近代史（第二版）下册; 来源 Worksheet!742；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国近代史（第二版）下册', '《中国近代史》编写组', 22, 37, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '高等教育出版社', NULL, NULL, '9787040526554', 3.8, '教材：中国近代史（第二版）下册。来源学院：历史文化学院；课程：中国近代史2。原始定价：36.7元（Worksheet!742）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 18, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040526554');

-- 图书 232: 史学概论（第二版）; 来源 Worksheet!743；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '史学概论（第二版）', '《史学概论》编写组', 23, 38, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '高等教育出版社', NULL, NULL, '9787040532708', 3.6, '教材：史学概论（第二版）。来源学院：历史文化学院；课程：史学概论。原始定价：38.0元（Worksheet!743）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 62, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040532708');

-- 图书 233: 中国历史地理（第三版）; 来源 Worksheet!744；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国历史地理（第三版）', '蓝勇', 30, 50, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '高等教育出版社', NULL, NULL, '9787040534344', 3.7, '教材：中国历史地理（第三版）。来源学院：历史文化学院；课程：中国历史地理。原始定价：49.6元（Worksheet!744）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 44, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040534344');

-- 图书 234: 世界现代史（第二版） 上册; 来源 Worksheet!745；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '世界现代史（第二版） 上册', '《世界现代史》编写组', 22, 36, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '高等教育出版社', NULL, NULL, '9787040533262', 4.7, '教材：世界现代史（第二版） 上册。来源学院：历史文化学院；课程：世界现代史。原始定价：36.2元（Worksheet!745）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 87, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040533262');

-- 图书 235: 世界现代史（第二版）下册; 来源 Worksheet!746；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '世界现代史（第二版）下册', '《世界现代史》编写组', 26, 44, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '高等教育出版社', NULL, NULL, '9787040537390', 3.9, '教材：世界现代史（第二版）下册。来源学院：历史文化学院；课程：世界当代史。原始定价：43.5元（Worksheet!746）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 72, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040537390');

-- 图书 236: 世界史近代史编上卷（第二版）; 来源 Worksheet!747；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '世界史近代史编上卷（第二版）', '吴于廑  齐世荣', 27, 46, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '高等教育出版社', NULL, NULL, '9787040315455', 3.5, '教材：世界史近代史编上卷（第二版）。来源学院：历史文化学院；课程：世界近代史1。原始定价：45.7元（Worksheet!747）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 36, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040315455');

-- 图书 237: 世界史近代史编下卷（第二版）; 来源 Worksheet!748；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '世界史近代史编下卷（第二版）', '吴于廑  齐世荣', 23, 38, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '高等教育出版社', NULL, NULL, '9787040270044', 3.5, '教材：世界史近代史编下卷（第二版）。来源学院：历史文化学院；课程：世界近代史2。原始定价：37.5元（Worksheet!748）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 30, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040270044');

-- 图书 238: 中华人民共和国史（第二版）; 来源 Worksheet!749；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中华人民共和国史（第二版）', '《中华人民共和国史》编写组', 38, 64, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '高等教育出版社', NULL, NULL, '9787040591057', 4.1, '教材：中华人民共和国史（第二版）。来源学院：历史文化学院；课程：中华人民共和国史。原始定价：64.0元（Worksheet!749）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 100, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040591057');

-- 图书 239: 中学历史教学概论; 来源 Worksheet!750；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中学历史教学概论', '郑林', 41, 68, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '北京师范大学出版社', NULL, NULL, '9787303262267', 4.9, '教材：中学历史教学概论。来源学院：历史文化学院；课程：历史教学论。原始定价：68.0元（Worksheet!750）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 18, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787303262267');

-- 图书 240: 中国历史文选第三版修订书; 来源 Worksheet!751；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国历史文选第三版修订书', '张大可', 59, 98, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '商务印书馆', NULL, NULL, '9787100209397', 3.7, '教材：中国历史文选第三版修订书。来源学院：历史文化学院；课程：中国历史要籍介绍及选读。原始定价：98.0元（Worksheet!751）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 53, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787100209397');

-- 图书 241: 外国史学史（第二版）; 来源 Worksheet!752；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '外国史学史（第二版）', '《外国史学史》编写组', 36, 60, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '高等教育出版社', NULL, NULL, '9787040652383', 4.5, '教材：外国史学史（第二版）。来源学院：历史文化学院；课程：西方史学史。原始定价：59.8元（Worksheet!752）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 78, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040652383');

-- 图书 242: 世界古代史（下册）（第三版）; 来源 Worksheet!753；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '世界古代史（下册）（第三版）', '《世界古代史》编写组', 24, 40, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '高等教育出版社', NULL, NULL, '9787040652376', 4.7, '教材：世界古代史（下册）（第三版）。来源学院：历史文化学院；课程：世界古代史2。原始定价：40.0元（Worksheet!753）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 80, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040652376');

-- 图书 243: 世界古代史（上册）（第三版）; 来源 Worksheet!754；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '世界古代史（上册）（第三版）', '《世界古代史》编写组', 25, 42, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '高等教育出版社', NULL, NULL, '9787040652369', 4.9, '教材：世界古代史（上册）（第三版）。来源学院：历史文化学院；课程：世界古代史1。原始定价：42.0元（Worksheet!754）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 56, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040652369');

-- 图书 244: 大学语文（第九版）; 来源 Worksheet!770；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '大学语文（第九版）', '徐中玉  齐森华', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '华东师范大学出版社', NULL, NULL, '9787561754344', 4.7, '教材：大学语文（第九版）。来源学院：历史文化学院；课程：大学语文。原始定价：45.0元（Worksheet!770）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 94, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787561754344');

-- 图书 245: 旅游心理学（第四版）; 来源 Worksheet!771；分类 心理学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '旅游心理学（第四版）', '刘纯', 34, 57, (SELECT MIN(`id`) FROM `category` WHERE `name` = '心理学'), '高等教育出版社', NULL, NULL, '9787040525397', 3.7, '教材：旅游心理学（第四版）。来源学院：历史文化学院；课程：旅游心理学。原始定价：57.0元（Worksheet!771）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 51, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040525397');

-- 图书 246: 新编旅游统计学（第7版）（配参考答案）; 来源 Worksheet!772；分类 旅游与酒店
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新编旅游统计学（第7版）（配参考答案）', '编者:席唤民', 22, 37, (SELECT MIN(`id`) FROM `category` WHERE `name` = '旅游与酒店'), '旅游教育出版社', NULL, NULL, '9787563706952', 4.4, '教材：新编旅游统计学（第7版）（配参考答案）。来源学院：历史文化学院；课程：旅游统计学。原始定价：37.0元（Worksheet!772）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 81, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787563706952');

-- 图书 247: 旅游市场营销学（第三版）; 来源 Worksheet!773；分类 旅游与酒店
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '旅游市场营销学（第三版）', '赵西萍', 37, 62, (SELECT MIN(`id`) FROM `category` WHERE `name` = '旅游与酒店'), '高等教育出版社', NULL, NULL, '9787040527285', 4, '教材：旅游市场营销学（第三版）。来源学院：历史文化学院；课程：旅游市场营销。原始定价：62.0元（Worksheet!773）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 53, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040527285');

-- 图书 248: 导游业务（第三版）; 来源 Worksheet!774；分类 旅游与酒店
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '导游业务（第三版）', '杜炜 张建梅', 41, 68, (SELECT MIN(`id`) FROM `category` WHERE `name` = '旅游与酒店'), '高等教育出版社', NULL, NULL, '9787040478587', 4.8, '教材：导游业务（第三版）。来源学院：历史文化学院；课程：导游业务。原始定价：68.0元（Worksheet!774）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 19, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040478587');

-- 图书 249: 旅行社管理 第五版; 来源 Worksheet!775；分类 旅游与酒店
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '旅行社管理 第五版', '戴斌 张杨', 32, 54, (SELECT MIN(`id`) FROM `category` WHERE `name` = '旅游与酒店'), '高等教育出版社', NULL, NULL, '9787040586329', 4.6, '教材：旅行社管理 第五版。来源学院：历史文化学院；课程：旅行社管理。原始定价：54.0元（Worksheet!775）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 11, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040586329');

-- 图书 250: 社交礼仪教程（第7版·微课版）; 来源 Worksheet!776；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '社交礼仪教程（第7版·微课版）', '金正昆', 30, 50, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '中国人民大学出版社', NULL, NULL, '9787300313283', 3.7, '教材：社交礼仪教程（第7版·微课版）。来源学院：历史文化学院；课程：旅游社交礼仪。原始定价：49.8元（Worksheet!776）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 40, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300313283');

-- 图书 251: 会展旅游（第3版）; 来源 Worksheet!777；分类 旅游与酒店
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '会展旅游（第3版）', '梁艳智、叶杰琳、王春艳、王锐', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '旅游与酒店'), '清华大学出版社', NULL, NULL, '9787302636120', 3.6, '教材：会展旅游（第3版）。来源学院：历史文化学院；课程：会展旅游。原始定价：49.0元（Worksheet!777）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 87, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302636120');

-- 图书 252: 旅游规划与开发（第五版）; 来源 Worksheet!778；分类 旅游与酒店
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '旅游规划与开发（第五版）', '马勇 李玺', 33, 55, (SELECT MIN(`id`) FROM `category` WHERE `name` = '旅游与酒店'), '高等教育出版社', NULL, NULL, '9787040608311', 3.7, '教材：旅游规划与开发（第五版）。来源学院：历史文化学院；课程：旅游规划与开发。原始定价：55.0元（Worksheet!778）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 43, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040608311');

-- 图书 253: 酒店管理概论（第二版）; 来源 Worksheet!779；分类 旅游与酒店
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '酒店管理概论（第二版）', '魏卫', 36, 60, (SELECT MIN(`id`) FROM `category` WHERE `name` = '旅游与酒店'), '华中科技大学出版社', NULL, NULL, '9787577205038', 3.5, '教材：酒店管理概论（第二版）。来源学院：历史文化学院；课程：酒店管理概论。原始定价：59.8元（Worksheet!779）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 28, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787577205038');

-- 图书 254: 旅游经济学(第五版); 来源 Worksheet!780；分类 旅游与酒店
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '旅游经济学(第五版)', '田里', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '旅游与酒店'), '高等教育出版社', NULL, NULL, '9787040621846', 3.8, '教材：旅游经济学(第五版)。来源学院：历史文化学院；课程：旅游经济学。原始定价：59.0元（Worksheet!780）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 96, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040621846');

-- 图书 255: 旅游企业财务管理(第2版）; 来源 Worksheet!781；分类 旅游与酒店
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '旅游企业财务管理(第2版）', '李然、李俊婧、赵素娟、苏玲朵、张兰、卢曼、孙梦梦、王继鸿', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '旅游与酒店'), '清华大学出版社', NULL, NULL, '9787302668794', 4.3, '教材：旅游企业财务管理(第2版）。来源学院：历史文化学院；课程：旅游企业财务管理。原始定价：59.0元（Worksheet!781）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 60, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302668794');

-- 图书 256: 旅游应用文写作（第四版）; 来源 Worksheet!782；分类 旅游与酒店
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '旅游应用文写作（第四版）', '李展', 28, 46, (SELECT MIN(`id`) FROM `category` WHERE `name` = '旅游与酒店'), '中国人民大学出版社', NULL, NULL, '9787300334592', 4.5, '教材：旅游应用文写作（第四版）。来源学院：历史文化学院；课程：旅游论文与应用文写作。原始定价：46.0元（Worksheet!782）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 70, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300334592');

-- 图书 257: 管理学（第二版）; 来源 Worksheet!783；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '管理学（第二版）', '《管理学》编写组', 30, 50, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '高等教育出版社', NULL, NULL, '9787040635881', 3.8, '教材：管理学（第二版）。来源学院：历史文化学院；课程：管理学基础。原始定价：49.6元（Worksheet!783）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 50, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040635881');

-- 图书 258: 旅游学（第五版）; 来源 Worksheet!784；分类 旅游与酒店
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '旅游学（第五版）', '李天元 张朝枝 白凯', 34, 56, (SELECT MIN(`id`) FROM `category` WHERE `name` = '旅游与酒店'), '高等教育出版社', NULL, NULL, '9787040656268', 4.8, '教材：旅游学（第五版）。来源学院：历史文化学院；课程：旅游学概论。原始定价：55.9元（Worksheet!784）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 34, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040656268');

-- 图书 259: 微积分（第6版）; 来源 Worksheet!785；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '微积分（第6版）', '中国人民大学数学学院', 43, 72, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '中国人民大学出版社', NULL, NULL, '9787300350028', 4.7, '教材：微积分（第6版）。来源学院：历史文化学院；课程：高等数学C1。原始定价：72.0元（Worksheet!785）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 71, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300350028');

-- 图书 260: 文献学概要（修订本）; 来源 Worksheet!786；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '文献学概要（修订本）', '杜泽逊', 52, 86, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '中华书局', NULL, NULL, '9787101030709', 4, '教材：文献学概要（修订本）。来源学院：历史文化学院；课程：中国历史文献学。原始定价：86.0元（Worksheet!786）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 49, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787101030709');

-- 图书 261: 博物馆学概论; 来源 Worksheet!787；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '博物馆学概论', '《博物馆概论》编写组', 22, 37, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '高等教育出版社', NULL, NULL, '9787040508536', 3.5, '教材：博物馆学概论。来源学院：历史文化学院；课程：博物馆学概论。原始定价：37.0元（Worksheet!787）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 65, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040508536');

-- 图书 262: 中国传统文化经典; 来源 Worksheet!789；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国传统文化经典', '向世陵', 23, 38, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '中国人民大学出版社', NULL, NULL, '9787300314525', 3.9, '教材：中国传统文化经典。来源学院：历史文化学院；课程：典籍导读。原始定价：38.0元（Worksheet!789）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 79, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300314525');

-- 图书 263: 文物学概论（第二版）; 来源 Worksheet!790；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '文物学概论（第二版）', '《文物学概论》编写组编', 33, 55, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '高等教育出版社', NULL, NULL, '9787040656855', 4.3, '教材：文物学概论（第二版）。来源学院：历史文化学院；课程：文物学概论。原始定价：54.5元（Worksheet!790）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 79, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040656855');

-- 图书 264: 政治学概论(第二版）; 来源 Worksheet!791；分类 政治与军事
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '政治学概论(第二版）', '《政治学概论》编写组', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '政治与军事'), '高等教育出版社', NULL, NULL, '9787040543995', 3.8, '教材：政治学概论(第二版）。来源学院：马克思主义学院；课程：政治学原理。原始定价：45.0元（Worksheet!791）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 59, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040543995');

-- 图书 265: 马克思主义政治经济学概论（第二版）; 来源 Worksheet!792；分类 政治与军事
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '马克思主义政治经济学概论（第二版）', '《马克思主义政治经济学概》编写组', 34, 56, (SELECT MIN(`id`) FROM `category` WHERE `name` = '政治与军事'), '人民出版社', NULL, NULL, '9787010233550', 4.9, '教材：马克思主义政治经济学概论（第二版）。来源学院：马克思主义学院；课程：马克思主义政治经济学。原始定价：56.0元（Worksheet!792）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 42, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787010233550');

-- 图书 266: 毛泽东思想概论（第二版）; 来源 Worksheet!793；分类 政治与军事
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '毛泽东思想概论（第二版）', '田克勤', 21, 35, (SELECT MIN(`id`) FROM `category` WHERE `name` = '政治与军事'), '高等教育出版社', NULL, NULL, '9787040256796', 4.2, '教材：毛泽东思想概论（第二版）。来源学院：马克思主义学院；课程：毛泽东思想概论。原始定价：35.0元（Worksheet!793）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 26, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040256796');

-- 图书 267: 中国共产党历史; 来源 Worksheet!794；分类 政治与军事
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国共产党历史', '杨凤城', 41, 69, (SELECT MIN(`id`) FROM `category` WHERE `name` = '政治与军事'), '中国人民大学出版社', NULL, NULL, '9787300126333', 4.2, '教材：中国共产党历史。来源学院：马克思主义学院；课程：中国共产党历史。原始定价：69.0元（Worksheet!794）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 16, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300126333');

-- 图书 268: 法学概论（第七版）; 来源 Worksheet!795；分类 法律
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '法学概论（第七版）', '谷春德  杨晓青', 41, 68, (SELECT MIN(`id`) FROM `category` WHERE `name` = '法律'), '中国人民大学出版社', NULL, NULL, '9787300324845', 4.1, '教材：法学概论（第七版）。来源学院：马克思主义学院；课程：法学概论。原始定价：68.0元（Worksheet!795）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 39, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300324845');

-- 图书 269: 逻辑学（第三版）; 来源 Worksheet!796；分类 哲学与伦理
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '逻辑学（第三版）', '《逻辑学》编写组', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '哲学与伦理'), '高等教育出版社', NULL, NULL, '9787040652482', 4.9, '教材：逻辑学（第三版）。来源学院：马克思主义学院；课程：逻辑学。原始定价：49.0元（Worksheet!796）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 96, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040652482');

-- 图书 270: 思想政治教育学原理（第三版）; 来源 Worksheet!797；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '思想政治教育学原理（第三版）', '《思想政治教育学原理》编写组', 31, 52, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '高等教育出版社', NULL, NULL, '9787040652475', 4.4, '教材：思想政治教育学原理（第三版）。来源学院：马克思主义学院；课程：思想政治教育学原理。原始定价：52.0元（Worksheet!797）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 20, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040652475');

-- 图书 271: 马克思主义哲学（第二版）; 来源 Worksheet!799；分类 哲学与伦理
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '马克思主义哲学（第二版）', '《马克思主义哲学》编写组', 25, 42, (SELECT MIN(`id`) FROM `category` WHERE `name` = '哲学与伦理'), '高等教育出版社', NULL, NULL, '9787040540420', 4.8, '教材：马克思主义哲学（第二版）。来源学院：马克思主义学院；课程：马克思主义哲学1。原始定价：42.0元（Worksheet!799）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 20, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040540420');

-- 图书 272: 马克思主义哲学原理（第6版·数字教材版）（高校思想政治理论课重点教材；本教材第5版曾获首届全国教材建设奖全国优秀教材二等奖；普通高等教育国家级规划教材）; 来源 Worksheet!804；分类 哲学与伦理
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '马克思主义哲学原理（第6版·数字教材版）（高校思想政治理论课重点教材；本教材第5版曾获首届全国教材建设奖全国优秀教材二等奖；普通高等教育国家级规划教材）', '陈先达 杨耕', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '哲学与伦理'), '中国人民大学出版社', NULL, NULL, '9787300318578', 4.9, '教材：马克思主义哲学原理（第6版·数字教材版）（高校思想政治理论课重点教材；本教材第5版曾获首届全国教材建设奖全国优秀教材二等奖；普通高等教育国家级规划教材）。来源学院：马克思主义学院；课程：马克思主义哲学1。原始定价：45.0元（Worksheet!804）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 59, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300318578');

-- 图书 273: 土壤学（第2版）; 来源 Worksheet!807；分类 地理与地球科学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '土壤学（第2版）', '孙向阳', 41, 69, (SELECT MIN(`id`) FROM `category` WHERE `name` = '地理与地球科学'), '中国林业出版社', NULL, NULL, '9787521911848', 3.9, '教材：土壤学（第2版）。来源学院：生命科学与技术学院；课程：土壤学。原始定价：69.0元（Worksheet!807）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 27, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521911848');

-- 图书 274: 大学物理学（上册）(第二版); 来源 Worksheet!809；分类 物理学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '大学物理学（上册）(第二版)', '赵晏,孙江亭,莫长涛', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '物理学'), '科学出版社', NULL, NULL, '9787030395894', 4.4, '教材：大学物理学（上册）(第二版)。来源学院：生命科学与技术学院；课程：大学物理。原始定价：49.0元（Worksheet!809）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 31, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787030395894');

-- 图书 275: 人工智能生物学; 来源 Worksheet!810；分类 生物与医学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '人工智能生物学', '谢晖', 47, 79, (SELECT MIN(`id`) FROM `category` WHERE `name` = '生物与医学'), '西安交通大学出版社', NULL, NULL, '9787569317954', 4.9, '教材：人工智能生物学。来源学院：生命科学与技术学院；课程：人工智能生物应用。原始定价：79.0元（Worksheet!810）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 15, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787569317954');

-- 图书 276: 植物学（第二版）; 来源 Worksheet!811；分类 生物与医学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '植物学（第二版）', '傅承新，邱英雄', 65, 109, (SELECT MIN(`id`) FROM `category` WHERE `name` = '生物与医学'), '浙江大学出版社', NULL, NULL, '9787308209908', 4.3, '教材：植物学（第二版）。来源学院：生命科学与技术学院；课程：植物学[讲课学时]。原始定价：109.0元（Worksheet!811）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 68, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787308209908');

-- 图书 277: 普通动物学（第4版）; 来源 Worksheet!813；分类 生物与医学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '普通动物学（第4版）', '刘凌云 郑光美', 34, 56, (SELECT MIN(`id`) FROM `category` WHERE `name` = '生物与医学'), '高等教育出版社', NULL, NULL, '9787040267136', 3.9, '教材：普通动物学（第4版）。来源学院：生命科学与技术学院；课程：动物学[讲课学时]。原始定价：56.0元（Worksheet!813）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 14, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040267136');

-- 图书 278: 有机化学实验(第二版); 来源 Worksheet!814；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '有机化学实验(第二版)', '唐玉海 刘芸', 19, 32, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '高等教育出版社', NULL, NULL, '9787040542653', 4.5, '教材：有机化学实验(第二版)。来源学院：生命科学与技术学院；课程：有机化学[实验学时]。原始定价：31.5元（Worksheet!814）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 22, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040542653');

-- 图书 279: 有机化学（第5版）; 来源 Worksheet!815；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '有机化学（第5版）', '汪小兰', 33, 55, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '高等教育出版社', NULL, NULL, '9787040473315', 4.4, '教材：有机化学（第5版）。来源学院：生命科学与技术学院；课程：有机化学[讲课学时]。原始定价：55.0元（Worksheet!815）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 24, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040473315');

-- 图书 280: 无机及分析化学（第5版）; 来源 Worksheet!816；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '无机及分析化学（第5版）', '南京大学《无机及分析化学》编写组', 36, 60, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '高等教育出版社', NULL, NULL, '9787040430431', 4.3, '教材：无机及分析化学（第5版）。来源学院：生命科学与技术学院；课程：无机及分析化学[实验学时]。原始定价：60.0元（Worksheet!816）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 40, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040430431');

-- 图书 281: 无机及分析化学实验（第5版）; 来源 Worksheet!817；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '无机及分析化学实验（第5版）', '南京大学《无机及分析化学实验》编写组', 16, 27, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '高等教育出版社', NULL, NULL, '9787040433227', 4.5, '教材：无机及分析化学实验（第5版）。来源学院：生命科学与技术学院；课程：无机及分析化学[实验学时]。原始定价：27.0元（Worksheet!817）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 92, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040433227');

-- 图书 282: 动物学实验（第二版）; 来源 Worksheet!818；分类 生物与医学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '动物学实验（第二版）', '徐纯柱', 18, 30, (SELECT MIN(`id`) FROM `category` WHERE `name` = '生物与医学'), '中国农业出版社', NULL, NULL, '9787109330122', 4.2, '教材：动物学实验（第二版）。来源学院：生命科学与技术学院；课程：动物学[实验学时]。原始定价：29.8元（Worksheet!818）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 51, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787109330122');

-- 图书 283: 俄罗斯概况（第2版）; 来源 Worksheet!825；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '俄罗斯概况（第2版）', '郝斌,戴卓萌', 35, 58, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '北京大学出版社', NULL, NULL, '9787301311844', 4.1, '教材：俄罗斯概况（第2版）。来源学院：斯拉夫语学院；课程：俄罗斯概况。原始定价：58.0元（Worksheet!825）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 43, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787301311844');

-- 图书 284: 大学俄语（东方新版）（第2版）（2）学生用书; 来源 Worksheet!826；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '大学俄语（东方新版）（第2版）（2）学生用书', '刘素梅，史铁强', 36, 60, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521350210', 4, '教材：大学俄语（东方新版）（第2版）（2）学生用书。来源学院：斯拉夫语学院；课程：基础俄语2。原始定价：60.0元（Worksheet!826）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 60, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521350210');

-- 图书 285: 大学俄语（东方新版）（第2版）（1）学生用书; 来源 Worksheet!827；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '大学俄语（东方新版）（第2版）（1）学生用书', '史铁强，黄玫，李雪莹', 42, 70, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521345377', 4.2, '教材：大学俄语（东方新版）（第2版）（1）学生用书。来源学院：斯拉夫语学院；课程：基础俄语1。原始定价：70.0元（Worksheet!827）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 15, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521345377');

-- 图书 286: 新经典波兰语综合教程1; 来源 Worksheet!828；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新经典波兰语综合教程1', '李怡楠，[波兰]芭芭拉·莫尔齐内克-阿布拉姆赤克等', 45, 75, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521352092', 3.5, '教材：新经典波兰语综合教程1。来源学院：斯拉夫语学院；课程：基础波兰语1。原始定价：75.0元（Worksheet!828）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 13, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521352092');

-- 图书 287: 新经典波兰语综合教程 2; 来源 Worksheet!829；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新经典波兰语综合教程 2', '佚名', 45, 75, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521372595', 4.6, '教材：新经典波兰语综合教程 2。来源学院：斯拉夫语学院；课程：基础波兰语2。原始定价：75.0元（Worksheet!829）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 55, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521372595');

-- 图书 288: 中国古代文学史（第二版）上册; 来源 Worksheet!861；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国古代文学史（第二版）上册', '《中国古代文学史》编写组', 26, 43, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '高等教育出版社', NULL, NULL, '9787040501087', 3.7, '教材：中国古代文学史（第二版）上册。来源学院：文学院；课程：中国古代文学1。原始定价：43.3元（Worksheet!861）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 44, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040501087');

-- 图书 289: 中国古代文学史（第二版）下; 来源 Worksheet!862；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国古代文学史（第二版）下', '《中国古代文学史》编写组', 26, 44, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '高等教育出版社', NULL, NULL, '9787040501179', 4.5, '教材：中国古代文学史（第二版）下。来源学院：文学院；课程：中国古代文学1。原始定价：43.9元（Worksheet!862）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 38, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040501179');

-- 图书 290: 中国古代文学史（第二版）中册; 来源 Worksheet!863；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国古代文学史（第二版）中册', '《中国古代文学史》编写组', 33, 55, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '高等教育出版社', NULL, NULL, '9787040501094', 4.7, '教材：中国古代文学史（第二版）中册。来源学院：文学院；课程：中国古代文学1。原始定价：54.5元（Worksheet!863）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 35, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040501094');

-- 图书 291: 中国历代文学作品选　上编; 来源 Worksheet!864；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国历代文学作品选　上编', '朱东润', 42, 70, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '上海古籍出版社', NULL, NULL, '9787532547548', 4.5, '教材：中国历代文学作品选　上编。来源学院：文学院；课程：中国古代文学2。原始定价：70.0元（Worksheet!864）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 61, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787532547548');

-- 图书 292: 中国历代文学作品选　下编; 来源 Worksheet!865；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国历代文学作品选　下编', '朱东润', 34, 56, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '上海古籍出版社', NULL, NULL, '9787532547562', 4.6, '教材：中国历代文学作品选　下编。来源学院：文学院；课程：中国古代文学2。原始定价：56.0元（Worksheet!865）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 95, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787532547562');

-- 图书 293: 中国历代文学作品选　中编; 来源 Worksheet!866；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国历代文学作品选　中编', '朱东润', 41, 68, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '上海古籍出版社', NULL, NULL, '9787532547555', 4.3, '教材：中国历代文学作品选　中编。来源学院：文学院；课程：中国古代文学2。原始定价：68.0元（Worksheet!866）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 56, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787532547555');

-- 图书 294: 文学理论（第二版）; 来源 Worksheet!867；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '文学理论（第二版）', '《文学理论》编写组', 23, 38, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '高等教育出版社', NULL, NULL, '9787040543629', 4, '教材：文学理论（第二版）。来源学院：文学院；课程：文学概论2。原始定价：37.6元（Worksheet!867）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 78, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040543629');

-- 图书 295: 现代写作教程（第四版）; 来源 Worksheet!868；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '现代写作教程（第四版）', '董小玉、刘海涛主编', 25, 41, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '高等教育出版社', NULL, NULL, '9787040598247', 5, '教材：现代写作教程（第四版）。来源学院：文学院；课程：写作学1。原始定价：41.0元（Worksheet!868）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 55, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040598247');

-- 图书 296: 中国现代文学三十年（第三版）; 来源 Worksheet!869；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国现代文学三十年（第三版）', '钱理群,温儒敏,吴福辉 著', 59, 99, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '北京大学出版社', NULL, NULL, '9787301347775', 4, '教材：中国现代文学三十年（第三版）。来源学院：文学院；课程：中国现代文学1。原始定价：99.0元（Worksheet!869）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 82, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787301347775');

-- 图书 297: 现代汉语 （增订七版）下册; 来源 Worksheet!870；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '现代汉语 （增订七版）下册', '黄伯荣 廖序东', 18, 31, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '高等教育出版社', NULL, NULL, '9787040626292', 3.6, '教材：现代汉语 （增订七版）下册。来源学院：文学院；课程：现代汉语2。原始定价：30.7元（Worksheet!870）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 60, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040626292');

-- 图书 298: 现代汉语（增订七版）上册; 来源 Worksheet!871；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '现代汉语（增订七版）上册', '黄伯荣 廖序东', 23, 38, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '高等教育出版社', NULL, NULL, '9787040625691', 4.6, '教材：现代汉语（增订七版）上册。来源学院：文学院；课程：现代汉语1。原始定价：37.7元（Worksheet!871）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 71, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040625691');

-- 图书 299: 文书学（第四版）; 来源 Worksheet!881；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '文书学（第四版）', '王健 徐拥军', 39, 65, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '中国人民大学出版社', NULL, NULL, '9787300292595', 3.8, '教材：文书学（第四版）。来源学院：文学院；课程：文书学。原始定价：65.0元（Worksheet!881）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 20, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300292595');

-- 图书 300: 法语综合教程2; 来源 Worksheet!883；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '法语综合教程2', '曹德明', 41, 68, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '上海外语教育出版社', NULL, NULL, '9787544673884', 4.9, '教材：法语综合教程2。来源学院：西语学院；课程：基础法语2。原始定价：68.0元（Worksheet!883）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 65, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787544673884');

-- 图书 301: 英语写作手册; 来源 Worksheet!884；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '英语写作手册', '丁往道', 30, 50, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787560087863', 4.3, '教材：英语写作手册。来源学院：西语学院；课程：英语写作2。原始定价：49.9元（Worksheet!884）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 93, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787560087863');

-- 图书 302: 博采英语 阅读 1（第二版）; 来源 Worksheet!886；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '博采英语 阅读 1（第二版）', '程爽, 孔秋梅, 主编', 34, 56, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '清华大学出版社', NULL, NULL, '9787302357704', 5, '教材：博采英语 阅读 1（第二版）。来源学院：西语学院；课程：英语阅读1。原始定价：56.0元（Worksheet!886）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 50, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302357704');

-- 图书 303: 新编英语语法教程（第6版）学生用书; 来源 Worksheet!887；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新编英语语法教程（第6版）学生用书', '章振邦, 编著', 47, 78, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '上海外语教育出版社', NULL, NULL, '9787544671965', 4.4, '教材：新编英语语法教程（第6版）学生用书。来源学院：西语学院；课程：英语语法。原始定价：78.0元（Worksheet!887）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 72, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787544671965');

-- 图书 304: 现代大学英语（第三版）精读1(外研U词版); 来源 Worksheet!888；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '现代大学英语（第三版）精读1(外研U词版)', '杨立民', 42, 70, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521354249', 3.8, '教材：现代大学英语（第三版）精读1(外研U词版)。来源学院：西语学院；课程：综合英语1。原始定价：69.9元（Worksheet!888）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 10, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521354249');

-- 图书 305: 大学商务英语综合教程（第二版）学生用书1; 来源 Worksheet!889；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '大学商务英语综合教程（第二版）学生用书1', '杨翠萍 蔡莉 主编 江小娣 陈洁倩 吴朋 朱青 孔燕平 薛初晴 刘鸣放 编', 47, 79, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '清华大学出版社', NULL, NULL, '9787302444510', 4.5, '教材：大学商务英语综合教程（第二版）学生用书1。来源学院：西语学院；课程：综合英语1。原始定价：79.0元（Worksheet!889）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 51, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302444510');

-- 图书 306: 大学商务英语综合教程（第二版）学生用书2; 来源 Worksheet!890；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '大学商务英语综合教程（第二版）学生用书2', '杨翠萍 蔡莉 主编 陈洁倩 吴朋 江小娣 成矫林 朱青 孔燕平 薛初晴 刘鸣放 编', 46, 76, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '清华大学出版社', NULL, NULL, '9787302444527', 4.6, '教材：大学商务英语综合教程（第二版）学生用书2。来源学院：西语学院；课程：综合英语2。原始定价：76.0元（Worksheet!890）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 72, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302444527');

-- 图书 307: 英语语音学（第四版）; 来源 Worksheet!891；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '英语语音学（第四版）', '孟宪忠  孟滢', 33, 55, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '华东师范大学出版社', NULL, NULL, '9787576034820', 4, '教材：英语语音学（第四版）。来源学院：西语学院；课程：英语语音。原始定价：55.0元（Worksheet!891）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 83, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787576034820');

-- 图书 308: 新世纪商务英语专业本科系列教材（第二版）：商务英语视听说教程（第2版）2 学生用书; 来源 Worksheet!892；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新世纪商务英语专业本科系列教材（第二版）：商务英语视听说教程（第2版）2 学生用书', '姜荷梅', 35, 58, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '上海外语教育出版社', NULL, NULL, '9787544682367', 3.5, '教材：新世纪商务英语专业本科系列教材（第二版）：商务英语视听说教程（第2版）2 学生用书。来源学院：西语学院；课程：商务英语视听说2。原始定价：58.0元（Worksheet!892）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 97, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787544682367');

-- 图书 309: 现代西班牙语（学生用书)(3)(2021新)(配MP3光盘); 来源 Worksheet!893；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '现代西班牙语（学生用书)(3)(2021新)(配MP3光盘)', '董燕生 刘建', 48, 80, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787513564472', 4.4, '教材：现代西班牙语（学生用书)(3)(2021新)(配MP3光盘)。来源学院：西语学院；课程：中级西班牙语1。原始定价：80.0元（Worksheet!893）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 96, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787513564472');

-- 图书 310: 现代西班牙语学生用书4(第二版); 来源 Worksheet!894；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '现代西班牙语学生用书4(第二版)', '董燕生，刘建', 53, 88, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521371406', 4.1, '教材：现代西班牙语学生用书4(第二版)。来源学院：西语学院；课程：中级西班牙语2。原始定价：88.0元（Worksheet!894）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 22, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521371406');

-- 图书 311: 英语写作手册（中文版）（第二版）; 来源 Worksheet!895；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '英语写作手册（中文版）（第二版）', '丁往道、吴冰、钟美荪、郭棲庆 编著', 30, 50, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787560098425', 3.6, '教材：英语写作手册（中文版）（第二版）。来源学院：西语学院；课程：英语写作1。原始定价：49.9元（Worksheet!895）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 89, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787560098425');

-- 图书 312: 理解当代中国英语系列--英语演讲教程; 来源 Worksheet!897；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '理解当代中国英语系列--英语演讲教程', '孙有中 金利民', 42, 70, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521338256', 3.7, '教材：理解当代中国英语系列--英语演讲教程。来源学院：西语学院；课程：英语演讲与辩论。原始定价：70.0元（Worksheet!897）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 68, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521338256');

-- 图书 313: 英语初级听力学生用书; 来源 Worksheet!898；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '英语初级听力学生用书', '何其莘等', 26, 43, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521336979', 3.8, '教材：英语初级听力学生用书。来源学院：西语学院；课程：英语视听说1。原始定价：42.9元（Worksheet!898）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 72, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521336979');

-- 图书 314: 现代大学英语（第三版）精读3(外研U词版); 来源 Worksheet!899；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '现代大学英语（第三版）精读3(外研U词版)', '叶如帆，邱枫', 45, 75, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521354072', 4.6, '教材：现代大学英语（第三版）精读3(外研U词版)。来源学院：西语学院；课程：综合英语2。原始定价：74.9元（Worksheet!899）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 43, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521354072');

-- 图书 315: 现代大学英语（第三版）精读4; 来源 Worksheet!900；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '现代大学英语（第三版）精读4', '杨立民', 45, 75, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521354195', 4.7, '教材：现代大学英语（第三版）精读4。来源学院：西语学院；课程：综合英语2。原始定价：74.9元（Worksheet!900）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 78, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521354195');

-- 图书 316: 数字经济学; 来源 Worksheet!908；分类 经济与金融
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '数字经济学', '井然哲', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '经济与金融'), '机械工业出版社', NULL, NULL, '9787111749066', 4, '教材：数字经济学。来源学院：经济与管理学院；课程：数字经济学。原始定价：49.0元（Worksheet!908）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 87, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787111749066');

-- 图书 317: 数字逻辑（第五版）; 来源 Worksheet!911；分类 电子与通信
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '数字逻辑（第五版）', '欧阳星明', 33, 55, (SELECT MIN(`id`) FROM `category` WHERE `name` = '电子与通信'), '华中科技大学出版社', NULL, NULL, '9787568073318', 4.6, '教材：数字逻辑（第五版）。来源学院：计算机科学与信息工程学院；课程：数字电子技术。原始定价：55.0元（Worksheet!911）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 46, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787568073318');

-- 图书 318: 数字信号处理（第四版）（高西全）; 来源 Worksheet!912；分类 电子与通信
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '数字信号处理（第四版）（高西全）', '高西全', 23, 38, (SELECT MIN(`id`) FROM `category` WHERE `name` = '电子与通信'), '西安电子科技大学出版社', NULL, NULL, '9787560639505', 3.8, '教材：数字信号处理（第四版）（高西全）。来源学院：物理与电子工程学院；课程：数字信号处理。原始定价：38.0元（Worksheet!912）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 40, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787560639505');

-- 图书 319: 数字营销; 来源 Worksheet!913；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '数字营销', '谷虹', 25, 42, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '高等教育出版社', NULL, NULL, '9787040630749', 4.9, '教材：数字营销。来源学院：生命科学与技术学院；课程：生物产品数字化营销。原始定价：42.0元（Worksheet!913）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 28, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040630749');

-- 图书 320: 水文学（第六版）; 来源 Worksheet!914；分类 地理与地球科学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '水文学（第六版）', '黄廷林 王俊萍', 24, 40, (SELECT MIN(`id`) FROM `category` WHERE `name` = '地理与地球科学'), '中国建筑工业出版社', NULL, NULL, '9787112252800', 4, '教材：水文学（第六版）。来源学院：地理科学学院；课程：水文与水资源学。原始定价：40.0元（Worksheet!914）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 25, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787112252800');

-- 图书 321: 水污染控制工程（第五版）下册; 来源 Worksheet!915；分类 环境与资源
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '水污染控制工程（第五版）下册', '高廷耀  顾国维  周琪  主编', 38, 63, (SELECT MIN(`id`) FROM `category` WHERE `name` = '环境与资源'), '高等教育出版社', NULL, NULL, '9787040607581', 4.4, '教材：水污染控制工程（第五版）下册。来源学院：地理科学学院；课程：水质工程学。原始定价：63.0元（Worksheet!915）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 61, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040607581');

-- 图书 322: 思想政治教育方法论（第三版）; 来源 Worksheet!916；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '思想政治教育方法论（第三版）', '郑永廷', 31, 52, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '高等教育出版社', NULL, NULL, '9787040576276', 5, '教材：思想政治教育方法论（第三版）。来源学院：马克思主义学院；课程：思想政治教育方法论。原始定价：52.0元（Worksheet!916）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 84, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040576276');

-- 图书 323: 太阳能电池——材料制造检测技术; 来源 Worksheet!919；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '太阳能电池——材料制造检测技术', '翁敏航', 35, 58, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '科学出版社', NULL, NULL, '9787030367204', 4.2, '教材：太阳能电池——材料制造检测技术。来源学院：物理与电子工程学院；课程：太阳能电池基础与应用。原始定价：58.0元（Worksheet!919）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 58, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787030367204');

-- 图书 324: 通信原理（第7版）; 来源 Worksheet!920；分类 电子与通信
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '通信原理（第7版）', '樊昌信、曹丽娜', 56, 93, (SELECT MIN(`id`) FROM `category` WHERE `name` = '电子与通信'), '国防工业出版社', NULL, NULL, '9787118087680', 4.8, '教材：通信原理（第7版）。来源学院：物理与电子工程学院；课程：通信原理。原始定价：93.0元（Worksheet!920）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 36, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787118087680');

-- 图书 325: 统计学——SPSS与Excel实现（第9版）; 来源 Worksheet!921；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '统计学——SPSS与Excel实现（第9版）', '贾俊平', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '中国人民大学出版社', NULL, NULL, '9787300343204', 3.7, '教材：统计学——SPSS与Excel实现（第9版）。来源学院：经济与管理学院；课程：统计学。原始定价：49.0元（Worksheet!921）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 60, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300343204');

-- 图书 326: 团体心理辅导（第二版）; 来源 Worksheet!922；分类 心理学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '团体心理辅导（第二版）', '樊富珉   何瑾', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '心理学'), '华东师范大学出版社', NULL, NULL, '9787576029406', 3.6, '教材：团体心理辅导（第二版）。来源学院：教育科学学院；课程：团体心理辅导。原始定价：59.0元（Worksheet!922）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 16, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787576029406');

-- 图书 327: 外国文学史（第三版）上册; 来源 Worksheet!923；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '外国文学史（第三版）上册', '《外国文学史》编写组', 25, 42, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '高等教育出版社', NULL, NULL, '9787040652420', 4.9, '教材：外国文学史（第三版）上册。来源学院：文学院；课程：外国文学1。原始定价：42.0元（Worksheet!923）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 28, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040652420');

-- 图书 328: 外国文学史（第三版）下册; 来源 Worksheet!936；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '外国文学史（第三版）下册', '《外国文学史》编写组', 21, 35, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '高等教育出版社', NULL, NULL, '9787040652437', 4.7, '教材：外国文学史（第三版）下册。来源学院：文学院；课程：外国文学2。原始定价：35.0元（Worksheet!936）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 26, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040652437');

-- 图书 329: 微生物学（第9版）; 来源 Worksheet!942；分类 生物与医学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '微生物学（第9版）', '沈萍  陈向东', 42, 70, (SELECT MIN(`id`) FROM `category` WHERE `name` = '生物与医学'), '高等教育出版社', NULL, NULL, '9787040599411', 5, '教材：微生物学（第9版）。来源学院：生命科学与技术学院；课程：微生物学[讲课学时]。原始定价：69.8元（Worksheet!942）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 66, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040599411');

-- 图书 330: 微生物学实验（第5版）; 来源 Worksheet!949；分类 生物与医学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '微生物学实验（第5版）', '沈萍 陈向东', 19, 32, (SELECT MIN(`id`) FROM `category` WHERE `name` = '生物与医学'), '高等教育出版社', NULL, NULL, '9787040490220', 4.5, '教材：微生物学实验（第5版）。来源学院：生命科学与技术学院；课程：微生物学[实验学时]。原始定价：32.0元（Worksheet!949）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 52, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040490220');

-- 图书 331: 微型计算机原理及应用(第四版); 来源 Worksheet!956；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '微型计算机原理及应用(第四版)', '郑学坚、朱定华', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '清华大学出版社', NULL, NULL, '9787302283287', 5, '教材：微型计算机原理及应用(第四版)。来源学院：物理与电子工程学院；课程：计算机原理。原始定价：44.5元（Worksheet!956）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 44, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302283287');

-- 图书 332: 文秘英语; 来源 Worksheet!958；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '文秘英语', '龚雪萍', 14, 23, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '重庆大学出版社', NULL, NULL, '9787562447504', 4.7, '教材：文秘英语。来源学院：文学院；课程：文秘英语。原始定价：23.0元（Worksheet!958）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 28, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787562447504');

-- 图书 333: 物理化学(第六版 ）上册; 来源 Worksheet!959；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '物理化学(第六版 ）上册', '南京大学化学化工学院  傅献彩  侯文华', 41, 68, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '高等教育出版社', NULL, NULL, '9787040586046', 3.8, '教材：物理化学(第六版 ）上册。来源学院：化学化工学院；课程：物理化学（25级材料、26级制药）。原始定价：68.0元（Worksheet!959）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 52, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040586046');

-- 图书 334: 物理化学(第六版）下册; 来源 Worksheet!965；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '物理化学(第六版）下册', '南京大学化学化工学院 傅献彩 侯文华', 41, 68, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '高等教育出版社', NULL, NULL, '9787040584660', 4.1, '教材：物理化学(第六版）下册。来源学院：化学化工学院；课程：物理化学2。原始定价：68.0元（Worksheet!965）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 12, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040584660');

-- 图书 335: 物联网专业英语; 来源 Worksheet!970；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '物联网专业英语', '魏旻', 30, 50, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '人民邮电出版社', NULL, NULL, '9787115438744', 4.5, '教材：物联网专业英语。来源学院：计算机科学与信息工程学院；课程：物联网专业英语（英语）。原始定价：49.8元（Worksheet!970）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 23, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787115438744');

-- 图书 336: 物流成本管理  第4版; 来源 Worksheet!971；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '物流成本管理  第4版', '易华  李伊松', 41, 69, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '机械工业出版社', NULL, NULL, '9787111706434', 3.9, '教材：物流成本管理  第4版。来源学院：经济与管理学院；课程：物流成本管理。原始定价：69.0元（Worksheet!971）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 10, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787111706434');

-- 图书 337: 物流管理信息系统 第2版; 来源 Worksheet!972；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '物流管理信息系统 第2版', '王道平 李明芳', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '机械工业出版社', NULL, NULL, '9787111751007', 3.9, '教材：物流管理信息系统 第2版。来源学院：经济与管理学院；课程：物流管理信息系统。原始定价：59.0元（Worksheet!972）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 90, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787111751007');

-- 图书 338: 西班牙文化教程（第二版）; 来源 Worksheet!974；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '西班牙文化教程（第二版）', '（西）阿玛莉娅·巴莱亚，（西）皮拉尔·拉莫斯', 47, 79, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '商务印书馆', NULL, NULL, '9787100208604', 4, '教材：西班牙文化教程（第二版）。来源学院：西语学院；课程：西语国家社会与文化3。原始定价：79.0元（Worksheet!974）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 98, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787100208604');

-- 图书 339: 西方经济学（第二版）上册; 来源 Worksheet!975；分类 经济与金融
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '西方经济学（第二版）上册', '《西方经济学》编写组', 30, 50, (SELECT MIN(`id`) FROM `category` WHERE `name` = '经济与金融'), '高等教育出版社', NULL, NULL, '9787040525533', 4.3, '教材：西方经济学（第二版）上册。来源学院：经济与管理学院；课程：微观经济学。原始定价：50.0元（Worksheet!975）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 17, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040525533');

-- 图书 340: 西方经济学（第二版）下册; 来源 Worksheet!978；分类 经济与金融
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '西方经济学（第二版）下册', '《西方经济学》编写组', 24, 40, (SELECT MIN(`id`) FROM `category` WHERE `name` = '经济与金融'), '高等教育出版社', NULL, NULL, '9787040525540', 4, '教材：西方经济学（第二版）下册。来源学院：经济与管理学院；课程：宏观经济学。原始定价：40.0元（Worksheet!978）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 64, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040525540');

-- 图书 341: 西方哲学史（第二版）; 来源 Worksheet!987；分类 哲学与伦理
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '西方哲学史（第二版）', '《西方哲学史》编写组', 31, 52, (SELECT MIN(`id`) FROM `category` WHERE `name` = '哲学与伦理'), '高等教育出版社', NULL, NULL, '9787040525557', 5, '教材：西方哲学史（第二版）。来源学院：马克思主义学院；课程：西方哲学史。原始定价：52.0元（Worksheet!987）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 12, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040525557');

-- 图书 342: 西方政治思想史（第二版）; 来源 Worksheet!992；分类 政治与军事
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '西方政治思想史（第二版）', '《西方政治思想史》编写组', 26, 44, (SELECT MIN(`id`) FROM `category` WHERE `name` = '政治与军事'), '高等教育出版社', NULL, NULL, '9787040506655', 5, '教材：西方政治思想史（第二版）。来源学院：马克思主义学院；课程：西方政治思想史。原始定价：43.7元（Worksheet!992）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 24, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040506655');

-- 图书 343: 习近平新时代中国特色社会主义思想概论; 来源 Worksheet!995；分类 政治与军事
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '习近平新时代中国特色社会主义思想概论', '本书编写组', 16, 26, (SELECT MIN(`id`) FROM `category` WHERE `name` = '政治与军事'), '高等教育出版社', NULL, NULL, '9787040610536', 5, '教材：习近平新时代中国特色社会主义思想概论。来源学院：地理科学学院；课程：习近平新时代中国特色社会主义思想概论。原始定价：26.0元（Worksheet!995）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 70, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040610536');

-- 图书 344: 细胞生物学(第5版); 来源 Worksheet!1029；分类 生物与医学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '细胞生物学(第5版)', '丁明孝 王喜忠 张传茂 陈建国', 53, 89, (SELECT MIN(`id`) FROM `category` WHERE `name` = '生物与医学'), '高等教育出版社', NULL, NULL, '9787040471571', 4.5, '教材：细胞生物学(第5版)。来源学院：生命科学与技术学院；课程：细胞生物学[讲课学时]。原始定价：89.0元（Worksheet!1029）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 11, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040471571');

-- 图书 345: 现代仓储管理与实务（第4版）; 来源 Worksheet!1036；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '现代仓储管理与实务（第4版）', '周兴建,王猛 主编', 39, 65, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '北京大学出版社', NULL, NULL, '9787301364543', 4.9, '教材：现代仓储管理与实务（第4版）。来源学院：经济与管理学院；课程：智慧仓储管理。原始定价：65.0元（Worksheet!1036）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 20, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787301364543');

-- 图书 346: 现代大学英语  精读4（第二版）教师用书; 来源 Worksheet!1038；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '现代大学英语  精读4（第二版）教师用书', '杨立民、徐克容', 30, 50, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787513526869', 4.5, '教材：现代大学英语  精读4（第二版）教师用书。来源学院：西语学院；课程：综合英语4。原始定价：49.9元（Worksheet!1038）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 87, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787513526869');

-- 图书 347: 现代分子生物学（第5版）; 来源 Worksheet!1040；分类 生物与医学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '现代分子生物学（第5版）', '朱玉贤 李毅 郑晓峰 郭红卫', 47, 78, (SELECT MIN(`id`) FROM `category` WHERE `name` = '生物与医学'), '高等教育出版社', NULL, NULL, '9787040513042', 3.7, '教材：现代分子生物学（第5版）。来源学院：生命科学与技术学院；课程：分子生物学[讲课学时]。原始定价：78.0元（Worksheet!1040）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 89, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040513042');

-- 图书 348: 现代化学电源(孙克宁); 来源 Worksheet!1043；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '现代化学电源(孙克宁)', '孙克宁', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '化学工业出版社', NULL, NULL, '9787122300669', 4.2, '教材：现代化学电源(孙克宁)。来源学院：物理与电子工程学院；课程：化学电源基础与应用。原始定价：45.0元（Worksheet!1043）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 17, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787122300669');

-- 图书 349: 线性代数（第六版）; 来源 Worksheet!1044；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '线性代数（第六版）', '赵树嫄', 22, 36, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '中国人民大学出版社', NULL, NULL, '9787300296524', 4.9, '教材：线性代数（第六版）。来源学院：经济与管理学院；课程：线性代数。原始定价：36.0元（Worksheet!1044）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 83, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300296524');

-- 图书 350: 消费者行为学（第四版）; 来源 Worksheet!1052；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '消费者行为学（第四版）', '符国群', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '高等教育出版社', NULL, NULL, '9787040550399', 4.3, '教材：消费者行为学（第四版）。来源学院：经济与管理学院；课程：消费者行为学。原始定价：59.0元（Worksheet!1052）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 17, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040550399');

-- 图书 351: 心理与教育测量（第四版）; 来源 Worksheet!1053；分类 心理学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '心理与教育测量（第四版）', '戴海崎,张锋', 42, 70, (SELECT MIN(`id`) FROM `category` WHERE `name` = '心理学'), '暨南大学出版社', NULL, NULL, '9787566823700', 4.8, '教材：心理与教育测量（第四版）。来源学院：教育科学学院；课程：心理测量学。原始定价：69.8元（Worksheet!1053）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 98, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787566823700');

-- 图书 352: 新编国际贸易理论与实务（第二版）; 来源 Worksheet!1054；分类 经济与金融
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新编国际贸易理论与实务（第二版）', '主编：王耀中  梁向东；副主编：陈洁 尹国君', 32, 53, (SELECT MIN(`id`) FROM `category` WHERE `name` = '经济与金融'), '高等教育出版社', NULL, NULL, '9787040617351', 3.7, '教材：新编国际贸易理论与实务（第二版）。来源学院：经济与管理学院；课程：国际贸易理论与实务。原始定价：53.0元（Worksheet!1054）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 95, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040617351');

-- 图书 353: 新编英国文学选读（上）（第四版）; 来源 Worksheet!1056；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新编英国文学选读（上）（第四版）', '罗经国，刘意青', 25, 42, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '北京大学出版社', NULL, NULL, '9787301266496', 3.7, '教材：新编英国文学选读（上）（第四版）。来源学院：西语学院；课程：英国文学史。原始定价：42.0元（Worksheet!1056）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 90, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787301266496');

-- 图书 354: 新编英国文学选读（下）（第四版）; 来源 Worksheet!1057；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新编英国文学选读（下）（第四版）', '罗经国，阮炜', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '北京大学出版社', NULL, NULL, '9787301268230', 4, '教材：新编英国文学选读（下）（第四版）。来源学院：西语学院；课程：英国文学史。原始定价：45.0元（Worksheet!1057）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 12, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787301268230');

-- 图书 355: 新理念思想政治（品德）教学论（第四版）; 来源 Worksheet!1058；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新理念思想政治（品德）教学论（第四版）', '胡田庚', 41, 68, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '北京大学出版社', NULL, NULL, '9787301376843', 4.7, '教材：新理念思想政治（品德）教学论（第四版）。来源学院：马克思主义学院；课程：思想政治教学论。原始定价：68.0元（Worksheet!1058）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 17, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787301376843');

-- 图书 356: 新世纪高等院校英语专业本科生教材（修订版）：文学导论; 来源 Worksheet!1061；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新世纪高等院校英语专业本科生教材（修订版）：文学导论', '杨金才, 王海萌, 主编', 33, 55, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '上海外语教育出版社', NULL, NULL, '9787544674379', 4.1, '教材：新世纪高等院校英语专业本科生教材（修订版）：文学导论。来源学院：西语学院；课程：英语文学导论。原始定价：55.0元（Worksheet!1061）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 98, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787544674379');

-- 图书 357: 新视野大学英语（第四版）读写教程2（思政智慧版）; 来源 Worksheet!1069；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新视野大学英语（第四版）读写教程2（思政智慧版）', '郑树棠', 43, 71, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521343090', 3.7, '教材：新视野大学英语（第四版）读写教程2（思政智慧版）。来源学院：斯拉夫语学院；课程：第二外语3。原始定价：70.9元（Worksheet!1069）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 99, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521343090');

-- 图书 358: 信号与系统（第四版） 上册; 来源 Worksheet!1070；分类 电子与通信
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '信号与系统（第四版） 上册', '郑君里 应启珩 杨为理 原著 谷源涛修订', 35, 58, (SELECT MIN(`id`) FROM `category` WHERE `name` = '电子与通信'), '高等教育出版社', NULL, NULL, '9787040620986', 4.9, '教材：信号与系统（第四版） 上册。来源学院：物理与电子工程学院；课程：信号与系统。原始定价：58.0元（Worksheet!1070）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 85, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040620986');

-- 图书 359: 信号与系统（第四版）下册; 来源 Worksheet!1072；分类 电子与通信
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '信号与系统（第四版）下册', '郑君里 应启珩 杨为理 原著 谷源涛修订', 31, 52, (SELECT MIN(`id`) FROM `category` WHERE `name` = '电子与通信'), '高等教育出版社', NULL, NULL, '9787040623000', 4.3, '教材：信号与系统（第四版）下册。来源学院：物理与电子工程学院；课程：信号与系统。原始定价：52.0元（Worksheet!1072）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 90, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040623000');

-- 图书 360: 信息技术课程与教学（第2版）; 来源 Worksheet!1074；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '信息技术课程与教学（第2版）', '李艺   朱彩兰', 23, 38, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '高等教育出版社', NULL, NULL, '9787040506792', 4, '教材：信息技术课程与教学（第2版）。来源学院：教育科学学院；课程：信息技术学科教学论。原始定价：38.0元（Worksheet!1074）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 53, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040506792');

-- 图书 361: 信息技术与课程整合; 来源 Worksheet!1075；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '信息技术与课程整合', '魏雪峰 王济军', 26, 43, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '高等教育出版社', NULL, NULL, '9787040581225', 3.8, '教材：信息技术与课程整合。来源学院：教育科学学院；课程：信息技术与课程融合。原始定价：42.8元（Worksheet!1075）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 17, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040581225');

-- 图书 362: 学前儿童健康教育; 来源 Worksheet!1076；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '学前儿童健康教育', '顾荣芳', 19, 32, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '人民教育出版社', NULL, NULL, '9787107344985', 4.7, '教材：学前儿童健康教育。来源学院：教育科学学院；课程：幼儿健康教育与活动指导。原始定价：32.0元（Worksheet!1076）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 43, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787107344985');

-- 图书 363: 学术英语写作; 来源 Worksheet!1077；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '学术英语写作', '余莉、陈洁、梁永刚', 19, 32, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '清华大学出版社', NULL, NULL, '9787302394488', 4.3, '教材：学术英语写作。来源学院：西语学院；课程：研究方法与学术写作。原始定价：32.0元（Worksheet!1077）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 36, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302394488');

-- 图书 364: 遥感导论(第二版); 来源 Worksheet!1078；分类 地理与地球科学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '遥感导论(第二版)', '梅安新   彭望琭   秦其明   刘慧平  余柏蒗', 31, 52, (SELECT MIN(`id`) FROM `category` WHERE `name` = '地理与地球科学'), '高等教育出版社', NULL, NULL, '9787040640755', 3.7, '教材：遥感导论(第二版)。来源学院：地理科学学院；课程：遥感概论。原始定价：52.0元（Worksheet!1078）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 90, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040640755');

-- 图书 365: 遥感数字图像处理教程（第四版）; 来源 Worksheet!1083；分类 地理与地球科学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '遥感数字图像处理教程（第四版）', '韦玉春,汤国安,杨昕,汪闽编著', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '地理与地球科学'), '科学出版社', NULL, NULL, '9787030860804', 4, '教材：遥感数字图像处理教程（第四版）。来源学院：地理科学学院；课程：遥感数字图像处理。原始定价：59.0元（Worksheet!1083）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 87, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787030860804');

-- 图书 366: 医学免疫学（第8版）; 来源 Worksheet!1085；分类 生物与医学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '医学免疫学（第8版）', '曹雪涛', 52, 86, (SELECT MIN(`id`) FROM `category` WHERE `name` = '生物与医学'), '人民卫生出版社', NULL, NULL, '9787117366144', 3.5, '教材：医学免疫学（第8版）。来源学院：生命科学与技术学院；课程：免疫学原理与技术。原始定价：86.0元（Worksheet!1085）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 96, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787117366144');

-- 图书 367: 遗传学（第4版）; 来源 Worksheet!1087；分类 生物与医学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '遗传学（第4版）', '刘祖洞  吴燕华  乔守怡  赵寿元', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '生物与医学'), '高等教育出版社', NULL, NULL, '9787040556940', 3.5, '教材：遗传学（第4版）。来源学院：生命科学与技术学院；课程：遗传学[讲课学时]。原始定价：59.0元（Worksheet!1087）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 63, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040556940');

-- 图书 368: 艺术学概论; 来源 Worksheet!1094；分类 艺术与音乐
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '艺术学概论', '《艺术学概论》编写组', 22, 37, (SELECT MIN(`id`) FROM `category` WHERE `name` = '艺术与音乐'), '高等教育出版社', NULL, NULL, '9787040512908', 3.8, '教材：艺术学概论。来源学院：国际美术学院；课程：艺术概论。原始定价：37.4元（Worksheet!1094）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 32, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040512908');

-- 图书 369: 应用统计学（第四版）; 来源 Worksheet!1098；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '应用统计学（第四版）', '刘思峰', 22, 37, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '高等教育出版社', NULL, NULL, '9787040553031', 4, '教材：应用统计学（第四版）。来源学院：经济与管理学院；课程：应用统计学。原始定价：37.0元（Worksheet!1098）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 79, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040553031');

-- 图书 370: 应用语言学概论; 来源 Worksheet!1099；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '应用语言学概论', '陈章太，于根元', 29, 48, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '商务印书馆', NULL, NULL, '9787100037938', 4, '教材：应用语言学概论。来源学院：文学院；课程：应用语言学。原始定价：48.0元（Worksheet!1099）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 11, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787100037938');

-- 图书 371: 英汉互译实践与技巧（第六版）; 来源 Worksheet!1101；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '英汉互译实践与技巧（第六版）', '许建平', 47, 79, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '清华大学出版社', NULL, NULL, '9787302662952', 3.8, '教材：英汉互译实践与技巧（第六版）。来源学院：西语学院；课程：英汉/汉英翻译。原始定价：79.0元（Worksheet!1101）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 28, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302662952');

-- 图书 372: 英美诗歌：作品与评论; 来源 Worksheet!1109；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '英美诗歌：作品与评论', '杨金才，于建华', 23, 39, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '上海外语教育出版社', NULL, NULL, '9787544679930', 4, '教材：英美诗歌：作品与评论。来源学院：西语学院；课程：英语诗歌选读。原始定价：39.0元（Worksheet!1109）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 11, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787544679930');

-- 图书 373: 英语教师职业技能训练简明教程; 来源 Worksheet!1111；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '英语教师职业技能训练简明教程', '肖惜李恒平', 21, 35, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '高等教育出版社', NULL, NULL, '9787040446197', 4.6, '教材：英语教师职业技能训练简明教程。来源学院：西语学院；课程：英语教学技能训练。原始定价：35.0元（Worksheet!1111）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 57, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040446197');

-- 图书 374: 英语教学法教程（第四版）; 来源 Worksheet!1115；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '英语教学法教程（第四版）', '王蔷 主编', 41, 68, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '高等教育出版社', NULL, NULL, '9787040666359', 3.6, '教材：英语教学法教程（第四版）。来源学院：西语学院；课程：英语教学法。原始定价：68.0元（Worksheet!1115）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 40, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040666359');

-- 图书 375: 英语中级听力(2022版); 来源 Worksheet!1125；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '英语中级听力(2022版)', '何其莘', 28, 46, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787560006697', 4.2, '教材：英语中级听力(2022版)。来源学院：西语学院；课程：英语听力3。原始定价：45.9元（Worksheet!1125）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 28, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787560006697');

-- 图书 376: 有机化学（第七版）下册; 来源 Worksheet!1136；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '有机化学（第七版）下册', '李景宁 汪朝阳', 28, 46, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '高等教育出版社', NULL, NULL, '9787040645187', 4.8, '教材：有机化学（第七版）下册。来源学院：化学化工学院；课程：有机化学2。原始定价：46.0元（Worksheet!1136）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 93, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040645187');

-- 图书 377: 幼儿科学及数学教育与活动指导; 来源 Worksheet!1140；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '幼儿科学及数学教育与活动指导', '王艳芝 郑兴娟', 16, 26, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '北京师范大学出版社', NULL, NULL, '9787303179220', 4.5, '教材：幼儿科学及数学教育与活动指导。来源学院：教育科学学院；课程：幼儿科学教育与活动指导。原始定价：26.0元（Worksheet!1140）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 87, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787303179220');

-- 图书 378: 幼儿行为观察与分析（第二版）; 来源 Worksheet!1141；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '幼儿行为观察与分析（第二版）', '李晓巍', 29, 48, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '中国人民大学出版社', NULL, NULL, '9787300321981', 4.1, '教材：幼儿行为观察与分析（第二版）。来源学院：教育科学学院；课程：学前儿童行为观察与分析。原始定价：48.0元（Worksheet!1141）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 16, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300321981');

-- 图书 379: 语文课程与教学论（第二版）; 来源 Worksheet!1142；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '语文课程与教学论（第二版）', '王文彦 蔡明', 26, 44, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '高等教育出版社', NULL, NULL, '9787040159974', 4.3, '教材：语文课程与教学论（第二版）。来源学院：文学院；课程：语文教学论。原始定价：43.8元（Worksheet!1142）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 81, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040159974');

-- 图书 380: 语言学纲要（第五版）; 来源 Worksheet!1147；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '语言学纲要（第五版）', '叶蜚声，徐通锵，王洪君，李娟，董秀芳 著', 47, 79, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '北京大学出版社', NULL, NULL, '9787301362174', 4.7, '教材：语言学纲要（第五版）。来源学院：文学院；课程：语言学概论。原始定价：79.0元（Worksheet!1147）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 60, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787301362174');

-- 图书 381: 语言学教程（第五版）; 来源 Worksheet!1153；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '语言学教程（第五版）', '胡壮麟', 29, 48, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '北京大学出版社', NULL, NULL, '9787301281932', 4.1, '教材：语言学教程（第五版）。来源学院：西语学院；课程：语言学导论。原始定价：48.0元（Worksheet!1153）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 32, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787301281932');

-- 图书 382: 原子物理学（第二版）; 来源 Worksheet!1162；分类 物理学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '原子物理学（第二版）', '褚圣麟', 24, 40, (SELECT MIN(`id`) FROM `category` WHERE `name` = '物理学'), '高等教育出版社', NULL, NULL, '9787040492217', 4.1, '教材：原子物理学（第二版）。来源学院：物理与电子工程学院；课程：原子物理学。原始定价：39.8元（Worksheet!1162）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 76, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040492217');

-- 图书 383: 运输管理 第3版; 来源 Worksheet!1169；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '运输管理 第3版', '梁金萍  齐云英', 36, 60, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '机械工业出版社', NULL, NULL, '9787111666714', 4.3, '教材：运输管理 第3版。来源学院：经济与管理学院；课程：物流运输管理。原始定价：59.8元（Worksheet!1169）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 34, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787111666714');

-- 图书 384: 证券投资学（第五版）; 来源 Worksheet!1170；分类 经济与金融
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '证券投资学（第五版）', '余学斌,黎精明', 35, 58, (SELECT MIN(`id`) FROM `category` WHERE `name` = '经济与金融'), '科学出版社', NULL, NULL, '9787030793614', 4, '教材：证券投资学（第五版）。来源学院：经济与管理学院；课程：证券投资学。原始定价：58.0元（Worksheet!1170）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 29, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787030793614');

-- 图书 385: 植物生理学（第8版）; 来源 Worksheet!1171；分类 生物与医学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '植物生理学（第8版）', '王小菁 主编', 35, 58, (SELECT MIN(`id`) FROM `category` WHERE `name` = '生物与医学'), '高等教育出版社', NULL, NULL, '9787040500448', 5, '教材：植物生理学（第8版）。来源学院：生命科学与技术学院；课程：植物生理学[讲课学时]。原始定价：58.0元（Worksheet!1171）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 27, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040500448');

-- 图书 386: 质量管理学（第四版）; 来源 Worksheet!1174；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '质量管理学（第四版）', '尤建新,邵鲁宁,李展儒', 29, 48, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '科学出版社', NULL, NULL, '9787030691682', 4.5, '教材：质量管理学（第四版）。来源学院：经济与管理学院；课程：质量管理。原始定价：48.0元（Worksheet!1174）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 67, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787030691682');

-- 图书 387: 智慧环境下的教学设计与实践; 来源 Worksheet!1175；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '智慧环境下的教学设计与实践', '吴军其 著', 59, 98, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '北京大学出版社', NULL, NULL, '9787301367353', 4.5, '教材：智慧环境下的教学设计与实践。来源学院：教育科学学院；课程：数智化教学系统设计。原始定价：98.0元（Worksheet!1175）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 26, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787301367353');

-- 图书 388: 中国当代文学发展史(修订版); 来源 Worksheet!1176；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国当代文学发展史(修订版)', '孟繁华，程光炜', 41, 68, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '北京大学出版社', NULL, NULL, '9787301194898', 4.6, '教材：中国当代文学发展史(修订版)。来源学院：文学院；课程：中国当代文学1。原始定价：68.0元（Worksheet!1176）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 23, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787301194898');

-- 图书 389: 中国共产党思想政治教育史（第三版）; 来源 Worksheet!1183；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国共产党思想政治教育史（第三版）', '《中国共产党思想政治教育史》编写组', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '高等教育出版社', NULL, NULL, '9787040652468', 4.4, '教材：中国共产党思想政治教育史（第三版）。来源学院：马克思主义学院；课程：中国共产党思想政治教育史。原始定价：59.0元（Worksheet!1183）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 25, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040652468');

-- 图书 390: 中国近代史（1840—1949）（第2版）; 来源 Worksheet!1203；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国近代史（1840—1949）（第2版）', '王先明', 47, 79, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '中国人民大学出版社', NULL, NULL, '9787300127019', 4.9, '教材：中国近代史（1840—1949）（第2版）。来源学院：马克思主义学院；课程：中国近代史。原始定价：79.0元（Worksheet!1203）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 14, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300127019');

-- 图书 391: 中国近现代史纲要（2023年版）; 来源 Worksheet!1204；分类 政治与军事
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国近现代史纲要（2023年版）', '本书编写组', 16, 26, (SELECT MIN(`id`) FROM `category` WHERE `name` = '政治与军事'), '高等教育出版社', NULL, NULL, '9787040599015', 4.6, '教材：中国近现代史纲要（2023年版）。来源学院：地理科学学院；课程：中国近现代史纲要。原始定价：26.0元（Worksheet!1204）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 100, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040599015');

-- 图书 392: 中国特色社会主义概论（第三版）; 来源 Worksheet!1300；分类 政治与军事
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国特色社会主义概论（第三版）', '田克勤', 25, 41, (SELECT MIN(`id`) FROM `category` WHERE `name` = '政治与军事'), '高等教育出版社', NULL, NULL, '9787040513639', 4.6, '教材：中国特色社会主义概论（第三版）。来源学院：马克思主义学院；课程：中国特色社会主义理论体系。原始定价：41.4元（Worksheet!1300）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 17, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040513639');

-- 图书 393: 中国文化（英文版）（第3版）; 来源 Worksheet!1304；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国文化（英文版）（第3版）', '常俊跃,霍跃红,王焱 主编', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '北京大学出版社', NULL, NULL, '9787301345450', 5, '教材：中国文化（英文版）（第3版）。来源学院：西语学院；课程：中国文化概要。原始定价：49.0元（Worksheet!1304）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 34, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787301345450');

-- 图书 394: 中国现当代文学（第二版）; 来源 Worksheet!1306；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国现当代文学（第二版）', '党秀臣 李继凯 赵学勇 王荣', 18, 30, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '高等教育出版社', NULL, NULL, '9787040316186', 4.4, '教材：中国现当代文学（第二版）。来源学院：教育科学学院；课程：中国现当代文学。原始定价：30.3元（Worksheet!1306）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 89, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040316186');

-- 图书 395: 中级财务会计（第八版）; 来源 Worksheet!1308；分类 经济与金融
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中级财务会计（第八版）', '刘永泽', 32, 54, (SELECT MIN(`id`) FROM `category` WHERE `name` = '经济与金融'), '东北财经大学出版社', NULL, NULL, '9787565452451', 4.2, '教材：中级财务会计（第八版）。来源学院：经济与管理学院；课程：中级财务会计。原始定价：53.9元（Worksheet!1308）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 91, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787565452451');

-- 图书 396: 中学俄语教师职业技能训练教程; 来源 Worksheet!1311；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中学俄语教师职业技能训练教程', '赵秋野', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '黑龙江大学出版社', NULL, NULL, '9787568605762', 4.7, '教材：中学俄语教师职业技能训练教程。来源学院：斯拉夫语学院；课程：中学俄语教学技能训练。原始定价：45.0元（Worksheet!1311）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 95, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787568605762');

-- 图书 397: 中学生物学教学论（第3版）; 来源 Worksheet!1312；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中学生物学教学论（第3版）', '刘恩山', 22, 36, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '高等教育出版社', NULL, NULL, '9787040545920', 3.9, '教材：中学生物学教学论（第3版）。来源学院：生命科学与技术学院；课程：生物教学论。原始定价：36.0元（Worksheet!1312）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 92, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040545920');

-- 图书 398: 中学数学教学技能案例精选; 来源 Worksheet!1317；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中学数学教学技能案例精选', '叶立军,王勇强,曹建军', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '科学出版社', NULL, NULL, '9787030619723', 3.7, '教材：中学数学教学技能案例精选。来源学院：数学科学学院；课程：学科教学技能训练。原始定价：49.0元（Worksheet!1317）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 57, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787030619723');

-- 图书 399: 中学数学教学设计与案例分析; 来源 Worksheet!1325；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中学数学教学设计与案例分析', '作者:杨红萍<br/>主编:闫桂琴', 22, 36, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '安徽大学出版社', NULL, NULL, '9787566408587', 3.5, '教材：中学数学教学设计与案例分析。来源学院：数学科学学院；课程：学科教学设计与案例分析。原始定价：36.0元（Worksheet!1325）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 31, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787566408587');

-- 图书 400: 中学思想政治教学设计与案例研究; 来源 Worksheet!1333；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中学思想政治教学设计与案例研究', '胡田庚', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '科学出版社', NULL, NULL, '9787030349262', 4.6, '教材：中学思想政治教学设计与案例研究。来源学院：马克思主义学院；课程：思想政治学科教学设计与实施研究。原始定价：49.0元（Worksheet!1333）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 19, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787030349262');

-- 图书 401: 中学物理教学概论（第四版）; 来源 Worksheet!1336；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中学物理教学概论（第四版）', '阎金铎 郭玉英', 19, 31, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '高等教育出版社', NULL, NULL, '9787040504859', 4.5, '教材：中学物理教学概论（第四版）。来源学院：物理与电子工程学院；课程：物理教学论。原始定价：31.0元（Worksheet!1336）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 29, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040504859');

-- 图书 402: 自然资源学原理（第三版）; 来源 Worksheet!1343；分类 环境与资源
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '自然资源学原理（第三版）', '蔡运龙', 53, 89, (SELECT MIN(`id`) FROM `category` WHERE `name` = '环境与资源'), '科学出版社', NULL, NULL, '9787030758569', 4.7, '教材：自然资源学原理（第三版）。来源学院：地理科学学院；课程：自然资源学。原始定价：89.0元（Worksheet!1343）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 20, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787030758569');

-- 图书 403: 综合英语教程 学生用书3（第四版）; 来源 Worksheet!1345；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '综合英语教程 学生用书3（第四版）', '总主编：邹为诚   副总主编：李伟英、张建琴   主编：梁晓冬', 36, 60, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '高等教育出版社', NULL, NULL, '9787040585667', 4.9, '教材：综合英语教程 学生用书3（第四版）。来源学院：文学院；课程：高级英语1。原始定价：60.0元（Worksheet!1345）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 92, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040585667');

-- 图书 404: 综合英语教程 学生用书4（第四版）; 来源 Worksheet!1348；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '综合英语教程 学生用书4（第四版）', '总主编：邹为诚   副总主编：李伟英、张建琴   主编：高育松', 39, 65, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '高等教育出版社', NULL, NULL, '9787040585650', 5, '教材：综合英语教程 学生用书4（第四版）。来源学院：文学院；课程：高级英语2。原始定价：65.0元（Worksheet!1348）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 70, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040585650');

-- 图书 405: 组合数学（原书第5版·典藏版）; 来源 Worksheet!1351；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '组合数学（原书第5版·典藏版）', '[美]理查德·A.布鲁迪（Richard A. Brualdi）', 59, 99, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '机械工业出版社', NULL, NULL, '9787111748861', 4.7, '教材：组合数学（原书第5版·典藏版）。来源学院：计算机科学与信息工程学院；课程：组合数学。原始定价：99.0元（Worksheet!1351）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 64, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787111748861');

-- 图书 406: 组织行为学（第二版）; 来源 Worksheet!1352；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '组织行为学（第二版）', '《组织行为学》编写组', 23, 39, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '高等教育出版社', NULL, NULL, '9787040639346', 3.9, '教材：组织行为学（第二版）。来源学院：经济与管理学院；课程：组织行为学。原始定价：39.0元（Worksheet!1352）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 55, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040639346');

-- 图书 407: 新起点大学英语精读教程1（新版）; 来源 Worksheet!1358；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新起点大学英语精读教程1（新版）', '刘剑英', 22, 36, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '上海外语音像出版社', NULL, NULL, '9787900486448', 4.6, '教材：新起点大学英语精读教程1（新版）。来源学院：传媒学院；课程：大学英语1。原始定价：36.0元（Worksheet!1358）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 90, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787900486448');

-- 图书 408: 新起点大学英语听力教程4; 来源 Worksheet!1359；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新起点大学英语听力教程4', '任艳', 24, 40, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '上海外语音像出版社', NULL, NULL, '9787900681737', 4, '教材：新起点大学英语听力教程4。来源学院：传媒学院；课程：大学英语4。原始定价：39.8元（Worksheet!1359）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 73, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787900681737');

-- 图书 409: 新起点大学英语精读教程3（新版）; 来源 Worksheet!1360；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新起点大学英语精读教程3（新版）', '刘剑英', 24, 40, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '上海外语音像出版社', NULL, NULL, '9787900486462', 3.8, '教材：新起点大学英语精读教程3（新版）。来源学院：传媒学院；课程：大学英语3。原始定价：39.8元（Worksheet!1360）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 58, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787900486462');

-- 图书 410: 新起点大学英语精读教程4（新版）; 来源 Worksheet!1361；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新起点大学英语精读教程4（新版）', '刘剑英', 24, 40, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '上海外语音像出版社', NULL, NULL, '9787900486479', 4.9, '教材：新起点大学英语精读教程4（新版）。来源学院：传媒学院；课程：大学英语4。原始定价：39.8元（Worksheet!1361）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 13, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787900486479');

-- 图书 411: 新起点大学英语听力教程1; 来源 Worksheet!1362；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新起点大学英语听力教程1', '刘剑英', 23, 38, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '上海外语音像出版社', NULL, NULL, '9787900681248', 3.7, '教材：新起点大学英语听力教程1。来源学院：传媒学院；课程：大学英语1。原始定价：38.0元（Worksheet!1362）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 54, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787900681248');

-- 图书 412: 新起点大学英语听力教程2; 来源 Worksheet!1363；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新起点大学英语听力教程2', '任艳', 23, 38, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '上海外语音像出版社', NULL, NULL, '9787900681256', 4.5, '教材：新起点大学英语听力教程2。来源学院：传媒学院；课程：大学英语2。原始定价：38.0元（Worksheet!1363）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 62, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787900681256');

-- 图书 413: 新起点大学英语听力教程3; 来源 Worksheet!1364；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新起点大学英语听力教程3', '刘剑英', 23, 38, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '上海外语音像出版社', NULL, NULL, '9787900681706', 3.9, '教材：新起点大学英语听力教程3。来源学院：传媒学院；课程：大学英语3。原始定价：38.0元（Worksheet!1364）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 17, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787900681706');

-- 图书 414: 新起点大学英语精读教程（2）（新版）; 来源 Worksheet!1365；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新起点大学英语精读教程（2）（新版）', '刘剑英', 21, 35, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '上海外语音像出版社', NULL, NULL, '9787900486455', 4.4, '教材：新起点大学英语精读教程（2）（新版）。来源学院：传媒学院；课程：大学英语2。原始定价：35.0元（Worksheet!1365）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 40, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787900486455');

-- 图书 415: 人工智能通识教程; 来源 Worksheet!1367；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '人工智能通识教程', '李英梅', 49, 82, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '科学出版社', NULL, NULL, '9787030861283', 4.3, '教材：人工智能通识教程。来源学院：传媒学院；课程：人工智能基础及应用（文科）。原始定价缺失或为0；模拟原价：82元。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 63, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787030861283');

-- 图书 416: 动画概论; 来源 Worksheet!1397；分类 艺术与音乐
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '动画概论', '姚桂萍', 37, 62, (SELECT MIN(`id`) FROM `category` WHERE `name` = '艺术与音乐'), '上海交通大学出版社', NULL, NULL, '9787313323545', 3.7, '教材：动画概论。来源学院：传媒学院；课程：动画概论。原始定价：62.0元（Worksheet!1397）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 30, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787313323545');

-- 图书 417: 大学通用俄语（第二版）1; 来源 Worksheet!1412；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '大学通用俄语（第二版）1', '武晓霞', 29, 48, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '高等教育出版社', NULL, NULL, '9787040573268', 4.2, '教材：大学通用俄语（第二版）1。来源学院：传媒学院；课程：大学俄语1。原始定价：48.0元（Worksheet!1412）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 24, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040573268');

-- 图书 418: 大学通用俄语（第二版）2; 来源 Worksheet!1414；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '大学通用俄语（第二版）2', '武晓霞', 53, 88, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '高等教育出版社', NULL, NULL, NULL, 3.5, '教材：大学通用俄语（第二版）2。来源学院：传媒学院；课程：大学俄语2。原始定价缺失或为0；模拟原价：88元。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 56, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE (`isbn` IS NULL OR `isbn` = '') AND `title` = '大学通用俄语（第二版）2' AND `author` = '武晓霞' AND `publisher` <=> '高等教育出版社');

-- 图书 419: 新闻学概论（第二版）; 来源 Worksheet!1422；分类 新闻与传播
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新闻学概论（第二版）', '《新闻学概论》编写组', 21, 35, (SELECT MIN(`id`) FROM `category` WHERE `name` = '新闻与传播'), '高等教育出版社', NULL, NULL, '9787040533675', 4.5, '教材：新闻学概论（第二版）。来源学院：传媒学院；课程：新闻学。原始定价：35.0元（Worksheet!1422）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 86, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040533675');

-- 图书 420: 新视野大学英语（第四版）读写教程1（思政智慧版）; 来源 Worksheet!1423；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新视野大学英语（第四版）读写教程1（思政智慧版）', '郑树棠', 42, 70, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521343083', 3.7, '教材：新视野大学英语（第四版）读写教程1（思政智慧版）。来源学院：传媒学院；课程：大学英语1。原始定价：69.9元（Worksheet!1423）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 91, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521343083');

-- 图书 421: 新视野大学英语（第四版）读写教程3（思政智慧版）; 来源 Worksheet!1424；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新视野大学英语（第四版）读写教程3（思政智慧版）', '郑树棠', 44, 73, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521343106', 4.6, '教材：新视野大学英语（第四版）读写教程3（思政智慧版）。来源学院：传媒学院；课程：大学英语3。原始定价：72.9元（Worksheet!1424）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 31, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521343106');

-- 图书 422: 新视野大学英语（第四版）读写教程4（思政智慧版）; 来源 Worksheet!1425；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新视野大学英语（第四版）读写教程4（思政智慧版）', '郑树棠', 44, 73, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521343113', 3.6, '教材：新视野大学英语（第四版）读写教程4（思政智慧版）。来源学院：传媒学院；课程：大学英语4。原始定价：72.9元（Worksheet!1425）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 39, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521343113');

-- 图书 423: 新视野大学英语（第四版）综合训练3; 来源 Worksheet!1426；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新视野大学英语（第四版）综合训练3', '郑树棠', 24, 40, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521344516', 4.3, '教材：新视野大学英语（第四版）综合训练3。来源学院：传媒学院；课程：大学英语3。原始定价：39.9元（Worksheet!1426）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 74, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521344516');

-- 图书 424: 新视野大学英语（第四版）综合训练4; 来源 Worksheet!1427；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新视野大学英语（第四版）综合训练4', '郑树棠', 24, 40, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521344707', 4.2, '教材：新视野大学英语（第四版）综合训练4。来源学院：传媒学院；课程：大学英语4。原始定价：39.9元（Worksheet!1427）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 16, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521344707');

-- 图书 425: 新视野大学英语（第四版）综合训练1; 来源 Worksheet!1428；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新视野大学英语（第四版）综合训练1', '郑树棠', 24, 40, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521344653', 5, '教材：新视野大学英语（第四版）综合训练1。来源学院：传媒学院；课程：大学英语1。原始定价：39.9元（Worksheet!1428）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 66, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521344653');

-- 图书 426: 新视野大学英语（第四版）综合训练2; 来源 Worksheet!1429；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新视野大学英语（第四版）综合训练2', '郑树棠', 24, 40, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521345049', 4.3, '教材：新视野大学英语（第四版）综合训练2。来源学院：传媒学院；课程：大学英语2。原始定价：39.9元（Worksheet!1429）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 82, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521345049');

-- 图书 427: 普通地质学; 来源 Worksheet!1483；分类 地理与地球科学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '普通地质学', '舒良树', 30, 50, (SELECT MIN(`id`) FROM `category` WHERE `name` = '地理与地球科学'), '地质出版社', NULL, NULL, '9787116123892', 4.9, '教材：普通地质学。来源学院：地理科学学院；课程：普通地质学。原始定价：50.0元（Worksheet!1483）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 73, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787116123892');

-- 图书 428: 日语综合教程（5）; 来源 Worksheet!1548；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '日语综合教程（5）', '陆静华 著', 22, 36, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '上海外语教育出版社', NULL, NULL, '9787544600842', 4.4, '教材：日语综合教程（5）。来源学院：东语学院；课程：高级日语1。原始定价：36.0元（Worksheet!1548）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 14, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787544600842');

-- 图书 429: 新编日语 第4册(重排本); 来源 Worksheet!1549；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新编日语 第4册(重排本)', '周平，陈小芬', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '上海外语教育出版社', NULL, NULL, '9787544640435', 4.2, '教材：新编日语 第4册(重排本)。来源学院：东语学院；课程：基础日语4。原始定价：45.0元（Worksheet!1549）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 53, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787544640435');

-- 图书 430: 标准商务日语听力(第二册）; 来源 Worksheet!1554；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '标准商务日语听力(第二册）', '宫伟', 22, 36, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787513534932', 3.5, '教材：标准商务日语听力(第二册）。来源学院：东语学院；课程：日语视听说2（B）。原始定价：36.0元（Worksheet!1554）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 12, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787513534932');

-- 图书 431: 宪法学（第二版）（马克思主义理论研究和建设工程重点教材）; 来源 Worksheet!1575；分类 法律
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '宪法学（第二版）（马克思主义理论研究和建设工程重点教材）', '《宪法学》编写组', 29, 48, (SELECT MIN(`id`) FROM `category` WHERE `name` = '法律'), '高等教育出版社', NULL, NULL, '9787040526219', 4.2, '教材：宪法学（第二版）（马克思主义理论研究和建设工程重点教材）。来源学院：法学院；课程：宪法学。原始定价：47.8元（Worksheet!1575）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 73, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040526219');

-- 图书 432: 民法学(第二版)上、下册; 来源 Worksheet!1581；分类 法律
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '民法学(第二版)上、下册', '《民法学》编写组', 69, 115, (SELECT MIN(`id`) FROM `category` WHERE `name` = '法律'), '高等教育出版社', NULL, NULL, '9787040582710', 3.8, '教材：民法学(第二版)上、下册。来源学院：法学院；课程：民法学（总论）。原始定价：115.0元（Worksheet!1581）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 43, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040582710');

-- 图书 433: 走遍俄罗斯1; 来源 Worksheet!1605；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '走遍俄罗斯1', '安东诺娃', 26, 43, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787560069081', 4.8, '教材：走遍俄罗斯1。来源学院：国际美术学院；课程：大学俄语1（国际美术）。原始定价：42.9元（Worksheet!1605）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 15, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787560069081');

-- 图书 434: 新一代大学日语（第二册）; 来源 Worksheet!1610；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新一代大学日语（第二册）', '杨峻，费晓东，田昊等', 41, 68, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521339833', 3.7, '教材：新一代大学日语（第二册）。来源学院：国际美术学院；课程：大学日语3。原始定价：68.0元（Worksheet!1610）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 29, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521339833');

-- 图书 435: 无机化学实验(第4版); 来源 Worksheet!1615；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '无机化学实验(第4版)', '北京师范大学等', 20, 33, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '高等教育出版社', NULL, NULL, '9787040398991', 4.4, '教材：无机化学实验(第4版)。来源学院：化学化工学院；课程：无机化学实验1。原始定价：33.0元（Worksheet!1615）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 44, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040398991');

-- 图书 436: 化工制图（第二版）（吕安吉）; 来源 Worksheet!1621；分类 工程技术
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '化工制图（第二版）（吕安吉）', '吕安吉', 41, 68, (SELECT MIN(`id`) FROM `category` WHERE `name` = '工程技术'), '化学工业出版社', NULL, NULL, '9787122357182', 4.6, '教材：化工制图（第二版）（吕安吉）。来源学院：化学化工学院；课程：工程制图（26级材料）。原始定价：68.0元（Worksheet!1621）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 71, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787122357182');

-- 图书 437: 高等数学 第八版 下册; 来源 Worksheet!1627；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '高等数学 第八版 下册', '同济大学数学科学学院', 28, 47, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '高等教育出版社', NULL, NULL, '9787040588682', 5, '教材：高等数学 第八版 下册。来源学院：化学化工学院；课程：高等数学2。原始定价：46.5元（Worksheet!1627）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 79, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040588682');

-- 图书 438: 简明无机化学（胡军）（第二版）; 来源 Worksheet!1642；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '简明无机化学（胡军）（第二版）', '胡军、夏盛杰、倪哲明  主编', 24, 40, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '化学工业出版社', NULL, NULL, '9787122455055', 3.5, '教材：简明无机化学（胡军）（第二版）。来源学院：化学化工学院；课程：无机化学（26级材料）。原始定价：39.8元（Worksheet!1642）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 46, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787122455055');

-- 图书 439: 有机化学（第七版）上册; 来源 Worksheet!1644；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '有机化学（第七版）上册', '李景宁 汪朝阳 主编 杨定乔 潘玲 副主编', 34, 57, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '高等教育出版社', NULL, NULL, '9787040642773', 4.2, '教材：有机化学（第七版）上册。来源学院：化学化工学院；课程：有机化学1。原始定价：57.0元（Worksheet!1644）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 84, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040642773');

-- 图书 440: 有机化学实验（第六版）; 来源 Worksheet!1646；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '有机化学实验（第六版）', '主编 曾和平 副主编 赵蓓 李姝慧 李兴奇 曾功昶', 23, 39, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '高等教育出版社', NULL, NULL, '9787040656848', 3.7, '教材：有机化学实验（第六版）。来源学院：化学化工学院；课程：有机化学实验1。原始定价：39.0元（Worksheet!1646）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 41, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040656848');

-- 图书 441: 无机化学  上册; 来源 Worksheet!1654；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '无机化学  上册', '北京师范大学   华中师范大学   南京师范大学', 29, 48, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '高等教育出版社', NULL, NULL, '9787040544510', 4.7, '教材：无机化学  上册。来源学院：化学化工学院；课程：无机化学1。原始定价：48.0元（Worksheet!1654）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 46, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040544510');

-- 图书 442: 无机化学; 来源 Worksheet!1655；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '无机化学', '北京师范大学 等', 15, 25, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '高等教育出版社', NULL, NULL, '9787040552225', 5, '教材：无机化学。来源学院：化学化工学院；课程：无机化学1。原始定价：25.0元（Worksheet!1655）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 68, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040552225');

-- 图书 443: 分析化学; 来源 Worksheet!1702；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '分析化学', '柴逸峰 邸欣', 37, 62, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '人民卫生出版社', NULL, NULL, '9787117223652', 3.7, '教材：分析化学。来源学院：化学化工学院；课程：分析化学(26级制药)。原始定价：62.0元（Worksheet!1702）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 88, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787117223652');

-- 图书 444: 无机化学（第8版）; 来源 Worksheet!1711；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '无机化学（第8版）', '杨晓达', 41, 68, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '人民卫生出版社', NULL, NULL, '9787117332262', 4.1, '教材：无机化学（第8版）。来源学院：化学化工学院；课程：无机化学。原始定价：68.0元（Worksheet!1711）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 33, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787117332262');

-- 图书 445: 有机化学 （第9版）; 来源 Worksheet!1713；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '有机化学 （第9版）', '陆涛', 59, 98, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '人民卫生出版社', NULL, NULL, '9787117332552', 4.1, '教材：有机化学 （第9版）。来源学院：化学化工学院；课程：有机化学（26级制药）。原始定价：98.0元（Worksheet!1713）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 99, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787117332552');

-- 图书 446: 工程制图; 来源 Worksheet!1727；分类 工程技术
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '工程制图', '韩静', 52, 86, (SELECT MIN(`id`) FROM `category` WHERE `name` = '工程技术'), '人民卫生出版社', NULL, NULL, '9787117351836', 3.8, '教材：工程制图。来源学院：化学化工学院；课程：工程制图（26级制药）。原始定价：86.0元（Worksheet!1727）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 19, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787117351836');

-- 图书 447: 新一代大学日语（第一册）; 来源 Worksheet!1857；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新一代大学日语（第一册）', '杨峻，单文垠，张元卉等', 41, 68, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521338348', 4.8, '教材：新一代大学日语（第一册）。来源学院：计算机科学与信息工程学院；课程：大学日语1。原始定价：68.0元（Worksheet!1857）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 63, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521338348');

-- 图书 448: 普通心理学(第6版); 来源 Worksheet!1959；分类 心理学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '普通心理学(第6版)', '彭聃龄', 53, 88, (SELECT MIN(`id`) FROM `category` WHERE `name` = '心理学'), '北京师范大学出版社', NULL, NULL, '9787303289479', 3.5, '教材：普通心理学(第6版)。来源学院：教育科学学院；课程：普通心理学。原始定价：88.0元（Worksheet!1959）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 91, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787303289479');

-- 图书 449: 课程与教学论基础.2版; 来源 Worksheet!1972；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '课程与教学论基础.2版', '潘洪建, 陈云奔, 编著', 33, 55, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '江苏大学出版社', NULL, NULL, '9787568414463', 4, '教材：课程与教学论基础.2版。来源学院：教育科学学院；课程：课程设计与评价。原始定价：55.0元（Worksheet!1972）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 38, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787568414463');

-- 图书 450: 微积分（第五版）; 来源 Worksheet!2091；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '微积分（第五版）', '赵树嫄', 35, 58, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '中国人民大学出版社', NULL, NULL, '9787300296517', 3.7, '教材：微积分（第五版）。来源学院：经济与管理学院；课程：高等数学C1。原始定价：58.0元（Worksheet!2091）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 15, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787300296517');

-- 图书 451: 社会保障概论; 来源 Worksheet!2108；分类 社会学与社会保障
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '社会保障概论', '《社会保障概论》编写组', 28, 47, (SELECT MIN(`id`) FROM `category` WHERE `name` = '社会学与社会保障'), '高等教育出版社', NULL, NULL, '9787040510713', 3.6, '教材：社会保障概论。来源学院：经济与管理学院；课程：社会保障概论。原始定价：47.2元（Worksheet!2108）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 14, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040510713');

-- 图书 452: 商务礼仪实用教程; 来源 Worksheet!2131；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '商务礼仪实用教程', '袁涤非', 18, 30, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '高等教育出版社', NULL, NULL, '9787040455250', 3.5, '教材：商务礼仪实用教程。来源学院：经济与管理学院；课程：商务礼仪。原始定价：29.8元（Worksheet!2131）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 30, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040455250');

-- 图书 453: 劳动与社会保障法学（第二版）; 来源 Worksheet!2132；分类 法律
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '劳动与社会保障法学（第二版）', '《劳动与社会保障法学》编写组', 26, 44, (SELECT MIN(`id`) FROM `category` WHERE `name` = '法律'), '高等教育出版社', NULL, NULL, '9787040500998', 3.5, '教材：劳动与社会保障法学（第二版）。来源学院：经济与管理学院；课程：劳动法。原始定价：44.0元（Worksheet!2132）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 12, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040500998');

-- 图书 454: 管理学; 来源 Worksheet!2133；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '管理学', '《管理学》编写组', 29, 48, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '高等教育出版社', NULL, NULL, '9787040458329', 4.3, '教材：管理学。来源学院：经济与管理学院；课程：管理学。原始定价：48.0元（Worksheet!2133）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 20, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040458329');

-- 图书 455: 统计数据分析基础; 来源 Worksheet!2146；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '统计数据分析基础', '王晓燕、刘文锦、罗秀琴', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '清华大学出版社', NULL, NULL, '9787302640158', 4.8, '教材：统计数据分析基础。来源学院：经济与管理学院；课程：数据统计与 MWORKS软件应用。原始定价：59.0元（Worksheet!2146）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 55, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302640158');

-- 图书 456: 新编现代公文写作与范例大全（第3版）; 来源 Worksheet!2153；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新编现代公文写作与范例大全（第3版）', '罗浩', 42, 70, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '清华大学出版社', NULL, NULL, '9787302656104', 4.8, '教材：新编现代公文写作与范例大全（第3版）。来源学院：经济与管理学院；课程：公务文书规范。原始定价：69.8元（Worksheet!2153）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 53, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302656104');

-- 图书 457: 国际商务礼仪（第2版）; 来源 Worksheet!2184；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '国际商务礼仪（第2版）', '吕彦云 主编 崔月慧 李慧男 高鹤 何悦桐 副主编', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '清华大学出版社', NULL, NULL, '9787302549314', 4.6, '教材：国际商务礼仪（第2版）。来源学院：经济与管理学院；课程：国际商务礼仪。原始定价：45.0元（Worksheet!2184）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 96, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302549314');

-- 图书 458: 商品学（第二版）; 来源 Worksheet!2186；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '商品学（第二版）', '陈文汉', 32, 54, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '人民邮电出版社', NULL, NULL, '9787115567338', 4, '教材：商品学（第二版）。来源学院：经济与管理学院；课程：商品学。原始定价：54.0元（Worksheet!2186）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 52, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787115567338');

-- 图书 459: 企业战略管理(第四版); 来源 Worksheet!2208；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '企业战略管理(第四版)', '蓝海林等', 29, 48, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '科学出版社', NULL, NULL, '9787030705525', 5, '教材：企业战略管理(第四版)。来源学院：经济与管理学院；课程：战略管理。原始定价：48.0元（Worksheet!2208）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 32, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787030705525');

-- 图书 460: 物流学概论（第六版）; 来源 Worksheet!2218；分类 管理与物流
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '物流学概论（第六版）', '崔介何 编著', 47, 79, (SELECT MIN(`id`) FROM `category` WHERE `name` = '管理与物流'), '北京大学出版社', NULL, NULL, '9787301345986', 3.9, '教材：物流学概论（第六版）。来源学院：经济与管理学院；课程：物流学概论。原始定价：79.0元（Worksheet!2218）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 60, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787301345986');

-- 图书 461: 中国古代史(下册); 来源 Worksheet!2334；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国古代史(下册)', '朱绍侯，齐涛', 44, 73, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '福建人民出版社', NULL, NULL, '9787211061631', 3.5, '教材：中国古代史(下册)。来源学院：历史文化学院；课程：中国古代史2。原始定价：73.0元（Worksheet!2334）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 94, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787211061631');

-- 图书 462: 普通高中历史课程标准（2017年版2020年修订）; 来源 Worksheet!2339；分类 教育与教学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '普通高中历史课程标准（2017年版2020年修订）', '编者:人民教育出版社<br/>责编:李卿', 9, 15, (SELECT MIN(`id`) FROM `category` WHERE `name` = '教育与教学'), '人民教育出版社', NULL, NULL, '9787107346743', 3.7, '教材：普通高中历史课程标准（2017年版2020年修订）。来源学院：历史文化学院；课程：历史课程标准与教材研究。原始定价：15.1元（Worksheet!2339）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 55, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787107346743');

-- 图书 463: 中国古代史(上册); 来源 Worksheet!2340；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国古代史(上册)', '朱绍侯，齐涛', 44, 73, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '福建人民出版社', NULL, NULL, '9787211061518', 3.6, '教材：中国古代史(上册)。来源学院：历史文化学院；课程：中国古代史1。原始定价：73.0元（Worksheet!2340）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 10, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787211061518');

-- 图书 464: 新编旅游地学原理; 来源 Worksheet!2401；分类 旅游与酒店
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新编旅游地学原理', '辛建荣', 36, 60, (SELECT MIN(`id`) FROM `category` WHERE `name` = '旅游与酒店'), '清华大学出版社', NULL, NULL, '9787302547631', 3.5, '教材：新编旅游地学原理。来源学院：历史文化学院；课程：旅游地理。原始定价：59.8元（Worksheet!2401）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 69, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302547631');

-- 图书 465: 中国旅游资源学（第2版）; 来源 Worksheet!2402；分类 旅游与酒店
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国旅游资源学（第2版）', '陈福义', 19, 32, (SELECT MIN(`id`) FROM `category` WHERE `name` = '旅游与酒店'), '中国旅游出版社', NULL, NULL, '9787503221583', 4.7, '教材：中国旅游资源学（第2版）。来源学院：历史文化学院；课程：中国旅游资源。原始定价：32.0元（Worksheet!2402）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 40, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787503221583');

-- 图书 466: 旅游景区管理(第四版); 来源 Worksheet!2428；分类 旅游与酒店
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '旅游景区管理(第四版)', '郭亚军 编著', 24, 40, (SELECT MIN(`id`) FROM `category` WHERE `name` = '旅游与酒店'), '高等教育出版社', NULL, NULL, '9787040659832', 4.1, '教材：旅游景区管理(第四版)。来源学院：历史文化学院；课程：旅游景区管理。原始定价：40.3元（Worksheet!2428）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 76, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040659832');

-- 图书 467: 高等代数(第五版); 来源 Worksheet!2864；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '高等代数(第五版)', '张禾瑞 郝鈵新', 19, 32, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '高等教育出版社', NULL, NULL, '9787040214659', 4.6, '教材：高等代数(第五版)。来源学院：数学科学学院；课程：高等代数1。原始定价：31.7元（Worksheet!2864）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 43, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040214659');

-- 图书 468: 数学分析 第六版 （上册）; 来源 Worksheet!2883；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '数学分析 第六版 （上册）', '华东师范大学数学科学学院', 30, 50, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '高等教育出版社', NULL, NULL, '9787040653076', 4.6, '教材：数学分析 第六版 （上册）。来源学院：数学科学学院；课程：数学分析1。原始定价：49.8元（Worksheet!2883）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 21, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040653076');

-- 图书 469: 数学分析 第六版（下册）; 来源 Worksheet!2884；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '数学分析 第六版（下册）', '华东师范大学数学科学学院', 31, 52, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '高等教育出版社', NULL, NULL, '9787040654622', 3.6, '教材：数学分析 第六版（下册）。来源学院：数学科学学院；课程：数学分析2。原始定价：51.8元（Worksheet!2884）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 50, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040654622');

-- 图书 470: 新概念英语1; 来源 Worksheet!2984；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新概念英语1', '作者:(英)亚历山大//何其莘', 24, 40, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521302004', 4.3, '教材：新概念英语1。来源学院：斯拉夫语学院；课程：第二外语1（俄语生）。原始定价：39.9元（Worksheet!2984）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 67, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521302004');

-- 图书 471: 波兰; 来源 Worksheet!3006；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '波兰', '文有仁/单樨', 15, 25, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '重庆出版社', NULL, NULL, '9787536685666', 3.8, '教材：波兰。来源学院：斯拉夫语学院；课程：波兰概况。原始定价：25.2元（Worksheet!3006）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 80, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787536685666');

-- 图书 472: 波兰语语法; 来源 Worksheet!3007；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '波兰语语法', '李金涛', 18, 30, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, NULL, 3.5, '教材：波兰语语法。来源学院：斯拉夫语学院；课程：波兰语语法2。原始定价缺失或为0；模拟原价：30元。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 32, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE (`isbn` IS NULL OR `isbn` = '') AND `title` = '波兰语语法' AND `author` = '李金涛' AND `publisher` <=> '外语教学与研究出版社');

-- 图书 473: 中国文化概论（第3版）; 来源 Worksheet!3085；分类 历史与文化
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国文化概论（第3版）', '张岱年、方克立', 30, 50, (SELECT MIN(`id`) FROM `category` WHERE `name` = '历史与文化'), '北京师范大学出版社', NULL, NULL, '9787303292936', 4.6, '教材：中国文化概论（第3版）。来源学院：文学院；课程：中国文化。原始定价：49.8元（Worksheet!3085）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 97, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787303292936');

-- 图书 474: 公文写作教程（第二版）; 来源 Worksheet!3168；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '公文写作教程（第二版）', '岳海翔', 18, 29, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '高等教育出版社', NULL, NULL, '9787040365658', 4.5, '教材：公文写作教程（第二版）。来源学院：文学院；课程：公文写作。原始定价：29.3元（Worksheet!3168）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 78, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040365658');

-- 图书 475: 创意写作：AI辅助版; 来源 Worksheet!3198；分类 文学与写作
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '创意写作：AI辅助版', '胡伟 武小宇 王学东', 43, 72, (SELECT MIN(`id`) FROM `category` WHERE `name` = '文学与写作'), '语文出版社', NULL, NULL, NULL, 4.1, '教材：创意写作：AI辅助版。来源学院：文学院；课程：AI应用与写作。原始定价缺失或为0；模拟原价：72元。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 93, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE (`isbn` IS NULL OR `isbn` = '') AND `title` = '创意写作：AI辅助版' AND `author` = '胡伟 武小宇 王学东' AND `publisher` <=> '语文出版社');

-- 图书 476: 新编大学物理教程; 来源 Worksheet!3200；分类 物理学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新编大学物理教程', '黄亦斌,龚勇清', 23, 39, (SELECT MIN(`id`) FROM `category` WHERE `name` = '物理学'), '科学出版社', NULL, NULL, '9787030511409', 4.7, '教材：新编大学物理教程。来源学院：物理与电子工程学院；课程：大学物理。原始定价：39.0元（Worksheet!3200）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 35, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787030511409');

-- 图书 477: 电路分析基础（第5版）（上册）（新封面）; 来源 Worksheet!3201；分类 电子与通信
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '电路分析基础（第5版）（上册）（新封面）', '李瀚荪  著，王业亮 邓小英 修订', 23, 39, (SELECT MIN(`id`) FROM `category` WHERE `name` = '电子与通信'), '高等教育出版社', NULL, NULL, '9787040470130', 4.4, '教材：电路分析基础（第5版）（上册）（新封面）。来源学院：物理与电子工程学院；课程：电路分析基础。原始定价：38.6元（Worksheet!3201）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 73, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040470130');

-- 图书 478: 电路分析基础（第5版）（下册）（新封面）; 来源 Worksheet!3202；分类 电子与通信
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '电路分析基础（第5版）（下册）（新封面）', '李瀚荪  著，王业亮 邓小英 修订', 20, 33, (SELECT MIN(`id`) FROM `category` WHERE `name` = '电子与通信'), '高等教育出版社', NULL, NULL, '9787040470147', 4.7, '教材：电路分析基础（第5版）（下册）（新封面）。来源学院：物理与电子工程学院；课程：电路分析基础。原始定价：33.4元（Worksheet!3202）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 65, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040470147');

-- 图书 479: 高等数学（第二册）（第五版）; 来源 Worksheet!3209；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '高等数学（第二册）（第五版）', '四川大学数学学院高等数学教研室', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '高等教育出版社', NULL, NULL, '9787040534474', 4.7, '教材：高等数学（第二册）（第五版）。来源学院：物理与电子工程学院；课程：高等数学A2。原始定价：49.0元（Worksheet!3209）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 93, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040534474');

-- 图书 480: C语言程序设计（慕课版）; 来源 Worksheet!3210；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT 'C语言程序设计（慕课版）', '王曙燕', 41, 68, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '西安电子科技大学出版社', NULL, NULL, '9787560663692', 4.9, '教材：C语言程序设计（慕课版）。来源学院：物理与电子工程学院；课程：人工智能基础及应用（理工科）。原始定价：68.0元（Worksheet!3210）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 54, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787560663692');

-- 图书 481: 高等数学（第一册）（第五版）; 来源 Worksheet!3211；分类 数学与统计
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '高等数学（第一册）（第五版）', '四川大学数学学院高等数学教研室', 23, 38, (SELECT MIN(`id`) FROM `category` WHERE `name` = '数学与统计'), '高等教育出版社', NULL, NULL, '9787040534481', 4.5, '教材：高等数学（第一册）（第五版）。来源学院：物理与电子工程学院；课程：高等数学A1。原始定价：38.3元（Worksheet!3211）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 81, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040534481');

-- 图书 482: 电磁学（第四版）; 来源 Worksheet!3226；分类 物理学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '电磁学（第四版）', '赵凯华 陈熙谋', 40, 67, (SELECT MIN(`id`) FROM `category` WHERE `name` = '物理学'), '高等教育出版社', NULL, NULL, '9787040499711', 4.7, '教材：电磁学（第四版）。来源学院：物理与电子工程学院；课程：电磁学。原始定价：67.0元（Worksheet!3226）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 46, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040499711');

-- 图书 483: 力学（第四版）; 来源 Worksheet!3227；分类 物理学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '力学（第四版）', '张汉壮', 28, 47, (SELECT MIN(`id`) FROM `category` WHERE `name` = '物理学'), '高等教育出版社', NULL, NULL, '9787040525380', 4.3, '教材：力学（第四版）。来源学院：物理与电子工程学院；课程：力学。原始定价：47.2元（Worksheet!3227）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 81, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040525380');

-- 图书 484: 新概念物理教程 光学(第二版); 来源 Worksheet!3233；分类 物理学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新概念物理教程 光学(第二版)', '赵凯华', 26, 43, (SELECT MIN(`id`) FROM `category` WHERE `name` = '物理学'), '高等教育出版社', NULL, NULL, '9787040513080', 4.4, '教材：新概念物理教程 光学(第二版)。来源学院：物理与电子工程学院；课程：光学。原始定价：42.8元（Worksheet!3233）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 43, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040513080');

-- 图书 485: 物理学导论（第四版）; 来源 Worksheet!3236；分类 物理学
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '物理学导论（第四版）', '张汉壮、倪牟翠、王磊', 28, 47, (SELECT MIN(`id`) FROM `category` WHERE `name` = '物理学'), '高等教育出版社', NULL, NULL, '9787040579291', 3.8, '教材：物理学导论（第四版）。来源学院：物理与电子工程学院；课程：物理学史。原始定价：46.6元（Worksheet!3236）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 77, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040579291');

-- 图书 486: 科学计算语言Julia及MWORKS实践; 来源 Worksheet!3249；分类 计算机与人工智能
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '科学计算语言Julia及MWORKS实践', '许承东', 41, 69, (SELECT MIN(`id`) FROM `category` WHERE `name` = '计算机与人工智能'), '电子工业出版社', NULL, NULL, '9787121469312', 5, '教材：科学计算语言Julia及MWORKS实践。来源学院：物理与电子工程学院；课程：MWORKS。原始定价：69.0元（Worksheet!3249）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 38, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787121469312');

-- 图书 487: 大学化学实验（第3版）; 来源 Worksheet!3283；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '大学化学实验（第3版）', '南京大学大学化学实验教学组', 23, 38, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '高等教育出版社', NULL, NULL, '9787040494730', 4.6, '教材：大学化学实验（第3版）。来源学院：物理与电子工程学院；课程：大学化学实验。原始定价：38.4元（Worksheet!3283）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 31, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040494730');

-- 图书 488: 新大学化学（第四版）; 来源 Worksheet!3284；分类 化学与材料
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新大学化学（第四版）', '周伟红,曲保中', 35, 58, (SELECT MIN(`id`) FROM `category` WHERE `name` = '化学与材料'), '科学出版社', NULL, NULL, '9787030585776', 4.8, '教材：新大学化学（第四版）。来源学院：物理与电子工程学院；课程：大学化学。原始定价：58.0元（Worksheet!3284）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 30, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787030585776');

-- 图书 489: 法语综合教程（第二版）学生用书1; 来源 Worksheet!3307；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '法语综合教程（第二版）学生用书1', '编者:陆焕//王海洲<br/>责编:胡怡纯<br/>总主编:曹德明', 35, 59, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '上海外语教育出版社', NULL, NULL, '9787544665698', 4, '教材：法语综合教程（第二版）学生用书1。来源学院：西语学院；课程：基础法语1。原始定价：59.0元（Worksheet!3307）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 54, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787544665698');

-- 图书 490: 博采英语 阅读 2（第二版）; 来源 Worksheet!3312；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '博采英语 阅读 2（第二版）', '岳好平, 杨常倩, 主编', 25, 41, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '清华大学出版社', NULL, NULL, '9787302357728', 4.6, '教材：博采英语 阅读 2（第二版）。来源学院：西语学院；课程：英语阅读2。原始定价：41.0元（Worksheet!3312）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 24, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787302357728');

-- 图书 491: 英语初级听力; 来源 Worksheet!3313；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '英语初级听力', '北京外国语大学  何其莘', 15, 25, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787560006450', 4.8, '教材：英语初级听力。来源学院：西语学院；课程：英语听力1。原始定价：24.9元（Worksheet!3313）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 28, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787560006450');

-- 图书 492: 现代大学英语精读2（第三版）; 来源 Worksheet!3314；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '现代大学英语精读2（第三版）', '杨立民', 38, 63, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '外语教学与研究出版社', NULL, NULL, '9787521331899', 3.8, '教材：现代大学英语精读2（第三版）。来源学院：西语学院；课程：综合英语2。原始定价：63.0元（Worksheet!3314）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 16, 'new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787521331899');

-- 图书 493: 新编英语语法教程（第6版）学生用书; 来源 Worksheet!3318；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新编英语语法教程（第6版）学生用书', '戴炜栋，章振邦', 39, 65, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '上海外语教育出版社', NULL, NULL, '9787544649094', 4.5, '教材：新编英语语法教程（第6版）学生用书。来源学院：西语学院；课程：英语语法。原始定价：65.0元（Worksheet!3318）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 54, 'fair', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787544649094');

-- 图书 494: 新世纪商务英语专业本科系列教材（第2版）商务英语视听说教程1学生用书; 来源 Worksheet!3319；分类 语言与外语
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '新世纪商务英语专业本科系列教材（第2版）商务英语视听说教程1学生用书', '姜荷梅主编', 29, 49, (SELECT MIN(`id`) FROM `category` WHERE `name` = '语言与外语'), '上海外语教育出版社', NULL, NULL, '9787544646253', 4.2, '教材：新世纪商务英语专业本科系列教材（第2版）商务英语视听说教程1学生用书。来源学院：西语学院；课程：商务英语视听说1。原始定价：49.0元（Worksheet!3319）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 39, 'like-new', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787544646253');

-- 图书 495: 中国音乐史; 来源 Worksheet!3901；分类 艺术与音乐
INSERT INTO `book` (`title`, `author`, `price`, `original_price`, `category_id`, `publisher`, `publish_year`, `pages`, `isbn`, `rating`, `description`, `stock`, `book_condition`, `image`)
SELECT '中国音乐史', '《中国音乐史》编写组', 27, 45, (SELECT MIN(`id`) FROM `category` WHERE `name` = '艺术与音乐'), '高等教育出版社', NULL, NULL, '9787040576610', 4.3, '教材：中国音乐史。来源学院：音乐学院；课程：中国音乐史2。原始定价：45.0元（Worksheet!3901）。售价为计价基数六折四舍五入的整数元；库存、评分、品相均为模拟数据。', 84, 'good', NULL
WHERE NOT EXISTS (SELECT 1 FROM `book` WHERE `isbn` = '9787040576610');

COMMIT;
