CREATE DATABASE db_KIEMTRA;
USE db_KIEMTRA;

CREATE TABLE Users (
    user_id VARCHAR(5) PRIMARY KEY NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) NOT NULL,
    account_type VARCHAR(50) NOT NULL,
    join_date DATE NOT NULL
);

CREATE TABLE Auction_Items (
    item_id VARCHAR(5) PRIMARY KEY NOT NULL,
    item_name VARCHAR(100) NOT NULL UNIQUE,
    category VARCHAR(50) NOT NULL,
    start_price DECIMAL(15,2) NOT NULL,
    end_time DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL
);

CREATE TABLE Bids (
    bid_id INT NOT NULL AUTO_INCREMENT,
    item_id VARCHAR(5) NOT NULL,
    user_id VARCHAR(5) NOT NULL,
    bid_amount DECIMAL(15, 2) NOT NULL,
    bid_time DATETIME NOT NULL,
    PRIMARY KEY (bid_id),
    FOREIGN KEY (item_id) REFERENCES Auction_Items(item_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE Winners (
	winner_id INT PRIMARY KEY NOT NULL Auto_Increment,
    item_id VARCHAR(5) NOT NULL UNIQUE,
    user_id VARCHAR(5) NOT NULL,
    final_price DECIMAL(15, 2) NOT NULL,
    win_date DATE NOT NULL,
    CONSTRAINT FK_Winners_AuctionItems FOREIGN KEY (item_id) 
	REFERENCES Auction_Items(item_id),
    CONSTRAINT FK_Winners_Users FOREIGN KEY (user_id) 
	REFERENCES Users(user_id)
);

INSERT INTO Users (user_id,full_name,email,phone,account_type,join_date) VALUES 
('U01', 'Nguyễn Anh Quân', 'quan.na@gmail.com', '0912345678', 'Premium', '2025-01-10'),
('U02', 'Trần Minh Tú', 'tu.tm@gmail.com', '0987654321', 'Standard', '2025-02-15'),
('U03', 'Lê Thu Thủy', 'thuy.lt@gmail.com', '0978123456', 'Premium', '2025-03-20'),
('U04', 'Phạm Gia Bảo', 'bao.pg@gmail.com', '0909876543', 'Standard', '2025-04-12');

INSERT INTO Auction_Items (item_id,item_name,category,start_price,end_time,status) VALUES 
('I01', 'Rolex Datejust 1970', 'Jewelry', 50000000, '2025-11-20 20:00:00', 'Active'),
('I02', 'Tranh sơn dầu Phố Cổ', 'Art', 15000000, '2025-11-21 18:00:00', 'Active'),
('I03', 'Macbook Pro M3 Max', 'Tech', 35000000, '2025-11-15 10:00:00', 'Closed'),
('I04', 'Rượu vang đỏ 1990', 'Collectible', 10000000, '2025-12-05 21:00:00', 'Active');

INSERT INTO Bids (bid_id,item_id,user_id,bid_amount,bid_time)VALUES 
(1, 'I01', 'U01', 55000000, '2025-11-10 09:00:00'),
(2, 'I02', 'U02', 16000000, '2025-11-10 10:30:00'),
(3, 'I01', 'U03', 60000000, '2025-11-11 14:00:00'),
(4, 'I03', 'U04', 36000000, '2025-11-12 08:00:00'),
(5, 'I02', 'U01', 17500000, '2025-11-12 15:20:00');

INSERT INTO Winners (winner_id,item_id,user_id,final_price,win_date) VALUES
('1','I01','U01','34530000','2025-10-01'),
('2','I02','U02','12300000','2025-10-02'),
('3','I03','U03','33430000','2025-10-03'),
('4','I04','U04','45789060','2025-10-04'),
('5','I02','U03','98796900','2025-10-05');

UPDATE Auction_Items
SET start_price = start_price * 1.15
WHERE item_id = 'I01';

UPDATE users
SET account_type = 'VIP'
WHERE user_id = 'U02';

DELETE FROM Bids
WHERE bid_Amount < 15000000;

ALTER TABLE Bids
ADD CONSTRAINT CHK_BidAmount_Positive CHECK (bid_amount > 0);

ALTER TABLE Auction_Items
ALTER COLUMN status SET DEFAULT 'Active';

ALTER TABLE Users
ADD location VARCHAR(100);

SELECT full_name, email
FROM users
WHERE full_name LIKE '%a%';

SELECT * FROM db_kiemtra.bids;
SELECT * FROM db_kiemtra.users;
SELECT * FROM db_kiemtra.auction_items;
SELECT * FROM db_kiemtra.winners;