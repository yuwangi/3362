CREATE TABLE categories (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(64) NOT NULL,
    description VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE flowers (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(128) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL,
    description VARCHAR(512),
    category_id BIGINT,
    active BOOLEAN DEFAULT TRUE NOT NULL,
    CONSTRAINT fk_flower_category FOREIGN KEY (category_id) REFERENCES categories(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE customers (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(128) NOT NULL,
    email VARCHAR(128) UNIQUE NOT NULL,
    phone VARCHAR(32)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE orders (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    order_date DATETIME NOT NULL,
    total DECIMAL(10, 2) NOT NULL,
    status VARCHAR(32) NOT NULL,
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) REFERENCES customers(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE order_items (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    order_id BIGINT NOT NULL,
    flower_id BIGINT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_item_order FOREIGN KEY (order_id) REFERENCES orders(id),
    CONSTRAINT fk_item_flower FOREIGN KEY (flower_id) REFERENCES flowers(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 插入基础分类测试数据
INSERT INTO categories (name, description) VALUES
('玫瑰系列', '各种颜色的玫瑰花，代表浪漫与爱情'),
('康乃馨系列', '适合送给长辈，代表感恩与康宁'),
('百合系列', '象征百年好合与纯洁'),
('向日葵系列', '代表阳光、积极与希望');

-- 插入商品测试数据
INSERT INTO flowers (name, price, stock, description, category_id, active) VALUES
('红玫瑰11枝', 139.00, 50, '经典红玫瑰，代表一生一世的爱', 1, true),
('粉色康乃馨花束', 119.00, 30, '温馨粉色，感恩有你', 2, true),
('多头白百合6枝', 159.00, 20, '清新脱俗', 3, true),
('阳光向日葵花束', 149.00, 40, '元气满满的向日葵', 4, true),
('香槟玫瑰33枝', 299.00, 10, '高雅香槟色', 1, true);

-- 插入顾客测试数据
INSERT INTO customers (name, email, phone) VALUES
('张三', 'zhangsan@example.com', '13800138000'),
('李四', 'lisi@example.com', '13900139000');

-- 插入订单测试数据
INSERT INTO orders (customer_id, order_date, total, status) VALUES
(1, NOW(), 258.00, 'PAID'),
(2, NOW(), 149.00, 'PENDING');

-- 插入订单项测试数据
INSERT INTO order_items (order_id, flower_id, quantity, price) VALUES
(1, 1, 1, 139.00),
(1, 2, 1, 119.00),
(2, 4, 1, 149.00);
