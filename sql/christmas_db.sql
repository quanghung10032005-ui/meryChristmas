CREATE DATABASE IF NOT EXISTS christmas_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE christmas_db;

CREATE TABLE IF NOT EXISTS christmas_cards (
    id INT AUTO_INCREMENT PRIMARY KEY,
    card_code VARCHAR(32) NOT NULL UNIQUE,
    recipient_name VARCHAR(60) NOT NULL,
    sender_name VARCHAR(60) NOT NULL,
    message TEXT NOT NULL,
    theme VARCHAR(30) DEFAULT 'nordic',
    gift_voucher VARCHAR(150) DEFAULT NULL,
    heart_count INT DEFAULT 0,
    view_count INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS tree_wishes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    card_id INT DEFAULT NULL,
    author_name VARCHAR(60) NOT NULL,
    wish_content VARCHAR(250) NOT NULL,
    ornament_color VARCHAR(20) DEFAULT '#F5C563',
    item_type VARCHAR(20) NOT NULL DEFAULT 'bauble',
    is_star TINYINT(1) NOT NULL DEFAULT 0,
    is_private TINYINT(1) NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_tree_wishes_card
        FOREIGN KEY (card_id) REFERENCES christmas_cards(id)
        ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Migration helper (only run if upgrading an existing database created before this update):
-- ALTER TABLE tree_wishes
--     ADD COLUMN item_type VARCHAR(20) NOT NULL DEFAULT 'bauble' AFTER ornament_color,
--     ADD COLUMN is_star TINYINT(1) NOT NULL DEFAULT 0 AFTER item_type,
--     ADD COLUMN is_private TINYINT(1) NOT NULL DEFAULT 0 AFTER is_star;

-- Sample Christmas card
INSERT INTO christmas_cards (
    card_code,
    recipient_name,
    sender_name,
    message,
    theme,
    gift_voucher,
    heart_count,
    view_count
) VALUES (
    'demo-xmas',
    'Bạn thân mến',
    'Ông Già Noel 🎅',
    'Chúc bạn một mùa Giáng Sinh thật an lành, ấm áp bên gia đình và những người thương yêu! Mong mọi điều ước tốt đẹp nhất sẽ sớm thành hiện thực trong năm mới 🎄✨',
    'nordic',
    'Voucher 1 ly cacao nóng & bánh quy gừng 🍪☕',
    12,
    24
) ON DUPLICATE KEY UPDATE card_code = card_code;

-- Sample public Star Wish (top of the Christmas tree)
INSERT INTO tree_wishes (card_id, author_name, wish_content, ornament_color, item_type, is_star, is_private)
SELECT id, 'Minh Anh', 'Chúc tất cả chúng ta một mùa Giáng Sinh bình an, ấm áp và rực rỡ như ánh sao trên đỉnh cây thông! 🌟🎄', '#F5C563', 'bauble', 1, 0
FROM christmas_cards WHERE card_code = 'demo-xmas';

-- Sample public Tree Wishes (diverse item types: bauble, gift, bell, candy, stocking)
INSERT INTO tree_wishes (card_id, author_name, wish_content, ornament_color, item_type, is_star, is_private)
SELECT id, 'Hoàng Nam', 'Mong kỳ thi sắp tới qua môn nhẹ nhàng, năm mới nhiều cơ hội mới! ⭐📚', '#E74C3C', 'bell', 0, 0
FROM christmas_cards WHERE card_code = 'demo-xmas';

INSERT INTO tree_wishes (card_id, author_name, wish_content, ornament_color, item_type, is_star, is_private)
VALUES (NULL, 'Thảo Vy', 'Ước mùa đông này thật ấm áp, gặp nhiều may mắn và bình yên ❄️🕯️', '#58D68D', 'bauble', 0, 0);

INSERT INTO tree_wishes (card_id, author_name, wish_content, ornament_color, item_type, is_star, is_private)
VALUES (NULL, 'Quốc Bảo', 'Giáng Sinh vui vẻ nhé mọi người, chúc ai cũng sớm mở được hộp quà niềm vui nhỏ mỗi ngày! 🎁✨', '#5DADE2', 'gift', 0, 0);

INSERT INTO tree_wishes (card_id, author_name, wish_content, ornament_color, item_type, is_star, is_private)
VALUES (NULL, 'Khánh Linh', 'Chúc năm mới ngọt ngào như kẹo gậy Giáng Sinh, đi đâu cũng gặp người dễ thương 🍬🎀', '#AF7AC5', 'candy', 0, 0);

INSERT INTO tree_wishes (card_id, author_name, wish_content, ornament_color, item_type, is_star, is_private)
VALUES (NULL, 'Gia Huy', 'Treo chiếc tất nhỏ mong Ông Già Noel ghé qua tặng thật nhiều sức khỏe cho gia đình 🧦🔥', '#E74C3C', 'stocking', 0, 0);

INSERT INTO tree_wishes (card_id, author_name, wish_content, ornament_color, item_type, is_star, is_private)
VALUES (NULL, 'Lan Phương', 'Một hộp quà tinh thần gửi tới bạn bè phương xa — Noel an lành nhé! 🎁❄️', '#F5C563', 'gift', 0, 0);

-- Sample Private Wishes sent exclusively to Hưng (visible ONLY in /admin)
INSERT INTO tree_wishes (card_id, author_name, wish_content, ornament_color, item_type, is_star, is_private)
VALUES (NULL, 'Một người bạn bí mật', 'Gửi Hưng: Chúc Hưng mùa Giáng Sinh thật vui, code không bug và luôn giữ nụ cười thật tươi nhé! 💌🎄', '#F5C563', 'gift', 0, 1);

INSERT INTO tree_wishes (card_id, author_name, wish_content, ornament_color, item_type, is_star, is_private)
VALUES (NULL, 'Thanh Trúc', 'Chúc Hưng năm mới 2026 thật nhiều thành công, bình an và sớm hoàn thành mọi dự định ấp ủ ✨', '#E74C3C', 'bauble', 0, 1);
