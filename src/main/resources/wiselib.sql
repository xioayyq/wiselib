-- 创建数据库
CREATE DATABASE IF NOT EXISTS wiselib DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE wiselib;

-- ====================== 1. 用户表 ======================
DROP TABLE IF EXISTS user;
CREATE TABLE user
(
    id          bigint auto_increment comment '主键ID' primary key,
    name        varchar(50)                        not null comment '用户名',
    email       varchar(100)                       not null comment '邮箱（唯一）',
    password    varchar(100)                       not null comment '密码 ',
    create_time datetime default CURRENT_TIMESTAMP null comment '创建时间',
    update_time datetime default CURRENT_TIMESTAMP null on update CURRENT_TIMESTAMP comment '更新时间',
    role        tinyint  default 0                 not null comment '0=普通用户 1=管理员',
    avatar      varchar(255)                       null comment '用户头像访问路径',
    school      varchar(100)                       null comment '学校',
    major       varchar(100)                       null comment '专业',
    grade       smallint unsigned                  null comment '入学年份，例如2024表示2024级',
    constraint email unique (email)
) comment '用户表' charset = utf8mb4;
create index idx_email on user (email);

-- ====================== 2. 图书表 ======================
DROP TABLE IF EXISTS book;
CREATE TABLE book (
                      id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
                      title VARCHAR(255) NOT NULL COMMENT '书名',
                      author VARCHAR(100) NOT NULL COMMENT '作者',
                      price INT NOT NULL COMMENT '售价',
                      original_price INT COMMENT '原价',
                      category_id BIGINT COMMENT '分类ID',
                      publisher VARCHAR(100) COMMENT '出版社',
                      publish_year INT COMMENT '出版年份',
                      pages INT COMMENT '页数',
                      isbn VARCHAR(50) COMMENT 'ISBN编号',
                      rating DECIMAL(2,1) COMMENT '评分',
                      description TEXT COMMENT '书籍简介',
                      stock INT DEFAULT 0 COMMENT '库存',
                      book_condition VARCHAR(50) COMMENT '品相',
                      image VARCHAR(255) COMMENT '封面图片',
                      create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                      update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='图书表';

-- ====================== 3. 分类表 ======================
DROP TABLE IF EXISTS category;
CREATE TABLE category (
                          id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
                          name VARCHAR(100) NOT NULL COMMENT '分类名称',
                          sort INT DEFAULT 0 COMMENT '排序',
                          create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                          update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='图书分类表';

-- ====================== 4. 地址表 ======================
DROP TABLE IF EXISTS address;
CREATE TABLE address (
                         id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
                         user_id BIGINT NOT NULL COMMENT '用户id',
                         consignee VARCHAR(50) NOT NULL COMMENT '收货人',
                         phone VARCHAR(20) NOT NULL COMMENT '手机号',
                         province VARCHAR(50) COMMENT '省',
                         city VARCHAR(50) COMMENT '市',
                         district VARCHAR(50) COMMENT '区',
                         detail VARCHAR(255) NOT NULL COMMENT '详细地址',
                         is_default TINYINT DEFAULT 0 COMMENT '是否默认 0否 1是',
                         create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                         update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='地址表';

-- ====================== 5. 购物车表 ======================
DROP TABLE IF EXISTS shopping_cart;
CREATE TABLE shopping_cart (
                               id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
                               user_id BIGINT NOT NULL COMMENT '用户id',
                               book_id BIGINT NOT NULL COMMENT '图书id',
                               quantity INT NOT NULL DEFAULT 1 COMMENT '数量',
                               create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                               update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='购物车表';

-- ====================== 6. 订单表 ======================
DROP TABLE IF EXISTS order;
CREATE TABLE order (
                        id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '订单id',
                        order_num VARCHAR(50) NOT NULL COMMENT '订单号',
                        user_id BIGINT NOT NULL COMMENT '用户id',
                        order_type TINYINT DEFAULT 1 COMMENT '订单类型 1-普通 2-秒杀',
                        total_amount INT NOT NULL COMMENT '总金额',
                        status TINYINT NOT NULL COMMENT '1待支付 2待发货 3已完成 4已取消',
                        address VARCHAR(255) COMMENT '收货地址',
                        consignee VARCHAR(50) COMMENT '收货人',
                        phone VARCHAR(20) COMMENT '手机号',
                        tracking_number VARCHAR(50) COMMENT '物流单号',
                        create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                        update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单表';

-- ====================== 7. 订单明细表 ======================
DROP TABLE IF EXISTS order_detail;
CREATE TABLE order_detail (
                              id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
                              order_id BIGINT NOT NULL COMMENT '订单id',
                              book_id BIGINT NOT NULL COMMENT '图书id',
                              title VARCHAR(255) NOT NULL COMMENT '书名',
                              price INT NOT NULL COMMENT '单价',
                              quantity INT NOT NULL DEFAULT 1 COMMENT '数量',
                              create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                              update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单明细表';

-- ====================== 8. 秒杀图书表 ======================
DROP TABLE IF EXISTS seckill_book;
CREATE TABLE seckill_book (
                              id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键',
                              book_id BIGINT NOT NULL COMMENT '图书ID',
                              seckill_price INT NOT NULL COMMENT '秒杀价格',
                              stock INT NOT NULL COMMENT '秒杀库存',
                              start_time DATETIME COMMENT '开始时间',
                              end_time DATETIME COMMENT '结束时间',
                              create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                              update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='秒杀图书表';

-- ====================== 9. 论坛帖子表 ======================
CREATE TABLE forum_post (
                          id BIGINT PRIMARY KEY COMMENT '帖子ID',
                          user_id BIGINT NOT NULL COMMENT '发帖用户ID',
                          title VARCHAR(100) NOT NULL COMMENT '标题',
                          category VARCHAR(20) NOT NULL COMMENT '分类：书评/讨论/求助/公告',
                          content TEXT NOT NULL COMMENT '正文',
                          views INT NOT NULL DEFAULT 0 COMMENT '浏览量',
                          create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                          update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                          INDEX idx_forum_post_category_time (category, create_time),
                          INDEX idx_forum_post_user (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='论坛帖子表';

-- ====================== 10. 论坛回复表 ======================
CREATE TABLE forum_reply (
                           id BIGINT PRIMARY KEY COMMENT '回复ID',
                           post_id BIGINT NOT NULL COMMENT '帖子ID',
                           user_id BIGINT NOT NULL COMMENT '回复用户ID',
                           content TEXT NOT NULL COMMENT '回复内容',
                           create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                           INDEX idx_forum_reply_post_time (post_id, create_time),
                           INDEX idx_forum_reply_user (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='论坛回复表';
