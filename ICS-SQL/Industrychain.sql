CREATE TABLE Industrychain ( -- 创建Industrychain表
industrychain_id INT(4) AUTO_INCREMENT NOT NULL PRIMARY KEY ,
industrychain_name VARCHAR(255) NOT NULL
);

INSERT INTO Industrychain (industrychain_name) VALUES 
('半导体'),
('医疗'),
('石油'),
('光伏'),
('新能源汽车');