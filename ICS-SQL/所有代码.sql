CREATE TABLE industrychain ( -- 创建industrychain表
industrychain_id INT(4) AUTO_INCREMENT NOT NULL PRIMARY KEY ,
industrychain_name VARCHAR(255) NOT NULL
);

INSERT INTO industrychain (industrychain_name) VALUES 
('半导体产业链'),
('生物医疗产业链'),
('太阳能光伏发电产业链');

CREATE TABLE industry (-- 创建industry表
	industry_id INT ( 4 ) AUTO_INCREMENT NOT NULL PRIMARY KEY,
	industry_name VARCHAR ( 255 ) NOT NULL,
	industrychain_division VARCHAR ( 255 ) NOT NULL,-- 产业链划分
	industrychain_id INT ( 4 ) NOT NULL,
	industry_patenttotal INT ( 4 ),-- （上或中、下）产业专利总数
	industry_outputtotal INT ( 4 ),-- （上或中、下）产业产值总数
	industry_enterprisecount INT ( 4 ),-- （上或中、下）产业企业数
	industry_performance INT ( 4 ),-- （上或中、下）产业业绩
	industry_marketvalue INT ( 4 ) -- （上或中、下）产业市值
);
INSERT INTO industry ( industry_name, industrychain_division, industrychain_id )
VALUES-- 构建industry表
( '半导体材料', '上游', '1' ),
( '半导体设备', '上游', '1' ),
( 'IP设计', '上游', '1' ),
( '高精度温控系统', '上游', '1' ),
( '芯片托盘', '上游', '1' ),
( '传动装置', '上游', '1' ),
( '高精度温控系统', '上游', '1' ),
( 'IC制造', '中游', '1' ),
( '晶圆制造', '中游', '1' ),
( '刻蚀设备', '中游', '1' ),
( '薄膜沉积设备', '中游', '1' ),
( '离子注入设备', '中游', '1' ),
( 'IC封装测试', '下游', '1' ),
( 'IC模组', '下游', '1' ),
( '模拟电路', '下游', '1' ),
( '晶体管', '下游', '1' ),
( '光电子器件', '下游', '1' ),
-- 医疗
( '生物药', '上游', '2' ),
( '化学制药', '上游', '2' ),
( '中药', '上游', '2' ),
( '光学模块', '上游', '2' ),
( '声学模块', '上游', '2' ),
( '生物医用材料', '上游', '2' ),
( '医药批发', '中游', '2' ),
( '医药零售', '中游', '2' ),
( '治疗用呼吸机', '中游', '2' ),
( '基因测序仪', '中游', '2' ),
( '血液透析设备', '中游', '2' ),
( '医疗机构', '下游', '2' ),
( '养老院', '下游', '2' ),
( '疾控中心', '下游', '2' ),
( '第三方实验室', '下游', '2' ),
( '零售药店', '下游', '2' ),
( '医药物流', '下游', '2' ),
-- 光伏
( '金属硅材料', '上游', '3' ),
( '多晶硅材料', '上游', '3' ),
( '硅片材料', '上游', '3' ),
( '金刚石线', '上游', '3' ),
( '电池片', '中游', '3' ),
( '光伏玻璃', '中游', '3' ),
( '密封胶', '中游', '3' ),
( 'PET基膜', '中游', '3' ),
( 'EVA', '中游', '3' ),
( '蓄电池', '中游', '3' ),
( 'EPC', '下游', '3' ),
( '光伏电站', '下游', '3' ),
 ( '分布式光伏', '下游', '3' );
 
 
 CREATE TABLE industry_enterprise ( -- 创建 industry_enterprise表
enterprise_id INT ( 4 ) AUTO_INCREMENT NOT NULL PRIMARY KEY, 
industry_id INT ( 4 ) NOT NULL );

INSERT INTO industry_enterprise ( industry_id )
VALUES
	( 1 ),
	( 1 ),
	( 1 ),
	( 1 ),
	( 1 ),
	( 1 ),
	( 2 ),
	( 2 ),
	( 2 ),
	( 2 ),
	( 3 ),
	( 3 ),
	( 3 ),
	( 3 ),
	( 4 ),
	( 4 ),
	( 4 ),
	( 4 ),
	( 5 ),
	( 5 ),
	( 5 ),
	( 5 ),
	( 6 ),
	( 6 ),
	( 6 ),
	( 7 ),
	( 7 ),
	( 7 ),
	( 8 ),
	( 8 ),
	( 8 ),
	( 9 ),
	( 9 ),
	( 9 ),
	( 10 ),
	( 10 ),
	( 11 ),
	( 11 ),
	( 11 ),
	( 12 ),
	( 12 ),
	( 13 ),
	( 13 ),
	( 14 ),
	( 14 ),
	( 15 ),
	( 15 ),
	( 15 ),
	( 15 ),
	(16),
	( 16 ),
	( 17 ),
	( 18 ),
	( 18 ),
	( 18 ),
	( 18 ),
	( 18 ),
	(18),
	( 19 ),
	( 19 ),
	( 19 ),
	( 19 ),
	( 20 ),
	( 20 ),
	( 20 ),
	( 21 ),
	( 21 ),
	( 21 ),
	( 22 ),
	( 22 ),
	( 22 ),
	( 23 ),
	( 23 ),
	( 23 ),
	( 24 ),
	( 24 ),
	( 25 ),
	( 25 ),
	( 26 ),
	( 26 ),
	( 27 ),
	( 27 ),
	( 27 ),
	( 28 ),
	( 28 ),
	( 29 ),
	( 29 ),
	( 29 ),
	( 30 ),
	( 30 ),
	( 31 ),
	( 31 ),
	( 31 ),
	( 32 ),
	( 32 ),
	( 32 ),
	( 33 ),
	( 33 ),
	( 33 ),
	( 34 ),
	( 34 ),
	( 34 ),
	( 35 ),
	( 35 ),
	( 35 ),
	( 36 ),
	( 36 ),
	( 36 ),
	( 37 ),
	( 37 ),
	( 37 ),
	( 38 ),
	( 38 ),
	( 38 ),
	( 39 ),
	( 39 ),
	( 40 ),
	( 40 ),
	( 41 ),
	( 41 ),
	( 42 ),
	( 42 ),
	( 42 ),
	( 43 ),
	( 44 ),
	( 44 ),
	( 44 ),
	( 45 ),
	( 45 ),
	( 45 ),
	( 46 ),
	( 46 ),
	( 46 ),
	( 47 ),
	( 47 ),
	(47);
	
	
 CREATE TABLE enterprise_basic (-- 创建企业基本信息表表
  enterprise_id INT ( 4 ) AUTO_INCREMENT NOT NULL PRIMARY KEY,
	enterprise_patent VARCHAR ( 255 ),
	enterprise_output VARCHAR ( 255 ),
	enterprise_performance INT ( 4 ) ,
	enterprise_marketvalue VARCHAR ( 255 ) ,
	enterprise_rating INT ( 4 ),
	enterprise_name VARCHAR ( 255 ) NOT NULL,
	enterprise_phone VARCHAR ( 255 ) NOT NULL,
	enterprise_email VARCHAR ( 255 ) NOT NULL,
	enterprise_website VARCHAR ( 255 ) NOT NULL,
	enterprise_address VARCHAR ( 255 ) NOT NULL,
	enterprise_person VARCHAR ( 255 ) NOT NULL,
	enterprise_appear VARCHAR ( 255 ) NOT NULL,
 packaging_project VARCHAR ( 255 ) NOT NULL ,
 image_url  VARCHAR ( 255 ) NOT NULL
);
 

DELIMITER ;;
CREATE TRIGGER DEL_records
 BEFORE DELETE ON `enterprise_basic`
FOR EACH ROW BEGIN
    DELETE FROM `industry_enterprise` WHERE `enterprise_id` = OLD.`enterprise_id`;
    DELETE FROM `patent` WHERE `enterprise_id` = OLD.`enterprise_id`;
		 DELETE FROM `core_configuration` WHERE `enterprise_id` = OLD.`enterprise_id`;
		  DELETE FROM `tag` WHERE `enterprise_id` = OLD.`enterprise_id`;	 
			 DELETE FROM `enterprise_businessinformation` WHERE `enterprise_id` = OLD.`enterprise_id`;	 
END;;
DELIMITER ;
CREATE TRIGGER INS_enterprise_patent -- 计算企业专利总数
AFTER INSERT ON enterprise_basic
FOR EACH ROW
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE industry_id_temp INT;
    DECLARE industry_patents_total INT;

    WHILE i <= 47 DO
        -- 获取行业ID
        SELECT industry_id INTO industry_id_temp FROM industry WHERE industry_id = i;
        -- 计算该行业的专利总数
        SELECT IFNULL(SUM(CAST(enterprise_patent AS UNSIGNED)), 0) INTO industry_patents_total
        FROM industry_enterprise
        JOIN enterprise_basic ON industry_enterprise.enterprise_id = enterprise_basic.enterprise_id
        WHERE industry_enterprise.industry_id = i;
        -- 更新行业表中的专利总数
        UPDATE industry
        SET industry_patenttotal = industry_patents_total
        WHERE industry_id = i;

        SET i = i + 1;
    END WHILE;
END;
 
 

 CREATE TRIGGER INS_enterprise_output -- 计算企业产值总数
AFTER INSERT ON enterprise_basic
FOR EACH ROW
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE industry_id_temp INT;
    DECLARE industry_output_total INT;

    WHILE i <= 47 DO
        -- 获取行业ID
        SELECT industry_id INTO industry_id_temp FROM industry WHERE industry_id = i;
        -- 计算该行业的专利总数
        SELECT IFNULL(SUM(CAST(enterprise_output AS UNSIGNED)), 0) INTO industry_output_total
        FROM industry_enterprise
        JOIN enterprise_basic ON industry_enterprise.enterprise_id = enterprise_basic.enterprise_id
        WHERE industry_enterprise.industry_id = i;
        -- 更新行业表中的专利总数
        UPDATE industry
        SET industry_outputtotal = industry_output_total
        WHERE industry_id = i;

        SET i = i + 1;
    END WHILE;
END;

 CREATE TRIGGER INS_enterprise_performance -- 计算企业业绩总数
AFTER INSERT ON enterprise_basic
FOR EACH ROW
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE industry_id_temp INT;
    DECLARE industry_performance_total INT;

    WHILE i <= 47 DO
        -- 获取行业ID
        SELECT industry_id INTO industry_id_temp FROM industry WHERE industry_id = i;
        -- 计算该行业的专利总数
        SELECT IFNULL(SUM(CAST(enterprise_performance AS UNSIGNED)), 0) INTO industry_performance_total
        FROM industry_enterprise
        JOIN enterprise_basic ON industry_enterprise.enterprise_id = enterprise_basic.enterprise_id
        WHERE industry_enterprise.industry_id = i;
        -- 更新行业表中的专利总数
        UPDATE industry
        SET industry_performance = industry_performance_total
        WHERE industry_id = i;

        SET i = i + 1;
    END WHILE;
END;
 
CREATE TRIGGER INS_enterprise_marketvalue -- 计算企业市值总数
AFTER INSERT ON enterprise_basic
FOR EACH ROW
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE industry_id_temp INT;
    DECLARE industry_marketvalue_total INT;

    WHILE i <= 47 DO
        -- 获取行业ID
        SELECT industry_id INTO industry_id_temp FROM industry WHERE industry_id = i;
        -- 计算该行业的专利总数
        SELECT IFNULL(SUM(CAST(enterprise_marketvalue AS UNSIGNED)), 0) INTO industry_marketvalue_total
        FROM industry_enterprise
        JOIN enterprise_basic ON industry_enterprise.enterprise_id = enterprise_basic.enterprise_id
        WHERE industry_enterprise.industry_id = i;
        -- 更新行业表中的专利总数
        UPDATE industry
        SET industry_marketvalue = industry_marketvalue_total
        WHERE industry_id = i;

        SET i = i + 1;
    END WHILE;
END;

CREATE TRIGGER INS_enterprise_enterprise -- 计算企业总数
AFTER INSERT ON enterprise_basic
FOR EACH ROW
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE industry_id_temp INT;
    DECLARE industry_enterprise_total INT;

    WHILE i <= 47 DO
        -- 获取行业ID
        SELECT industry_id INTO industry_id_temp FROM industry WHERE industry_id = i;
        -- 计算该行业的专利总数
        SELECT IFNULL(COUNT(*),0) INTO industry_enterprise_total
        FROM industry_enterprise
        JOIN enterprise_basic ON industry_enterprise.enterprise_id = enterprise_basic.enterprise_id
        WHERE industry_enterprise.industry_id = i;
        -- 更新行业表中的专利总数
        UPDATE industry
        SET industry_enterprisecount = industry_enterprise_total
        WHERE industry_id = i;

        SET i = i + 1;
    END WHILE;
END;


CREATE TRIGGER calculate_rating -- 计算企业得分
BEFORE INSERT ON enterprise_basic
FOR EACH ROW
BEGIN
     IF  (NEW.enterprise_marketvalue) > 0 THEN
    SET NEW.enterprise_rating = (NEW.enterprise_performance) / (NEW.enterprise_output)*100 ;
		ELSE
    SET NEW.enterprise_rating = 0; -- 如果分母为零，设置为0或其他默认值
  END IF;
END;





CREATE TRIGGER DEL_enterprise_patent
BEFORE DELETE ON enterprise_basic
FOR EACH ROW
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE industry_id_temp INT;
    DECLARE industry_patents_total INT;

    WHILE i <= 47 DO
        -- 获取行业ID
        SELECT industry_id INTO industry_id_temp FROM industry WHERE industry_id = i;
        -- 计算该行业的专利总数
        SELECT IFNULL(SUM(CAST(enterprise_patent AS UNSIGNED)), 0) INTO industry_patents_total
        FROM industry_enterprise
        JOIN enterprise_basic ON industry_enterprise.enterprise_id = enterprise_basic.enterprise_id
        WHERE industry_enterprise.industry_id = i;
        -- 更新行业表中的专利总数
        UPDATE industry
        SET industry_patenttotal = industry_patents_total
        WHERE industry_id = i;

        SET i = i + 1;
    END WHILE;
END;


CREATE TRIGGER DEL_enterprise_output
BEFORE DELETE ON enterprise_basic
FOR EACH ROW
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE industry_id_temp INT;
    DECLARE industry_output_total INT;

    WHILE i <= 47 DO
        -- 获取行业ID
        SELECT industry_id INTO industry_id_temp FROM industry WHERE industry_id = i;
        -- 计算该行业的专利总数
        SELECT IFNULL(SUM(CAST(enterprise_output AS UNSIGNED)), 0) INTO industry_output_total
        FROM industry_enterprise
        JOIN enterprise_basic ON industry_enterprise.enterprise_id = enterprise_basic.enterprise_id
        WHERE industry_enterprise.industry_id = i;
        -- 更新行业表中的专利总数
        UPDATE industry
        SET industry_outputtotal = industry_output_total
        WHERE industry_id = i;

        SET i = i + 1;
    END WHILE;
END;

 CREATE TRIGGER DEL_enterprise_performance
BEFORE DELETE ON enterprise_basic
FOR EACH ROW
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE industry_id_temp INT;
    DECLARE industry_performance_total INT;

    WHILE i <= 47 DO
        -- 获取行业ID
        SELECT industry_id INTO industry_id_temp FROM industry WHERE industry_id = i;
        -- 计算该行业的专利总数
        SELECT IFNULL(SUM(CAST(enterprise_performance AS UNSIGNED)), 0) INTO industry_performance_total
        FROM industry_enterprise
        JOIN enterprise_basic ON industry_enterprise.enterprise_id = enterprise_basic.enterprise_id
        WHERE industry_enterprise.industry_id = i;
        -- 更新行业表中的专利总数
        UPDATE industry
        SET industry_performance = industry_performance_total
        WHERE industry_id = i;

        SET i = i + 1;
    END WHILE;
END;
	

 CREATE TRIGGER DEL_enterprise_marketvalue
BEFORE DELETE ON enterprise_basic
FOR EACH ROW
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE industry_id_temp INT;
    DECLARE industry_marketvalue_total INT;

    WHILE i <= 47 DO
        -- 获取行业ID
        SELECT industry_id INTO industry_id_temp FROM industry WHERE industry_id = i;
        -- 计算该行业的专利总数
        SELECT IFNULL(SUM(CAST(enterprise_marketvalue AS UNSIGNED)), 0) INTO industry_marketvalue_total
        FROM industry_enterprise
        JOIN enterprise_basic ON industry_enterprise.enterprise_id = enterprise_basic.enterprise_id
        WHERE industry_enterprise.industry_id = i;
        -- 更新行业表中的专利总数
        UPDATE industry
        SET industry_marketvalue = industry_marketvalue_total
        WHERE industry_id = i;

        SET i = i + 1;
    END WHILE;
END;

 CREATE TRIGGER DEL_enterprise_count
BEFORE DELETE ON enterprise_basic
FOR EACH ROW
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE industry_id_temp INT;
    DECLARE industry_enterprise_total INT;

    WHILE i <= 47 DO
        -- 获取行业ID
        SELECT industry_id INTO industry_id_temp FROM industry WHERE industry_id = i;
        -- 计算该行业的专利总数
        SELECT IFNULL(COUNT(*), 0) INTO industry_enterprise_total
        FROM industry_enterprise
        JOIN enterprise_basic ON industry_enterprise.enterprise_id = enterprise_basic.enterprise_id
        WHERE industry_enterprise.industry_id = i;
        -- 更新行业表中的专利总数
        UPDATE industry
        SET industry_enterprisecount = industry_enterprise_total
        WHERE industry_id = i;

        SET i = i + 1;
    END WHILE;
END;
	
INSERT INTO enterprise_basic (-- 创建半导体基本信息表表
	enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('368','6910','5600','18000','新阳半导体材料股份有限公司','021-57850066','info@sinyang.com.cn','www.sinyang.com.cn','上海市松江区思贤路3600号','王溯','是','经营范围 制造加工与电子科技、信息科技、半导体材料、航空航天材料有关的化学产品、设备产品及零配件,销售公司自产产品并提供相关技术咨询服务,从事与上述产品同类商品(特定商品除外)的进出口、批发业务及其它相关配套业务。','https://zhengxin-pub.cdn.bcebos.com/logopic/b5115ae30204b8e1319e3ded3290f8de_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('48','3210','2800','9000','杰信半导体材料股份有限公司','18756904326','info@wlcsp.com/','http://113.106.185.98/','中国（上海）自由贸易试验区张江路230号','廖邦雄','否','塑料制品制造商。业务涵盖高密度集成电路引线框架、其他半导体引线框架、五金制品、电子制品、塑胶制品，非居住房地产租赁、货物进出口、技术进出口。','https://zhengxin-pub.cdn.bcebos.com/logopic/3b78115611659b17c79b5407bae461d4_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('271','2890','1860','14000','中环领先半导体材料有限公司','0516-87779435','zhlx@zhlxsemicon.com','http://www.gclsemi.cn/','徐州经济技术开发区鑫芯路1号','李清富','是','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售；技术研发、技术咨询服务；自营和代理各类商品及技术的进出口业务','https://zhengxin-pub.cdn.bcebos.com/logopic/5417d217325a9378bbf9efa1b756ec0d_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('311','5401','3890','16700','中电科半导体材料有限公司','13722993810','cetcsemi@163.com','http://www.cetcsemi.com.cn','天津市河西区洞庭路26号','铁斌','是','半导体工业及航空工业用特种陶瓷、石英与金属材料制品','https://zhengxin-pub.cdn.bcebos.com/logopic/b5115ae30204b8e1319e3ded3290f8de_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('120','4200','3700','15000','有研半导体材料有限公司','12567890023','youyan@gritek.com','www.youyan123.com.cn','山东省德州市天衢新区袁桥镇尚德八路3998号','王天','否','半导体材料及其他新材料的研发、生产、销售、贸易，及相关技术开发、转让和咨询服务。山东有研实施的“集成电路用大尺寸硅材料规模化生产项目”主要生产8英寸硅片和12英寸硅片等国家关键战略材料，项目投产后将有利于解决我国长期以来高端半导体硅材料基本依赖进口的问题，保障我国集成电路产业健康持续发展。项目建成后，将可辐射北京、天津、无锡、石家庄等我国重要电子信息产业基地','https://zhengxin-pub.cdn.bcebos.com/logopic/b5115ae30204b8e1319e3ded3290f8de_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('430','7400','7291','25000','中芯国际集成电路制造（上海）有限公司','14809783342','125674@smics.com','http://www.smics.com/','中国（上海）自由贸易试验区张江路18号','刘训锋','是','向全球客户提供0.35微米到45/40纳米芯片代工与技术服务。除了中芯国际高端的制造 …
公司与世界级设计服务、智能模块、标准单元库以及EDA工具提供商建立了合作伙伴关系，为客户提供广泛且高灵活度的设计支持。公司装备了大陆最先进的光掩膜生产线，技术能力跨越0.5微米到45纳米。测试服务则针对逻辑电路、存储器、混合信号电路等多种芯片.','https://zhengxin-pub.cdn.bcebos.com/logopic/b5115ae30204b8e1319e3ded3290f8de_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200');


INSERT INTO enterprise_basic (-- 创建半导体基本信息表表
		enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('238','6810','6700','12000','中微公司','18964790827','info@zhongwei.com.cn','http://www.zwbdics.com/','四川省成都金牛高新技术产业园区信息园西路81号1栋13层4号','蒋军','是','软件开发；工程和技术研究和试验发展；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；机械设备研发；机械设备租赁；租赁服务（不含许可类租赁服务）；计算机及通讯设备租赁；电力电子元器件销售；电力电子元器件制造；安防设备制造；安防设备销售；五金产品批发；电子元器件批发；五金产品零售；计算机软硬件及辅助设备批发；电线、电缆经营；五金产品研发；信息系统集成服务；集成电路设计；集成电路芯片设计及服务；集成电路芯片及产品销售；智能控制系统集成；电子元器件与机电组件设备销售；科技中介服务；信息技术','https://zhengxin-pub.cdn.bcebos.com/logopic/3b78115611659b17c79b5407bae461d4_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('258','4210','3200','11000','银隆新材料科技股份有限公司','19045340976','123@cdzwwt.com','http://www.cdzwwt.com','汕尾市区东冲路北段工业区','林为华','否','C photoresist、Packaging、LCD/TP photoresi、LED photoresist、Discrete Device以及KrF光刻胶、G-i line光刻胶等产品，应用于集成电路（IC）、发光二极管（LED）、分立器件、先进封装、微机电系统（MEMS）等领域。','https://zhengxin-pub.cdn.bcebos.com/logopic/3b78115611659b17c79b5407bae461d4_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('211','3700','2900','12500','昊华科技','17890981277','trulysemi@163.com','http://www.trulysemi.com/','陕西省西安市国家民用航天产业基地航天南路456号中国普天西安产业园研发楼1层U10738','陈昕','是','电子专用材料制造；电子专用材料销售；电子专用材料研发；化工产品销售（不含许可类化工产品）；专用化学产品销售（不含危险化学品）；包装材料及制品销售；气体、液体分离及纯净设备销售；货物进出口；进出口代理；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广。（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）许可项目：检验检测服务。','https://zhengxin-pub.cdn.bcebos.com/logopic/3b78115611659b17c79b5407bae461d4_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('311','3301','2890','11700','先导智能','18756904326','yy123@kempur.com','http://www.kempur.com/','北京市顺义区竺园路4号（天竺综合保税区）','董小翠','否','技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；信息技术咨询服务；信息系统集成服务；软件开发；软件销售；仪器仪表销售；计算机软硬件及辅助设备零售；智能无人飞行器销售；智能控制系统集成；电子测量仪器制造；电子产品销售；电力电子元器件销售。（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）','https://zhengxin-pub.cdn.bcebos.com/logopic/3b78115611659b17c79b5407bae461d4_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200')
;

INSERT INTO enterprise_basic (-- 创建半导体基本信息表表
	enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('260','4810','3700','12000','联芯科技','18909567809','oip@www.leadcoretech.com/
','http://www.leadcoretech.com/','中国（上海）自由贸易试验区明月路1258号','周文娟','是','电子产品、计算机软硬件、通信设备、集成电路专业领域内的技术开发、技术转让、技术咨询、技术服务、技术培训、技术承包、技术入股、技术中介，电子产品、通信设备、集成电路专业领域的产品研发、生产，电子产品、计算机软硬件、通信设备、集成电路的销售，从事货物进出口及技术进出口业务。','https://zhengxin-pub.cdn.bcebos.com/logopic/5417d217325a9378bbf9efa1b756ec0d_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('218','4510','3900','11100','矽力杰','18976560989','kouf@silergy.com','http://www.silergy.com/','浙江省杭州市滨江区西兴街道联慧街6号','魏晨','是','集成电路设计；集成电路销售；集成电路芯片设计及服务；集成电路芯片及产品销售；电子产品销售；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；半导体分立器件销售；集成电路芯片及产品制造；集成电路制造；技术进出口；物业管理；非居住房地产租赁','https://zhengxin-pub.cdn.bcebos.com/logopic/5417d217325a9378bbf9efa1b756ec0d_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('111','3590','2600','12010','华光科技股份有限公司','18765680989','inf@hginfo.com','http://www.gginfo.com/','西安市高新区科技路27号E阳国际11层','李伟','否','自动控制工程、计算机管理网络工程及可编程控制系统开发、生产、技术咨询、技术服务；工业控制仪表、计算机办公自动化设备、信息卡设备、通讯设备的开发；货物与技术的进出口业务经营','https://zhengxin-pub.cdn.bcebos.com/logopic/5417d217325a9378bbf9efa1b756ec0d_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('231','3401','2890','12700','宝信软件股份有限公司','19098767890','info@baosight.com','http://www.baosight.com/','中国（上海）自由贸易试验区郭守敬路589号','夏学宋','是','半导体芯片和半导体器件研发、设计、生产、测试、销售、技术开发、技术转让、技术服务；自营和代理各类商品及技术的进出口业务（国家限定经营或禁止的除外）；电子、电气产品的销售。','https://zhengxin-pub.cdn.bcebos.com/logopic/5417d217325a9378bbf9efa1b756ec0d_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200')
;

INSERT INTO enterprise_basic (-- 创建半导体基本信息表表
		enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('160','4110','3700','12000','中控自动化设备有限公司','18765680989','inf@hginfo.com','http://www.gginfo.com/','西安市高新区科技路27号E阳国际11层','李伟','否','自动控制工程、计算机管理网络工程及可编程控制系统开发、生产、技术咨询、技术服务；工业控制仪表、计算机办公自动化设备、信息卡设备、通讯设备的开发；货物与技术的进出口业务经营','https://zhengxin-pub.cdn.bcebos.com/logopic/5417d217325a9378bbf9efa1b756ec0d_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('208','4231','3700','11100','新阳半导体材料股份有限公司','021-57850066','info@sinyang.com.cn','www.sinyang.com.cn','上海市松江区思贤路3600号
','王溯','是','经营范围 制造加工与电子科技、信息科技、半导体材料、航空航天材料有关的化学产品、设备产品及零配件,销售公司自产产品并提供相关技术咨询服务,从事与上述产品同类商品(特定商品除外)的进出口、批发业务及其它相关配套业务。','https://zhengxin-pub.cdn.bcebos.com/logopic/5417d217325a9378bbf9efa1b756ec0d_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('141','3810','2800','12010','杰信半导体材料股份有限公司','18756904326','info@wlcsp.com/','http://113.106.185.98/','中国（上海）自由贸易试验区张江路230号','廖邦雄','否','塑料制品制造商。业务涵盖高密度集成电路引线框架、其他半导体引线框架、五金制品、电子制品、塑胶制品，非居住房地产租赁、货物进出口、技术进出口。','https://zhengxin-pub.cdn.bcebos.com/logopic/5417d217325a9378bbf9efa1b756ec0d_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('230','3200','2690','11700','中环领先半导体材料有限公司','0516-87779435','zhlx@zhlxsemicon.com','http://www.gclsemi.cn/','徐州经济技术开发区鑫芯路1号','李清富','是','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售；技术研发、技术咨询服务；自营和代理各类商品及技术的进出口业务','https://zhengxin-pub.cdn.bcebos.com/logopic/5417d217325a9378bbf9efa1b756ec0d_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200')
;

INSERT INTO enterprise_basic (-- 创建半导体基本信息表表
	enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('100','3110','2700','11080','有研半导体材料有限公司','12567890023','youyan@gritek.com','www.youyan123.com.cn','山东省德州市天衢新区袁桥镇尚德八路3998号','王天','否','半导体材料及其他新材料的研发、生产、销售、贸易，及相关技术开发、转让和咨询服务。山东有研实施的“集成电路用大尺寸硅材料规模化生产项目”主要生产8英寸硅片和12英寸硅片等国家关键战略材料，项目投产后将有利于解决我国长期以来高端半导体硅材料基本依赖进口的问题，保障我国集成电路产业健康持续发展。项目建成后，将可辐射北京、天津、无锡、石家庄等我国重要电子信息产业基地','https://zhengxin-pub.cdn.bcebos.com/logopic/5417d217325a9378bbf9efa1b756ec0d_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('108','3231','2700','11030','中电科半导体材料有限公司','13722993810','cetcsemi@163.com','http://www.cetcsemi.com.cn','天津市河西区洞庭路26号','铁斌','是','半导体工业及航空工业用特种陶瓷、石英与金属材料制品','https://zhengxin-pub.cdn.bcebos.com/logopic/5417d217325a9378bbf9efa1b756ec0d_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('101','3110','2500','11910','晶方科技','18909567809','oip@www.leadcoretech.com/','http://www.gginfo.com/','西安市高新区科技路27号E阳国际11层','李伟','否','自动控制工程、计算机管理网络工程及可编程控制系统开发、生产、技术咨询、技术服务；工业控制仪表、计算机办公自动化设备、信息卡设备、通讯设备的开发；货物与技术的进出口业务经营','https://zhengxin-pub.cdn.bcebos.com/logopic/5417d217325a9378bbf9efa1b756ec0d_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('230','4200','3890','13100','协信精密制造有限公司','18909567809','info@sinyang.com.cn','www.cetcsemi.com','天津市河西区洞庭路26号','王天','是','技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；信息技术咨询服务；信息系统集成服务；软件开发；软件销售；仪器仪表销售；计算机软硬件及辅助设备零售；智能无人飞行器销售；智能控制系统集成；电子测量仪器制造；电子产品销售；电力电子元器件销售。','https://zhengxin-pub.cdn.bcebos.com/logopic/5417d217325a9378bbf9efa1b756ec0d_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200');

INSERT INTO enterprise_basic (-- 创建半导体基本信息表表
		enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('8','610','60','2000','新阳半导体材料股份有限公司','021-57850066','info@sinyang.com.cn','www.sinyang.com.cn','上海市松江区思贤路3600号','王溯','是','经营范围 制造加工与电子科技、信息科技、半导体材料、航空航天材料有关的化学产品、设备产品及零配件,销售公司自产产品并提供相关技术咨询服务,从事与上述产品同类商品(特定商品除外)的进出口、批发业务及其它相关配套业务。','https://zhengxin-pub.cdn.bcebos.com/logopic/b5115ae30204b8e1319e3ded3290f8de_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('4','100','3','900','杰信半导体材料股份有限公司','18756904326','info@wlcsp.com/','http://113.106.185.98/','中国（上海）自由贸易试验区张江路230号','廖邦雄','否','塑料制品制造商。业务涵盖高密度集成电路引线框架、其他半导体引线框架、五金制品、电子制品、塑胶制品，非居住房地产租赁、货物进出口、技术进出口。','https://zhengxin-pub.cdn.bcebos.com/logopic/b5115ae30204b8e1319e3ded3290f8de_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('2','90','26','1000','中环领先半导体材料有限公司','0516-87779435','zhlx@zhlxsemicon.com','http://www.gclsemi.cn/','徐州经济技术开发区鑫芯路1号','李清富','是','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售；技术研发、技术咨询服务；自营和代理各类商品及技术的进出口业务','https://zhengxin-pub.cdn.bcebos.com/logopic/b5115ae30204b8e1319e3ded3290f8de_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('3','51','4','700','中电科半导体材料有限公司','13722993810','cetcsemi@163.com','http://www.cetcsemi.com.cn','天津市河西区洞庭路26号','铁斌','是','半导体工业及航空工业用特种陶瓷、石英与金属材料制品','https://zhengxin-pub.cdn.bcebos.com/logopic/b5115ae30204b8e1319e3ded3290f8de_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('10','42','3','100','有研半导体材料有限公司','12567890023','youyan@gritek.com','www.youyan123.com.cn','山东省德州市天衢新区袁桥镇尚德八路3998号','王天','否','半导体材料及其他新材料的研发、生产、销售、贸易，及相关技术开发、转让和咨询服务。山东有研实施的“集成电路用大尺寸硅材料规模化生产项目”主要生产8英寸硅片和12英寸硅片等国家关键战略材料，项目投产后将有利于解决我国长期以来高端半导体硅材料基本依赖进口的问题，保障我国集成电路产业健康持续发展。项目建成后，将可辐射北京、天津、无锡、石家庄等我国重要电子信息产业基地','https://zhengxin-pub.cdn.bcebos.com/logopic/b5115ae30204b8e1319e3ded3290f8de_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('4','70','21','250','中芯国际集成电路制造（上海）有限公司','14809783342','125674@smics.com','http://www.smics.com/','中国（上海）自由贸易试验区张江路18号','刘训锋','是','向全球客户提供0.35微米到45/40纳米芯片代工与技术服务。除了中芯国际高端的制造 …
公司与世界级设计服务、智能模块、标准单元库以及EDA工具提供商建立了合作伙伴关系，为客户提供广泛且高灵活度的设计支持。公司装备了大陆最先进的光掩膜生产线，技术能力跨越0.5微米到45纳米。测试服务则针对逻辑电路、存储器、混合信号电路等多种芯片.','https://zhengxin-pub.cdn.bcebos.com/logopic/b5115ae30204b8e1319e3ded3290f8de_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200');


INSERT INTO enterprise_basic (-- 创建半导体基本信息表表
		enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('8','60','7','100','中微公司','18964790827','info@zhongwei.com.cn','http://www.zwbdics.com/','四川省成都金牛高新技术产业园区信息园西路81号1栋13层4号','蒋军','是','软件开发；工程和技术研究和试验发展；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；机械设备研发；机械设备租赁；租赁服务（不含许可类租赁服务）；计算机及通讯设备租赁；电力电子元器件销售；电力电子元器件制造；安防设备制造；安防设备销售；五金产品批发；电子元器件批发；五金产品零售；计算机软硬件及辅助设备批发；电线、电缆经营；五金产品研发；信息系统集成服务；集成电路设计；集成电路芯片设计及服务；集成电路芯片及产品销售；智能控制系统集成；电子元器件与机电组件设备销售；科技中介服务；信息技术','https://zhengxin-pub.cdn.bcebos.com/logopic/b5115ae30204b8e1319e3ded3290f8de_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('8','40','3','100','银隆新材料科技股份有限公司','19045340976','123@cdzwwt.com','http://www.cdzwwt.com','汕尾市区东冲路北段工业区','林为华','否','C photoresist、Packaging、LCD/TP photoresi、LED photoresist、Discrete Device以及KrF光刻胶、G-i line光刻胶等产品，应用于集成电路（IC）、发光二极管（LED）、分立器件、先进封装、微机电系统（MEMS）等领域。','https://zhengxin-pub.cdn.bcebos.com/logopic/b5115ae30204b8e1319e3ded3290f8de_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('1','370','3','125','昊华科技','17890981277','trulysemi@163.com','http://www.trulysemi.com/','陕西省西安市国家民用航天产业基地航天南路456号中国普天西安产业园研发楼1层U10738','陈昕','是','电子专用材料制造；电子专用材料销售；电子专用材料研发；化工产品销售（不含许可类化工产品）；专用化学产品销售（不含危险化学品）；包装材料及制品销售；气体、液体分离及纯净设备销售；货物进出口；进出口代理；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广。（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）许可项目：检验检测服务。','https://zhengxin-pub.cdn.bcebos.com/logopic/b5115ae30204b8e1319e3ded3290f8de_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('3','301','30','100','先导智能','18756904326','yy123@kempur.com','http://www.kempur.com/','北京市顺义区竺园路4号（天竺综合保税区）','董小翠','否','技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；信息技术咨询服务；信息系统集成服务；软件开发；软件销售；仪器仪表销售；计算机软硬件及辅助设备零售；智能无人飞行器销售；智能控制系统集成；电子测量仪器制造；电子产品销售；电力电子元器件销售。（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）','https://zhengxin-pub.cdn.bcebos.com/logopic/b5115ae30204b8e1319e3ded3290f8de_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200')
;

INSERT INTO enterprise_basic (-- 创建半导体基本信息表表
		enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('2','810','70','1200','联芯科技','18909567809','oip@www.leadcoretech.com/
','http://www.leadcoretech.com/','中国（上海）自由贸易试验区明月路1258号','周文娟','是','电子产品、计算机软硬件、通信设备、集成电路专业领域内的技术开发、技术转让、技术咨询、技术服务、技术培训、技术承包、技术入股、技术中介，电子产品、通信设备、集成电路专业领域的产品研发、生产，电子产品、计算机软硬件、通信设备、集成电路的销售，从事货物进出口及技术进出口业务。','https://zhengxin-pub.cdn.bcebos.com/logopic/b5115ae30204b8e1319e3ded3290f8de_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('2','450','40','1110','矽力杰','18976560989','kouf@silergy.com','http://www.silergy.com/','浙江省杭州市滨江区西兴街道联慧街6号','魏晨','是','集成电路设计；集成电路销售；集成电路芯片设计及服务；集成电路芯片及产品销售；电子产品销售；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；半导体分立器件销售；集成电路芯片及产品制造；集成电路制造；技术进出口；物业管理；非居住房地产租赁','https://zhengxin-pub.cdn.bcebos.com/logopic/b5115ae30204b8e1319e3ded3290f8de_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('1','359','30','1200','华光科技股份有限公司','18765680989','inf@hginfo.com','http://www.gginfo.com/','西安市高新区科技路27号E阳国际11层','李伟','否','自动控制工程、计算机管理网络工程及可编程控制系统开发、生产、技术咨询、技术服务；工业控制仪表、计算机办公自动化设备、信息卡设备、通讯设备的开发；货物与技术的进出口业务经营','https://zhengxin-pub.cdn.bcebos.com/logopic/b5115ae30204b8e1319e3ded3290f8de_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('2','341','30','1200','宝信软件股份有限公司','19098767890','info@baosight.com','http://www.baosight.com/','中国（上海）自由贸易试验区郭守敬路589号','夏学宋','是','半导体芯片和半导体器件研发、设计、生产、测试、销售、技术开发、技术转让、技术服务；自营和代理各类商品及技术的进出口业务（国家限定经营或禁止的除外）；电子、电气产品的销售。','https://zhengxin-pub.cdn.bcebos.com/logopic/b5115ae30204b8e1319e3ded3290f8de_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200')
;

INSERT INTO enterprise_basic (-- 创建半导体基本信息表表
		enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('1','410','30','1200','中控自动化设备有限公司','18765680989','inf@hginfo.com','http://www.gginfo.com/','西安市高新区科技路27号E阳国际11层','李伟','否','自动控制工程、计算机管理网络工程及可编程控制系统开发、生产、技术咨询、技术服务；工业控制仪表、计算机办公自动化设备、信息卡设备、通讯设备的开发；货物与技术的进出口业务经营','https://zhengxin-pub.cdn.bcebos.com/logopic/aa87c51c29fda6d3af7594d6e964a260_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('8','431','30','100','新阳半导体材料股份有限公司','021-57850066','info@sinyang.com.cn','www.sinyang.com.cn','上海市松江区思贤路3600号
','王溯','是','经营范围 制造加工与电子科技、信息科技、半导体材料、航空航天材料有关的化学产品、设备产品及零配件,销售公司自产产品并提供相关技术咨询服务,从事与上述产品同类商品(特定商品除外)的进出口、批发业务及其它相关配套业务。','https://zhengxin-pub.cdn.bcebos.com/logopic/aa87c51c29fda6d3af7594d6e964a260_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('11','310','20','1010','杰信半导体材料股份有限公司','18756904326','info@wlcsp.com/','http://113.106.185.98/','中国（上海）自由贸易试验区张江路230号','廖邦雄','否','塑料制品制造商。业务涵盖高密度集成电路引线框架、其他半导体引线框架、五金制品、电子制品、塑胶制品，非居住房地产租赁、货物进出口、技术进出口。','https://zhengxin-pub.cdn.bcebos.com/logopic/aa87c51c29fda6d3af7594d6e964a260_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('3','200','20','1100','中环领先半导体材料有限公司','0516-87779435','zhlx@zhlxsemicon.com','http://www.gclsemi.cn/','徐州经济技术开发区鑫芯路1号','李清富','是','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售；技术研发、技术咨询服务；自营和代理各类商品及技术的进出口业务','https://zhengxin-pub.cdn.bcebos.com/logopic/aa87c51c29fda6d3af7594d6e964a260_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200')
;

INSERT INTO enterprise_basic (-- 创建半导体基本信息表表
	enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('10','310','27','110','有研半导体材料有限公司','12567890023','youyan@gritek.com','www.youyan123.com.cn','山东省德州市天衢新区袁桥镇尚德八路3998号','王天','否','半导体材料及其他新材料的研发、生产、销售、贸易，及相关技术开发、转让和咨询服务。山东有研实施的“集成电路用大尺寸硅材料规模化生产项目”主要生产8英寸硅片和12英寸硅片等国家关键战略材料，项目投产后将有利于解决我国长期以来高端半导体硅材料基本依赖进口的问题，保障我国集成电路产业健康持续发展。项目建成后，将可辐射北京、天津、无锡、石家庄等我国重要电子信息产业基地','https://zhengxin-pub.cdn.bcebos.com/logopic/3b78115611659b17c79b5407bae461d4_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('10','321','24','1100','中电科半导体材料有限公司','13722993810','cetcsemi@163.com','http://www.cetcsemi.com.cn','天津市河西区洞庭路26号','铁斌','是','半导体工业及航空工业用特种陶瓷、石英与金属材料制品','https://zhengxin-pub.cdn.bcebos.com/logopic/3b78115611659b17c79b5407bae461d4_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('10','311','23','1101','晶方科技','18909567809','oip@www.leadcoretech.com/','http://www.gginfo.com/','西安市高新区科技路27号E阳国际11层','李伟','否','自动控制工程、计算机管理网络工程及可编程控制系统开发、生产、技术咨询、技术服务；工业控制仪表、计算机办公自动化设备、信息卡设备、通讯设备的开发；货物与技术的进出口业务经营','https://zhengxin-pub.cdn.bcebos.com/logopic/3b78115611659b17c79b5407bae461d4_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('23','420','32','1000','协信精密制造有限公司','18909567809','info@sinyang.com.cn','www.cetcsemi.com','天津市河西区洞庭路26号','王天','是','技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；信息技术咨询服务；信息系统集成服务；软件开发；软件销售；仪器仪表销售；计算机软硬件及辅助设备零售；智能无人飞行器销售；智能控制系统集成；电子测量仪器制造；电子产品销售；电力电子元器件销售。','https://zhengxin-pub.cdn.bcebos.com/logopic/3b78115611659b17c79b5407bae461d4_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200');

INSERT INTO enterprise_basic (-- 创建半导体基本信息表表
		enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('10','311','27','1080','有研半导体材料有限公司','12567890023','youyan@gritek.com','www.youyan123.com.cn','山东省德州市天衢新区袁桥镇尚德八路3998号','王天','否','半导体材料及其他新材料的研发、生产、销售、贸易，及相关技术开发、转让和咨询服务。山东有研实施的“集成电路用大尺寸硅材料规模化生产项目”主要生产8英寸硅片和12英寸硅片等国家关键战略材料，项目投产后将有利于解决我国长期以来高端半导体硅材料基本依赖进口的问题，保障我国集成电路产业健康持续发展。项目建成后，将可辐射北京、天津、无锡、石家庄等我国重要电子信息产业基地','https://zhengxin-pub.cdn.bcebos.com/logopic/aa87c51c29fda6d3af7594d6e964a260_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('18','321','24','1103','中电科半导体材料有限公司','13722993810','cetcsemi@163.com','http://www.cetcsemi.com.cn','天津市河西区洞庭路26号','铁斌','是','半导体工业及航空工业用特种陶瓷、石英与金属材料制品','https://zhengxin-pub.cdn.bcebos.com/logopic/aa87c51c29fda6d3af7594d6e964a260_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('11','311','23','1910','晶方科技','18909567809','oip@www.leadcoretech.com/','http://www.gginfo.com/','西安市高新区科技路27号E阳国际11层','李伟','否','自动控制工程、计算机管理网络工程及可编程控制系统开发、生产、技术咨询、技术服务；工业控制仪表、计算机办公自动化设备、信息卡设备、通讯设备的开发；货物与技术的进出口业务经营','https://zhengxin-pub.cdn.bcebos.com/logopic/aa87c51c29fda6d3af7594d6e964a260_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('2','420','32','1000','协信精密制造有限公司','18909567809','info@sinyang.com.cn','www.cetcsemi.com','天津市河西区洞庭路26号','王天','是','技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；信息技术咨询服务；信息系统集成服务；软件开发；软件销售；仪器仪表销售；计算机软硬件及辅助设备零售；智能无人飞行器销售；智能控制系统集成；电子测量仪器制造；电子产品销售；电力电子元器件销售。','https://zhengxin-pub.cdn.bcebos.com/logopic/aa87c51c29fda6d3af7594d6e964a260_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200');

INSERT INTO enterprise_basic (-- 创建半导体基本信息表表
		enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('8','610','67','1000','中微公司','18964790827','info@zhongwei.com.cn','http://www.zwbdics.com/','四川省成都金牛高新技术产业园区信息园西路81号1栋13层4号','蒋军','是','软件开发；工程和技术研究和试验发展；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；机械设备研发；机械设备租赁；租赁服务（不含许可类租赁服务）；计算机及通讯设备租赁；电力电子元器件销售；电力电子元器件制造；安防设备制造；安防设备销售；五金产品批发；电子元器件批发；五金产品零售；计算机软硬件及辅助设备批发；电线、电缆经营；五金产品研发；信息系统集成服务；集成电路设计；集成电路芯片设计及服务；集成电路芯片及产品销售；智能控制系统集成；电子元器件与机电组件设备销售；科技中介服务；信息技术','https://zhengxin-pub.cdn.bcebos.com/logopic/04dcfcf30b3b31ed630c438645e9eb75_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('2','210','32','1000','银隆新材料科技股份有限公司','19045340976','123@cdzwwt.com','http://www.cdzwwt.com','汕尾市区东冲路北段工业区','林为华','否','C photoresist、Packaging、LCD/TP photoresi、LED photoresist、Discrete Device以及KrF光刻胶、G-i line光刻胶等产品，应用于集成电路（IC）、发光二极管（LED）、分立器件、先进封装、微机电系统（MEMS）等领域。','https://zhengxin-pub.cdn.bcebos.com/logopic/04dcfcf30b3b31ed630c438645e9eb75_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('11','700','60','1500','昊华科技','17890981277','trulysemi@163.com','http://www.trulysemi.com/','陕西省西安市国家民用航天产业基地航天南路456号中国普天西安产业园研发楼1层U10738','陈昕','是','电子专用材料制造；电子专用材料销售；电子专用材料研发；化工产品销售（不含许可类化工产品）；专用化学产品销售（不含危险化学品）；包装材料及制品销售；气体、液体分离及纯净设备销售；货物进出口；进出口代理；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广。（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）许可项目：检验检测服务。','https://zhengxin-pub.cdn.bcebos.com/logopic/04dcfcf30b3b31ed630c438645e9eb75_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('11','331','31','1170','先导智能','18756904326','yy123@kempur.com','http://www.kempur.com/','北京市顺义区竺园路4号（天竺综合保税区）','董小翠','否','技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；信息技术咨询服务；信息系统集成服务；软件开发；软件销售；仪器仪表销售；计算机软硬件及辅助设备零售；智能无人飞行器销售；智能控制系统集成；电子测量仪器制造；电子产品销售；电力电子元器件销售。（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）','https://zhengxin-pub.cdn.bcebos.com/logopic/04dcfcf30b3b31ed630c438645e9eb75_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200')
;

INSERT INTO enterprise_basic (-- 创建医疗基本信息表表
		enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('328','6810','6600','15000','恒瑞医药股份有限公司','18811301855','info@hrui.com.cn','http://www.biotechplc.com/','北京市北京经济技术开发区荣京东街2号','白先宏','是','研制、开发、生产高科技生物抗癌系统制品；销售自产产品、Ⅰ类医疗器械、Ⅱ类医疗器械。货物进出口、技术进出口、代理进出口；技术开发、技术转让、技术咨询、技术服务；批发药品。','https://zhengxin-pub.cdn.bcebos.com/logopic/6143773e7eff0d08833d4933e7179fa5_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('408','7609','7200','28000','药明生物股份有限公司','18756904326','info@wlcsp.com/','http://113.106.185.98/','中国（上海）自由贸易试验区意威路31弄2号厂房','陈智力=胜','是','药品生产；药品进出口；保税物流中心经营。一般项目：技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；货物进出口；技术进出口；进出口代理；国内贸易代理；离岸贸易经营；第一类医疗器械销售；第二类医疗器械销售；合成材料销售；塑料制品销售；化工产品销售（不含许可类化工产品）；普通货物仓储服务（不含危险化学品等需许可审批的项目）；低温仓储（不含危险化学品等需许可审批的项目）；包装服务；运输货物打包服务；装卸搬运；热力生产和供应。（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）','https://zhengxin-pub.cdn.bcebos.com/logopic/6143773e7eff0d08833d4933e7179fa5_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('371','6890','6160','24000','康龙化成股份有限公司','0516-87779435','北京市北京经济技术开发区泰河路6号1幢八层','http://www.pharmaron.cn/','北京市北京经济技术开发区泰河路6号1幢八层','李清富','是','药用化合物、化学药、生物制品、生物技术的研究与开发；提供技术开发、技术转让、技术咨询、技术服务、技术培训；货物、技术进出口业务。（涉及配额许可证管理及专项规定管理的商品按照国家有关规定办理）。','https://zhengxin-pub.cdn.bcebos.com/logopic/6143773e7eff0d08833d4933e7179fa5_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('321','6301','5800','16700','迈瑞医药有限公司','13722993810','cetcsemi@163.com','http://www.kanglongyy.com/','南京市鼓楼区建宁路65号金川科技园11#203-1至11#203-10室','铁斌','是','药品生产；第三类医疗器械生产；药品批发；药品委托生产；第二类医疗器械生产；第三类医疗器械经营；药品进出口；道路货物运输（不含危险货物）；消毒器械销售；化妆品生产（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以审批结果为准） 一般项目：第一类医疗器械生产；第一类医疗器械销售；第二类医疗器械销售；第二类医疗器械租赁；化妆品批发；货物进出口；技术进出口；进出口代理；保健食品（预包装）销售；','https://zhengxin-pub.cdn.bcebos.com/logopic/6143773e7eff0d08833d4933e7179fa5_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('120','5600','5200','15000','江苏康龙医药有限公司','12567890023','youyan@gritek.com','http://www.kanglongyy.com/','山东省德州市天衢新区袁桥镇尚德八路3998号','王天','否','医学研究与试验发展；自然科学研究与试验发展；工程和技术研究与试验发展；农业科学研究与试验发展；技术开发、技术咨询、技术交流、技术转让、技术推广、技术服务；组织文化艺术交流活动（不含演出）；计算机系统服务；企业策划、设计、经济贸易咨询、企业管理咨询、体育咨询（不含中介服务）；设计、制作、代理、发布广告；承办展览展示活动；会议服务；体育运动项目经营（不含高尔夫及高危险项目）；健身服务。','https://zhengxin-pub.cdn.bcebos.com/logopic/6143773e7eff0d08833d4933e7179fa5_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('330','5400','4991','25000','药明巨诺生物科技有限公司','14809783342','125674@smics.com','http://www.jwtherapeutics.com/','中国（上海）自由贸易试验区中科路699号1幢B栋5层01室','王锋','是','第三类医疗器械经营；药品批发；药品零售；药品生产；药品委托生产；药品进出口。（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以相关部门批准文件或许可证件为准） 一般项目：技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；医学研究和试验发展（除人体干细胞、基因诊断与治疗技术开发和应用）；化工产品销售（不含许可类化工产品）；仪器仪表销售；机械设备销售；第一类医疗器械销售；第二类医疗器械销售；销售代理；货物进出口。（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）','https://zhengxin-pub.cdn.bcebos.com/logopic/6143773e7eff0d08833d4933e7179fa5_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200');

INSERT INTO enterprise_basic (-- 创建医疗基本信息表表
		enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('228','4810','4600','12000','片仔癀','17990983349','info@yaoqiduo.com.cn','http://www.yaoqiduo.com/','广州市越秀区福今路62-1号203房','王宏','是','药品生产；药品委托生产；食品生产；保健食品生产；饮料生产；茶叶制品生产；动物饲养；药品进出口；药品批发；药品零售；药品互联网信息服务；医疗器械互联网信息服务；第三类医疗器械生产；第三类医疗器械经营。一般项目：食品进出口；货物进出口；进出口代理；食品销售；食用农产品初加工；中草药种植；医学研究和试验发展','https://zhengxin-pub.cdn.bcebos.com/logopic/6132059e877c147f418a0ececab82f22_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('418','5609','5200','21000','同仁堂','18976560989','info@tongrentang.com/','http://www.tongrentang.com/','北京市大兴区中关村科技园区大兴生物医药产业基地天贵大街33号','陈力胜','是','制造、加工中成药制剂、化妆品；经营中成药、西药制剂、生化药品；普通货运；技术咨询、技术服务、技术开发、技术转让、技术培训；药用动植物的饲养、种植；自营和代理各类商品及技术的进出口业务，但国家限定公司经营或禁止进出口的商品及技术除外；零售百货；中西药广告设计；劳务服务；制造酒剂、涂膜剂、软胶囊剂、硬胶囊剂、保健酒、营养液（不含医药作用的营养液）；鹿、乌鸡产品的加工；中医科、内科专业、外科专业、妇产科专业、儿科专业、皮肤科专业、老年病科专业诊疗','https://zhengxin-pub.cdn.bcebos.com/logopic/6132059e877c147f418a0ececab82f22_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('371','4890','4160','24000','药昇中药科技有限公司','19409290918','123@aoshengzy.com','http://www.yaoshengzy.com/','枣阳市南城发展大道东端','王富','否','中成药、中药保健品的技术研发、生产、销售、咨询服务；中药饮片及食品的技术研发及推广、生产、销售、咨询服务；中药材（不含麻醉药品药用原植物）与农副产品的技术研发及推广、种植、加工、收购、销售、咨询服务；','https://zhengxin-pub.cdn.bcebos.com/logopic/6132059e877c147f418a0ececab82f22_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('221','4301','4000','15700','瑞药金方现代中药有限公司','17654549890','cetcsemi@163.com','http://www.ynryjf.com/','云南省楚雄开发区庄甸医药园区','李宝','否','中药饮片（含中药直接服用饮片、中药配方颗粒饮片、中药破壁饮片、中药粉末饮片、中药破细胞饮片、中药破膜饮片，净制、切制、炒制、炙制、煅制、制炭、蒸制、煮制、炖制、煨制、燀制、制霜、水飞、发芽、发酵）的研究、生产及销售；中药提取物的研究、生产及销售（按药品生产经营许可证的范围和时限开展）','https://zhengxin-pub.cdn.bcebos.com/logopic/6132059e877c147f418a0ececab82f22_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('120','3600','2900','11000','天津市新中医疗器械有限公司','119856540987','129087@123.com','http://www.tjxinzhong.com/','天津北辰科技园区津围公路东侧','王光','否','第二类医疗器械生产；第三类医疗器械生产；第三类医疗器械经营。（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以相关部门批准文件或许可证件为准）。一般项目：第一类医疗器械生产；日用口罩（非医用）生产；机械零件、零部件加工；机床功能部件及附件制造；金属工具制造；金属加工机械制造；五金产品制造；模具制造；日用口罩（非医用）销售；第一类医疗器械销售；第二类医疗器械销售。','https://zhengxin-pub.cdn.bcebos.com/logopic/6132059e877c147f418a0ececab82f22_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('130','3400','2991','5000','江苏苏中医疗器械有限公司','18967650123','115414@163.com','http://www.apeutics.com/','扬州市广陵区头桥镇镇中路178号','刘姚','是','第三类医疗器械经营；建设工程施工（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以审批结果为准） 一般项目：第一类医疗器械销售；第二类医疗器械销售；消毒剂销售（不含危险化学品）；教学用模型及教具销售；专用化学产品销售（不含危险化学品）；化工产品销售（不含许可类化工产品）','https://zhengxin-pub.cdn.bcebos.com/logopic/6132059e877c147f418a0ececab82f22_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200');

INSERT INTO enterprise_basic (-- 创建医疗基本信息表表
		enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('308','3910','3000','9000','南通医疗器械有限公司','18909785687','smhs@chinajiang.com','http://www.南通医疗器械.网址/','南通市通州区石港镇工业园南区68号','王强','是','生产三类6830医用X射线设备；二类6826物理治疗及康复设备；6831医用X射线附属设备及部件；二类6854手术室、急救室、诊疗室设备及器具、6856病房护理设备及器具，销售自产产品并提供相关的售后服务。消毒器械生产（依法须经批准的项目，经相关部门批准后方可开展经营活动）一般项目：金属制品销售；金属制品研发；金属结构制造；电子产品销售；电子专用设备制造（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）
','https://zhengxin-pub.cdn.bcebos.com/logopic/68751dd42af7a80a47049d6cd202b79d_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('280','3210','2800','6000','上海微创医疗器械（集团）有限公司','18976560989','info@microport.com/','http://www.microport.com.cn/','中国（上海）自由贸易试验区张东路1601号','蒋磊','否','第一类医疗器械生产；第一类医疗器械经营；第二类医疗器械经营；销售自产产品，并提供售后服务；转让自研技术，并提供相关技术服务、技术咨询；商务信息咨询（金融信息除外）；医疗科技（人体干细胞、基因诊断与治疗技术开发和应用除外）领域内的技术开发、技术转让、技术咨询、技术服务；贸易经纪；会议及展览服务。（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）
','https://zhengxin-pub.cdn.bcebos.com/logopic/68751dd42af7a80a47049d6cd202b79d_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('171','3890','2860','10000','九州通医疗器械集团有限公司','12489780989','info@jztey.com','http://www.meitikang.cn/','湖北省武汉市东西湖区长青街田园大道99号','龚翼华','是','：第一类医疗器械销售,第二类医疗器械销售,住房租赁,非居住房地产租赁,第一类医疗器械租赁,第二类医疗器械租赁,食品销售（仅销售预包装食品）,保健食品（预包装）销售,货物进出口,技术进出口,进出口代理,化妆品批发,化妆品零售,日用百货销售,消毒剂销售（不含危险化学品）,医护人员防护用品零售,医护人员防护用品批发,会议及展览服务,发电机及发电机组销售,信息咨询服务（不含许可类信息咨询服务）,特种设备销售,家用电器安装服务,家具安装和维修服务,专用化学产品销售','https://zhengxin-pub.cdn.bcebos.com/logopic/68751dd42af7a80a47049d6cd202b79d_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('311','4401','3890','14700','康达洲际医疗器械有限公司','12376780989','cetcsemi@163.com','http://122.227.160.226/','浙江省宁波市梅山保税港区康达路88号A区一楼101室','郭咏梅','是','第三类医疗器械经营；电气安装服务；第三类医疗器械生产；第二类医疗器械生产；建设工程设计；建设工程施工（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以审批结果为准）。','https://zhengxin-pub.cdn.bcebos.com/logopic/68751dd42af7a80a47049d6cd202b79d_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('120','4200','3400','13000','北京声超电子技术有限公司','18976564598','info@gscsaw.com','http://www.scsaw.com.cn/','北京市海淀区北四环西路21号声学所办公楼313房间','鲁珂媛','否','电子产品及通信设备、仪器仪表的技术开发、技术服务；销售开发后的产品。','https://zhengxin-pub.cdn.bcebos.com/logopic/68751dd42af7a80a47049d6cd202b79d_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('430','7400','7291','25000','广东固特超声股份有限公司','17856459089','xyy@gtsonic.cn','http://www.gtsonic.cn/','梅州市固特科技园（蕉岭县蕉城镇湖谷村）','吴银隆','否','超声波技术开发；超声波技术运用产品、设备、电源，清洗剂研发、生产、销售，电子产品、电子器件、智能制品、五金制品、机械设备、环保设备、纯水设备、钢制家具、特殊材料研发、生产、销售','https://zhengxin-pub.cdn.bcebos.com/logopic/68751dd42af7a80a47049d6cd202b79d_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200');

INSERT INTO enterprise_basic (-- 创建医疗基本信息表表
		enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('308','2910','2000','5000','北京星辰万有科技有限公司','1909876709','info@xcwk.com','http://www.bdhs.com/','北京市昌平区科技园区超前路9号B座2012室','苏振宇','是','生产医疗器械II类：II-6826-5理疗康复仪器、II-6826-8眼科康复治疗仪器；技术推广服务
','https://zhengxin-pub.cdn.bcebos.com/logopic/adbf264312af043313d38668d92ee714_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('200','3210','2500','9000','广东宝莱特医用科技股份有限公司','119309786','yy123@m.blt.com.cn/','http://m.blt.com.cn/','珠海市高新区科技创新海岸创新一路2号','
燕金元','否','专用设备修理；新型膜材料制造；工程和技术研究和试验发展；合成材料销售；塑料包装箱及容器制造；新型膜材料销售；塑料制品销售；消毒剂销售（不含危险化学品）
','https://zhengxin-pub.cdn.bcebos.com/logopic/adbf264312af043313d38668d92ee714_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('171','2890','2260','5000','圣光医用制品股份有限公司','19087890978','2390@126.com','暂无','郏县龙山大道东段','盛玉洁','是','第二类医疗器械生产；第三类医疗器械生产；第三类医疗器械经营；卫生用品和一次性使用医疗用品生产；消毒剂生产（不含危险化学品）；消毒器械生产；用于传染病防治的消毒产品生产；消毒器械销售（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以相关部门批准文件或许可证件为准）一般项目：第一类医疗器械生产；第一类医疗器械销售；第二类医疗器械销售；卫生用品和一次性使用医疗用品销售；货物进出口；技术进出口；国内贸易代理；医用包装材料制造','https://zhengxin-pub.cdn.bcebos.com/logopic/adbf264312af043313d38668d92ee714_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('121','4101','3490','10700','广州健朗医用科技有限公司','12378970989','info@guangzhoujianlang.com','http://www.guangzhoujianlang.com/','广州市从化区明珠工业园明珠大道北108号','
郑建辉','否','第一类医疗器械销售;第二类医疗器械销售;卫生用品和一次性使用医疗用品销售;个人卫生用品销售;化妆品零售;化妆品批发;日用品销售;日用品批发;针纺织品销售;针纺织品及原料销售;医护人员防护用品生产（Ⅰ类医疗器械）;医护人员防护用品批发;医护人员防护用品零售;日用家电零售;日用杂品销售;厨具卫具及日用杂品零售;第二类医疗器械生产;卫生用品和一次性使用医疗用品生产','https://zhengxin-pub.cdn.bcebos.com/logopic/adbf264312af043313d38668d92ee714_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200');

INSERT INTO enterprise_basic (-- 创建医疗基本信息表表
		enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('8','910','3','900','南通医疗器械有限公司','18909785687','smhs@chinajiang.com','http://www.南通医疗器械.网址/','南通市通州区石港镇工业园南区68号','王强','是','生产三类6830医用X射线设备；二类6826物理治疗及康复设备；6831医用X射线附属设备及部件；二类6854手术室、急救室、诊疗室设备及器具、6856病房护理设备及器具，销售自产产品并提供相关的售后服务。消毒器械生产（依法须经批准的项目，经相关部门批准后方可开展经营活动）一般项目：金属制品销售；金属制品研发；金属结构制造；电子产品销售；电子专用设备制造（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）
','https://zhengxin-pub.cdn.bcebos.com/logopic/adbf264312af043313d38668d92ee714_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('8','321','28','600','上海微创医疗器械（集团）有限公司','18976560989','info@microport.com/','http://www.microport.com.cn/','中国（上海）自由贸易试验区张东路1601号','蒋磊','否','第一类医疗器械生产；第一类医疗器械经营；第二类医疗器械经营；销售自产产品，并提供售后服务；转让自研技术，并提供相关技术服务、技术咨询；商务信息咨询（金融信息除外）；医疗科技（人体干细胞、基因诊断与治疗技术开发和应用除外）领域内的技术开发、技术转让、技术咨询、技术服务；贸易经纪；会议及展览服务。（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）
','https://ss0.bdstatic.com/6KYTfyqn1Ah3otqbppnN2DJv/rich/a5b27e1f26d6b06cea38ed3176452e091:1_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('11','890','60','100','九州通医疗器械集团有限公司','12489780989','info@jztey.com','http://www.meitikang.cn/','湖北省武汉市东西湖区长青街田园大道99号','龚翼华','是','：第一类医疗器械销售,第二类医疗器械销售,住房租赁,非居住房地产租赁,第一类医疗器械租赁,第二类医疗器械租赁,食品销售（仅销售预包装食品）,保健食品（预包装）销售,货物进出口,技术进出口,进出口代理,化妆品批发,化妆品零售,日用百货销售,消毒剂销售（不含危险化学品）,医护人员防护用品零售,医护人员防护用品批发,会议及展览服务,发电机及发电机组销售,信息咨询服务（不含许可类信息咨询服务）,特种设备销售,家用电器安装服务,家具安装和维修服务,专用化学产品销售','https://ss0.bdstatic.com/6KYTfyqn1Ah3otqbppnN2DJv/rich/a5b27e1f26d6b06cea38ed3176452e091:1_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('31','401','30','700','康达洲际医疗器械有限公司','12376780989','cetcsemi@163.com','http://122.227.160.226/','浙江省宁波市梅山保税港区康达路88号A区一楼101室','郭咏梅','是','第三类医疗器械经营；电气安装服务；第三类医疗器械生产；第二类医疗器械生产；建设工程设计；建设工程施工（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以审批结果为准）。','https://ss0.bdstatic.com/6KYTfyqn1Ah3otqbppnN2DJv/rich/a5b27e1f26d6b06cea38ed3176452e091:1_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('10','200','30','1000','北京声超电子技术有限公司','18976564598','info@gscsaw.com','http://www.scsaw.com.cn/','北京市海淀区北四环西路21号声学所办公楼313房间','鲁珂媛','否','电子产品及通信设备、仪器仪表的技术开发、技术服务；销售开发后的产品。','https://ss0.bdstatic.com/6KYTfyqn1Ah3otqbppnN2DJv/rich/a5b27e1f26d6b06cea38ed3176452e091:1_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('40','740','91','250','广东固特超声股份有限公司','17856459089','xyy@gtsonic.cn','http://www.gtsonic.cn/','梅州市固特科技园（蕉岭县蕉城镇湖谷村）','吴银隆','否','超声波技术开发；超声波技术运用产品、设备、电源，清洗剂研发、生产、销售，电子产品、电子器件、智能制品、五金制品、机械设备、环保设备、纯水设备、钢制家具、特殊材料研发、生产、销售','https://ss0.bdstatic.com/6KYTfyqn1Ah3otqbppnN2DJv/rich/a5b27e1f26d6b06cea38ed3176452e091:1_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200');

INSERT INTO enterprise_basic (-- 创建医疗基本信息表
		enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('38','210','20','500','北京星辰万有科技有限公司','1909876709','info@xcwk.com','http://www.bdhs.com/','北京市昌平区科技园区超前路9号B座2012室','苏振宇','是','生产医疗器械II类：II-6826-5理疗康复仪器、II-6826-8眼科康复治疗仪器；技术推广服务
','https://ss0.bdstatic.com/6KYTfyqn1Ah3otqbppnN2DJv/rich/a5b27e1f26d6b06cea38ed3176452e091:1_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('20','310','25','900','广东宝莱特医用科技股份有限公司','119309786','yy123@m.blt.com.cn/','http://m.blt.com.cn/','珠海市高新区科技创新海岸创新一路2号','
燕金元','否','专用设备修理；新型膜材料制造；工程和技术研究和试验发展；合成材料销售；塑料包装箱及容器制造；新型膜材料销售；塑料制品销售；消毒剂销售（不含危险化学品）
','https://ss0.bdstatic.com/6KYTfyqn1Ah3otqbppnN2DJv/rich/a5b27e1f26d6b06cea38ed3176452e091:1_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('11','290','20','500','圣光医用制品股份有限公司','19087890978','2390@126.com','暂无','郏县龙山大道东段','盛玉洁','是','第二类医疗器械生产；第三类医疗器械生产；第三类医疗器械经营；卫生用品和一次性使用医疗用品生产；消毒剂生产（不含危险化学品）；消毒器械生产；用于传染病防治的消毒产品生产；消毒器械销售（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以相关部门批准文件或许可证件为准）一般项目：第一类医疗器械生产；第一类医疗器械销售；第二类医疗器械销售；卫生用品和一次性使用医疗用品销售；货物进出口；技术进出口；国内贸易代理；医用包装材料制造','https://zhengxin-pub.cdn.bcebos.com/logopic/29c053190d5f227b713731c8efea3c2e_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('11','101','40','700','广州健朗医用科技有限公司','12378970989','info@guangzhoujianlang.com','http://www.guangzhoujianlang.com/','广州市从化区明珠工业园明珠大道北108号','
郑建辉','否','第一类医疗器械销售;第二类医疗器械销售;卫生用品和一次性使用医疗用品销售;个人卫生用品销售;化妆品零售;化妆品批发;日用品销售;日用品批发;针纺织品销售;针纺织品及原料销售;医护人员防护用品生产（Ⅰ类医疗器械）;医护人员防护用品批发;医护人员防护用品零售;日用家电零售;日用杂品销售;厨具卫具及日用杂品零售;第二类医疗器械生产;卫生用品和一次性使用医疗用品生产','https://zhengxin-pub.cdn.bcebos.com/logopic/29c053190d5f227b713731c8efea3c2e_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200');

INSERT INTO enterprise_basic (-- 创建医疗基本信息表
		enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('38','910','200','500','北京星辰万有科技有限公司','1909876709','info@xcwk.com','http://www.bdhs.com/','北京市昌平区科技园区超前路9号B座2012室','苏振宇','是','生产医疗器械II类：II-6826-5理疗康复仪器、II-6826-8眼科康复治疗仪器；技术推广服务
','https://zhengxin-pub.cdn.bcebos.com/logopic/29c053190d5f227b713731c8efea3c2e_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('20','210','25','900','广东宝莱特医用科技股份有限公司','119309786','yy123@m.blt.com.cn/','http://m.blt.com.cn/','珠海市高新区科技创新海岸创新一路2号','
燕金元','否','专用设备修理；新型膜材料制造；工程和技术研究和试验发展；合成材料销售；塑料包装箱及容器制造；新型膜材料销售；塑料制品销售；消毒剂销售（不含危险化学品）
','https://zhengxin-pub.cdn.bcebos.com/logopic/29c053190d5f227b713731c8efea3c2e_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('11','890','20','500','圣光医用制品股份有限公司','19087890978','2390@126.com','暂无','郏县龙山大道东段','盛玉洁','是','第二类医疗器械生产；第三类医疗器械生产；第三类医疗器械经营；卫生用品和一次性使用医疗用品生产；消毒剂生产（不含危险化学品）；消毒器械生产；用于传染病防治的消毒产品生产；消毒器械销售（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以相关部门批准文件或许可证件为准）一般项目：第一类医疗器械生产；第一类医疗器械销售；第二类医疗器械销售；卫生用品和一次性使用医疗用品销售；货物进出口；技术进出口；国内贸易代理；医用包装材料制造','https://zhengxin-pub.cdn.bcebos.com/logopic/29c053190d5f227b713731c8efea3c2e_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('21','411','90','1000','广州健朗医用科技有限公司','12378970989','info@guangzhoujianlang.com','http://www.guangzhoujianlang.com/','广州市从化区明珠工业园明珠大道北108号','
郑建辉','否','第一类医疗器械销售;第二类医疗器械销售;卫生用品和一次性使用医疗用品销售;个人卫生用品销售;化妆品零售;化妆品批发;日用品销售;日用品批发;针纺织品销售;针纺织品及原料销售;医护人员防护用品生产（Ⅰ类医疗器械）;医护人员防护用品批发;医护人员防护用品零售;日用家电零售;日用杂品销售;厨具卫具及日用杂品零售;第二类医疗器械生产;卫生用品和一次性使用医疗用品生产','https://zhengxin-pub.cdn.bcebos.com/logopic/29c053190d5f227b713731c8efea3c2e_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200');

INSERT INTO enterprise_basic (-- 创建医疗基本信息表
		enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('8','210','20','500','北京星辰万有科技有限公司','1909876709','info@xcwk.com','http://www.bdhs.com/','北京市昌平区科技园区超前路9号B座2012室','苏振宇','是','生产医疗器械II类：II-6826-5理疗康复仪器、II-6826-8眼科康复治疗仪器；技术推广服务
','https://zhengxin-pub.cdn.bcebos.com/logopic/499b0db42a5b969ba7b193849bb492f9_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('20','320','25','900','广东宝莱特医用科技股份有限公司','119309786','yy123@m.blt.com.cn/','http://m.blt.com.cn/','珠海市高新区科技创新海岸创新一路2号','
燕金元','否','专用设备修理；新型膜材料制造；工程和技术研究和试验发展；合成材料销售；塑料包装箱及容器制造；新型膜材料销售；塑料制品销售；消毒剂销售（不含危险化学品）
','https://zhengxin-pub.cdn.bcebos.com/logopic/499b0db42a5b969ba7b193849bb492f9_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('17','280','22','500','圣光医用制品股份有限公司','19087890978','2390@126.com','暂无','郏县龙山大道东段','盛玉洁','是','第二类医疗器械生产；第三类医疗器械生产；第三类医疗器械经营；卫生用品和一次性使用医疗用品生产；消毒剂生产（不含危险化学品）；消毒器械生产；用于传染病防治的消毒产品生产；消毒器械销售（依法须经批准的目，经相关部门批准后方可开展经营活动，具体经营项目以相关部门批准文件或许可证件为准）一般项目：第一类医疗器械生产；第一类医疗器械销售；第二类医疗器械销售；卫生用品和一次性使用医疗用品销售；货物进出口；技术进出口；国内贸易代理；医用包装材料制造','https://zhengxin-pub.cdn.bcebos.com/logopic/499b0db42a5b969ba7b193849bb492f9_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('11','411','30','1000','广州健朗医用科技有限公司','12378970989','info@guangzhoujianlang.com','http://www.guangzhoujianlang.com/','广州市从化区明珠工业园明珠大道北108号','
郑建辉','否','第一类医疗器械销售;第二类医疗器械销售;卫生用品和一次性使用医疗用品销售;个人卫生用品销售;化妆品零售;化妆品批发;日用品销售;日用品批发;针纺织品销售;针纺织品及原料销售;医护人员防护用品生产（Ⅰ类医疗器械）;医护人员防护用品批发;医护人员防护用品零售;日用家电零售;日用杂品销售;厨具卫具及日用杂品零售;第二类医疗器械生产;卫生用品和一次性使用医疗用品生产','https://zhengxin-pub.cdn.bcebos.com/logopic/499b0db42a5b969ba7b193849bb492f9_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200');

INSERT INTO enterprise_basic (-- 创建医疗基本信息表
		enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('38','900','200','1000','北京星辰万有科技有限公司','1909876709','info@xcwk.com','http://www.bdhs.com/','北京市昌平区科技园区超前路9号B座2012室','苏振宇','是','生产医疗器械II类：II-6826-5理疗康复仪器、II-6826-8眼科康复治疗仪器；技术推广服务
','https://zhengxin-pub.cdn.bcebos.com/logopic/499b0db42a5b969ba7b193849bb492f9_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('20','321','25','1000','广东宝莱特医用科技股份有限公司','119309786','yy123@m.blt.com.cn/','http://m.blt.com.cn/','珠海市高新区科技创新海岸创新一路2号','
燕金元','否','专用设备修理；新型膜材料制造；工程和技术研究和试验发展；合成材料销售；塑料包装箱及容器制造；新型膜材料销售；塑料制品销售；消毒剂销售（不含危险化学品）
','https://zhengxin-pub.cdn.bcebos.com/logopic/499b0db42a5b969ba7b193849bb492f9_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('11','890','26','1000','圣光医用制品股份有限公司','19087890978','2390@126.com','暂无','郏县龙山大道东段','盛玉洁','是','第二类医疗器械生产；第三类医疗器械生产；第三类医疗器械经营；卫生用品和一次性使用医疗用品生产；消毒剂生产（不含危险化学品）；消毒器械生产；用于传染病防治的消毒产品生产；消毒器械销售（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以相关部门批准文件或许可证件为准）一般项目：第一类医疗器械生产；第一类医疗器械销售；第二类医疗器械销售；卫生用品和一次性使用医疗用品销售；货物进出口；技术进出口；国内贸易代理；医用包装材料制造','https://zhengxin-pub.cdn.bcebos.com/logopic/499b0db42a5b969ba7b193849bb492f9_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('11','401','90','1700','广州健朗医用科技有限公司','12378970989','info@guangzhoujianlang.com','http://www.guangzhoujianlang.com/','广州市从化区明珠工业园明珠大道北108号','
郑建辉','否','第一类医疗器械销售;第二类医疗器械销售;卫生用品和一次性使用医疗用品销售;个人卫生用品销售;化妆品零售;化妆品批发;日用品销售;日用品批发;针纺织品销售;针纺织品及原料销售;医护人员防护用品生产（Ⅰ类医疗器械）;医护人员防护用品批发;医护人员防护用品零售;日用家电零售;日用杂品销售;厨具卫具及日用杂品零售;第二类医疗器械生产;卫生用品和一次性使用医疗用品生产','https://zhengxin-pub.cdn.bcebos.com/logopic/499b0db42a5b969ba7b193849bb492f9_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200');

INSERT INTO enterprise_basic (-- 创建医疗基本信息表
		enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('8','291','2','500','北京星辰万有科技有限公司','1909876709','info@xcwk.com','http://www.bdhs.com/','北京市昌平区科技园区超前路9号B座2012室','苏振宇','是','生产医疗器械II类：II-6826-5理疗康复仪器、II-6826-8眼科康复治疗仪器；技术推广服务
','https://zhengxin-pub.cdn.bcebos.com/comt/1554099989_e1d2744ae3decf0d381c347573ab61b1_fullsize.jpeg?x-bce-process=image/resize,m_lfit,w_200'),
('2','321','20','900','广东宝莱特医用科技股份有限公司','119309786','yy123@m.blt.com.cn/','http://m.blt.com.cn/','珠海市高新区科技创新海岸创新一路2号','
燕金元','否','专用设备修理；新型膜材料制造；工程和技术研究和试验发展；合成材料销售；塑料包装箱及容器制造；新型膜材料销售；塑料制品销售；消毒剂销售（不含危险化学品）
','https://zhengxin-pub.cdn.bcebos.com/comt/1554099989_e1d2744ae3decf0d381c347573ab61b1_fullsize.jpeg?x-bce-process=image/resize,m_lfit,w_200'),
('17','290','26','500','圣光医用制品股份有限公司','19087890978','2390@126.com','暂无','郏县龙山大道东段','盛玉洁','是','第二类医疗器械生产；第三类医疗器械生产；第三类医疗器械经营；卫生用品和一次性使用医疗用品生产；消毒剂生产（不含危险化学品）；消毒器械生产；用于传染病防治的消毒产品生产；消毒器械销售（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以相关部门批准文件或许可证件为准）一般项目：第一类医疗器械生产；第一类医疗器械销售；第二类医疗器械销售；卫生用品和一次性使用医疗用品销售；货物进出口；技术进出口；国内贸易代理；医用包装材料制造','https://zhengxin-pub.cdn.bcebos.com/comt/1554099989_e1d2744ae3decf0d381c347573ab61b1_fullsize.jpeg?x-bce-process=image/resize,m_lfit,w_200'),
('11','411','34','1700','广州健朗医用科技有限公司','12378970989','info@guangzhoujianlang.com','http://www.guangzhoujianlang.com/','广州市从化区明珠工业园明珠大道北108号','
郑建辉','否','第一类医疗器械销售;第二类医疗器械销售;卫生用品和一次性使用医疗用品销售;个人卫生用品销售;化妆品零售;化妆品批发;日用品销售;日用品批发;针纺织品销售;针纺织品及原料销售;医护人员防护用品生产（Ⅰ类医疗器械）;医护人员防护用品批发;医护人员防护用品零售;日用家电零售;日用杂品销售;厨具卫具及日用杂品零售;第二类医疗器械生产;卫生用品和一次性使用医疗用品生产','https://zhengxin-pub.cdn.bcebos.com/comt/1554099989_e1d2744ae3decf0d381c347573ab61b1_fullsize.jpeg?x-bce-process=image/resize,m_lfit,w_200');

INSERT INTO enterprise_basic (-- 创建医疗基本信息表
	enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('38','291','20','1000','北京星辰万有科技有限公司','1909876709','info@xcwk.com','http://www.bdhs.com/','北京市昌平区科技园区超前路9号B座2012室','苏振宇','是','生产医疗器械II类：II-6826-5理疗康复仪器、II-6826-8眼科康复治疗仪器；技术推广服务
','https://zhengxin-pub.cdn.bcebos.com/comt/1554099989_e1d2744ae3decf0d381c347573ab61b1_fullsize.jpeg?x-bce-process=image/resize,m_lfit,w_200'),
('20','321','25','1000','广东宝莱特医用科技股份有限公司','119309786','yy123@m.blt.com.cn/','http://m.blt.com.cn/','珠海市高新区科技创新海岸创新一路2号','
燕金元','否','专用设备修理；新型膜材料制造；工程和技术研究和试验发展；合成材料销售；塑料包装箱及容器制造；新型膜材料销售；塑料制品销售；消毒剂销售（不含危险化学品）
','https://zhengxin-pub.cdn.bcebos.com/comt/1554099989_e1d2744ae3decf0d381c347573ab61b1_fullsize.jpeg?x-bce-process=image/resize,m_lfit,w_200');

INSERT INTO enterprise_basic (-- 创建光伏基本信息表
		enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('138','6010','5600','18000','陕西光伏产业有限公司','021-57850066','info@sinyang.com.cn','www.sinyang.com.cn','陕西市松江区思贤路3600号','王溯','是','太阳能发电技术服务；风力发电技术服务；生物质能技术服务；光伏设备及元器件销售；工程管理服务；新能源原动设备销售；太阳能热发电产品销售；太阳能热利用产品销售；太阳能热利用装备销售；太阳能热发电装备销售；电线、电缆经营；资源再生利用技术研发；工程和技术研究和试验发展；电气机械设备销售；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；环境保护专用设备销售；智能输配电及控制设备销售；物联网应用服务。','https://zhengxin-pub.cdn.bcebos.com/logopic/00c4a7b86d5b545ad0938b2a8af5e23f_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('148','6310','6308','90000','联合光伏（深圳）有限公司','18756904326','info@wlcsp.com/','http://113.106.185.98/','深圳市南山区临海大道前海湾保税港区（园区）招商保税前海三号仓3501室','廖邦雄','否','节能、环保技术的研发及技术维护；经营进出口业务（法律、行政法规、国务院决定禁止的项目除外，限制的项目须取得许可后方可经营）；太阳能、风能电站的运营及管理（以上各项涉及法律、行政法规、国务院决定禁止的项目除外，限制的项目须取得许可后方可经营）；从事太阳能、风能相关设备及产品的销售。','https://zhengxin-pub.cdn.bcebos.com/logopic/00c4a7b86d5b545ad0938b2a8af5e23f_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('127','5289','4860','14000','甘肃金刚光伏股份有限公司','0516-87779435','zhlx@zhlxsemicon.com','http://www.gclsemi.cn/','徐州经济技术开发区鑫芯路1号甘肃省酒泉市肃州区经济技术开发区西园经5路1号创业大厦2楼2-12室','李清富','是','研制、开发、生产各类高科技特种玻璃及系统，生产加工玻璃制品及配套金属构件，光伏发电能源，太阳能光伏建筑一体化系统设计、电池及部件制造，内设研发中心，工程安装咨询及售后服务。','https://zhengxin-pub.cdn.bcebos.com/logopic/00c4a7b86d5b545ad0938b2a8af5e23f_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('231','5401','5038','16700','环晟光伏（江苏）有限公司','13722993810','cetcsemi@163.com','http://www.cetcsemi.com.cn','宜兴经济技术开发区文庄路20号','铁斌','是','研发、生产太阳能电池、太阳能电池片、电池组件、光伏设备及配件，并提供太阳能技术咨询服务；从事新能源发电成套设备（光伏发电）、太阳能电池、太阳能电池片、电池组件、光伏设备及配件的批发、佣金代理','https://zhengxin-pub.cdn.bcebos.com/logopic/00c4a7b86d5b545ad0938b2a8af5e23f_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('420','420','37','500','陕西长岭光伏电气有限公司','12567890023','youyan@gritek.com','www.youyan123.com.cn','陕西省宝鸡市高新开发区188号（长岭软件院内）','王天','否','承接总公司工程建设业务；光伏设备及元器件制造；光伏设备及元器件销售；太阳能发电技术服务；电力电子元器件制造；电力电子元器件销售；电气设备修理；对外承包工程；园林绿化工程施工；土石方工程施工；变压器、整流器和电感器制造；电线、电缆经营；信息技术咨询服务；金属结构制造；货物进出口；电动汽车充电基础设施运营；工程管理服务；储能技术服务；智能输配电及控制设备销售；风力发电机组及零部件销售（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）','https://zhengxin-pub.cdn.bcebos.com/logopic/00c4a7b86d5b545ad0938b2a8af5e23f_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('234','6400','5929','35000','隆基绿能有限公司','14809783342','125674@smics.com','http://www.smics.com/','中国（上海）自由贸易试验区张江路48号','刘训锋','是','太阳能发电；新能源发电成套设备或关键设备制造：光伏发电设备制造；高技术绿色电池制造：太阳能电池制造；光伏设备及元器件研发、制造、销售、技术服务；','https://zhengxin-pub.cdn.bcebos.com/logopic/00c4a7b86d5b545ad0938b2a8af5e23f_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200');

INSERT INTO enterprise_basic (-- 创建光伏基本信息表
	enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('120','3110','2927','11080','常州天马光伏电子有限公司','12567890023','youyan@gritek.com','www.youyan123.com.cn','常州市金坛区盐港中路69号','王天','否','硅太阳能电池组件的组装；太阳能户外灯具的销售；太阳能光伏系统的研究及相关配件的销售；家庭分布式电站的建设安装和维护；光伏电站的建设、维护、设计；企业管理咨询服务；光伏产品和设备的制造与销售；自营和代理各类商品及技术的进出口业务。（依法须经批准的项目，经相关部门批准后方可开展经营活动）','https://zhengxin-pub.cdn.bcebos.com/logopic/00c4a7b86d5b545ad0938b2a8af5e23f_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('180','3121','2127','10030','江苏日托光伏科技股份有限公司','13722993810','cetcsemi@163.com','http://www.cetcsemi.com.cn','无锡市新吴区锡士路20号','铁斌','是','太阳能发电；新能源发电成套设备或关键设备制造：光伏发电设备制造；高技术绿色电池制造：太阳能电池制造；光伏设备及元器件研发、制造、销售、技术服务','https://zhengxin-pub.cdn.bcebos.com/logopic/00c4a7b86d5b545ad0938b2a8af5e23f_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('116','3100','2850','19100','中节能太阳能股份有限公司','18909567809','oip@www.leadcoretech.com/','http://www.gginfo.com/','重庆市渝中区中山三路131号希尔顿商务中心19楼G','李伟','是','太阳能发电及电力储备；太阳能技术及相关配套产品研发、应用、转让及销售；太阳能应用技术咨询服务；太阳能发电项目开发、设计、组织建设、维护与经营管理；太阳能发电电子系统设备研发、制造、销售；储能技术设备和材料的研发、制造、销售；光伏农业、光伏林业、光伏牧业、光伏渔业项目开发、组织建设与经营管理；分布式光伏项目开发、组织建设及经营管理；能源智能化经营管理；货物及技术进出口业务；物业管理。','https://zhengxin-pub.cdn.bcebos.com/logopic/00c4a7b86d5b545ad0938b2a8af5e23f_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('236','3020','2930','13000','沈阳北方太阳能有限公司','18909567809','info@sinyang.com.cn','www.cetcsemi.com','沈阳经济技术开发区浑河十八街18号','王天','是','太阳能设备和太阳能发电板加工、制造；太阳能电池板（ＢＩＰＶ）安装及技术服务（法律法规禁止及应经审批而未获批准的项目除外）；房屋租赁；仓储服务（不含危险化学品）；自营和代理各类商品和技术的进出口业务','https://zhengxin-pub.cdn.bcebos.com/logopic/00c4a7b86d5b545ad0938b2a8af5e23f_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200');

INSERT INTO enterprise_basic (-- 创建光伏基本信息表
		enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('81','3210','2820','15070','鄜州太阳能贸易有限责任公司','1909876709','info@xcwk.com','http://www.bdhs.com/','陕西省延安市富县信合路果业局门面','苏振宇','是','太阳能组件，单晶硅片，多晶硅片的销售。
','https://zhengxin-pub.cdn.bcebos.com/logopic/a62d7562a9c44d724df8c7f47e99b8ca_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('120','3100','250','12900','晶澳太阳能有限公司','119309786','yy123@m.blt.com.cn/','http://m.blt.com.cn/','河北省宁晋县晶龙大街','
燕金元','否','生产、加工单晶硅棒、单晶硅片；机械零部件、铝型材、金属构件，生产、加工；生产太阳能电池、组件；研制、开发太阳能系列产品；销售太阳能电池、组件及相关产品与原材料；太阳能光伏并网发电、电量销售；太阳能光伏电站的开发、建设、运营、管理、维护；货物及技术进出口；从事太阳能电池领域的技术开发、技术转让
','https://zhengxin-pub.cdn.bcebos.com/logopic/a62d7562a9c44d724df8c7f47e99b8ca_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('91','2900','1922','8500','无锡尚德太阳能电力有限公司','19087890978','2390@126.com','暂无','无锡市新吴区新华路9号、16号','盛玉洁','是','研发、生产、加工太阳能电池及发电装置；技术服务；并从事上述产品及太阳能电池和组件的原辅材料和零部件的批发；贸易经纪与代理（拍卖除外）；自营和代理各类商品和技术的进出口（国家限定公司经营或禁止进出口的商品和技术除外）；为太阳能发电产品系统提供设计、安装及维护服务；为太阳能发电产品及光伏组件用零部件提供检测服务','https://zhengxin-pub.cdn.bcebos.com/logopic/a62d7562a9c44d724df8c7f47e99b8ca_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('112','3401','2949','10000','皇明太阳能股份有限公司','12378970989','info@guangzhoujianlang.com','http://www.guangzhoujianlang.com/','德州经济开发区太阳谷大道','
郑建辉','否','阳能热利用装备销售；太阳能热利用产品销售；非电力家用器具制造；非电力家用器具销售；光伏设备及元器件销售；光伏设备及元器件制造；环境保护专用设备销售；环境保护专用设备制造；家用电器制造；家用电器销售；家用电器研发；智能家庭消费设备制造；智能家庭消费设备销售；人工智能行业应用系统集成服务；制冷、空调设备销售','https://zhengxin-pub.cdn.bcebos.com/logopic/a62d7562a9c44d724df8c7f47e99b8ca_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200');

INSERT INTO enterprise_basic (-- 创建光伏基本信息表
		enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES

('128','3100','2930','19000','山西潞安太阳能科技有限责任公司','18909785687','smhs@chinajiang.com','http://www.南通医疗器械.网址/','长治高新区漳泽新型工业园区','王强','是','阳能单晶硅棒、多晶硅碇、硅片、抛光硅片、太阳能电池片、光伏产品组件、光伏辅材、光伏发电系统的研究、制造、销售及售后服务；光伏发电系统集成；光伏发电项目建设、运营
','https://zhengxin-pub.cdn.bcebos.com/logopic/a62d7562a9c44d724df8c7f47e99b8ca_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('201','3310','2228','16000','中广核太阳能开发有限公司','18976560989','info@microport.com/','http://www.microport.com.cn/','中国（上海）自由贸易试验区张东路1601号','蒋磊','否','发电业务、输电业务、供（配）电业务；输电、供电、受电电力设施的安装、维修和试验；电气安装服务；种畜禽经营。（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以相关部门批准文件或许可证件为准）一般项目：新能源原动设备制造；新能源原动设备销售；发电技术服务；风力发电技术服务；太阳能发电技术服务
','https://zhengxin-pub.cdn.bcebos.com/logopic/a62d7562a9c44d724df8c7f47e99b8ca_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('117','2380','2228','12000','浙江正泰太阳能科技有限公司','12489780989','info@jztey.com','http://www.meitikang.cn/','杭州市滨江区滨安路1335号1幢','龚翼华','是','：多晶硅光伏电池、单晶硅光伏电池、晶体硅光伏组件； 研究：晶体硅和薄膜太阳能电池、电池组件、光伏发电系统设备；销售自产产品；系统集成软件开发；发电类电力业务；货物及技术进出口','https://zhengxin-pub.cdn.bcebos.com/logopic/e946790ba446d2e5eae520ba9a3bb554_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('131','3401','2830','17000','温州希诺斯光电有限公司','12376780989','cetcsemi@163.com','http://122.227.160.226/','温州市滨海园区一道海棠路225号第四层东首','郭咏梅','是','照明器材、民用电器、塑料制品、电子配件、灯具、LED产品、晶体硅太能能硅锭、硅棒、硅片、电池片、电池组件的生产、销售；能源科技的技术咨询、技术开发、技术转让、技术服务；货物进出口、技术进出口。','https://zhengxin-pub.cdn.bcebos.com/logopic/e946790ba446d2e5eae520ba9a3bb554_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('20','3420','2834','13000','天津光电集团有限公司','18976564598','info@gscsaw.com','http://www.scsaw.com.cn/','深圳市南山区临海大道前海湾保税港区（园区）招商保税前海三号仓3501室','廖邦雄','否','光通信设备销售；光通信设备制造；通讯设备销售；通信设备销售；通信设备制造；电子元器件批发；电子元器件制造；电子元器件零售；机械设备销售；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；软件开发；电子（气）物理设备及其他电子设备制造；人工智能行业应用系统集成服务；智能控制系统集成；工业互联网数据服务；商用密码产品生产；商用密码产品销售；环境监测专用仪器仪表制造；环境监测专用仪器仪表销售；安全技术防范系统设计施工服务','https://zhengxin-pub.cdn.bcebos.com/logopic/e946790ba446d2e5eae520ba9a3bb554_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('130','3740','2971','10900','江苏亨通光电股份有限公司','17856459089','xyy@gtsonic.cn','http://www.gtsonic.cn/','江苏省吴江区七都镇亨通大道88号','吴银隆','否','光纤光缆、电力电缆，特种通信线缆、光纤预制棒、光纤拉丝、电源材料及附件、光缆金具或铁附件、电子元器件、输配电及控制设备、光器件及传感、通信设备、光纤传感、水声、物联网器件、消防产品、海洋观测设备、海洋油气设备、环境监测设备、数据中心机房配套产品（含供配电设备、空调制冷设备、智能管理监控设备）的研发、制造','https://zhengxin-pub.cdn.bcebos.com/logopic/e946790ba446d2e5eae520ba9a3bb554_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200');


INSERT INTO enterprise_basic (-- 创建光伏基本信息表
		enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('3','691','56','1800','陕西光伏产业有限公司','021-57850066','info@sinyang.com.cn','www.sinyang.com.cn','陕西市松江区思贤路3600号','王溯','是','太阳能发电技术服务；风力发电技术服务；生物质能技术服务；光伏设备及元器件销售；工程管理服务；新能源原动设备销售；太阳能热发电产品销售；太阳能热利用产品销售；太阳能热利用装备销售；太阳能热发电装备销售；电线、电缆经营；资源再生利用技术研发；工程和技术研究和试验发展；电气机械设备销售；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；环境保护专用设备销售；智能输配电及控制设备销售；物联网应用服务。','https://zhengxin-pub.cdn.bcebos.com/logopic/e946790ba446d2e5eae520ba9a3bb554_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('8','321','28','900','联合光伏（深圳）有限公司','18756904326','info@wlcsp.com/','http://113.106.185.98/','深圳市南山区临海大道前海湾保税港区（园区）招商保税前海三号仓3501室','廖邦雄','否','节能、环保技术的研发及技术维护；经营进出口业务（法律、行政法规、国务院决定禁止的项目除外，限制的项目须取得许可后方可经营）；太阳能、风能电站的运营及管理（以上各项涉及法律、行政法规、国务院决定禁止的项目除外，限制的项目须取得许可后方可经营）；从事太阳能、风能相关设备及产品的销售。','https://zhengxin-pub.cdn.bcebos.com/logopic/e946790ba446d2e5eae520ba9a3bb554_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('2','200','60','600','甘肃金刚光伏股份有限公司','0516-87779435','zhlx@zhlxsemicon.com','http://www.gclsemi.cn/','徐州经济技术开发区鑫芯路1号甘肃省酒泉市肃州区经济技术开发区西园经5路1号创业大厦2楼2-12室','李清富','是','研制、开发、生产各类高科技特种玻璃及系统，生产加工玻璃制品及配套金属构件，光伏发电能源，太阳能光伏建筑一体化系统设计、电池及部件制造，内设研发中心，工程安装咨询及售后服务。','https://zhengxin-pub.cdn.bcebos.com/logopic/e946790ba446d2e5eae520ba9a3bb554_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('31','540','38','1600','环晟光伏（江苏）有限公司','13722993810','cetcsemi@163.com','http://www.cetcsemi.com.cn','宜兴经济技术开发区文庄路20号','铁斌','是','研发、生产太阳能电池、太阳能电池片、电池组件、光伏设备及配件，并提供太阳能技术咨询服务；从事新能源发电成套设备（光伏发电）、太阳能电池、太阳能电池片、电池组件、光伏设备及配件的批发、佣金代理','https://zhengxin-pub.cdn.bcebos.com/logopic/e946790ba446d2e5eae520ba9a3bb554_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('12','200','30','500','陕西长岭光伏电气有限公司','12567890023','youyan@gritek.com','www.youyan123.com.cn','陕西省宝鸡市高新开发区188号（长岭软件院内）','王天','否','承接总公司工程建设业务；光伏设备及元器件制造；光伏设备及元器件销售；太阳能发电技术服务；电力电子元器件制造；电力电子元器件销售；电气设备修理；对外承包工程；园林绿化工程施工；土石方工程施工；变压器、整流器和电感器制造；电线、电缆经营；信息技术咨询服务；金属结构制造；货物进出口；电动汽车充电基础设施运营；工程管理服务；储能技术服务；智能输配电及控制设备销售；风力发电机组及零部件销售（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）','https://zhengxin-pub.cdn.bcebos.com/logopic/e946790ba446d2e5eae520ba9a3bb554_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('1','140','21','250','隆基绿能有限公司','14809783342','125674@smics.com','http://www.smics.com/','中国（上海）自由贸易试验区张江路48号','刘训锋','是','太阳能发电；新能源发电成套设备或关键设备制造：光伏发电设备制造；高技术绿色电池制造：太阳能电池制造；光伏设备及元器件研发、制造、销售、技术服务；','https://zhengxin-pub.cdn.bcebos.com/logopic/e946790ba446d2e5eae520ba9a3bb554_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200');

INSERT INTO enterprise_basic (-- 创建光伏基本信息表
		enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('10','311','27','1080','常州天马光伏电子有限公司','12567890023','youyan@gritek.com','www.youyan123.com.cn','常州市金坛区盐港中路69号','王天','否','硅太阳能电池组件的组装；太阳能户外灯具的销售；太阳能光伏系统的研究及相关配件的销售；家庭分布式电站的建设安装和维护；光伏电站的建设、维护、设计；企业管理咨询服务；光伏产品和设备的制造与销售；自营和代理各类商品及技术的进出口业务。（依法须经批准的项目，经相关部门批准后方可开展经营活动）','https://zhengxin-pub.cdn.bcebos.com/logopic/e946790ba446d2e5eae520ba9a3bb554_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('18','301','27','1030','江苏日托光伏科技股份有限公司','13722993810','cetcsemi@163.com','http://www.cetcsemi.com.cn','无锡市新吴区锡士路20号','铁斌','是','太阳能发电；新能源发电成套设备或关键设备制造：光伏发电设备制造；高技术绿色电池制造：太阳能电池制造；光伏设备及元器件研发、制造、销售、技术服务','https://zhengxin-pub.cdn.bcebos.com/logopic/e946790ba446d2e5eae520ba9a3bb554_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('11','310','25','1010','中节能太阳能股份有限公司','18909567809','oip@www.leadcoretech.com/','http://www.gginfo.com/','重庆市渝中区中山三路131号希尔顿商务中心19楼G','李伟','是','太阳能发电及电力储备；太阳能技术及相关配套产品研发、应用、转让及销售；太阳能应用技术咨询服务；太阳能发电项目开发、设计、组织建设、维护与经营管理；太阳能发电电子系统设备研发、制造、销售；储能技术设备和材料的研发、制造、销售；光伏农业、光伏林业、光伏牧业、光伏渔业项目开发、组织建设与经营管理；分布式光伏项目开发、组织建设及经营管理；能源智能化经营管理；货物及技术进出口业务；物业管理。','https://zhengxin-pub.cdn.bcebos.com/logopic/e946790ba446d2e5eae520ba9a3bb554_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('20','420','30','1100','沈阳北方太阳能有限公司','18909567809','info@sinyang.com.cn','www.cetcsemi.com','沈阳经济技术开发区浑河十八街18号','王天','是','太阳能设备和太阳能发电板加工、制造；太阳能电池板（ＢＩＰＶ）安装及技术服务（法律法规禁止及应经审批而未获批准的项目除外）；房屋租赁；仓储服务（不含危险化学品）；自营和代理各类商品和技术的进出口业务','https://zhengxin-pub.cdn.bcebos.com/logopic/e946790ba446d2e5eae520ba9a3bb554_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200');

INSERT INTO enterprise_basic (-- 创建光伏基本信息表
		enterprise_patent ,
	enterprise_output ,
	enterprise_performance ,
	enterprise_marketvalue ,
	enterprise_name ,
	enterprise_phone ,
	enterprise_email ,
	enterprise_website,
	enterprise_address ,
	enterprise_person ,
	enterprise_appear,
packaging_project  ,
image_url 
) VALUES
('38','290','30','500','鄜州太阳能贸易有限责任公司','1909876709','info@xcwk.com','http://www.bdhs.com/','陕西省延安市富县信合路果业局门面','苏振宇','是','太阳能组件，单晶硅片，多晶硅片的销售。
','https://zhengxin-pub.cdn.bcebos.com/logopic/e946790ba446d2e5eae520ba9a3bb554_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('20','210','20','900','晶澳太阳能有限公司','119309786','yy123@m.blt.com.cn/','http://m.blt.com.cn/','河北省宁晋县晶龙大街','
燕金元','否','生产、加工单晶硅棒、单晶硅片；机械零部件、铝型材、金属构件，生产、加工；生产太阳能电池、组件；研制、开发太阳能系列产品；销售太阳能电池、组件及相关产品与原材料；太阳能光伏并网发电、电量销售；太阳能光伏电站的开发、建设、运营、管理、维护；货物及技术进出口；从事太阳能电池领域的技术开发、技术转让
','https://zhengxin-pub.cdn.bcebos.com/logopic/e946790ba446d2e5eae520ba9a3bb554_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('17','290','20','500','无锡尚德太阳能电力有限公司','19087890978','2390@126.com','暂无','无锡市新吴区新华路9号、16号','盛玉洁','是','研发、生产、加工太阳能电池及发电装置；技术服务；并从事上述产品及太阳能电池和组件的原辅材料和零部件的批发；贸易经纪与代理（拍卖除外）；自营和代理各类商品和技术的进出口（国家限定公司经营或禁止进出口的商品和技术除外）；为太阳能发电产品系统提供设计、安装及维护服务；为太阳能发电产品及光伏组件用零部件提供检测服务','https://zhengxin-pub.cdn.bcebos.com/logopic/e946790ba446d2e5eae520ba9a3bb554_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200'),
('12','101','10','700','皇明太阳能股份有限公司','12378970989','info@guangzhoujianlang.com','http://www.guangzhoujianlang.com/','德州经济开发区太阳谷大道','
郑建辉','否','阳能热利用装备销售；太阳能热利用产品销售；非电力家用器具制造；非电力家用器具销售；光伏设备及元器件销售；光伏设备及元器件制造；环境保护专用设备销售；环境保护专用设备制造；家用电器制造；家用电器销售；家用电器研发；智能家庭消费设备制造；智能家庭消费设备销售；人工智能行业应用系统集成服务；制冷、空调设备销售','https://zhengxin-pub.cdn.bcebos.com/logopic/e946790ba446d2e5eae520ba9a3bb554_fullsize.jpg?x-bce-process=image/resize,m_lfit,w_200');


-- 创建企业配置表
CREATE TABLE core_configuration (
enterprise_id INT ( 4 ) AUTO_INCREMENT NOT NULL PRIMARY KEY,
configuration VARCHAR(255)
 );

INSERT INTO core_configuration(
configuration) VALUES
('山东有研实施的“集成电路用大尺寸硅材料规模化生产项目”主要生产8英寸硅片和12英寸硅片等国家关键战略材料，项目投产后将有利于解决我国长期以来高端半导体硅材料基本依赖进口的问题，保障我国集成电路产业健康持续发展。项目建成后，将可辐射北京、天津、无锡、石家庄等我国重要电子信息产业基地'),
('信息系统集成服务；集成电路设计；集成电路芯片设计及服务；集成电路芯片及产品销售；智能控制系统集成；电子元器件与机电组件设备销售；科技中介服务；信息技术'),
('智能控制系统集成；电子测量仪器制造；电子产品销售；电力电子元器件销售。'),
('公司与世界级设计服务、智能模块、标准单元库以及EDA工具提供商建立了合作伙伴关系，为客户提供广泛且高灵活度的设计支持。公司装备了大陆最先进的光掩膜生产线，技术能力跨越0.5微米到45纳米。测试服务则针对逻辑电路、存储器、混合信号电路等多种芯片.'),
('自动控制工程、计算机管理网络工程及可编程控制系统开发、生产、技术咨询、技术服务'),
('半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发'),
('集成电路芯片设计及服务；集成电路芯片及产品销售；智能控制系统集成；电子元器件与机电组件设备销售；科技中介服务'),
('电子产品、计算机软硬件、通信设备、集成电路专业领域内的技术开发、技术转让、技术咨询、技术服务、技术培训、技术承包、技术入股'),
('自动控制工程、计算机管理网络工程及可编程控制系统开发、生产、技术咨询、技术服务'),
('工业控制仪表、计算机办公自动化设备、信息卡设备、通讯设备的开发；货物与技术的进出口'),
('信息系统集成服务；集成电路设计；集成电路芯片设计及服务；集成电路芯片及产品销售；智能控制系统集成；电子元器件与机电组件设备销售；科技中介服务；信息技术'),
('智能控制系统集成；电子测量仪器制造；电子产品销售；电力电子元器件销售。'),
('公司与世界级设计服务、智能模块、标准单元库以及EDA工具提供商建立了合作伙伴关系，为客户提供广泛且高灵活度的设计支持。公司装备了大陆最先进的光掩膜生产线，技术能力跨越0.5微米到45纳米。测试服务则针对逻辑电路、存储器、混合信号电路等多种芯片.'),
('自动控制工程、计算机管理网络工程及可编程控制系统开发、生产、技术咨询、技术服务'),
('半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发'),
('解决我国长期以来高端半导体硅材料基本依赖进口的问题，保障我国集成电路产业健康持续发展。项目建成后，将可辐射北京、天津、无锡、石家庄等我国重要电子信息产业基地'),
('集成电路芯片设计及服务；集成电路芯片及产品销售；智能控制系统集成；电子元器件与机电组件设备销售；科技中介服务'),
('信息系统集成服务；集成电路设计；集成电路芯片设计及服务；集成电路芯片及产品销售；智能控制系统集成；电子元器件与机电组件设备销售；科技中介服务；信息技术'),
('自动控制工程、计算机管理网络工程及可编程控制系统开发、生产、技术咨询、技术服务'),
('集成电路芯片设计及服务；集成电路芯片及产品销售；智能控制系统集成；电子元器件与机电组件设备销售；科技中介服务'),
('有研实施的“集成电路用大尺寸硅材料规模化生产项目”主要生产8英寸硅片和12英寸硅片等国家关键战略材料'),
('信息系统集成服务；集成电路设计；集成电路芯片设计及服务；集成电路芯片及产品销售；智能控制系统集成；电子元器件与机电组件设备销售；科技中介服务；信息技术'),
('智能控制系统集成；电子测量仪器制造；电子产品销售；电力电子元器件销售。'),
('公司与世界级设计服务、智能模块、标准单元库以及EDA工具提供商建立了合作伙伴关系，为客户提供广泛且高灵活度的设计支持。公司装备了大陆最先进的光掩膜生产线，技术能力跨越0.5微米到45纳米。测试服务则针对逻辑电路、存储器、混合信号电路等多种芯片.'),
('自动控制工程、计算机管理网络工程及可编程控制系统开发、生产、技术咨询、技术服务'),
('半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发'),
('集成电路芯片设计及服务；集成电路芯片及产品销售；智能控制系统集成；电子元器件与机电组件设备销售；科技中介服务'),
('电子产品、计算机软硬件、通信设备、集成电路专业领域内的技术开发、技术转让、技术咨询、技术服务、技术培训、技术承包、技术入股'),
('自动控制工程、计算机管理网络工程及可编程控制系统开发、生产、技术咨询、技术服务'),
('工业控制仪表、计算机办公自动化设备、信息卡设备、通讯设备的开发；货物与技术的进出口'),
('信息系统集成服务；集成电路设计；集成电路芯片设计及服务；集成电路芯片及产品销售；智能控制系统集成；电子元器件与机电组件设备销售；科技中介服务；信息技术'),
('智能控制系统集成；电子测量仪器制造；电子产品销售；电力电子元器件销售。'),
('公司与世界级设计服务、智能模块、标准单元库以及EDA工具提供商建立了合作伙伴关系，为客户提供广泛且高灵活度的设计支持。公司装备了大陆最先进的光掩膜生产线，技术能力跨越0.5微米到45纳米。测试服务则针对逻辑电路、存储器、混合信号电路等多种芯片.'),
('自动控制工程、计算机管理网络工程及可编程控制系统开发、生产、技术咨询、技术服务'),
('半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发'),
('解决我国长期以来高端半导体硅材料基本依赖进口的问题，保障我国集成电路产业健康持续发展。项目建成后，将可辐射北京、天津、无锡、石家庄等我国重要电子信息产业基地'),
('集成电路芯片设计及服务；集成电路芯片及产品销售；智能控制系统集成；电子元器件与机电组件设备销售；科技中介服务'),
('信息系统集成服务；集成电路设计；集成电路芯片设计及服务；集成电路芯片及产品销售；智能控制系统集成；电子元器件与机电组件设备销售；科技中介服务；信息技术'),
('自动控制工程、计算机管理网络工程及可编程控制系统开发、生产、技术咨询、技术服务'),
('集成电路芯片设计及服务；集成电路芯片及产品销售；智能控制系统集成；电子元器件与机电组件设备销售；科技中介服务'),
('公司与世界级设计服务、智能模块、标准单元库以及EDA工具提供商建立了合作伙伴关系，为客户提供广泛且高灵活度的设计支持。公司装备了大陆最先进的光掩膜生产线，技术能力跨越0.5微米到45纳米。测试服务则针对逻辑电路、存储器、混合信号电路等多种芯片.'),
('自动控制工程、计算机管理网络工程及可编程控制系统开发、生产、技术咨询、技术服务'),
('半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发'),
('解决我国长期以来高端半导体硅材料基本依赖进口的问题，保障我国集成电路产业健康持续发展。项目建成后，将可辐射北京、天津、无锡、石家庄等我国重要电子信息产业基地'),
('集成电路芯片设计及服务；集成电路芯片及产品销售；智能控制系统集成；电子元器件与机电组件设备销售；科技中介服务'),
('信息系统集成服务；集成电路设计；集成电路芯片设计及服务；集成电路芯片及产品销售；智能控制系统集成；电子元器件与机电组件设备销售；科技中介服务；信息技术'),
('自动控制工程、计算机管理网络工程及可编程控制系统开发、生产、技术咨询、技术服务'),
('集成电路芯片设计及服务；集成电路芯片及产品销售；智能控制系统集成；电子元器件与机电组件设备销售；科技中介服务'),
('有研实施的“集成电路用大尺寸硅材料规模化生产项目”主要生产8英寸硅片和12英寸硅片等国家关键战略材料'),
('信息系统集成服务；集成电路设计；集成电路芯片设计及服务；集成电路芯片及产品销售；智能控制系统集成；电子元器件与机电组件设备销售；科技中介服务；信息技术'),
('智能控制系统集成；电子测量仪器制造；电子产品销售；电力电子元器件销售。'),
('公司与世界级设计服务、智能模块、标准单元库以及EDA工具提供商建立了合作伙伴关系，为客户提供广泛且高灵活度的设计支持。公司装备了大陆最先进的光掩膜生产线，技术能力跨越0.5微米到45纳米。测试服务则针对逻辑电路、存储器、混合信号电路等多种芯片.');

INSERT INTO core_configuration(
configuration) VALUES
('片剂（含抗肿瘤药）、口服溶液剂、混悬剂、无菌原料药（抗肿瘤药）、原料药（含抗肿瘤药）、精神药品、软胶囊剂（含抗肿瘤药）、冻干粉针剂（含抗肿瘤药）、粉针剂（抗肿瘤药、头孢菌素类）、吸入粉雾剂、口服混悬剂、口服乳剂、大容量注射剂（含多层共挤输液袋、含抗肿瘤药）、小容量注射剂（含抗肿瘤药、含非最终灭菌）、生物工程制品（聚乙二醇重组人粒细胞刺激因子注射液）、硬胶囊剂（含抗肿瘤药）、颗粒剂（抗肿瘤药）、粉雾剂、膜剂、凝胶剂、乳膏剂的制造'),
('医学研究和试验发展（除人体干细胞、基因诊断与治疗技术开发和应用）'),
('公司的主要业务涉及药品的研发、生产和销售。公司具有行业领先的制药全面集成平台,已前瞻性地广泛布局多个治疗领域,并向纵深发展。公司在肿瘤领域有丰富的研发管线,覆盖激酶抑制剂、抗体偶联药物(ADC)、肿瘤免疫、激素受体调控、DNA修复及表观遗传、支持治疗等广泛研究领域,针对多靶点,深耕组合序贯疗法,力求高应答、长疗效。'),
('先进的技术平台建设 公司建立了国家级企业技术中心和博士后科研工作站、国家分子靶向药物工程研究中心、“国家重大新药创制”专项孵化基地,通过持续的研发投入,在保障新药发现和临床开发项目'),
('药品生产；质量优势 公司坚持与时俱进,顺应时代潮流,树立信用是支撑经济发展的战略资源、市场经济的本质是信用经济的观念,切实促进药品生产质量管理的规范化、科学化,通过为社会提供优质的药品,树立良好的社会信用'),
('中药饮片（含中药直接服用饮片、中药配方颗粒饮片、中药破壁饮片、中药粉末饮片、中药破细胞饮片、中药破膜饮片，净制、切制、炒制、炙制、煅制、制炭、蒸制、煮制、炖制、煨制、燀制、制霜、水飞、发芽、发酵）的研究'),
('注射用紫杉醇获得药品注册批件 2018年9月6日公告,公司近日收到国家药监局就公司注射用紫杉醇药品核准签发的《药品注册批件》。注射用紫杉醇(白蛋白结合型)是一种抗微管药物,用于治疗联合化疗失败的转移性乳腺癌或辅助化疗后6个月内复发的乳腺癌。'),
('医护人员防护用品批发;医护人员防护用品零售;日用家电零售;日用杂品销售;厨具卫具及日用杂品零售;第二类医疗器械生产;卫生用品和一次性使用医疗用品生产'),
('罂粟乙碘油注射液获得临床试验通知书 2019年3月21日公告,公司药品罂粟乙碘油注射液获得国家药品监督管理局核准签发的《临床试验通知书》'),
('历经多年沉淀,公司拥有一支专业精干的市场销售团队,队伍久经锻炼、执行力强、灵活应变,销售网络遍布全国30多个省(自治区、直辖市),与各类医院、零售药房、商业公司建立了稳固、长期的合作关系,通过合规发展、提质增效、整合资源,建立起高效协调与专业互补的全新组织架构模式,以适应不断变化的竞争环境。'),
('引进美国Mycovia公司产品 2019年6月17日公告,公司与美国Mycovia达成协议,引进美国Mycovia公司用于治疗和预防多种真菌感染,包括复发性外阴阴道念珠菌病、侵袭性真菌感染和甲真菌病等疾病的专利先导化合物VT-1161'),
('公司的主要业务涉及药品的研发、生产和销售。公司具有行业领先的制药全面集成平台,已前瞻性地广泛布局多个治疗领域,并向纵深发展。公司在肿瘤领域有丰富的研发管线,覆盖激酶抑制剂、抗体偶联药物(ADC)、肿瘤免疫、激素受体调控、DNA修复及表观遗传、支持治疗等广泛研究领域,针对多靶点,深耕组合序贯疗法,力求高应答、长疗效。'),
('先进的技术平台建设 公司建立了国家级企业技术中心和博士后科研工作站、国家分子靶向药物工程研究中心、“国家重大新药创制”专项孵化基地,通过持续的研发投入,在保障新药发现和临床开发项目'),
('药品生产；质量优势 公司坚持与时俱进,顺应时代潮流,树立信用是支撑经济发展的战略资源、市场经济的本质是信用经济的观念,切实促进药品生产质量管理的规范化、科学化,通过为社会提供优质的药品,树立良好的社会信用'),
('中药饮片（含中药直接服用饮片、中药配方颗粒饮片、中药破壁饮片、中药粉末饮片、中药破细胞饮片、中药破膜饮片，净制、切制、炒制、炙制、煅制、制炭、蒸制、煮制、炖制、煨制、燀制、制霜、水飞、发芽、发酵）的研究'),
(' 获注射用替莫唑胺药品注册批件 2019年1月3日公告,公司近日收到国家药监局核准签发的关于注射用替莫唑胺《药品注册批件》。替莫唑胺是一种咪唑并四嗪类具有抗肿瘤活性的烷化剂。截至目前,该产品项目已投入研发费用约为679万元人民币。'),
('在保持现有抗肿瘤药和手术用药的基础上,公司进一步拓宽销售领域,重点围绕心血管、代谢疾病、疼痛管理等领域打造新的增长点,在激烈的市场竞争中,充分展示各类产品的差异化优势,不断提升专家和患者对公司产品的认可,塑造了恒瑞独特的品牌形象,为后续创新药的发展打下了坚实的基础。'),
('中药饮片（含中药直接服用饮片、中药配方颗粒饮片、中药破壁饮片、中药粉末饮片、中药破细胞饮片、中药破膜饮片，净制、切制、炒制、炙制、煅制、制炭、蒸制、煮制、炖制、煨制、燀制、制霜、水飞、发芽、发酵）的研究'),
('注射用紫杉醇获得药品注册批件 2018年9月6日公告,公司近日收到国家药监局就公司注射用紫杉醇药品核准签发的《药品注册批件》。注射用紫杉醇(白蛋白结合型)是一种抗微管药物,用于治疗联合化疗失败的转移性乳腺癌或辅助化疗后6个月内复发的乳腺癌。'),
('医护人员防护用品批发;医护人员防护用品零售;日用家电零售;日用杂品销售;厨具卫具及日用杂品零售;第二类医疗器械生产;卫生用品和一次性使用医疗用品生产'),
('罂粟乙碘油注射液获得临床试验通知书 2019年3月21日公告,公司药品罂粟乙碘油注射液获得国家药品监督管理局核准签发的《临床试验通知书》'),
('历经多年沉淀,公司拥有一支专业精干的市场销售团队,队伍久经锻炼、执行力强、灵活应变,销售网络遍布全国30多个省(自治区、直辖市),与各类医院、零售药房、商业公司建立了稳固、长期的合作关系,通过合规发展、提质增效、整合资源,建立起高效协调与专业互补的全新组织架构模式,以适应不断变化的竞争环境。'),
('引进美国Mycovia公司产品 2019年6月17日公告,公司与美国Mycovia达成协议,引进美国Mycovia公司用于治疗和预防多种真菌感染,包括复发性外阴阴道念珠菌病、侵袭性真菌感染和甲真菌病等疾病的专利先导化合物VT-1161'),
('公司的主要业务涉及药品的研发、生产和销售。公司具有行业领先的制药全面集成平台,已前瞻性地广泛布局多个治疗领域,并向纵深发展。公司在肿瘤领域有丰富的研发管线,覆盖激酶抑制剂、抗体偶联药物(ADC)、肿瘤免疫、激素受体调控、DNA修复及表观遗传、支持治疗等广泛研究领域,针对多靶点,深耕组合序贯疗法,力求高应答、长疗效。'),
('药品的研发、生产和销售 公司的主要业务涉及药品的研发、生产和销售。公司具有行业领先的制药全面集成平台,已前瞻性地广泛布局多个治疗领域,并向纵深发展。'),
('在保持现有抗肿瘤药和手术用药的基础上,公司进一步拓宽销售领域,重点围绕心血管、代谢疾病、疼痛管理等领域打造新的增长点,在激烈的市场竞争中,充分展示各类产品的差异化优势,不断提升专家和患者对公司产品的认可,塑造了恒瑞独特的品牌形象,为后续创新药的发展打下了坚实的基础。'),
('药品生产；质量优势 公司坚持与时俱进,顺应时代潮流,树立信用是支撑经济发展的战略资源、市场经济的本质是信用经济的观念,切实促进药品生产质量管理的规范化、科学化,通过为社会提供优质的药品,树立良好的社会信用'),
('先进的技术平台建设 公司建立了国家级企业技术中心和博士后科研工作站、国家分子靶向药物工程研究中心、“国家重大新药创制”专项孵化基地,通过持续的研发投入,在保障新药发现和临床开发项目'),
('医护人员防护用品批发;医护人员防护用品零售;日用家电零售;日用杂品销售;厨具卫具及日用杂品零售;第二类医疗器械生产;卫生用品和一次性使用医疗用品生产'),
('历经多年沉淀,公司拥有一支专业精干的市场销售团队,队伍久经锻炼、执行力强、灵活应变,销售网络遍布全国30多个省(自治区、直辖市),与各类医院、零售药房、商业公司建立了稳固、长期的合作关系,通过合规发展、提质增效、整合资源,建立起高效协调与专业互补的全新组织架构模式,以适应不断变化的竞争环境。');

INSERT INTO core_configuration(
configuration) VALUES
('药品生产；质量优势 公司坚持与时俱进,顺应时代潮流,树立信用是支撑经济发展的战略资源、市场经济的本质是信用经济的观念,切实促进药品生产质量管理的规范化、科学化,通过为社会提供优质的药品,树立良好的社会信用'),
('中药饮片（含中药直接服用饮片、中药配方颗粒饮片、中药破壁饮片、中药粉末饮片、中药破细胞饮片、中药破膜饮片，净制、切制、炒制、炙制、煅制、制炭、蒸制、煮制、炖制、煨制、燀制、制霜、水飞、发芽、发酵）的研究'),
('注射用紫杉醇获得药品注册批件 2018年9月6日公告,公司近日收到国家药监局就公司注射用紫杉醇药品核准签发的《药品注册批件》。注射用紫杉醇(白蛋白结合型)是一种抗微管药物,用于治疗联合化疗失败的转移性乳腺癌或辅助化疗后6个月内复发的乳腺癌。'),
('医护人员防护用品批发;医护人员防护用品零售;日用家电零售;日用杂品销售;厨具卫具及日用杂品零售;第二类医疗器械生产;卫生用品和一次性使用医疗用品生产'),
('罂粟乙碘油注射液获得临床试验通知书 2019年3月21日公告,公司药品罂粟乙碘油注射液获得国家药品监督管理局核准签发的《临床试验通知书》'),
('历经多年沉淀,公司拥有一支专业精干的市场销售团队,队伍久经锻炼、执行力强、灵活应变,销售网络遍布全国30多个省(自治区、直辖市),与各类医院、零售药房、商业公司建立了稳固、长期的合作关系,通过合规发展、提质增效、整合资源,建立起高效协调与专业互补的全新组织架构模式,以适应不断变化的竞争环境。'),
('引进美国Mycovia公司产品 2019年6月17日公告,公司与美国Mycovia达成协议,引进美国Mycovia公司用于治疗和预防多种真菌感染,包括复发性外阴阴道念珠菌病、侵袭性真菌感染和甲真菌病等疾病的专利先导化合物VT-1161'),
('公司的主要业务涉及药品的研发、生产和销售。公司具有行业领先的制药全面集成平台,已前瞻性地广泛布局多个治疗领域,并向纵深发展。公司在肿瘤领域有丰富的研发管线,覆盖激酶抑制剂、抗体偶联药物(ADC)、肿瘤免疫、激素受体调控、DNA修复及表观遗传、支持治疗等广泛研究领域,针对多靶点,深耕组合序贯疗法,力求高应答、长疗效。'),
('先进的技术平台建设 公司建立了国家级企业技术中心和博士后科研工作站、国家分子靶向药物工程研究中心、“国家重大新药创制”专项孵化基地,通过持续的研发投入,在保障新药发现和临床开发项目'),
('药品生产；质量优势 公司坚持与时俱进,顺应时代潮流,树立信用是支撑经济发展的战略资源、市场经济的本质是信用经济的观念,切实促进药品生产质量管理的规范化、科学化,通过为社会提供优质的药品,树立良好的社会信用'),
('片剂（含抗肿瘤药）、口服溶液剂、混悬剂、无菌原料药（抗肿瘤药）、原料药（含抗肿瘤药）、精神药品、软胶囊剂（含抗肿瘤药）、冻干粉针剂（含抗肿瘤药）、粉针剂（抗肿瘤药、头孢菌素类）、吸入粉雾剂、口服混悬剂、口服乳剂、大容量注射剂（含多层共挤输液袋、含抗肿瘤药）、小容量注射剂（含抗肿瘤药、含非最终灭菌）、生物工程制品（聚乙二醇重组人粒细胞刺激因子注射液）、硬胶囊剂（含抗肿瘤药）、颗粒剂（抗肿瘤药）、粉雾剂、膜剂、凝胶剂、乳膏剂的制造'),
('医学研究和试验发展（除人体干细胞、基因诊断与治疗技术开发和应用）'),
('公司的主要业务涉及药品的研发、生产和销售。公司具有行业领先的制药全面集成平台,已前瞻性地广泛布局多个治疗领域,并向纵深发展。公司在肿瘤领域有丰富的研发管线,覆盖激酶抑制剂、抗体偶联药物(ADC)、肿瘤免疫、激素受体调控、DNA修复及表观遗传、支持治疗等广泛研究领域,针对多靶点,深耕组合序贯疗法,力求高应答、长疗效。'),
('先进的技术平台建设 公司建立了国家级企业技术中心和博士后科研工作站、国家分子靶向药物工程研究中心、“国家重大新药创制”专项孵化基地,通过持续的研发投入,在保障新药发现和临床开发项目'),
('药品生产；质量优势 公司坚持与时俱进,顺应时代潮流,树立信用是支撑经济发展的战略资源、市场经济的本质是信用经济的观念,切实促进药品生产质量管理的规范化、科学化,通过为社会提供优质的药品,树立良好的社会信用'),
('中药饮片（含中药直接服用饮片、中药配方颗粒饮片、中药破壁饮片、中药粉末饮片、中药破细胞饮片、中药破膜饮片，净制、切制、炒制、炙制、煅制、制炭、蒸制、煮制、炖制、煨制、燀制、制霜、水飞、发芽、发酵）的研究'),
('注射用紫杉醇获得药品注册批件 2018年9月6日公告,公司近日收到国家药监局就公司注射用紫杉醇药品核准签发的《药品注册批件》。注射用紫杉醇(白蛋白结合型)是一种抗微管药物,用于治疗联合化疗失败的转移性乳腺癌或辅助化疗后6个月内复发的乳腺癌。'),
('医护人员防护用品批发;医护人员防护用品零售;日用家电零售;日用杂品销售;厨具卫具及日用杂品零售;第二类医疗器械生产;卫生用品和一次性使用医疗用品生产'),
('罂粟乙碘油注射液获得临床试验通知书 2019年3月21日公告,公司药品罂粟乙碘油注射液获得国家药品监督管理局核准签发的《临床试验通知书》'),
('医护人员防护用品批发;医护人员防护用品零售;日用家电零售;日用杂品销售;厨具卫具及日用杂品零售;第二类医疗器械生产;卫生用品和一次性使用医疗用品生产');
INSERT INTO core_configuration(
configuration) VALUES
('光伏设备及元器件制造；光伏设备及元器件销售；太阳能发电技术服务；电力电子元器件制造；电力电子元器件销售；电气设备修理；对外承包工程；园林绿化工程施工；土石方工程施工；变压器、整流器和电感器制造；电线、电缆经营；信息技术咨询服务；金属结构制造'),
( '新能源发电设备、分布式电源,及其配套产品的研制、生产、销售、服务、系统集成及技术转让;新能源发电工程、制氢系统及新能源汽车充换电设施的设计、开发、投资、建设和经营;电力电子设备、电气传动及控制设备、不间断电源、储能电源、制氢设备'),
('光伏逆变器、风能变流器等 公司专注于太阳能、风能、储能等新能源电源设备的研发、生产、销售和服务,是国家重点高新技术企业。主要产品有光伏逆变器、风能变流器、储能系统、电动车电机控制器,并致力于提供全球一流的光伏电站解决方案。'),
('所属板块 光伏设备 安徽板块 百元股 宁组合 茅指数 富时罗素 深证100R 创业板综 MSCI中国 深股通 创业成份 融资融券 预盈预增 深成500 基金重仓 HS300_ 储能 氢能源 新能源车 2025规划 充电桩 阿里概念 风能 太阳能 云计算'),
('研发创新实力 自1997年成立以来,公司始终专注于新能源发电领域,坚持以市场需求为导向、以技术创新作为企业发展的动力源,培育了一支研发经验丰富、自主创新能力较强的专业研发队伍,研发人员占比35%+,先后承担了20余项国家重大科技计划项目'),
('研发创新实力 自1997年成立以来,公司始终专注于新能源发电领域,坚持以市场需求为导向、以技术创新作为企业发展的动力源,培育了一支研发经验丰富、自主创新能力较强的专业研发队伍,研发人员占比35%+,先后承担了20余项国家重大科技计划项目'),
('公司先后荣获“国家重点新产品”、“中国驰名商标”、中国新能源企业30强、全球新能源企业100强、国家级“守合同重信用”企业、亚洲最佳企业雇主等荣誉,是国家级博士后科研工作站设站企业'),
('公司产品先后通过UL、TüV、CE、Enel-GUIDA、AS4777、CEC、CSA、VDE等多项国际权威认证与测试。'),
('公司采用先进的IPD产品集成开发管理流程,根据客户需求分析、技术发展方向分析和竞争策略分析,引导公司进行技术储备和产品开发,而且新产品从概念、计划、开发、验证、试制以至最后的量产,每个步骤都设定了阶段性的质量指标,以确保研制推出的产品具备优异的品质。'),
('已批量销往德国、意大利、澳大利亚、美国、日本、印度等60多个国家,截至2019年底,公司在全球市场已累计实现逆变设备装机超100GW。'),
('公司海外有印度生产基地,并已在全球建设了20多个分公司,50多个售后服务网点,产品销往60多个国家,公司将持续深耕全球市场,有序推进逆变器、储能、电站、浮体业务全球化布局,重点提升全球营销、服务、融资等关键能力建设,强化全球化支撑能力体系,提升全球影响力。'),
('公司积极推动行业内相关标准的制定和优化,已先后组织起草了多项中国国家标准。公司采用先进的IPD产品集成开发管理流程,根据客户需求分析、技术发展方向分析和竞争策略分析,引导公司进行技术储备和产品开发'),
('公司是国家级博士后科研工作站设站企业、国家高技术产业化示范基地、国家认定企业技术中心、国家级工业设计中心、《福布斯》“中国最具发展潜力企业”等,综合实力位居全球新能源发电行业第一方阵。'),
('截至2019年末,公司累计获得专利权1232项,其中发明477件、实用新型655件、外观设计100件,并且依托领先的技术储备,公司积极推动行业内相关标准的制定和优化,已先后组织起草了多项中国国家标准。'),
('硅太阳能电池组件的组装；太阳能户外灯具的销售；太阳能光伏系统的研究及相关配件的销售；家庭分布式电站的建设安装和维护'),
('太阳能发电及电力储备；太阳能技术及相关配套产品研发、应用、转让及销售；太阳能应用技术咨询服务；太阳能发电项目开发、设计、组织建设、维护与经营管理；太阳能发电电子系统设备研发、制造、销售'),
('公司产品先后通过UL、TüV、CE、Enel-GUIDA、AS4777、CEC、CSA、VDE等多项国际权威认证与测试。'),
('多晶硅光伏电池、单晶硅光伏电池、晶体硅光伏组件研究'),
('电子元器件批发；电子元器件制造；电子元器件零售；机械设备销售；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广'),
('公司积极推动行业内相关标准的制定和优化,已先后组织起草了多项中国国家标准。公司采用先进的IPD产品集成开发管理流程,根据客户需求分析、技术发展方向分析和竞争策略分析,引导公司进行技术储备和产品开发'),
('照明器材、民用电器、塑料制品、电子配件、灯具、LED产品、晶体硅太能能硅锭、硅棒、硅片、电池片、电池组件的生产、销售；能源科技的技术咨询、技术开发、技术转让、技术服务；货物进出口、技术进出口'),
('研制、开发、生产各类高科技特种玻璃及系统，生产加工玻璃制品及配套金属构件，光伏发电能源，太阳能光伏建筑一体化系统设计、电池及部件制造，内设研发中心，工程安装咨询及售后服务'),
('公司将持续深耕全球市场,有序推进逆变器、储能、电站、浮体业务全球化布局,重点提升全球营销、服务、融资等关键能力建设,强化全球化支撑能力体系,提升全球影响力'),
('承接总公司工程建设业务；光伏设备及元器件制造；光伏设备及元器件销售；太阳能发电技术服务；电力电子元器件制造；电力电子元器件销售；电气设备修理；对外承包工程；园林绿化工程施工；土石方工程施工'),
('太阳能发电及电力储备；太阳能技术及相关配套产品研发、应用、转让及销售；太阳能应用技术咨询服务；太阳能发电项目开发、设计、组织建设、维护与经营管理'),
('太阳能设备和太阳能发电板加工、制造；太阳能电池板（ＢＩＰＶ）安装及技术服务（'),
('光伏设备及元器件制造；环境保护专用设备销售；环境保护专用设备制造；家用电器制造'),
('公司采用先进的IPD产品集成开发管理流程,根据客户需求分析、技术发展方向分析和竞争策略分析,引导公司进行技术储备和产品开发'),
('光伏逆变器、风能变流器等 公司专注于太阳能、风能、储能等新能源电源设备的研发、生产、销售和服务,是国家重点高新技术企业。主要产品有光伏逆变器、风能变流器、储能系统、电动车电机控制器,并致力于提供全球一流的光伏电站解决方案。'),
('电线、电缆经营；资源再生利用技术研发；工程和技术研究和试验发展；电气机械设备销售；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广'),
('光纤光缆、电力电缆，特种通信线缆、光纤预制棒、光纤拉丝、电源材料及附件、光缆金具或铁附件、电子元器件、输配电及控制设备、光器件及传感、通信设备、光纤传感、水声、物联网器件、消防产品、海洋观测设备、海洋油气设备、环境监测设备、数据中心机房配套产品'),
('晶硅光伏电池、单晶硅光伏电池、晶体硅光伏组件研究'),
('太阳能发电；新能源发电成套设备或关键设备制造：光伏发电设备制造；高技术绿色电池制造');


-- 创建企业基本信息表
CREATE TABLE enterprise_businessinformation ( 
enterprise_id INT ( 4 ) AUTO_INCREMENT NOT NULL PRIMARY KEY,
legal_representative VARCHAR(255) NOT NULL,
business_registration_number INT(4) NOT NULL,
company_type VARCHAR(255) NOT NULL,
registration_status VARCHAR(255) NOT NULL,
establishment_date DATE NOT NULL,
registered_capital  INT(4) NOT NULL,
english_name VARCHAR(255) NOT NULL ,
registered_address VARCHAR(255) NOT NULL,
actual_paid_in_capital  INT(4) NOT NULL,
organization_code INT(4) NOT NULL,
business_scope VARCHAR(255) NOT NULL 
);

INSERT INTO  enterprise_businessinformation  ( 
enterprise_id ,
legal_representative ,
business_registration_number ,
company_type ,
registration_status ,
establishment_date ,
registered_capital  ,
english_name  ,
registered_address ,
actual_paid_in_capital  ,
organization_code ,
business_scope
) VALUES
(1,'陈昕','320008','大型企业','存续','2001/11/10','5000','XINYANGCOMPAIN','上海市松江区思贤路','3400','6201243','制造加工与电子科技、信息科技、半导体材料'),
(2,'董小翠','4225108','大型企业','存续','2004/10/08','6000','JIEXINGCOMPAIN','徐州经济技术开发区','4400','3014108','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售'),
(3,'周文娟','7679108','大型企业','存续','2008/09/08','5400','ZHANGHUANCOMPAIN','徐州经济技术开发区','3400','3294108','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售'),
(4,'李伟','32067988','大型企业','存续','2008/09/08','5400','CDHNB','徐州经济技术开发区','3400','320009787','半导体工业及航空工业用特种陶瓷、石英与金属材料制品'),
(5,'王明','32056708','大型企业','存续','2001/12/16','7400','YOUYANBAN','山东省德州市天衢新区','6400','34108','半导体材料及其他新材料的研发、生产、销售、贸易，及相关技术开发、转让和咨询服务。'),
(6,'刘训锋','798108','大型企业','存续','2001/12/16','8670','ZHONGXINGUOJI','山东省德州市天衢新区','7400','3267108','向全球客户提供0.35微米到45/40纳米芯片代工与技术服务。');

INSERT INTO  enterprise_businessinformation  ( 
enterprise_id ,
legal_representative ,
business_registration_number ,
company_type ,
registration_status ,
establishment_date ,
registered_capital  ,
english_name  ,
registered_address ,
actual_paid_in_capital  ,
organization_code ,
business_scope
) VALUES
(7,'陈昕','320008','大型企业','存续','2001/11/10','5000','XINYANGCOMPAIN','上海市松江区思贤路','3400','6201243','制造加工与电子科技、信息科技、半导体材料'),
(8,'董小翠','4225108','大型企业','存续','2004/10/08','6000','JIEXINGCOMPAIN','徐州经济技术开发区','4400','3014108','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售'),
(9,'周文娟','7679108','大型企业','存续','2008/09/08','5400','ZHANGHUANCOMPAIN','徐州经济技术开发区','3400','3294108','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售'),
(10,'李伟','32067988','大型企业','存续','2008/09/08','5400','CDHNB','徐州经济技术开发区','3400','320009787','半导体工业及航空工业用特种陶瓷、石英与金属材料制品'),
(11,'王明','32056708','大型企业','存续','2001/12/16','7400','YOUYANBAN','山东省德州市天衢新区','6400','34108','半导体材料及其他新材料的研发、生产、销售、贸易，及相关技术开发、转让和咨询服务。'),
(12,'刘训锋','798108','大型企业','存续','2001/12/16','8670','ZHONGXINGUOJI','山东省德州市天衢新区','7400','3267108','向全球客户提供0.35微米到45/40纳米芯片代工与技术服务。');

INSERT INTO  enterprise_businessinformation  ( 
enterprise_id ,
legal_representative ,
business_registration_number ,
company_type ,
registration_status ,
establishment_date ,
registered_capital  ,
english_name  ,
registered_address ,
actual_paid_in_capital  ,
organization_code ,
business_scope
) VALUES
(13,'陈运','450008','大型企业','存续','2003/11/10','6000','XINYANGCOMPAIN','上海市松江区思贤路','3400','6211253','制造加工与电子科技、信息科技、半导体材料'),
(14,'董小翠','4225108','大型企业','存续','2004/10/08','6000','JIEXINGCOMPAIN','徐州经济技术开发区','4400','3014108','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售'),
(15,'周文娟','7679108','大型企业','存续','2008/09/08','5400','ZHANGHUANCOMPAIN','徐州经济技术开发区','3400','3294108','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售'),
(16,'李伟','32067988','大型企业','存续','2008/09/08','5400','CDHNB','徐州经济技术开发区','3400','320009787','半导体工业及航空工业用特种陶瓷、石英与金属材料制品'),
(17,'王明','32056708','大型企业','存续','2001/12/16','7400','YOUYANBAN','山东省德州市天衢新区','6400','34108','半导体材料及其他新材料的研发、生产、销售、贸易，及相关技术开发、转让和咨询服务。'),
(18,'刘训锋','798108','大型企业','存续','2001/12/16','8670','ZHONGXINGUOJI','山东省德州市天衢新区','7400','3267108','向全球客户提供0.35微米到45/40纳米芯片代工与技术服务。');

INSERT INTO  enterprise_businessinformation  ( 
enterprise_id ,
legal_representative ,
business_registration_number ,
company_type ,
registration_status ,
establishment_date ,
registered_capital  ,
english_name  ,
registered_address ,
actual_paid_in_capital  ,
organization_code ,
business_scope
) VALUES
(19,'陈昕','320008','大型企业','存续','2001/11/10','5000','XINYANGCOMPAIN','上海市松江区思贤路','3400','6201243','制造加工与电子科技、信息科技、半导体材料'),
(20,'董小翠','4225108','大型企业','存续','2004/10/08','6000','JIEXINGCOMPAIN','徐州经济技术开发区','4400','3014108','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售'),
(21,'周文娟','7679108','大型企业','存续','2008/09/08','5400','ZHANGHUANCOMPAIN','徐州经济技术开发区','3400','3294108','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售'),
(22,'李伟','32067988','大型企业','存续','2008/09/08','5400','CDHNB','徐州经济技术开发区','3400','320009787','半导体工业及航空工业用特种陶瓷、石英与金属材料制品'),
(23,'王明','32056708','大型企业','存续','2001/12/16','7400','YOUYANBAN','山东省德州市天衢新区','6400','34108','半导体材料及其他新材料的研发、生产、销售、贸易，及相关技术开发、转让和咨询服务。'),
(24,'刘训锋','798108','大型企业','存续','2001/12/16','8670','ZHONGXINGUOJI','山东省德州市天衢新区','7400','3267108','向全球客户提供0.35微米到45/40纳米芯片代工与技术服务。');

INSERT INTO  enterprise_businessinformation  ( 
enterprise_id ,
legal_representative ,
business_registration_number ,
company_type ,
registration_status ,
establishment_date ,
registered_capital  ,
english_name  ,
registered_address ,
actual_paid_in_capital  ,
organization_code ,
business_scope
) VALUES
(25,'陈运','450008','大型企业','存续','2003/11/10','6000','XINYANGCOMPAIN','上海市松江区思贤路','3400','6211253','制造加工与电子科技、信息科技、半导体材料'),
(26,'董小翠','4225108','大型企业','存续','2004/10/08','6000','JIEXINGCOMPAIN','徐州经济技术开发区','4400','3014108','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售'),
(27,'周文娟','7679108','大型企业','存续','2008/09/08','5400','ZHANGHUANCOMPAIN','徐州经济技术开发区','3400','3294108','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售'),
(28,'李伟','32067988','大型企业','存续','2008/09/08','5400','CDHNB','徐州经济技术开发区','3400','320009787','半导体工业及航空工业用特种陶瓷、石英与金属材料制品'),
(29,'王明','32056708','大型企业','存续','2001/12/16','7400','YOUYANBAN','山东省德州市天衢新区','6400','34108','半导体材料及其他新材料的研发、生产、销售、贸易，及相关技术开发、转让和咨询服务。'),
(30,'刘训锋','798108','大型企业','存续','2001/12/16','8670','ZHONGXINGUOJI','山东省德州市天衢新区','7400','3267108','向全球客户提供0.35微米到45/40纳米芯片代工与技术服务。');

INSERT INTO  enterprise_businessinformation  ( 
enterprise_id ,
legal_representative ,
business_registration_number ,
company_type ,
registration_status ,
establishment_date ,
registered_capital  ,
english_name  ,
registered_address ,
actual_paid_in_capital  ,
organization_code ,
business_scope
) VALUES
(31,'陈昕','320008','大型企业','存续','2001/11/10','5000','XINYANGCOMPAIN','上海市松江区思贤路','3400','6201243','制造加工与电子科技、信息科技、半导体材料'),
(32,'董小翠','4225108','大型企业','存续','2004/10/08','6000','JIEXINGCOMPAIN','徐州经济技术开发区','4400','3014108','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售'),
(33,'周文娟','7679108','大型企业','存续','2008/09/08','5400','ZHANGHUANCOMPAIN','徐州经济技术开发区','3400','3294108','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售'),
(34,'李伟','32067988','大型企业','存续','2008/09/08','5400','CDHNB','徐州经济技术开发区','3400','320009787','半导体工业及航空工业用特种陶瓷、石英与金属材料制品'),
(35,'王明','32056708','大型企业','存续','2001/12/16','7400','YOUYANBAN','山东省德州市天衢新区','6400','34108','半导体材料及其他新材料的研发、生产、销售、贸易，及相关技术开发、转让和咨询服务。'),
(36,'刘训锋','798108','大型企业','存续','2001/12/16','8670','ZHONGXINGUOJI','山东省德州市天衢新区','7400','3267108','向全球客户提供0.35微米到45/40纳米芯片代工与技术服务。');

INSERT INTO  enterprise_businessinformation  ( 
enterprise_id ,
legal_representative ,
business_registration_number ,
company_type ,
registration_status ,
establishment_date ,
registered_capital  ,
english_name  ,
registered_address ,
actual_paid_in_capital  ,
organization_code ,
business_scope
) VALUES
(37,'陈运','450008','大型企业','存续','2003/11/10','6000','XINYANGCOMPAIN','上海市松江区思贤路','3400','6211253','制造加工与电子科技、信息科技、半导体材料'),
(38,'董小翠','4225108','大型企业','存续','2004/10/08','6000','JIEXINGCOMPAIN','徐州经济技术开发区','4400','3014108','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售'),
(39,'周文娟','7679108','大型企业','存续','2008/09/08','5400','ZHANGHUANCOMPAIN','徐州经济技术开发区','3400','3294108','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售'),
(40,'李伟','32067988','大型企业','存续','2008/09/08','5400','CDHNB','徐州经济技术开发区','3400','320009787','半导体工业及航空工业用特种陶瓷、石英与金属材料制品'),
(41,'王明','32056708','大型企业','存续','2001/12/16','7400','YOUYANBAN','山东省德州市天衢新区','6400','34108','半导体材料及其他新材料的研发、生产、销售、贸易，及相关技术开发、转让和咨询服务。'),
(42,'刘训锋','798108','大型企业','存续','2001/12/16','8670','ZHONGXINGUOJI','山东省德州市天衢新区','7400','3267108','向全球客户提供0.35微米到45/40纳米芯片代工与技术服务。');

INSERT INTO  enterprise_businessinformation  ( 
enterprise_id ,
legal_representative ,
business_registration_number ,
company_type ,
registration_status ,
establishment_date ,
registered_capital  ,
english_name  ,
registered_address ,
actual_paid_in_capital  ,
organization_code ,
business_scope
) VALUES
(43,'陈运','450008','大型企业','存续','2003/11/10','6000','XINYANGCOMPAIN','上海市松江区思贤路','3400','6211253','制造加工与电子科技、信息科技、半导体材料'),
(44,'董小翠','4225108','大型企业','存续','2004/10/08','6000','JIEXINGCOMPAIN','徐州经济技术开发区','4400','3014108','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售'),
(45,'周文娟','7679108','大型企业','存续','2008/09/08','5400','ZHANGHUANCOMPAIN','徐州经济技术开发区','3400','3294108','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售'),
(46,'李伟','32067988','大型企业','存续','2008/09/08','5400','CDHNB','徐州经济技术开发区','3400','320009787','半导体工业及航空工业用特种陶瓷、石英与金属材料制品'),
(47,'王明','32056708','大型企业','存续','2001/12/16','7400','YOUYANBAN','山东省德州市天衢新区','6400','34108','半导体材料及其他新材料的研发、生产、销售、贸易，及相关技术开发、转让和咨询服务。'),
(48,'刘训锋','798108','大型企业','存续','2001/12/16','8670','ZHONGXINGUOJI','山东省德州市天衢新区','7400','3267108','向全球客户提供0.35微米到45/40纳米芯片代工与技术服务。');

INSERT INTO  enterprise_businessinformation  ( 
enterprise_id ,
legal_representative ,
business_registration_number ,
company_type ,
registration_status ,
establishment_date ,
registered_capital  ,
english_name  ,
registered_address ,
actual_paid_in_capital  ,
organization_code ,
business_scope
) VALUES
(49,'陈昕','320008','大型企业','存续','2001/11/10','5000','XINYANGCOMPAIN','上海市松江区思贤路','3400','6201243','制造加工与电子科技、信息科技、半导体材料'),
(50,'董小翠','4225108','大型企业','存续','2004/10/08','6000','JIEXINGCOMPAIN','徐州经济技术开发区','4400','3014108','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售'),
(51,'周文娟','7679108','大型企业','存续','2008/09/08','5400','ZHANGHUANCOMPAIN','徐州经济技术开发区','3400','3294108','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售'),
(52,'李伟','32067988','大型企业','存续','2008/09/08','5400','CDHNB','徐州经济技术开发区','3400','320009787','半导体工业及航空工业用特种陶瓷、石英与金属材料制品');

INSERT INTO  enterprise_businessinformation  ( 
enterprise_id ,
legal_representative ,
business_registration_number ,
company_type ,
registration_status ,
establishment_date ,
registered_capital  ,
english_name  ,
registered_address ,
actual_paid_in_capital  ,
organization_code ,
business_scope
) VALUES
(53,'陈运','450008','大型企业','存续','2009/04/10','5000','XINYANGCOMPAIN','上海市松江区思贤路','4400','6211253','研制、开发、生产高科技生物抗癌系统制品'),
(54,'董小翠','4225108','大型企业','存续','2004/10/08','6000','JIEXINGCOMPAIN','徐州经济技术开发区','4400','3014108','第一类医疗器械销售；第二类医疗器械销售；合成材料销售；塑料制品销售'),
(55,'周文娟','7679108','大型企业','存续','2008/09/08','5400','ZHANGHUANCOMPAIN','徐州经济技术开发区','3400','3294108','药用化合物、化学药、生物制品、生物技术的研究与开发'),
(56,'李伟','32067988','大型企业','存续','2008/09/08','5400','CDHNB','徐州经济技术开发区','3400','320009787','第三类医疗器械生产；药品批发；药品委托生产；第二类医疗器械生产；第三类医疗器械经营；药品进出口'),
(57,'王明','32056708','大型企业','存续','2001/12/16','7400','YOUYANBAN','山东省德州市天衢新区','6400','34108','医学研究与试验发展；自然科学研究与试验发展；工程和技术研究与试验发展；农业科学研究与试验发展'),
(58,'刘训锋','798108','大型企业','存续','2001/12/16','8670','ZHONGXINGUOJI','山东省德州市天衢新区','7400','3267108','医学研究和试验发展（除人体干细胞、基因诊断与治疗技术开发和应用）；化工产品销售（不含许可类化工产品）');



INSERT INTO  enterprise_businessinformation  ( 
enterprise_id ,
legal_representative ,
business_registration_number ,
company_type ,
registration_status ,
establishment_date ,
registered_capital  ,
english_name  ,
registered_address ,
actual_paid_in_capital  ,
organization_code ,
business_scope
) VALUES
(59,'陈昕','320008','大型企业','存续','2001/11/10','5000','XINYANGCOMPAIN','上海市松江区思贤路','3400','6201243','药品委托生产；食品生产；保健食品生产；饮料生产；茶叶制品生产；动物饲养；药品进出口；药品批发；药品零售；药品互联网信息服务'),
(60,'董小翠','4225108','大型企业','存续','2004/10/08','6000','JIEXINGCOMPAIN','徐州经济技术开发区','4400','3014108','制造、加工中成药制剂、化妆品；经营中成药、西药制剂、生化药品；普通货运；技术咨询、技术服务、技术开发、技术转让、技术培训'),
(61,'周文娟','7679108','大型企业','存续','2008/09/08','5400','ZHANGHUANCOMPAIN','徐州经济技术开发区','3400','3294108','中成药、中药保健品的技术研发、生产、销售、咨询服务；中药饮片及食品的技术研发及推广、生产、销售、咨询服务'),
(62,'李伟','32067988','大型企业','存续','2008/09/08','5400','CDHNB','徐州经济技术开发区','3400','320009787','第二类医疗器械生产；第三类医疗器械生产；第三类医疗器械经营'),
(63,'王明','32056708','大型企业','存续','2001/12/16','7400','YOUYANBAN','山东省德州市天衢新区','6400','34108','第一类医疗器械销售；第二类医疗器械销售；消毒剂销售（不含危险化学品）'),
(64,'刘训锋','798108','大型企业','存续','2001/12/16','8670','ZHONGXINGUOJI','山东省德州市天衢新区','7400','3267108','生产三类6830医用X射线设备；二类6826物理治疗及康复设备；6831医用X射线附属设备及部件；二类6854手术室、急救室、诊疗室设备及器具、6856病房护理设备及器具，销售自产产品并提供相关的售后服务');

INSERT INTO  enterprise_businessinformation  ( 
enterprise_id ,
legal_representative ,
business_registration_number ,
company_type ,
registration_status ,
establishment_date ,
registered_capital  ,
english_name  ,
registered_address ,
actual_paid_in_capital  ,
organization_code ,
business_scope
) VALUES
(65,'陈运','450008','大型企业','存续','2009/04/10','5000','XINYANGCOMPAIN','上海市松江区思贤路','4400','6211253','研制、开发、生产高科技生物抗癌系统制品'),
(66,'董小翠','4225108','大型企业','存续','2004/10/08','6000','JIEXINGCOMPAIN','徐州经济技术开发区','4400','3014108','第一类医疗器械销售；第二类医疗器械销售；合成材料销售；塑料制品销售'),
(67,'周文娟','7679108','大型企业','存续','2008/09/08','5400','ZHANGHUANCOMPAIN','徐州经济技术开发区','3400','3294108','药用化合物、化学药、生物制品、生物技术的研究与开发'),
(68,'李伟','32067988','大型企业','存续','2008/09/08','5400','CDHNB','徐州经济技术开发区','3400','320009787','第三类医疗器械生产；药品批发；药品委托生产；第二类医疗器械生产；第三类医疗器械经营；药品进出口'),
(69,'王明','32056708','大型企业','存续','2001/12/16','7400','YOUYANBAN','山东省德州市天衢新区','6400','34108','医学研究与试验发展；自然科学研究与试验发展；工程和技术研究与试验发展；农业科学研究与试验发展'),
(70,'刘训锋','798108','大型企业','存续','2001/12/16','8670','ZHONGXINGUOJI','山东省德州市天衢新区','7400','3267108','医学研究和试验发展（除人体干细胞、基因诊断与治疗技术开发和应用）；化工产品销售（不含许可类化工产品）');

INSERT INTO  enterprise_businessinformation  (
enterprise_id ,
legal_representative ,
business_registration_number ,
company_type ,
registration_status ,
establishment_date ,
registered_capital  ,
english_name  ,
registered_address ,
actual_paid_in_capital  ,
organization_code ,
business_scope
) VALUES
(71,'陈昕','320008','大型企业','存续','2001/11/10','5000','XINYANGCOMPAIN','上海市松江区思贤路','3400','6201243','药品委托生产；食品生产；保健食品生产；饮料生产；茶叶制品生产；动物饲养；药品进出口；药品批发；药品零售；药品互联网信息服务'),
(72,'董小翠','4225108','大型企业','存续','2004/10/08','6000','JIEXINGCOMPAIN','徐州经济技术开发区','4400','3014108','制造、加工中成药制剂、化妆品；经营中成药、西药制剂、生化药品；普通货运；技术咨询、技术服务、技术开发、技术转让、技术培训'),
(73,'周文娟','7679108','大型企业','存续','2008/09/08','5400','ZHANGHUANCOMPAIN','徐州经济技术开发区','3400','3294108','中成药、中药保健品的技术研发、生产、销售、咨询服务；中药饮片及食品的技术研发及推广、生产、销售、咨询服务'),
(74,'李伟','32067988','大型企业','存续','2008/09/08','5400','CDHNB','徐州经济技术开发区','3400','320009787','第二类医疗器械生产；第三类医疗器械生产；第三类医疗器械经营'),
(75,'王明','32056708','大型企业','存续','2001/12/16','7400','YOUYANBAN','山东省德州市天衢新区','6400','34108','第一类医疗器械销售；第二类医疗器械销售；消毒剂销售（不含危险化学品）'),
(76,'刘训锋','798108','大型企业','存续','2001/12/16','8670','ZHONGXINGUOJI','山东省德州市天衢新区','7400','3267108','生产三类6830医用X射线设备；二类6826物理治疗及康复设备；6831医用X射线附属设备及部件；二类6854手术室、急救室、诊疗室设备及器具、6856病房护理设备及器具，销售自产产品并提供相关的售后服务');

INSERT INTO  enterprise_businessinformation  ( 
enterprise_id ,
legal_representative ,
business_registration_number ,
company_type ,
registration_status ,
establishment_date ,
registered_capital  ,
english_name  ,
registered_address ,
actual_paid_in_capital  ,
organization_code ,
business_scope
) VALUES
(77,'陈昕','320008','大型企业','存续','2001/11/10','5000','XINYANGCOMPAIN','上海市松江区思贤路','3400','6201243','药品委托生产；食品生产；保健食品生产；饮料生产；茶叶制品生产；动物饲养；药品进出口；药品批发；药品零售；药品互联网信息服务'),
(78,'董小翠','4225108','大型企业','存续','2004/10/08','6000','JIEXINGCOMPAIN','徐州经济技术开发区','4400','3014108','制造、加工中成药制剂、化妆品；经营中成药、西药制剂、生化药品；普通货运；技术咨询、技术服务、技术开发、技术转让、技术培训'),
(79,'周文娟','7679108','大型企业','存续','2008/09/08','5400','ZHANGHUANCOMPAIN','徐州经济技术开发区','3400','3294108','中成药、中药保健品的技术研发、生产、销售、咨询服务；中药饮片及食品的技术研发及推广、生产、销售、咨询服务'),
(80,'李伟','32067988','大型企业','存续','2008/09/08','5400','CDHNB','徐州经济技术开发区','3400','320009787','第二类医疗器械生产；第三类医疗器械生产；第三类医疗器械经营'),
(81,'王明','32056708','大型企业','存续','2001/12/16','7400','YOUYANBAN','山东省德州市天衢新区','6400','34108','第一类医疗器械销售；第二类医疗器械销售；消毒剂销售（不含危险化学品）'),
(82,'刘训锋','798108','大型企业','存续','2001/12/16','8670','ZHONGXINGUOJI','山东省德州市天衢新区','7400','3267108','生产三类6830医用X射线设备；二类6826物理治疗及康复设备；6831医用X射线附属设备及部件；二类6854手术室、急救室、诊疗室设备及器具、6856病房护理设备及器具，销售自产产品并提供相关的售后服务');

INSERT INTO  enterprise_businessinformation  ( 
enterprise_id ,
legal_representative ,
business_registration_number ,
company_type ,
registration_status ,
establishment_date ,
registered_capital  ,
english_name  ,
registered_address ,
actual_paid_in_capital  ,
organization_code ,
business_scope
) VALUES
(83,'陈昕','320008','大型企业','存续','2001/11/10','5000','XINYANGCOMPAIN','上海市松江区思贤路','3400','6201243','药品委托生产；食品生产；保健食品生产；饮料生产；茶叶制品生产；动物饲养；药品进出口；药品批发；药品零售；药品互联网信息服务'),
(84,'董小翠','4225108','大型企业','存续','2004/10/08','6000','JIEXINGCOMPAIN','徐州经济技术开发区','4400','3014108','制造、加工中成药制剂、化妆品；经营中成药、西药制剂、生化药品；普通货运；技术咨询、技术服务、技术开发、技术转让、技术培训'),
(85,'周文娟','7679108','大型企业','存续','2008/09/08','5400','ZHANGHUANCOMPAIN','徐州经济技术开发区','3400','3294108','中成药、中药保健品的技术研发、生产、销售、咨询服务；中药饮片及食品的技术研发及推广、生产、销售、咨询服务'),
(86,'李伟','32067988','大型企业','存续','2008/09/08','5400','CDHNB','徐州经济技术开发区','3400','320009787','第二类医疗器械生产；第三类医疗器械生产；第三类医疗器械经营'),
(87,'王明','32056708','大型企业','存续','2001/12/16','7400','YOUYANBAN','山东省德州市天衢新区','6400','34108','第一类医疗器械销售；第二类医疗器械销售；消毒剂销售（不含危险化学品）'),
(88,'刘训锋','798108','大型企业','存续','2001/12/16','8670','ZHONGXINGUOJI','山东省德州市天衢新区','7400','3267108','生产三类6830医用X射线设备；二类6826物理治疗及康复设备；6831医用X射线附属设备及部件；二类6854手术室、急救室、诊疗室设备及器具、6856病房护理设备及器具，销售自产产品并提供相关的售后服务');

INSERT INTO  enterprise_businessinformation  ( 
enterprise_id ,
legal_representative ,
business_registration_number ,
company_type ,
registration_status ,
establishment_date ,
registered_capital  ,
english_name  ,
registered_address ,
actual_paid_in_capital  ,
organization_code ,
business_scope
) VALUES
(89,'陈运','450008','大型企业','存续','2009/04/10','5000','XINYANGCOMPAIN','上海市松江区思贤路','4400','6211253','研制、开发、生产高科技生物抗癌系统制品'),
(90,'董小翠','4225108','大型企业','存续','2004/10/08','6000','JIEXINGCOMPAIN','徐州经济技术开发区','4400','3014108','第一类医疗器械销售；第二类医疗器械销售；合成材料销售；塑料制品销售'),
(91,'周文娟','7679108','大型企业','存续','2008/09/08','5400','ZHANGHUANCOMPAIN','徐州经济技术开发区','3400','3294108','药用化合物、化学药、生物制品、生物技术的研究与开发'),
(92,'李伟','32067988','大型企业','存续','2008/09/08','5400','CDHNB','徐州经济技术开发区','3400','320009787','第三类医疗器械生产；药品批发；药品委托生产；第二类医疗器械生产；第三类医疗器械经营；药品进出口'),
(93,'王明','32056708','大型企业','存续','2001/12/16','7400','YOUYANBAN','山东省德州市天衢新区','6400','34108','医学研究与试验发展；自然科学研究与试验发展；工程和技术研究与试验发展；农业科学研究与试验发展'),
(94,'刘训锋','798108','大型企业','存续','2001/12/16','8670','ZHONGXINGUOJI','山东省德州市天衢新区','7400','3267108','医学研究和试验发展（除人体干细胞、基因诊断与治疗技术开发和应用）；化工产品销售（不含许可类化工产品）');

INSERT INTO  enterprise_businessinformation  ( 
enterprise_id ,
legal_representative ,
business_registration_number ,
company_type ,
registration_status ,
establishment_date ,
registered_capital  ,
english_name  ,
registered_address ,
actual_paid_in_capital  ,
organization_code ,
business_scope
) VALUES
(95,'陈昕','320008','大型企业','存续','2001/11/10','5000','XINYANGCOMPAIN','上海市松江区思贤路','3400','6201243','药品委托生产；食品生产；保健食品生产；饮料生产；茶叶制品生产；动物饲养；药品进出口；药品批发；药品零售；药品互联网信息服务'),
(96,'董小翠','4225108','大型企业','存续','2004/10/08','6000','JIEXINGCOMPAIN','徐州经济技术开发区','4400','3014108','制造、加工中成药制剂、化妆品；经营中成药、西药制剂、生化药品；普通货运；技术咨询、技术服务、技术开发、技术转让、技术培训'),
(97,'周文娟','7679108','大型企业','存续','2008/09/08','5400','ZHANGHUANCOMPAIN','徐州经济技术开发区','3400','3294108','中成药、中药保健品的技术研发、生产、销售、咨询服务；中药饮片及食品的技术研发及推广、生产、销售、咨询服务'),
(98,'李伟','32067988','大型企业','存续','2008/09/08','5400','CDHNB','徐州经济技术开发区','3400','320009787','第二类医疗器械生产；第三类医疗器械生产；第三类医疗器械经营'),
(99,'王明','32056708','大型企业','存续','2001/12/16','7400','YOUYANBAN','山东省德州市天衢新区','6400','34108','第一类医疗器械销售；第二类医疗器械销售；消毒剂销售（不含危险化学品）'),
(100,'刘训锋','798108','大型企业','存续','2001/12/16','8670','ZHONGXINGUOJI','山东省德州市天衢新区','7400','3267108','生产三类6830医用X射线设备；二类6826物理治疗及康复设备；6831医用X射线附属设备及部件；二类6854手术室、急救室、诊疗室设备及器具、6856病房护理设备及器具，销售自产产品并提供相关的售后服务');

INSERT INTO  enterprise_businessinformation  ( 
enterprise_id ,
legal_representative ,
business_registration_number ,
company_type ,
registration_status ,
establishment_date ,
registered_capital  ,
english_name  ,
registered_address ,
actual_paid_in_capital  ,
organization_code ,
business_scope
) VALUES
(101,'陈昕','320008','大型企业','存续','2001/11/10','5000','XINYANGCOMPAIN','上海市松江区思贤路','3400','6201243','药品委托生产；食品生产；保健食品生产；饮料生产；茶叶制品生产；动物饲养；药品进出口；药品批发；药品零售；药品互联网信息服务'),
(102,'董小翠','4225108','大型企业','存续','2004/10/08','6000','JIEXINGCOMPAIN','徐州经济技术开发区','4400','3014108','制造、加工中成药制剂、化妆品；经营中成药、西药制剂、生化药品；普通货运；技术咨询、技术服务、技术开发、技术转让、技术培训');

INSERT INTO  enterprise_businessinformation  ( 
enterprise_id ,
legal_representative ,
business_registration_number ,
company_type ,
registration_status ,
establishment_date ,
registered_capital  ,
english_name  ,
registered_address ,
actual_paid_in_capital  ,
organization_code ,
business_scope
) VALUES
(103,'陈运','450008','大型企业','存续','2009/04/10','5000','XINYANGCOMPAIN','上海市松江区思贤路','4400','6211253','硅太阳能电池组件的组装；太阳能户外灯具的销售；太阳能光伏系统的研究及相关配件的销售；家庭分布式电站的建设安装和维护'),
(104,'董小翠','4225108','大型企业','存续','2004/10/08','6000','JIEXINGCOMPAIN','徐州经济技术开发区','4400','3014108','太阳能设备和太阳能发电板加工、制造；太阳能电池板（ＢＩＰＶ）安装及技术服务'),
(105,'周文娟','7679108','大型企业','存续','2008/09/08','5400','ZHANGHUANCOMPAIN','徐州经济技术开发区','3400','3294108','承接总公司工程建设业务；光伏设备及元器件制造；光伏设备及元器件销售；太阳能发电技术服务；电力电子元器件制造；电力电子元器件销售'),
(106,'李伟','32067988','大型企业','存续','2008/09/08','5400','CDHNB','徐州经济技术开发区','3400','320009787','节能、环保技术的研发及技术维护；经营进出口业务（法律、行政法规、国务院决定禁止的项目除外，限制的项目须取得许可后方可经营）'),
(107,'王明','32056708','大型企业','存续','2001/12/16','7400','YOUYANBAN','山东省德州市天衢新区','6400','34108','研发、生产、加工太阳能电池及发电装置；技术服务；并从事上述产品及太阳能电池和组件的原辅材料和零部件的批发'),
(108,'刘训锋','798108','大型企业','存续','2001/12/16','8670','ZHONGXINGUOJI','山东省德州市天衢新区','7400','3267108','生产、加工单晶硅棒、单晶硅片；机械零部件、铝型材、金属构件，生产、加工；生产太阳能电池、组件；研制、开发太阳能系列产品；化工产品销售（不含许可类化工产品）');

INSERT INTO  enterprise_businessinformation  ( 
enterprise_id ,
legal_representative ,
business_registration_number ,
company_type ,
registration_status ,
establishment_date ,
registered_capital  ,
english_name  ,
registered_address ,
actual_paid_in_capital  ,
organization_code ,
business_scope
) VALUES
(109,'陈昕','320008','大型企业','存续','2001/11/10','5000','XINYANGCOMPAIN','上海市松江区思贤路','3400','6201243','阳能热利用装备销售；太阳能热利用产品销售；非电力家用器具制造；非电力家用器具销售；光伏设备及元器件销售；光伏设备及元器件制造'),
(110,'董小翠','4225108','大型企业','存续','2004/10/08','6000','JIEXINGCOMPAIN','徐州经济技术开发区','4400','3014108','发电业务、输电业务、供（配）电业务；输电、供电、受电电力设施的安装、维修和试验；电气安装服务；种畜禽经营。'),
(111,'周文娟','7679108','大型企业','存续','2008/09/08','5400','ZHANGHUANCOMPAIN','徐州经济技术开发区','3400','3294108','光通信设备销售；光通信设备制造；通讯设备销售；通信设备销售；通信设备制造；电子元器件批发；电子元器件制造；电子元器件零售'),
(112,'李伟','32067988','大型企业','存续','2008/09/08','5400','CDHNB','徐州经济技术开发区','3400','320009787','资源再生利用技术研发；工程和技术研究和试验发展；电气机械设备销售；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广'),
(113,'王明','32056708','大型企业','存续','2001/12/16','7400','YOUYANBAN','山东省德州市天衢新区','6400','34108','承接总公司工程建设业务；光伏设备及元器件制造；光伏设备及元器件销售；太阳能发电技术服务；电力电子元器件制造'),
(114,'刘训锋','798108','大型企业','存续','2001/12/16','8670','ZHONGXINGUOJI','山东省德州市天衢新区','7400','3267108','光伏电站的建设、维护、设计；企业管理咨询服务；光伏产品和设备的制造与销售');

INSERT INTO  enterprise_businessinformation  ( 
enterprise_id ,
legal_representative ,
business_registration_number ,
company_type ,
registration_status ,
establishment_date ,
registered_capital  ,
english_name  ,
registered_address ,
actual_paid_in_capital  ,
organization_code ,
business_scope
) VALUES
(115,'陈运','450008','大型企业','存续','2009/04/10','5000','XINYANGCOMPAIN','上海市松江区思贤路','4400','6211253','硅太阳能电池组件的组装；太阳能户外灯具的销售；太阳能光伏系统的研究及相关配件的销售；家庭分布式电站的建设安装和维护'),
(116,'董小翠','4225108','大型企业','存续','2004/10/08','6000','JIEXINGCOMPAIN','徐州经济技术开发区','4400','3014108','太阳能设备和太阳能发电板加工、制造；太阳能电池板（ＢＩＰＶ）安装及技术服务'),
(117,'周文娟','7679108','大型企业','存续','2008/09/08','5400','ZHANGHUANCOMPAIN','徐州经济技术开发区','3400','3294108','承接总公司工程建设业务；光伏设备及元器件制造；光伏设备及元器件销售；太阳能发电技术服务；电力电子元器件制造；电力电子元器件销售'),
(118,'李伟','32067988','大型企业','存续','2008/09/08','5400','CDHNB','徐州经济技术开发区','3400','320009787','节能、环保技术的研发及技术维护；经营进出口业务（法律、行政法规、国务院决定禁止的项目除外，限制的项目须取得许可后方可经营）'),
(119,'王明','32056708','大型企业','存续','2001/12/16','7400','YOUYANBAN','山东省德州市天衢新区','6400','34108','研发、生产、加工太阳能电池及发电装置；技术服务；并从事上述产品及太阳能电池和组件的原辅材料和零部件的批发'),
(120,'刘训锋','798108','大型企业','存续','2001/12/16','8670','ZHONGXINGUOJI','山东省德州市天衢新区','7400','3267108','生产、加工单晶硅棒、单晶硅片；机械零部件、铝型材、金属构件，生产、加工；生产太阳能电池、组件；研制、开发太阳能系列产品；化工产品销售（不含许可类化工产品）');

INSERT INTO  enterprise_businessinformation  (
enterprise_id ,
legal_representative ,
business_registration_number ,
company_type ,
registration_status ,
establishment_date ,
registered_capital  ,
english_name  ,
registered_address ,
actual_paid_in_capital  ,
organization_code ,
business_scope
) VALUES
(121,'陈昕','320008','大型企业','存续','2001/11/10','5000','XINYANGCOMPAIN','上海市松江区思贤路','3400','6201243','阳能热利用装备销售；太阳能热利用产品销售；非电力家用器具制造；非电力家用器具销售；光伏设备及元器件销售；光伏设备及元器件制造'),
(122,'董小翠','4225108','大型企业','存续','2004/10/08','6000','JIEXINGCOMPAIN','徐州经济技术开发区','4400','3014108','发电业务、输电业务、供（配）电业务；输电、供电、受电电力设施的安装、维修和试验；电气安装服务；种畜禽经营。'),
(123,'周文娟','7679108','大型企业','存续','2008/09/08','5400','ZHANGHUANCOMPAIN','徐州经济技术开发区','3400','3294108','光通信设备销售；光通信设备制造；通讯设备销售；通信设备销售；通信设备制造；电子元器件批发；电子元器件制造；电子元器件零售'),
(124,'李伟','32067988','大型企业','存续','2008/09/08','5400','CDHNB','徐州经济技术开发区','3400','320009787','资源再生利用技术研发；工程和技术研究和试验发展；电气机械设备销售；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广'),
(125,'王明','32056708','大型企业','存续','2001/12/16','7400','YOUYANBAN','山东省德州市天衢新区','6400','34108','承接总公司工程建设业务；光伏设备及元器件制造；光伏设备及元器件销售；太阳能发电技术服务；电力电子元器件制造'),
(126,'刘训锋','798108','大型企业','存续','2001/12/16','8670','ZHONGXINGUOJI','山东省德州市天衢新区','7400','3267108','光伏电站的建设、维护、设计；企业管理咨询服务；光伏产品和设备的制造与销售');


INSERT INTO  enterprise_businessinformation  ( 
enterprise_id ,
legal_representative ,
business_registration_number ,
company_type ,
registration_status ,
establishment_date ,
registered_capital  ,
english_name  ,
registered_address ,
actual_paid_in_capital  ,
organization_code ,
business_scope
) VALUES
(127,'陈运','450008','大型企业','存续','2009/04/10','5000','XINYANGCOMPAIN','上海市松江区思贤路','4400','6211253','硅太阳能电池组件的组装；太阳能户外灯具的销售；太阳能光伏系统的研究及相关配件的销售；家庭分布式电站的建设安装和维护'),
(128,'董小翠','4225108','大型企业','存续','2004/10/08','6000','JIEXINGCOMPAIN','徐州经济技术开发区','4400','3014108','太阳能设备和太阳能发电板加工、制造；太阳能电池板（ＢＩＰＶ）安装及技术服务'),
(129,'周文娟','7679108','大型企业','存续','2008/09/08','5400','ZHANGHUANCOMPAIN','徐州经济技术开发区','3400','3294108','承接总公司工程建设业务；光伏设备及元器件制造；光伏设备及元器件销售；太阳能发电技术服务；电力电子元器件制造；电力电子元器件销售'),
(130,'李伟','32067988','大型企业','存续','2008/09/08','5400','CDHNB','徐州经济技术开发区','3400','320009787','节能、环保技术的研发及技术维护；经营进出口业务（法律、行政法规、国务院决定禁止的项目除外，限制的项目须取得许可后方可经营）'),
(131,'王明','32056708','大型企业','存续','2001/12/16','7400','YOUYANBAN','山东省德州市天衢新区','6400','34108','研发、生产、加工太阳能电池及发电装置；技术服务；并从事上述产品及太阳能电池和组件的原辅材料和零部件的批发'),
(132,'刘训锋','798108','大型企业','存续','2001/12/16','8670','ZHONGXINGUOJI','山东省德州市天衢新区','7400','3267108','生产、加工单晶硅棒、单晶硅片；机械零部件、铝型材、金属构件，生产、加工；生产太阳能电池、组件；研制、开发太阳能系列产品；化工产品销售（不含许可类化工产品）');

INSERT INTO  enterprise_businessinformation  ( 
enterprise_id ,
legal_representative ,
business_registration_number ,
company_type ,
registration_status ,
establishment_date ,
registered_capital  ,
english_name  ,
registered_address ,
actual_paid_in_capital  ,
organization_code ,
business_scope
) VALUES
(133,'陈昕','320008','大型企业','存续','2001/11/10','5000','XINYANGCOMPAIN','上海市松江区思贤路','3400','6201243','阳能热利用装备销售；太阳能热利用产品销售；非电力家用器具制造；非电力家用器具销售；光伏设备及元器件销售；光伏设备及元器件制造'),
(134,'董小翠','4225108','大型企业','存续','2004/10/08','6000','JIEXINGCOMPAIN','徐州经济技术开发区','4400','3014108','发电业务、输电业务、供（配）电业务；输电、供电、受电电力设施的安装、维修和试验；电气安装服务；种畜禽经营。'),
(135,'周文娟','7679108','大型企业','存续','2008/09/08','5400','ZHANGHUANCOMPAIN','徐州经济技术开发区','3400','3294108','光通信设备销售；光通信设备制造；通讯设备销售；通信设备销售；通信设备制造；电子元器件批发；电子元器件制造；电子元器件零售'),
(136,'李伟','32067988','大型企业','存续','2008/09/08','5400','CDHNB','徐州经济技术开发区','3400','320009787','资源再生利用技术研发；工程和技术研究和试验发展；电气机械设备销售；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广');

CREATE TABLE patent (
paten_id INT ( 4 )  AUTO_INCREMENT  NOT NULL PRIMARY KEY,
enterprise_id INT ( 4 )  NOT NULL ,
patent_name VARCHAR(255) NOT NULL,
patent_type VARCHAR(255) NOT NULL,
patent_status VARCHAR(255) NOT NULL,
inventor VARCHAR(255) NOT NULL,
configuration VARCHAR(255) NOT NULL

);

INSERT INTO patent(
enterprise_id,
patent_name,
patent_type,
patent_status,
inventor,
configuration) VALUES
('1','半导体结构及其形成方法、芯片的形成方法','发明专利','公开','郭学秀','CN158931370A'),
('1','半导体结构及其形成方法','发明专利','公开','殷子文','CN118231379A'),
('1','芯片封装方法及封装结构','发明专利','公开','张文杨','CN118231498A'),
('1','半导体结构及其形成方法','发明专利','公开','马艳红','CN118231461A'),
('2','半导体结构及其形成方法','发明专利','公开','苑振升','CN112447663B'),
('2','半导体结构及其形成方法','发明专利','公开','马德敬','CN114068691B'),
('2','半导体结构及其形成方法、芯片的形成方法','发明专利','公开','范义秋','	CN118231379A'),
('2','可编程结构及其编程方法','发明专利','公开','胡连峰','CN118231443A'),
('3','掩膜设计方法及其装置、量测方法、存储介质和电子设备','发明专利','公开','	唐嘉','CN118231357A'),
('3','半导体结构的形成方法','发明专利','公开','高静','CN112447663B'),
('3','半导体研发流片验证分析软件','发明专利','公开','胡连峰','CN118231379A'),
('3','半导体结构及其形成方法','发明专利','公开','杨明','CN112447663B'),
('4','掩膜制造方法和制造装置、存储介质和电子设备','发明专利','公开','卑多慧','CN118226703A'),
('4','图像传感器及其形成方法','发明专利','公开','张超','CN112018119B'),
('4','半导体结构的形成方法','发明专利','公开','倪百兵','CN221193530U'),
('4','一种显影液供给管路及显影设备','发明专利','公开','杨明','CN113937166B'),
('5','修正掩膜图案的方法','发明专利','公开','黄宜斌','CN113093476B'),
('5','光学器件及其形成方法','发明专利','公开','陈巧丽','CN113050365B'),
('5','光刻工艺的优化方法和光刻方法','发明专利','公开','崔淼','CN112447663B'),
('5','晶圆键合结构及堆叠背照式图像传感器、形成方法','发明专利','公开','唐嘉','CN118231460A'),
('6','半导体结构的形成方法','发明专利','公开','高静','CN112447663B'),
('6','半导体研发流片验证分析软件','发明专利','公开','胡连峰','CN118231379A'),
('6','半导体结构及其形成方法','发明专利','公开','杨明','CN112447663B'),
('7','掩膜制造方法和制造装置、存储介质和电子设备','发明专利','公开','卑多慧','CN118226703A'),
('7','半导体结构及其形成方法、芯片的形成方法','发明专利','公开','郭学秀','CN158931370A'),
('7','半导体结构及其形成方法','发明专利','公开','殷子文','CN118231379A'),
('7','芯片封装方法及封装结构','发明专利','公开','张文杨','CN118231498A'),
('8','半导体结构及其形成方法','发明专利','公开','马艳红','CN118231461A'),
('8','半导体结构及其形成方法','发明专利','公开','苑振升','CN112447663B'),
('8','半导体结构及其形成方法','发明专利','公开','马德敬','CN114068691B'),
('8','半导体结构及其形成方法、芯片的形成方法','发明专利','公开','范义秋','	CN118231379A'),
('9','可编程结构及其编程方法','发明专利','公开','胡连峰','CN118231443A'),
('9','掩膜设计方法及其装置、量测方法、存储介质和电子设备','发明专利','公开','	唐嘉','CN118231357A'),
('9','半导体结构的形成方法','发明专利','公开','高静','CN112447663B'),
('10','半导体研发流片验证分析软件','发明专利','公开','胡连峰','CN118231379A'),
('10','半导体结构及其形成方法','发明专利','公开','杨明','CN112447663B'),
('10','掩膜制造方法和制造装置、存储介质和电子设备','发明专利','公开','卑多慧','CN118226703A'),
('11','图像传感器及其形成方法','发明专利','公开','张超','CN112018119B'),
('11','半导体结构的形成方法','发明专利','公开','倪百兵','CN221193530U'),
('11','一种显影液供给管路及显影设备','发明专利','公开','杨明','CN113937166B'),
('12','修正掩膜图案的方法','发明专利','公开','黄宜斌','CN113093476B'),
('12','光学器件及其形成方法','发明专利','公开','陈巧丽','CN113050365B'),
('12','光刻工艺的优化方法和光刻方法','发明专利','公开','崔淼','CN112447663B'),
('13','晶圆键合结构及堆叠背照式图像传感器、形成方法','发明专利','公开','唐嘉','CN118231460A'),
('13','半导体结构的形成方法','发明专利','公开','高静','CN112447663B'),
('14','掩膜制造方法和制造装置、存储介质和电子设备','发明专利','公开','卑多慧','CN118226703A'),
('14','半导体结构及其形成方法、芯片的形成方法','发明专利','公开','郭学秀','CN158931370A'),
('14','半导体结构及其形成方法','发明专利','公开','殷子文','CN118231379A'),
('15','芯片封装方法及封装结构','发明专利','公开','张文杨','CN118231498A'),
('15','半导体结构及其形成方法','发明专利','公开','马艳红','CN118231461A'),
('15','半导体结构及其形成方法','发明专利','公开','苑振升','CN112447663B'),
('16','半导体结构及其形成方法','发明专利','公开','马德敬','CN114068691B'),
('16','半导体结构及其形成方法、芯片的形成方法','发明专利','公开','郭学秀','CN158931370A'),
('17','半导体结构及其形成方法','发明专利','公开','殷子文','CN118231379A'),
('17','芯片封装方法及封装结构','发明专利','公开','张文杨','CN118231498A'),
('17','半导体结构及其形成方法','发明专利','公开','马艳红','CN118231461A'),
('18','半导体结构及其形成方法','发明专利','公开','苑振升','CN112447663B'),
('18','半导体结构及其形成方法','发明专利','公开','马德敬','CN114068691B'),
('18','半导体结构及其形成方法、芯片的形成方法','发明专利','公开','范义秋','	CN118231379A'),
('19','掩膜设计方法及其装置、量测方法、存储介质和电子设备','发明专利','公开','	唐嘉','CN118231357A'),
('19','半导体结构的形成方法','发明专利','公开','高静','CN112447663B'),
('19','半导体研发流片验证分析软件','发明专利','公开','胡连峰','CN118231379A'),
('20','半导体结构及其形成方法','发明专利','公开','杨明','CN112447663B'),
('20','掩膜制造方法和制造装置、存储介质和电子设备','发明专利','公开','卑多慧','CN118226703A'),
('20','图像传感器及其形成方法','发明专利','公开','张超','CN112018119B'),
('20','半导体结构的形成方法','发明专利','公开','倪百兵','CN221193530U'),
('21','一种显影液供给管路及显影设备','发明专利','公开','杨明','CN113937166B'),
('21','修正掩膜图案的方法','发明专利','公开','黄宜斌','CN113093476B'),
('22','光学器件及其形成方法','发明专利','公开','陈巧丽','CN113050365B'),
('22','光刻工艺的优化方法和光刻方法','发明专利','公开','崔淼','CN112447663B'),
('23','晶圆键合结构及堆叠背照式图像传感器、形成方法','发明专利','公开','唐嘉','CN118231460A'),
('24','半导体结构的形成方法','发明专利','公开','高静','CN112447663B'),
('24','掩膜制造方法和制造装置、存储介质和电子设备','发明专利','公开','卑多慧','CN118226703A'),
('24','半导体结构及其形成方法、芯片的形成方法','发明专利','公开','郭学秀','CN158931370A'),
('14','半导体结构及其形成方法','发明专利','公开','殷子文','CN118231379A'),
('25','芯片封装方法及封装结构','发明专利','公开','张文杨','CN118231498A'),
('25','半导体结构及其形成方法','发明专利','公开','马艳红','CN118231461A'),
('25','半导体结构及其形成方法','发明专利','公开','苑振升','CN112447663B'),
('26','半导体结构及其形成方法','发明专利','公开','马德敬','CN114068691B'),
('26','半导体结构及其形成方法、芯片的形成方法','发明专利','公开','郭学秀','CN158931370A'),
('27','半导体结构及其形成方法','发明专利','公开','殷子文','CN118231379A'),
('27','芯片封装方法及封装结构','发明专利','公开','张文杨','CN118231498A'),
('27','半导体结构及其形成方法','发明专利','公开','马艳红','CN118231461A'),
('28','半导体结构及其形成方法','发明专利','公开','苑振升','CN112447663B'),
('28','半导体结构及其形成方法','发明专利','公开','马德敬','CN114068691B'),
('28','半导体结构及其形成方法、芯片的形成方法','发明专利','公开','范义秋','	CN118231379A'),
('29','掩膜设计方法及其装置、量测方法、存储介质和电子设备','发明专利','公开','	唐嘉','CN118231357A'),
('29','半导体结构的形成方法','发明专利','公开','高静','CN112447663B'),
('29','半导体研发流片验证分析软件','发明专利','公开','胡连峰','CN118231379A'),
('30','半导体结构及其形成方法','发明专利','公开','杨明','CN112447663B'),
('30','掩膜制造方法和制造装置、存储介质和电子设备','发明专利','公开','卑多慧','CN118226703A'),
('30','图像传感器及其形成方法','发明专利','公开','张超','CN112018119B'),
('30','半导体结构的形成方法','发明专利','公开','倪百兵','CN221193530U'),
('31','半导体结构及其形成方法、芯片的形成方法','发明专利','公开','郭学秀','CN158931370A'),
('31','半导体结构及其形成方法','发明专利','公开','殷子文','CN118231379A'),
('31','芯片封装方法及封装结构','发明专利','公开','张文杨','CN118231498A'),
('31','半导体结构及其形成方法','发明专利','公开','马艳红','CN118231461A'),
('32','半导体结构及其形成方法','发明专利','公开','苑振升','CN112447663B'),
('32','半导体结构及其形成方法','发明专利','公开','马德敬','CN114068691B'),
('32','半导体结构及其形成方法、芯片的形成方法','发明专利','公开','范义秋','	CN118231379A'),
('32','可编程结构及其编程方法','发明专利','公开','胡连峰','CN118231443A'),
('33','掩膜设计方法及其装置、量测方法、存储介质和电子设备','发明专利','公开','	唐嘉','CN118231357A'),
('33','半导体结构的形成方法','发明专利','公开','高静','CN112447663B'),
('33','半导体研发流片验证分析软件','发明专利','公开','胡连峰','CN118231379A'),
('33','半导体结构及其形成方法','发明专利','公开','杨明','CN112447663B'),
('34','掩膜制造方法和制造装置、存储介质和电子设备','发明专利','公开','卑多慧','CN118226703A'),
('34','图像传感器及其形成方法','发明专利','公开','张超','CN112018119B'),
('34','半导体结构的形成方法','发明专利','公开','倪百兵','CN221193530U'),
('34','一种显影液供给管路及显影设备','发明专利','公开','杨明','CN113937166B'),
('35','修正掩膜图案的方法','发明专利','公开','黄宜斌','CN113093476B'),
('35','光学器件及其形成方法','发明专利','公开','陈巧丽','CN113050365B'),
('35','光刻工艺的优化方法和光刻方法','发明专利','公开','崔淼','CN112447663B'),
('35','晶圆键合结构及堆叠背照式图像传感器、形成方法','发明专利','公开','唐嘉','CN118231460A'),
('36','半导体结构的形成方法','发明专利','公开','高静','CN112447663B'),
('36','半导体研发流片验证分析软件','发明专利','公开','胡连峰','CN118231379A'),
('36','半导体结构及其形成方法','发明专利','公开','杨明','CN112447663B'),
('37','掩膜制造方法和制造装置、存储介质和电子设备','发明专利','公开','卑多慧','CN118226703A'),
('37','半导体结构及其形成方法、芯片的形成方法','发明专利','公开','郭学秀','CN158931370A'),
('37','半导体结构及其形成方法','发明专利','公开','殷子文','CN118231379A'),
('37','芯片封装方法及封装结构','发明专利','公开','张文杨','CN118231498A'),
('38','半导体结构及其形成方法','发明专利','公开','马艳红','CN118231461A'),
('38','半导体结构及其形成方法','发明专利','公开','苑振升','CN112447663B'),
('38','半导体结构及其形成方法','发明专利','公开','马德敬','CN114068691B'),
('38','半导体结构及其形成方法、芯片的形成方法','发明专利','公开','范义秋','	CN118231379A'),
('39','可编程结构及其编程方法','发明专利','公开','胡连峰','CN118231443A'),
('39','掩膜设计方法及其装置、量测方法、存储介质和电子设备','发明专利','公开','	唐嘉','CN118231357A'),
('39','半导体结构的形成方法','发明专利','公开','高静','CN112447663B'),
('40','半导体研发流片验证分析软件','发明专利','公开','胡连峰','CN118231379A'),
('40','半导体结构及其形成方法','发明专利','公开','杨明','CN112447663B');

INSERT INTO patent(
enterprise_id,
patent_name,
patent_type,
patent_status,
inventor,
configuration) VALUES
('53','GLP-1和GIP受体双重激动剂的药物组合物及其用途','发明专利','公开','贺峰','CN118103391A'),
('53','	羧酸类化合物、其制备方法及其在医药上的应用','发明专利','公开','王伟民','CN115605479B'),
('53','	一种KRASG12D抑制剂的可药用盐、晶型及其制备方法','发明专利','公开','赵守莉','CN118139626A'),
('53','ADAMTS抑制剂、其制备方法和医药用途','发明专利','公开','吴婷','CN118108853A'),
('53','一种人胰岛素或其类似物的酰化衍生物','发明专利','公开','贾敏强','CN118176198A'),
('53','抗TROP-2抗体-依喜替康类似物偶联物及其医药用途','发明专利','公开','廖成','CN115052596B'),
('54','	稠合二环类衍生物、其制备方法及其在医药上的应用','发明专利','公开','曹其来','CN118234726A'),
('54','含氮的四环化合物、其制备方法及其在医药上的应用','发明专利','公开','宁威','CN114846021B'),
('54','抗ICOSL抗体融合蛋白及用途','发明专利','公开','梁帅怡','CN115605479B'),
('54','稠合环类化合物、其制备方法及其在医药上的应用','发明专利','公开','伍兹','CN118055928A'),
('54','一种稠合吡啶环衍生物的可药用盐、晶型及其制备方法','发明专利','公开','理查德','CN118176187A'),
('55','	一种PI3K抑制剂与BTK抑制剂在制备治疗淋巴瘤的药物中的用途','发明专利','公开','','CN118201613A'),
('55','CD47/4-1BB结合蛋白及其医药用途','发明专利','公开','','CN117986262A'),
('55','取代的吡唑并杂芳基类化合物、其制备方法及其在医药上的应用','发明专利','公开','廖成','CN113121639B'),
('55','一种艾日布林衍生物的制备方法','发明专利','公开','林侃','CN117940410A'),
('55','吡啶酮类化合物、其制备方法及其在医药上的应用','发明专利','公开','林源','CN118103359A'),
('57','一种苯并呋喃衍生物的制备方法','发明专利','公开','王宝辉','CN118043051A'),
('57','澳瑞他汀类似物及其偶联物、其制备方法及其应用','发明专利','公开','曹志亮','CN113121639B'),
('57','吡啶酮并嘧啶类衍生物、其制备方法及其在医药上的应用','发明专利','公开','孙飘扬','CN118084917A'),
('58','一种c-MetADC在制备治疗c-Met激酶抑制剂耐药的疾病的药物中的用途','发明专利','公开','张连山','CN118005655A'),
('58','TLR激动剂与免疫检查点抑制剂联合在制备治疗肿瘤的药物中的用途','发明专利','公开','蒋家骅','CN117946240A'),
('58','含氮的四环化合物、其制备方法及其在医药上的应用','发明专利','公开','宁威','CN114846021B'),
('59','抗ICOSL抗体融合蛋白及用途','发明专利','公开','梁帅怡','CN115605479B'),
('59','稠合环类化合物、其制备方法及其在医药上的应用','发明专利','公开','伍兹','CN118055928A'),
('59','一种稠合吡啶环衍生物的可药用盐、晶型及其制备方法','发明专利','公开','理查德','CN118176187A'),
('60','	一种PI3K抑制剂与BTK抑制剂在制备治疗淋巴瘤的药物中的用途','发明专利','公开','','CN118201613A'),
('60','CD47/4-1BB结合蛋白及其医药用途','发明专利','公开','','CN117986262A'),
('60','取代的吡唑并杂芳基类化合物、其制备方法及其在医药上的应用','发明专利','公开','廖成','CN113121639B'),
('60','一种艾日布林衍生物的制备方法','发明专利','公开','林侃','CN117940410A'),
('61','吡啶酮类化合物、其制备方法及其在医药上的应用','发明专利','公开','林源','CN118103359A'),
('61','一种苯并呋喃衍生物的制备方法','发明专利','公开','王宝辉','CN118043051A'),
('61','澳瑞他汀类似物及其偶联物、其制备方法及其应用','发明专利','公开','曹志亮','CN113121639B'),
('62','吡啶酮并嘧啶类衍生物、其制备方法及其在医药上的应用','发明专利','公开','孙飘扬','CN118084917A'),
('62','一种c-MetADC在制备治疗c-Met激酶抑制剂耐药的疾病的药物中的用途','发明专利','公开','张连山','CN118005655A'),
('62','TLR激动剂与免疫检查点抑制剂联合在制备治疗肿瘤的药物中的用途','发明专利','公开','蒋家骅','CN117946240A'),
('63','抗TROP-2抗体-依喜替康类似物偶联物及其医药用途','发明专利','公开','廖成','CN115052596B'),
('64','	稠合二环类衍生物、其制备方法及其在医药上的应用','发明专利','公开','曹其来','CN118234726A'),
('64','含氮的四环化合物、其制备方法及其在医药上的应用','发明专利','公开','宁威','CN114846021B'),
('64','抗ICOSL抗体融合蛋白及用途','发明专利','公开','梁帅怡','CN115605479B'),
('64','稠合环类化合物、其制备方法及其在医药上的应用','发明专利','公开','伍兹','CN118055928A'),
('64','一种稠合吡啶环衍生物的可药用盐、晶型及其制备方法','发明专利','公开','理查德','CN118176187A'),
('65','	一种PI3K抑制剂与BTK抑制剂在制备治疗淋巴瘤的药物中的用途','发明专利','公开','','CN118201613A'),
('65','CD47/4-1BB结合蛋白及其医药用途','发明专利','公开','','CN117986262A'),
('65','取代的吡唑并杂芳基类化合物、其制备方法及其在医药上的应用','发明专利','公开','廖成','CN113121639B'),
('65','一种艾日布林衍生物的制备方法','发明专利','公开','林侃','CN117940410A'),
('65','吡啶酮类化合物、其制备方法及其在医药上的应用','发明专利','公开','林源','CN118103359A'),
('67','一种苯并呋喃衍生物的制备方法','发明专利','公开','王宝辉','CN118043051A'),
('67','澳瑞他汀类似物及其偶联物、其制备方法及其应用','发明专利','公开','曹志亮','CN113121639B'),
('67','吡啶酮并嘧啶类衍生物、其制备方法及其在医药上的应用','发明专利','公开','孙飘扬','CN118084917A'),
('68','一种c-MetADC在制备治疗c-Met激酶抑制剂耐药的疾病的药物中的用途','发明专利','公开','张连山','CN118005655A'),
('68','TLR激动剂与免疫检查点抑制剂联合在制备治疗肿瘤的药物中的用途','发明专利','公开','蒋家骅','CN117946240A'),
('68','含氮的四环化合物、其制备方法及其在医药上的应用','发明专利','公开','宁威','CN114846021B'),
('69','抗ICOSL抗体融合蛋白及用途','发明专利','公开','梁帅怡','CN115605479B'),
('69','稠合环类化合物、其制备方法及其在医药上的应用','发明专利','公开','伍兹','CN118055928A'),
('69','一种稠合吡啶环衍生物的可药用盐、晶型及其制备方法','发明专利','公开','理查德','CN118176187A'),
('70','	一种PI3K抑制剂与BTK抑制剂在制备治疗淋巴瘤的药物中的用途','发明专利','公开','','CN118201613A'),
('70','CD47/4-1BB结合蛋白及其医药用途','发明专利','公开','','CN117986262A'),
('70','取代的吡唑并杂芳基类化合物、其制备方法及其在医药上的应用','发明专利','公开','廖成','CN113121639B'),
('70','一种艾日布林衍生物的制备方法','发明专利','公开','林侃','CN117940410A'),
('71','吡啶酮类化合物、其制备方法及其在医药上的应用','发明专利','公开','林源','CN118103359A'),
('71','一种苯并呋喃衍生物的制备方法','发明专利','公开','王宝辉','CN118043051A'),
('71','澳瑞他汀类似物及其偶联物、其制备方法及其应用','发明专利','公开','曹志亮','CN113121639B'),
('72','吡啶酮并嘧啶类衍生物、其制备方法及其在医药上的应用','发明专利','公开','孙飘扬','CN118084917A'),
('72','一种c-MetADC在制备治疗c-Met激酶抑制剂耐药的疾病的药物中的用途','发明专利','公开','张连山','CN118005655A'),
('72','TLR激动剂与免疫检查点抑制剂联合在制备治疗肿瘤的药物中的用途','发明专利','公开','蒋家骅','CN117946240A'),
('73','GLP-1和GIP受体双重激动剂的药物组合物及其用途','发明专利','公开','贺峰','CN118103391A'),
('73','	羧酸类化合物、其制备方法及其在医药上的应用','发明专利','公开','王伟民','CN115605479B'),
('73','	一种KRASG12D抑制剂的可药用盐、晶型及其制备方法','发明专利','公开','赵守莉','CN118139626A'),
('73','ADAMTS抑制剂、其制备方法和医药用途','发明专利','公开','吴婷','CN118108853A'),
('73','一种人胰岛素或其类似物的酰化衍生物','发明专利','公开','贾敏强','CN118176198A'),
('73','抗TROP-2抗体-依喜替康类似物偶联物及其医药用途','发明专利','公开','廖成','CN115052596B'),
('74','	稠合二环类衍生物、其制备方法及其在医药上的应用','发明专利','公开','曹其来','CN118234726A'),
('74','含氮的四环化合物、其制备方法及其在医药上的应用','发明专利','公开','宁威','CN114846021B'),
('74','抗ICOSL抗体融合蛋白及用途','发明专利','公开','梁帅怡','CN115605479B'),
('74','稠合环类化合物、其制备方法及其在医药上的应用','发明专利','公开','伍兹','CN118055928A'),
('74','一种稠合吡啶环衍生物的可药用盐、晶型及其制备方法','发明专利','公开','理查德','CN118176187A'),
('75','	一种PI3K抑制剂与BTK抑制剂在制备治疗淋巴瘤的药物中的用途','发明专利','公开','','CN118201613A'),
('75','CD47/4-1BB结合蛋白及其医药用途','发明专利','公开','','CN117986262A'),
('75','取代的吡唑并杂芳基类化合物、其制备方法及其在医药上的应用','发明专利','公开','廖成','CN113121639B'),
('55','一种艾日布林衍生物的制备方法','发明专利','公开','林侃','CN117940410A'),
('75','吡啶酮类化合物、其制备方法及其在医药上的应用','发明专利','公开','林源','CN118103359A'),
('77','一种苯并呋喃衍生物的制备方法','发明专利','公开','王宝辉','CN118043051A'),
('77','澳瑞他汀类似物及其偶联物、其制备方法及其应用','发明专利','公开','曹志亮','CN113121639B'),
('77','吡啶酮并嘧啶类衍生物、其制备方法及其在医药上的应用','发明专利','公开','孙飘扬','CN118084917A'),
('78','一种c-MetADC在制备治疗c-Met激酶抑制剂耐药的疾病的药物中的用途','发明专利','公开','张连山','CN118005655A'),
('78','TLR激动剂与免疫检查点抑制剂联合在制备治疗肿瘤的药物中的用途','发明专利','公开','蒋家骅','CN117946240A'),
('78','含氮的四环化合物、其制备方法及其在医药上的应用','发明专利','公开','宁威','CN114846021B'),
('79','抗ICOSL抗体融合蛋白及用途','发明专利','公开','梁帅怡','CN115605479B'),
('79','稠合环类化合物、其制备方法及其在医药上的应用','发明专利','公开','伍兹','CN118055928A'),
('79','一种稠合吡啶环衍生物的可药用盐、晶型及其制备方法','发明专利','公开','理查德','CN118176187A'),
('80','	一种PI3K抑制剂与BTK抑制剂在制备治疗淋巴瘤的药物中的用途','发明专利','公开','','CN118201613A'),
('80','CD47/4-1BB结合蛋白及其医药用途','发明专利','公开','','CN117986262A'),
('80','取代的吡唑并杂芳基类化合物、其制备方法及其在医药上的应用','发明专利','公开','廖成','CN113121639B'),
('80','一种艾日布林衍生物的制备方法','发明专利','公开','林侃','CN117940410A'),
('81','吡啶酮类化合物、其制备方法及其在医药上的应用','发明专利','公开','林源','CN118103359A'),
('81','一种苯并呋喃衍生物的制备方法','发明专利','公开','王宝辉','CN118043051A'),
('81','澳瑞他汀类似物及其偶联物、其制备方法及其应用','发明专利','公开','曹志亮','CN113121639B'),
('82','吡啶酮并嘧啶类衍生物、其制备方法及其在医药上的应用','发明专利','公开','孙飘扬','CN118084917A'),
('82','一种c-MetADC在制备治疗c-Met激酶抑制剂耐药的疾病的药物中的用途','发明专利','公开','张连山','CN118005655A'),
('82','TLR激动剂与免疫检查点抑制剂联合在制备治疗肿瘤的药物中的用途','发明专利','公开','蒋家骅','CN117946240A'),
('83','抗TROP-2抗体-依喜替康类似物偶联物及其医药用途','发明专利','公开','廖成','CN115052596B'),
('3','GLP-1和GIP受体双重激动剂的药物组合物及其用途','发明专利','公开','贺峰','CN118103391A'),
('83','	羧酸类化合物、其制备方法及其在医药上的应用','发明专利','公开','王伟民','CN115605479B'),
('83','	一种KRASG12D抑制剂的可药用盐、晶型及其制备方法','发明专利','公开','赵守莉','CN118139626A'),
('83','ADAMTS抑制剂、其制备方法和医药用途','发明专利','公开','吴婷','CN118108853A'),
('83','一种人胰岛素或其类似物的酰化衍生物','发明专利','公开','贾敏强','CN118176198A'),
('83','抗TROP-2抗体-依喜替康类似物偶联物及其医药用途','发明专利','公开','廖成','CN115052596B'),
('84','	稠合二环类衍生物、其制备方法及其在医药上的应用','发明专利','公开','曹其来','CN118234726A'),
('84','含氮的四环化合物、其制备方法及其在医药上的应用','发明专利','公开','宁威','CN114846021B'),
('84','抗ICOSL抗体融合蛋白及用途','发明专利','公开','梁帅怡','CN115605479B'),
('84','稠合环类化合物、其制备方法及其在医药上的应用','发明专利','公开','伍兹','CN118055928A'),
('84','一种稠合吡啶环衍生物的可药用盐、晶型及其制备方法','发明专利','公开','理查德','CN118176187A'),
('85','	一种PI3K抑制剂与BTK抑制剂在制备治疗淋巴瘤的药物中的用途','发明专利','公开','','CN118201613A'),
('85','CD47/4-1BB结合蛋白及其医药用途','发明专利','公开','','CN117986262A'),
('85','取代的吡唑并杂芳基类化合物、其制备方法及其在医药上的应用','发明专利','公开','廖成','CN113121639B'),
('85','一种艾日布林衍生物的制备方法','发明专利','公开','林侃','CN117940410A'),
('85','吡啶酮类化合物、其制备方法及其在医药上的应用','发明专利','公开','林源','CN118103359A'),
('87','一种苯并呋喃衍生物的制备方法','发明专利','公开','王宝辉','CN118043051A'),
('87','澳瑞他汀类似物及其偶联物、其制备方法及其应用','发明专利','公开','曹志亮','CN113121639B'),
('87','吡啶酮并嘧啶类衍生物、其制备方法及其在医药上的应用','发明专利','公开','孙飘扬','CN118084917A'),
('88','一种c-MetADC在制备治疗c-Met激酶抑制剂耐药的疾病的药物中的用途','发明专利','公开','张连山','CN118005655A'),
('88','TLR激动剂与免疫检查点抑制剂联合在制备治疗肿瘤的药物中的用途','发明专利','公开','蒋家骅','CN117946240A'),
('88','含氮的四环化合物、其制备方法及其在医药上的应用','发明专利','公开','宁威','CN114846021B'),
('89','抗ICOSL抗体融合蛋白及用途','发明专利','公开','梁帅怡','CN115605479B'),
('89','稠合环类化合物、其制备方法及其在医药上的应用','发明专利','公开','伍兹','CN118055928A'),
('89','一种稠合吡啶环衍生物的可药用盐、晶型及其制备方法','发明专利','公开','理查德','CN118176187A'),
('90','	一种PI3K抑制剂与BTK抑制剂在制备治疗淋巴瘤的药物中的用途','发明专利','公开','','CN118201613A'),
('90','CD47/4-1BB结合蛋白及其医药用途','发明专利','公开','','CN117986262A'),
('90','取代的吡唑并杂芳基类化合物、其制备方法及其在医药上的应用','发明专利','公开','廖成','CN113121639B'),
('90','一种艾日布林衍生物的制备方法','发明专利','公开','林侃','CN117940410A'),
('91','吡啶酮类化合物、其制备方法及其在医药上的应用','发明专利','公开','林源','CN118103359A'),
('91','一种苯并呋喃衍生物的制备方法','发明专利','公开','王宝辉','CN118043051A'),
('91','澳瑞他汀类似物及其偶联物、其制备方法及其应用','发明专利','公开','曹志亮','CN113121639B'),
('92','吡啶酮并嘧啶类衍生物、其制备方法及其在医药上的应用','发明专利','公开','孙飘扬','CN118084917A'),
('92','一种c-MetADC在制备治疗c-Met激酶抑制剂耐药的疾病的药物中的用途','发明专利','公开','张连山','CN118005655A'),
('92','TLR激动剂与免疫检查点抑制剂联合在制备治疗肿瘤的药物中的用途','发明专利','公开','蒋家骅','CN117946240A'),
('93','抗TROP-2抗体-依喜替康类似物偶联物及其医药用途','发明专利','公开','廖成','CN115052596B');

INSERT INTO patent(
enterprise_id,
patent_name,
patent_type,
patent_status,
inventor,
configuration) VALUES
('102','一种功率变换器及电源系统','发明专利','公开','陶高周','CN308696140S'),
('102','电池自放电筛选方法、装置、系统和计算机设备','发明专利','公开','陕芳芳','CN118103359A'),
('102','直流电压输出切换电路、切换方法和充电桩功率模块','发明专利','公开','时晓蕾','CN118201613A'),
('102','一种飞跨电容型多电平电路及故障容错控制方法','发明专利','公开','	杨善文','CN113121639B'),
('103','一种电压测量方法及其应用装置','发明专利','公开','李带娣','CN113121639B	'),
('103','电气设备','发明专利','公开','王西江','CN118005655A'),
('103','一种半实物仿真测试系统及方法','发明专利','公开','王宝辉	','CN115052596B'),
('103','用于户外柜的排尘结构及电气设备','发明专利','公开','廖成','CN118198988A'),
('103','防尘装置及电气设备','发明专利','公开','任天一','CN118198988A'),
('103','光铝片结构、顶盖组件、电池以及储能设备','发明专利','公开','徐江涛','CN118209774A'),
('104','下模组件及具有其的热压压合装置','发明专利','公开','何少岩','CN308695890S'),
('104','一种功率变换器及电源系统','发明专利','公开','陶高周','CN308696140S'),
('104','电池自放电筛选方法、装置、系统和计算机设备','发明专利','公开','陕芳芳','CN118103359A'),
('104','直流电压输出切换电路、切换方法和充电桩功率模块','发明专利','公开','时晓蕾','CN118201613A'),
('105','一种飞跨电容型多电平电路及故障容错控制方法','发明专利','公开','	杨善文','CN113121639B'),
('105','一种电压测量方法及其应用装置','发明专利','公开','李带娣','CN113121639B	'),
('105','电气设备','发明专利','公开','王西江','CN118005655A'),
('105','一种半实物仿真测试系统及方法','发明专利','公开','王宝辉	','CN115052596B'),
('106','用于户外柜的排尘结构及电气设备','发明专利','公开','廖成','CN118198988A'),
('106','防尘装置及电气设备','发明专利','公开','任天一','CN118198988A'),
('106','光铝片结构、顶盖组件、电池以及储能设备','发明专利','公开','徐江涛','CN118209774A'),
('106','下模组件及具有其的热压压合装置','发明专利','公开','何少岩','CN308695890S'),
('107','一种功率变换器及电源系统','发明专利','公开','陶高周','CN308696140S'),
('107','电池自放电筛选方法、装置、系统和计算机设备','发明专利','公开','陕芳芳','CN118103359A'),
('107','直流电压输出切换电路、切换方法和充电桩功率模块','发明专利','公开','时晓蕾','CN118201613A'),
('108','一种飞跨电容型多电平电路及故障容错控制方法','发明专利','公开','	杨善文','CN113121639B'),
('108','一种电压测量方法及其应用装置','发明专利','公开','李带娣','CN113121639B	'),
('108','电气设备','发明专利','公开','王西江','CN118005655A'),
('108','一种半实物仿真测试系统及方法','发明专利','公开','王宝辉	','CN115052596B'),
('109','用于户外柜的排尘结构及电气设备','发明专利','公开','廖成','CN118198988A'),
('109','防尘装置及电气设备','发明专利','公开','任天一','CN118198988A'),
('109','光铝片结构、顶盖组件、电池以及储能设备','发明专利','公开','徐江涛','CN118209774A'),
('109','下模组件及具有其的热压压合装置','发明专利','公开','何少岩','CN308695890S'),
('110','一种功率变换器及电源系统','发明专利','公开','陶高周','CN308696140S'),
('110','电池自放电筛选方法、装置、系统和计算机设备','发明专利','公开','陕芳芳','CN118103359A'),
('110','直流电压输出切换电路、切换方法和充电桩功率模块','发明专利','公开','时晓蕾','CN118201613A'),
('110','一种飞跨电容型多电平电路及故障容错控制方法','发明专利','公开','	杨善文','CN113121639B'),
('111','一种电压测量方法及其应用装置','发明专利','公开','李带娣','CN113121639B'),
('111','电气设备','发明专利','公开','王西江','CN118005655A'),
('111','一种半实物仿真测试系统及方法','发明专利','公开','王宝辉	','CN115052596B'),
('112','用于户外柜的排尘结构及电气设备','发明专利','公开','廖成','CN118198988A'),
('112','防尘装置及电气设备','发明专利','公开','任天一','CN118198988A'),
('112','光铝片结构、顶盖组件、电池以及储能设备','发明专利','公开','徐江涛','CN118209774A'),
('113','下模组件及具有其的热压压合装置','发明专利','公开','何少岩','CN308695890S'),
('113','一种功率变换器及电源系统','发明专利','公开','陶高周','CN308696140S'),
('113','电池自放电筛选方法、装置、系统和计算机设备','发明专利','公开','陕芳芳','CN118103359A'),
('114','直流电压输出切换电路、切换方法和充电桩功率模块','发明专利','公开','时晓蕾','CN118201613A'),
('114','一种飞跨电容型多电平电路及故障容错控制方法','发明专利','公开','	杨善文','CN113121639B'),
('114','一种电压测量方法及其应用装置','发明专利','公开','李带娣','CN113121639B	'),
('115','一种功率变换器及电源系统','发明专利','公开','陶高周','CN308696140S'),
('115','电池自放电筛选方法、装置、系统和计算机设备','发明专利','公开','陕芳芳','CN118103359A'),
('115','直流电压输出切换电路、切换方法和充电桩功率模块','发明专利','公开','时晓蕾','CN118201613A'),
('115','一种飞跨电容型多电平电路及故障容错控制方法','发明专利','公开','	杨善文','CN113121639B'),
('116','一种电压测量方法及其应用装置','发明专利','公开','李带娣','CN113121639B	'),
('116','电气设备','发明专利','公开','王西江','CN118005655A'),
('116','一种半实物仿真测试系统及方法','发明专利','公开','王宝辉	','CN115052596B'),
('117','用于户外柜的排尘结构及电气设备','发明专利','公开','廖成','CN118198988A'),
('117','防尘装置及电气设备','发明专利','公开','任天一','CN118198988A'),
('118','光铝片结构、顶盖组件、电池以及储能设备','发明专利','公开','徐江涛','CN118209774A'),
('118','下模组件及具有其的热压压合装置','发明专利','公开','何少岩','CN308695890S'),
('119','一种功率变换器及电源系统','发明专利','公开','陶高周','CN308696140S'),
('119','电池自放电筛选方法、装置、系统和计算机设备','发明专利','公开','陕芳芳','CN118103359A'),
('119','直流电压输出切换电路、切换方法和充电桩功率模块','发明专利','公开','时晓蕾','CN118201613A'),
('120','一种飞跨电容型多电平电路及故障容错控制方法','发明专利','公开','	杨善文','CN113121639B'),
('120','一种电压测量方法及其应用装置','发明专利','公开','李带娣','CN113121639B	'),
('120','一种飞跨电容型多电平电路及故障容错控制方法','发明专利','公开','	杨善文','CN113121639B'),
('121','一种电压测量方法及其应用装置','发明专利','公开','李带娣','CN113121639B'),
('121','电气设备','发明专利','公开','王西江','CN118005655A'),
('121','一种半实物仿真测试系统及方法','发明专利','公开','王宝辉	','CN115052596B'),
('122','用于户外柜的排尘结构及电气设备','发明专利','公开','廖成','CN118198988A'),
('122','防尘装置及电气设备','发明专利','公开','任天一','CN118198988A'),
('122','光铝片结构、顶盖组件、电池以及储能设备','发明专利','公开','徐江涛','CN118209774A'),
('123','下模组件及具有其的热压压合装置','发明专利','公开','何少岩','CN308695890S'),
('123','一种功率变换器及电源系统','发明专利','公开','陶高周','CN308696140S'),
('123','电池自放电筛选方法、装置、系统和计算机设备','发明专利','公开','陕芳芳','CN118103359A'),
('124','直流电压输出切换电路、切换方法和充电桩功率模块','发明专利','公开','时晓蕾','CN118201613A'),
('124','一种飞跨电容型多电平电路及故障容错控制方法','发明专利','公开','	杨善文','CN113121639B'),
('125','一种功率变换器及电源系统','发明专利','公开','陶高周','CN308696140S'),
('125','电池自放电筛选方法、装置、系统和计算机设备','发明专利','公开','陕芳芳','CN118103359A'),
('125','直流电压输出切换电路、切换方法和充电桩功率模块','发明专利','公开','时晓蕾','CN118201613A'),
('125','一种飞跨电容型多电平电路及故障容错控制方法','发明专利','公开','	杨善文','CN113121639B'),
('126','一种电压测量方法及其应用装置','发明专利','公开','李带娣','CN113121639B	'),
('126','电气设备','发明专利','公开','王西江','CN118005655A'),
('126','一种半实物仿真测试系统及方法','发明专利','公开','王宝辉	','CN115052596B'),
('127','用于户外柜的排尘结构及电气设备','发明专利','公开','廖成','CN118198988A'),
('127','防尘装置及电气设备','发明专利','公开','任天一','CN118198988A'),
('128','光铝片结构、顶盖组件、电池以及储能设备','发明专利','公开','徐江涛','CN118209774A'),
('128','下模组件及具有其的热压压合装置','发明专利','公开','何少岩','CN308695890S'),
('129','一种功率变换器及电源系统','发明专利','公开','陶高周','CN308696140S'),
('129','电池自放电筛选方法、装置、系统和计算机设备','发明专利','公开','陕芳芳','CN118103359A'),
('129','直流电压输出切换电路、切换方法和充电桩功率模块','发明专利','公开','时晓蕾','CN118201613A');

CREATE TABLE tag (
tag_id INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
    enterprise_id INT NOT NULL,
    tag VARCHAR(255) NOT NULL

);

INSERT INTO tag (
enterprise_id,
tag) VALUES
('1','高新技术企业'),
('1','技术创新示范企业'),
('1','企业技术中心'),
('1','A级纳税人'),
('1','《财富》中国500强'),
('2','主板定向增发'),
('2','IPO后'),
('2','国有企业'),
('2','品牌项目'),
('2','高新技术企业'),
('3','先进企业'),
('3','科技小巨人企业'),
('3','技术先进型服务企业'),
('3','民营科技企业'),
('3','B级纳税人'),
('5','主板定向增发'),
('5','企业技术中心'),
('5','A级纳税人'),
('5','《财富》中国500强'),
('6','主板定向增发'),
('6','IPO后'),
('6','国有企业'),
('7','品牌项目'),
('7','民营企业'),
('7','先进企业'),
('8','B级纳税人'),
('8','主板定向增发'),
('8','企业技术中心'),
('8','A级纳税人'),
('9','《财富》中国500强'),
('9','主板定向增发'),
('9','IPO后'),
('9','国有企业'),
('10','品牌项目'),
('11','主板定向增发'),
('12','企业技术中心'),
('13','A级纳税人'),
('14','《财富》中国500强'),
('15','主板定向增发'),
('16','IPO后'),
('16','国有企业'),
('16','企业技术中心'),
('16','A级纳税人'),
('17','国有企业'),
('17','品牌项目'),
('17','高新技术企业'),
('17','先进企业'),
('18','科技小巨人企业'),
('18','技术先进型服务企业'),
('18','民营企业'),
('18','先进企业'),
('18','B级纳税人'),
('19','主板定向增发'),
('19','品牌项目'),
('19','高新技术企业'),
('19','先进企业'),
('20','主板定向增发'),
('20','IPO后'),
('20','企业技术中心'),
('20','A级纳税人'),
('21','高新技术企业'),
('21','技术创新示范企业'),
('21','企业技术中心'),
('21','A级纳税人'),
('21','《财富》中国500强'),
('22','主板定向增发'),
('22','IPO后'),
('22','国有企业'),
('22','品牌项目'),
('22','高新技术企业'),
('23','先进企业'),
('23','科技小巨人企业'),
('23','技术先进型服务企业'),
('23','民营科技企业'),
('23','B级纳税人'),
('25','主板定向增发'),
('25','企业技术中心'),
('25','A级纳税人'),
('25','《财富》中国500强'),
('26','主板定向增发'),
('26','IPO后'),
('26','国有企业'),
('27','品牌项目'),
('27','民营企业'),
('27','先进企业'),
('28','B级纳税人'),
('28','主板定向增发'),
('28','企业技术中心'),
('28','A级纳税人'),
('29','《财富》中国500强'),
('29','主板定向增发'),
('29','IPO后'),
('29','国有企业'),
('30','品牌项目'),
('31','主板定向增发'),
('32','企业技术中心'),
('33','A级纳税人'),
('34','《财富》中国500强'),
('35','主板定向增发'),
('36','IPO后'),
('36','国有企业'),
('36','企业技术中心'),
('36','A级纳税人'),
('37','国有企业'),
('37','品牌项目'),
('37','高新技术企业'),
('37','先进企业'),
('38','科技小巨人企业'),
('38','技术先进型服务企业'),
('38','民营企业'),
('38','先进企业'),
('38','B级纳税人'),
('39','主板定向增发'),
('39','品牌项目'),
('39','高新技术企业'),
('39','先进企业'),
('40','主板定向增发'),
('40','IPO后'),
('40','企业技术中心'),
('40','A级纳税人'),
('41','高新技术企业'),
('41','技术创新示范企业'),
('41','企业技术中心'),
('41','A级纳税人'),
('41','《财富》中国500强'),
('42','主板定向增发'),
('42','IPO后'),
('42','国有企业'),
('42','品牌项目'),
('42','高新技术企业'),
('43','先进企业'),
('43','科技小巨人企业'),
('43','技术先进型服务企业'),
('43','民营科技企业'),
('43','B级纳税人'),
('45','主板定向增发'),
('45','企业技术中心'),
('45','A级纳税人'),
('45','《财富》中国500强'),
('46','主板定向增发'),
('46','IPO后'),
('46','国有企业'),
('47','品牌项目'),
('47','民营企业'),
('47','先进企业'),
('48','B级纳税人'),
('48','主板定向增发'),
('48','企业技术中心'),
('48','A级纳税人'),
('49','《财富》中国500强'),
('49','主板定向增发'),
('49','IPO后'),
('49','国有企业'),
('50','品牌项目'),
('51','主板定向增发'),
('52','企业技术中心'),
('53','A级纳税人'),
('54','《财富》中国500强'),
('55','主板定向增发'),
('56','IPO后'),
('56','国有企业'),
('56','企业技术中心'),
('56','A级纳税人'),
('57','国有企业'),
('57','品牌项目'),
('57','高新技术企业'),
('57','先进企业'),
('58','科技小巨人企业'),
('58','技术先进型服务企业'),
('58','民营企业'),
('58','先进企业'),
('58','B级纳税人'),
('59','主板定向增发'),
('59','品牌项目'),
('59','高新技术企业'),
('59','先进企业'),
('60','主板定向增发'),
('60','IPO后'),
('60','企业技术中心'),
('60','A级纳税人'),
('61','高新技术企业'),
('61','技术创新示范企业'),
('61','企业技术中心'),
('61','A级纳税人'),
('61','《财富》中国500强'),
('62','主板定向增发'),
('62','IPO后'),
('62','国有企业'),
('62','品牌项目'),
('62','高新技术企业'),
('63','先进企业'),
('63','科技小巨人企业'),
('63','技术先进型服务企业'),
('63','民营科技企业'),
('63','B级纳税人'),
('65','主板定向增发'),
('65','企业技术中心'),
('65','A级纳税人'),
('65','《财富》中国500强'),
('66','主板定向增发'),
('66','IPO后'),
('66','国有企业'),
('67','品牌项目'),
('67','民营企业'),
('67','先进企业'),
('68','B级纳税人'),
('68','主板定向增发'),
('68','企业技术中心'),
('68','A级纳税人'),
('69','《财富》中国500强'),
('69','主板定向增发'),
('69','IPO后'),
('69','国有企业'),
('60','品牌项目'),
('71','主板定向增发'),
('72','企业技术中心'),
('73','A级纳税人'),
('74','《财富》中国500强'),
('75','主板定向增发'),
('76','IPO后'),
('76','国有企业'),
('76','企业技术中心'),
('76','A级纳税人'),
('77','国有企业'),
('77','品牌项目'),
('77','高新技术企业'),
('77','先进企业'),
('78','科技小巨人企业'),
('78','技术先进型服务企业'),
('78','民营企业'),
('78','先进企业'),
('78','B级纳税人'),
('79','主板定向增发'),
('79','品牌项目'),
('79','高新技术企业'),
('79','先进企业'),
('80','主板定向增发'),
('80','IPO后'),
('80','企业技术中心'),
('80','A级纳税人'),
('81','高新技术企业'),
('81','技术创新示范企业'),
('81','企业技术中心'),
('81','A级纳税人'),
('81','《财富》中国500强'),
('82','主板定向增发'),
('82','IPO后'),
('82','国有企业'),
('82','品牌项目'),
('82','高新技术企业'),
('83','先进企业'),
('83','科技小巨人企业'),
('83','技术先进型服务企业'),
('83','民营科技企业'),
('83','B级纳税人'),
('85','主板定向增发'),
('85','企业技术中心'),
('85','A级纳税人'),
('85','《财富》中国500强'),
('86','主板定向增发'),
('86','IPO后'),
('86','国有企业'),
('87','品牌项目'),
('87','民营企业'),
('87','先进企业'),
('88','B级纳税人'),
('88','主板定向增发'),
('88','企业技术中心'),
('88','A级纳税人'),
('89','《财富》中国500强'),
('89','主板定向增发'),
('89','IPO后'),
('89','国有企业'),
('90','品牌项目'),
('91','主板定向增发'),
('92','企业技术中心'),
('93','A级纳税人'),
('94','《财富》中国500强'),
('95','主板定向增发'),
('96','IPO后'),
('96','国有企业'),
('96','企业技术中心'),
('96','A级纳税人'),
('97','国有企业'),
('97','品牌项目'),
('97','高新技术企业'),
('97','先进企业'),
('98','科技小巨人企业'),
('98','技术先进型服务企业'),
('98','民营企业'),
('98','先进企业'),
('98','B级纳税人'),
('99','主板定向增发'),
('99','品牌项目'),
('99','高新技术企业'),
('99','先进企业'),
('100','主板定向增发'),
('100','IPO后'),
('100','企业技术中心'),
('100','A级纳税人'),
('101','高新技术企业'),
('102','技术创新示范企业'),
('101','企业技术中心'),
('101','A级纳税人'),
('101','《财富》中国500强'),
('102','主板定向增发'),
('102','IPO后'),
('102','国有企业'),
('102','品牌项目'),
('102','高新技术企业'),
('103','先进企业'),
('103','科技小巨人企业'),
('103','技术先进型服务企业'),
('103','民营科技企业'),
('103','B级纳税人'),
('105','主板定向增发'),
('105','企业技术中心'),
('105','A级纳税人'),
('105','《财富》中国500强'),
('106','主板定向增发'),
('106','IPO后'),
('106','国有企业'),
('107','品牌项目'),
('107','民营企业'),
('107','先进企业'),
('108','B级纳税人'),
('108','主板定向增发'),
('108','企业技术中心'),
('108','A级纳税人'),
('109','《财富》中国500强'),
('109','主板定向增发'),
('109','IPO后'),
('109','国有企业'),
('110','品牌项目'),
('111','主板定向增发'),
('112','企业技术中心'),
('113','A级纳税人'),
('114','《财富》中国500强'),
('115','主板定向增发'),
('116','IPO后'),
('116','国有企业'),
('116','企业技术中心'),
('116','A级纳税人'),
('117','国有企业'),
('117','品牌项目'),
('117','高新技术企业'),
('118','先进企业'),
('118','科技小巨人企业'),
('118','技术先进型服务企业'),
('118','民营企业'),
('118','先进企业'),
('118','B级纳税人'),
('119','主板定向增发'),
('119','品牌项目'),
('119','高新技术企业'),
('119','先进企业'),
('120','主板定向增发'),
('121','IPO后'),
('121','企业技术中心'),
('121','A级纳税人');