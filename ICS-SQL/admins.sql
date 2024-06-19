CREATE TABLE admins ( -- 创建admins表
admin_id INT(4) NOT NULL PRIMARY KEY,
admin_name VARCHAR(255) NOT NULL,
password VARCHAR(255) NOT NULL
);

DELIMITER
CREATE TRIGGER INS_admins -- user_id自增触发器
BEFORE INSERT ON admins
FOR EACH  ROW
BEGIN
  DECLARE max_id INT;
	SELECT MAX(admin_id) INTO max_id FORM admins;
	SET NEW.admin_id = IFNULL(max_id,0)+1;
	END
DELIMITER;

INSERT INTO admins (admin_name,password) VALUES 
('A', 'abc'),
('B', 'passwor'),
('C', 'secureps'),
('D', 'davib'),
('E', 'eveps'),
('F', 'franass');