CREATE TABLE Industry ( -- 创建Industry表
industry_id INT(4) AUTO_INCREMENT NOT NULL PRIMARY KEY ,
industry_name VARCHAR(255) NOT NULL,
industrychain_division VARCHAR(255) NOT NULL, -- 产业链划分
industrychain_id INT(4) NOT NULL, 
industry_patenttotal INT(4) ,-- （上或中、下）产业专利总数
industry_outputtotal INT(4) ,-- （上或中、下）产业产值总数
Industry_enterprisecount INT(4) ,-- （上或中、下）产业企业数
industry_performance INT(4) ,-- （上或中、下）产业业绩
industry__marketvalue INT(4) -- （上或中、下）产业市值
);

INSERT INTO Industry (industry_name,industrychain_division,industrychain_id) VALUES 
('生物药','上游','2'),
('化学制药','上游','2'),
('硅片切割','上游','1'),
('新能源汽车维护','下游','5'),
('光伏器械','中游','4');
