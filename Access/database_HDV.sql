SET NAMES utf8mb4;
CREATE DATABASE IF NOT EXISTS tourdlhdv CHARACTER SET utf8mb4;
USE tourdlhdv;
SET FOREIGN_KEY_CHECKS=0;
CREATE TABLE `transport` (
  `id` int unsigned NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO `transport` SET `id` = 1, `name` = 'Xe';
INSERT INTO `transport` SET `id` = 2, `name` = 'Máy bay';
CREATE TABLE `tour_type` (
  `id` int unsigned NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO `tour_type` SET `id` = 1, `name` = 'Tiết Kiệm';
INSERT INTO `tour_type` SET `id` = 2, `name` = 'Giá tốt';
INSERT INTO `tour_type` SET `id` = 3, `name` = 'Tiêu chuẩn';
INSERT INTO `tour_type` SET `id` = 4, `name` = 'Cao cấp';
CREATE TABLE `voucher` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `voucher_name` varchar(255) DEFAULT NULL,
  `value` int DEFAULT NULL,
  `type` int DEFAULT NULL,
  `expiry_date` datetime(6) DEFAULT NULL,
  `start_date` datetime(6) DEFAULT NULL,
  `status` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO `voucher` SET `id` = 1, `voucher_name` = '3TV1', `value` = 10, `type` = 0, `expiry_date` = NULL, `start_date` = NULL, `status` = NULL;
INSERT INTO `voucher` SET `id` = 2, `voucher_name` = '3TV2', `value` = 30, `type` = 0, `expiry_date` = NULL, `start_date` = NULL, `status` = NULL;
INSERT INTO `voucher` SET `id` = 3, `voucher_name` = '3TV3', `value` = 500000, `type` = 1, `expiry_date` = NULL, `start_date` = NULL, `status` = NULL;
CREATE TABLE `tour` (
  `id` varchar(30) NOT NULL,
  `name` text,
  `price` double DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `file_name` varchar(255) DEFAULT NULL,
  `destination` varchar(255) DEFAULT NULL,
  `departure_point` varchar(255) DEFAULT NULL,
  `slot` int DEFAULT NULL,
  `transport_id` int unsigned DEFAULT NULL,
  `tour_type_id` int unsigned DEFAULT NULL,
  `departure_slug` varchar(255) DEFAULT NULL,
  `destination_slug` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `transportId` (`transport_id`),
  KEY `tourTypeId` (`tour_type_id`),
  CONSTRAINT `tour_ibfk_1` FOREIGN KEY (`transport_id`) REFERENCES `transport` (`id`),
  CONSTRAINT `tour_ibfk_2` FOREIGN KEY (`tour_type_id`) REFERENCES `tour_type` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO `tour` SET `id` = 'NDHAN131', `name` = 'Mộc Châu - Sơn La - Điện Biên', `price` = 4390000, `image` = 'https://media.travel.com.vn/Tour/tfd_240112081758_526525_SONG%20DA.jpg', `file_name` = '', `destination` = 'Tây Bắc', `departure_point` = 'Hà Nội', `slot` = 60, `transport_id` = 1, `tour_type_id` = 1, `departure_slug` = NULL, `destination_slug` = NULL;
INSERT INTO `tour` SET `id` = 'NDSGN103', `name` = 'Hà Nội - Vịnh Hạ Long - Chùa Bái Đính - Tràng An - Tuyệt Tịnh Cốc', `price` = 9190000, `image` = 'https://media.travel.com.vn/Tour/tfd_240925021246_699305_TRANG%20AN%20(6).jpg', `file_name` = NULL, `destination` = 'Vịnh Hạ Long', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 80, `transport_id` = 1, `tour_type_id` = 3, `departure_slug` = NULL, `destination_slug` = NULL;
INSERT INTO `tour` SET `id` = 'NDSGN155', `name` = 'Đông Bắc - Ngược dòng sông Gâm | Tuyên Quang - Lâm Bình - Bắc Mê - Mèo Vạc - Đồng Văn - Quản Bạ - Hà Giang', `price` = 10990000, `image` = 'https://media.travel.com.vn/TourFiles/3378/N%C3%BAi%20%C4%90%E1%BB%95,%20B%E1%BA%AFc%20M%C3%AA%20(2).jpg', `file_name` = NULL, `destination` = 'Hà Giang', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 30, `transport_id` = 1, `tour_type_id` = 1, `departure_slug` = NULL, `destination_slug` = NULL;
INSERT INTO `tour` SET `id` = 'NDSGN1733', `name` = 'Tây Bắc: Hà Nội - Nghĩa Lộ - Tú Lệ - Mù Cang Chải - Sa Pa - Fansipan - Bản Cát Cát - Lai Châu - Điện Biên - Sơn La - Mộc Châu - Cầu kính Bạch Long', `price` = 9990000, `image` = 'https://media.travel.com.vn/Tour/tfd_240925112715_103994_LE%20HOI%20DEN%20HUNG.jpg', `file_name` = NULL, `destination` = 'Tây Bắc', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 50, `transport_id` = 1, `tour_type_id` = 1, `departure_slug` = NULL, `destination_slug` = NULL;
INSERT INTO `tour` SET `id` = 'NDSGN307', `name` = 'Đà Nẵng - Phố Cổ Hội An - Bà Nà - Cầu Vàng - Vườn Tượng Apec - Cầu Tình Yêu', `price` = 3590000, `image` = 'https://media.travel.com.vn/TourFiles/4967/Hoi%20An%20Ve%20Dem%20(4).jpg', `file_name` = NULL, `destination` = 'Đà Nẵng', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 80, `transport_id` = 1, `tour_type_id` = 2, `departure_slug` = NULL, `destination_slug` = NULL;
INSERT INTO `tour` SET `id` = 'NDSGN556', `name` = 'Phan Thiết - Đồi Cát Trinh Nữ - Làng Chài Xưa', `price` = 3390000, `image` = 'https://media.travel.com.vn/TourFiles/7780/Bau%20Trang%20lake.jpg', `file_name` = NULL, `destination` = 'Phan Thiết', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 45, `transport_id` = 2, `tour_type_id` = 2, `departure_slug` = NULL, `destination_slug` = NULL;
INSERT INTO `tour` SET `id` = 'NDSGN818', `name` = 'Phú Quốc: Thành phố không ngủ Grand World - Chợ đêm Vui Phết - Kiss Bridge - Lưu trú tại Thị trấn Hoàng Hôn - Tặng vé cáp treo khứ hồi Sunworld Hòn Thơm Nature Park', `price` = 3190000, `image` = 'https://media.travel.com.vn/Tour/tfd_241008113206_355062_GRAND%20WORLD%20(28).jpg', `file_name` = NULL, `destination` = 'Phú Quốc', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 100, `transport_id` = 1, `tour_type_id` = 2, `departure_slug` = NULL, `destination_slug` = NULL;
INSERT INTO `tour` SET `id` = 'NDSGN871', `name` = 'Phú Quốc - Sun World Hon Thom Nature Park Cáp Treo 3 Dây Vượt Biển Dài Nhất Thế Giới Công Viên Nước Aquatopia Thị Trấn Hoàng Hôn - Kiss Bridge - Bãi Sao', `price` = 4990000, `image` = 'https://media.travel.com.vn/Tour/tfd_240131095355_074901_SUN%20WORLD%20HON%20THOM%20(4).jpg', `file_name` = NULL, `destination` = 'Phú Quốc', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 150, `transport_id` = 1, `tour_type_id` = 1, `departure_slug` = NULL, `destination_slug` = NULL;
INSERT INTO `tour` SET `id` = 'NDSGN879', `name` = 'Phú Quốc: Thiên đường giải trí Vinwonder - Safari World - Hòn Thơm Nature Park - Cáp Treo Vượt Biển - Công Viên Nước Aquatopia', `price` = 5990000, `image` = 'https://media.travel.com.vn/TourFiles/10459/Aquatopia%20(6).jpg', `file_name` = NULL, `destination` = 'Phú Quốc', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 150, `transport_id` = 1, `tour_type_id` = 1, `departure_slug` = NULL, `destination_slug` = NULL;
INSERT INTO `tour` SET `id` = 'NDSGN880', `name` = 'Khám Phá Tây Ninh - Vùng Đất Địa Linh - Chinh Phục Đỉnh Thiêng', `price` = 1390000, `image` = 'https://media.travel.com.vn/TourFiles/6342/CHUA%20HANG.jpg', `file_name` = NULL, `destination` = 'Tây Ninh', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 80, `transport_id` = 2, `tour_type_id` = 1, `departure_slug` = NULL, `destination_slug` = NULL;
INSERT INTO `tour` SET `id` = 'NDSGN91', `name` = 'Miền Bắc: Sapa - Ngỡ Lạc Giữa Trời Âu (Trải Nghiệm Đẳng Cấp 5 sao Hôtel de la Coupole - MGallery)', `price` = 37990000, `image` = 'https://media.travel.com.vn/Tour/tfd_230621060253_761592_restaurant.jpg', `file_name` = NULL, `destination` = 'Sapa', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 80, `transport_id` = 1, `tour_type_id` = 4, `departure_slug` = NULL, `destination_slug` = NULL;
INSERT INTO `tour` SET `id` = 'NDSGN98', `name` = 'Miền Bắc: Hạ Long - Vịnh Lan Hạ - Cát Bà - Vũ Điệu biển khơi ( Trải nghiệm du thuyền đằng cấp Paradise Grand & M-Gallery Hotel Perle D’Orient )', `price` = 39990000, `image` = 'https://media.travel.com.vn/Tour/tfd_230719052427_625034_Paradise%20Grand.jpg', `file_name` = NULL, `destination` = 'Hạ Long', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 80, `transport_id` = 1, `tour_type_id` = 4, `departure_slug` = NULL, `destination_slug` = NULL;
INSERT INTO `tour` SET `id` = 'NDSGN99', `name` = 'Miền Tây: Khám Phá Hành Trình Xuôi Dòng Mê Kông Ấn Tượng (Trải nghiêm dịch vụ đẳng cấp 5 sao Azerai Cần Thơ Resort)', `price` = 19990000, `image` = 'https://media.travel.com.vn/Tour/tfd_230914015810_104707_Pool%20(resize).jpg', `file_name` = NULL, `destination` = 'Miền Tây', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 50, `transport_id` = 1, `tour_type_id` = 4, `departure_slug` = NULL, `destination_slug` = NULL;
INSERT INTO `tour` SET `id` = 'NNSGN100', `name` = 'Campuchia: Siem Reap - Phnom Penh (Khách Sạn 4*)', `price` = 6490000, `image` = 'https://media.travel.com.vn/Tour/tfd_240925050021_432655_Angkor%20Thom.jpg', `file_name` = NULL, `destination` = 'Campuchia', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 50, `transport_id` = 2, `tour_type_id` = 3, `departure_slug` = NULL, `destination_slug` = NULL;
INSERT INTO `tour` SET `id` = 'NNSGN1362', `name` = 'Thái Lan: Pattaya - Bangkok (Khách Sạn 5 Sao, Vườn Lan Nong Nooch, Tham Quan Wat Arun, Chợ Nổi Damnoen Saduak, Thưởng Thức Buffet Tối Tại Baiyoke Sky)', `price` = 10990000, `image` = 'https://media.travel.com.vn/Tour/tfd_240925035227_181920_Wat%20Arun%20temple.jpg', `file_name` = NULL, `destination` = 'Thái Lan', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 200, `transport_id` = 1, `tour_type_id` = 3, `departure_slug` = NULL, `destination_slug` = NULL;
INSERT INTO `tour` SET `id` = 'NNSGN138', `name` = 'Thái Lan: Vé Máy Bay Khứ Hồi Tp.HCM – Bangkok - Tp.HCM - Đã bao gồm 20kg ký gửi', `price` = 2200000, `image` = 'https://media.travel.com.vn/Tour/tfd_240927114330_659298_BKK%20shopping%20mall.jpg', `file_name` = NULL, `destination` = 'Thái Lan', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 200, `transport_id` = 1, `tour_type_id` = 2, `departure_slug` = NULL, `destination_slug` = NULL;
INSERT INTO `tour` SET `id` = 'NNSGN193', `name` = 'Singapore (Tặng vé tham quan Cloud Forest và Supertree Observatory, tặng Khu vườn giác quan Sensory Scape)', `price` = 14490000, `image` = 'https://media.travel.com.vn/Tour/tfd_240925024218_698234_Bay%20South%20Garden.jpg', `file_name` = NULL, `destination` = 'Singapore', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 200, `transport_id` = 1, `tour_type_id` = 3, `departure_slug` = NULL, `destination_slug` = NULL;
INSERT INTO `tour` SET `id` = 'NNSGN230', `name` = 'Indonesia - Bali: Đền suối thiêng Tampak Siring - Thác nước Blangsinga - Bali Bird Park', `price` = 12990000, `image` = 'https://media.travel.com.vn/Tour/tfd_240925032232_997335_Tanah%20Lot%20Temple.jpg', `file_name` = NULL, `destination` = 'Indonesia', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 200, `transport_id` = 1, `tour_type_id` = 3, `departure_slug` = NULL, `destination_slug` = NULL;
INSERT INTO `tour` SET `id` = 'NNSGN392', `name` = 'Trung Quốc: Nghi Xương - Công viên Trương Gia Giới - Phượng Hoàng cổ trấn - Hồ Bảo Phong - Đập Tam Hiệp', `price` = 15990000, `image` = 'https://media.travel.com.vn/Tour/tfd_240222033852_573340_Phoenix%20Town.jpg', `file_name` = NULL, `destination` = 'Trung Quốc', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 200, `transport_id` = 1, `tour_type_id` = 2, `departure_slug` = NULL, `destination_slug` = NULL;
INSERT INTO `tour` SET `id` = 'NNSGN94', `name` = 'Dubai: Du Thuyền Vịnh Marina Bay – Bữa tối trên không – Cafe bánh phủ vàng – Buffet tại khách sạn 5* - Tham quan vườn hoa Miracle', `price` = 74990000, `image` = 'https://media.travel.com.vn/Tour/tfd_240422104142_550582_dubai.jpg', `file_name` = NULL, `destination` = 'Dubai', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 200, `transport_id` = 1, `tour_type_id` = 4, `departure_slug` = NULL, `destination_slug` = NULL;
INSERT INTO `tour` SET `id` = 'NNSGN99', `name` = 'Nhật Bản: Tokyo - Núi Phú Sĩ - Oshino Hakkai - Kyoto - Osaka ( Trải Nghiệm Trực Thăng, Ăn Tối Du Thuyền Vịnh Tokyo, Thưởng Thức Bò Kobe)', `price` = 159990000, `image` = 'https://media.travel.com.vn/Tour/tfd_230807112605_542410_Kiyomizu-dera%20Temple.JPG', `file_name` = NULL, `destination` = 'Nhật Bản', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 200, `transport_id` = 1, `tour_type_id` = 4, `departure_slug` = NULL, `destination_slug` = NULL;
INSERT INTO `tour` SET `id` = 'TV2601', `name` = 'Ninh Bình – Tràng An, Hang Múa và cố đô Hoa Lư', `price` = 1290000, `image` = '/studio/hill.svg', `file_name` = NULL, `destination` = 'Ninh Bình', `departure_point` = 'Hà Nội', `slot` = 36, `transport_id` = 1, `tour_type_id` = 1, `departure_slug` = 'ha-noi', `destination_slug` = 'ninh-binh';
INSERT INTO `tour` SET `id` = 'TV2602', `name` = 'Mộc Châu – Đồi chè và thác Dải Yếm', `price` = 1790000, `image` = '/studio/hill.svg', `file_name` = NULL, `destination` = 'Mộc Châu', `departure_point` = 'Hà Nội', `slot` = 36, `transport_id` = 1, `tour_type_id` = 2, `departure_slug` = 'ha-noi', `destination_slug` = 'son-la';
INSERT INTO `tour` SET `id` = 'TV2603', `name` = 'Hạ Long – Du thuyền trên vịnh và đảo Ti Tốp', `price` = 3690000, `image` = '/studio/bay.svg', `file_name` = NULL, `destination` = 'Hạ Long', `departure_point` = 'Hà Nội', `slot` = 36, `transport_id` = 1, `tour_type_id` = 3, `departure_slug` = 'ha-noi', `destination_slug` = 'quang-ninh';
INSERT INTO `tour` SET `id` = 'TV2604', `name` = 'Sa Pa – Fansipan và bản Cát Cát', `price` = 2850000, `image` = '/studio/hill.svg', `file_name` = NULL, `destination` = 'Sa Pa', `departure_point` = 'Hà Nội', `slot` = 36, `transport_id` = 1, `tour_type_id` = 2, `departure_slug` = 'ha-noi', `destination_slug` = 'lao-cai';
INSERT INTO `tour` SET `id` = 'TV2605', `name` = 'Hà Giang – Đồng Văn, Mã Pí Lèng và sông Nho Quế', `price` = 3990000, `image` = '/studio/hill.svg', `file_name` = NULL, `destination` = 'Hà Giang', `departure_point` = 'Hà Nội', `slot` = 36, `transport_id` = 1, `tour_type_id` = 3, `departure_slug` = 'ha-noi', `destination_slug` = 'ha-giang';
INSERT INTO `tour` SET `id` = 'TV2606', `name` = 'Cao Bằng – Thác Bản Giốc và động Ngườm Ngao', `price` = 2990000, `image` = '/studio/hill.svg', `file_name` = NULL, `destination` = 'Cao Bằng', `departure_point` = 'Hà Nội', `slot` = 36, `transport_id` = 1, `tour_type_id` = 2, `departure_slug` = 'ha-noi', `destination_slug` = 'cao-bang';
INSERT INTO `tour` SET `id` = 'TV2607', `name` = 'Mai Châu – Bản Lác và thung lũng xanh', `price` = 1490000, `image` = '/studio/hill.svg', `file_name` = NULL, `destination` = 'Mai Châu', `departure_point` = 'Hà Nội', `slot` = 36, `transport_id` = 1, `tour_type_id` = 1, `departure_slug` = 'ha-noi', `destination_slug` = 'hoa-binh';
INSERT INTO `tour` SET `id` = 'TV2608', `name` = 'Cát Bà – Vịnh Lan Hạ và làng chài Cái Bèo', `price` = 2590000, `image` = '/studio/bay.svg', `file_name` = NULL, `destination` = 'Cát Bà', `departure_point` = 'Hà Nội', `slot` = 36, `transport_id` = 1, `tour_type_id` = 2, `departure_slug` = 'ha-noi', `destination_slug` = 'hai-phong';
INSERT INTO `tour` SET `id` = 'TV2609', `name` = 'Mù Cang Chải – Đèo Khau Phạ và ruộng bậc thang', `price` = 2790000, `image` = '/studio/hill.svg', `file_name` = NULL, `destination` = 'Mù Cang Chải', `departure_point` = 'Hà Nội', `slot` = 36, `transport_id` = 1, `tour_type_id` = 1, `departure_slug` = 'ha-noi', `destination_slug` = 'yen-bai';
INSERT INTO `tour` SET `id` = 'TV2610', `name` = 'Pù Luông – Bản Đôn và thác Hiêu', `price` = 2190000, `image` = '/studio/hill.svg', `file_name` = NULL, `destination` = 'Pù Luông', `departure_point` = 'Hà Nội', `slot` = 36, `transport_id` = 1, `tour_type_id` = 2, `departure_slug` = 'ha-noi', `destination_slug` = 'thanh-hoa';
INSERT INTO `tour` SET `id` = 'TV2611', `name` = 'Huế – Đại Nội và du thuyền sông Hương', `price` = 4690000, `image` = '/studio/temple.svg', `file_name` = NULL, `destination` = 'Huế', `departure_point` = 'Hà Nội', `slot` = 45, `transport_id` = 2, `tour_type_id` = 3, `departure_slug` = 'ha-noi', `destination_slug` = 'thua-thien-hue';
INSERT INTO `tour` SET `id` = 'TV2612', `name` = 'Hội An – Phố cổ và rừng dừa Bảy Mẫu', `price` = 4190000, `image` = '/studio/temple.svg', `file_name` = NULL, `destination` = 'Hội An', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 45, `transport_id` = 2, `tour_type_id` = 3, `departure_slug` = 'ho-chi-minh', `destination_slug` = 'quang-nam';
INSERT INTO `tour` SET `id` = 'TV2613', `name` = 'Đà Nẵng – Sơn Trà, Mỹ Khê và Bà Nà', `price` = 5390000, `image` = '/studio/bay.svg', `file_name` = NULL, `destination` = 'Đà Nẵng', `departure_point` = 'Hà Nội', `slot` = 45, `transport_id` = 2, `tour_type_id` = 3, `departure_slug` = 'ha-noi', `destination_slug` = 'da-nang';
INSERT INTO `tour` SET `id` = 'TV2614', `name` = 'Quảng Bình – Động Thiên Đường và suối Moọc', `price` = 5790000, `image` = '/studio/hill.svg', `file_name` = NULL, `destination` = 'Quảng Bình', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 45, `transport_id` = 2, `tour_type_id` = 4, `departure_slug` = 'ho-chi-minh', `destination_slug` = 'quang-binh';
INSERT INTO `tour` SET `id` = 'TV2615', `name` = 'Quy Nhơn – Kỳ Co và Eo Gió', `price` = 3890000, `image` = '/studio/dunes.svg', `file_name` = NULL, `destination` = 'Quy Nhơn', `departure_point` = 'Hà Nội', `slot` = 45, `transport_id` = 2, `tour_type_id` = 3, `departure_slug` = 'ha-noi', `destination_slug` = 'binh-dinh';
INSERT INTO `tour` SET `id` = 'TV2616', `name` = 'Phú Yên – Gành Đá Đĩa và Bãi Xép', `price` = 4290000, `image` = '/studio/bay.svg', `file_name` = NULL, `destination` = 'Phú Yên', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 45, `transport_id` = 2, `tour_type_id` = 3, `departure_slug` = 'ho-chi-minh', `destination_slug` = 'phu-yen';
INSERT INTO `tour` SET `id` = 'TV2617', `name` = 'Nha Trang – Vịnh Nha Trang và tháp Bà Ponagar', `price` = 4890000, `image` = '/studio/dunes.svg', `file_name` = NULL, `destination` = 'Nha Trang', `departure_point` = 'Hà Nội', `slot` = 45, `transport_id` = 2, `tour_type_id` = 3, `departure_slug` = 'ha-noi', `destination_slug` = 'khanh-hoa';
INSERT INTO `tour` SET `id` = 'TV2618', `name` = 'Đà Lạt – Hồ Tuyền Lâm và đồi chè Cầu Đất', `price` = 3490000, `image` = '/studio/hill.svg', `file_name` = NULL, `destination` = 'Đà Lạt', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 45, `transport_id` = 2, `tour_type_id` = 3, `departure_slug` = 'ho-chi-minh', `destination_slug` = 'lam-dong';
INSERT INTO `tour` SET `id` = 'TV2619', `name` = 'Phú Quốc – Cáp treo Hòn Thơm và bãi Sao', `price` = 6290000, `image` = '/studio/dunes.svg', `file_name` = NULL, `destination` = 'Phú Quốc', `departure_point` = 'Hà Nội', `slot` = 45, `transport_id` = 2, `tour_type_id` = 4, `departure_slug` = 'ha-noi', `destination_slug` = 'kien-giang';
INSERT INTO `tour` SET `id` = 'TV2620', `name` = 'Côn Đảo – Bãi Đầm Trầu và Hòn Bảy Cạnh', `price` = 7590000, `image` = '/studio/bay.svg', `file_name` = NULL, `destination` = 'Côn Đảo', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 45, `transport_id` = 2, `tour_type_id` = 4, `departure_slug` = 'ho-chi-minh', `destination_slug` = 'ba-ria---vung-tau';
INSERT INTO `tour` SET `id` = 'TV2621', `name` = 'Cần Thơ – Chợ nổi Cái Răng và bến Ninh Kiều', `price` = 1890000, `image` = '/studio/bay.svg', `file_name` = NULL, `destination` = 'Cần Thơ', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 36, `transport_id` = 1, `tour_type_id` = 1, `departure_slug` = 'ho-chi-minh', `destination_slug` = 'can-tho';
INSERT INTO `tour` SET `id` = 'TV2622', `name` = 'Bến Tre – Cồn Phụng và làng nghề kẹo dừa', `price` = 990000, `image` = '/studio/dunes.svg', `file_name` = NULL, `destination` = 'Bến Tre', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 36, `transport_id` = 1, `tour_type_id` = 2, `departure_slug` = 'ho-chi-minh', `destination_slug` = 'ben-tre';
INSERT INTO `tour` SET `id` = 'TV2623', `name` = 'An Giang – Rừng tràm Trà Sư và núi Sam', `price` = 2390000, `image` = '/studio/temple.svg', `file_name` = NULL, `destination` = 'An Giang', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 36, `transport_id` = 1, `tour_type_id` = 1, `departure_slug` = 'ho-chi-minh', `destination_slug` = 'an-giang';
INSERT INTO `tour` SET `id` = 'TV2624', `name` = 'Đồng Tháp – Vườn quốc gia Tràm Chim và làng hoa Sa Đéc', `price` = 1650000, `image` = '/studio/hill.svg', `file_name` = NULL, `destination` = 'Đồng Tháp', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 36, `transport_id` = 1, `tour_type_id` = 2, `departure_slug` = 'ho-chi-minh', `destination_slug` = 'dong-thap';
INSERT INTO `tour` SET `id` = 'TV2625', `name` = 'Cà Mau – Đất Mũi và rừng ngập mặn', `price` = 3290000, `image` = '/studio/bay.svg', `file_name` = NULL, `destination` = 'Cà Mau', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 36, `transport_id` = 1, `tour_type_id` = 3, `departure_slug` = 'ho-chi-minh', `destination_slug` = 'ca-mau';
INSERT INTO `tour` SET `id` = 'TV2626', `name` = 'Vũng Tàu – Bãi Sau và hải đăng Núi Nhỏ', `price` = 1390000, `image` = '/studio/dunes.svg', `file_name` = NULL, `destination` = 'Vũng Tàu', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 36, `transport_id` = 1, `tour_type_id` = 2, `departure_slug` = 'ho-chi-minh', `destination_slug` = 'ba-ria---vung-tau';
INSERT INTO `tour` SET `id` = 'TV2627', `name` = 'Mũi Né – Bàu Trắng và làng chài lúc bình minh', `price` = 2290000, `image` = '/studio/dunes.svg', `file_name` = NULL, `destination` = 'Mũi Né', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 36, `transport_id` = 1, `tour_type_id` = 1, `departure_slug` = 'ho-chi-minh', `destination_slug` = 'binh-thuan';
INSERT INTO `tour` SET `id` = 'TV2628', `name` = 'Tây Ninh – Núi Bà Đen và hồ Dầu Tiếng', `price` = 1090000, `image` = '/studio/temple.svg', `file_name` = NULL, `destination` = 'Tây Ninh', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 36, `transport_id` = 1, `tour_type_id` = 2, `departure_slug` = 'ho-chi-minh', `destination_slug` = 'tay-ninh';
INSERT INTO `tour` SET `id` = 'TV2629', `name` = 'Buôn Ma Thuột – Buôn Đôn và thác Dray Nur', `price` = 2590000, `image` = '/studio/hill.svg', `file_name` = NULL, `destination` = 'Buôn Ma Thuột', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 36, `transport_id` = 1, `tour_type_id` = 1, `departure_slug` = 'ho-chi-minh', `destination_slug` = 'dak-lak';
INSERT INTO `tour` SET `id` = 'TV2630', `name` = 'Pleiku – Biển Hồ và núi lửa Chư Đăng Ya', `price` = 3190000, `image` = '/studio/hill.svg', `file_name` = NULL, `destination` = 'Pleiku', `departure_point` = 'TP.Hồ Chí Minh', `slot` = 36, `transport_id` = 1, `tour_type_id` = 3, `departure_slug` = 'ho-chi-minh', `destination_slug` = 'gia-lai';
CREATE TABLE `tour_calendar` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `start_date` datetime(6) NOT NULL,
  `voucher_Id` int unsigned DEFAULT NULL,
  `tour_Id` varchar(30) DEFAULT NULL,
  `slot` int NOT NULL,
  `is_completed` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `voucherId` (`voucher_Id`),
  KEY `tourId` (`tour_Id`),
  CONSTRAINT `tour_calendar_ibfk_1` FOREIGN KEY (`voucher_Id`) REFERENCES `voucher` (`id`),
  CONSTRAINT `tour_calendar_ibfk_2` FOREIGN KEY (`tour_Id`) REFERENCES `tour` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO `tour_calendar` SET `id` = 43, `start_date` = '2026-12-12 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN103', `slot` = 80, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 45, `start_date` = '2026-12-14 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN1733', `slot` = 50, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 47, `start_date` = '2026-12-16 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN556', `slot` = 45, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 48, `start_date` = '2026-12-17 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN818', `slot` = 100, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 50, `start_date` = '2026-12-19 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN879', `slot` = 150, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 52, `start_date` = '2026-12-21 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN91', `slot` = 80, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 53, `start_date` = '2026-12-22 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN98', `slot` = 80, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 54, `start_date` = '2026-12-23 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN99', `slot` = 50, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 55, `start_date` = '2026-12-24 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NNSGN100', `slot` = 50, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 141, `start_date` = '2026-11-18 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN818', `slot` = 100, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 142, `start_date` = '2026-11-16 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NNSGN193', `slot` = 200, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 143, `start_date` = '2026-11-12 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN99', `slot` = 50, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 144, `start_date` = '2026-11-01 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NNSGN392', `slot` = 200, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 145, `start_date` = '2026-11-27 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN155', `slot` = 30, `is_completed` = NULL;
INSERT INTO `tour_calendar` SET `id` = 146, `start_date` = '2026-11-09 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN91', `slot` = 80, `is_completed` = NULL;
INSERT INTO `tour_calendar` SET `id` = 147, `start_date` = '2026-11-14 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN103', `slot` = 80, `is_completed` = NULL;
INSERT INTO `tour_calendar` SET `id` = 148, `start_date` = '2026-11-11 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN98', `slot` = 80, `is_completed` = NULL;
INSERT INTO `tour_calendar` SET `id` = 149, `start_date` = '2026-11-19 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NNSGN138', `slot` = 200, `is_completed` = NULL;
INSERT INTO `tour_calendar` SET `id` = 150, `start_date` = '2027-01-03 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN99', `slot` = 50, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 151, `start_date` = '2027-01-06 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN556', `slot` = 45, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 152, `start_date` = '2027-01-09 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN307', `slot` = 80, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 153, `start_date` = '2027-01-11 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NNSGN392', `slot` = 200, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 154, `start_date` = '2027-01-13 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NNSGN99', `slot` = 200, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 155, `start_date` = '2027-01-17 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN155', `slot` = 30, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 156, `start_date` = '2027-01-21 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN98', `slot` = 80, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 157, `start_date` = '2027-01-23 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDHAN131', `slot` = 60, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 158, `start_date` = '2027-01-25 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NNSGN193', `slot` = 200, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 159, `start_date` = '2027-01-28 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NNSGN138', `slot` = 200, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 160, `start_date` = '2027-02-02 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN91', `slot` = 80, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 161, `start_date` = '2027-02-05 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NNSGN1362', `slot` = 200, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 162, `start_date` = '2027-02-07 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NNSGN99', `slot` = 200, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 163, `start_date` = '2027-02-11 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDHAN131', `slot` = 60, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 164, `start_date` = '2027-02-15 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NNSGN193', `slot` = 200, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 165, `start_date` = '2027-02-16 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NNSGN138', `slot` = 200, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 166, `start_date` = '2027-02-20 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NNSGN94', `slot` = 200, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 167, `start_date` = '2027-02-24 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN99', `slot` = 50, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 168, `start_date` = '2027-02-28 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN98', `slot` = 80, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 169, `start_date` = '2026-01-04 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN103', `slot` = 80, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 170, `start_date` = '2026-01-08 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN155', `slot` = 30, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 171, `start_date` = '2026-01-12 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN1733', `slot` = 50, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 172, `start_date` = '2026-01-16 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN307', `slot` = 80, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 173, `start_date` = '2026-01-19 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN556', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 174, `start_date` = '2026-01-23 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN818', `slot` = 100, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 175, `start_date` = '2026-01-27 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN871', `slot` = 150, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 176, `start_date` = '2026-01-31 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN879', `slot` = 150, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 177, `start_date` = '2026-02-03 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN880', `slot` = 80, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 178, `start_date` = '2026-02-06 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN91', `slot` = 80, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 179, `start_date` = '2026-02-09 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN98', `slot` = 80, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 180, `start_date` = '2026-02-11 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN99', `slot` = 50, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 181, `start_date` = '2026-02-14 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NNSGN138', `slot` = 200, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 182, `start_date` = '2026-02-17 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NNSGN392', `slot` = 200, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 183, `start_date` = '2026-02-19 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NNSGN94', `slot` = 200, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 184, `start_date` = '2026-02-22 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2601', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 185, `start_date` = '2026-02-25 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2602', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 186, `start_date` = '2026-02-28 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2603', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 187, `start_date` = '2026-03-04 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2604', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 188, `start_date` = '2026-03-08 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2605', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 189, `start_date` = '2026-03-12 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2606', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 190, `start_date` = '2026-03-16 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2607', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 191, `start_date` = '2026-03-19 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2608', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 192, `start_date` = '2026-03-23 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2609', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 193, `start_date` = '2026-03-27 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2610', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 194, `start_date` = '2026-03-31 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2611', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 195, `start_date` = '2026-04-03 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2612', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 196, `start_date` = '2026-04-06 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2613', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 197, `start_date` = '2026-04-09 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2614', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 198, `start_date` = '2026-04-12 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2615', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 199, `start_date` = '2026-04-15 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2616', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 200, `start_date` = '2026-04-18 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2617', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 201, `start_date` = '2026-04-21 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2618', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 202, `start_date` = '2026-04-24 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2619', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 203, `start_date` = '2026-04-27 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2620', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 204, `start_date` = '2026-04-30 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2621', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 205, `start_date` = '2026-05-03 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2622', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 206, `start_date` = '2026-05-06 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2623', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 207, `start_date` = '2026-05-09 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2624', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 208, `start_date` = '2026-05-11 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2625', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 209, `start_date` = '2026-05-14 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2626', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 210, `start_date` = '2026-05-17 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2627', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 211, `start_date` = '2026-05-20 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2628', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 212, `start_date` = '2026-05-22 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2629', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 213, `start_date` = '2026-05-25 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2630', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 214, `start_date` = '2026-05-28 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN103', `slot` = 80, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 215, `start_date` = '2026-05-31 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN155', `slot` = 30, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 216, `start_date` = '2026-06-03 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN1733', `slot` = 50, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 217, `start_date` = '2026-06-05 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN307', `slot` = 80, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 218, `start_date` = '2026-06-07 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN556', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 219, `start_date` = '2026-06-09 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN818', `slot` = 100, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 220, `start_date` = '2026-06-11 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN871', `slot` = 150, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 221, `start_date` = '2026-06-13 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN879', `slot` = 150, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 222, `start_date` = '2026-06-15 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN880', `slot` = 80, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 223, `start_date` = '2026-06-17 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN91', `slot` = 80, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 224, `start_date` = '2026-06-19 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN98', `slot` = 80, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 225, `start_date` = '2026-06-21 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN99', `slot` = 50, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 226, `start_date` = '2026-06-23 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NNSGN138', `slot` = 200, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 227, `start_date` = '2026-06-25 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NNSGN392', `slot` = 200, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 228, `start_date` = '2026-06-27 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NNSGN94', `slot` = 200, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 229, `start_date` = '2026-06-30 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2601', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 230, `start_date` = '2026-07-03 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2602', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 231, `start_date` = '2026-07-05 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2603', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 232, `start_date` = '2026-07-07 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2604', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 233, `start_date` = '2026-07-09 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2605', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 234, `start_date` = '2026-07-11 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2606', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 235, `start_date` = '2026-07-13 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2607', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 236, `start_date` = '2026-07-15 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2608', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 237, `start_date` = '2026-07-17 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2609', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 238, `start_date` = '2026-07-19 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2610', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 239, `start_date` = '2026-07-21 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2611', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 240, `start_date` = '2026-07-23 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2612', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 241, `start_date` = '2026-07-25 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2613', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 242, `start_date` = '2026-07-27 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2614', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 243, `start_date` = '2026-07-29 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2615', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 244, `start_date` = '2026-07-31 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2616', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 245, `start_date` = '2026-08-03 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2617', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 246, `start_date` = '2026-08-06 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2618', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 247, `start_date` = '2026-08-08 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2619', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 248, `start_date` = '2026-08-11 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2620', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 249, `start_date` = '2026-08-13 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2621', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 250, `start_date` = '2026-08-16 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2622', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 251, `start_date` = '2026-08-18 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2623', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 252, `start_date` = '2026-08-21 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2624', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 253, `start_date` = '2026-08-23 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2625', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 254, `start_date` = '2026-08-26 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2626', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 255, `start_date` = '2026-08-28 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2627', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 256, `start_date` = '2026-08-31 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2628', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 257, `start_date` = '2026-09-04 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2629', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 258, `start_date` = '2026-09-07 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2630', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 259, `start_date` = '2026-09-10 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN103', `slot` = 80, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 260, `start_date` = '2026-09-13 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN155', `slot` = 30, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 261, `start_date` = '2026-09-17 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN1733', `slot` = 50, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 262, `start_date` = '2026-09-20 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN307', `slot` = 80, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 263, `start_date` = '2026-09-23 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN556', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 264, `start_date` = '2026-09-26 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN818', `slot` = 100, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 265, `start_date` = '2026-09-30 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN871', `slot` = 150, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 266, `start_date` = '2026-10-04 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN879', `slot` = 150, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 267, `start_date` = '2026-10-07 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN880', `slot` = 80, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 268, `start_date` = '2026-10-11 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN91', `slot` = 80, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 269, `start_date` = '2026-10-14 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN98', `slot` = 80, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 270, `start_date` = '2026-10-17 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NDSGN99', `slot` = 50, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 271, `start_date` = '2026-10-21 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NNSGN138', `slot` = 200, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 272, `start_date` = '2026-10-24 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NNSGN392', `slot` = 200, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 273, `start_date` = '2026-10-27 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'NNSGN94', `slot` = 200, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 274, `start_date` = '2026-10-31 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2601', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 275, `start_date` = '2026-11-04 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2602', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 276, `start_date` = '2026-11-08 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2603', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 277, `start_date` = '2026-11-11 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2604', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 278, `start_date` = '2026-11-15 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2605', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 279, `start_date` = '2026-11-19 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2606', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 280, `start_date` = '2026-11-22 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2607', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 281, `start_date` = '2026-11-26 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2608', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 282, `start_date` = '2026-11-30 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2609', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 283, `start_date` = '2026-12-03 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2610', `slot` = 36, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 284, `start_date` = '2026-12-06 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2611', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 285, `start_date` = '2026-12-08 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2612', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 286, `start_date` = '2026-12-11 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2613', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 287, `start_date` = '2026-12-13 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2614', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 288, `start_date` = '2026-12-16 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2615', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 289, `start_date` = '2026-12-18 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2616', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 290, `start_date` = '2026-12-21 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2617', `slot` = 45, `is_completed` = 1;
INSERT INTO `tour_calendar` SET `id` = 291, `start_date` = '2026-12-23 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2601', `slot` = 36, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 292, `start_date` = '2026-12-25 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2602', `slot` = 36, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 293, `start_date` = '2026-12-27 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2603', `slot` = 36, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 294, `start_date` = '2026-12-29 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2604', `slot` = 36, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 295, `start_date` = '2026-12-31 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2605', `slot` = 36, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 296, `start_date` = '2027-01-02 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2606', `slot` = 36, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 297, `start_date` = '2027-01-04 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2607', `slot` = 36, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 298, `start_date` = '2027-01-06 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2608', `slot` = 36, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 299, `start_date` = '2027-01-08 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2609', `slot` = 36, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 300, `start_date` = '2027-01-10 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2610', `slot` = 36, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 301, `start_date` = '2027-01-12 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2611', `slot` = 45, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 302, `start_date` = '2027-01-14 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2612', `slot` = 45, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 303, `start_date` = '2027-01-16 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2613', `slot` = 45, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 304, `start_date` = '2027-01-18 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2614', `slot` = 45, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 305, `start_date` = '2027-01-20 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2615', `slot` = 45, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 306, `start_date` = '2027-01-22 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2616', `slot` = 45, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 307, `start_date` = '2027-01-24 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2617', `slot` = 45, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 308, `start_date` = '2027-01-26 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2618', `slot` = 45, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 309, `start_date` = '2027-01-28 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2619', `slot` = 45, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 310, `start_date` = '2027-01-30 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2620', `slot` = 45, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 311, `start_date` = '2027-02-01 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2621', `slot` = 36, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 312, `start_date` = '2027-02-03 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2622', `slot` = 36, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 313, `start_date` = '2027-02-05 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2623', `slot` = 36, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 314, `start_date` = '2027-02-07 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2624', `slot` = 36, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 315, `start_date` = '2027-02-09 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2625', `slot` = 36, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 316, `start_date` = '2027-02-11 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2626', `slot` = 36, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 317, `start_date` = '2027-02-13 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2627', `slot` = 36, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 318, `start_date` = '2027-02-15 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2628', `slot` = 36, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 319, `start_date` = '2027-02-17 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2629', `slot` = 36, `is_completed` = 0;
INSERT INTO `tour_calendar` SET `id` = 320, `start_date` = '2027-02-19 00:00:00.000000', `voucher_Id` = NULL, `tour_Id` = 'TV2630', `slot` = 36, `is_completed` = 0;
CREATE TABLE `tour_detail` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `file_name` varchar(255) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `sight_seeing` varchar(255) DEFAULT NULL,
  `cuisine` varchar(255) DEFAULT NULL,
  `suitable_people` varchar(255) DEFAULT NULL,
  `time_suiable` varchar(255) DEFAULT NULL,
  `transport` varchar(255) DEFAULT NULL,
  `sale_description` varchar(255) DEFAULT NULL,
  `tour_Id` varchar(30) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `tourId` (`tour_Id`),
  CONSTRAINT `tour_detail_ibfk_1` FOREIGN KEY (`tour_Id`) REFERENCES `tour` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
INSERT INTO `tour_detail` SET `id` = 1, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Núi Phú Sĩ, Nhật Bản, Tokyo, Kyoto, Osaka', `cuisine` = 'Buffet sáng, Theo thực đơn', `suitable_people` = 'Cặp đôi, Gia đình nhiều thế hệ, Thanh niên', `time_suiable` = 'Quanh năm', `transport` = 'Máy bay, Xe du lịch', `sale_description` = 'Đã bao gồm trong giá tour', `tour_Id` = 'NDSGN103';
INSERT INTO `tour_detail` SET `id` = 2, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Dubai', `cuisine` = 'Buffet sáng, Theo thực đơn', `suitable_people` = 'Cặp đôi, Gia đình nhiều thế hệ, Thanh niên', `time_suiable` = 'Quanh năm', `transport` = 'Máy bay, Xe du lịch', `sale_description` = 'Đã bao gồm trong giá tour', `tour_Id` = 'NNSGN94';
INSERT INTO `tour_detail` SET `id` = 3, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Cầu Cần Thơ, Cái Bè Princess, Cái Bè, Đò Chèo Cái Bè', `cuisine` = 'Buffet sáng, Theo thực đơn', `suitable_people` = 'Cặp đôi, Gia đình nhiều thế hệ, Thanh niên', `time_suiable` = 'Quanh năm', `transport` = 'Xe du lịch', `sale_description` = 'Đã bao gồm trong giá tour', `tour_Id` = 'NDSGN99';
INSERT INTO `tour_detail` SET `id` = 4, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Đảo Tuần Châu, Vịnh Hạ Long', `cuisine` = 'Buffet sáng, Theo thực đơn', `suitable_people` = 'Cặp đôi, Gia đình nhiều thế hệ, Thanh niên', `time_suiable` = 'Quanh năm', `transport` = 'Máy bay, Xe du lịch', `sale_description` = 'Ưu đãi trực tiếp vào giá tour', `tour_Id` = 'NDSGN98';
INSERT INTO `tour_detail` SET `id` = 5, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Núi Fansipan, Sun World Fansipan Legend, Sapa', `cuisine` = 'Buffet sáng, Theo thực đơn', `suitable_people` = 'Cặp đôi, Gia đình nhiều thế hệ, Thanh niên', `time_suiable` = 'Quanh năm', `transport` = 'Máy bay, Xe du lịch', `sale_description` = 'Đã bao gồm trong giá tour', `tour_Id` = 'NDSGN91';
INSERT INTO `tour_detail` SET `id` = 6, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Thành Cổ Phượng Hoàng, Trương Gia Giới', `cuisine` = 'Buffet sáng, Theo thực đơn', `suitable_people` = 'Cặp đôi, Gia đình nhiều thế hệ, Thanh niên', `time_suiable` = 'Quanh năm', `transport` = 'Máy bay, Xe du lịch', `sale_description` = 'Đã bao gồm trong giá tour', `tour_Id` = 'NNSGN392';
INSERT INTO `tour_detail` SET `id` = 7, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Bangkok', `cuisine` = NULL, `suitable_people` = NULL, `time_suiable` = 'Quanh năm', `transport` = NULL, `sale_description` = 'Đã bao gồm ưu đãi trong giá tour', `tour_Id` = 'NNSGN138';
INSERT INTO `tour_detail` SET `id` = 8, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Grand World Phú Quốc, Thiền Viện Trúc Lâm Hộ Quốc, Chợ Đêm Phú Quốc', `cuisine` = 'Theo thực đơn, Đặc sản địa phương', `suitable_people` = 'Gia đình nhiều thế hệ', `time_suiable` = 'Quanh năm', `transport` = 'Máy bay, Xe du lịch', `sale_description` = 'Đã bao gồm ưu đãi trong giá tour', `tour_Id` = 'NDSGN818';
INSERT INTO `tour_detail` SET `id` = 9, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Bảo tàng Làng Chài Xưa, Bùn khoáng Mũi Né, Bàu Trắng', `cuisine` = 'Buffet sáng, Theo thực đơn, Đặc sản địa phương', `suitable_people` = 'Gia đình nhiều thế hệ', `time_suiable` = 'Quanh năm', `transport` = 'Máy bay, Xe du lịch', `sale_description` = 'Đã bao gồm ưu đãi trong giá tour', `tour_Id` = 'NDSGN556';
INSERT INTO `tour_detail` SET `id` = 10, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Đà Nẵng, Bà Nà Hills, Phố cổ Hội An', `cuisine` = 'Buffet sáng, Theo thực đơn, Đặc sản địa phương', `suitable_people` = 'Gia đình nhiều thế hệ', `time_suiable` = 'Quanh năm', `transport` = 'Máy bay, Xe du lịch', `sale_description` = 'Đã bao gồm ưu đãi trong giá tour', `tour_Id` = 'NDSGN307';
INSERT INTO `tour_detail` SET `id` = 11, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Núi Fansipan, Sun World Fansipan Legend, Sapa', `cuisine` = 'Buffet sáng, Theo thực đơn, Đặc sản địa phương', `suitable_people` = 'Gia đình nhiều thế hệ', `time_suiable` = 'Quanh năm', `transport` = 'Máy bay, Xe du lịch', `sale_description` = 'Đã bao gồm ưu đãi trong giá tour', `tour_Id` = 'NDSGN155';
INSERT INTO `tour_detail` SET `id` = 12, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Sapa, Núi Fansipan, Mộc Châu, Mù Cang Chải, Đèo Khau Phạ, Nghĩa Lộ, Bảo Tàng Điện Biên Phủ, Ruộng bậc thang, Sun World Fansipan Legend, Đèo Pha Đin', `cuisine` = 'Buffet sáng, Theo thực đơn', `suitable_people` = 'Cặp đôi, Gia đình nhiều thế hệ, Thanh niên', `time_suiable` = 'Quanh năm', `transport` = 'Máy bay, Xe du lịch', `sale_description` = 'Đã bao gồm trong giá tour', `tour_Id` = 'NDSGN1733';
INSERT INTO `tour_detail` SET `id` = 13, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Bãi Sao, Chợ Đêm Phú Quốc, Hòn Thơm - Cáp Treo, Hòn Thơm - Công Viên Nước Aquatopia, Sunset Town - Quảng Trường La Mã', `cuisine` = 'Theo thực đơn', `suitable_people` = 'Cặp đôi, Gia đình nhiều thế hệ, Thanh niên', `time_suiable` = 'Quanh năm', `transport` = 'Máy bay, Xe du lịch', `sale_description` = 'Đã bao gồm trong giá tour', `tour_Id` = 'NDSGN871';
INSERT INTO `tour_detail` SET `id` = 14, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Hòn Thơm - Cáp Treo, Grand World Phú Quốc, Vinpearl Safari, Công Viên Chủ Đề VinWonders', `cuisine` = 'Buffet sáng, Theo thực đơn, Đặc sản địa phương', `suitable_people` = 'Cặp đôi, Gia đình nhiều thế hệ, Thanh niên', `time_suiable` = 'Quanh năm', `transport` = 'Máy bay, Xe du lịch', `sale_description` = 'Đã bao gồm trong giá tour', `tour_Id` = 'NDSGN879';
INSERT INTO `tour_detail` SET `id` = 15, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Đại Tượng Phật Di Lặc Bằng Đá Sa Thạch, Tượng Phật Bà “Tây Bổ Đà Sơn”, Chùa Hang 1, Cột mốc 986m - Núi Bà Đen, Sun World Ba Den Mountain (tuyến cáp treo Vân Sơn), Chùa Hang', `cuisine` = 'Theo thực đơn', `suitable_people` = 'Cặp đôi, Gia đình nhiều thế hệ, Thanh niên', `time_suiable` = 'Quanh năm', `transport` = 'Máy bay, Xe du lịch', `sale_description` = 'Đã bao gồm trong giá tour', `tour_Id` = 'NDSGN880';
INSERT INTO `tour_detail` SET `id` = 16, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Grand World Phú Quốc, Thiền Viện Trúc Lâm Hộ Quốc, Chợ Đêm Phú Quốc', `cuisine` = 'Theo thực đơn, Đặc sản địa phương', `suitable_people` = 'Gia đình nhiều thế hệ', `time_suiable` = 'Quanh năm', `transport` = 'Máy bay, Xe du lịch', `sale_description` = 'Đã ưu đãi trực tiếp vào giá tour', `tour_Id` = 'NDSGN818';
INSERT INTO `tour_detail` SET `id` = 17, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Đà Nẵng, Bà Nà Hills, Phố cổ Hội An', `cuisine` = 'Buffet sáng, Theo thực đơn, Đặc sản địa phương', `suitable_people` = 'Cặp đôi, Gia đình nhiều thế hệ, Thanh niên', `time_suiable` = 'Quanh năm', `transport` = 'Máy bay, Xe du lịch', `sale_description` = 'Đã ưu đãi trực tiếp vào giá tour', `tour_Id` = 'NDSGN307';
INSERT INTO `tour_detail` SET `id` = 18, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Bảo tàng Làng Chài Xưa, Bùn khoáng Mũi Né, Bàu Trắng', `cuisine` = 'Buffet sáng, Theo thực đơn, Đặc sản địa phương', `suitable_people` = 'Cặp đôi, Gia đình nhiều thế hệ, Thanh niên', `time_suiable` = 'quanh năm', `transport` = 'Xe du lịch', `sale_description` = 'đã bao gồm ưu đãi trong giá tour', `tour_Id` = 'NDSGN556';
INSERT INTO `tour_detail` SET `id` = 19, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Bangkok', `cuisine` = NULL, `suitable_people` = NULL, `time_suiable` = 'quanh năm', `transport` = NULL, `sale_description` = 'đã bao gồm ưu đãi trong giá tour', `tour_Id` = 'NNSGN138';
INSERT INTO `tour_detail` SET `id` = 20, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Thành Cổ Phượng Hoàng, Trương Gia Giới', `cuisine` = 'Buffet sáng, Theo thực đơn', `suitable_people` = 'Cặp đôi, Gia đình nhiều thế hệ, Thanh niên', `time_suiable` = 'Quanh năm', `transport` = 'Máy bay, Xe du lịch', `sale_description` = 'Đã bao gồm trong giá tour', `tour_Id` = 'NNSGN392';
INSERT INTO `tour_detail` SET `id` = 21, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Tràng An, Hang Múa và cố đô Hoa Lư', `cuisine` = 'Dê núi, cơm cháy', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2601';
INSERT INTO `tour_detail` SET `id` = 22, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Đồi chè và thác Dải Yếm', `cuisine` = 'Bê chao, sữa tươi', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2602';
INSERT INTO `tour_detail` SET `id` = 23, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Du thuyền trên vịnh và đảo Ti Tốp', `cuisine` = 'Chả mực, hải sản', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2603';
INSERT INTO `tour_detail` SET `id` = 24, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Fansipan và bản Cát Cát', `cuisine` = 'Cá hồi, lẩu rau rừng', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2604';
INSERT INTO `tour_detail` SET `id` = 25, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Đồng Văn, Mã Pí Lèng và sông Nho Quế', `cuisine` = 'Bánh cuốn trứng', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2605';
INSERT INTO `tour_detail` SET `id` = 26, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Thác Bản Giốc và động Ngườm Ngao', `cuisine` = 'Vịt quay, bánh áp chao', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2606';
INSERT INTO `tour_detail` SET `id` = 27, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Bản Lác và thung lũng xanh', `cuisine` = 'Cơm lam, gà đồi', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2607';
INSERT INTO `tour_detail` SET `id` = 28, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Vịnh Lan Hạ và làng chài Cái Bèo', `cuisine` = 'Tu hài, bề bề', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2608';
INSERT INTO `tour_detail` SET `id` = 29, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Đèo Khau Phạ và ruộng bậc thang', `cuisine` = 'Xôi nếp Tú Lệ', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2609';
INSERT INTO `tour_detail` SET `id` = 30, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Bản Đôn và thác Hiêu', `cuisine` = 'Vịt Cổ Lũng', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2610';
INSERT INTO `tour_detail` SET `id` = 31, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Đại Nội và du thuyền sông Hương', `cuisine` = 'Bún bò, bánh bèo', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Máy bay và xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2611';
INSERT INTO `tour_detail` SET `id` = 32, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Phố cổ và rừng dừa Bảy Mẫu', `cuisine` = 'Cao lầu, mì Quảng', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Máy bay và xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2612';
INSERT INTO `tour_detail` SET `id` = 33, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Sơn Trà, Mỹ Khê và Bà Nà', `cuisine` = 'Bánh tráng cuốn thịt heo', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Máy bay và xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2613';
INSERT INTO `tour_detail` SET `id` = 34, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Động Thiên Đường và suối Moọc', `cuisine` = 'Cháo canh, bánh bột lọc', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Máy bay và xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2614';
INSERT INTO `tour_detail` SET `id` = 35, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Kỳ Co và Eo Gió', `cuisine` = 'Bánh xèo tôm nhảy', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Máy bay và xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2615';
INSERT INTO `tour_detail` SET `id` = 36, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Gành Đá Đĩa và Bãi Xép', `cuisine` = 'Mắt cá ngừ, bánh hỏi', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Máy bay và xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2616';
INSERT INTO `tour_detail` SET `id` = 37, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Vịnh Nha Trang và tháp Bà Ponagar', `cuisine` = 'Nem nướng, bún cá', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Máy bay và xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2617';
INSERT INTO `tour_detail` SET `id` = 38, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Hồ Tuyền Lâm và đồi chè Cầu Đất', `cuisine` = 'Lẩu gà lá é', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Máy bay và xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2618';
INSERT INTO `tour_detail` SET `id` = 39, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Cáp treo Hòn Thơm và bãi Sao', `cuisine` = 'Bún quậy, gỏi cá trích', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Máy bay và xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2619';
INSERT INTO `tour_detail` SET `id` = 40, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Bãi Đầm Trầu và Hòn Bảy Cạnh', `cuisine` = 'Hải sản, mứt hạt bàng', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Máy bay và xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2620';
INSERT INTO `tour_detail` SET `id` = 41, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Chợ nổi Cái Răng và bến Ninh Kiều', `cuisine` = 'Bánh cống, lẩu mắm', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2621';
INSERT INTO `tour_detail` SET `id` = 42, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Cồn Phụng và làng nghề kẹo dừa', `cuisine` = 'Cá tai tượng, kẹo dừa', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2622';
INSERT INTO `tour_detail` SET `id` = 43, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Rừng tràm Trà Sư và núi Sam', `cuisine` = 'Bún cá, bánh bò thốt nốt', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2623';
INSERT INTO `tour_detail` SET `id` = 44, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Vườn quốc gia Tràm Chim và làng hoa Sa Đéc', `cuisine` = 'Cơm hạt sen', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2624';
INSERT INTO `tour_detail` SET `id` = 45, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Đất Mũi và rừng ngập mặn', `cuisine` = 'Cua Cà Mau', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2625';
INSERT INTO `tour_detail` SET `id` = 46, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Bãi Sau và hải đăng Núi Nhỏ', `cuisine` = 'Bánh khọt', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2626';
INSERT INTO `tour_detail` SET `id` = 47, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Bàu Trắng và làng chài lúc bình minh', `cuisine` = 'Bánh căn, hải sản', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2627';
INSERT INTO `tour_detail` SET `id` = 48, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Núi Bà Đen và hồ Dầu Tiếng', `cuisine` = 'Bánh canh Trảng Bàng', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2628';
INSERT INTO `tour_detail` SET `id` = 49, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Buôn Đôn và thác Dray Nur', `cuisine` = 'Cà phê, cơm lam', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2629';
INSERT INTO `tour_detail` SET `id` = 50, `file_name` = NULL, `url` = NULL, `sight_seeing` = 'Biển Hồ và núi lửa Chư Đăng Ya', `cuisine` = 'Phở khô Gia Lai', `suitable_people` = 'Gia đình, nhóm bạn', `time_suiable` = 'Theo lịch khởi hành', `transport` = 'Xe du lịch', `sale_description` = 'Giá niêm yết theo lịch khởi hành', `tour_Id` = 'TV2630';
CREATE TABLE `user` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_name` varchar(60) NOT NULL,
  `pass_word` varchar(60) NOT NULL,
  `name` varchar(30) NOT NULL,
  `phone_number` varchar(11) DEFAULT NULL,
  `email` varchar(40) DEFAULT NULL,
  `address` varchar(60) DEFAULT NULL,
  `role` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
CREATE TABLE `tour_order` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `total_price` double DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL,
  `order_date` datetime NOT NULL,
  `total_member` int DEFAULT NULL,
  `user_Id` int unsigned DEFAULT NULL,
  `tour_Id` varchar(30) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `userId` (`user_Id`),
  KEY `tourId` (`tour_Id`),
  CONSTRAINT `tour_order_ibfk_1` FOREIGN KEY (`user_Id`) REFERENCES `user` (`id`),
  CONSTRAINT `tour_order_ibfk_2` FOREIGN KEY (`tour_Id`) REFERENCES `tour` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
CREATE TABLE `user_tour_order` (
  `user_Id` int unsigned NOT NULL,
  `tour_order_Id` int unsigned NOT NULL,
  `status` varchar(30) DEFAULT NULL,
  `tour_start_date` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`user_Id`,`tour_order_Id`),
  KEY `tourOrderId` (`tour_order_Id`),
  CONSTRAINT `user_tour_order_ibfk_1` FOREIGN KEY (`user_Id`) REFERENCES `user` (`id`),
  CONSTRAINT `user_tour_order_ibfk_2` FOREIGN KEY (`tour_order_Id`) REFERENCES `tour_order` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
CREATE TABLE `member` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(30) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `bod` varchar(40) DEFAULT NULL,
  `role` int NOT NULL,
  `tour_order_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `tourOrderID` (`tour_order_id`),
  CONSTRAINT `member_ibfk_1` FOREIGN KEY (`tour_order_id`) REFERENCES `tour_order` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
SET FOREIGN_KEY_CHECKS=1;
