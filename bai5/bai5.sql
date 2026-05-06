USE session3_btvn;
CREATE TABLE CART_ITEMS (
    CartItemID INT PRIMARY KEY AUTO_INCREMENT,
    UserID INT,
    ProductID INT,
    Quantity INT,
    AddedDate DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

/*
- Quantity -5:
không cho xuống DB, CHECK (Quantity > 0)

- Add trùng sản phẩm
nếu Insert thêm dòng mới thì giỏ hàng bị trùng lặp lại
ta sẽ Update số lượng 
*/

INSERT INTO CART_ITEMS (UserID, ProductID, Quantity)
VALUES (1, 1, 10);

SELECT ProductID, Quantity, AddedDate
FROM CART_ITEMS
WHERE UserID = 1;

UPDATE CART_ITEMS
SET Quantity = 5
WHERE UserID = 1 AND ProductID = 1;

DELETE FROM CART_ITEMS
WHERE UserID = 1 AND ProductID = 1;