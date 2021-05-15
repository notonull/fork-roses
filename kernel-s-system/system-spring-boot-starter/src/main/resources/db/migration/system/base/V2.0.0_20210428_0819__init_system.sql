/*
 Navicat Premium Data Transfer

 Source Server         : local_pg
 Source Server Type    : PostgreSQL
 Source Server Version : 110005
 Source Host           : localhost:5432
 Source Catalog        : wsd
 Source Schema         : master

 Target Server Type    : PostgreSQL
 Target Server Version : 110005
 File Encoding         : 65001

 Date: 25/04/2021 20:17:24
*/
-- 全局BIGINT ID生成函数
CREATE SEQUENCE IF NOT EXISTS public.global_id_sequence;

CREATE OR REPLACE FUNCTION public.id_generator(OUT result bigint) AS
$$
DECLARE
    our_epoch  bigint := 1314220021721;
    seq_id     bigint;
    now_millis bigint;
    -- the id of this DB shard, must be set for each
    -- schema shard you have - you could pass this as a parameter too
    shard_id   int    := 1;
BEGIN
    SELECT nextval('public.global_id_sequence') % 1024 INTO seq_id;

    SELECT FLOOR(EXTRACT(EPOCH FROM clock_timestamp()) * 1000) INTO now_millis;
    result := (now_millis - our_epoch) << 23;
    result := result | (shard_id << 10);
    result := result | (seq_id);
END;
$$ LANGUAGE PLPGSQL;


-- 拓展postgresql相关插件
CREATE EXTENSION IF NOT EXISTS "tablefunc";

-- ----------------------------
-- Table structure for sys_database_info
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_database_info"
(
    "db_id"             int8                                               NOT NULL,
    "db_name"           varchar(255) COLLATE "pg_catalog"."default"        NOT NULL,
    "jdbc_driver"       varchar(255) COLLATE "pg_catalog"."default"        NOT NULL,
    "jdbc_url"          varchar(255) COLLATE "pg_catalog"."default"        NOT NULL,
    "schema_name"       VARCHAR(50) COLLATE "pg_catalog"."default",
    "username"          varchar(255) COLLATE "pg_catalog"."default"        NOT NULL,
    "password"          varchar(255) COLLATE "pg_catalog"."default"        NOT NULL,
    "remarks"           varchar(255) COLLATE "pg_catalog"."default",
    "status_flag"       smallint,
    "error_description" VARCHAR(1024) COLLATE "pg_catalog"."default",
    "del_flag"          char(1) COLLATE "pg_catalog"."default" DEFAULT 'N' NOT NULL,
    "create_time"       timestamp(6),
    "create_user"       int8,
    "update_time"       timestamp(6),
    "update_user"       int8
)
;
COMMENT ON COLUMN "sys_database_info"."db_id" IS '主键';
COMMENT ON COLUMN "sys_database_info"."db_name" IS '数据库名称（英文名称）';
COMMENT ON COLUMN "sys_database_info"."jdbc_driver" IS 'jdbc的驱动类型';
COMMENT ON COLUMN "sys_database_info"."jdbc_url" IS 'jdbc的url';
COMMENT ON COLUMN "sys_database_info"."schema_name" IS '模式名称';
COMMENT ON COLUMN "sys_database_info"."username" IS '数据库连接的账号';
COMMENT ON COLUMN "sys_database_info"."password" IS '数据库连接密码';
COMMENT ON COLUMN "sys_database_info"."remarks" IS '备注，摘要';
COMMENT ON COLUMN "sys_database_info"."del_flag" IS '是否删除，Y-被删除，N-未删除';
COMMENT ON COLUMN "sys_database_info"."status_flag" IS '状态名';
COMMENT ON COLUMN "sys_database_info"."error_description" IS '错误描述';
COMMENT ON COLUMN "sys_database_info"."create_time" IS '创建时间';
COMMENT ON COLUMN "sys_database_info"."create_user" IS '创建人';
COMMENT ON COLUMN "sys_database_info"."update_time" IS '修改时间';
COMMENT ON COLUMN "sys_database_info"."update_user" IS '修改人';
COMMENT ON TABLE "sys_database_info" IS '多数据源信息';

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_config"
(
    "config_id"    int8                                        NOT NULL,
    "config_name"  varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
    "config_code"  varchar(100) COLLATE "pg_catalog"."default",
    "config_value" text COLLATE "pg_catalog"."default"         NOT NULL,
    "sys_flag"     char(1) COLLATE "pg_catalog"."default",
    "remark"       varchar(255) COLLATE "pg_catalog"."default",
    "status_flag"  int2,
    "group_code"   varchar(255) COLLATE "pg_catalog"."default",
    "del_flag"     char(1) COLLATE "pg_catalog"."default"      NOT NULL,
    "create_time"  timestamp(6),
    "create_user"  int8,
    "update_time"  timestamp(6),
    "update_user"  int8
)
;
COMMENT ON COLUMN "sys_config"."config_id" IS '主键';
COMMENT ON COLUMN "sys_config"."config_name" IS '名称';
COMMENT ON COLUMN "sys_config"."config_value" IS '属性值';
COMMENT ON COLUMN "sys_config"."sys_flag" IS '是否是系统参数：Y-是，N-否';
COMMENT ON COLUMN "sys_config"."remark" IS '备注';
COMMENT ON COLUMN "sys_config"."status_flag" IS '状态：1-正常，2-停用';
COMMENT ON COLUMN "sys_config"."group_code" IS '常量所属分类的编码，来自于“常量的分类”字典';
COMMENT ON COLUMN "sys_config"."del_flag" IS '是否删除：Y-被删除，N-未删除';
COMMENT ON COLUMN "sys_config"."create_time" IS '创建时间';
COMMENT ON COLUMN "sys_config"."create_user" IS '创建人';
COMMENT ON COLUMN "sys_config"."update_time" IS '修改时间';
COMMENT ON COLUMN "sys_config"."update_user" IS '修改人';
COMMENT ON TABLE "sys_config" IS '参数配置';

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO "sys_config"
VALUES (2, 'JWT安全码', 'SYS_JWT_SECRET', '1928374650abcdef', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (3, 'JWT过期时间', 'SYS_JWT_TIMEOUT_SECONDS', '259200', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (4, 'Linux本地文件保存路径', 'SYS_LOCAL_FILE_SAVE_PATH_LINUX', '/data/home/rays/dev/tmp', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (5, 'Windows本地文件保存路径', 'SYS_LOCAL_FILE_SAVE_PATH_WINDOWS', 'd:/tmp/file', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (6, '不需要过滤的url', 'SYS_NONE_SECURITY_URLS', '/assets/**,/loginApi,/wx/user/**/login,/wx/user/**/validateUserStatus,/swagger-ui.html,/favicon.ico,/swagger-ui/**,', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (7, '附件上传方式', 'ATTACHMENT_UPLOAD_METHOD', 'tencent_cloud_file_config', 'Y', '', 1, 'file_config', 'N', NULL, NULL, '2020-12-09 16:03:01', 2020);
INSERT INTO "sys_config"
VALUES (8, 'session过期时间', 'SYS_SESSION_EXPIRED_SECONDS', '3600', 'Y', NULL, 1, 'auth_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (9, '账号单端登录限制', 'SYS_SINGLE_ACCOUNT_LOGIN_FLAG', 'false', 'Y', NULL, 1, 'auth_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (10, '携带token的header头的名称', 'SYS_AUTH_HEADER_NAME', 'Authorization', 'Y', NULL, 1, 'auth_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (11, '携带token的param传参的名称', 'SYS_AUTH_PARAM_NAME', 'token', 'Y', NULL, 1, 'auth_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (12, '系统默认密码', 'SYS_DEFAULT_PASSWORD', '123456', 'Y', NULL, 1, 'auth_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (14, '会话保存在cookie中时，cooke的name', 'SYS_SESSION_COOKIE_NAME', 'Authorization', 'Y', NULL, 1, 'auth_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (15, 'beetl自动检查资源', 'RESOURCE_AUTO_CHECK', 'true', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (21, '系统发布版本', 'SYS_RELEASE_VERSION', '20210101', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (22, '多租户开关', 'SYS_TENANT_OPEN', 'true', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (23, '验证码开关', 'SYS_CAPTCHA_OPEN', 'false', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (24, '系统名称', 'SYS_SYSTEM_NAME', '维视腾科技', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (25, 'Beetl默认边界符开始', 'DELIMITER_STATEMENT_START', '@', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (26, 'Beetl边界符的结束', 'DELIMITER_STATEMENT_END', 'null', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (27, '自定义标签文件Root目录', 'RESOURCE_TAG_ROOT', 'common/tags', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (28, '自定义标签文件后缀', 'RESOURCE_TAG_SUFFIX', 'tag', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (29, '获取文件生成auth url的失效时间', 'SYS_DEFAULT_FILE_TIMEOUT_SECONDS', '3600', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (31, '系统默认头像Base64', 'SYS_DEFAULT_AVATAR_BASE64',
        'iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAYAAADDPmHLAAAIBUlEQVR4Xu2dW2wUVRjH/7Ntt3dqse2WS0VNtwaM8aEFVEqEhAQflAehErxAvAZJ0Ghotw8++sC2jRpMhBg1AU2IVNAIGogkYChRgT4YRANTEFIlu9tCLbRdej1mtm4t3bZnZrtnZg7nmxdoOvNd/v/ffnN2OrujgTalFdCU7p6aBwGgOAQEAAGguAKKt08TgABQXAHF26cJQAAoroDi7dMEIAAUV0Dx9mkCEACKK6B4+zQBCADFFVC8fZoABIDiCijePk0AAkBxBRRvnyYAAaC4Aoq3TxOAAFBcAcXbpwlAACiugOLt0wQgAMwrECj1N4JhGzQ0BUN6rfkjaU/RCgR8/q0Adlj1xvQEqCvxP61p2B9vhDGsbYjoB0Q3RvH5CtSX+DczDTuT8cY0AAGf/xiAFePKOR4M6yv55dEeohWYiTcEgGh3bIhvFwCnACwe60djrcFQW5UN/VEKjgKB0vIzYFplMt6YmgD1peU1jGn7EupgqA1G9CZyyDkFAiV+Y1HemKw3XADqSspf0DRtz5QtjmjLgx0XWpyTQN3MgeKKanjYiZl4wwUgUOo/AYbqwtJBrNzQhSVPduPsj3k4+FExbnSmQwM7uT3cVq2uDc51Xu8rb2HQls0qGsJTWzrw0OM9lr3hA+DzRwAUV66+gZq68Fi3u9+Ziz9+yjV+7gyG9WLnZFA3c8Dn7wBQtPDRXmx692pS3pgBgBmRV228hlWbro8l+aqxBGcOF4z+zEaWqWuDg51rnpNG9qonurGu1nidjm5Hd8/G0T13x/4fDOvTepw0AM0NJWg98h8ADmpAqYHK1d2oqSMAlGXBcQBqSmkSOEFfc6g7ltZxADbMLUBZltcJDZTN2X5rAHuvEgAEgBsmwEtvdeE+/6CyZjjR+J96Bj57v9Adp4DX3vsL9z8cdUIHZXNe+jUbH7893x0A0ASwn0NXTQBaBNoPAC0C7dfcVRkJAFfZYX8xBID9mrsqIwHgKjvsL4YAsF9zV2UkAFxlh/3FEAD2a+6qjASAq+ywvxhpAUgr60P+m7/DUzBgXjXjniQN6P+5GL2f+hOOy6yOIHfjRUCL3bxkabt1eB769i9IOMZbdQ25z16Clm/xbxzDGvpPF01a5/gkOeuuwFvZiZ5PKjB0Md9SzcbO0gKQ8UA38reds9ywccDA2UL07FiYcGzui23IfOz/O2KsBJ8qpveRDuS9rFsJNbbvVDHHBzM0MLSIHixD9Nsyy3mkBcDoNK2sF56cIdNN56y/HDsm+v18RL++J+G47DXtyH6qHcPtuej78l5TcXkxtcxhpM2JwvjX7MaLSQCYVXLCfrxXSxyAwfMFuNn0oKksvJimgliskwBIRlUgdsqYblwSAA7fFCr6r4EEQOIrR+o1gNVBQAAQAHQKmMAATYBxgtAaQLI1gHdxJ9igB4immTobZK+/jHQTbwNT+S7AkzeE9EX/gA2krk56FwAg57lLyFoRMmX8xJ0Gz92Fmx8smvI6QCoByHv1ArxLOlNaJwEAID6uLSurAdFDZYh+k3jVTMQpwLgKaFwNtLwNa4h+Nz92hW+6jbew5eWVdg2QjFk8MZKJyTMgmZi8OmkCjJsAVsY1T9hkzCIARlVNycfDrVwISsYsAuAOug5AAIyayZtAPOhpDSD4OoAIUGkNQGuAMQZoAlj40y1vHCbzauUZkExMXp00AeITYE07WG86htpj3zJmeus/XoqBM6NffjR+i5vF+szHNK4sajlDGGgtQs+uioSYea/o8C7tgJWYRpCRzkwM/lY4aZ0EgLH4qT2HjIrRb7awuk11+9RMYg5eKMDNxsSbSGYS08xtXrwJxNNG2kWg0VjelvOxa+wjkSxen7f9fuj8LBjXDybbjJgY9GA4bC5m2rw+II2h/4c5k8bMWnUVGQu7wYY8GP47x3SdI13eWF9T1RkPZFxm1rzD6G/xmY49fkepAUiqYzroNgUIAMWBIAAIAPqWMJUZoAmgsvsyfzJIcd9S1j5NgJRJKWcgAkBO31JWtasAeH5pOhbM9qSsOQrEV+DK9RF88cvo5ysd/7Jo+qZQvmGp3sNV3xRKAKTaXn48VwFApwC+Yanew1WnACv3BKZaCFXjuWoRSADYj6GrAKBHxtgPgJHRNY+McaZ9yhpXwPG3gWSFswo4AgA9ONJZ02PZbXpwJD061gVeT1ZCYIrH+jY3+NB6ZJZxSEcwrJdMVz7/o2H08GiX2g9M9mDvU4cKcGxvIbpCGcYH/1qCIX35jACgx8e71n/wvGGMbWyItH0+IwCMg+tLy2sY0/YlBGKoDUb0JvdKdOdXNpU3msae2R5qa+YpwD0FxAMEfP5TABaPBdRYazDUVsVLQL8Xr0CCN8DpYFhfYiazFQCOAVgxLujxYFhfaSYJ7SNWgYDPn7Q3BIBYb2yJbgsA9SX+zUzDznhHGsPr2yP6Lls6pCTTKjDRG8awtiGiHzAjm+kJYAQL+PxbAewA8EYwrH9oJgHtY48CY95oaAqG9FqzWS0BYDYo7SePAgSAPF4JqZQAECKrPEEJAHm8ElIpASBEVnmCEgDyeCWkUgJAiKzyBCUA5PFKSKUEgBBZ5QlKAMjjlZBKCQAhssoTlACQxyshlRIAQmSVJygBII9XQiolAITIKk9QAkAer4RUSgAIkVWeoASAPF4JqZQAECKrPEEJAHm8ElIpASBEVnmCEgDyeCWkUgJAiKzyBCUA5PFKSKUEgBBZ5QlKAMjjlZBK/wWoX5T5KOBLqgAAAABJRU5ErkJggg==',
        'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (32, '用于auth模块权限校验的jwt失效时间', 'SYS_AUTH_JWT_TIMEOUT_SECONDS', '604800', 'Y', NULL, 1, 'auth_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (33, 'Druid监控界面的url映射', 'SYS_DRUID_URL_MAPPINGS', '/druid/*', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (34, 'Druid控制台账号', 'SYS_DRUID_ACCOUNT', 'admin', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (35, 'Druid控制台账号密码', 'SYS_DRUID_PASSWORD', 'Wsd12345', 'Y', '默认是空串，为空会让程序自动创建一个随机密码', 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (36, 'Druid控制台的监控数据是否可以重置清零', 'SYS_DRUID_RESET_ENABLE', 'false', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (37, 'druid web url统计的拦截范围', 'SYS_DRUID_WEB_STAT_FILTER_URL_PATTERN', '/*', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (38, 'druid web url统计的排除拦截表达式', 'SYS_DRUID_WEB_STAT_FILTER_EXCLUSIONS', '*.js,*.gif,*.jpg,*.png,*.css,*.ico,/druid/*', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (39, 'druid web url统计的session统计开关', 'SYS_DRUID_WEB_STAT_FILTER_SESSION_STAT_ENABLE', 'false', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (40, 'druid web url统计的session名称', 'SYS_DRUID_WEB_STAT_FILTER_PRINCIPAL_SESSION_NAME', 'Authorization', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (41, 'druid web url统计的session最大监控数', 'SYS_DRUID_WEB_STAT_FILTER_SESSION_STAT_MAX_COUNT', '1000', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (42, 'druid web url统计的cookie名称', 'SYS_DRUID_WEB_STAT_FILTER_PRINCIPAL_COOKIE_NAME', 'Authorization', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (43, 'druid web url统计的是否开启监控单个url调用的sql列表', 'SYS_DRUID_WEB_STAT_FILTER_PROFILE_ENABLE', 'true', 'Y', NULL, 1, 'sys_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (44, '阿里云短信的accessKeyId', 'SYS_ALIYUN_SMS_ACCESS_KEY_ID', '你的accessKeyId', 'Y', NULL, 1, 'sms_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (45, '阿里云短信的accessKeySecret', 'SYS_ALIYUN_SMS_ACCESS_KEY_SECRET', '你的secret', 'Y', NULL, 1, 'sms_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (46, '阿里云短信的签名', 'SYS_ALIYUN_SMS_SIGN_NAME', '签名名称', 'Y', NULL, 1, 'sms_config', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_config"
VALUES (1350666094452482049, '获取XSS排除过滤的url范围', 'SYS_XSS_URL_EXCLUSIONS', '/sysNotice/add,/sysNotice/edit,/databaseInfo/add', 'Y', '', 1, 'sys_config', 'N', '2021-01-17 12:47:46', 1339550467939639299, '2021-03-04 22:14:14', 1339550467939639299);
INSERT INTO "sys_config"
VALUES (1350666483050553346, 'beetl自定义支持HTML标签', 'HTML_TAG_FLAG', 'tag:', 'Y', '', 1, 'sys_config', 'N', '2021-01-17 12:49:18', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_config"
VALUES (1367118984192843778, '邮件是否启用账号密码验证', 'SYS_EMAIL_ENABLE_AUTH', 'true', 'N', '', 1, 'java_mail_config', 'N', '2021-03-03 22:25:40', 1339550467939639299, '2021-03-03 22:25:43', 1339550467939639299);
INSERT INTO "sys_config"
VALUES (1367119064924807169, '邮箱的账号', 'SYS_EMAIL_ACCOUNT', 'xxx@126.com', 'N', '', 1, 'java_mail_config', 'N', '2021-03-03 22:26:00', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_config"
VALUES (1367119226749444098, '邮箱的密码或者授权码', 'SYS_EMAIL_PASSWORD', 'xxx', 'N', '', 1, 'java_mail_config', 'N', '2021-03-03 22:26:38', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_config"
VALUES (1367119286195314689, '邮箱的发送方邮箱', 'SYS_EMAIL_SEND_FROM', 'xxx@126.com', 'Y', '', 1, 'java_mail_config', 'N', '2021-03-03 22:26:52', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_config"
VALUES (1367119399810621441, '是否开启tls', 'SYS_EMAIL_START_TLS_ENABLE', 'true', 'N', '使用 STARTTLS安全连接，STARTTLS是对纯文本通信协议的扩展。它将纯文本连接升级为加密连接（TLS或SSL）， 而不是使用一个单独的加密通信端口。', 1, 'java_mail_config', 'N', '2021-03-03 22:27:19', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_config"
VALUES (1367119457260003329, 'SSL安全连接', 'SYS_EMAIL_TLS_ENABLE', 'true', 'N', '', 1, 'java_mail_config', 'N', '2021-03-03 22:27:33', 1339550467939639299, '2021-03-03 22:28:33', 1339550467939639299);
INSERT INTO "sys_config"
VALUES (1367119505888763905, '指定的端口连接到在使用指定的套接字工厂', 'SYS_EMAIL_SOCKET_FACTORY_PORT', '465', 'Y', '', 1, 'java_mail_config', 'N', '2021-03-03 22:27:45', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_config"
VALUES (1367119568455196674, 'SMTP超时时长，单位毫秒', 'SYS_EMAIL_SMTP_TIMEOUT', '10000', 'N', '', 1, 'java_mail_config', 'N', '2021-03-03 22:28:00', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_config"
VALUES (1367119662306942977, 'Socket连接超时值，单位毫秒，缺省值不超时', 'SYS_EMAIL_CONNECTION_TIMEOUT', '10000', 'N', 'Socket连接超时值，单位毫秒，缺省值不超时', 1, 'java_mail_config', 'N', '2021-03-03 22:28:22', 1339550467939639299, NULL, NULL);



-- ----------------------------
-- Table structure for hr_organization
-- ----------------------------
CREATE TABLE IF NOT EXISTS "hr_organization"
(
    "org_id"        int8                                        NOT NULL,
    "org_parent_id" int8                                        NOT NULL,
    "org_pids"      varchar(500) COLLATE "pg_catalog"."default" NOT NULL,
    "org_name"      varchar(100) COLLATE "pg_catalog"."default" NOT NULL,
    "org_code"      varchar(50) COLLATE "pg_catalog"."default"  NOT NULL,
    "org_sort"      varchar(100)                                NOT NULL,
    "status_flag"   int2                                        NOT NULL,
    "org_remark"    varchar(255) COLLATE "pg_catalog"."default",
    "del_flag"      char(1) COLLATE "pg_catalog"."default"      NOT NULL,
    "create_time"   timestamp(6),
    "create_user"   int8,
    "update_time"   timestamp(6),
    "update_user"   int8
)
;
COMMENT ON COLUMN "hr_organization"."org_id" IS '主键';
COMMENT ON COLUMN "hr_organization"."org_parent_id" IS '父id，一级节点父id是0';
COMMENT ON COLUMN "hr_organization"."org_pids" IS '父ids';
COMMENT ON COLUMN "hr_organization"."org_name" IS '组织名称';
COMMENT ON COLUMN "hr_organization"."org_code" IS '组织编码';
COMMENT ON COLUMN "hr_organization"."org_sort" IS '排序';
COMMENT ON COLUMN "hr_organization"."status_flag" IS '状态：1-启用，2-禁用';
COMMENT ON COLUMN "hr_organization"."org_remark" IS '描述';
COMMENT ON COLUMN "hr_organization"."del_flag" IS '删除标记：Y-已删除，N-未删除';
COMMENT ON COLUMN "hr_organization"."create_time" IS '创建时间';
COMMENT ON COLUMN "hr_organization"."create_user" IS '创建人';
COMMENT ON COLUMN "hr_organization"."update_time" IS '更新时间';
COMMENT ON COLUMN "hr_organization"."update_user" IS '更新人';
COMMENT ON TABLE "hr_organization" IS '组织机构信息';

-- ----------------------------
-- Records of hr_organization
-- ----------------------------
INSERT INTO hr_organization (org_id, org_parent_id, org_pids, org_name, org_code, org_sort, status_flag, org_remark, del_flag, create_time, create_user, update_time, update_user)
VALUES (1339554696976781407, -1, '[-1],', '顶级组织', 'guns_level_one', '1', 1, NULL, 'N', NULL, NULL, NULL, NULL);

INSERT INTO hr_organization (org_id, org_parent_id, org_pids, org_name, org_code, org_sort, status_flag, org_remark, del_flag, create_time, create_user, update_time, update_user)
VALUES (1339554696976781408, 1339554696976781407, '[-1],[1339554696976781407]', '维视腾科技', 'wstkj', '1.1', 1, NULL, 'N', NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for hr_position
-- ----------------------------
CREATE TABLE IF NOT EXISTS "hr_position"
(
    "position_id"     int8                                        NOT NULL,
    "position_name"   varchar(100) COLLATE "pg_catalog"."default" NOT NULL,
    "position_code"   varchar(100) COLLATE "pg_catalog"."default" NOT NULL,
    "position_sort"   numeric(10, 2)                              NOT NULL,
    "status_flag"     int2                                        NOT NULL,
    "position_remark" varchar(255) COLLATE "pg_catalog"."default",
    "del_flag"        char(1) COLLATE "pg_catalog"."default"      NOT NULL,
    "create_time"     timestamp(6),
    "create_user"     int8,
    "update_time"     timestamp(6),
    "update_user"     int8
)
;
COMMENT ON COLUMN "hr_position"."position_id" IS '主键';
COMMENT ON COLUMN "hr_position"."position_name" IS '职位名称';
COMMENT ON COLUMN "hr_position"."position_code" IS '职位编码';
COMMENT ON COLUMN "hr_position"."position_sort" IS '排序';
COMMENT ON COLUMN "hr_position"."status_flag" IS '状态：1-启用，2-禁用';
COMMENT ON COLUMN "hr_position"."position_remark" IS '备注';
COMMENT ON COLUMN "hr_position"."del_flag" IS '删除标记：Y-已删除，N-未删除';
COMMENT ON COLUMN "hr_position"."create_time" IS '创建时间';
COMMENT ON COLUMN "hr_position"."create_user" IS '创建人';
COMMENT ON COLUMN "hr_position"."update_time" IS '更新时间';
COMMENT ON COLUMN "hr_position"."update_user" IS '更新人';
COMMENT ON TABLE "hr_position" IS '职位信息';

INSERT INTO "hr_position"
VALUES (1339554696976781332, '职员', 'kfgcs', 1.00, 1, '', 'N', '2020-12-16 13:35:58', -1, NULL, NULL);

-- ----------------------------
-- Table structure for sys_app
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_app"
(
    "app_id"      int8                                        NOT NULL,
    "app_name"    varchar(100) COLLATE "pg_catalog"."default" NOT NULL,
    "app_code"    varchar(100) COLLATE "pg_catalog"."default" NOT NULL,
    "active_flag" char(1) COLLATE "pg_catalog"."default"      NOT NULL,
    "status_flag" int2                                        NOT NULL,
    "del_flag"    char(1) COLLATE "pg_catalog"."default"      NOT NULL,
    "create_time" timestamp(6),
    "create_user" int8,
    "update_time" timestamp(6),
    "update_user" int8
)
;
COMMENT ON COLUMN "sys_app"."app_id" IS '主键id';
COMMENT ON COLUMN "sys_app"."app_name" IS '应用名称';
COMMENT ON COLUMN "sys_app"."app_code" IS '编码';
COMMENT ON COLUMN "sys_app"."active_flag" IS '是否默认激活：Y-是，N-否，激活的应用下的菜单会在首页默认展开';
COMMENT ON COLUMN "sys_app"."status_flag" IS '状态：1-启用，2-禁用';
COMMENT ON COLUMN "sys_app"."del_flag" IS '是否删除：Y-已删除，N-未删除';
COMMENT ON COLUMN "sys_app"."create_time" IS '创建时间';
COMMENT ON COLUMN "sys_app"."create_user" IS '创建人';
COMMENT ON COLUMN "sys_app"."update_time" IS '修改时间';
COMMENT ON COLUMN "sys_app"."update_user" IS '修改人';
COMMENT ON TABLE "sys_app" IS '系统应用';

-- ----------------------------
-- Records of sys_app
-- ----------------------------
INSERT INTO "sys_app"
VALUES (1265476890672672821, '系统应用', 'system', 'Y', 1, 'N', '2020-03-25 19:07:00', 1265476890672672808, '2021-01-08 20:51:51', 1339550467939639299);
INSERT INTO "sys_app"
VALUES (1265476890672672823, '微信应用', 'wechat', 'N', 1, 'N', '2020-03-26 08:40:33', 1265476890672672808, '2021-01-08 20:49:58', 1339550467939639299);

-- ----------------------------
-- Table structure for sys_dict
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_dict"
(
    "dict_id"          int8                                         NOT NULL,
    "dict_code"        varchar(255) COLLATE "pg_catalog"."default"  NOT NULL,
    "dict_name"        varchar(255) COLLATE "pg_catalog"."default"  NOT NULL,
    "dict_name_pinyin" varchar(255) COLLATE "pg_catalog"."default",
    "dict_encode"      varchar(255) COLLATE "pg_catalog"."default",
    "dict_type_code"   varchar(255) COLLATE "pg_catalog"."default"  NOT NULL,
    "dict_short_name"  varchar(255) COLLATE "pg_catalog"."default",
    "dict_short_code"  varchar(255) COLLATE "pg_catalog"."default",
    "dict_parent_id"   int8                                         NOT NULL,
    "status_flag"      int2                                         NOT NULL,
    "dict_sort"        numeric(10, 2),
    "dict_pids"        varchar(1000) COLLATE "pg_catalog"."default" NOT NULL,
    "del_flag"         char(1) COLLATE "pg_catalog"."default"       NOT NULL,
    "create_time"      timestamp(6),
    "create_user"      int8,
    "update_time"      timestamp(6),
    "update_user"      int8
)
;
COMMENT ON COLUMN "sys_dict"."dict_id" IS '字典id';
COMMENT ON COLUMN "sys_dict"."dict_code" IS '字典编码';
COMMENT ON COLUMN "sys_dict"."dict_name" IS '字典名称';
COMMENT ON COLUMN "sys_dict"."dict_name_pinyin" IS '字典名称首字母';
COMMENT ON COLUMN "sys_dict"."dict_encode" IS '字典编码';
COMMENT ON COLUMN "sys_dict"."dict_type_code" IS '字典类型的编码';
COMMENT ON COLUMN "sys_dict"."dict_short_name" IS '字典简称';
COMMENT ON COLUMN "sys_dict"."dict_short_code" IS '字典简称的编码';
COMMENT ON COLUMN "sys_dict"."dict_parent_id" IS '上级字典的id(如果没有上级字典id，则为-1)';
COMMENT ON COLUMN "sys_dict"."status_flag" IS '状态：(1-启用,2-禁用),参考 StatusEnum';
COMMENT ON COLUMN "sys_dict"."dict_sort" IS '排序，带小数点';
COMMENT ON COLUMN "sys_dict"."dict_pids" IS '父id集合';
COMMENT ON COLUMN "sys_dict"."del_flag" IS '是否删除，Y-被删除，N-未删除';
COMMENT ON COLUMN "sys_dict"."create_time" IS '创建时间';
COMMENT ON COLUMN "sys_dict"."create_user" IS '创建用户id';
COMMENT ON COLUMN "sys_dict"."update_time" IS '修改时间';
COMMENT ON COLUMN "sys_dict"."update_user" IS '修改用户id';
COMMENT ON TABLE "sys_dict" IS '字典';

-- ----------------------------
-- Records of sys_dict
-- ----------------------------
INSERT INTO "sys_dict"
VALUES (1348235720908619802, 'M', '男', 'n', 'male', 'sex', NULL, NULL, -1, 1, 1.00, '[-1],', 'N', '2021-01-14 14:46:13', NULL, NULL, NULL);
INSERT INTO "sys_dict"
VALUES (1348235720908619803, 'F', '女', 'n', 'female', 'sex', NULL, NULL, -1, 1, 2.00, '[-1],', 'N', '2021-01-14 14:46:13', NULL, NULL, NULL);
INSERT INTO "sys_dict"
VALUES (1348235720908619804, '1', '启用', 'n', 'male', 'user_status', NULL, NULL, -1, 1, 1.00, '[-1],', 'N', '2021-01-14 14:46:13', NULL, NULL, NULL);
INSERT INTO "sys_dict"
VALUES (1348235720908619805, '2', '禁用', 'n', 'female', 'user_status', NULL, NULL, -1, 1, 2.00, '[-1],', 'N', '2021-01-14 14:46:13', NULL, NULL, NULL);
INSERT INTO "sys_dict"
VALUES (1348235720908619806, '3', '冻结', 'n', 'female', 'user_status', NULL, NULL, -1, 1, 2.00, '[-1],', 'N', '2021-01-14 14:46:13', NULL, NULL, NULL);
INSERT INTO "sys_dict"
VALUES (1350457799368257537, 'low', '低', 'd', NULL, 'priority_level', '低', '', -1, 1, 1.00, '-1', 'N', '2021-01-16 23:00:04', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_dict"
VALUES (1350457870780477442, 'middle', '中', 'z', NULL, 'priority_level', '中', '', -1, 1, 2.00, '-1', 'N', '2021-01-16 23:00:21', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_dict"
VALUES (1350457950417727489, 'high', '高', 'g', NULL, 'priority_level', '高', '', -1, 1, 3.00, '-1', 'N', '2021-01-16 23:00:40', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_dict"
VALUES (1353547360691851266, 'sys_config', '系统配置', 'xtpz', NULL, 'config_group', '', '', -1, 1, 1.00, '-1', 'N', '2021-01-25 11:36:53', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_dict"
VALUES (1353547405457657857, 'file_config', '文件配置', 'wjpz', NULL, 'config_group', '', '', -1, 1, 2.00, '-1', 'N', '2021-01-25 11:37:04', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_dict"
VALUES (1353547460558229506, 'auth_config', '鉴权配置', 'jqpz', NULL, 'config_group', '', '', -1, 1, 3.00, '-1', 'N', '2021-01-25 11:37:17', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_dict"
VALUES (1353547539293704194, 'sms_config', '短信配置', 'dxpz', NULL, 'config_group', '', '', -1, 1, 4.00, '-1', 'N', '2021-01-25 11:37:36', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_dict"
VALUES (1353998066804658177, 'chinese', '中文', 'zw', NULL, 'languages', '', '', -1, 1, 1.00, '-1', 'N', '2021-01-26 17:27:50', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_dict"
VALUES (1353998106784763906, 'english', 'english', 'yw', NULL, 'languages', '', '', -1, 1, 2.00, '-1', 'N', '2021-01-26 17:27:59', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_dict"
VALUES (1365251792270045186, 'Y', '是', 's', NULL, 'yn', NULL, NULL, -1, 1, 1.00, '[-1],', 'N', '2021-02-26 18:46:07', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_dict"
VALUES (1365251827812577282, 'N', '否', 'f', NULL, 'yn', NULL, NULL, -1, 1, 2.00, '[-1],', 'N', '2021-02-26 18:46:16', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_dict"
VALUES (1365252384094728193, 'com.mysql.cj.jdbc.Driver', 'MySQL连接驱动', 'mysqlljqd', NULL, 'jdbc_type', NULL, NULL, -1, 1, 1.00, '[-1],', 'N', '2021-02-26 18:48:28', 1339550467939639299, '2021-02-26 18:53:48', 1339550467939639299);
INSERT INTO "sys_dict"
VALUES (1365252384094728194, 'admin_user', '管理端用户', 'gldyh', NULL, 'account_type', NULL, NULL, -1, 1, 1.00, '[-1],', 'N', '2021-02-26 18:48:28', 1339550467939639299, '2021-02-26 18:53:48', 1339550467939639299);
INSERT INTO "sys_dict"
VALUES (1365252384094728195, 'wechat_user', '微信用户', 'wxyh', NULL, 'account_type', NULL, NULL, -1, 1, 2.00, '[-1],', 'N', '2021-02-26 18:48:28', 1339550467939639299, '2021-02-26 18:53:48', 1339550467939639299);
INSERT INTO "sys_dict"
VALUES (1365252384094728196, 'acs_user', '考勤机用户', 'kqjyh', NULL, 'account_type', NULL, NULL, -1, 1, 3.00, '[-1],', 'N', '2021-02-26 18:48:28', 1339550467939639299, '2021-02-26 18:53:48', 1339550467939639299);
INSERT INTO "sys_dict"
VALUES (1365252384094728197, '10', '仅本人数据', 'jbrsj', NULL, 'data_scope_type', NULL, NULL, -1, 1, 3.00, '[-1],', 'N', '2021-02-26 18:48:28', 1339550467939639299, '2021-02-26 18:53:48', 1339550467939639299);
INSERT INTO "sys_dict"
VALUES (1365252384094728198, '20', '本部门数据', 'bbmsj', NULL, 'data_scope_type', NULL, NULL, -1, 1, 3.00, '[-1],', 'N', '2021-02-26 18:48:28', 1339550467939639299, '2021-02-26 18:53:48', 1339550467939639299);
INSERT INTO "sys_dict"
VALUES (1365252384094728199, '30', '本部门及以下数据', 'bbmjyxsj', NULL, 'data_scope_type', NULL, NULL, -1, 1, 3.00, '[-1],', 'N', '2021-02-26 18:48:28', 1339550467939639299, '2021-02-26 18:53:48', 1339550467939639299);
INSERT INTO "sys_dict"
VALUES (1365252384094728200, '40', '指定部门数据', 'zdbmsj', NULL, 'data_scope_type', NULL, NULL, -1, 1, 3.00, '[-1],', 'N', '2021-02-26 18:48:28', 1339550467939639299, '2021-02-26 18:53:48', 1339550467939639299);
INSERT INTO "sys_dict"
VALUES (1365252384094728201, '50', '全部数据', 'qbsj', NULL, 'data_scope_type', NULL, NULL, -1, 1, 3.00, '[-1],', 'N', '2021-02-26 18:48:28', 1339550467939639299, '2021-02-26 18:53:48', 1339550467939639299);
INSERT INTO "sys_dict"
VALUES (1365252384094728202, 'zzyg', '在职员工', 'zzyg', NULL, 'user_type', NULL, NULL, -1, 1, 1.00, '[-1],', 'N', '2021-02-26 18:48:28', 1339550467939639299, '2021-02-26 18:53:48', 1339550467939639299);
INSERT INTO "sys_dict"
VALUES (1365252384094728203, 'xxpxry', '学习培训人员', 'xxpxry', NULL, 'user_type', NULL, NULL, -1, 1, 1.00, '[-1],', 'N', '2021-02-26 18:48:28', 1339550467939639299, '2021-02-26 18:53:48', 1339550467939639299);
INSERT INTO "sys_dict"
VALUES (1365252384094728204, 'wbfwyr', '外包服务人员', 'wbfwyr', NULL, 'user_type', NULL, NULL, -1, 1, 2.00, '[-1],', 'N', '2021-02-26 18:48:28', 1339550467939639299, '2021-02-26 18:53:48', 1339550467939639299);
INSERT INTO "sys_dict"
VALUES (1365252384094728205, 'qtlyry', '其他来院人员', 'qtlyry', NULL, 'user_type', NULL, NULL, -1, 1, 3.00, '[-1],', 'N', '2021-02-26 18:48:28', 1339550467939639299, '2021-02-26 18:53:48', 1339550467939639299);

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_dict_type"
(
    "dict_type_id"          int8                                   NOT NULL,
    "dict_type_class"       int4,
    "dict_type_bus_code"    varchar(255) COLLATE "pg_catalog"."default",
    "dict_type_code"        varchar(255) COLLATE "pg_catalog"."default",
    "dict_type_name"        varchar(255) COLLATE "pg_catalog"."default",
    "dict_type_name_pinyin" varchar(255) COLLATE "pg_catalog"."default",
    "dict_type_desc"        varchar(255) COLLATE "pg_catalog"."default",
    "status_flag"           int2,
    "dict_type_sort"        numeric(10, 2),
    "del_flag"              char(1) COLLATE "pg_catalog"."default" NOT NULL,
    "create_time"           timestamp(6),
    "create_user"           int8,
    "update_time"           timestamp(6),
    "update_user"           int8
)
;
COMMENT ON COLUMN "sys_dict_type"."dict_type_id" IS '字典类型id';
COMMENT ON COLUMN "sys_dict_type"."dict_type_class" IS '字典类型： 1-业务类型，2-系统类型，参考 DictTypeClassEnum';
COMMENT ON COLUMN "sys_dict_type"."dict_type_bus_code" IS '字典类型业务编码';
COMMENT ON COLUMN "sys_dict_type"."dict_type_code" IS '字典类型编码';
COMMENT ON COLUMN "sys_dict_type"."dict_type_name" IS '字典类型名称';
COMMENT ON COLUMN "sys_dict_type"."dict_type_name_pinyin" IS '字典类型名称首字母拼音';
COMMENT ON COLUMN "sys_dict_type"."dict_type_desc" IS '字典类型描述';
COMMENT ON COLUMN "sys_dict_type"."status_flag" IS '字典类型的状态：1-启用，2-禁用，参考 StatusEnum';
COMMENT ON COLUMN "sys_dict_type"."dict_type_sort" IS '排序，带小数点';
COMMENT ON COLUMN "sys_dict_type"."del_flag" IS '是否删除：Y-被删除，N-未删除';
COMMENT ON COLUMN "sys_dict_type"."create_time" IS '创建时间';
COMMENT ON COLUMN "sys_dict_type"."create_user" IS '创建用户id';
COMMENT ON COLUMN "sys_dict_type"."update_time" IS '修改时间';
COMMENT ON COLUMN "sys_dict_type"."update_user" IS '修改用户id';
COMMENT ON TABLE "sys_dict_type" IS '字典类型';

-- ----------------------------
-- Records of sys_dict_type
-- ----------------------------
INSERT INTO "sys_dict_type"
VALUES (1348235720908619811, 1, 'base', 'sex', '性别', 'xb', NULL, 1, 1.00, 'N', '2021-01-14 14:47:32', NULL, NULL, NULL);
INSERT INTO "sys_dict_type"
VALUES (1348235720908619812, 2, 'system', 'user_status', '用户状态', 'yhzt', NULL, 1, 2.00, 'N', '2021-01-14 14:47:32', NULL, NULL, NULL);
INSERT INTO "sys_dict_type"
VALUES (1350457656690618370, 1, 'notice', 'priority_level', '优先级', 'yxj', '', 1, 5.00, 'N', '2021-01-16 22:59:30', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_dict_type"
VALUES (1353547215422132226, 2, '', 'config_group', '系统配置分组', 'xtpzfz', '系统配置分组', 1, 6.00, 'N', '2021-01-25 11:36:19', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_dict_type"
VALUES (1353997993299480577, 2, '', 'languages', '语种', 'yz', 'i18n 多语言', 1, 7.00, 'N', '2021-01-26 17:27:32', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_dict_type"
VALUES (1365251549365317633, 1, NULL, 'yn', 'yn', '是Or否', 'sf', 1, 7.00, 'N', '2021-02-26 18:45:09', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_dict_type"
VALUES (1365252142779641858, 1, NULL, 'jdbc_type', '数据库连接类型', 'sjkljlx', NULL, 1, 8.00, 'N', '2021-02-26 18:47:31', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_dict_type"
VALUES (1354040335406587906, 2, '', 'role_type', '角色类型', 'jslx', '', 1, 8.00, 'N', '2021-01-26 20:15:47', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_dict_type"
VALUES (1365252142779641859, 2, NULL, 'account_type', '账户类型', 'zhlx', NULL, 1, 9.00, 'N', '2021-02-26 18:47:31', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_dict_type"
VALUES (1365252142779641860, 2, NULL, 'data_scope_type', '数据范围类型', 'sjfwlx', NULL, 1, 10.00, 'N', '2021-02-26 18:47:31', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_dict_type"
VALUES (1365252142779641861, 2, NULL, 'user_type', '人员分类', 'ryfl', NULL, 1, 9.00, 'N', '2021-02-26 18:47:31', 1339550467939639299, NULL, NULL);

-- ----------------------------
-- Table structure for sys_file_info
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_file_info"
(
    "file_id"          int8                                        NOT NULL,
    "file_code"        int8                                        NOT NULL,
    "file_version"     int4                                        NOT NULL,
    "file_status"      char(1) COLLATE "pg_catalog"."default"      NOT NULL,
    "file_location"    int2                                        NOT NULL,
    "file_bucket"      varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
    "file_origin_name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
    "file_suffix"      varchar(255) COLLATE "pg_catalog"."default",
    "file_size_kb"     int8,
    "file_size_info"   varchar(255) COLLATE "pg_catalog"."default",
    "file_object_name" varchar(255) COLLATE "pg_catalog"."default",
    "file_path"        varchar(255) COLLATE "pg_catalog"."default",
    "secret_flag"      char(1) COLLATE "pg_catalog"."default",
    "del_flag"         char(1) COLLATE "pg_catalog"."default"      NOT NULL,
    "create_time"      timestamp(6),
    "create_user"      int8,
    "update_time"      timestamp(6),
    "update_user"      int8
)
;
COMMENT ON COLUMN "sys_file_info"."file_id" IS '文件主键id';
COMMENT ON COLUMN "sys_file_info"."file_code" IS '文件编码，本号升级的依据，解决一个文件多个版本问题，多次上传文件编码不变';
COMMENT ON COLUMN "sys_file_info"."file_version" IS '文件版本，从1开始';
COMMENT ON COLUMN "sys_file_info"."file_status" IS '当前状态：0-历史版,1-最新版';
COMMENT ON COLUMN "sys_file_info"."file_location" IS '文件存储位置：1-阿里云，2-腾讯云，3-minio，4-本地';
COMMENT ON COLUMN "sys_file_info"."file_bucket" IS '文件仓库（文件夹）';
COMMENT ON COLUMN "sys_file_info"."file_origin_name" IS '文件名称（上传时候的文件全名）';
COMMENT ON COLUMN "sys_file_info"."file_suffix" IS '文件后缀，例如.txt';
COMMENT ON COLUMN "sys_file_info"."file_size_kb" IS '文件大小kb为单位';
COMMENT ON COLUMN "sys_file_info"."file_size_info" IS '文件大小信息，计算后的';
COMMENT ON COLUMN "sys_file_info"."file_object_name" IS '存储到bucket中的名称，主键id+.后缀';
COMMENT ON COLUMN "sys_file_info"."file_path" IS '存储路径';
COMMENT ON COLUMN "sys_file_info"."secret_flag" IS '是否为机密文件，Y-是机密，N-不是机密';
COMMENT ON COLUMN "sys_file_info"."del_flag" IS '是否删除：Y-被删除，N-未删除';
COMMENT ON COLUMN "sys_file_info"."create_time" IS '创建时间';
COMMENT ON COLUMN "sys_file_info"."create_user" IS '创建人';
COMMENT ON COLUMN "sys_file_info"."update_time" IS '修改时间';
COMMENT ON COLUMN "sys_file_info"."update_user" IS '修改人';
COMMENT ON TABLE "sys_file_info" IS '文件信息';

-- ----------------------------
-- Records of sys_file_info
-- ----------------------------
INSERT INTO "sys_file_info"
VALUES (10000, -1, 1, '1', 4, 'defaultBucket', 'defaultAvatar.png', '.png', 12, '11.56 kB', '10000.png', NULL, 'Y', 'N', '2020-12-29 20:07:14', NULL, NULL, NULL);

-- ----------------------------
-- Table structure for sys_log
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_log"
(
    "log_id"         int8 NOT NULL,
    "log_name"       varchar(255) COLLATE "pg_catalog"."default",
    "log_content"    varchar(255) COLLATE "pg_catalog"."default",
    "app_name"       varchar(255) COLLATE "pg_catalog"."default",
    "request_url"    varchar(255) COLLATE "pg_catalog"."default",
    "request_params" text COLLATE "pg_catalog"."default",
    "request_result" text COLLATE "pg_catalog"."default",
    "server_ip"      varchar(255) COLLATE "pg_catalog"."default",
    "client_ip"      varchar(255) COLLATE "pg_catalog"."default",
    "user_id"        int8,
    "http_method"    varchar(255) COLLATE "pg_catalog"."default",
    "client_browser" varchar(255) COLLATE "pg_catalog"."default",
    "client_os"      varchar(255) COLLATE "pg_catalog"."default",
    "create_time"    timestamp(6),
    "create_user"    int8,
    "update_time"    timestamp(6),
    "update_user"    int8
)
;
COMMENT ON COLUMN "sys_log"."log_id" IS '主键';
COMMENT ON COLUMN "sys_log"."log_name" IS '日志的名称，一般为业务名称';
COMMENT ON COLUMN "sys_log"."log_content" IS '日志记录的内容';
COMMENT ON COLUMN "sys_log"."app_name" IS '服务名称，一般为spring.application.name';
COMMENT ON COLUMN "sys_log"."request_url" IS '当前用户请求的url';
COMMENT ON COLUMN "sys_log"."request_params" IS 'http或方法的请求参数体';
COMMENT ON COLUMN "sys_log"."request_result" IS 'http或方法的请求结果';
COMMENT ON COLUMN "sys_log"."server_ip" IS '当前服务器的ip';
COMMENT ON COLUMN "sys_log"."client_ip" IS '客户端的ip';
COMMENT ON COLUMN "sys_log"."user_id" IS '用户id';
COMMENT ON COLUMN "sys_log"."http_method" IS '请求http方法';
COMMENT ON COLUMN "sys_log"."client_browser" IS '客户浏览器标识';
COMMENT ON COLUMN "sys_log"."client_os" IS '客户操作系统';
COMMENT ON COLUMN "sys_log"."create_time" IS '创建时间';
COMMENT ON COLUMN "sys_log"."create_user" IS '创建人';
COMMENT ON COLUMN "sys_log"."update_time" IS '修改时间';
COMMENT ON COLUMN "sys_log"."update_user" IS '修改人';
COMMENT ON TABLE "sys_log" IS '日志记录';

-- ----------------------------
-- Table structure for sys_login_log
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_login_log"
(
    "llg_id"         int8 NOT NULL,
    "llg_name"       varchar(255) COLLATE "pg_catalog"."default",
    "llg_succeed"    varchar(255) COLLATE "pg_catalog"."default",
    "llg_message"    text COLLATE "pg_catalog"."default",
    "llg_ip_address" varchar(255) COLLATE "pg_catalog"."default",
    "user_id"        int8,
    "create_time"    timestamp(6)
)
;
COMMENT ON COLUMN "sys_login_log"."llg_id" IS '主键';
COMMENT ON COLUMN "sys_login_log"."llg_name" IS '日志名称';
COMMENT ON COLUMN "sys_login_log"."llg_succeed" IS '是否执行成功';
COMMENT ON COLUMN "sys_login_log"."llg_message" IS '具体消息';
COMMENT ON COLUMN "sys_login_log"."llg_ip_address" IS '登录ip';
COMMENT ON COLUMN "sys_login_log"."user_id" IS '用户id';
COMMENT ON COLUMN "sys_login_log"."create_time" IS '创建时间';
COMMENT ON TABLE "sys_login_log" IS '登录记录';

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_menu"
(
    "menu_id"              int8                                         NOT NULL,
    "menu_parent_id"       int8                                         NOT NULL,
    "menu_pids"            varchar(1000) COLLATE "pg_catalog"."default" NOT NULL,
    "menu_name"            varchar(100) COLLATE "pg_catalog"."default"  NOT NULL,
    "menu_code"            varchar(50) COLLATE "pg_catalog"."default"   NOT NULL,
    "app_code"             varchar(50) COLLATE "pg_catalog"."default"   NOT NULL,
    "visible"              char(1) COLLATE "pg_catalog"."default"       NOT NULL,
    "menu_sort"            numeric(10, 2)                               NOT NULL,
    "status_flag"          int2                                         NOT NULL,
    "remark"               varchar(255) COLLATE "pg_catalog"."default",
    "layui_path"           varchar(255) COLLATE "pg_catalog"."default",
    "layui_icon"           varchar(255) COLLATE "pg_catalog"."default",
    "antdv_router"         varchar(255) COLLATE "pg_catalog"."default",
    "antdv_icon"           varchar(255) COLLATE "pg_catalog"."default",
    "antdv_component"      varchar(255) COLLATE "pg_catalog"."default",
    "antdv_link_open_type" int2,
    "antdv_link_url"       varchar(255) COLLATE "pg_catalog"."default",
    "antdv_uid_url"        varchar(255) COLLATE "pg_catalog"."default",
    "del_flag"             char(1) COLLATE "pg_catalog"."default"       NOT NULL,
    "create_time"          timestamp(6),
    "create_user"          int8,
    "update_time"          timestamp(6),
    "update_user"          int8
)
;
COMMENT ON COLUMN "sys_menu"."menu_id" IS '主键';
COMMENT ON COLUMN "sys_menu"."menu_parent_id" IS '父id，顶级节点的父id是-1';
COMMENT ON COLUMN "sys_menu"."menu_pids" IS '父id集合，中括号包住，逗号分隔';
COMMENT ON COLUMN "sys_menu"."menu_name" IS '菜单的名称';
COMMENT ON COLUMN "sys_menu"."menu_code" IS '菜单的编码';
COMMENT ON COLUMN "sys_menu"."app_code" IS '应用编码';
COMMENT ON COLUMN "sys_menu"."visible" IS '是否可见：Y-是，N-否';
COMMENT ON COLUMN "sys_menu"."menu_sort" IS '排序';
COMMENT ON COLUMN "sys_menu"."status_flag" IS '状态：1-启用，2-禁用';
COMMENT ON COLUMN "sys_menu"."remark" IS '备注';
COMMENT ON COLUMN "sys_menu"."layui_path" IS '菜单的路径，适用于layui-beetl版本';
COMMENT ON COLUMN "sys_menu"."layui_icon" IS '菜单的图标，适用于layui-beetl版本';
COMMENT ON COLUMN "sys_menu"."antdv_router" IS '路由地址，浏览器显示的URL，例如/menu，适用于antdvue版本';
COMMENT ON COLUMN "sys_menu"."antdv_icon" IS '图标，适用于antdvue版本';
COMMENT ON COLUMN "sys_menu"."antdv_component" IS '前端组件名，适用于antdvue版本';
COMMENT ON COLUMN "sys_menu"."antdv_link_open_type" IS '外部链接打开方式：1-内置打开外链，2-新页面外链，适用于antdvue版本';
COMMENT ON COLUMN "sys_menu"."antdv_link_url" IS '外部链接地址，适用于antdvue版本';
COMMENT ON COLUMN "sys_menu"."antdv_uid_url" IS '用于非菜单显示页面的重定向url设置';
COMMENT ON COLUMN "sys_menu"."del_flag" IS '是否删除：Y-被删除，N-未删除';
COMMENT ON COLUMN "sys_menu"."create_time" IS '创建时间';
COMMENT ON COLUMN "sys_menu"."create_user" IS '创建人';
COMMENT ON COLUMN "sys_menu"."update_time" IS '修改时间';
COMMENT ON COLUMN "sys_menu"."update_user" IS '修改人';
COMMENT ON TABLE "sys_menu" IS '系统菜单';

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO "sys_menu"
VALUES (1339550467939639301, -1, '[-1],', '主控面板', 'blackboard', 'system', 'Y', 10.00, 1, NULL, '', 'layui-icon-theme', '/dashboard', 'home-outlined', NULL, NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', NULL, '2021-01-08 20:52:34', 1339550467939639299);
INSERT INTO "sys_menu"
VALUES (1339550467939639302, 1339550467939639301, '[-1],[1339550467939639301],', '工作台', 'board_platform', 'system', 'Y', 10.10, 1, NULL, '/view/dashboard/workplace', 'layui-icon-rate-solid', '/dashboard/workplace', 'desktop-outlined', '/dashboard/workplace', NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', 1339550467939639299, '2021-01-08 20:52:34', 1339550467939639299);
INSERT INTO "sys_menu"
VALUES (1339550467939639303, 1339550467939639301, '[-1],[1339550467939639301],', '分析页', 'board_analyse', 'system', 'Y', 10.20, 1, NULL, '/view/dashboard/analysis', NULL, '/dashboard/analysis', 'bar-chart-outlined', '/dashboard/analysis', NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', NULL, '2021-01-08 20:52:34', 1339550467939639299);
INSERT INTO "sys_menu"
VALUES (1339550467939639304, -1, '[-1],', '用户权限', 'user_role', 'system', 'Y', 20.00, 1, NULL, '#', 'layui-icon-template-1', '/orginfo', 'setting-outlined', NULL, NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', NULL, '2021-02-19 22:17:55', 1339550467939639299);
INSERT INTO "sys_menu"
VALUES (1339550467939639305, 1339550467939639304, '[-1],[1339550467939639304],', '用户管理', 'org_user', 'system', 'Y', 20.10, 1, NULL, '/view/user', NULL, '/orginfo/user', 'team-outlined', '/orginfo/user/user', NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', NULL, NULL, NULL);
INSERT INTO "sys_menu"
VALUES (1339550467939639307, 1339550467939639304, '[-1],[1339550467939639304],', '职位管理', 'org_position', 'system', 'Y', 20.20, 1, NULL, '/view/position', '', '/orginfo/position', 'SolutionOutlined', '/orginfo/position/position', NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', NULL, '2021-02-19 22:27:51', 1339550467939639299);
INSERT INTO "sys_menu"
VALUES (1339550467939639309, 1339550467939639304, '[-1],[1339550467939639304],', '应用管理', 'auth_app', 'system', 'Y', 20.30, 1, NULL, '/view/app', '', '/orginfo/app', 'AppstoreOutlined', '/orginfo/app/app', NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', NULL, '2021-02-19 22:28:13', 1339550467939639299);
INSERT INTO "sys_menu"
VALUES (1339550467939639310, 1339550467939639304, '[-1],[1339550467939639304],', '菜单管理', 'auth_menu', 'system', 'Y', 20.50, 1, NULL, '/view/menu', '', '/orginfo/menu', 'bars-outlined', '/orginfo/menu/menu', NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', NULL, '2021-02-19 22:29:05', 1339550467939639299);
INSERT INTO "sys_menu"
VALUES (1339550467939639311, 1339550467939639304, '[-1],[1339550467939639304],', '角色管理', 'auth_role', 'system', 'Y', 20.40, 1, NULL, '/view/role', '', '/orginfo/role', 'idcard-outlined', '/orginfo/role/role', NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', NULL, '2021-02-19 22:28:36', 1339550467939639299);
INSERT INTO "sys_menu"
VALUES (1339550467939639312, 1339550467939639304, '[-1],[1339550467939639304],', '资源管理', 'auth_resource', 'system', 'Y', 20.60, 1, NULL, '/view/resource', '', '/orginfo/resource', 'CompressOutlined', '/orginfo/resource/resource', NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', NULL, '2021-02-19 22:29:13', 1339550467939639299);
INSERT INTO "sys_menu"
VALUES (1339550467939639313, -1, '[-1],', '基础数据', 'base', 'system', 'Y', 40.00, 1, NULL, '', 'layui-icon-component', '/basedata', 'DatabaseOutlined', NULL, NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', NULL, '2021-01-08 16:47:41', 1339550467939639299);
INSERT INTO "sys_menu"
VALUES (1339550467939639314, 1339550467939639313, '[-1],[1339550467939639313],', '系统配置', 'base_sysconfig', 'system', 'Y', 40.10, 1, NULL, '/view/config', NULL, '/basedata/sysconfig', 'RadarChartOutlined', '/basedata/sysconfig/sysconfig', NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', NULL, NULL, NULL);
INSERT INTO "sys_menu"
VALUES (1339550467939639315, 1339550467939639313, '[-1],[1339550467939639313],', '字典管理', 'base_dict', 'system', 'Y', 40.20, 1, NULL, '/view/dictType', NULL, '/basedata/dict', 'ContainerOutlined', '/basedata/dict/dict', NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', NULL, NULL, NULL);
INSERT INTO "sys_menu"
VALUES (1339550467939639316, 1339550467939639313, '[-1],[1339550467939639313],', '接口文档', 'base_apis', 'system', 'Y', 40.30, 1, NULL, '/view/api', NULL, '/basedata/api', 'ApiOutlined', '/basedata/api/api', NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', NULL, NULL, NULL);
INSERT INTO "sys_menu"
VALUES (1339550467939639317, -1, '[-1],', '系统功能', 'sys', 'system', 'Y', 50.00, 1, NULL, '', 'layui-icon-set', '/operation', 'ApartmentOutlined', NULL, NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', NULL, '2021-01-08 16:47:49', 1339550467939639299);
INSERT INTO "sys_menu"
VALUES (1339550467939639318, 1339550467939639317, '[-1],[1339550467939639317],', '文件管理', 'sys_file', 'system', 'Y', 50.10, 1, NULL, '/view/file', NULL, '/operation/file', 'FileOutlined', '/operation/file/file', NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', NULL, NULL, NULL);
INSERT INTO "sys_menu"
VALUES (1339550467939639319, 1339550467939639317, '[-1],[1339550467939639317],', '操作日志', 'operate_log', 'system', 'Y', 50.20, 1, NULL, '/view/log', NULL, '/operation/operatelog', 'HistoryOutlined', '/operation/operatelog/operatelog', NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', NULL, NULL, NULL);
INSERT INTO "sys_menu"
VALUES (1339550467939639334, 1339550467939639317, '[-1],[1339550467939639317],', '登录日志', 'login_log', 'system', 'Y', 50.50, 1, NULL, '/view/loginLog', NULL, '/system/loginlog', 'UserSwitchOutlined', '/operation/loginlog/loginlog', NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', NULL, NULL, NULL);
INSERT INTO "sys_menu"
VALUES (1339550467939639336, 1339550467939639317, '[-1],[1339550467939639317],', '多语言配置', 'languages', 'system', 'Y', 50.70, 1, NULL, '/view/i18n', 'layui-icon-star-fill', '/operation/language', 'FileWordOutlined', '/operation/language/language', 0, NULL, NULL, 'N', '2021-01-23 21:17:23', 1339550467939639299, '2021-01-25 21:59:08', 1339550467939639299);
INSERT INTO "sys_menu"
VALUES (1339550467939639350, -1, '[-1],', '通知管理', 'notice', 'system', 'Y', 60.00, 1, NULL, '', 'layui-icon-tips', '/notice', 'BellOutlined', NULL, NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', NULL, '2021-01-08 16:47:56', 1339550467939639299);
INSERT INTO "sys_menu"
VALUES (1339550467939639351, 1339550467939639350, '[-1],[1339550467939639350],', '通知发布', 'notice_update', 'system', 'Y', 60.10, 1, NULL, '/view/notice', NULL, '/notice/publish', 'NotificationOutlined', '/notice/publish/publish', NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', NULL, NULL, NULL);
INSERT INTO "sys_menu"
VALUES (1339550467939639352, 1339550467939639350, '[-1],[1339550467939639350],', '我的消息', 'notice_find', 'system', 'Y', 60.20, 1, NULL, '/view/message_list', NULL, '/notice/mynotice', 'MessageOutlined', '/notice/mynotice/mynotice', NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', NULL, NULL, NULL);
INSERT INTO "sys_menu"
VALUES (1339550467939639360, -1, '[-1],', '监控管理', 'monitor', 'system', 'Y', 70.00, 1, NULL, '', 'layui-icon-console', '/monitor', 'DashboardOutlined', NULL, NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', NULL, '2021-01-08 16:48:52', 1339550467939639299);
INSERT INTO "sys_menu"
VALUES (1339550467939639361, 1339550467939639360, '[-1],[1339550467939639360],', 'SQL监控', 'monitor_druid', 'system', 'Y', 70.10, 1, NULL, '/view/monitor/druid', NULL, '/monitor/druid', 'DesktopOutlined', '/monitor/druid', NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', NULL, NULL, NULL);
INSERT INTO "sys_menu"
VALUES (1339550467939639362, 1339550467939639360, '[-1],[1339550467939639360],', '服务器信息', 'monitor_server', 'system', 'Y', 70.50, 1, NULL, '/view/monitor/systemInfo', NULL, '/monitor/server', 'DesktopOutlined', '/monitor/server', NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', NULL, NULL, NULL);
INSERT INTO "sys_menu"
VALUES (1339550467939639390, -1, '[-1],', '个人信息', 'personal_info', 'system', 'N', 80.00, 1, NULL, '', NULL, '/personal/info', '', '/personal/info', NULL, NULL, NULL, 'N', '2020-12-29 19:51:14', NULL, NULL, NULL);
INSERT INTO sys_menu (menu_id, menu_parent_id, menu_pids, menu_name, menu_code, app_code, visible, menu_sort, status_flag, remark, layui_path, layui_icon, antdv_router, antdv_icon, antdv_component, antdv_link_open_type, antdv_link_url, antdv_uid_url, del_flag, create_time, create_user, update_time, update_user)
VALUES (1391637872319258625, 1391634554893230081, '[-1],[1391634554893230081],', '意见反馈', 'wechat_feedback', 'wechat', 'Y', 102.40, 1, NULL, NULL, NULL, '/pages/mine/feedback/feedback', 'https://www.wisdomsh.com.cn/static/www/images/feedBack.png', NULL, 0, NULL, NULL, 'N', '2021-05-10 14:14:58.800000', 1339550467939639299, '2021-05-10 15:51:35.449000', 1339550467939639299);
INSERT INTO sys_menu (menu_id, menu_parent_id, menu_pids, menu_name, menu_code, app_code, visible, menu_sort, status_flag, remark, layui_path, layui_icon, antdv_router, antdv_icon, antdv_component, antdv_link_open_type, antdv_link_url, antdv_uid_url, del_flag, create_time, create_user, update_time, update_user)
VALUES (1391634554893230081, -1, '[-1],', '管理类', 'wechat_manage', 'wechat', 'Y', 102.00, 1, NULL, NULL, NULL, '/pages', NULL, NULL, 0, NULL, NULL, 'N', '2021-05-10 14:01:47.864000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_menu (menu_id, menu_parent_id, menu_pids, menu_name, menu_code, app_code, visible, menu_sort, status_flag, remark, layui_path, layui_icon, antdv_router, antdv_icon, antdv_component, antdv_link_open_type, antdv_link_url, antdv_uid_url, del_flag, create_time, create_user, update_time, update_user)
VALUES (133955047939659370, -1, '[-1],', '报表类', 'wechat_report', 'wechat', 'Y', 101.00, 1, NULL, '', '', '', NULL, NULL, NULL, NULL, NULL, 'N', '2020-12-29 19:51:14.000000', NULL, '2021-01-08 16:48:52.000000', 1339550467939639299);


-- ----------------------------
-- Table structure for sys_menu_button
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_menu_button"
(
    "button_id"   int8                                        NOT NULL,
    "menu_id"     int8                                        NOT NULL,
    "button_name" varchar(100) COLLATE "pg_catalog"."default" NOT NULL,
    "button_code" varchar(100) COLLATE "pg_catalog"."default" NOT NULL,
    "del_flag"    char(1) COLLATE "pg_catalog"."default"      NOT NULL,
    "create_time" timestamp(6),
    "create_user" int8,
    "update_time" timestamp(6),
    "update_user" int8
)
;
COMMENT ON COLUMN "sys_menu_button"."button_id" IS '主键';
COMMENT ON COLUMN "sys_menu_button"."menu_id" IS '菜单id，按钮需要挂在菜单下';
COMMENT ON COLUMN "sys_menu_button"."button_name" IS '按钮的名称';
COMMENT ON COLUMN "sys_menu_button"."button_code" IS '按钮的编码';
COMMENT ON COLUMN "sys_menu_button"."del_flag" IS '是否删除：Y-被删除，N-未删除';
COMMENT ON COLUMN "sys_menu_button"."create_time" IS '创建时间';
COMMENT ON COLUMN "sys_menu_button"."create_user" IS '创建人';
COMMENT ON COLUMN "sys_menu_button"."update_time" IS '修改时间';
COMMENT ON COLUMN "sys_menu_button"."update_user" IS '修改人';
COMMENT ON TABLE "sys_menu_button" IS '菜单下的按钮';

-- ----------------------------
-- Records of sys_menu_button
-- ----------------------------
INSERT INTO "sys_menu_button"
VALUES (1347753823522807838, 1339550467939639311, '角色管理_新增角色', 'BUTTON_ROLE_ADD', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_menu_button"
VALUES (1347753823522807839, 1339550467939639311, '角色管理_修改角色', 'BUTTON_ROLE_EDIT', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_menu_button"
VALUES (1347753823522807840, 1339550467939639311, '角色管理_删除角色', 'BUTTON_ROLE_DELETE', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_menu_button"
VALUES (1347753823522807841, 1339550467939639311, '角色管理_分配菜单和按钮', 'BUTTON_ROLE_ASSIGN_MENU_BUTTON', 'N', NULL, NULL, NULL, NULL);
INSERT INTO "sys_menu_button"
VALUES (1347753823522807842, 1339550467939639311, '角色管理_分配资源', 'BUTTON_ROLE_ASSIGN_RESOURCE', 'N', NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for sys_message
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_message"
(
    "message_id"        int8                                   NOT NULL,
    "receive_user_id"   int8,
    "send_user_id"      int8,
    "message_title"     varchar(255) COLLATE "pg_catalog"."default",
    "message_content"   varchar(512) COLLATE "pg_catalog"."default",
    "message_type"      varchar(255) COLLATE "pg_catalog"."default",
    "priority_level"    varchar(50) COLLATE "pg_catalog"."default",
    "message_send_time" timestamp(6),
    "business_id"       int8,
    "business_type"     varchar(255) COLLATE "pg_catalog"."default",
    "read_flag"         int2,
    "del_flag"          char(1) COLLATE "pg_catalog"."default" NOT NULL,
    "create_user"       int8,
    "create_time"       timestamp(6),
    "update_user"       int8,
    "update_time"       timestamp(6)
)
;
COMMENT ON COLUMN "sys_message"."message_id" IS '主键';
COMMENT ON COLUMN "sys_message"."receive_user_id" IS '接收用户id';
COMMENT ON COLUMN "sys_message"."send_user_id" IS '发送用户id';
COMMENT ON COLUMN "sys_message"."message_title" IS '消息标题';
COMMENT ON COLUMN "sys_message"."message_content" IS '消息内容';
COMMENT ON COLUMN "sys_message"."message_type" IS '消息类型';
COMMENT ON COLUMN "sys_message"."priority_level" IS '优先级';
COMMENT ON COLUMN "sys_message"."message_send_time" IS '消息发送时间';
COMMENT ON COLUMN "sys_message"."business_id" IS '业务id';
COMMENT ON COLUMN "sys_message"."business_type" IS '业务类型(根据业务id和业务类型可以确定业务数据)';
COMMENT ON COLUMN "sys_message"."read_flag" IS '阅读状态：0-未读，1-已读';
COMMENT ON COLUMN "sys_message"."del_flag" IS '是否删除：Y-被删除，N-未删除';
COMMENT ON COLUMN "sys_message"."create_user" IS '创建人';
COMMENT ON COLUMN "sys_message"."create_time" IS '创建时间';
COMMENT ON COLUMN "sys_message"."update_user" IS '修改人';
COMMENT ON COLUMN "sys_message"."update_time" IS '修改时间';
COMMENT ON TABLE "sys_message" IS '系统消息';

-- ----------------------------
-- Records of sys_message
-- ----------------------------

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_notice"
(
    "notice_id"         int8                                   NOT NULL,
    "notice_title"      varchar(255) COLLATE "pg_catalog"."default",
    "notice_summary"    varchar(255) COLLATE "pg_catalog"."default",
    "notice_content"    varchar(512) COLLATE "pg_catalog"."default",
    "priority_level"    varchar(255) COLLATE "pg_catalog"."default",
    "notice_begin_time" timestamp(6),
    "notice_end_time"   timestamp(6),
    "notice_scope"      text COLLATE "pg_catalog"."default",
    "del_flag"          char(1) COLLATE "pg_catalog"."default" NOT NULL,
    "create_user"       int8,
    "create_time"       timestamp(6),
    "update_user"       int8,
    "update_time"       timestamp(6)
)
;
COMMENT ON COLUMN "sys_notice"."notice_id" IS '主键';
COMMENT ON COLUMN "sys_notice"."notice_title" IS '通知标题';
COMMENT ON COLUMN "sys_notice"."notice_summary" IS '通知摘要';
COMMENT ON COLUMN "sys_notice"."notice_content" IS '通知内容';
COMMENT ON COLUMN "sys_notice"."priority_level" IS '优先级';
COMMENT ON COLUMN "sys_notice"."notice_begin_time" IS '开始时间';
COMMENT ON COLUMN "sys_notice"."notice_end_time" IS '结束时间';
COMMENT ON COLUMN "sys_notice"."notice_scope" IS '通知范围（用户id字符串）';
COMMENT ON COLUMN "sys_notice"."del_flag" IS '是否删除：Y-被删除，N-未删除';
COMMENT ON COLUMN "sys_notice"."create_user" IS '创建人';
COMMENT ON COLUMN "sys_notice"."create_time" IS '创建时间';
COMMENT ON COLUMN "sys_notice"."update_user" IS '修改人';
COMMENT ON COLUMN "sys_notice"."update_time" IS '修改时间';
COMMENT ON TABLE "sys_notice" IS '通知管理';

-- ----------------------------
-- Records of sys_notice
-- ----------------------------

-- ----------------------------
-- Table structure for sys_resource
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_resource"
(
    "resource_id"                 int8                                        NOT NULL,
    "app_code"                    varchar(100) COLLATE "pg_catalog"."default",
    "resource_code"               varchar(200) COLLATE "pg_catalog"."default" NOT NULL,
    "resource_name"               varchar(100) COLLATE "pg_catalog"."default" NOT NULL,
    "project_code"                varchar(64) COLLATE "pg_catalog"."default",
    "class_name"                  varchar(100) COLLATE "pg_catalog"."default",
    "method_name"                 varchar(100) COLLATE "pg_catalog"."default",
    "modular_code"                varchar(100) COLLATE "pg_catalog"."default",
    "modular_name"                varchar(100) COLLATE "pg_catalog"."default",
    "ip_address"                  varchar(255) COLLATE "pg_catalog"."default",
    "view_flag"                   char(1) COLLATE "pg_catalog"."default",
    "url"                         varchar(100) COLLATE "pg_catalog"."default",
    "http_method"                 varchar(10) COLLATE "pg_catalog"."default",
    "required_login_flag"         char(1) COLLATE "pg_catalog"."default",
    "required_permission_flag"    char(1) COLLATE "pg_catalog"."default",
    "validate_groups"             text COLLATE "pg_catalog"."default",
    "param_field_descriptions"    text COLLATE "pg_catalog"."default",
    "response_field_descriptions" text COLLATE "pg_catalog"."default",
    "create_user"                 int8,
    "create_time"                 timestamp(6),
    "update_user"                 int8,
    "update_time"                 timestamp(6)
)
;
COMMENT ON COLUMN "sys_resource"."resource_id" IS '资源id';
COMMENT ON COLUMN "sys_resource"."app_code" IS '应用编码';
COMMENT ON COLUMN "sys_resource"."resource_code" IS '资源编码';
COMMENT ON COLUMN "sys_resource"."resource_name" IS '资源名称';
COMMENT ON COLUMN "sys_resource"."project_code" IS '项目编码，一般为spring.application.name';
COMMENT ON COLUMN "sys_resource"."class_name" IS '类名称';
COMMENT ON COLUMN "sys_resource"."method_name" IS '方法名称';
COMMENT ON COLUMN "sys_resource"."modular_code" IS '资源模块编码，一般为控制器类名排除Controller';
COMMENT ON COLUMN "sys_resource"."modular_name" IS '资源模块名称，一般为控制器名称';
COMMENT ON COLUMN "sys_resource"."ip_address" IS '资源初始化的服务器ip地址';
COMMENT ON COLUMN "sys_resource"."view_flag" IS '是否是视图类型：Y-是，N-否
如果是视图类型，url需要以 ''/view'' 开头，
视图类型的接口会渲染出html界面，而不是json数据，
视图层一般会在前后端不分离项目出现';
COMMENT ON COLUMN "sys_resource"."url" IS '资源url';
COMMENT ON COLUMN "sys_resource"."http_method" IS 'http请求方法';
COMMENT ON COLUMN "sys_resource"."required_login_flag" IS '是否需要登录：Y-是，N-否';
COMMENT ON COLUMN "sys_resource"."required_permission_flag" IS '是否需要鉴权：Y-是，N-否';
COMMENT ON COLUMN "sys_resource"."validate_groups" IS '需要进行参数校验的分组';
COMMENT ON COLUMN "sys_resource"."param_field_descriptions" IS '接口参数的字段描述';
COMMENT ON COLUMN "sys_resource"."response_field_descriptions" IS '接口返回结果的字段描述';
COMMENT ON COLUMN "sys_resource"."create_user" IS '创建人';
COMMENT ON COLUMN "sys_resource"."create_time" IS '创建时间';
COMMENT ON COLUMN "sys_resource"."update_user" IS '更新人';
COMMENT ON COLUMN "sys_resource"."update_time" IS '更新时间';
COMMENT ON TABLE "sys_resource" IS '资源';

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_role"
(
    "role_id"          int8                                        NOT NULL,
    "role_name"        varchar(100) COLLATE "pg_catalog"."default" NOT NULL,
    "role_code"        varchar(100) COLLATE "pg_catalog"."default" NOT NULL,
    "role_sort"        numeric(10, 2)                              NOT NULL,
    "data_scope_type"  int2                                        NOT NULL,
    "status_flag"      int2                                        NOT NULL,
    "remark"           varchar(255) COLLATE "pg_catalog"."default",
    "del_flag"         char(1) COLLATE "pg_catalog"."default"      NOT NULL,
    "create_time"      timestamp(6),
    "create_user"      int8,
    "update_time"      timestamp(6),
    "update_user"      int8,
    "role_system_flag" char(1) COLLATE "pg_catalog"."default",
    "role_type_code"   varchar(255) COLLATE "pg_catalog"."default"
)
;
COMMENT ON COLUMN "sys_role"."role_id" IS '主键id';
COMMENT ON COLUMN "sys_role"."role_name" IS '角色名称';
COMMENT ON COLUMN "sys_role"."role_code" IS '角色编码';
COMMENT ON COLUMN "sys_role"."role_sort" IS '序号';
COMMENT ON COLUMN "sys_role"."data_scope_type" IS '数据范围类型：10-仅本人数据，20-本部门数据，30-本部门及以下数据，40-指定部门数据，50-全部数据';
COMMENT ON COLUMN "sys_role"."status_flag" IS '状态：1-启用，2-禁用';
COMMENT ON COLUMN "sys_role"."remark" IS '备注';
COMMENT ON COLUMN "sys_role"."del_flag" IS '是否删除：Y-已删除，N-未删除';
COMMENT ON COLUMN "sys_role"."create_time" IS '创建时间';
COMMENT ON COLUMN "sys_role"."create_user" IS '创建人';
COMMENT ON COLUMN "sys_role"."update_time" IS '更新时间';
COMMENT ON COLUMN "sys_role"."update_user" IS '更新人';
COMMENT ON COLUMN "sys_role"."role_system_flag" IS '是否是系统角色:Y-是,N-否';
COMMENT ON COLUMN "sys_role"."role_type_code" IS '字典:角色类型';
COMMENT ON TABLE "sys_role" IS '系统角色';

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO "sys_role"
VALUES (1339550467939639303, '超级管理员', 'superAdmin', 1.00, 50, 1, '备注', 'N', '2020-12-17 20:41:25', -1, '2020-12-17 20:41:30', -1, 'Y', 'role_system');
INSERT INTO sys_role (role_id, role_name, role_code, role_sort, data_scope_type, status_flag, remark, del_flag, create_time, create_user, update_time, update_user, role_system_flag, role_type_code)
VALUES (2, '系统管理员', 'XTGLY', 2.00, 30, 1, NULL, 'N', '2021-05-07 20:00:00.000000', NULL, NULL, NULL, 'Y', 'role_system');
INSERT INTO sys_role (role_id, role_name, role_code, role_sort, data_scope_type, status_flag, remark, del_flag, create_time, create_user, update_time, update_user, role_system_flag, role_type_code)
VALUES (37, '用户管理员', 'YHGLY', 3.00, 30, 1, NULL, 'N', '2021-05-07 20:00:00.000000', NULL, NULL, NULL, 'N', 'role_system');
INSERT INTO sys_role (role_id, role_name, role_code, role_sort, data_scope_type, status_flag, remark, del_flag, create_time, create_user, update_time, update_user, role_system_flag, role_type_code)
VALUES (35, '职务管理员', 'ZWGLY', 4.00, 30, 1, NULL, 'N', '2021-05-07 20:00:00.000000', NULL, NULL, NULL, 'N', 'role_system');
INSERT INTO sys_role (role_id, role_name, role_code, role_sort, data_scope_type, status_flag, remark, del_flag, create_time, create_user, update_time, update_user, role_system_flag, role_type_code)
VALUES (39, '意见反馈处理员', 'YJFKCLY', 5.00, 30, 1, NULL, 'N', '2021-05-07 20:00:00.000000', NULL, NULL, NULL, 'N', 'role_system');

-- ----------------------------
-- Table structure for sys_role_data_scope
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_role_data_scope"
(
    "role_data_scope_id" int8 NOT NULL,
    "role_id"            int8 NOT NULL,
    "organization_id"    int8 NOT NULL,
    "create_time"        timestamp(6),
    "create_user"        int8,
    "update_time"        timestamp(6),
    "update_user"        int8
)
;
COMMENT ON COLUMN "sys_role_data_scope"."role_data_scope_id" IS '主键';
COMMENT ON COLUMN "sys_role_data_scope"."role_id" IS '角色id';
COMMENT ON COLUMN "sys_role_data_scope"."organization_id" IS '机构id';
COMMENT ON COLUMN "sys_role_data_scope"."create_time" IS '创建时间';
COMMENT ON COLUMN "sys_role_data_scope"."create_user" IS '创建人';
COMMENT ON COLUMN "sys_role_data_scope"."update_time" IS '修改时间';
COMMENT ON COLUMN "sys_role_data_scope"."update_user" IS '修改人';
COMMENT ON TABLE "sys_role_data_scope" IS '角色数据范围';

-- ----------------------------
-- Records of sys_role_data_scope
-- ----------------------------
INSERT INTO "sys_role_data_scope"
VALUES (1386170608925876226, 1339550467939639304, 1339554696976781409, '2021-04-25 12:10:02', 1339550467939639299, NULL, NULL);

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_role_menu"
(
    "role_menu_id" int8 NOT NULL,
    "role_id"      int8 NOT NULL,
    "menu_id"      int8 NOT NULL,
    "create_time"  timestamp(6),
    "create_user"  int8,
    "update_time"  timestamp(6),
    "update_user"  int8
)
;
COMMENT ON COLUMN "sys_role_menu"."role_menu_id" IS '主键';
COMMENT ON COLUMN "sys_role_menu"."role_id" IS '角色id';
COMMENT ON COLUMN "sys_role_menu"."menu_id" IS '菜单id';
COMMENT ON COLUMN "sys_role_menu"."create_time" IS '创建时间';
COMMENT ON COLUMN "sys_role_menu"."create_user" IS '创建人';
COMMENT ON COLUMN "sys_role_menu"."update_time" IS '修改时间';
COMMENT ON COLUMN "sys_role_menu"."update_user" IS '修改人';
COMMENT ON TABLE "sys_role_menu" IS '角色菜单关联';

INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392012152629895169, 39, 1391637872319258625, '2021-05-11 15:02:14.179000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392012152629895170, 39, 1391634554893230081, '2021-05-11 15:02:14.179000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243816022017, 2, 1339550467939639301, '2021-05-11 18:25:15.268000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243816022018, 2, 1339550467939639302, '2021-05-11 18:25:15.268000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243816022019, 2, 1339550467939639303, '2021-05-11 18:25:15.268000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243820216322, 2, 1339550467939639305, '2021-05-11 18:25:15.269000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243820216323, 2, 1339550467939639307, '2021-05-11 18:25:15.269000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243820216324, 2, 1339550467939639319, '2021-05-11 18:25:15.269000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243820216325, 2, 1339550467939639334, '2021-05-11 18:25:15.269000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243824410625, 2, 1391634554893230081, '2021-05-11 18:25:15.269000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243824410626, 2, 1391637872319258625, '2021-05-11 18:25:15.270000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243824410627, 2, 1391641869201563649, '2021-05-11 18:25:15.270000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243824410628, 2, 1391637003129446402, '2021-05-11 18:25:15.270000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243824410629, 2, 1391636112292831234, '2021-05-11 18:25:15.270000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243824410630, 2, 1391635223364624386, '2021-05-11 18:25:15.270000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243828604930, 2, 1391640287378530306, '2021-05-11 18:25:15.271000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243828604931, 2, 1392055650540335106, '2021-05-11 18:25:15.271000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243828604932, 2, 133955047939659370, '2021-05-11 18:25:15.271000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243828604933, 2, 1391633923667255297, '2021-05-11 18:25:15.271000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243828604934, 2, 133955047939659371, '2021-05-11 18:25:15.271000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243832799234, 2, 133955047939659372, '2021-05-11 18:25:15.271000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243832799235, 2, 1391642191856787458, '2021-05-11 18:25:15.272000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243832799236, 2, 1339550467939639370, '2021-05-11 18:25:15.272000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243832799237, 2, 1339550467939639371, '2021-05-11 18:25:15.272000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243832799238, 2, 1339550467939639372, '2021-05-11 18:25:15.272000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243832799239, 2, 1339550467939639373, '2021-05-11 18:25:15.272000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243832799240, 2, 133955047939649370, '2021-05-11 18:25:15.272000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243836993537, 2, 133955047939649371, '2021-05-11 18:25:15.273000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243836993538, 2, 133955047939649372, '2021-05-11 18:25:15.273000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243836993539, 2, 1391667156899454978, '2021-05-11 18:25:15.273000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243836993540, 2, 1391667879175380994, '2021-05-11 18:25:15.273000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243836993541, 2, 1391668199066558466, '2021-05-11 18:25:15.273000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243836993542, 2, 1391668611735740418, '2021-05-11 18:25:15.273000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243841187841, 2, 1391670116429717506, '2021-05-11 18:25:15.273000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243841187842, 2, 1391670602016874498, '2021-05-11 18:25:15.274000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243841187843, 2, 1339550467939639304, '2021-05-11 18:25:15.274000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392063243841187844, 2, 1339550467939639317, '2021-05-11 18:25:15.274000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392046044766285826, 37, 1339550467939639305, '2021-05-11 17:16:54.696000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392046044770480129, 37, 1339550467939639304, '2021-05-11 17:16:54.697000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392065527899762689, 35, 1339550467939639307, '2021-05-11 18:34:19.837000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_role_menu (role_menu_id, role_id, menu_id, create_time, create_user, update_time, update_user)
VALUES (1392065527908151298, 35, 1339550467939639304, '2021-05-11 18:34:19.838000', 1339550467939639299, NULL, NULL);

-- ----------------------------
-- Table structure for sys_role_menu_button
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_role_menu_button"
(
    "role_button_id" int8                                        NOT NULL,
    "role_id"        int8                                        NOT NULL,
    "button_id"      int8                                        NOT NULL,
    "button_code"    varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
    "create_time"    timestamp(6),
    "create_user"    int8,
    "update_time"    timestamp(6),
    "update_user"    int8
)
;
COMMENT ON COLUMN "sys_role_menu_button"."role_button_id" IS '主键';
COMMENT ON COLUMN "sys_role_menu_button"."role_id" IS '角色id';
COMMENT ON COLUMN "sys_role_menu_button"."button_id" IS '按钮id';
COMMENT ON COLUMN "sys_role_menu_button"."button_code" IS '按钮编码';
COMMENT ON COLUMN "sys_role_menu_button"."create_time" IS '创建时间';
COMMENT ON COLUMN "sys_role_menu_button"."create_user" IS '创建人';
COMMENT ON COLUMN "sys_role_menu_button"."update_time" IS '修改时间';
COMMENT ON COLUMN "sys_role_menu_button"."update_user" IS '修改人';
COMMENT ON TABLE "sys_role_menu_button" IS '角色按钮关联';


-- ----------------------------
-- Table structure for sys_role_resource
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_role_resource"
(
    "role_resource_id" int8                                        NOT NULL,
    "role_id"          int8                                        NOT NULL,
    "resource_code"    varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
    "create_time"      timestamp(6),
    "create_user"      int8,
    "update_time"      timestamp(6),
    "update_user"      int8
)
;
COMMENT ON COLUMN "sys_role_resource"."role_resource_id" IS '主键';
COMMENT ON COLUMN "sys_role_resource"."role_id" IS '角色id';
COMMENT ON COLUMN "sys_role_resource"."resource_code" IS '资源编码';
COMMENT ON COLUMN "sys_role_resource"."create_time" IS '创建时间';
COMMENT ON COLUMN "sys_role_resource"."create_user" IS '创建人';
COMMENT ON COLUMN "sys_role_resource"."update_time" IS '修改时间';
COMMENT ON COLUMN "sys_role_resource"."update_user" IS '修改人';
COMMENT ON TABLE "sys_role_resource" IS '角色资源关联';

-- ----------------------------
-- Table structure for sys_sms
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_sms"
(
    "sms_id"        int8 NOT NULL,
    "phone_number"  varchar(11) COLLATE "pg_catalog"."default",
    "validate_code" varchar(100) COLLATE "pg_catalog"."default",
    "template_code" varchar(255) COLLATE "pg_catalog"."default",
    "biz_id"        varchar(20) COLLATE "pg_catalog"."default",
    "status_flag"   int2,
    "source"        int4,
    "invalid_time"  timestamp(6),
    "create_time"   timestamp(6),
    "create_user"   int8,
    "update_time"   timestamp(6),
    "update_user"   int8
)
;
COMMENT ON COLUMN "sys_sms"."sms_id" IS '主键';
COMMENT ON COLUMN "sys_sms"."phone_number" IS '手机号';
COMMENT ON COLUMN "sys_sms"."validate_code" IS '短信验证码';
COMMENT ON COLUMN "sys_sms"."template_code" IS '短信模板编号';
COMMENT ON COLUMN "sys_sms"."biz_id" IS '业务id';
COMMENT ON COLUMN "sys_sms"."status_flag" IS '发送状态：1-未发送，2-发送成功，3-发送失败，4-失效';
COMMENT ON COLUMN "sys_sms"."source" IS '来源：1-app，2-pc，3-其他';
COMMENT ON COLUMN "sys_sms"."invalid_time" IS '短信失效截止时间';
COMMENT ON COLUMN "sys_sms"."create_time" IS '创建时间';
COMMENT ON COLUMN "sys_sms"."create_user" IS '创建人';
COMMENT ON COLUMN "sys_sms"."update_time" IS '修改时间';
COMMENT ON COLUMN "sys_sms"."update_user" IS '修改人';
COMMENT ON TABLE "sys_sms" IS '短信发送记录';

-- ----------------------------
-- Records of sys_sms
-- ----------------------------

-- ----------------------------
-- Table structure for sys_timers
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_timers"
(
    "timer_id"     int8                                   NOT NULL,
    "timer_name"   varchar(255) COLLATE "pg_catalog"."default",
    "action_class" varchar(255) COLLATE "pg_catalog"."default",
    "cron"         varchar(255) COLLATE "pg_catalog"."default",
    "job_status"   int4,
    "params"       VARCHAR(255) COLLATE "pg_catalog"."default",
    "remark"       varchar(255) COLLATE "pg_catalog"."default",
    "del_flag"     char(1) COLLATE "pg_catalog"."default" NOT NULL,
    "create_time"  timestamp(6),
    "create_user"  int8,
    "update_time"  timestamp(6),
    "update_user"  int8
)
;
COMMENT ON COLUMN "sys_timers"."timer_id" IS '定时器id';
COMMENT ON COLUMN "sys_timers"."timer_name" IS '任务名称';
COMMENT ON COLUMN "sys_timers"."action_class" IS '执行任务的class的类名（实现了TimerAction接口的类的全称）';
COMMENT ON COLUMN "sys_timers"."cron" IS '定时任务表达式';
COMMENT ON COLUMN "sys_timers"."job_status" IS '状态：1-运行，2-停止';
COMMENT ON COLUMN "sys_timers"."params" IS '定时任务参数';
COMMENT ON COLUMN "sys_timers"."remark" IS '备注信息';
COMMENT ON COLUMN "sys_timers"."del_flag" IS '是否删除：Y-被删除，N-未删除';
COMMENT ON COLUMN "sys_timers"."create_time" IS '创建时间';
COMMENT ON COLUMN "sys_timers"."create_user" IS '创建人';
COMMENT ON COLUMN "sys_timers"."update_time" IS '修改时间';
COMMENT ON COLUMN "sys_timers"."update_user" IS '修改人';
COMMENT ON TABLE "sys_timers" IS '定时任务';

-- ----------------------------
-- Records of sys_timers
-- ----------------------------
INSERT INTO "sys_timers"
VALUES (1355878268976271362, '定时刷新服务器状态', 'cn.stylefeng.roses.kernel.monitor.system.holder.SystemHardwareInfoHolder', '0/5 * * * * ? ', 1, '', '每30分钟执行一次，刷新服务器状态', 'N', '2021-01-31 21:59:05', 1339550467939639299, '2021-01-31 22:00:23', 1339550467939639299);

-- ----------------------------
-- Table structure for sys_translation
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_translation"
(
    "tran_id"            int8                                        NOT NULL,
    "tran_code"          varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
    "tran_name"          varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
    "tran_language_code" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
    "tran_value"         varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
    "create_time"        timestamp(6),
    "create_user"        int8,
    "update_time"        timestamp(6),
    "update_user"        int8
)
;
COMMENT ON COLUMN "sys_translation"."tran_id" IS '主键id';
COMMENT ON COLUMN "sys_translation"."tran_code" IS '编码';
COMMENT ON COLUMN "sys_translation"."tran_name" IS '多语言条例名称';
COMMENT ON COLUMN "sys_translation"."tran_language_code" IS '语种字典';
COMMENT ON COLUMN "sys_translation"."tran_value" IS '翻译的值';
COMMENT ON COLUMN "sys_translation"."create_time" IS '创建时间';
COMMENT ON COLUMN "sys_translation"."create_user" IS '创建人';
COMMENT ON COLUMN "sys_translation"."update_time" IS '更新时间';
COMMENT ON COLUMN "sys_translation"."update_user" IS '更新人';
COMMENT ON TABLE "sys_translation" IS '多语言表';

-- ----------------------------
-- Records of sys_translation
-- ----------------------------
INSERT INTO "sys_translation"
VALUES (1355348835513200642, 'MENU_BLACKBOARD', '菜单_主控面板', 'chinese', '主控面板', '2021-01-30 10:55:18', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355348835513200643, 'MENU_BLACKBOARD', '菜单_主控面板', 'english', 'dashboard', '2021-01-30 10:55:18', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355348956036526081, 'MENU_BOARD_PLATFORM', '菜单_工作台', 'chinese', '工作台', '2021-01-30 10:55:47', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355348956036526082, 'MENU_BOARD_PLATFORM', '菜单_工作台', 'english', 'platform', '2021-01-30 10:55:47', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355352667639050242, 'MENU_BOARD_ANALYSE', '菜单_分析页', 'chinese', '分析页', '2021-01-30 11:10:32', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355352667639050243, 'MENU_BOARD_ANALYSE', '菜单_分析页', 'english', 'analyse', '2021-01-30 11:10:32', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355352795519184897, 'MENU_ORG', '菜单_组织机构', 'chinese', '组织机构', '2021-01-30 11:11:02', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355352795519184898, 'MENU_ORG', '菜单_组织机构', 'english', 'organiztion', '2021-01-30 11:11:02', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355354480979275777, 'MENU_ORG_USER', '菜单_用户管理', 'chinese', '用户管理', '2021-01-30 11:17:44', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355354480979275778, 'MENU_ORG_USER', '菜单_用户管理', 'english', 'users', '2021-01-30 11:17:44', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355354599871016962, 'MENU_ORG_MAIN', '菜单_机构管理', 'chinese', '机构管理', '2021-01-30 11:18:13', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355354599871016963, 'MENU_ORG_MAIN', '菜单_机构管理', 'english', 'organization', '2021-01-30 11:18:13', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355354696272900097, 'MENU_ORG_POSITION', '菜单_职位管理', 'chinese', '职位管理', '2021-01-30 11:18:36', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355354696272900098, 'MENU_ORG_POSITION', '菜单_职位管理', 'english', 'position', '2021-01-30 11:18:36', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355354785196339201, 'MENU_AUTH', '菜单_权限管理', 'chinese', '权限管理', '2021-01-30 11:18:57', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355354785196339202, 'MENU_AUTH', '菜单_权限管理', 'english', 'authority', '2021-01-30 11:18:57', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355354906436890626, 'MENU_AUTH_APP', '菜单_应用管理', 'chinese', '应用管理', '2021-01-30 11:19:26', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355354906436890627, 'MENU_AUTH_APP', '菜单_应用管理', 'english', 'apps', '2021-01-30 11:19:26', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355355090189348866, 'MENU_AUTH_MENU', '菜单_菜单管理', 'chinese', '菜单管理', '2021-01-30 11:20:09', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355355090189348867, 'MENU_AUTH_MENU', '菜单_菜单管理', 'english', 'menus', '2021-01-30 11:20:09', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355355153632391170, 'MENU_AUTH_ROLE', '菜单_角色管理', 'chinese', '角色管理', '2021-01-30 11:20:25', 1339550467939639299, '2021-01-30 11:21:33', 1339550467939639299);
INSERT INTO "sys_translation"
VALUES (1355355153632391171, 'MENU_AUTH_ROLE', '菜单_角色管理', 'english', 'roles', '2021-01-30 11:20:25', 1339550467939639299, '2021-01-30 11:21:33', 1339550467939639299);
INSERT INTO "sys_translation"
VALUES (1355355326739705858, 'MENU_AUTH_RESOURCE', '菜单_资源管理', 'chinese', '资源管理', '2021-01-30 11:21:06', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355355326739705859, 'MENU_AUTH_RESOURCE', '菜单_资源管理', 'english', 'resource', '2021-01-30 11:21:06', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355355406259515393, 'MENU_BASE', '菜单_基础数据', 'chinese', '基础数据', '2021-01-30 11:21:25', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355355406259515394, 'MENU_BASE', '菜单_基础数据', 'english', 'base data', '2021-01-30 11:21:25', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355355520512356354, 'MENU_BASE_SYSCONFIG', '菜单_系统配置', 'chinese', '系统配置', '2021-01-30 11:21:52', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355355520512356355, 'MENU_BASE_SYSCONFIG', '菜单_系统配置', 'english', 'config', '2021-01-30 11:21:52', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355355620575866882, 'MENU_BASE_DICT', '菜单_字典管理', 'chinese', '字典管理', '2021-01-30 11:22:16', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355355620575866883, 'MENU_BASE_DICT', '菜单_字典管理', 'english', 'dict', '2021-01-30 11:22:16', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355355711239942145, 'MENU_BASE_APIS', '菜单_接口文档', 'chinese', '接口文档', '2021-01-30 11:22:38', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355355711239942146, 'MENU_BASE_APIS', '菜单_接口文档', 'english', 'apis', '2021-01-30 11:22:38', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355355878345207809, 'MENU_SYS', '菜单_系统功能', 'chinese', '系统功能', '2021-01-30 11:23:17', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355355878345207810, 'MENU_SYS', '菜单_系统功能', 'english', 'system', '2021-01-30 11:23:17', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355356005545865218, 'MENU_SYS_FILE', '菜单_文件管理', 'chinese', '文件管理', '2021-01-30 11:23:48', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355356005545865219, 'MENU_SYS_FILE', '菜单_文件管理', 'english', 'file', '2021-01-30 11:23:48', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355356091415851010, 'MENU_OPERATE_LOG', '菜单_操作日志', 'chinese', '操作日志', '2021-01-30 11:24:08', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355356091415851011, 'MENU_OPERATE_LOG', '菜单_操作日志', 'english', 'operate log', '2021-01-30 11:24:08', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355356171220873218, 'MENU_LOGIN_LOG', '菜单_登录日志', 'chinese', '登录日志', '2021-01-30 11:24:27', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355356171220873219, 'MENU_LOGIN_LOG', '菜单_登录日志', 'english', 'login log', '2021-01-30 11:24:27', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355356268293844993, 'MENU_SYS_ONLINE', '菜单_在线用户', 'chinese', '在线用户', '2021-01-30 11:24:50', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355356268293844994, 'MENU_SYS_ONLINE', '菜单_在线用户', 'english', 'login user', '2021-01-30 11:24:50', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355356371410808833, 'MENU_SYS_TIMER', '菜单_定时任务', 'chinese', '定时任务', '2021-01-30 11:25:15', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355356371410808834, 'MENU_SYS_TIMER', '菜单_定时任务', 'english', 'timers', '2021-01-30 11:25:15', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355356481783918593, 'MENU_DATASOURCES', '菜单_多数据源', 'chinese', '多数据源', '2021-01-30 11:25:41', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355356481783918594, 'MENU_DATASOURCES', '菜单_多数据源', 'english', 'datasources', '2021-01-30 11:25:41', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355356554374737921, 'MENU_LANGUAGES', '菜单_多语言配置', 'chinese', '多语言配置', '2021-01-30 11:25:59', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355356554374737922, 'MENU_LANGUAGES', '菜单_多语言配置', 'english', 'languages', '2021-01-30 11:25:59', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355356772600180738, 'MENU_NOTICE', '菜单_通知管理', 'chinese', '通知管理', '2021-01-30 11:26:51', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355356772600180739, 'MENU_NOTICE', '菜单_通知管理', 'english', 'notice', '2021-01-30 11:26:51', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355356847015522305, 'MENU_NOTICE_UPDATE', '菜单_通知发布', 'chinese', '通知发布', '2021-01-30 11:27:08', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355356847015522306, 'MENU_NOTICE_UPDATE', '菜单_通知发布', 'english', 'notice deploy', '2021-01-30 11:27:08', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355356922198421505, 'MENU_NOTICE_FIND', '菜单_我的消息', 'chinese', '我的消息', '2021-01-30 11:27:26', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355356922198421506, 'MENU_NOTICE_FIND', '菜单_我的消息', 'english', 'my notice', '2021-01-30 11:27:26', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355356997855277058, 'MENU_MONITOR', '菜单_监控管理', 'chinese', '监控管理', '2021-01-30 11:27:44', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355356997855277059, 'MENU_MONITOR', '菜单_监控管理', 'english', 'monitor', '2021-01-30 11:27:44', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355357305746550786, 'MENU_MONITOR_DRUID', '菜单_SQL监控', 'chinese', 'SQL监控', '2021-01-30 11:28:58', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355357305746550787, 'MENU_MONITOR_DRUID', '菜单_SQL监控', 'english', 'druid monitor', '2021-01-30 11:28:58', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355357401196326913, 'MENU_MONITOR_SERVER', '菜单_服务器信息', 'chinese', '服务器信息', '2021-01-30 11:29:20', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355357401196326914, 'MENU_MONITOR_SERVER', '菜单_服务器信息', 'english', 'server info', '2021-01-30 11:29:20', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355363229903204353, 'MENU_CHANGE_PASSWORD', '菜单_修改密码', 'chinese', '修改密码', '2021-01-30 11:52:30', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355363229903204354, 'MENU_CHANGE_PASSWORD', '菜单_修改密码', 'english', 'change password', '2021-01-30 11:52:30', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355363314489733122, 'MENU_PERSONAL', '菜单_个人中心', 'chinese', '个人中心', '2021-01-30 11:52:50', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355363314489733123, 'MENU_PERSONAL', '菜单_个人中心', 'english', 'personal', '2021-01-30 11:52:50', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355363436573339649, 'MENU_LOGOUT', '菜单_退出', 'chinese', '退出', '2021-01-30 11:53:19', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355363436573339650, 'MENU_LOGOUT', '菜单_退出', 'english', 'logout', '2021-01-30 11:53:19', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355388566909333506, 'FIELD_BASIC_INFO', '个人中心_选项卡_基本信息', 'chinese', '基本信息', '2021-01-30 13:33:11', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355388566909333507, 'FIELD_BASIC_INFO', '个人中心_选项卡_基本信息', 'english', 'basic info', '2021-01-30 13:33:11', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355388672819703810, 'FIELD_OTHER', '个人中心_选项卡_其他', 'chinese', '其他', '2021-01-30 13:33:36', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355388672819703811, 'FIELD_OTHER', '个人中心_选项卡_其他', 'english', 'others', '2021-01-30 13:33:36', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355388784606294017, 'FIELD_ACCOUNT', '个人中心_字段_账号', 'chinese', '账号', '2021-01-30 13:34:03', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355388784606294018, 'FIELD_ACCOUNT', '个人中心_字段_账号', 'english', 'account', '2021-01-30 13:34:03', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355388873777197057, 'FIELD_SEX', '个人中心_字段_性别', 'chinese', '性别', '2021-01-30 13:34:24', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355388873777197058, 'FIELD_SEX', '个人中心_字段_性别', 'english', 'sex', '2021-01-30 13:34:24', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355388954651766786, 'FIELD_EMAIL', '个人中心_字段_邮箱', 'chinese', '邮箱', '2021-01-30 13:34:43', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355388954651766787, 'FIELD_EMAIL', '个人中心_字段_邮箱', 'english', 'email', '2021-01-30 13:34:43', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355389060402753538, 'FIELD_NAME', '个人中心_字段_姓名', 'chinese', '姓名', '2021-01-30 13:35:09', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355389060402753539, 'FIELD_NAME', '个人中心_字段_姓名', 'english', 'name', '2021-01-30 13:35:09', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355389141315072001, 'FIELD_BIRTHDAY', '个人中心_字段_生日', 'chinese', '生日', '2021-01-30 13:35:28', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355389141315072002, 'FIELD_BIRTHDAY', '个人中心_字段_生日', 'english', 'birthday', '2021-01-30 13:35:28', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355389290334498817, 'FIELD_PHONE', '个人中心_字段_电话', 'chinese', '电话', '2021-01-30 13:36:03', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355389290334498818, 'FIELD_PHONE', '个人中心_字段_电话', 'english', 'phone', '2021-01-30 13:36:03', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355389380272959489, 'BTN_UPDATE_INFO', '个人中心_按钮_更新基本信息', 'chinese', '更新基本信息', '2021-01-30 13:36:25', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355389380272959490, 'BTN_UPDATE_INFO', '个人中心_按钮_更新基本信息', 'english', 'update', '2021-01-30 13:36:25', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355391961791590402, 'TITLE_CHANGE_PASSWORD', '修改密码_标题_修改密码', 'chinese', '修改密码', '2021-01-30 13:46:40', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355391961791590403, 'TITLE_CHANGE_PASSWORD', '修改密码_标题_修改密码', 'english', 'change password', '2021-01-30 13:46:40', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355392062836568065, 'FIELD_OLD_PASSWORD', '修改密码_字段_旧密码', 'chinese', '旧密码', '2021-01-30 13:47:04', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355392062836568066, 'FIELD_OLD_PASSWORD', '修改密码_字段_旧密码', 'english', 'old password', '2021-01-30 13:47:04', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355392146118668290, 'FIELD_NEW_PASSWORD', '修改密码_字段_新密码', 'chinese', '新密码', '2021-01-30 13:47:24', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355392146118668291, 'FIELD_NEW_PASSWORD', '修改密码_字段_新密码', 'english', 'new password', '2021-01-30 13:47:24', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355392231485337601, 'FIELD_REPEAT_PASSWORD', '修改密码_字段_重复密码', 'chinese', '重复密码', '2021-01-30 13:47:45', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355392231485337602, 'FIELD_REPEAT_PASSWORD', '修改密码_字段_重复密码', 'english', 'repeat password', '2021-01-30 13:47:45', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355392328214376450, 'BTN_SAVE', '按钮_保存', 'chinese', '保存', '2021-01-30 13:48:08', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355392328214376451, 'BTN_SAVE', '按钮_保存', 'english', 'save', '2021-01-30 13:48:08', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355392385093332993, 'BTN_CANCEL', '按钮_取消', 'chinese', '取消', '2021-01-30 13:48:21', 1339550467939639299, NULL, NULL);
INSERT INTO "sys_translation"
VALUES (1355392385093332994, 'BTN_CANCEL', '按钮_取消', 'english', 'cancel', '2021-01-30 13:48:21', 1339550467939639299, NULL, NULL);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_user"
(
    "user_id"          int8                                         NOT NULL,
    "real_name"        varchar(100) COLLATE "pg_catalog"."default"  NOT NULL,
    "nick_name"        varchar(50) COLLATE "pg_catalog"."default",
    "account"          varchar(50) COLLATE "pg_catalog"."default",
    "password"         varchar(100) COLLATE "pg_catalog"."default",
    "avatar"           int8,
    "birthday"         date,
    "sex"              char(1) COLLATE "pg_catalog"."default"       NOT NULL,
    "email"            varchar(50) COLLATE "pg_catalog"."default",
    "phone"            varchar(50) COLLATE "pg_catalog"."default",
    "tel"              varchar(50) COLLATE "pg_catalog"."default",
    "id_number"        varchar(32) COLLATE "pg_catalog"."default",
    "face_url"         varchar(255) COLLATE "pg_catalog"."default",
    "super_admin_flag" char(1) COLLATE "pg_catalog"."default"       NOT NULL,
    "status_flag"      int2                                         NOT NULL,
    "last_login_ip"    varchar(100) COLLATE "pg_catalog"."default",
    "last_login_time"  timestamp(6),
    "del_flag"         char(1) COLLATE "pg_catalog"."default"       NOT NULL,
    "create_time"      timestamp(6),
    "create_user"      int8,
    "update_time"      timestamp(6),
    "update_user"      int8,
    "account_type"     varchar(50)[] COLLATE "pg_catalog"."default" NOT NULL DEFAULT '{admin_user}',
    "user_type"        varchar(32) COLLATE "pg_catalog"."default",
    "face_features"    bytea                                        NULL
);
COMMENT ON COLUMN "sys_user"."user_id" IS '主键';
COMMENT ON COLUMN "sys_user"."real_name" IS '姓名';
COMMENT ON COLUMN "sys_user"."nick_name" IS '昵称';
COMMENT ON COLUMN "sys_user"."account" IS '账号';
COMMENT ON COLUMN "sys_user"."password" IS '密码，加密方式为BCrypt';
COMMENT ON COLUMN "sys_user"."avatar" IS '头像，存的为文件id';
COMMENT ON COLUMN "sys_user"."birthday" IS '生日';
COMMENT ON COLUMN "sys_user"."sex" IS '性别：M-男，F-女';
COMMENT ON COLUMN "sys_user"."email" IS '邮箱';
COMMENT ON COLUMN "sys_user"."phone" IS '手机';
COMMENT ON COLUMN "sys_user"."tel" IS '电话';
COMMENT ON COLUMN "sys_user"."id_number" IS '身份证号';
COMMENT ON COLUMN "sys_user"."face_url" IS '人脸图片URL';
COMMENT ON COLUMN "sys_user"."super_admin_flag" IS '是否是超级管理员：Y-是，N-否';
COMMENT ON COLUMN "sys_user"."status_flag" IS '状态：1-正常，2-冻结';
COMMENT ON COLUMN "sys_user"."last_login_ip" IS '最后登陆IP';
COMMENT ON COLUMN "sys_user"."last_login_time" IS '最后登陆时间';
COMMENT ON COLUMN "sys_user"."del_flag" IS '删除标记：Y-已删除，N-未删除';
COMMENT ON COLUMN "sys_user"."create_time" IS '创建时间';
COMMENT ON COLUMN "sys_user"."create_user" IS '创建人';
COMMENT ON COLUMN "sys_user"."update_time" IS '更新时间';
COMMENT ON COLUMN "sys_user"."update_user" IS '更新人';
COMMENT ON COLUMN "sys_user"."account_type" IS '账户类型(可多选：admin_user-管理端用户,wechat_user-微信用户,acs_user-考勤机用户)';
COMMENT ON COLUMN "sys_user"."user_type" IS '人员分类(单选)';
COMMENT ON COLUMN "sys_user"."face_features" IS '人脸特征';
COMMENT ON TABLE "sys_user" IS '系统用户';


-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO "sys_user"
VALUES (1339550467939639299, '管理员', '超管', 'admin', '$2a$10$g1QFpiTRcxuz/vIKxbQlmeIvh0SA2rt1lr/Q2v3lua57pVaTTR5FW', 10000, '2020-12-01', 'M', 'sn93@qq.com', '', '123456', NULL, NULL, 'Y', 1, '127.0.0.1', '2021-04-25 10:57:19', 'N', '2020-12-17 20:40:31', -1, '2021-04-25 10:57:19', -1, '{admin_user}');

-- ----------------------------
-- Table structure for sys_user_data_scope
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_user_data_scope"
(
    "user_data_scope_id" int8 NOT NULL,
    "user_id"            int8 NOT NULL,
    "org_id"             int8 NOT NULL,
    "create_time"        timestamp(6),
    "create_user"        int8,
    "update_time"        timestamp(6),
    "update_user"        int8
)
;
COMMENT ON COLUMN "sys_user_data_scope"."user_data_scope_id" IS '主键';
COMMENT ON COLUMN "sys_user_data_scope"."user_id" IS '用户id';
COMMENT ON COLUMN "sys_user_data_scope"."org_id" IS '机构id';
COMMENT ON COLUMN "sys_user_data_scope"."create_time" IS '创建时间';
COMMENT ON COLUMN "sys_user_data_scope"."create_user" IS '创建人';
COMMENT ON COLUMN "sys_user_data_scope"."update_time" IS '修改时间';
COMMENT ON COLUMN "sys_user_data_scope"."update_user" IS '修改人';
COMMENT ON TABLE "sys_user_data_scope" IS '用户数据范围';

-- ----------------------------
-- Records of sys_user_data_scope
-- ----------------------------

-- ----------------------------
-- Table structure for sys_user_org
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_user_org"
(
    "user_org_id" int8 NOT NULL,
    "user_id"     int8 NOT NULL,
    "org_id"      int8 NOT NULL,
    "position_id" int8,
    "create_time" timestamp(6),
    "create_user" int8,
    "update_time" timestamp(6),
    "update_user" int8
)
;
COMMENT ON COLUMN "sys_user_org"."user_org_id" IS '企业员工主键id';
COMMENT ON COLUMN "sys_user_org"."user_id" IS '用户id';
COMMENT ON COLUMN "sys_user_org"."org_id" IS '所属机构id';
COMMENT ON COLUMN "sys_user_org"."position_id" IS '职位id';
COMMENT ON COLUMN "sys_user_org"."create_time" IS '添加时间';
COMMENT ON COLUMN "sys_user_org"."create_user" IS '添加人';
COMMENT ON COLUMN "sys_user_org"."update_time" IS '更新时间';
COMMENT ON COLUMN "sys_user_org"."update_user" IS '更新人';
COMMENT ON TABLE "sys_user_org" IS '用户组织机构关联';

-- ----------------------------
-- Records of sys_user_org
-- ----------------------------
INSERT INTO "sys_user_org"
VALUES (1339554696976781405, 1339550467939639299, 1339554696976781407, 1339554696976781332, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_user_role"
(
    "user_role_id" int8 NOT NULL,
    "user_id"      int8 NOT NULL,
    "role_id"      int8 NOT NULL,
    "create_time"  timestamp(6),
    "create_user"  int8,
    "update_time"  timestamp(6),
    "update_user"  int8
)
;
COMMENT ON COLUMN "sys_user_role"."user_role_id" IS '主键';
COMMENT ON COLUMN "sys_user_role"."user_id" IS '用户id';
COMMENT ON COLUMN "sys_user_role"."role_id" IS '角色id';
COMMENT ON COLUMN "sys_user_role"."create_time" IS '创建时间';
COMMENT ON COLUMN "sys_user_role"."create_user" IS '创建人';
COMMENT ON COLUMN "sys_user_role"."update_time" IS '修改时间';
COMMENT ON COLUMN "sys_user_role"."update_user" IS '修改人';
COMMENT ON TABLE "sys_user_role" IS '用户角色关联';

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO "sys_user_role"
VALUES (1339554696976781379, 1339550467939639299, 1339550467939639303, '2020-12-17 20:57:31', NULL, NULL, NULL);

-- ----------------------------
-- Table structure for sys_user_grant_role
-- ----------------------------
CREATE TABLE IF NOT EXISTS "sys_user_grant_role"
(
    "user_grant_role_id" int8 NOT NULL,
    "user_id"            int8 NOT NULL,
    "role_id"            int8 NOT NULL,
    "create_time"        timestamp(6),
    "create_user"        int8,
    "update_time"        timestamp(6),
    "update_user"        int8
)
;
COMMENT ON COLUMN "sys_user_grant_role"."user_grant_role_id" IS '主键';
COMMENT ON COLUMN "sys_user_grant_role"."user_id" IS '用户id';
COMMENT ON COLUMN "sys_user_grant_role"."role_id" IS '角色id';
COMMENT ON COLUMN "sys_user_grant_role"."create_time" IS '创建时间';
COMMENT ON COLUMN "sys_user_grant_role"."create_user" IS '创建人';
COMMENT ON COLUMN "sys_user_grant_role"."update_time" IS '修改时间';
COMMENT ON COLUMN "sys_user_grant_role"."update_user" IS '修改人';
COMMENT ON TABLE "sys_user_grant_role" IS '用户可授权角色关联';

INSERT INTO sys_user_grant_role (user_grant_role_id, user_id, role_id, create_time, create_user, update_time, update_user)
VALUES (1392054965576937477, 9, 37, '2021-05-11 17:52:21.582000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_user_grant_role (user_grant_role_id, user_id, role_id, create_time, create_user, update_time, update_user)
VALUES (1392054965576937478, 9, 35, '2021-05-11 17:52:21.582000', 1339550467939639299, NULL, NULL);
INSERT INTO sys_user_grant_role (user_grant_role_id, user_id, role_id, create_time, create_user, update_time, update_user)
VALUES (1392054965581131778, 9, 39, '2021-05-11 17:52:21.582000', 1339550467939639299, NULL, NULL);
-- ----------------------------
-- Primary Key structure for table hr_organization
-- ----------------------------
ALTER TABLE "hr_organization"
    ADD CONSTRAINT "hr_organization_pkey" PRIMARY KEY ("org_id");

-- ----------------------------
-- Indexes structure for table hr_position
-- ----------------------------
CREATE INDEX "CODE_UNI" ON "hr_position" USING btree (
                                                      "position_code" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
    );

-- ----------------------------
-- Primary Key structure for table hr_position
-- ----------------------------
ALTER TABLE "hr_position"
    ADD CONSTRAINT "hr_position_pkey" PRIMARY KEY ("position_id");

-- ----------------------------
-- Indexes structure for table sys_app
-- ----------------------------
CREATE INDEX "APP_CODE_UNIQUE" ON "sys_app" USING btree (
                                                         "app_code" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
    );
COMMENT ON INDEX "APP_CODE_UNIQUE" IS 'app编码唯一';

-- ----------------------------
-- Primary Key structure for table sys_app
-- ----------------------------
ALTER TABLE "sys_app"
    ADD CONSTRAINT "sys_app_pkey" PRIMARY KEY ("app_id");

-- ----------------------------
-- Indexes structure for table sys_config
-- ----------------------------
CREATE INDEX "code_unique" ON "sys_config" USING btree ("config_code" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST);
COMMENT ON INDEX "code_unique" IS '配置编码唯一索引';

-- ----------------------------
-- Primary Key structure for table sys_config
-- ----------------------------
ALTER TABLE "sys_config"
    ADD CONSTRAINT "sys_config_pkey" PRIMARY KEY ("config_id");

-- ----------------------------
-- Primary Key structure for table sys_dict
-- ----------------------------
ALTER TABLE "sys_dict"
    ADD CONSTRAINT "sys_dict_pkey" PRIMARY KEY ("dict_id");

-- ----------------------------
-- Primary Key structure for table sys_dict_type
-- ----------------------------
ALTER TABLE "sys_dict_type"
    ADD CONSTRAINT "sys_dict_type_pkey" PRIMARY KEY ("dict_type_id");

-- ----------------------------
-- Primary Key structure for table sys_file_info
-- ----------------------------
ALTER TABLE "sys_file_info"
    ADD CONSTRAINT "sys_file_info_pkey" PRIMARY KEY ("file_id");

-- ----------------------------
-- Primary Key structure for table sys_log
-- ----------------------------
ALTER TABLE "sys_log"
    ADD CONSTRAINT "sys_log_pkey" PRIMARY KEY ("log_id");

-- ----------------------------
-- Primary Key structure for table sys_login_log
-- ----------------------------
ALTER TABLE "sys_login_log"
    ADD CONSTRAINT "sys_login_log_pkey" PRIMARY KEY ("llg_id");

-- ----------------------------
-- Primary Key structure for table sys_menu
-- ----------------------------
ALTER TABLE "sys_menu"
    ADD CONSTRAINT "sys_menu_pkey" PRIMARY KEY ("menu_id");

-- ----------------------------
-- Primary Key structure for table sys_menu_button
-- ----------------------------
ALTER TABLE "sys_menu_button"
    ADD CONSTRAINT "sys_menu_button_pkey" PRIMARY KEY ("button_id");

-- ----------------------------
-- Primary Key structure for table sys_message
-- ----------------------------
ALTER TABLE "sys_message"
    ADD CONSTRAINT "sys_message_pkey" PRIMARY KEY ("message_id");

-- ----------------------------
-- Primary Key structure for table sys_notice
-- ----------------------------
ALTER TABLE "sys_notice"
    ADD CONSTRAINT "sys_notice_pkey" PRIMARY KEY ("notice_id");

-- ----------------------------
-- Primary Key structure for table sys_resource
-- ----------------------------
ALTER TABLE "sys_resource"
    ADD CONSTRAINT "sys_resource_pkey" PRIMARY KEY ("resource_id");

-- ----------------------------
-- Primary Key structure for table sys_role
-- ----------------------------
ALTER TABLE "sys_role"
    ADD CONSTRAINT "sys_role_pkey" PRIMARY KEY ("role_id");

-- ----------------------------
-- Primary Key structure for table sys_role_data_scope
-- ----------------------------
ALTER TABLE "sys_role_data_scope"
    ADD CONSTRAINT "sys_role_data_scope_pkey" PRIMARY KEY ("role_data_scope_id");

-- ----------------------------
-- Primary Key structure for table sys_role_menu
-- ----------------------------
ALTER TABLE "sys_role_menu"
    ADD CONSTRAINT "sys_role_menu_pkey" PRIMARY KEY ("role_menu_id");

-- ----------------------------
-- Primary Key structure for table sys_role_menu_button
-- ----------------------------
ALTER TABLE "sys_role_menu_button"
    ADD CONSTRAINT "sys_role_menu_button_pkey" PRIMARY KEY ("role_button_id");

-- ----------------------------
-- Primary Key structure for table sys_role_resource
-- ----------------------------
ALTER TABLE "sys_role_resource"
    ADD CONSTRAINT "sys_role_resource_pkey" PRIMARY KEY ("role_resource_id");

-- ----------------------------
-- Primary Key structure for table sys_sms
-- ----------------------------
ALTER TABLE "sys_sms"
    ADD CONSTRAINT "sys_sms_pkey" PRIMARY KEY ("sms_id");

-- ----------------------------
-- Primary Key structure for table sys_timers
-- ----------------------------
ALTER TABLE "sys_timers"
    ADD CONSTRAINT "sys_timers_pkey" PRIMARY KEY ("timer_id");

-- ----------------------------
-- Primary Key structure for table sys_translation
-- ----------------------------
ALTER TABLE "sys_translation"
    ADD CONSTRAINT "sys_translation_pkey" PRIMARY KEY ("tran_id");

-- ----------------------------
-- Primary Key structure for table sys_user
-- ----------------------------
ALTER TABLE "sys_user"
    ADD CONSTRAINT "sys_user_pkey" PRIMARY KEY ("user_id");

-- ----------------------------
-- Primary Key structure for table sys_user_data_scope
-- ----------------------------
ALTER TABLE "sys_user_data_scope"
    ADD CONSTRAINT "sys_user_data_scope_pkey" PRIMARY KEY ("user_data_scope_id");

-- ----------------------------
-- Primary Key structure for table sys_user_org
-- ----------------------------
ALTER TABLE "sys_user_org"
    ADD CONSTRAINT "sys_user_org_pkey" PRIMARY KEY ("user_org_id");

-- ----------------------------
-- Primary Key structure for table sys_user_role
-- ----------------------------
ALTER TABLE "sys_user_role"
    ADD CONSTRAINT "sys_user_role_pkey" PRIMARY KEY ("user_role_id");

-- ----------------------------
-- Primary Key structure for table sys_user_grant_role
-- ----------------------------
ALTER TABLE "sys_user_grant_role"
    ADD CONSTRAINT "sys_user_grant_role_pkey" PRIMARY KEY ("user_grant_role_id");

ALTER TABLE "sys_database_info"
    ADD CONSTRAINT "sys_database_info_pkey" PRIMARY KEY ("db_id");
-- ----------------------------
-- 初始化业务功能数据
-- ----------------------------
INSERT INTO "sys_dict"
VALUES (1354040749627662337, 'role_system', '系统角色', 'xtjs', NULL, 'role_type', '', '', -1, 1, 1.00, '-1', 'N', '2021-01-26 20:17:26', 1339550467939639299, '2021-01-26 20:19:56', 1339550467939639299);