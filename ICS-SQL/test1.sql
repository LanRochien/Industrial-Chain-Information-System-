CREATE TABLE Industry (-- 创建Industry表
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
INSERT INTO Industry ( industry_name, industrychain_division, industrychain_id )
VALUES-- 构建Industry表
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
packaging_project VARCHAR ( 255 ) NOT NULL 
);
 


CREATE TRIGGER INS_enterprise_patent -- 计算企业专利总数
AFTER INSERT ON enterprise_basic
FOR EACH ROW
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE industry_id_temp INT;
    DECLARE industry_patents_total INT;

    WHILE i <= 47 DO
        -- 获取行业ID
        SELECT industry_id INTO industry_id_temp FROM Industry WHERE industry_id = i;
        -- 计算该行业的专利总数
        SELECT IFNULL(SUM(CAST(enterprise_patent AS UNSIGNED)), 0) INTO industry_patents_total
        FROM Industry_enterprise
        JOIN enterprise_basic ON Industry_enterprise.enterprise_id = enterprise_basic.enterprise_id
        WHERE Industry_enterprise.industry_id = i;
        -- 更新行业表中的专利总数
        UPDATE Industry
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
        SELECT industry_id INTO industry_id_temp FROM Industry WHERE industry_id = i;
        -- 计算该行业的专利总数
        SELECT IFNULL(SUM(CAST(enterprise_output AS UNSIGNED)), 0) INTO industry_output_total
        FROM Industry_enterprise
        JOIN enterprise_basic ON Industry_enterprise.enterprise_id = enterprise_basic.enterprise_id
        WHERE Industry_enterprise.industry_id = i;
        -- 更新行业表中的专利总数
        UPDATE Industry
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
        SELECT industry_id INTO industry_id_temp FROM Industry WHERE industry_id = i;
        -- 计算该行业的专利总数
        SELECT IFNULL(SUM(CAST(enterprise_performance AS UNSIGNED)), 0) INTO industry_performance_total
        FROM Industry_enterprise
        JOIN enterprise_basic ON Industry_enterprise.enterprise_id = enterprise_basic.enterprise_id
        WHERE Industry_enterprise.industry_id = i;
        -- 更新行业表中的专利总数
        UPDATE Industry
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
        SELECT industry_id INTO industry_id_temp FROM Industry WHERE industry_id = i;
        -- 计算该行业的专利总数
        SELECT IFNULL(SUM(CAST(enterprise_marketvalue AS UNSIGNED)), 0) INTO industry_marketvalue_total
        FROM Industry_enterprise
        JOIN enterprise_basic ON Industry_enterprise.enterprise_id = enterprise_basic.enterprise_id
        WHERE Industry_enterprise.industry_id = i;
        -- 更新行业表中的专利总数
        UPDATE Industry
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
        SELECT industry_id INTO industry_id_temp FROM Industry WHERE industry_id = i;
        -- 计算该行业的专利总数
        SELECT IFNULL(COUNT(*),0) INTO industry_enterprise_total
        FROM Industry_enterprise
        JOIN enterprise_basic ON Industry_enterprise.enterprise_id = enterprise_basic.enterprise_id
        WHERE Industry_enterprise.industry_id = i;
        -- 更新行业表中的专利总数
        UPDATE Industry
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
        SELECT industry_id INTO industry_id_temp FROM Industry WHERE industry_id = i;
        -- 计算该行业的专利总数
        SELECT IFNULL(SUM(CAST(enterprise_patent AS UNSIGNED)), 0) INTO industry_patents_total
        FROM Industry_enterprise
        JOIN enterprise_basic ON Industry_enterprise.enterprise_id = enterprise_basic.enterprise_id
        WHERE Industry_enterprise.industry_id = i;
        -- 更新行业表中的专利总数
        UPDATE Industry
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
        SELECT industry_id INTO industry_id_temp FROM Industry WHERE industry_id = i;
        -- 计算该行业的专利总数
        SELECT IFNULL(SUM(CAST(enterprise_output AS UNSIGNED)), 0) INTO industry_output_total
        FROM Industry_enterprise
        JOIN enterprise_basic ON Industry_enterprise.enterprise_id = enterprise_basic.enterprise_id
        WHERE Industry_enterprise.industry_id = i;
        -- 更新行业表中的专利总数
        UPDATE Industry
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
        SELECT industry_id INTO industry_id_temp FROM Industry WHERE industry_id = i;
        -- 计算该行业的专利总数
        SELECT IFNULL(SUM(CAST(enterprise_performance AS UNSIGNED)), 0) INTO industry_performance_total
        FROM Industry_enterprise
        JOIN enterprise_basic ON Industry_enterprise.enterprise_id = enterprise_basic.enterprise_id
        WHERE Industry_enterprise.industry_id = i;
        -- 更新行业表中的专利总数
        UPDATE Industry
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
        SELECT industry_id INTO industry_id_temp FROM Industry WHERE industry_id = i;
        -- 计算该行业的专利总数
        SELECT IFNULL(SUM(CAST(enterprise_marketvalue AS UNSIGNED)), 0) INTO industry_marketvalue_total
        FROM Industry_enterprise
        JOIN enterprise_basic ON Industry_enterprise.enterprise_id = enterprise_basic.enterprise_id
        WHERE Industry_enterprise.industry_id = i;
        -- 更新行业表中的专利总数
        UPDATE Industry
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
        SELECT industry_id INTO industry_id_temp FROM Industry WHERE industry_id = i;
        -- 计算该行业的专利总数
        SELECT IFNULL(COUNT(*), 0) INTO industry_enterprise_total
        FROM Industry_enterprise
        JOIN enterprise_basic ON Industry_enterprise.enterprise_id = enterprise_basic.enterprise_id
        WHERE Industry_enterprise.industry_id = i;
        -- 更新行业表中的专利总数
        UPDATE Industry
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
packaging_project  
) VALUES
('368','6910','5600','18000','新阳半导体材料股份有限公司','021-57850066','info@sinyang.com.cn','www.sinyang.com.cn','上海市松江区思贤路3600号','王溯','是','经营范围 制造加工与电子科技、信息科技、半导体材料、航空航天材料有关的化学产品、设备产品及零配件,销售公司自产产品并提供相关技术咨询服务,从事与上述产品同类商品(特定商品除外)的进出口、批发业务及其它相关配套业务。'),
('48','3210','2800','9000','杰信半导体材料股份有限公司','18756904326','info@wlcsp.com/','http://113.106.185.98/','中国（上海）自由贸易试验区张江路230号','廖邦雄','否','塑料制品制造商。业务涵盖高密度集成电路引线框架、其他半导体引线框架、五金制品、电子制品、塑胶制品，非居住房地产租赁、货物进出口、技术进出口。'),
('271','2890','1860','14000','中环领先半导体材料有限公司','0516-87779435','zhlx@zhlxsemicon.com','http://www.gclsemi.cn/','徐州经济技术开发区鑫芯路1号','李清富','是','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售；技术研发、技术咨询服务；自营和代理各类商品及技术的进出口业务'),
('311','5401','3890','16700','中电科半导体材料有限公司','13722993810','cetcsemi@163.com','http://www.cetcsemi.com.cn','天津市河西区洞庭路26号','铁斌','是','半导体工业及航空工业用特种陶瓷、石英与金属材料制品'),
('120','4200','3700','15000','有研半导体材料有限公司','12567890023','youyan@gritek.com','www.youyan123.com.cn','山东省德州市天衢新区袁桥镇尚德八路3998号','王天','否','半导体材料及其他新材料的研发、生产、销售、贸易，及相关技术开发、转让和咨询服务。山东有研实施的“集成电路用大尺寸硅材料规模化生产项目”主要生产8英寸硅片和12英寸硅片等国家关键战略材料，项目投产后将有利于解决我国长期以来高端半导体硅材料基本依赖进口的问题，保障我国集成电路产业健康持续发展。项目建成后，将可辐射北京、天津、无锡、石家庄等我国重要电子信息产业基地'),
('430','7400','7291','25000','中芯国际集成电路制造（上海）有限公司','14809783342','125674@smics.com','http://www.smics.com/','中国（上海）自由贸易试验区张江路18号','刘训锋','是','向全球客户提供0.35微米到45/40纳米芯片代工与技术服务。除了中芯国际高端的制造 …
公司与世界级设计服务、智能模块、标准单元库以及EDA工具提供商建立了合作伙伴关系，为客户提供广泛且高灵活度的设计支持。公司装备了大陆最先进的光掩膜生产线，技术能力跨越0.5微米到45纳米。测试服务则针对逻辑电路、存储器、混合信号电路等多种芯片.');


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
packaging_project  
) VALUES
('238','6810','6700','12000','中微公司','18964790827','info@zhongwei.com.cn','http://www.zwbdics.com/','四川省成都金牛高新技术产业园区信息园西路81号1栋13层4号','蒋军','是','软件开发；工程和技术研究和试验发展；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；机械设备研发；机械设备租赁；租赁服务（不含许可类租赁服务）；计算机及通讯设备租赁；电力电子元器件销售；电力电子元器件制造；安防设备制造；安防设备销售；五金产品批发；电子元器件批发；五金产品零售；计算机软硬件及辅助设备批发；电线、电缆经营；五金产品研发；信息系统集成服务；集成电路设计；集成电路芯片设计及服务；集成电路芯片及产品销售；智能控制系统集成；电子元器件与机电组件设备销售；科技中介服务；信息技术'),
('258','4210','3200','11000','银隆新材料科技股份有限公司','19045340976','123@cdzwwt.com','http://www.cdzwwt.com','汕尾市区东冲路北段工业区','林为华','否','C photoresist、Packaging、LCD/TP photoresi、LED photoresist、Discrete Device以及KrF光刻胶、G-i line光刻胶等产品，应用于集成电路（IC）、发光二极管（LED）、分立器件、先进封装、微机电系统（MEMS）等领域。'),
('211','3700','2900','12500','昊华科技','17890981277','trulysemi@163.com','http://www.trulysemi.com/','陕西省西安市国家民用航天产业基地航天南路456号中国普天西安产业园研发楼1层U10738','陈昕','是','电子专用材料制造；电子专用材料销售；电子专用材料研发；化工产品销售（不含许可类化工产品）；专用化学产品销售（不含危险化学品）；包装材料及制品销售；气体、液体分离及纯净设备销售；货物进出口；进出口代理；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广。（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）许可项目：检验检测服务。'),
('311','3301','2890','11700','先导智能','18756904326','yy123@kempur.com','http://www.kempur.com/','北京市顺义区竺园路4号（天竺综合保税区）','董小翠','否','技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；信息技术咨询服务；信息系统集成服务；软件开发；软件销售；仪器仪表销售；计算机软硬件及辅助设备零售；智能无人飞行器销售；智能控制系统集成；电子测量仪器制造；电子产品销售；电力电子元器件销售。（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）')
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
packaging_project  
) VALUES
('260','4810','3700','12000','联芯科技','18909567809','oip@www.leadcoretech.com/
','http://www.leadcoretech.com/','中国（上海）自由贸易试验区明月路1258号','周文娟','是','电子产品、计算机软硬件、通信设备、集成电路专业领域内的技术开发、技术转让、技术咨询、技术服务、技术培训、技术承包、技术入股、技术中介，电子产品、通信设备、集成电路专业领域的产品研发、生产，电子产品、计算机软硬件、通信设备、集成电路的销售，从事货物进出口及技术进出口业务。'),
('218','4510','3900','11100','矽力杰','18976560989','kouf@silergy.com','http://www.silergy.com/','浙江省杭州市滨江区西兴街道联慧街6号','魏晨','是','集成电路设计；集成电路销售；集成电路芯片设计及服务；集成电路芯片及产品销售；电子产品销售；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；半导体分立器件销售；集成电路芯片及产品制造；集成电路制造；技术进出口；物业管理；非居住房地产租赁'),
('111','3590','2600','12010','华光科技股份有限公司','18765680989','inf@hginfo.com','http://www.gginfo.com/','西安市高新区科技路27号E阳国际11层','李伟','否','自动控制工程、计算机管理网络工程及可编程控制系统开发、生产、技术咨询、技术服务；工业控制仪表、计算机办公自动化设备、信息卡设备、通讯设备的开发；货物与技术的进出口业务经营'),
('231','3401','2890','12700','宝信软件股份有限公司','19098767890','info@baosight.com','http://www.baosight.com/','中国（上海）自由贸易试验区郭守敬路589号','夏学宋','是','半导体芯片和半导体器件研发、设计、生产、测试、销售、技术开发、技术转让、技术服务；自营和代理各类商品及技术的进出口业务（国家限定经营或禁止的除外）；电子、电气产品的销售。')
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
packaging_project  
) VALUES
('160','4110','3700','12000','中控自动化设备有限公司','18765680989','inf@hginfo.com','http://www.gginfo.com/','西安市高新区科技路27号E阳国际11层','李伟','否','自动控制工程、计算机管理网络工程及可编程控制系统开发、生产、技术咨询、技术服务；工业控制仪表、计算机办公自动化设备、信息卡设备、通讯设备的开发；货物与技术的进出口业务经营'),
('208','4231','3700','11100','新阳半导体材料股份有限公司','021-57850066','info@sinyang.com.cn','www.sinyang.com.cn','上海市松江区思贤路3600号
','王溯','是','经营范围 制造加工与电子科技、信息科技、半导体材料、航空航天材料有关的化学产品、设备产品及零配件,销售公司自产产品并提供相关技术咨询服务,从事与上述产品同类商品(特定商品除外)的进出口、批发业务及其它相关配套业务。'),
('141','3810','2800','12010','杰信半导体材料股份有限公司','18756904326','info@wlcsp.com/','http://113.106.185.98/','中国（上海）自由贸易试验区张江路230号','廖邦雄','否','塑料制品制造商。业务涵盖高密度集成电路引线框架、其他半导体引线框架、五金制品、电子制品、塑胶制品，非居住房地产租赁、货物进出口、技术进出口。'),
('230','3200','2690','11700','中环领先半导体材料有限公司','0516-87779435','zhlx@zhlxsemicon.com','http://www.gclsemi.cn/','徐州经济技术开发区鑫芯路1号','李清富','是','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售；技术研发、技术咨询服务；自营和代理各类商品及技术的进出口业务')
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
packaging_project  
) VALUES
('100','3110','2700','11080','有研半导体材料有限公司','12567890023','youyan@gritek.com','www.youyan123.com.cn','山东省德州市天衢新区袁桥镇尚德八路3998号','王天','否','半导体材料及其他新材料的研发、生产、销售、贸易，及相关技术开发、转让和咨询服务。山东有研实施的“集成电路用大尺寸硅材料规模化生产项目”主要生产8英寸硅片和12英寸硅片等国家关键战略材料，项目投产后将有利于解决我国长期以来高端半导体硅材料基本依赖进口的问题，保障我国集成电路产业健康持续发展。项目建成后，将可辐射北京、天津、无锡、石家庄等我国重要电子信息产业基地'),
('108','3231','2700','11030','中电科半导体材料有限公司','13722993810','cetcsemi@163.com','http://www.cetcsemi.com.cn','天津市河西区洞庭路26号','铁斌','是','半导体工业及航空工业用特种陶瓷、石英与金属材料制品'),
('101','3110','2500','11910','晶方科技','18909567809','oip@www.leadcoretech.com/','http://www.gginfo.com/','西安市高新区科技路27号E阳国际11层','李伟','否','自动控制工程、计算机管理网络工程及可编程控制系统开发、生产、技术咨询、技术服务；工业控制仪表、计算机办公自动化设备、信息卡设备、通讯设备的开发；货物与技术的进出口业务经营'),
('230','4200','3890','13100','协信精密制造有限公司','18909567809','info@sinyang.com.cn','www.cetcsemi.com','天津市河西区洞庭路26号','王天','是','技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；信息技术咨询服务；信息系统集成服务；软件开发；软件销售；仪器仪表销售；计算机软硬件及辅助设备零售；智能无人飞行器销售；智能控制系统集成；电子测量仪器制造；电子产品销售；电力电子元器件销售。');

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
packaging_project  
) VALUES
('8','610','60','2000','新阳半导体材料股份有限公司','021-57850066','info@sinyang.com.cn','www.sinyang.com.cn','上海市松江区思贤路3600号','王溯','是','经营范围 制造加工与电子科技、信息科技、半导体材料、航空航天材料有关的化学产品、设备产品及零配件,销售公司自产产品并提供相关技术咨询服务,从事与上述产品同类商品(特定商品除外)的进出口、批发业务及其它相关配套业务。'),
('4','100','3','900','杰信半导体材料股份有限公司','18756904326','info@wlcsp.com/','http://113.106.185.98/','中国（上海）自由贸易试验区张江路230号','廖邦雄','否','塑料制品制造商。业务涵盖高密度集成电路引线框架、其他半导体引线框架、五金制品、电子制品、塑胶制品，非居住房地产租赁、货物进出口、技术进出口。'),
('2','90','26','1000','中环领先半导体材料有限公司','0516-87779435','zhlx@zhlxsemicon.com','http://www.gclsemi.cn/','徐州经济技术开发区鑫芯路1号','李清富','是','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售；技术研发、技术咨询服务；自营和代理各类商品及技术的进出口业务'),
('3','51','4','700','中电科半导体材料有限公司','13722993810','cetcsemi@163.com','http://www.cetcsemi.com.cn','天津市河西区洞庭路26号','铁斌','是','半导体工业及航空工业用特种陶瓷、石英与金属材料制品'),
('10','42','3','100','有研半导体材料有限公司','12567890023','youyan@gritek.com','www.youyan123.com.cn','山东省德州市天衢新区袁桥镇尚德八路3998号','王天','否','半导体材料及其他新材料的研发、生产、销售、贸易，及相关技术开发、转让和咨询服务。山东有研实施的“集成电路用大尺寸硅材料规模化生产项目”主要生产8英寸硅片和12英寸硅片等国家关键战略材料，项目投产后将有利于解决我国长期以来高端半导体硅材料基本依赖进口的问题，保障我国集成电路产业健康持续发展。项目建成后，将可辐射北京、天津、无锡、石家庄等我国重要电子信息产业基地'),
('4','70','21','250','中芯国际集成电路制造（上海）有限公司','14809783342','125674@smics.com','http://www.smics.com/','中国（上海）自由贸易试验区张江路18号','刘训锋','是','向全球客户提供0.35微米到45/40纳米芯片代工与技术服务。除了中芯国际高端的制造 …
公司与世界级设计服务、智能模块、标准单元库以及EDA工具提供商建立了合作伙伴关系，为客户提供广泛且高灵活度的设计支持。公司装备了大陆最先进的光掩膜生产线，技术能力跨越0.5微米到45纳米。测试服务则针对逻辑电路、存储器、混合信号电路等多种芯片.');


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
packaging_project  
) VALUES
('8','60','7','100','中微公司','18964790827','info@zhongwei.com.cn','http://www.zwbdics.com/','四川省成都金牛高新技术产业园区信息园西路81号1栋13层4号','蒋军','是','软件开发；工程和技术研究和试验发展；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；机械设备研发；机械设备租赁；租赁服务（不含许可类租赁服务）；计算机及通讯设备租赁；电力电子元器件销售；电力电子元器件制造；安防设备制造；安防设备销售；五金产品批发；电子元器件批发；五金产品零售；计算机软硬件及辅助设备批发；电线、电缆经营；五金产品研发；信息系统集成服务；集成电路设计；集成电路芯片设计及服务；集成电路芯片及产品销售；智能控制系统集成；电子元器件与机电组件设备销售；科技中介服务；信息技术'),
('8','40','3','100','银隆新材料科技股份有限公司','19045340976','123@cdzwwt.com','http://www.cdzwwt.com','汕尾市区东冲路北段工业区','林为华','否','C photoresist、Packaging、LCD/TP photoresi、LED photoresist、Discrete Device以及KrF光刻胶、G-i line光刻胶等产品，应用于集成电路（IC）、发光二极管（LED）、分立器件、先进封装、微机电系统（MEMS）等领域。'),
('1','370','3','125','昊华科技','17890981277','trulysemi@163.com','http://www.trulysemi.com/','陕西省西安市国家民用航天产业基地航天南路456号中国普天西安产业园研发楼1层U10738','陈昕','是','电子专用材料制造；电子专用材料销售；电子专用材料研发；化工产品销售（不含许可类化工产品）；专用化学产品销售（不含危险化学品）；包装材料及制品销售；气体、液体分离及纯净设备销售；货物进出口；进出口代理；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广。（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）许可项目：检验检测服务。'),
('3','301','30','100','先导智能','18756904326','yy123@kempur.com','http://www.kempur.com/','北京市顺义区竺园路4号（天竺综合保税区）','董小翠','否','技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；信息技术咨询服务；信息系统集成服务；软件开发；软件销售；仪器仪表销售；计算机软硬件及辅助设备零售；智能无人飞行器销售；智能控制系统集成；电子测量仪器制造；电子产品销售；电力电子元器件销售。（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）')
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
packaging_project  
) VALUES
('2','810','70','1200','联芯科技','18909567809','oip@www.leadcoretech.com/
','http://www.leadcoretech.com/','中国（上海）自由贸易试验区明月路1258号','周文娟','是','电子产品、计算机软硬件、通信设备、集成电路专业领域内的技术开发、技术转让、技术咨询、技术服务、技术培训、技术承包、技术入股、技术中介，电子产品、通信设备、集成电路专业领域的产品研发、生产，电子产品、计算机软硬件、通信设备、集成电路的销售，从事货物进出口及技术进出口业务。'),
('2','450','40','1110','矽力杰','18976560989','kouf@silergy.com','http://www.silergy.com/','浙江省杭州市滨江区西兴街道联慧街6号','魏晨','是','集成电路设计；集成电路销售；集成电路芯片设计及服务；集成电路芯片及产品销售；电子产品销售；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；半导体分立器件销售；集成电路芯片及产品制造；集成电路制造；技术进出口；物业管理；非居住房地产租赁'),
('1','359','30','1200','华光科技股份有限公司','18765680989','inf@hginfo.com','http://www.gginfo.com/','西安市高新区科技路27号E阳国际11层','李伟','否','自动控制工程、计算机管理网络工程及可编程控制系统开发、生产、技术咨询、技术服务；工业控制仪表、计算机办公自动化设备、信息卡设备、通讯设备的开发；货物与技术的进出口业务经营'),
('2','341','30','1200','宝信软件股份有限公司','19098767890','info@baosight.com','http://www.baosight.com/','中国（上海）自由贸易试验区郭守敬路589号','夏学宋','是','半导体芯片和半导体器件研发、设计、生产、测试、销售、技术开发、技术转让、技术服务；自营和代理各类商品及技术的进出口业务（国家限定经营或禁止的除外）；电子、电气产品的销售。')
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
packaging_project  
) VALUES
('1','410','30','1200','中控自动化设备有限公司','18765680989','inf@hginfo.com','http://www.gginfo.com/','西安市高新区科技路27号E阳国际11层','李伟','否','自动控制工程、计算机管理网络工程及可编程控制系统开发、生产、技术咨询、技术服务；工业控制仪表、计算机办公自动化设备、信息卡设备、通讯设备的开发；货物与技术的进出口业务经营'),
('8','431','30','100','新阳半导体材料股份有限公司','021-57850066','info@sinyang.com.cn','www.sinyang.com.cn','上海市松江区思贤路3600号
','王溯','是','经营范围 制造加工与电子科技、信息科技、半导体材料、航空航天材料有关的化学产品、设备产品及零配件,销售公司自产产品并提供相关技术咨询服务,从事与上述产品同类商品(特定商品除外)的进出口、批发业务及其它相关配套业务。'),
('11','310','20','1010','杰信半导体材料股份有限公司','18756904326','info@wlcsp.com/','http://113.106.185.98/','中国（上海）自由贸易试验区张江路230号','廖邦雄','否','塑料制品制造商。业务涵盖高密度集成电路引线框架、其他半导体引线框架、五金制品、电子制品、塑胶制品，非居住房地产租赁、货物进出口、技术进出口。'),
('3','200','20','1100','中环领先半导体材料有限公司','0516-87779435','zhlx@zhlxsemicon.com','http://www.gclsemi.cn/','徐州经济技术开发区鑫芯路1号','李清富','是','半导体硅片材料、化合物半导体材料、人工晶体材料、复合半导体材料及半导体器件的研发、生产、销售；技术研发、技术咨询服务；自营和代理各类商品及技术的进出口业务')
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
packaging_project  
) VALUES
('10','310','27','110','有研半导体材料有限公司','12567890023','youyan@gritek.com','www.youyan123.com.cn','山东省德州市天衢新区袁桥镇尚德八路3998号','王天','否','半导体材料及其他新材料的研发、生产、销售、贸易，及相关技术开发、转让和咨询服务。山东有研实施的“集成电路用大尺寸硅材料规模化生产项目”主要生产8英寸硅片和12英寸硅片等国家关键战略材料，项目投产后将有利于解决我国长期以来高端半导体硅材料基本依赖进口的问题，保障我国集成电路产业健康持续发展。项目建成后，将可辐射北京、天津、无锡、石家庄等我国重要电子信息产业基地'),
('10','321','24','1100','中电科半导体材料有限公司','13722993810','cetcsemi@163.com','http://www.cetcsemi.com.cn','天津市河西区洞庭路26号','铁斌','是','半导体工业及航空工业用特种陶瓷、石英与金属材料制品'),
('10','311','23','1101','晶方科技','18909567809','oip@www.leadcoretech.com/','http://www.gginfo.com/','西安市高新区科技路27号E阳国际11层','李伟','否','自动控制工程、计算机管理网络工程及可编程控制系统开发、生产、技术咨询、技术服务；工业控制仪表、计算机办公自动化设备、信息卡设备、通讯设备的开发；货物与技术的进出口业务经营'),
('23','420','32','1000','协信精密制造有限公司','18909567809','info@sinyang.com.cn','www.cetcsemi.com','天津市河西区洞庭路26号','王天','是','技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；信息技术咨询服务；信息系统集成服务；软件开发；软件销售；仪器仪表销售；计算机软硬件及辅助设备零售；智能无人飞行器销售；智能控制系统集成；电子测量仪器制造；电子产品销售；电力电子元器件销售。');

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
packaging_project  
) VALUES
('10','311','27','1080','有研半导体材料有限公司','12567890023','youyan@gritek.com','www.youyan123.com.cn','山东省德州市天衢新区袁桥镇尚德八路3998号','王天','否','半导体材料及其他新材料的研发、生产、销售、贸易，及相关技术开发、转让和咨询服务。山东有研实施的“集成电路用大尺寸硅材料规模化生产项目”主要生产8英寸硅片和12英寸硅片等国家关键战略材料，项目投产后将有利于解决我国长期以来高端半导体硅材料基本依赖进口的问题，保障我国集成电路产业健康持续发展。项目建成后，将可辐射北京、天津、无锡、石家庄等我国重要电子信息产业基地'),
('18','321','24','1103','中电科半导体材料有限公司','13722993810','cetcsemi@163.com','http://www.cetcsemi.com.cn','天津市河西区洞庭路26号','铁斌','是','半导体工业及航空工业用特种陶瓷、石英与金属材料制品'),
('11','311','23','1910','晶方科技','18909567809','oip@www.leadcoretech.com/','http://www.gginfo.com/','西安市高新区科技路27号E阳国际11层','李伟','否','自动控制工程、计算机管理网络工程及可编程控制系统开发、生产、技术咨询、技术服务；工业控制仪表、计算机办公自动化设备、信息卡设备、通讯设备的开发；货物与技术的进出口业务经营'),
('2','420','32','1000','协信精密制造有限公司','18909567809','info@sinyang.com.cn','www.cetcsemi.com','天津市河西区洞庭路26号','王天','是','技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；信息技术咨询服务；信息系统集成服务；软件开发；软件销售；仪器仪表销售；计算机软硬件及辅助设备零售；智能无人飞行器销售；智能控制系统集成；电子测量仪器制造；电子产品销售；电力电子元器件销售。');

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
packaging_project  
) VALUES
('8','610','67','1000','中微公司','18964790827','info@zhongwei.com.cn','http://www.zwbdics.com/','四川省成都金牛高新技术产业园区信息园西路81号1栋13层4号','蒋军','是','软件开发；工程和技术研究和试验发展；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；机械设备研发；机械设备租赁；租赁服务（不含许可类租赁服务）；计算机及通讯设备租赁；电力电子元器件销售；电力电子元器件制造；安防设备制造；安防设备销售；五金产品批发；电子元器件批发；五金产品零售；计算机软硬件及辅助设备批发；电线、电缆经营；五金产品研发；信息系统集成服务；集成电路设计；集成电路芯片设计及服务；集成电路芯片及产品销售；智能控制系统集成；电子元器件与机电组件设备销售；科技中介服务；信息技术'),
('2','210','32','1000','银隆新材料科技股份有限公司','19045340976','123@cdzwwt.com','http://www.cdzwwt.com','汕尾市区东冲路北段工业区','林为华','否','C photoresist、Packaging、LCD/TP photoresi、LED photoresist、Discrete Device以及KrF光刻胶、G-i line光刻胶等产品，应用于集成电路（IC）、发光二极管（LED）、分立器件、先进封装、微机电系统（MEMS）等领域。'),
('11','700','60','1500','昊华科技','17890981277','trulysemi@163.com','http://www.trulysemi.com/','陕西省西安市国家民用航天产业基地航天南路456号中国普天西安产业园研发楼1层U10738','陈昕','是','电子专用材料制造；电子专用材料销售；电子专用材料研发；化工产品销售（不含许可类化工产品）；专用化学产品销售（不含危险化学品）；包装材料及制品销售；气体、液体分离及纯净设备销售；货物进出口；进出口代理；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广。（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）许可项目：检验检测服务。'),
('11','331','31','1170','先导智能','18756904326','yy123@kempur.com','http://www.kempur.com/','北京市顺义区竺园路4号（天竺综合保税区）','董小翠','否','技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；信息技术咨询服务；信息系统集成服务；软件开发；软件销售；仪器仪表销售；计算机软硬件及辅助设备零售；智能无人飞行器销售；智能控制系统集成；电子测量仪器制造；电子产品销售；电力电子元器件销售。（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）')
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
packaging_project  
) VALUES
('328','6810','6600','15000','恒瑞医药股份有限公司','18811301855','info@hrui.com.cn','http://www.biotechplc.com/','北京市北京经济技术开发区荣京东街2号','白先宏','是','研制、开发、生产高科技生物抗癌系统制品；销售自产产品、Ⅰ类医疗器械、Ⅱ类医疗器械。货物进出口、技术进出口、代理进出口；技术开发、技术转让、技术咨询、技术服务；批发药品。'),
('408','7609','7200','28000','药明生物股份有限公司','18756904326','info@wlcsp.com/','http://113.106.185.98/','中国（上海）自由贸易试验区意威路31弄2号厂房','陈智力=胜','是','药品生产；药品进出口；保税物流中心经营。一般项目：技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；货物进出口；技术进出口；进出口代理；国内贸易代理；离岸贸易经营；第一类医疗器械销售；第二类医疗器械销售；合成材料销售；塑料制品销售；化工产品销售（不含许可类化工产品）；普通货物仓储服务（不含危险化学品等需许可审批的项目）；低温仓储（不含危险化学品等需许可审批的项目）；包装服务；运输货物打包服务；装卸搬运；热力生产和供应。（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）'),
('371','6890','6160','24000','康龙化成股份有限公司','0516-87779435','北京市北京经济技术开发区泰河路6号1幢八层','http://www.pharmaron.cn/','北京市北京经济技术开发区泰河路6号1幢八层','李清富','是','药用化合物、化学药、生物制品、生物技术的研究与开发；提供技术开发、技术转让、技术咨询、技术服务、技术培训；货物、技术进出口业务。（涉及配额许可证管理及专项规定管理的商品按照国家有关规定办理）。'),
('321','6301','5800','16700','迈瑞医药有限公司','13722993810','cetcsemi@163.com','http://www.kanglongyy.com/','南京市鼓楼区建宁路65号金川科技园11#203-1至11#203-10室','铁斌','是','药品生产；第三类医疗器械生产；药品批发；药品委托生产；第二类医疗器械生产；第三类医疗器械经营；药品进出口；道路货物运输（不含危险货物）；消毒器械销售；化妆品生产（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以审批结果为准） 一般项目：第一类医疗器械生产；第一类医疗器械销售；第二类医疗器械销售；第二类医疗器械租赁；化妆品批发；货物进出口；技术进出口；进出口代理；保健食品（预包装）销售；'),
('120','5600','5200','15000','江苏康龙医药有限公司','12567890023','youyan@gritek.com','http://www.kanglongyy.com/','山东省德州市天衢新区袁桥镇尚德八路3998号','王天','否','医学研究与试验发展；自然科学研究与试验发展；工程和技术研究与试验发展；农业科学研究与试验发展；技术开发、技术咨询、技术交流、技术转让、技术推广、技术服务；组织文化艺术交流活动（不含演出）；计算机系统服务；企业策划、设计、经济贸易咨询、企业管理咨询、体育咨询（不含中介服务）；设计、制作、代理、发布广告；承办展览展示活动；会议服务；体育运动项目经营（不含高尔夫及高危险项目）；健身服务。'),
('330','5400','4991','25000','药明巨诺生物科技有限公司','14809783342','125674@smics.com','http://www.jwtherapeutics.com/','中国（上海）自由贸易试验区中科路699号1幢B栋5层01室','王锋','是','第三类医疗器械经营；药品批发；药品零售；药品生产；药品委托生产；药品进出口。（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以相关部门批准文件或许可证件为准） 一般项目：技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；医学研究和试验发展（除人体干细胞、基因诊断与治疗技术开发和应用）；化工产品销售（不含许可类化工产品）；仪器仪表销售；机械设备销售；第一类医疗器械销售；第二类医疗器械销售；销售代理；货物进出口。（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）');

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
packaging_project  
) VALUES
('228','4810','4600','12000','片仔癀','17990983349','info@yaoqiduo.com.cn','http://www.yaoqiduo.com/','广州市越秀区福今路62-1号203房','王宏','是','药品生产；药品委托生产；食品生产；保健食品生产；饮料生产；茶叶制品生产；动物饲养；药品进出口；药品批发；药品零售；药品互联网信息服务；医疗器械互联网信息服务；第三类医疗器械生产；第三类医疗器械经营。一般项目：食品进出口；货物进出口；进出口代理；食品销售；食用农产品初加工；中草药种植；医学研究和试验发展'),
('418','5609','5200','21000','同仁堂','18976560989','info@tongrentang.com/','http://www.tongrentang.com/','北京市大兴区中关村科技园区大兴生物医药产业基地天贵大街33号','陈力胜','是','制造、加工中成药制剂、化妆品；经营中成药、西药制剂、生化药品；普通货运；技术咨询、技术服务、技术开发、技术转让、技术培训；药用动植物的饲养、种植；自营和代理各类商品及技术的进出口业务，但国家限定公司经营或禁止进出口的商品及技术除外；零售百货；中西药广告设计；劳务服务；制造酒剂、涂膜剂、软胶囊剂、硬胶囊剂、保健酒、营养液（不含医药作用的营养液）；鹿、乌鸡产品的加工；中医科、内科专业、外科专业、妇产科专业、儿科专业、皮肤科专业、老年病科专业诊疗'),
('371','4890','4160','24000','药昇中药科技有限公司','19409290918','123@aoshengzy.com','http://www.yaoshengzy.com/','枣阳市南城发展大道东端','王富','否','中成药、中药保健品的技术研发、生产、销售、咨询服务；中药饮片及食品的技术研发及推广、生产、销售、咨询服务；中药材（不含麻醉药品药用原植物）与农副产品的技术研发及推广、种植、加工、收购、销售、咨询服务；'),
('221','4301','4000','15700','瑞药金方现代中药有限公司','17654549890','cetcsemi@163.com','http://www.ynryjf.com/','云南省楚雄开发区庄甸医药园区','李宝','否','中药饮片（含中药直接服用饮片、中药配方颗粒饮片、中药破壁饮片、中药粉末饮片、中药破细胞饮片、中药破膜饮片，净制、切制、炒制、炙制、煅制、制炭、蒸制、煮制、炖制、煨制、燀制、制霜、水飞、发芽、发酵）的研究、生产及销售；中药提取物的研究、生产及销售（按药品生产经营许可证的范围和时限开展）'),
('120','3600','2900','11000','天津市新中医疗器械有限公司','119856540987','129087@123.com','http://www.tjxinzhong.com/','天津北辰科技园区津围公路东侧','王光','否','第二类医疗器械生产；第三类医疗器械生产；第三类医疗器械经营。（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以相关部门批准文件或许可证件为准）。一般项目：第一类医疗器械生产；日用口罩（非医用）生产；机械零件、零部件加工；机床功能部件及附件制造；金属工具制造；金属加工机械制造；五金产品制造；模具制造；日用口罩（非医用）销售；第一类医疗器械销售；第二类医疗器械销售。'),
('130','3400','2991','5000','江苏苏中医疗器械有限公司','18967650123','115414@163.com','http://www.apeutics.com/','扬州市广陵区头桥镇镇中路178号','刘姚','是','第三类医疗器械经营；建设工程施工（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以审批结果为准） 一般项目：第一类医疗器械销售；第二类医疗器械销售；消毒剂销售（不含危险化学品）；教学用模型及教具销售；专用化学产品销售（不含危险化学品）；化工产品销售（不含许可类化工产品）');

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
packaging_project  
) VALUES
('308','3910','3000','9000','南通医疗器械有限公司','18909785687','smhs@chinajiang.com','http://www.南通医疗器械.网址/','南通市通州区石港镇工业园南区68号','王强','是','生产三类6830医用X射线设备；二类6826物理治疗及康复设备；6831医用X射线附属设备及部件；二类6854手术室、急救室、诊疗室设备及器具、6856病房护理设备及器具，销售自产产品并提供相关的售后服务。消毒器械生产（依法须经批准的项目，经相关部门批准后方可开展经营活动）一般项目：金属制品销售；金属制品研发；金属结构制造；电子产品销售；电子专用设备制造（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）
'),
('280','3210','2800','6000','上海微创医疗器械（集团）有限公司','18976560989','info@microport.com/','http://www.microport.com.cn/','中国（上海）自由贸易试验区张东路1601号','蒋磊','否','第一类医疗器械生产；第一类医疗器械经营；第二类医疗器械经营；销售自产产品，并提供售后服务；转让自研技术，并提供相关技术服务、技术咨询；商务信息咨询（金融信息除外）；医疗科技（人体干细胞、基因诊断与治疗技术开发和应用除外）领域内的技术开发、技术转让、技术咨询、技术服务；贸易经纪；会议及展览服务。（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）
'),
('171','3890','2860','10000','九州通医疗器械集团有限公司','12489780989','info@jztey.com','http://www.meitikang.cn/','湖北省武汉市东西湖区长青街田园大道99号','龚翼华','是','：第一类医疗器械销售,第二类医疗器械销售,住房租赁,非居住房地产租赁,第一类医疗器械租赁,第二类医疗器械租赁,食品销售（仅销售预包装食品）,保健食品（预包装）销售,货物进出口,技术进出口,进出口代理,化妆品批发,化妆品零售,日用百货销售,消毒剂销售（不含危险化学品）,医护人员防护用品零售,医护人员防护用品批发,会议及展览服务,发电机及发电机组销售,信息咨询服务（不含许可类信息咨询服务）,特种设备销售,家用电器安装服务,家具安装和维修服务,专用化学产品销售'),
('311','4401','3890','14700','康达洲际医疗器械有限公司','12376780989','cetcsemi@163.com','http://122.227.160.226/','浙江省宁波市梅山保税港区康达路88号A区一楼101室','郭咏梅','是','第三类医疗器械经营；电气安装服务；第三类医疗器械生产；第二类医疗器械生产；建设工程设计；建设工程施工（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以审批结果为准）。'),
('120','4200','3400','13000','北京声超电子技术有限公司','18976564598','info@gscsaw.com','http://www.scsaw.com.cn/','北京市海淀区北四环西路21号声学所办公楼313房间','鲁珂媛','否','电子产品及通信设备、仪器仪表的技术开发、技术服务；销售开发后的产品。'),
('430','7400','7291','25000','广东固特超声股份有限公司','17856459089','xyy@gtsonic.cn','http://www.gtsonic.cn/','梅州市固特科技园（蕉岭县蕉城镇湖谷村）','吴银隆','否','超声波技术开发；超声波技术运用产品、设备、电源，清洗剂研发、生产、销售，电子产品、电子器件、智能制品、五金制品、机械设备、环保设备、纯水设备、钢制家具、特殊材料研发、生产、销售');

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
packaging_project  
) VALUES
('308','2910','2000','5000','北京星辰万有科技有限公司','1909876709','info@xcwk.com','http://www.bdhs.com/','北京市昌平区科技园区超前路9号B座2012室','苏振宇','是','生产医疗器械II类：II-6826-5理疗康复仪器、II-6826-8眼科康复治疗仪器；技术推广服务
'),
('200','3210','2500','9000','广东宝莱特医用科技股份有限公司','119309786','yy123@m.blt.com.cn/','http://m.blt.com.cn/','珠海市高新区科技创新海岸创新一路2号','
燕金元','否','专用设备修理；新型膜材料制造；工程和技术研究和试验发展；合成材料销售；塑料包装箱及容器制造；新型膜材料销售；塑料制品销售；消毒剂销售（不含危险化学品）
'),
('171','2890','2260','5000','圣光医用制品股份有限公司','19087890978','2390@126.com','暂无','郏县龙山大道东段','盛玉洁','是','第二类医疗器械生产；第三类医疗器械生产；第三类医疗器械经营；卫生用品和一次性使用医疗用品生产；消毒剂生产（不含危险化学品）；消毒器械生产；用于传染病防治的消毒产品生产；消毒器械销售（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以相关部门批准文件或许可证件为准）一般项目：第一类医疗器械生产；第一类医疗器械销售；第二类医疗器械销售；卫生用品和一次性使用医疗用品销售；货物进出口；技术进出口；国内贸易代理；医用包装材料制造'),
('121','4101','3490','10700','广州健朗医用科技有限公司','12378970989','info@guangzhoujianlang.com','http://www.guangzhoujianlang.com/','广州市从化区明珠工业园明珠大道北108号','
郑建辉','否','第一类医疗器械销售;第二类医疗器械销售;卫生用品和一次性使用医疗用品销售;个人卫生用品销售;化妆品零售;化妆品批发;日用品销售;日用品批发;针纺织品销售;针纺织品及原料销售;医护人员防护用品生产（Ⅰ类医疗器械）;医护人员防护用品批发;医护人员防护用品零售;日用家电零售;日用杂品销售;厨具卫具及日用杂品零售;第二类医疗器械生产;卫生用品和一次性使用医疗用品生产');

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
packaging_project  
) VALUES
('8','910','3','900','南通医疗器械有限公司','18909785687','smhs@chinajiang.com','http://www.南通医疗器械.网址/','南通市通州区石港镇工业园南区68号','王强','是','生产三类6830医用X射线设备；二类6826物理治疗及康复设备；6831医用X射线附属设备及部件；二类6854手术室、急救室、诊疗室设备及器具、6856病房护理设备及器具，销售自产产品并提供相关的售后服务。消毒器械生产（依法须经批准的项目，经相关部门批准后方可开展经营活动）一般项目：金属制品销售；金属制品研发；金属结构制造；电子产品销售；电子专用设备制造（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）
'),
('8','321','28','600','上海微创医疗器械（集团）有限公司','18976560989','info@microport.com/','http://www.microport.com.cn/','中国（上海）自由贸易试验区张东路1601号','蒋磊','否','第一类医疗器械生产；第一类医疗器械经营；第二类医疗器械经营；销售自产产品，并提供售后服务；转让自研技术，并提供相关技术服务、技术咨询；商务信息咨询（金融信息除外）；医疗科技（人体干细胞、基因诊断与治疗技术开发和应用除外）领域内的技术开发、技术转让、技术咨询、技术服务；贸易经纪；会议及展览服务。（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）
'),
('11','890','60','100','九州通医疗器械集团有限公司','12489780989','info@jztey.com','http://www.meitikang.cn/','湖北省武汉市东西湖区长青街田园大道99号','龚翼华','是','：第一类医疗器械销售,第二类医疗器械销售,住房租赁,非居住房地产租赁,第一类医疗器械租赁,第二类医疗器械租赁,食品销售（仅销售预包装食品）,保健食品（预包装）销售,货物进出口,技术进出口,进出口代理,化妆品批发,化妆品零售,日用百货销售,消毒剂销售（不含危险化学品）,医护人员防护用品零售,医护人员防护用品批发,会议及展览服务,发电机及发电机组销售,信息咨询服务（不含许可类信息咨询服务）,特种设备销售,家用电器安装服务,家具安装和维修服务,专用化学产品销售'),
('31','401','30','700','康达洲际医疗器械有限公司','12376780989','cetcsemi@163.com','http://122.227.160.226/','浙江省宁波市梅山保税港区康达路88号A区一楼101室','郭咏梅','是','第三类医疗器械经营；电气安装服务；第三类医疗器械生产；第二类医疗器械生产；建设工程设计；建设工程施工（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以审批结果为准）。'),
('10','200','30','1000','北京声超电子技术有限公司','18976564598','info@gscsaw.com','http://www.scsaw.com.cn/','北京市海淀区北四环西路21号声学所办公楼313房间','鲁珂媛','否','电子产品及通信设备、仪器仪表的技术开发、技术服务；销售开发后的产品。'),
('40','740','91','250','广东固特超声股份有限公司','17856459089','xyy@gtsonic.cn','http://www.gtsonic.cn/','梅州市固特科技园（蕉岭县蕉城镇湖谷村）','吴银隆','否','超声波技术开发；超声波技术运用产品、设备、电源，清洗剂研发、生产、销售，电子产品、电子器件、智能制品、五金制品、机械设备、环保设备、纯水设备、钢制家具、特殊材料研发、生产、销售');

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
packaging_project  
) VALUES
('38','210','20','500','北京星辰万有科技有限公司','1909876709','info@xcwk.com','http://www.bdhs.com/','北京市昌平区科技园区超前路9号B座2012室','苏振宇','是','生产医疗器械II类：II-6826-5理疗康复仪器、II-6826-8眼科康复治疗仪器；技术推广服务
'),
('20','310','25','900','广东宝莱特医用科技股份有限公司','119309786','yy123@m.blt.com.cn/','http://m.blt.com.cn/','珠海市高新区科技创新海岸创新一路2号','
燕金元','否','专用设备修理；新型膜材料制造；工程和技术研究和试验发展；合成材料销售；塑料包装箱及容器制造；新型膜材料销售；塑料制品销售；消毒剂销售（不含危险化学品）
'),
('11','290','20','500','圣光医用制品股份有限公司','19087890978','2390@126.com','暂无','郏县龙山大道东段','盛玉洁','是','第二类医疗器械生产；第三类医疗器械生产；第三类医疗器械经营；卫生用品和一次性使用医疗用品生产；消毒剂生产（不含危险化学品）；消毒器械生产；用于传染病防治的消毒产品生产；消毒器械销售（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以相关部门批准文件或许可证件为准）一般项目：第一类医疗器械生产；第一类医疗器械销售；第二类医疗器械销售；卫生用品和一次性使用医疗用品销售；货物进出口；技术进出口；国内贸易代理；医用包装材料制造'),
('11','101','40','700','广州健朗医用科技有限公司','12378970989','info@guangzhoujianlang.com','http://www.guangzhoujianlang.com/','广州市从化区明珠工业园明珠大道北108号','
郑建辉','否','第一类医疗器械销售;第二类医疗器械销售;卫生用品和一次性使用医疗用品销售;个人卫生用品销售;化妆品零售;化妆品批发;日用品销售;日用品批发;针纺织品销售;针纺织品及原料销售;医护人员防护用品生产（Ⅰ类医疗器械）;医护人员防护用品批发;医护人员防护用品零售;日用家电零售;日用杂品销售;厨具卫具及日用杂品零售;第二类医疗器械生产;卫生用品和一次性使用医疗用品生产');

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
packaging_project  
) VALUES
('38','910','200','500','北京星辰万有科技有限公司','1909876709','info@xcwk.com','http://www.bdhs.com/','北京市昌平区科技园区超前路9号B座2012室','苏振宇','是','生产医疗器械II类：II-6826-5理疗康复仪器、II-6826-8眼科康复治疗仪器；技术推广服务
'),
('20','210','25','900','广东宝莱特医用科技股份有限公司','119309786','yy123@m.blt.com.cn/','http://m.blt.com.cn/','珠海市高新区科技创新海岸创新一路2号','
燕金元','否','专用设备修理；新型膜材料制造；工程和技术研究和试验发展；合成材料销售；塑料包装箱及容器制造；新型膜材料销售；塑料制品销售；消毒剂销售（不含危险化学品）
'),
('11','890','20','500','圣光医用制品股份有限公司','19087890978','2390@126.com','暂无','郏县龙山大道东段','盛玉洁','是','第二类医疗器械生产；第三类医疗器械生产；第三类医疗器械经营；卫生用品和一次性使用医疗用品生产；消毒剂生产（不含危险化学品）；消毒器械生产；用于传染病防治的消毒产品生产；消毒器械销售（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以相关部门批准文件或许可证件为准）一般项目：第一类医疗器械生产；第一类医疗器械销售；第二类医疗器械销售；卫生用品和一次性使用医疗用品销售；货物进出口；技术进出口；国内贸易代理；医用包装材料制造'),
('21','411','90','1000','广州健朗医用科技有限公司','12378970989','info@guangzhoujianlang.com','http://www.guangzhoujianlang.com/','广州市从化区明珠工业园明珠大道北108号','
郑建辉','否','第一类医疗器械销售;第二类医疗器械销售;卫生用品和一次性使用医疗用品销售;个人卫生用品销售;化妆品零售;化妆品批发;日用品销售;日用品批发;针纺织品销售;针纺织品及原料销售;医护人员防护用品生产（Ⅰ类医疗器械）;医护人员防护用品批发;医护人员防护用品零售;日用家电零售;日用杂品销售;厨具卫具及日用杂品零售;第二类医疗器械生产;卫生用品和一次性使用医疗用品生产');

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
packaging_project  
) VALUES
('8','210','20','500','北京星辰万有科技有限公司','1909876709','info@xcwk.com','http://www.bdhs.com/','北京市昌平区科技园区超前路9号B座2012室','苏振宇','是','生产医疗器械II类：II-6826-5理疗康复仪器、II-6826-8眼科康复治疗仪器；技术推广服务
'),
('20','320','25','900','广东宝莱特医用科技股份有限公司','119309786','yy123@m.blt.com.cn/','http://m.blt.com.cn/','珠海市高新区科技创新海岸创新一路2号','
燕金元','否','专用设备修理；新型膜材料制造；工程和技术研究和试验发展；合成材料销售；塑料包装箱及容器制造；新型膜材料销售；塑料制品销售；消毒剂销售（不含危险化学品）
'),
('17','280','22','500','圣光医用制品股份有限公司','19087890978','2390@126.com','暂无','郏县龙山大道东段','盛玉洁','是','第二类医疗器械生产；第三类医疗器械生产；第三类医疗器械经营；卫生用品和一次性使用医疗用品生产；消毒剂生产（不含危险化学品）；消毒器械生产；用于传染病防治的消毒产品生产；消毒器械销售（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以相关部门批准文件或许可证件为准）一般项目：第一类医疗器械生产；第一类医疗器械销售；第二类医疗器械销售；卫生用品和一次性使用医疗用品销售；货物进出口；技术进出口；国内贸易代理；医用包装材料制造'),
('11','411','30','1000','广州健朗医用科技有限公司','12378970989','info@guangzhoujianlang.com','http://www.guangzhoujianlang.com/','广州市从化区明珠工业园明珠大道北108号','
郑建辉','否','第一类医疗器械销售;第二类医疗器械销售;卫生用品和一次性使用医疗用品销售;个人卫生用品销售;化妆品零售;化妆品批发;日用品销售;日用品批发;针纺织品销售;针纺织品及原料销售;医护人员防护用品生产（Ⅰ类医疗器械）;医护人员防护用品批发;医护人员防护用品零售;日用家电零售;日用杂品销售;厨具卫具及日用杂品零售;第二类医疗器械生产;卫生用品和一次性使用医疗用品生产');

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
packaging_project  
) VALUES
('38','900','200','1000','北京星辰万有科技有限公司','1909876709','info@xcwk.com','http://www.bdhs.com/','北京市昌平区科技园区超前路9号B座2012室','苏振宇','是','生产医疗器械II类：II-6826-5理疗康复仪器、II-6826-8眼科康复治疗仪器；技术推广服务
'),
('20','321','25','1000','广东宝莱特医用科技股份有限公司','119309786','yy123@m.blt.com.cn/','http://m.blt.com.cn/','珠海市高新区科技创新海岸创新一路2号','
燕金元','否','专用设备修理；新型膜材料制造；工程和技术研究和试验发展；合成材料销售；塑料包装箱及容器制造；新型膜材料销售；塑料制品销售；消毒剂销售（不含危险化学品）
'),
('11','890','26','1000','圣光医用制品股份有限公司','19087890978','2390@126.com','暂无','郏县龙山大道东段','盛玉洁','是','第二类医疗器械生产；第三类医疗器械生产；第三类医疗器械经营；卫生用品和一次性使用医疗用品生产；消毒剂生产（不含危险化学品）；消毒器械生产；用于传染病防治的消毒产品生产；消毒器械销售（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以相关部门批准文件或许可证件为准）一般项目：第一类医疗器械生产；第一类医疗器械销售；第二类医疗器械销售；卫生用品和一次性使用医疗用品销售；货物进出口；技术进出口；国内贸易代理；医用包装材料制造'),
('11','401','90','1700','广州健朗医用科技有限公司','12378970989','info@guangzhoujianlang.com','http://www.guangzhoujianlang.com/','广州市从化区明珠工业园明珠大道北108号','
郑建辉','否','第一类医疗器械销售;第二类医疗器械销售;卫生用品和一次性使用医疗用品销售;个人卫生用品销售;化妆品零售;化妆品批发;日用品销售;日用品批发;针纺织品销售;针纺织品及原料销售;医护人员防护用品生产（Ⅰ类医疗器械）;医护人员防护用品批发;医护人员防护用品零售;日用家电零售;日用杂品销售;厨具卫具及日用杂品零售;第二类医疗器械生产;卫生用品和一次性使用医疗用品生产');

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
packaging_project  
) VALUES
('8','291','2','500','北京星辰万有科技有限公司','1909876709','info@xcwk.com','http://www.bdhs.com/','北京市昌平区科技园区超前路9号B座2012室','苏振宇','是','生产医疗器械II类：II-6826-5理疗康复仪器、II-6826-8眼科康复治疗仪器；技术推广服务
'),
('2','321','20','900','广东宝莱特医用科技股份有限公司','119309786','yy123@m.blt.com.cn/','http://m.blt.com.cn/','珠海市高新区科技创新海岸创新一路2号','
燕金元','否','专用设备修理；新型膜材料制造；工程和技术研究和试验发展；合成材料销售；塑料包装箱及容器制造；新型膜材料销售；塑料制品销售；消毒剂销售（不含危险化学品）
'),
('17','290','26','500','圣光医用制品股份有限公司','19087890978','2390@126.com','暂无','郏县龙山大道东段','盛玉洁','是','第二类医疗器械生产；第三类医疗器械生产；第三类医疗器械经营；卫生用品和一次性使用医疗用品生产；消毒剂生产（不含危险化学品）；消毒器械生产；用于传染病防治的消毒产品生产；消毒器械销售（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以相关部门批准文件或许可证件为准）一般项目：第一类医疗器械生产；第一类医疗器械销售；第二类医疗器械销售；卫生用品和一次性使用医疗用品销售；货物进出口；技术进出口；国内贸易代理；医用包装材料制造'),
('11','411','34','1700','广州健朗医用科技有限公司','12378970989','info@guangzhoujianlang.com','http://www.guangzhoujianlang.com/','广州市从化区明珠工业园明珠大道北108号','
郑建辉','否','第一类医疗器械销售;第二类医疗器械销售;卫生用品和一次性使用医疗用品销售;个人卫生用品销售;化妆品零售;化妆品批发;日用品销售;日用品批发;针纺织品销售;针纺织品及原料销售;医护人员防护用品生产（Ⅰ类医疗器械）;医护人员防护用品批发;医护人员防护用品零售;日用家电零售;日用杂品销售;厨具卫具及日用杂品零售;第二类医疗器械生产;卫生用品和一次性使用医疗用品生产');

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
packaging_project  
) VALUES
('38','291','20','1000','北京星辰万有科技有限公司','1909876709','info@xcwk.com','http://www.bdhs.com/','北京市昌平区科技园区超前路9号B座2012室','苏振宇','是','生产医疗器械II类：II-6826-5理疗康复仪器、II-6826-8眼科康复治疗仪器；技术推广服务
'),
('20','321','25','1000','广东宝莱特医用科技股份有限公司','119309786','yy123@m.blt.com.cn/','http://m.blt.com.cn/','珠海市高新区科技创新海岸创新一路2号','
燕金元','否','专用设备修理；新型膜材料制造；工程和技术研究和试验发展；合成材料销售；塑料包装箱及容器制造；新型膜材料销售；塑料制品销售；消毒剂销售（不含危险化学品）
');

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
packaging_project  
) VALUES
('138','6010','5600','18000','陕西光伏产业有限公司','021-57850066','info@sinyang.com.cn','www.sinyang.com.cn','陕西市松江区思贤路3600号','王溯','是','太阳能发电技术服务；风力发电技术服务；生物质能技术服务；光伏设备及元器件销售；工程管理服务；新能源原动设备销售；太阳能热发电产品销售；太阳能热利用产品销售；太阳能热利用装备销售；太阳能热发电装备销售；电线、电缆经营；资源再生利用技术研发；工程和技术研究和试验发展；电气机械设备销售；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；环境保护专用设备销售；智能输配电及控制设备销售；物联网应用服务。'),
('148','6310','6308','90000','联合光伏（深圳）有限公司','18756904326','info@wlcsp.com/','http://113.106.185.98/','深圳市南山区临海大道前海湾保税港区（园区）招商保税前海三号仓3501室','廖邦雄','否','节能、环保技术的研发及技术维护；经营进出口业务（法律、行政法规、国务院决定禁止的项目除外，限制的项目须取得许可后方可经营）；太阳能、风能电站的运营及管理（以上各项涉及法律、行政法规、国务院决定禁止的项目除外，限制的项目须取得许可后方可经营）；从事太阳能、风能相关设备及产品的销售。'),
('127','5289','4860','14000','甘肃金刚光伏股份有限公司','0516-87779435','zhlx@zhlxsemicon.com','http://www.gclsemi.cn/','徐州经济技术开发区鑫芯路1号甘肃省酒泉市肃州区经济技术开发区西园经5路1号创业大厦2楼2-12室','李清富','是','研制、开发、生产各类高科技特种玻璃及系统，生产加工玻璃制品及配套金属构件，光伏发电能源，太阳能光伏建筑一体化系统设计、电池及部件制造，内设研发中心，工程安装咨询及售后服务。'),
('231','5401','5038','16700','环晟光伏（江苏）有限公司','13722993810','cetcsemi@163.com','http://www.cetcsemi.com.cn','宜兴经济技术开发区文庄路20号','铁斌','是','研发、生产太阳能电池、太阳能电池片、电池组件、光伏设备及配件，并提供太阳能技术咨询服务；从事新能源发电成套设备（光伏发电）、太阳能电池、太阳能电池片、电池组件、光伏设备及配件的批发、佣金代理'),
('420','420','37','500','陕西长岭光伏电气有限公司','12567890023','youyan@gritek.com','www.youyan123.com.cn','陕西省宝鸡市高新开发区188号（长岭软件院内）','王天','否','承接总公司工程建设业务；光伏设备及元器件制造；光伏设备及元器件销售；太阳能发电技术服务；电力电子元器件制造；电力电子元器件销售；电气设备修理；对外承包工程；园林绿化工程施工；土石方工程施工；变压器、整流器和电感器制造；电线、电缆经营；信息技术咨询服务；金属结构制造；货物进出口；电动汽车充电基础设施运营；工程管理服务；储能技术服务；智能输配电及控制设备销售；风力发电机组及零部件销售（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）'),
('234','6400','5929','35000','隆基绿能有限公司','14809783342','125674@smics.com','http://www.smics.com/','中国（上海）自由贸易试验区张江路48号','刘训锋','是','太阳能发电；新能源发电成套设备或关键设备制造：光伏发电设备制造；高技术绿色电池制造：太阳能电池制造；光伏设备及元器件研发、制造、销售、技术服务；');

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
packaging_project  
) VALUES
('120','3110','2927','11080','常州天马光伏电子有限公司','12567890023','youyan@gritek.com','www.youyan123.com.cn','常州市金坛区盐港中路69号','王天','否','硅太阳能电池组件的组装；太阳能户外灯具的销售；太阳能光伏系统的研究及相关配件的销售；家庭分布式电站的建设安装和维护；光伏电站的建设、维护、设计；企业管理咨询服务；光伏产品和设备的制造与销售；自营和代理各类商品及技术的进出口业务。（依法须经批准的项目，经相关部门批准后方可开展经营活动）'),
('180','3121','2127','10030','江苏日托光伏科技股份有限公司','13722993810','cetcsemi@163.com','http://www.cetcsemi.com.cn','无锡市新吴区锡士路20号','铁斌','是','太阳能发电；新能源发电成套设备或关键设备制造：光伏发电设备制造；高技术绿色电池制造：太阳能电池制造；光伏设备及元器件研发、制造、销售、技术服务'),
('116','3100','2850','19100','中节能太阳能股份有限公司','18909567809','oip@www.leadcoretech.com/','http://www.gginfo.com/','重庆市渝中区中山三路131号希尔顿商务中心19楼G','李伟','是','太阳能发电及电力储备；太阳能技术及相关配套产品研发、应用、转让及销售；太阳能应用技术咨询服务；太阳能发电项目开发、设计、组织建设、维护与经营管理；太阳能发电电子系统设备研发、制造、销售；储能技术设备和材料的研发、制造、销售；光伏农业、光伏林业、光伏牧业、光伏渔业项目开发、组织建设与经营管理；分布式光伏项目开发、组织建设及经营管理；能源智能化经营管理；货物及技术进出口业务；物业管理。'),
('236','3020','2930','13000','沈阳北方太阳能有限公司','18909567809','info@sinyang.com.cn','www.cetcsemi.com','沈阳经济技术开发区浑河十八街18号','王天','是','太阳能设备和太阳能发电板加工、制造；太阳能电池板（ＢＩＰＶ）安装及技术服务（法律法规禁止及应经审批而未获批准的项目除外）；房屋租赁；仓储服务（不含危险化学品）；自营和代理各类商品和技术的进出口业务');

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
packaging_project  
) VALUES
('81','3210','2820','15070','鄜州太阳能贸易有限责任公司','1909876709','info@xcwk.com','http://www.bdhs.com/','陕西省延安市富县信合路果业局门面','苏振宇','是','太阳能组件，单晶硅片，多晶硅片的销售。
'),
('120','3100','250','12900','晶澳太阳能有限公司','119309786','yy123@m.blt.com.cn/','http://m.blt.com.cn/','河北省宁晋县晶龙大街','
燕金元','否','生产、加工单晶硅棒、单晶硅片；机械零部件、铝型材、金属构件，生产、加工；生产太阳能电池、组件；研制、开发太阳能系列产品；销售太阳能电池、组件及相关产品与原材料；太阳能光伏并网发电、电量销售；太阳能光伏电站的开发、建设、运营、管理、维护；货物及技术进出口；从事太阳能电池领域的技术开发、技术转让
'),
('91','2900','1922','8500','无锡尚德太阳能电力有限公司','19087890978','2390@126.com','暂无','无锡市新吴区新华路9号、16号','盛玉洁','是','研发、生产、加工太阳能电池及发电装置；技术服务；并从事上述产品及太阳能电池和组件的原辅材料和零部件的批发；贸易经纪与代理（拍卖除外）；自营和代理各类商品和技术的进出口（国家限定公司经营或禁止进出口的商品和技术除外）；为太阳能发电产品系统提供设计、安装及维护服务；为太阳能发电产品及光伏组件用零部件提供检测服务'),
('112','3401','2949','10000','皇明太阳能股份有限公司','12378970989','info@guangzhoujianlang.com','http://www.guangzhoujianlang.com/','德州经济开发区太阳谷大道','
郑建辉','否','阳能热利用装备销售；太阳能热利用产品销售；非电力家用器具制造；非电力家用器具销售；光伏设备及元器件销售；光伏设备及元器件制造；环境保护专用设备销售；环境保护专用设备制造；家用电器制造；家用电器销售；家用电器研发；智能家庭消费设备制造；智能家庭消费设备销售；人工智能行业应用系统集成服务；制冷、空调设备销售');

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
packaging_project  
) VALUES

('128','3100','2930','19000','山西潞安太阳能科技有限责任公司','18909785687','smhs@chinajiang.com','http://www.南通医疗器械.网址/','长治高新区漳泽新型工业园区','王强','是','阳能单晶硅棒、多晶硅碇、硅片、抛光硅片、太阳能电池片、光伏产品组件、光伏辅材、光伏发电系统的研究、制造、销售及售后服务；光伏发电系统集成；光伏发电项目建设、运营
'),
('201','3310','2228','16000','中广核太阳能开发有限公司','18976560989','info@microport.com/','http://www.microport.com.cn/','中国（上海）自由贸易试验区张东路1601号','蒋磊','否','发电业务、输电业务、供（配）电业务；输电、供电、受电电力设施的安装、维修和试验；电气安装服务；种畜禽经营。（依法须经批准的项目，经相关部门批准后方可开展经营活动，具体经营项目以相关部门批准文件或许可证件为准）一般项目：新能源原动设备制造；新能源原动设备销售；发电技术服务；风力发电技术服务；太阳能发电技术服务
'),
('117','2380','2228','12000','浙江正泰太阳能科技有限公司','12489780989','info@jztey.com','http://www.meitikang.cn/','杭州市滨江区滨安路1335号1幢','龚翼华','是','：多晶硅光伏电池、单晶硅光伏电池、晶体硅光伏组件； 研究：晶体硅和薄膜太阳能电池、电池组件、光伏发电系统设备；销售自产产品；系统集成软件开发；发电类电力业务；货物及技术进出口'),
('131','3401','2830','17000','温州希诺斯光电有限公司','12376780989','cetcsemi@163.com','http://122.227.160.226/','温州市滨海园区一道海棠路225号第四层东首','郭咏梅','是','照明器材、民用电器、塑料制品、电子配件、灯具、LED产品、晶体硅太能能硅锭、硅棒、硅片、电池片、电池组件的生产、销售；能源科技的技术咨询、技术开发、技术转让、技术服务；货物进出口、技术进出口。'),
('20','3420','2834','13000','天津光电集团有限公司','18976564598','info@gscsaw.com','http://www.scsaw.com.cn/','深圳市南山区临海大道前海湾保税港区（园区）招商保税前海三号仓3501室','廖邦雄','否','光通信设备销售；光通信设备制造；通讯设备销售；通信设备销售；通信设备制造；电子元器件批发；电子元器件制造；电子元器件零售；机械设备销售；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；软件开发；电子（气）物理设备及其他电子设备制造；人工智能行业应用系统集成服务；智能控制系统集成；工业互联网数据服务；商用密码产品生产；商用密码产品销售；环境监测专用仪器仪表制造；环境监测专用仪器仪表销售；安全技术防范系统设计施工服务'),
('130','3740','2971','10900','江苏亨通光电股份有限公司','17856459089','xyy@gtsonic.cn','http://www.gtsonic.cn/','江苏省吴江区七都镇亨通大道88号','吴银隆','否','光纤光缆、电力电缆，特种通信线缆、光纤预制棒、光纤拉丝、电源材料及附件、光缆金具或铁附件、电子元器件、输配电及控制设备、光器件及传感、通信设备、光纤传感、水声、物联网器件、消防产品、海洋观测设备、海洋油气设备、环境监测设备、数据中心机房配套产品（含供配电设备、空调制冷设备、智能管理监控设备）的研发、制造');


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
packaging_project  
) VALUES
('3','691','56','1800','陕西光伏产业有限公司','021-57850066','info@sinyang.com.cn','www.sinyang.com.cn','陕西市松江区思贤路3600号','王溯','是','太阳能发电技术服务；风力发电技术服务；生物质能技术服务；光伏设备及元器件销售；工程管理服务；新能源原动设备销售；太阳能热发电产品销售；太阳能热利用产品销售；太阳能热利用装备销售；太阳能热发电装备销售；电线、电缆经营；资源再生利用技术研发；工程和技术研究和试验发展；电气机械设备销售；技术服务、技术开发、技术咨询、技术交流、技术转让、技术推广；环境保护专用设备销售；智能输配电及控制设备销售；物联网应用服务。'),
('8','321','28','900','联合光伏（深圳）有限公司','18756904326','info@wlcsp.com/','http://113.106.185.98/','深圳市南山区临海大道前海湾保税港区（园区）招商保税前海三号仓3501室','廖邦雄','否','节能、环保技术的研发及技术维护；经营进出口业务（法律、行政法规、国务院决定禁止的项目除外，限制的项目须取得许可后方可经营）；太阳能、风能电站的运营及管理（以上各项涉及法律、行政法规、国务院决定禁止的项目除外，限制的项目须取得许可后方可经营）；从事太阳能、风能相关设备及产品的销售。'),
('2','200','60','600','甘肃金刚光伏股份有限公司','0516-87779435','zhlx@zhlxsemicon.com','http://www.gclsemi.cn/','徐州经济技术开发区鑫芯路1号甘肃省酒泉市肃州区经济技术开发区西园经5路1号创业大厦2楼2-12室','李清富','是','研制、开发、生产各类高科技特种玻璃及系统，生产加工玻璃制品及配套金属构件，光伏发电能源，太阳能光伏建筑一体化系统设计、电池及部件制造，内设研发中心，工程安装咨询及售后服务。'),
('31','540','38','1600','环晟光伏（江苏）有限公司','13722993810','cetcsemi@163.com','http://www.cetcsemi.com.cn','宜兴经济技术开发区文庄路20号','铁斌','是','研发、生产太阳能电池、太阳能电池片、电池组件、光伏设备及配件，并提供太阳能技术咨询服务；从事新能源发电成套设备（光伏发电）、太阳能电池、太阳能电池片、电池组件、光伏设备及配件的批发、佣金代理'),
('12','200','30','500','陕西长岭光伏电气有限公司','12567890023','youyan@gritek.com','www.youyan123.com.cn','陕西省宝鸡市高新开发区188号（长岭软件院内）','王天','否','承接总公司工程建设业务；光伏设备及元器件制造；光伏设备及元器件销售；太阳能发电技术服务；电力电子元器件制造；电力电子元器件销售；电气设备修理；对外承包工程；园林绿化工程施工；土石方工程施工；变压器、整流器和电感器制造；电线、电缆经营；信息技术咨询服务；金属结构制造；货物进出口；电动汽车充电基础设施运营；工程管理服务；储能技术服务；智能输配电及控制设备销售；风力发电机组及零部件销售（除依法须经批准的项目外，凭营业执照依法自主开展经营活动）'),
('1','140','21','250','隆基绿能有限公司','14809783342','125674@smics.com','http://www.smics.com/','中国（上海）自由贸易试验区张江路48号','刘训锋','是','太阳能发电；新能源发电成套设备或关键设备制造：光伏发电设备制造；高技术绿色电池制造：太阳能电池制造；光伏设备及元器件研发、制造、销售、技术服务；');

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
packaging_project  
) VALUES
('10','311','27','1080','常州天马光伏电子有限公司','12567890023','youyan@gritek.com','www.youyan123.com.cn','常州市金坛区盐港中路69号','王天','否','硅太阳能电池组件的组装；太阳能户外灯具的销售；太阳能光伏系统的研究及相关配件的销售；家庭分布式电站的建设安装和维护；光伏电站的建设、维护、设计；企业管理咨询服务；光伏产品和设备的制造与销售；自营和代理各类商品及技术的进出口业务。（依法须经批准的项目，经相关部门批准后方可开展经营活动）'),
('18','301','27','1030','江苏日托光伏科技股份有限公司','13722993810','cetcsemi@163.com','http://www.cetcsemi.com.cn','无锡市新吴区锡士路20号','铁斌','是','太阳能发电；新能源发电成套设备或关键设备制造：光伏发电设备制造；高技术绿色电池制造：太阳能电池制造；光伏设备及元器件研发、制造、销售、技术服务'),
('11','310','25','1010','中节能太阳能股份有限公司','18909567809','oip@www.leadcoretech.com/','http://www.gginfo.com/','重庆市渝中区中山三路131号希尔顿商务中心19楼G','李伟','是','太阳能发电及电力储备；太阳能技术及相关配套产品研发、应用、转让及销售；太阳能应用技术咨询服务；太阳能发电项目开发、设计、组织建设、维护与经营管理；太阳能发电电子系统设备研发、制造、销售；储能技术设备和材料的研发、制造、销售；光伏农业、光伏林业、光伏牧业、光伏渔业项目开发、组织建设与经营管理；分布式光伏项目开发、组织建设及经营管理；能源智能化经营管理；货物及技术进出口业务；物业管理。'),
('20','420','30','1100','沈阳北方太阳能有限公司','18909567809','info@sinyang.com.cn','www.cetcsemi.com','沈阳经济技术开发区浑河十八街18号','王天','是','太阳能设备和太阳能发电板加工、制造；太阳能电池板（ＢＩＰＶ）安装及技术服务（法律法规禁止及应经审批而未获批准的项目除外）；房屋租赁；仓储服务（不含危险化学品）；自营和代理各类商品和技术的进出口业务');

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
packaging_project  
) VALUES
('38','290','30','500','鄜州太阳能贸易有限责任公司','1909876709','info@xcwk.com','http://www.bdhs.com/','陕西省延安市富县信合路果业局门面','苏振宇','是','太阳能组件，单晶硅片，多晶硅片的销售。
'),
('20','210','20','900','晶澳太阳能有限公司','119309786','yy123@m.blt.com.cn/','http://m.blt.com.cn/','河北省宁晋县晶龙大街','
燕金元','否','生产、加工单晶硅棒、单晶硅片；机械零部件、铝型材、金属构件，生产、加工；生产太阳能电池、组件；研制、开发太阳能系列产品；销售太阳能电池、组件及相关产品与原材料；太阳能光伏并网发电、电量销售；太阳能光伏电站的开发、建设、运营、管理、维护；货物及技术进出口；从事太阳能电池领域的技术开发、技术转让
'),
('17','290','20','500','无锡尚德太阳能电力有限公司','19087890978','2390@126.com','暂无','无锡市新吴区新华路9号、16号','盛玉洁','是','研发、生产、加工太阳能电池及发电装置；技术服务；并从事上述产品及太阳能电池和组件的原辅材料和零部件的批发；贸易经纪与代理（拍卖除外）；自营和代理各类商品和技术的进出口（国家限定公司经营或禁止进出口的商品和技术除外）；为太阳能发电产品系统提供设计、安装及维护服务；为太阳能发电产品及光伏组件用零部件提供检测服务'),
('12','101','10','700','皇明太阳能股份有限公司','12378970989','info@guangzhoujianlang.com','http://www.guangzhoujianlang.com/','德州经济开发区太阳谷大道','
郑建辉','否','阳能热利用装备销售；太阳能热利用产品销售；非电力家用器具制造；非电力家用器具销售；光伏设备及元器件销售；光伏设备及元器件制造；环境保护专用设备销售；环境保护专用设备制造；家用电器制造；家用电器销售；家用电器研发；智能家庭消费设备制造；智能家庭消费设备销售；人工智能行业应用系统集成服务；制冷、空调设备销售');
