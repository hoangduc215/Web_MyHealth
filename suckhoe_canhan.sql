

-- Tạo cơ sở dữ liệu
CREATE DATABASE IF NOT EXISTS suckhoe_canhan CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE suckhoe_canhan;

-- Bảng NguoiDung
CREATE TABLE NguoiDung (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ho_ten VARCHAR(100),
    email VARCHAR(100),
    so_dien_thoai INT,
    mat_khau VARCHAR(255),
    ngay_sinh DATE,
    gioi_tinh ENUM('Nam', 'Nu', 'Khac'),
    hinh_anh VARCHAR(255),
    reset_token VARCHAR(10)
);

-- Bảng QuanTriVien
CREATE TABLE QuanTriVien (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ten_dang_nhap VARCHAR(50),
    mat_khau VARCHAR(255)
);

-- Bảng BaiViet
CREATE TABLE BaiViet (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tieu_de VARCHAR(200),
    mo_ta TEXT,
    noi_dung LONGTEXT,
    ngay_dang DATE,
    id_quan_tri_vien INT,
    hinh_anh VARCHAR(255),
    loai_bai_viet ENUM('dinh_duong', 'benh_ly', 'luyen_tap') NOT NULL,
    FOREIGN KEY (id_quan_tri_vien) REFERENCES QuanTriVien(id) ON DELETE SET NULL
);

-- Bảng ThongKeSucKhoe
CREATE TABLE ThongKeSucKhoe (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_nguoi_dung INT,
    can_nang FLOAT,
    chieu_cao FLOAT,
    BMI FLOAT,
    huyet_ap_tam_thu INT,
    huyet_ap_tam_truong INT,
    nhip_tim INT,
    duong_huyet FLOAT,
    ngay_ghi_nhan DATE,
    ghi_chu VARCHAR(255),
    FOREIGN KEY (id_nguoi_dung) REFERENCES NguoiDung(id) ON DELETE CASCADE
);

-- Bảng cau hỏi
CREATE TABLE cauhoi (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ho_ten VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    so_dien_thoai VARCHAR(20),
    chu_de VARCHAR(100) NOT NULL,
    loai_cau_hoi ENUM('hoi_bs', 'ho_tro') NOT NULL,
    noi_dung TEXT NOT NULL,
    ngay_gui DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Dữ liệu bảng cau hỏi
INSERT INTO cauhoi (ho_ten, email, so_dien_thoai, chu_de, loai_cau_hoi, noi_dung)
VALUES
('Nguyễn Văn A', 'nguyenvana@example.com', '0912345678', 'Tư vấn huyết áp cao', 'hoi_bs', 'Tôi bị huyết áp cao, xin hỏi cách kiểm soát hiệu quả?'),
('Trần Thị B', 'tranthib@example.com', '0987654321', 'Chế độ dinh dưỡng cho người tiểu đường', 'ho_tro', 'Xin tư vấn chế độ ăn phù hợp cho người bệnh tiểu đường.'),
('Lê Văn C', 'levanc@example.com', NULL, 'Khó ngủ thường xuyên', 'ho_tro', 'Tôi bị mất ngủ kéo dài, cần làm gì để cải thiện?'),
('Phạm Thị D', 'phamthid@example.com', '0901122334', 'Mụn trứng cá tuổi dậy thì', 'hoi_bs', 'Tôi bị mụn trứng cá nhiều, có cách nào điều trị hiệu quả không?'),
('Hoàng Văn E', 'hoangvane@example.com', '0933445566', 'Tư vấn thai kỳ 3 tháng đầu', 'hoi_bs', 'Xin hỏi trong 3 tháng đầu thai kỳ cần chú ý gì về dinh dưỡng và sức khỏe?');


-- Thêm dữ liệu mẫu cho NguoiDung
INSERT INTO NguoiDung (ho_ten, email, so_dien_thoai, mat_khau, ngay_sinh, gioi_tinh, hinh_anh) VALUES
('Nguyen Van A', 'a@gmail.com', 123456789, 'a', '1990-01-01', 'Nam', 'default_avatar.png'),
('Tran Thi B', 'b@gmail.com', 987654321, 'b', '1992-02-02', 'Nu', 'default_avatar.png'),
('Le Van C', 'c@gmail.com', 112233445, 'c', '1985-03-03', 'Nam', 'default_avatar.png'),
('Pham Thi D', 'd@gmail.com', 556677889, 'd', '1995-04-04', 'Nu', 'default_avatar.png'),
('Hoang Van E', 'e@gmail.com', 667788990, 'e', '2000-05-05', 'Nam', 'default_avatar.png'),
('Tran Thi F', 'f@gmail.com', 987654321, 'f', '1992-02-02', 'Nu', 'default_avatar.png'),
('Le Van G', 'g@gmail.com', 112233445, 'g', '1985-03-03', 'Nam', 'default_avatar.png'),
('Pham Thi H', 'h@gmail.com', 556677889, 'h', '1995-04-04', 'Nu', 'default_avatar.png'),
('Hoang Van I', 'i@gmail.com', 667788990, 'i', '2000-05-05', 'Nam', 'default_avatar.png'),
('Tran Thi K', 'k@gmail.com', 987654321, 'k', '1992-02-02', 'Nu', 'default_avatar.png'),
('Le Van L', 'l@gmail.com', 112233445, 'l', '1985-03-03', 'Nam', 'default_avatar.png'),
('Pham Thi M', 'm@gmail.com', 556677889, 'm', '1995-04-04', 'Nu', 'default_avatar.png'),
('Hoang Van N', 'n@gmail.com', 667788990, 'n', '2000-05-05', 'Nam', 'default_avatar.png');

-- Thêm dữ liệu mẫu cho QuanTriVien
INSERT INTO QuanTriVien (ten_dang_nhap, mat_khau) VALUES
('admin', 'admin'),
('hoangduc', 'hoangduc');

-- Thêm dữ liệu mẫu cho ThongKeSucKhoe
INSERT INTO ThongKeSucKhoe (id_nguoi_dung, can_nang, chieu_cao, BMI, huyet_ap_tam_thu, huyet_ap_tam_truong, nhip_tim, duong_huyet, ngay_ghi_nhan, ghi_chu) VALUES
(1, 60.5, 170, 20.95, 120, 80, 72, 5.5, '2025-07-20', 'Ghi chu 1'),
(2, 55.0, 160, 21.48, 118, 78, 70, 5.2, '2025-07-20', 'Ghi chu 2'),
(3, 70.0, 175, 22.86, 125, 82, 75, 6.0, '2025-07-20', 'Ghi chu 3'),
(4, 65.0, 165, 23.88, 122, 79, 74, 5.8, '2025-07-20', 'Ghi chu 4'),
(2, 60.5, 170, 20.95, 120, 80, 72, 5.5, '2025-07-24', 'Ghi chu 1'),
(1, 55.0, 160, 21.48, 118, 78, 70, 5.2, '2025-07-25', 'Ghi chu 2'),
(4, 70.0, 175, 22.86, 125, 82, 75, 6.0, '2025-07-25', 'Ghi chu 3'),
(3, 65.0, 165, 23.88, 122, 79, 74, 5.8, '2025-07-23', 'Ghi chu 4'),
(4, 60.5, 170, 20.95, 120, 80, 72, 5.5, '2025-07-29', 'Ghi chu 1'),
(3, 55.0, 160, 21.48, 118, 78, 70, 5.2, '2025-07-28', 'Ghi chu 2'),
(2, 70.0, 175, 22.86, 125, 82, 75, 6.0, '2025-07-29', 'Ghi chu 3'),
(1, 65.0, 165, 23.88, 122, 79, 74, 5.8, '2025-07-29', 'Ghi chu 4');

-- Thêm dữ liệu mẫu cho BaiViet
INSERT INTO BaiViet (tieu_de, loai_bai_viet, mo_ta, noi_dung, ngay_dang, id_quan_tri_vien, hinh_anh) VALUES
('Mẹo để ăn uống lành mạnh', 'dinh_duong' ,'Những mẹo dinh dưỡng giúp bạn duy trì sức khỏe lâu dài.', 'Một chế độ ăn uống cân bằng lành mạnh bao gồm nhiều loại thực phẩm, bao gồm nhiều trái cây, rau và thực phẩm giàu tinh bột như bánh mì nguyên cám và ngũ cốc nguyên hạt; một số thực phẩm giàu protein như thịt, cá, trứng và đậu lăng; và một số thực phẩm từ sữa. Những lời khuyên thiết thực dưới đây có thể giúp bạn đưa ra những lựa chọn lành mạnh hơn.

1. Ăn uống lành mạnh là gì ?
Thực hiện một chế độ ăn uống lành mạnh không phải là việc đưa ra những giới hạn nghiêm ngặt, giữ cho mình gầy đi một cách phi thực tế, hoặc tước bỏ những thực phẩm mà mình yêu thích. Thay vào đó, đó là cảm giác thoải mái, tràn đầy năng lượng, nâng cao sức khỏe và tinh thần của chính bản thân mình.

Ăn uống lành mạnh không cần quá phức tạp. Nhiều người có thể cảm thấy choáng ngợp bởi tất cả những lời khuyên về dinh dưỡng và chế độ ăn uống trái ngược nhau tồn tại hàng ngày trên các trang báo hay mạng xã hội. Có vẻ như đối với mỗi chuyên gia nói với chúng ta về một loại thực phẩm nào đó tốt cho bản thân mình, bạn sẽ thấy một câu nói khác hoàn toàn ngược lại. Sự thật là mặc dù một số loại thực phẩm hoặc chất dinh dưỡng cụ thể đã được chứng minh là có tác dụng có lợi cho tâm trạng, nhưng chế độ ăn uống tổng thể của chúng ta mới là điều quan trọng nhất. Nền tảng của một chế độ ăn uống lành mạnh chính là thay thế thực phẩm chế biến sẵn bằng thực phẩm thực bất cứ khi nào có thể. Ăn thực phẩm càng gần với cách mà thiên nhiên đã tạo ra chúng càng có thể tạo ra sự khác biệt rất lớn đối với cách bạn suy nghĩ, nhìn và cảm nhận.

Bằng cách sử dụng những mẹo đơn giản sau đây, mỗi người trong chúng ta có thể vượt qua sự bối rối và học cách tạo ra - và tuân thủ - một chế độ ăn uống ngon, đa dạng và bổ dưỡng, tốt cho tâm trí cũng như cho cơ thể của mình.

2. Một số mẹo đơn giản để làm cho chế độ ăn uống của bạn lành mạnh hơn
2.1. Nhai kỹ no lâu
Tốc độ ăn ảnh hưởng đến lượng thức ăn chúng ta ăn cũng như khả năng tăng cân. Trên thực tế, các nghiên cứu so sánh các tốc độ ăn khác nhau cho thấy những người ăn nhanh thường có nguy cơ béo phì cao hơn tới 115% so với những người ăn chậm. Cảm giác thèm ăn, ăn bao nhiêu và no bao nhiêu đều là do hormone kiểm soát. Những hormone này báo hiệu cho não của chúng ta biết chúng ta đang đói hay no. Tuy nhiên, phải mất khoảng 20 phút để não bộ nhận được những thông điệp này, vì vậy ăn chậm hơn sẽ cho não đủ thời gian cần thiết để nhận biết rằng bạn đã no. Các nghiên cứu đã xác nhận điều này, cho thấy rằng ăn chậm có thể làm giảm lượng calo bạn tiêu thụ trong bữa ăn và giúp bạn giảm cân

Ăn chậm có liên quan đến việc nhai kỹ hơn, điều này cũng có liên quan đến việc duy trì cân nặng tốt hơn. Do đó, chỉ cần ăn chậm hơn và nhai kỹ hơn, bạn có thể giảm nguy cơ ăn quá nhiều và tăng cân.

2.2. Chọn bánh mì nguyên hạt - không tinh chế
Bạn có thể dễ dàng thực hiện chế độ ăn uống lành mạnh hơn một chút bằng cách chọn bánh mì nguyên hạt thay cho bánh mì ngũ cốc tinh chế truyền thống. Trái ngược với ngũ cốc tinh chế, có liên quan đến nhiều vấn đề sức khỏe, ngũ cốc nguyên hạt có liên quan đến nhiều lợi ích sức khỏe, bao gồm giảm nguy cơ mắc bệnh tiểu đường tuýp 2, bệnh tim và ung thư. Chúng cũng là một nguồn cung cấp chất xơ, vitamin B và một số khoáng chất, như kẽm, sắt, magie và mangan.

Có rất nhiều loại bánh mì được làm từ ngũ cốc nguyên hạt, và nhiều loại thậm chí còn ngon hơn cả bánh mì tinh chế. Chỉ cần nhớ đọc nhãn để đảm bảo rằng bánh mì của mình ăn chỉ được làm từ ngũ cốc nguyên hạt, không phải hỗn hợp ngũ cốc nguyên hạt và ngũ cốc tinh chế. Tốt nhất là bánh mì có chứa hạt hoặc ngũ cốc nguyên hạt.


Bánh mì nguyên hạt là loại thực phẩm phù hợp với chế độ ăn lành mạnh
Bánh mì nguyên hạt là loại thực phẩm phù hợp với chế độ ăn lành mạnh
2.3. Thêm sữa chua Hy Lạp vào chế độ ăn uống
Sữa chua Hy Lạp (hay sữa chua kiểu Hy Lạp) đặc và sánh hơn sữa chua thông thường. Nó đã được làm căng để loại bỏ whey dư thừa, là phần nước của sữa. Kết quả cuối cùng là một loại sữa chua sẽ có hàm lượng chất béo và protein cao hơn sữa chua thông thường. Trên thực tế, nó chứa nhiều hơn gấp ba lần lượng protein có trong cùng một lượng sữa chua thông thường, hoặc lên đến 9 gam protein/ 100 gam sữa.

Ăn một nguồn protein tốt giúp chúng ta cảm thấy no lâu hơn, qua đó giúp kiểm soát sự thèm ăn và ăn ít calo hơn. Hơn nữa, vì sữa chua Hy Lạp đã được làm mới nên nó chứa ít carbs và lactose hơn sữa chua thông thường, rất thích hợp cho những người theo chế độ ăn kiêng low - carb hoặc là không dung nạp lactose. Chỉ cần thay thế một số đồ ăn nhẹ hoặc các loại sữa chua thông thường bằng sữa chua Hy Lạp để có được một lượng protein và chất dinh dưỡng dồi dào.

Các chuyên gia dinh dưỡng khuyến cáo nên chọn những loại không có hương vị, vì những loại có hương vị có thể được đóng gói thêm đường và các thành phần không lành mạnh khác.

2.4. Không mua sắm mà không lên danh sách
Có hai chiến lược quan trọng cần áp dụng khi chúng ta đi mua hàng tạp hóa: lập danh sách mua sắm của mình trước thời hạn và không đến cửa hàng trong tình trạng đói. Không lên kế hoạch chính xác về những gì cần mua, đặc biệt là thực phẩm sẽ dẫn đến việc dư thừa hoặc mua phải những thứ không cần thiết, trong khi cơn đói có thể làm trầm trọng thêm sự thôi thúc về các món ăn của chúng ta.

Để đảm bảo mua đúng, mua đủ, hãy lập kế hoạch trước và viết ra những thứ mình cần mua và chỉ tập trung vào những thứ đó. Bằng cách này và tuân theo danh sách của mình, bạn sẽ không chỉ mua được những món đồ tốt cho sức khỏe của mình mà còn tiết kiệm được tiền và có những thực phẩm lành mạnh quanh nhà.

2.5. Ăn trứng, ưu tiên cho bữa sáng
Trứng rất tốt cho sức khỏe, đặc biệt nếu được ăn vào buổi sáng. Chúng rất giàu protein chất lượng cao và nhiều chất dinh dưỡng thiết yếu mà mọi người thường không được cung cấp đủ, chẳng hạn như choline.


Khi xem xét các nghiên cứu so sánh các loại bữa sáng phù hợp với lượng calo khác nhau, trứng được đưa lên hàng đầu. Ăn trứng vào buổi sáng sẽ giúp tăng cảm giác no. Điều này đã được chứng minh là khiến mọi người tiêu thụ ít calo hơn trong 36 giờ tới, điều này có thể khá hữu ích cho việc giảm cân. Một nghiên cứu ở những người đàn ông trẻ khỏe mạnh và phù hợp cho thấy rằng trứng tạo ra cảm giác no, ít đói hơn và giảm ham muốn ăn hơn đáng kể so với bữa sáng gồm ngũ cốc hoặc bánh sừng bò

Trên thực tế, những người đàn ông ăn trứng vào bữa sáng thường tự động ăn ít hơn 270 - 470 calo trong bữa trưa và bữa tối tự chọn, so với những người ăn các bữa sáng khác. Do đó, chỉ cần thay thế bữa sáng hiện tại của bạn bằng trứng có thể mang lại những lợi ích lớn cho sức khỏe của bạn.


Một chế độ ăn lành mạnh nên được bổ sung thêm trứng
Một chế độ ăn lành mạnh nên được bổ sung thêm trứng
2.6. Tăng lượng protein trong chế độ ăn
Protein thường được coi là vua của các chất dinh dưỡng và dường như nó có một số siêu năng lực. Do khả năng ảnh hưởng đến kích thích tố đói và no của mỗi người, nó là loại thực phẩm chứa nhiều chất dinh dưỡng đa lượng nhất.

Một nghiên cứu cho thấy rằng chỉ cần tăng lượng protein từ 15% lên 30% lượng calo sẽ khiến mọi người ăn ít hơn 441 calo mỗi ngày, mà sẽ không chủ động hạn chế lượng tiêu thụ của họ. Hơn nữa, protein giúp bạn duy trì khối lượng cơ, xác định tốc độ trao đổi chất của cơ thể. Ăn nhiều protein có thể làm tăng số lượng calo bạn đốt cháy lên 80 đến 100 mỗi ngày.

Điều này đặc biệt quan trọng để ngăn ngừa sự mất khối lượng cơ có thể xảy ra trong quá trình giảm cân và khi chúng ta già đi.

Cố gắng bổ sung một nguồn protein vào mỗi bữa ăn chính và bữa ăn nhẹ. Nó sẽ giúp cho bạn cảm thấy no lâu hơn, hạn chế cảm giác thèm ăn và khiến bạn ít ăn quá mức. Các nguồn cung cấp protein tốt gồm có các sản phẩm từ sữa, các loại hạt, bơ đậu phộng, trứng, đậu và thịt nạc.

2.7. Uống đủ nước
Uống đủ nước rất quan trọng đối với sức khỏe của mỗi người. Nhiều nghiên cứu đã chỉ ra được uống nước có thể có lợi cho việc giảm cân, duy trì cân nặng và thậm chí làm tăng nhẹ số lượng calo bạn đốt cháy hàng ngày.

Các nghiên cứu cũng đã chỉ ra rằng uống nước trước bữa ăn có thể làm giảm sự thèm ăn và lượng calo trong bữa ăn tiếp theo ở người trung niên và người lớn tuổi. Điều đó nói lên rằng, điều quan trọng nhất là uống nước thay vì các loại đồ uống khác. Điều này có thể làm giảm đáng kể lượng đường và lượng calo trong cơ thể bạn.

Những người uống chủ yếu là nước đã được chứng minh là việc tiêu thụ trung bình ít hơn 200 calo mỗi ngày so với những người uống các loại đồ uống khác.

2.8. Hạn chế đồ ăn nướng hoặc chiên
Cách bạn chế biến thức ăn có thể thay đổi đáng kể ảnh hưởng của nó đối với sức khỏe của bạn. Nướng, xào, chiên và rán đều là những phương pháp phổ biến để chế biến thịt và cá.

Tuy nhiên, trong các loại phương pháp nấu ăn này, một số hợp chất có khả năng gây độc được hình thành, chẳng hạn như hydrocacbon thơm đa vòng (PAH), sản phẩm cuối glycation nâng cao (AGEs) và amin dị vòng (HCAs). Tất cả các hợp chất này đều có liên quan đến một số bệnh, bao gồm ung thư và bệnh tim

Các phương pháp nấu ăn lành mạnh hơn bao gồm nấu, ninh, nấu chậm, luộc, nấu áp suất, hầm và nấu sous-vide. Những phương pháp này không thúc đẩy sự hình thành của các hợp chất có hại này và do đó làm cho thực phẩm của chúng ta trở nên lành mạnh hơn. Tuy nhiên, không có gì là chắc chắn để nói rằng bạn không thể thỉnh thoảng thưởng thức món nướng hoặc chiên ngập dầu, nhưng hãy cố gắng sử dụng những phương pháp đó một cách hạn chế nhất có thể.

2.9. Bổ sung Omega-3 và Vitamin D
Một số lượng đáng ngạc nhiên người trên khắp thế giới bị thiếu vitamin D, bao gồm 42% dân số Hoa Kỳ. Vitamin D là một loại vitamin tan trong chất béo, rất quan trọng đối với sức khỏe của xương và chức năng của hệ thống miễn dịch trong cơ thể của chúng ta. Trên thực tế, mỗi tế bào trong cơ thể bạn đều có một thụ thể đối với vitamin D, cho thấy tầm quan trọng của nó.

Vitamin D được tìm thấy trong rất ít thực phẩm, nhưng hải sản béo thường chứa hàm lượng cao nhất.

Axit béo omega-3 là một chất dinh dưỡng thường thiếu khác được tìm thấy trong hải sản béo. Chúng có nhiều vai trò quan trọng trong cơ thể, bao gồm giảm viêm, duy trì sức khỏe tim và thúc đẩy chức năng não. Chế độ ăn phương Tây thường rất giàu axit béo omega-6, chất này thúc đẩy quá trình viêm nhiễm và có liên quan đến nhiều bệnh mạn tính. Omega-3 giúp chống lại chứng viêm này và giữ cho cơ thể ở trạng thái cân bằng hơn.

Nếu bạn không ăn hải sản béo thường xuyên, bạn nên cân nhắc dùng thực phẩm bổ sung. Omega-3 và vitamin D thường có thể được tìm thấy cùng nhau trong nhiều loại thực phẩm bổ sung.

2.10. Cố gắng ăn trái cây tự nhiên thay vì uống chúng
Trái cây rất tốt cho sức khỏe. Chúng chứa nhiều nước, chất xơ, vitamin và chất chống oxy hóa. Các nghiên cứu đã nhiều lần liên kết việc ăn trái cây với việc giảm nguy cơ mắc một số bệnh, chẳng hạn như bệnh tim, tiểu đường và ung thư. Bởi vì trái cây có chứa lượng chất xơ và các hợp chất thực vật khác nhau, đường của chúng thường được tiêu hóa rất chậm và không gây ra đột biến lớn về lượng đường trong máu. Tuy nhiên, điều này cũng không áp dụng cho nước ép trái cây. Nhiều loại nước trái cây thậm chí không được làm từ trái cây thật, mà là nước cô đặc và đường. Chúng thậm chí có thể chứa nhiều đường như một loại nước ngọt có đường.


Uống đủ nước là điều kiện cần khi thực hiện chế độ ăn lành mạnh
Uống đủ nước là điều kiện cần khi thực hiện chế độ ăn lành mạnh
Ngay cả nước ép trái cây thực sự cũng thiếu chất xơ và sức đề kháng nhai do trái cây nguyên chất cung cấp. Điều này làm cho nước ép trái cây có nhiều khả năng làm tăng lượng đường trong máu của bạn. Nó cũng khiến bạn dễ tiêu thụ quá nhiều trong một lần.

Thay đổi hoàn toàn chế độ ăn uống của một người cùng lúc có thể là một điều không tưởng. Thay vào đó, hãy cố gắng kết hợp một số thay đổi nhỏ trong bài viết này để làm cho chế độ ăn uống của mình trở nên lành mạnh hơn. Một số mẹo mà chúng tôi cung cấp sẽ giúp bạn giữ cho khẩu phần ăn hợp lý, trong khi những mẹo khác sẽ giúp bạn bổ sung chất dinh dưỡng hoặc thích nghi với điều gì đó mới mẻ. Kết hợp với nhau, chúng sẽ có tác động lớn đến việc làm cho chế độ ăn uống tổng thể của bạn lành mạnh và bền vững hơn mà không có sự thay đổi lớn trong thói quen của bạn.

Hãy thường xuyên theo dõi website MyHealth by HoangDuc để cập nhật thông tin chăm sóc sức khỏe hữu ích và để lại thông tin khi cần bác sĩ tư vấn hỗ trợ nhé!

Để đặt lịch khám tại viện, Quý khách vui lòng bấm số HOTLINE hoặc đặt lịch trực tiếp TẠI ĐÂY. Tải và đặt lịch khám tự động trên ứng dụng MyVinmec để quản lý, theo dõi lịch và đặt hẹn mọi lúc mọi nơi ngay trên ứng dụng.

Nguồn tham khảo: helpguide.org, eatforhealth.gov.au, healthline.com', '2025-07-22', 1, 'bai1.jpg'),
('Các bài tập cho một trái tim khỏe mạnh', 'luyen_tap','Các bài tập đơn giản mà hiệu quả cho sức khỏe tim mạch.', 'Tập thể dục khiến các cơ cần nhiều máu và oxy hơn. Điều này khiến tim và phổi phải làm việc nhiều, theo thời gian có thể làm cho các bộ phận này của cơ thể bạn khỏe hơn. Như vậy, các bài tập tốt cho tim mạch giúp bạn có cuộc sống khỏe mạnh hơn.

1. Tập thể dục có ích lợi gì cho trái tim?
Trái tim có thể được coi là bộ phận quan trọng nhất của cơ thể giúp bạn bơm máu giàu oxy đến các cơ quan. Trái tim được cấu tạo từ cơ tim và sẽ trở nên mạnh mẽ hơn và khỏe mạnh hơn nếu bạn có một cuộc sống năng động.

Tập thể dục thường xuyên mang lại các lợi ích cho sức khỏe như sau:

Tăng cơ;
Tăng cường chức năng tim phổi;
Tăng cường giấc ngủ ngon;
Giảm nguy cơ mắc các bệnh tim mạch, cao huyết áp và tiểu đường;
Đốt cháy calo;
Giảm cholesterol "xấu" LDL;
Tăng cholesterol "tốt" HDL;
Cơ chế của việc này là khi bạn tập thể dục, các cơ cần nhiều máu và oxy hơn khi chúng nghỉ ngơi. Điều này khiến tim và phổi phải làm việc nhiều hơn, theo thời gian có thể làm cho các bộ phận này của cơ thể bạn khỏe hơn. Khi tim, phổi của bạn trở nên khỏe hơn, lưu lượng máu và oxy trong cơ thể cũng sẽ được cải thiện. Như vậy, các bài tập tốt cho tim mạch giúp bạn có cuộc sống khỏe mạnh hơn.

2. Các bài tập tốt cho tim mạch
Có nhiều bài tập thể dục cho trái tim khỏe, bạn có thể chọn lựa một bài tập mà bạn yêu thích và tập luyện đều đặn để duy trì sức khỏe trái tim.

Bạn có thể áp dụng một số bài tập thể dụng sau:

2.1.Thể dục nhịp điệu Aerobic (cardio)
Với các bài tập nhịp điệu, các cơ được vận động với tốc độ nhanh và bạn thở mạnh, nhịp tim tăng, qua đó, làm tăng cường sức khỏe tim mạch. Các bài tập thể dục nhịp điệu cũng có thể bao gồm:

Nhảy dây: Ưu điểm của nhảy dây là bạn có thể thực hiện bất cứ nơi đâu và bất cứ thời gian nào. Nhảy dây 150 phút/ tuần là bài tập tốt cho tim mạch.
Chạy bộ/đi bộ: Đây là những phương pháp vận động giúp tim hoạt động tốt hơn.
Bơi lội: Đây không chỉ là bài tập tốt cho tim mạch mà còn tác động vào chân và cơ bụng.
Đi xe đạp: Có rất nhiều cách để thực hiện các bài tập tốt cho tim mạch. Thay vì đi xe máy, ôtô, bạn có thể đi xe đạp để tăng cường sức khỏe trái tim.
2.2. Các bài tập kéo giãn cơ tốt cho tim mạch
Để các cơ linh hoạt hơn, bạn nên tập luyện thêm các bài tập giãn cơ. Đây là một bài tập giúp thư giãn cơ bắp vào cuối mỗi buổi tập, giúp tăng cường lưu thông máu đến cơ, cung cấp oxy và dinh dưỡng cho cơ hồi phục và giảm đau sau mỗi buổi tập. Quá trình tập giãn cơ chỉ cần kéo dài khoảng 10 phút sau buổi tập.


Bài tập kéo giãn cơ nằm trong số các bài tập tốt cho tim mạch
Bài tập kéo giãn cơ nằm trong số các bài tập tốt cho tim mạch
2.3. Tập luyện sức bền tốt cho tim mạch
Bạn có thể tập các bài tập sử dụng tạ, bài tập dây đàn hồi (resistance bands) hoặc luyện tập các bài tập yoga với tần suất 2-3 lần mỗi tuần để phục hồi cơ bắp giữa các buổi tập.

3. Hướng dẫn một số bài tập cho một trái tim khỏe mạnh
Với những bạn mới bắt đầu tập luyện, bạn nên bắt đầu bằng các động tác nhẹ nhàng trước. Một số bài tập tốt cho tim mạch dành cho người mới gồm:

3.1. Bài tập tốt cho tim mạch cơ bản
Bài tập High knees
Bài tập High knees (nâng cao đùi) liên quan đến việc chạy tại chỗ, vì vậy bạn có thể thực hiện ở bất kỳ đâu với không gian tối thiểu.

Đứng hai chân rộng bằng hông và hai tay có thả lỏng thoải mái bên hông. Nâng một đầu gối về phía ngực, sau đó hạ chân xuống và lặp lại với đầu gối bên kia. Tiếp tục xen kẽ đầu gối, nâng cánh tay lên và xuống.


Lưu ý luôn giữ cổ, lưng thẳng và luôn siết chặt cơ bụng khi tập. Về cách hít thở, khi nâng đùi lên, bạn thở ra và hít vào khi hạ chân xuống.

Bài tập Butt kicks
Butt kicks (gót chạm mông) là động tác ngược lại với việc kê cao gối. Thay vì nâng đầu gối lên cao về phía trước, bạn sẽ nâng gót chân về sau và cố gắng chạm mông.

Cách thực hiện tương tự, đứng hai chân rộng bằng hông và hai tay thả lỏng thoải mái bên hông. Đưa một gót chân về phía mông của bạn, sau đó hạ chân xuống và lặp lại với gót chân còn lại. Thực hiện tiếp tục xen kẽ và nâng tay theo vận động.

Bài tập Crab walk
Động tác Crab walk (cua bò) giúp hệ tim mạch hoạt động hiệu quả hơn và tăng cường sức mạnh cho cánh tay trên khi tập lưng, cơ lõi và chân.

Đầu tiên, ngồi trên sàn, đầu gối cong và bàn chân đặt xuống sàn. Đặt tay trên sàn, các ngón tay hướng về phía trước, sau đó, nâng hông lên khỏi sàn. “Đi bộ” về phía sau bằng cách sử dụng cánh tay này và chân kia.


Những bài tập thể dục cho trái tim khỏe có thể áp dụng bài tập Crab walk
Những bài tập thể dục cho trái tim khỏe có thể áp dụng bài tập Crab walk
3.2. Bài tập cardio nâng cao
Khi bạn đã quen với các bài tập thể dục cơ bản, bạn nên tập thêm các bài tập tốt cho tim mạch nâng cao như sau:

Bài tập Squat jumps
Squat jumps (nhảy xổm) thông thường là một động tác nâng tạ nhằm vào phần dưới cơ thể. Bằng cách thêm một bước nhảy, bạn có thể biến nó thành một bài tập tốt cho tim mạch nâng cao.

Đầu tiên, đúng hai bàn chân rộng bằng vai, tiếp theo là gập đầu gối và hạ xuống thành tư thế ngồi xổm. Đưa tay ra sau và nhanh chóng vung cánh tay về phía trước, hướng lên trên và nhảy về phía trước. Tiếp đất một cách nhẹ nhàng trong tư thế ngồi xổm. Lặp lại động tác tiếp tục. Trong không gian hẹp, bạn có thể xoay người và nhảy về vị trí cũ.

Standing alternating toe touches
Bài tập Standing alternating toe touches (đứng xen kẽ các ngón chân chạm nhau) vận động cánh tay, cơ lõi và chân của bạn, giúp vận động tốt cho tim mạch toàn thân.

Đầu tiên, đứng hai chân rộng bằng vai và giơ hai tay sang ngang. Rút cơ bụng (cơ lõi). Giữ chân phải thẳng, gập người xuống đồng thời giơ tay trái chạm ngón chân phải, tay phải giơ lên trời. Làm ngược lại với tay phải chạm ngón chân trái.

Bài tập Plank jacks
Bài tập Plank jacks yêu cầu lực cánh tay của bạn để hỗ trợ trọng lượng cơ thể khi bạn di chuyển chân nhanh.

Bắt đầu trong tư thế plank với hai tay chống xuống sàn, khủy tay hướng ra ngoài, hai chân dang rộng và giữ thẳng cơ thể. Sau đó, khép hai chân lại và thực hiện nhảy dang rộng hai chân rộng hơn vai rồi sau đó trở về. Tiến hành lặp lại động tác.

4. Bạn nên tập bài tập tốt cho tim mạch bao lâu mỗi ngày?
Cố gắng dành ít nhất 150 phút mỗi tuần tập luyện với cường độ vừa phải, tức là khoảng 30 phút mỗi ngày, ít nhất 5 ngày một tuần. Sau đó tăng dần cường độ tập để có hiệu quả tốt nhất cho sức khỏe.

Lưu ý khi tập bài tập thể dục cho trái tim khỏe, bạn hãy giữ tốc độ thấp trong vài phút khi bắt đầu và kết thúc buổi tập. Bằng cách đó, bạn khởi động làm ấm và thư giãn cuối mỗi lần luyện tập.

Nếu bạn thấy cơ bắp bị đau nhẹ trong một hoặc hai ngày sau khi tập luyện là điều bình thường khi bạn mới tập thể dục. Điều này sẽ mất dần khi cơ thể bạn quen với việc luyện tập. Tuy nhiên, nếu bạn bị đau hoặc tức ở ngực hoặc phần trên của cơ thể, đổ mồ hôi lạnh, khó thở, nhịp tim nhanh hoặc không đều hoặc cảm thấy chóng mặt, choáng váng, hoặc rất mệt mỏi thì hãy liên hệ với các bác sĩ.

Như vậy, luyện tập các bài tập tốt cho tim mạch là một phần quan trọng giúp bạn có một cuộc sống lâu dài và khỏe mạnh. Tuy nhiên, khá khó để duy trì các bài tập một cách đều đặn, vì thế bạn có thể thử các bài tập khác nhau để tìm ra bài tập yêu thích của mình.

Để đặt lịch khám tại viện, Quý khách vui lòng bấm số HOTLINE hoặc đặt lịch trực tiếp TẠI ĐÂY. Tải và đặt lịch khám tự động trên ứng dụng MyVinmec để quản lý, theo dõi lịch và đặt hẹn mọi lúc mọi nơi ngay trên ứng dụng.

Nguồn tham khảo: webmd.com, healthline.com', '2025-07-22', 2, 'bai2.jpg'),
('Mất ngủ: Nguyên nhân, triệu chứng và cách chẩn đoán','benh_ly', 'Bí quyết để bạn dễ dàng có một giấc ngủ sâu và ngon.', 'Mất ngủ là một dạng rối loạn giấc ngủ bao gồm khó đi vào giấc ngủ, khó ngủ. Vậy nguyên nhân là do đâu? Triệu chứng và cách chẩn đoán bệnh như thế nào?

Mất ngủ là bệnh gì?
Mất ngủ có thể hiểu đơn giản là thường xuyên gặp các vấn đề liên quan đến giấc ngủ. Cụ thể ra, mất ngủ là một loại rối loạn giấc ngủ thường gặp bao gồm các trường hợp bị khó ngủ, thiếu ngủ, thức giấc nửa đêm, ngủ không sâu giấc, hoặc thức dậy sớm. Bệnh mất ngủ dẫn đến tình trạng thiếu năng lượng, giảm tập trung và nhiều hệ lụy sức khỏe (suy giảm trí nhớ, bệnh tim mạch, rối loạn tâm sinh lý)…

Hiện nay, mất ngủ này ngày càng phổ biến, số lượng người đến thăm khám đang ngày càng gia tăng và có xu hướng trẻ hóa (khoảng 25% là người từ 18-30 tuổi). Tình trạng mất ngủ có thể xảy ra với bất cứ ai, không phân biệt giới tính, tuổi tác hay địa vị xã hội.

“Theo các chuyên gia ở Quỹ Nghiên cứu Giấc ngủ Quốc gia Mỹ, mỗi người trưởng thành cần ngủ trung bình 7 – 9 tiếng. Đặc biệt, giấc ngủ cũng cần đủ “chất”, tức là liền mạch, sâu giấc, sáng dậy tỉnh táo, sảng khoái, yêu đời.” (1)

mat ngu la gi

Mất ngủ là một loại rối loạn giấc ngủ rất phổ biến

Nguyên nhân khiến bạn bị mất ngủ
Có rất nhiều nguyên nhân mất ngủ và dưới đây là một số nguyên nhân thường gặp nhất hiện nay: (2)

Căng thẳng: Áp lực học tập, lo lắng về cuộc sống, suy nghĩ nhiều về công việc, chuyện tình cảm, gia đình. Đột ngột đối mặt với biến cố, sự kiện gây chấn thương tâm lý như mất người thân, ly hôn, mất việc…Đây là một trong những lý do mất ngủ.
Thay đổi nhịp sinh hoạt: Nhịp sinh học của chúng ta giống như một chiếc đồng hồ, hoạt động có chu kì gồm: Ngủ – thức. Khi bạn thay đổi lịch làm việc liên tục, đi du lịch, di chuyển đến một nơi khác lệch múi giờ… có thể làm rối loạn nhịp sinh học.
Thói quen xấu: không đúng giờ, ngủ trưa quá nhiều, lạm dụng thiết bị điện tử, tập thể dục muộn, thức khuya.
Ăn quá nhiều và quá no vào buổi tối: Việc nạp quá nhiều thực phẩm gây mất ngủ vào buổi có thể khiến bạn khó chịu khi nằm. Nhiều người có thể bị ợ chua, trào ngược axit và thức ăn từ dạ dày vào thực quản sau khi ăn, khiến bạn khó đi vào giấc ngủ.
Sử dụng các chất kích thích: Sử dụng rượu bia, trà, cà phê…cũng có thể khiến bạn gặp phải chứng mất ngủ.
Bị tác động bởi các yếu tố khách quan: Môi trường ô nhiễm, ồn ào, không gian không thoải mái.
Tác dụng phụ của thuốc: Một số loại thuốc gây mất ngủ như thuốc chống trầm cảm, điều trị tăng huyết áp, corticoid.
Mắc bệnh lý mãn tính: Các bệnh lý mạn tính như viêm dạ dày, trào ngược dạ dày thực quản, tiểu đường, viêm khớp… thường gây ra những triệu chứng dễ nhận biết như khó chịu, dai dẳng vào ban đêm khiến người bệnh rất khó đi vào giấc ngủ. Đối tượng thường gặp ở nhóm này thường là những người lớn tuổi.
nguyên nhân gây bệnh mất ngủ

Căng thẳng là một trong những nguyên nhân mất ngủ phổ biến hiện nay

Phân tích dưới góc độ sinh học phân tử, tình trạng mất ngủ có liên quan chặt chẽ đến stress, ô nhiễm môi trường, rượu bia, thuốc lá… làm tăng sinh quá mức các gốc tự do. Chúng tấn công liên tục làm tổn thương thành mạch máu, thúc đẩy sự hình thành các mảng xơ vữa và cục huyết khối, làm giảm lượng máu và oxy lên não, gây khó ngủ.

PGS.TS Nguyễn Văn Liệu

Xem thêm: Các yếu tố ảnh hưởng đến giấc ngủ

Dấu hiệu nhận biết khi bị mất ngủ
Các triệu chứng mất ngủ có thể bao gồm: (3)

Khó đi vào giấc ngủ ban đêm, thao thức mãi mà không ngủ được

Bị đứt đoạn, chập chờn, không sâu.

Tỉnh dậy nhiều lần lúc nửa đêm (thường dài hơn 30 phút) và khó ngủ lại.

Dậy từ rất sớm.

Thấy mệt mỏi sau khi thức dậy.

Cảm thấy buồn ngủ vào ban ngày
Cảm giác như chưa được ngủ.

Xem thêm: Thường xuyên bị mất ngủ là dấu hiệu của bệnh gì?

Các dạng mất ngủ về đêm
Các dạng mất ngủ phổ biến bao gồm: mất ngủ cấp tính và mất ngủ mãn tính.

Mất ngủ cấp tính
Mất ngủ cấp tính (tạm thời) là tình trạng xuất hiện trong vài đêm hoặc một vài tuần. Đây là loại rối loạn mất ngủ thường gặp nhất và chiếm trung bình 30-40% dân số.

Tình trạng này có thể bắt nguồn từ những biến cố trong cuộc sống (như làm ăn thua lỗ, mất người thân, đau buồn chuyện tình cảm…); sinh hoạt không điều độ (dùng nhiều chất kích thích…); không gian không thoải mái; ảnh hưởng từ một số bệnh cấp tính như ho, sốt, dị ứng, đau răng, đau bụng…

Tình trạng mất ngủ cấp tính nếu không được cải thiện sớm và triệt để sẽ dẫn đến mãn tính.

Mất ngủ mãn tính
Mất ngủ mãn tính hay còn gọi là mất ngủ kéo dài là tình trạng kéo dài trên 1 tháng. Thông thường, người bệnh chỉ ngủ được 3-4 tiếng/ ngày, thường mất từ 30 phút đến 1 tiếng 30 phút mới có thể ngủ được, chất lượng kém, hay bị tỉnh giấc giữa chừng.

Tình trạng mất ngủ này có thể bắt nguồn từ các bệnh tâm thần (stress, trầm cảm, rối loạn lo âu…), bệnh thực thể (đau khớp, loét dạ dày, viêm phế quản…), ảnh hưởng của các loại thuốc và chất kích thích. Nếu không chữa trị kịp thời sẽ kéo theo nhiều bệnh lý nguy hiểm như đau nửa đầu, tim mạch, sa sút trí tuệ, thậm chí đột quỵ…

Mất ngủ trên 1 tháng được xem là mãn tính
Mất ngủ trên 1 tháng được xem là mãn tính

Đặc biệt, tất cả các yếu tố trên sẽ đều khiến cơ thể sản sinh ra nhiều gốc tự do. Chúng tấn công vào mạch máu não, thúc đẩy hình thành mảng xơ vữa và cục huyết khối, cản trở dòng máu vận chuyển oxy lên não và gây ra những rối loạn cho cơ thể, đây là một trong những nguyên nhân gây ra tình trạng mất ngủ.

Xem thêm: Mất ngủ ở phụ nữ: Nguyên nhân và cách điều trị

Ai dễ bị mất ngủ ban đêm?
Mất ngủ khó ngủ có thể xảy ra ở mọi đối tượng, mọi độ tuổi khác nhau. Nhưng những đối tượng sau thường có nguy cơ bị mất ngủ:

Giới tính: phụ nữ trong giai đoạn kinh nguyệt, giai đoạn mãn kinh tuy nhiên khi mất ngủ khi mang thai thì xảy ra thường xuyên nhất. Trong giai đoạn tiền mãn kinh, nữ giới thường bị bốc hỏa, đổ mồ hôi đêm, điều này có thể làm gián đoạn. Theo nghiên cứu khoa học, bệnh mất ngủ ở nam giới xảy ra ít hơn so với ở nữ giới.
Tuổi tác: Khi tuổi càng cao những thay đổi trong giấc ngủ và sức khỏe cũng tăng lên. Thường có 2 dạng dễ gặp nhất: mất ngủ ở tuổi trung niên và mất ngủ ở người già
Người đang gặp các vấn đề sức khỏe, rối loạn sức khỏe tâm thần: thường có nguy cơ cao hơn người có sức khỏe tốt.
Người trẻ tuổi: Còn mất ngủ ở người trẻ là do thường xuyên bị căng thẳng, áp lực, thay đổi lịch trình làm việc cũng rất dễ bị.
Mất ngủ gây ra tác hại gì?
Người bị mất ngủ đêm sẽ cảm thấy lờ đờ, mệt mỏi, đau đầu, thiếu sức sống, mất tập trung, nhớ trước quên sau, giảm hiệu suất công việc…

Nếu bị mất ngủ kéo dài, đây sẽ là tiền đề cho hàng loạt bệnh lý khác đang chực chờ sẵn và gây ảnh hưởng đến sức khỏe tinh thần và thể chất:

Làm teo não, tăng nguy cơ đột quỵ: một công bố trên Tạp chí Neuroscience (Mỹ) cho thấy, tình trạng này sẽ làm teo não đến 25%. Đặc biệt, đối với người trẻ, nguy cơ đột quỵ sẽ tăng lên gấp 8 lần so với người bình thường.
Rối loạn tâm lý, cảm xúc: bị bệnh lâu ngày sẽ khiến người bệnh xoáy vào vòng luẩn quẩn suy nghĩ tiêu cực, hay lo âu, luôn cảm thấy cô đơn, dần dần bị trầm cảm, thần kinh suy nhược, giao tiếp xã hội kém.
Dễ béo phì: tình trạng này làm thay đổi hoạt động não bộ, khiến người ta nhanh thấy đói và thường xuyên thèm ăn, đặc biệt là thực phẩm nhiều chất béo.
Da xấu đi nhanh chóng: khi không đủ giấc, cơ thể sẽ tăng tiết hormone cortisol, phá vỡ cấu trúc collagen khiến làn da kém mịn màng, săn chắc. Từ đó, da trở nên khô, tối màu, sạm nám và chảy xệ. Ngoài ra, bệnh còn khiến tình trạng viêm da cơ địa, vảy nến và viêm da kích ứng trở nên nghiêm trọng hơn.
Suy giảm sinh lý: tạp chí của Hiệp hội Y Học Hoa Kỳ (JAMA) từng công bố nghiên cứu cho thấy, tác hại nghiêm trọng nhất chính là làm giảm đáng kể nồng độ testosterone trong cơ thể nam giới. Testosterone thấp khiến sinh lý đấng mày râu sụt giảm với các biểu hiện như giảm ham muốn, rối loạn cương dương, xuất tinh sớm…
Nguy cơ bệnh ung thư: giấc ngủ ít và hay gián đoạn khiến nguy cơ ung thư cao hơn, đặc biệt là ung thư đại tràng và ung thư vú.
Đe dọa hệ tim mạch: thường xuyên bị bệnh mất ngủ hoặc ngủ không liền mạch sẽ khiến hệ thần kinh căng thẳng, hoạt động quá tải, tạo áp lực cho tim, nhịp tim và huyết áp tăng cao. Theo nghiên cứu được đăng trên Tạp chí Tim mạch châu Âu, tình trạng mất ngủ làm tăng 48% nguy cơ tử vong do tim và các bệnh mạch vành.
Mất ngủ khó ngủ có thể đe dọa đến hệ tim mạch
Mất ngủ khó ngủ có thể đe dọa đến hệ tim mạch

Xem thêm: Mất ngủ và trầm cảm có mối liên hệ gì với nhau? Cách điều trị

Chẩn đoán tình trạng mất ngủ
Hiện nay, cách chẩn đoán bệnh mất ngủ và tìm kiếm nguyên nhân có thể bao gồm:

Kiểm tra thói quen ngủ: Bác sĩ sẽ hỏi về lịch sử giấc ngủ của bạn như: Mức độ buồn ngủ ban ngày, thời gian ngủ bao lâu, nên đi ngủ lúc mấy giờ, từ khi nào… Ngoài việc hỏi những câu hỏi liên quan, bác sĩ cũng có thể yêu cầu người bệnh hoàn thành bảng câu hỏi để xác định kiểu thức ngủ và mức độ buồn ngủ vào ban ngày của bạn.
Khám sức khỏe: Để tìm tại sao lại bị, bác sĩ sẽ thăm khám, kiểm tra sức khỏe tổng thể để tìm các dấu hiệu của các vấn đề y tế có thể liên quan. Xét nghiệm máu có thể được chỉ định thực hiện để kiểm tra các vấn đề về tuyến giáp hoặc các tình trạng khác có thể liên quan.
Đo đa ký giấc ngủ: Nếu không rõ ràng hoặc phát hiện người bệnh có dấu hiệu của rối loạn giấc ngủ khác như: Chứng ngưng thở, hội chứng chân không yên… bác sĩ sẽ đề nghị người bệnh ở lại trung tâm một đêm để thực hiện các xét nghiệm và theo dõi, cũng như ghi lại những hoạt động của cơ thể trong khi bạn ngủ: Sóng não, nhịp thở, nhịp tim, chuyển động mắt và chuyển động cơ thể.
Xem thêm: Mất ngủ khám khoa nào phù hợp

Điều trị mất ngủ như thế nào?
Để điều trị mất ngủ sẽ phải dựa vào kết quả chẩn đoán ban đầu. Người bệnh có thể sử dụng cách chữa mất ngủ như sau: (4)

Điều trị không dùng thuốc
Với những trường hợp bị mất ngủ do thay đổi thói quen sinh hoạt, môi trường, thói quen… bệnh nhân chưa cần dùng đến thuốc mà chỉ cần thay đổi thói quen sinh hoạt, thực hiện liệu pháp khắc phục như:

Liệu pháp nhận thức hành vi (CBT-I): Liệu pháp nhận thức hành vi bao gồm:

Liệu pháp kiểm soát kích thích: Phương pháp này giúp loại bỏ các yếu tố khiến bạn bị mất ngủ. Với liệu pháp này, người bệnh chỉ nằm trên giường khi buồn ngủ, chỉ sử dụng phòng và giường ngủ cho mục đích để ngủ hay quan hệ tình dục. Nếu bạn không thể ngủ được sau 15 – 20 phút nằm trên giường thì ra khỏi giường, thực hiện một số hoạt động thư giãn và quay lại giường sau khi cảm thấy buồn ngủ.

Liệu pháp thư giãn: Liệu pháp này hướng dẫn người bệnh cách điều chỉnh trạng thái tâm lý, thư giãn tinh thần, cơ thể để giảm căng thẳng và lo lắng, cũng như là cách dễ ngủ vào ban đêm.

Liệu pháp hạn chế giấc ngủ: Liệu pháp này làm giảm thời gian ở trên giường và tránh ngủ trưa vào ban ngày.

Giáo dục vệ sinh giấc ngủ: Một số trường hợp rối loạn do thói quen xấu trong sinh hoạt gây ra như: hút thuốc, uống quá nhiều caffein và rượu…Liệu pháp này hướng dẫn người bệnh thực hiện một lối sống khoa học, phát triển một thói quen ngủ lành mạnh.

Liệu pháp nhận thức và liệu pháp tâm lý: Phương pháp này được sử dụng để giúp người bệnh xác định những suy nghĩ và cảm giác tiêu cực. Sau đó, người bệnh sẽ học cách đối phó với những suy nghĩ tiêu cực, nâng cao sự tự tin, loại bỏ những lo lắng ra khỏi tâm trí.

Châm cứu: là phương pháp trị liệu bằng y học cổ truyền, áp dụng y lý Đông y. Châm cứu giúp giải phóng các chất thúc đẩy giấc ngủ, sản sinh các hormone như serotonin có tác dụng an thần.

Chế độ ăn uống khoa học: bổ sung thực phẩm giúp ngủ ngon chứa nhiều vitamin nhóm B, Magie và tryptophan. Tránh xa các chất béo như bơ, các món xào, chiên nhiều dầu mỡ, thịt xông khói, bánh kem… (vì đây là những thực phẩm cản trở tiến trình tổng hợp tryptophan).

Sử dụng các loại tinh dầu: Tinh dầu là một trong những lựa chọn tuyệt vời giúp cải thiện chất lượng giấc ngủ. Mùi hương dễ chịu của tinh dầu giúp làm dịu cảm xúc, thư giãn cả cơ thể và tâm trí để sẵn sàng cho giấc ngủ.
Sử dụng thảo dược thiên nhiên: Từ xa xưa, cha ông ta đã sử dụng một số bài thuốc đông y chữa mất ngủ từ thảo mộc dân gian như: tim sen, lạc tiên, hoa cúc, lá vông nem… để hãm trà an thần dễ ngủ uống hằng ngày giúp cải thiện tự nhiên tại nhà, an toàn mà không gây tác dụng phụ.
Điều trị bằng thuốc Tây y
Trường hợp mất ngủ mãn tính, người bị khó ngủ về đêm có thể được chỉ định thuốc ngủ đặc trị có chứa các thành phần như: Eszopiclone, Ramelteon, Zaleplon, Zolpidem…

Thông thường các loại thuốc ngủ kê đơn không được khuyến khích sử dụng lâu dài. Vì có thể gây ra một số tác dụng phụ như: chóng mặt, buồn ngủ vào ban ngày, suy giảm nhận thức, phụ thuộc thuốc, lờn thuốc… Do đó, thuốc an thần chỉ dùng cho người được kê đơn có sự hướng dẫn của bác sĩ, không được tự ý sử dụng mà cần phải trao đổi với bác sĩ chuyên khoa, sử dụng theo chỉ định của bác sĩ.

Khi sử dụng thuốc nếu như gặp bất cứ tình trạng nào, người bệnh nên đến ngay trung tâm y tế hoặc bệnh viện gần nhất để khám chữa kịp thời.

Xem thêm: Khi bị mất ngủ nên làm gì? Lời khuyên từ chuyên gia

Hỗ trợ cải thiện bằng kiểm soát gốc tự do
Theo nghiên cứu của các nhà khoa học, gốc tự do hình thành và tăng sinh quá mức trong quá trình chuyển hóa của cơ thể và gặp ác yếu tố tác động như: stress, môi trường, lạm dụng chất kích thích, chế độ sinh hoạt thiếu khoa học… là nguyên nhân gây chính gây ra tình trạng này. Khi tăng sinh quá mức, chúng sẽ tấn công làm tổn thương thành mạch máu, tạo điều kiện để các thành phần mỡ máu lắng đọng trên thành động mạch, tạo thành các mảng xơ vữa gây hẹp lòng động mạch. Từ đó, lượng máu và oxy lưu thông lên não cũng kém đi, dẫn đến bị mất ngủ đêm.

Chính vì vậy, để hỗ trợ điều trị và cải thiện một cách hiệu quả, chúng ta có thể bổ sung dưỡng chất có khả năng kiểm soát gốc tự do. Tin vui cho các bạn là mới đây nhờ ứng dụng thành tựu của ngành sinh học phân tử, các nhà khoa học Mỹ đã tìm ra bộ đôi tinh chất có thể đáp ứng được trọng trách này đó là Blueberry và Ginkgo Biloba.

Phòng tránh chứng mất ngủ làm sao?
Phòng ngừa chứng mất ngủ là điều hết sức cần thiết để cải thiện chất lượng giấc ngủ. Dưới đây là một số phương pháp bạn có thể tham khảo như:

Tạo lịch ngủ khoa học: “huấn luyện” bản thân lên giường và dậy vào một giờ nhất định. Thời gian ngủ hợp lý là trước 23h và dậy lúc 5-6h sáng.
Chú trọng không gian ngủ: Không gian cần được đảm bảo mát mẻ, sạch sẽ, tối và yên tĩnh nhất có thể. Nhiệt độ trong phòng nên duy trì ở mức 19-22 độ C. Trước khi đi ngủ 2 tiếng, bạn nên giảm ánh sáng trong nhà bằng cách bật đèn mờ hoặc dùng đèn bàn thay vì đèn trần. Nên thay gioăng cửa cách âm nếu có tiếng ồn làm gián đoạn giấc ngủ của bạn mỗi lúc đêm về.
Thay đổi thói quen ăn uống: Tránh ăn quá no và khó tiêu trong vòng 3-4 tiếng trước khi lên giường. Một số thực phẩm có thể gây rối loạn giấc ngủ, bao gồm trà, cà phê, bia rượu, nước tăng lực… cần hạn chế sử dụng trước giờ đi ngủ. Thay vào đó, bạn có thể uống thức uống tốt cho sức khỏe, chẳng hạn như: Một cốc nước ấm, pha chút mật ong hoặc chanh tươi sẽ giúp đầu óc nhẹ nhàng và thư thái.
Thực hiện các hoạt động để giảm kích thích sinh lý trước khi đi ngủ: Thiền, yoga, đọc sách hoặc nghe nhạc nhẹ, tắm nước ấm là mẹo chữa mất ngủ an toàn và hiệu quả. Trường hợp vẫn bị khi đã nằm trên giường, có thể thử ra khỏi giường và làm một cái gì đó như đọc sách, sang phòng khác… Không nên sử dụng điện thoại, tivi, máy tính vì chúng sẽ làm tình trạng này nặng nề hơn.
Tập thể dục thường xuyên: Luyện tập thể dục là một trong những cách giúp rèn luyện sức khỏe và phòng ngừa cực kỳ hiệu quả. Khi cơ thể vận động điều độ, khí huyết sẽ được lưu thông, chất lượng giấc ngủ cũng sẽ được nâng cao. Bạn chỉ cần thực hiện các bài tập đơn giản tại nhà như: chạy bộ, đạp xe, erobic, cúi gập người hay vươn vai giãn cơ… mỗi ngày ít nhất 30 phút để có được giấc ngủ ngon và sâu hơn.
Chế độ dinh dưỡng cho người mất ngủ
Một chế độ ăn uống lành mạnh, cung cấp những dưỡng chất thiết yếu cho não bộ, nhất là các loại thực phẩm tốt cho giấc ngủ có thể giúp bạn ngủ ngon hơn. Do đó, nếu bạn đang đối mặt với tình trạng mất ngủ, ngủ không sâu giấc, hãy thay đổi chế độ ăn uống, tăng cường bổ sung các loại thực phẩm dưới đây vào các bữa ăn hằng ngày để cải thiện chất lượng giấc ngủ.

Thực phẩm giàu magie:  Rau mồng tơi, rau dền, bơ, hạnh nhân, hạt bí, chuối…

Thực phẩm giàu vitamin nhóm B: Gạo lứt, thịt, cá, gà, sữa, bơ, trứng, ngũ cốc nguyên hạt, rau xanh…

Thực phẩm nhiều tryptophan: Đậu phộng, hạt sen, gạo, thịt gà, bí đỏ, chuối, mật ong…

Thực phẩm giàu protein: Cá, thịt và trứng.

Thực phẩm giàu chất chống oxy hóa: kiwi, việt quất, lựu, táo tàu, cam,…

Một số loại nước uống: Trà hoa cúc, trà hoa đậu biếc, sữa ấm,… cũng hỗ trợ điều trị mất ngủ rất tốt.

Ngoài ra, bạn cần lưu ý hạn chế sử dụng các loại thực phẩm gây khó ngủ như trà, cà phê, rượu bia, món ăn cay nóng, món ăn chiên xào nhiều dầu mỡ, thịt xông khói, nước ngọt, socola…

Thực phẩm hỗ trợ giấc ngủ

Bạn có thể xem thêm bài viết: Ăn gì chữa mất ngủ? 22 loại thực phẩm hỗ trợ giấc ngủ để có thêm thông tin về vấn đề này.

Các bài tập cho người bị mất ngủ
Theo nhiều nghiên cứu khoa học, vận động đúng cách có thể giúp cơ thể thư giãn, giảm căng thẳng, cải thiện thần kinh, nhờ đó dễ đi vào giấc ngủ và ngủ ngon giấc hơn. Vì vậy, nếu khó ngủ, ngủ không đủ giấc, bạn hãy dành ra 30 – 45 phút mỗi ngày để luyện tập các bài tập yoga giúp ngủ ngon như:

Tư thế anh hùng nằm ngửa (Hero pose)

Tư thế con cá (Fish pose)

Tư thế em bé hạnh phúc (Ananda Balasana)

Tư thế gác chân lên tường (legs up the wall pose)

Tư thế cúi gập người (Uttanasana)

Tư thế đặt chân lên ghế (legs on a chair pose)

Tư thế xác chết (Savasana)

Ngoài các bài tập yoga, đi bộ, chạy bộ chậm hoặc thiền định cũng có thể giúp cải thiện các vấn đề liên quan đến giấc ngủ.

Xem thêm: 10 bài tập yoga trị mất ngủ vô cùng hiệu quả

Các thắc mắc thường gặp về bệnh mất ngủ
Mất ngủ có nguy hiểm không?
Mất ngủ nếu diễn ra trong một khoảng thời gian ngắn (khoảng 3 – 7 ngày) chỉ khiến bạn mệt mỏi, thiếu sức sống, mất tập trung, làm giảm hiệu suất công việc,… Nhưng nếu tình trạng này diễn ra thường xuyên, kéo dài sẽ là tiền đề cho hàng loạt bệnh lý nguy hiểm xuất hiện, gây hại cho sức khỏe như: rối loạn lo âu, trầm cảm, béo phì, suy giảm sinh lý, tăng huyết áp, đau tim, đột quỵ,… Do đó, bạn tuyệt đối không được chủ quan khi bị mất ngủ.

Xem thêm chi tiết tại: Bệnh mất ngủ có chữa được không? Những chia sẻ của chuyên gia

Có thai có bị mất ngủ không?
Trong thời gian mang thai, cơ thể người phụ nữ có rất nhiều sự thay đổi như nồng độ nội tiết tố tăng cao ở 3 tháng đầu thai kỳ, sự phát triển của thai nhi ở 3 tháng cuối khiến chị em khó tìm được tư thế ngủ phù hợp, đi tiểu nhiều lần trong đêm, thường xuyên bị chuột rút,… Tất cả những điều này ảnh hưởng đến giấc ngủ của mẹ bầu, khiến họ trằn trọc, khó đi vào giấc ngủ, thiếu ngủ.

Ăn gì giảm mất ngủ?
Một số thực phẩm có thể giúp hỗ trợ ngủ ngon bao gồm thực phẩm giàu vitamin B, magie, tryptophan, protein như các loại ngũ cốc, cá, sữa, rau xanh, chuối, trà thảo mộc,… Tuy nhiên, việc bổ sung các loại thực phẩm giảm mất ngủ vào trong bữa ăn hằng ngày chỉ là giải pháp tạm thời, không thể điều trị dứt điểm được tình trạng này.

Bởi chúng không tác động vào nguyên nhân gây mất ngủ là các gốc tự do sinh ra trong các hoạt động bên trong cơ thể. Do đó, bên cạnh bổ sung thực phẩm thường ngày, bạn cũng cần thay đổi lối sống và tăng cường dưỡng chất chuyên biệt giúp chống gốc tự do.

Mất ngủ triền miên là gì?
Mất ngủ triền miên hay còn gọi là mất ngủ mãn tính, xảy ra khi bạn bị mất ngủ ít nhất 3 đêm/tuần, kéo dài trên một tháng hoặc lâu hơn.

Mất ngủ có chữa được không?
Hiện nay, mất ngủ có thể chữa khỏi được bằng nhiều phương pháp khác nhau như: thay đổi thói quen sinh hoạt, sử dụng liệu pháp hành vi nhận thức (CBT), điều trị bằng Đông y (sử dụng thảo dược, châm cứu, bấm huyệt,…), điều trị Tây y (sử dụng thuốc ngủ kê đơn hoặc không kê đơn, sản phẩm hỗ trợ giấc ngủ).

Mất ngủ có khả năng ảnh hưởng nghiêm trọng đến sức khỏe và chất lượng cuộc sống của chúng ta. Một khi bị mất ngủ, bạn nên thăm khám, điều trị bệnh sớm, không được tự ý sử dụng thuốc ngủ khi chưa có sự chỉ định của bác sĩ chuyên khoa. Để cải thiện một cách an toàn, hiệu quả, bạn nên sử dụng các dưỡng chất có tác dụng chống gốc tự do, nâng cao sức khỏe não bộ để thúc đẩy và khôi phục cơ chế tự nhiên của giấc ngủ.

Xem thêm: 10 câu hỏi về mất ngủ phổ biến được nhiều người quan tâm

Mất ngủ có khả năng ảnh hưởng nghiêm trọng đến sức khỏe và chất lượng cuộc sống của chúng ta. Một khi bị mất ngủ bạn nên thăm khám, điều trị bệnh sớm, không được tự ý sử dụng thuốc ngủ khi chưa có sự chỉ định của bác sĩ chuyên khoa. Để cải thiện một cách an toàn, hiệu quả, bạn nên sử dụng các dưỡng chất có tác dụng chống gốc tự do, nâng cao sức khỏe não bộ để thúc đẩy và khôi phục cơ chế tự nhiên của giấc ngủ.', '2025-07-22', 2, 'bai3.jpg'),
('Mất ngủ: Nguyên nhân, triệu chứng và cách chẩn đoán','benh_ly', 'Bí quyết để bạn dễ dàng có một giấc ngủ sâu và ngon.', 'Mất ngủ là một dạng rối loạn giấc ngủ bao gồm khó đi vào giấc ngủ, khó ngủ. Vậy nguyên nhân là do đâu? Triệu chứng và cách chẩn đoán bệnh như thế nào?

Mất ngủ là bệnh gì?
Mất ngủ có thể hiểu đơn giản là thường xuyên gặp các vấn đề liên quan đến giấc ngủ. Cụ thể ra, mất ngủ là một loại rối loạn giấc ngủ thường gặp bao gồm các trường hợp bị khó ngủ, thiếu ngủ, thức giấc nửa đêm, ngủ không sâu giấc, hoặc thức dậy sớm. Bệnh mất ngủ dẫn đến tình trạng thiếu năng lượng, giảm tập trung và nhiều hệ lụy sức khỏe (suy giảm trí nhớ, bệnh tim mạch, rối loạn tâm sinh lý)…

Hiện nay, mất ngủ này ngày càng phổ biến, số lượng người đến thăm khám đang ngày càng gia tăng và có xu hướng trẻ hóa (khoảng 25% là người từ 18-30 tuổi). Tình trạng mất ngủ có thể xảy ra với bất cứ ai, không phân biệt giới tính, tuổi tác hay địa vị xã hội.

“Theo các chuyên gia ở Quỹ Nghiên cứu Giấc ngủ Quốc gia Mỹ, mỗi người trưởng thành cần ngủ trung bình 7 – 9 tiếng. Đặc biệt, giấc ngủ cũng cần đủ “chất”, tức là liền mạch, sâu giấc, sáng dậy tỉnh táo, sảng khoái, yêu đời.” (1)

mat ngu la gi

Mất ngủ là một loại rối loạn giấc ngủ rất phổ biến

Nguyên nhân khiến bạn bị mất ngủ
Có rất nhiều nguyên nhân mất ngủ và dưới đây là một số nguyên nhân thường gặp nhất hiện nay: (2)

Căng thẳng: Áp lực học tập, lo lắng về cuộc sống, suy nghĩ nhiều về công việc, chuyện tình cảm, gia đình. Đột ngột đối mặt với biến cố, sự kiện gây chấn thương tâm lý như mất người thân, ly hôn, mất việc…Đây là một trong những lý do mất ngủ.
Thay đổi nhịp sinh hoạt: Nhịp sinh học của chúng ta giống như một chiếc đồng hồ, hoạt động có chu kì gồm: Ngủ – thức. Khi bạn thay đổi lịch làm việc liên tục, đi du lịch, di chuyển đến một nơi khác lệch múi giờ… có thể làm rối loạn nhịp sinh học.
Thói quen xấu: không đúng giờ, ngủ trưa quá nhiều, lạm dụng thiết bị điện tử, tập thể dục muộn, thức khuya.
Ăn quá nhiều và quá no vào buổi tối: Việc nạp quá nhiều thực phẩm gây mất ngủ vào buổi có thể khiến bạn khó chịu khi nằm. Nhiều người có thể bị ợ chua, trào ngược axit và thức ăn từ dạ dày vào thực quản sau khi ăn, khiến bạn khó đi vào giấc ngủ.
Sử dụng các chất kích thích: Sử dụng rượu bia, trà, cà phê…cũng có thể khiến bạn gặp phải chứng mất ngủ.
Bị tác động bởi các yếu tố khách quan: Môi trường ô nhiễm, ồn ào, không gian không thoải mái.
Tác dụng phụ của thuốc: Một số loại thuốc gây mất ngủ như thuốc chống trầm cảm, điều trị tăng huyết áp, corticoid.
Mắc bệnh lý mãn tính: Các bệnh lý mạn tính như viêm dạ dày, trào ngược dạ dày thực quản, tiểu đường, viêm khớp… thường gây ra những triệu chứng dễ nhận biết như khó chịu, dai dẳng vào ban đêm khiến người bệnh rất khó đi vào giấc ngủ. Đối tượng thường gặp ở nhóm này thường là những người lớn tuổi.
nguyên nhân gây bệnh mất ngủ

Căng thẳng là một trong những nguyên nhân mất ngủ phổ biến hiện nay

Phân tích dưới góc độ sinh học phân tử, tình trạng mất ngủ có liên quan chặt chẽ đến stress, ô nhiễm môi trường, rượu bia, thuốc lá… làm tăng sinh quá mức các gốc tự do. Chúng tấn công liên tục làm tổn thương thành mạch máu, thúc đẩy sự hình thành các mảng xơ vữa và cục huyết khối, làm giảm lượng máu và oxy lên não, gây khó ngủ.

PGS.TS Nguyễn Văn Liệu

Xem thêm: Các yếu tố ảnh hưởng đến giấc ngủ

Dấu hiệu nhận biết khi bị mất ngủ
Các triệu chứng mất ngủ có thể bao gồm: (3)

Khó đi vào giấc ngủ ban đêm, thao thức mãi mà không ngủ được

Bị đứt đoạn, chập chờn, không sâu.

Tỉnh dậy nhiều lần lúc nửa đêm (thường dài hơn 30 phút) và khó ngủ lại.

Dậy từ rất sớm.

Thấy mệt mỏi sau khi thức dậy.

Cảm thấy buồn ngủ vào ban ngày
Cảm giác như chưa được ngủ.

Xem thêm: Thường xuyên bị mất ngủ là dấu hiệu của bệnh gì?

Các dạng mất ngủ về đêm
Các dạng mất ngủ phổ biến bao gồm: mất ngủ cấp tính và mất ngủ mãn tính.

Mất ngủ cấp tính
Mất ngủ cấp tính (tạm thời) là tình trạng xuất hiện trong vài đêm hoặc một vài tuần. Đây là loại rối loạn mất ngủ thường gặp nhất và chiếm trung bình 30-40% dân số.

Tình trạng này có thể bắt nguồn từ những biến cố trong cuộc sống (như làm ăn thua lỗ, mất người thân, đau buồn chuyện tình cảm…); sinh hoạt không điều độ (dùng nhiều chất kích thích…); không gian không thoải mái; ảnh hưởng từ một số bệnh cấp tính như ho, sốt, dị ứng, đau răng, đau bụng…

Tình trạng mất ngủ cấp tính nếu không được cải thiện sớm và triệt để sẽ dẫn đến mãn tính.

Mất ngủ mãn tính
Mất ngủ mãn tính hay còn gọi là mất ngủ kéo dài là tình trạng kéo dài trên 1 tháng. Thông thường, người bệnh chỉ ngủ được 3-4 tiếng/ ngày, thường mất từ 30 phút đến 1 tiếng 30 phút mới có thể ngủ được, chất lượng kém, hay bị tỉnh giấc giữa chừng.

Tình trạng mất ngủ này có thể bắt nguồn từ các bệnh tâm thần (stress, trầm cảm, rối loạn lo âu…), bệnh thực thể (đau khớp, loét dạ dày, viêm phế quản…), ảnh hưởng của các loại thuốc và chất kích thích. Nếu không chữa trị kịp thời sẽ kéo theo nhiều bệnh lý nguy hiểm như đau nửa đầu, tim mạch, sa sút trí tuệ, thậm chí đột quỵ…

Mất ngủ trên 1 tháng được xem là mãn tính
Mất ngủ trên 1 tháng được xem là mãn tính

Đặc biệt, tất cả các yếu tố trên sẽ đều khiến cơ thể sản sinh ra nhiều gốc tự do. Chúng tấn công vào mạch máu não, thúc đẩy hình thành mảng xơ vữa và cục huyết khối, cản trở dòng máu vận chuyển oxy lên não và gây ra những rối loạn cho cơ thể, đây là một trong những nguyên nhân gây ra tình trạng mất ngủ.

Xem thêm: Mất ngủ ở phụ nữ: Nguyên nhân và cách điều trị

Ai dễ bị mất ngủ ban đêm?
Mất ngủ khó ngủ có thể xảy ra ở mọi đối tượng, mọi độ tuổi khác nhau. Nhưng những đối tượng sau thường có nguy cơ bị mất ngủ:

Giới tính: phụ nữ trong giai đoạn kinh nguyệt, giai đoạn mãn kinh tuy nhiên khi mất ngủ khi mang thai thì xảy ra thường xuyên nhất. Trong giai đoạn tiền mãn kinh, nữ giới thường bị bốc hỏa, đổ mồ hôi đêm, điều này có thể làm gián đoạn. Theo nghiên cứu khoa học, bệnh mất ngủ ở nam giới xảy ra ít hơn so với ở nữ giới.
Tuổi tác: Khi tuổi càng cao những thay đổi trong giấc ngủ và sức khỏe cũng tăng lên. Thường có 2 dạng dễ gặp nhất: mất ngủ ở tuổi trung niên và mất ngủ ở người già
Người đang gặp các vấn đề sức khỏe, rối loạn sức khỏe tâm thần: thường có nguy cơ cao hơn người có sức khỏe tốt.
Người trẻ tuổi: Còn mất ngủ ở người trẻ là do thường xuyên bị căng thẳng, áp lực, thay đổi lịch trình làm việc cũng rất dễ bị.
Mất ngủ gây ra tác hại gì?
Người bị mất ngủ đêm sẽ cảm thấy lờ đờ, mệt mỏi, đau đầu, thiếu sức sống, mất tập trung, nhớ trước quên sau, giảm hiệu suất công việc…

Nếu bị mất ngủ kéo dài, đây sẽ là tiền đề cho hàng loạt bệnh lý khác đang chực chờ sẵn và gây ảnh hưởng đến sức khỏe tinh thần và thể chất:

Làm teo não, tăng nguy cơ đột quỵ: một công bố trên Tạp chí Neuroscience (Mỹ) cho thấy, tình trạng này sẽ làm teo não đến 25%. Đặc biệt, đối với người trẻ, nguy cơ đột quỵ sẽ tăng lên gấp 8 lần so với người bình thường.
Rối loạn tâm lý, cảm xúc: bị bệnh lâu ngày sẽ khiến người bệnh xoáy vào vòng luẩn quẩn suy nghĩ tiêu cực, hay lo âu, luôn cảm thấy cô đơn, dần dần bị trầm cảm, thần kinh suy nhược, giao tiếp xã hội kém.
Dễ béo phì: tình trạng này làm thay đổi hoạt động não bộ, khiến người ta nhanh thấy đói và thường xuyên thèm ăn, đặc biệt là thực phẩm nhiều chất béo.
Da xấu đi nhanh chóng: khi không đủ giấc, cơ thể sẽ tăng tiết hormone cortisol, phá vỡ cấu trúc collagen khiến làn da kém mịn màng, săn chắc. Từ đó, da trở nên khô, tối màu, sạm nám và chảy xệ. Ngoài ra, bệnh còn khiến tình trạng viêm da cơ địa, vảy nến và viêm da kích ứng trở nên nghiêm trọng hơn.
Suy giảm sinh lý: tạp chí của Hiệp hội Y Học Hoa Kỳ (JAMA) từng công bố nghiên cứu cho thấy, tác hại nghiêm trọng nhất chính là làm giảm đáng kể nồng độ testosterone trong cơ thể nam giới. Testosterone thấp khiến sinh lý đấng mày râu sụt giảm với các biểu hiện như giảm ham muốn, rối loạn cương dương, xuất tinh sớm…
Nguy cơ bệnh ung thư: giấc ngủ ít và hay gián đoạn khiến nguy cơ ung thư cao hơn, đặc biệt là ung thư đại tràng và ung thư vú.
Đe dọa hệ tim mạch: thường xuyên bị bệnh mất ngủ hoặc ngủ không liền mạch sẽ khiến hệ thần kinh căng thẳng, hoạt động quá tải, tạo áp lực cho tim, nhịp tim và huyết áp tăng cao. Theo nghiên cứu được đăng trên Tạp chí Tim mạch châu Âu, tình trạng mất ngủ làm tăng 48% nguy cơ tử vong do tim và các bệnh mạch vành.
Mất ngủ khó ngủ có thể đe dọa đến hệ tim mạch
Mất ngủ khó ngủ có thể đe dọa đến hệ tim mạch

Xem thêm: Mất ngủ và trầm cảm có mối liên hệ gì với nhau? Cách điều trị

Chẩn đoán tình trạng mất ngủ
Hiện nay, cách chẩn đoán bệnh mất ngủ và tìm kiếm nguyên nhân có thể bao gồm:

Kiểm tra thói quen ngủ: Bác sĩ sẽ hỏi về lịch sử giấc ngủ của bạn như: Mức độ buồn ngủ ban ngày, thời gian ngủ bao lâu, nên đi ngủ lúc mấy giờ, từ khi nào… Ngoài việc hỏi những câu hỏi liên quan, bác sĩ cũng có thể yêu cầu người bệnh hoàn thành bảng câu hỏi để xác định kiểu thức ngủ và mức độ buồn ngủ vào ban ngày của bạn.
Khám sức khỏe: Để tìm tại sao lại bị, bác sĩ sẽ thăm khám, kiểm tra sức khỏe tổng thể để tìm các dấu hiệu của các vấn đề y tế có thể liên quan. Xét nghiệm máu có thể được chỉ định thực hiện để kiểm tra các vấn đề về tuyến giáp hoặc các tình trạng khác có thể liên quan.
Đo đa ký giấc ngủ: Nếu không rõ ràng hoặc phát hiện người bệnh có dấu hiệu của rối loạn giấc ngủ khác như: Chứng ngưng thở, hội chứng chân không yên… bác sĩ sẽ đề nghị người bệnh ở lại trung tâm một đêm để thực hiện các xét nghiệm và theo dõi, cũng như ghi lại những hoạt động của cơ thể trong khi bạn ngủ: Sóng não, nhịp thở, nhịp tim, chuyển động mắt và chuyển động cơ thể.
Xem thêm: Mất ngủ khám khoa nào phù hợp

Điều trị mất ngủ như thế nào?
Để điều trị mất ngủ sẽ phải dựa vào kết quả chẩn đoán ban đầu. Người bệnh có thể sử dụng cách chữa mất ngủ như sau: (4)

Điều trị không dùng thuốc
Với những trường hợp bị mất ngủ do thay đổi thói quen sinh hoạt, môi trường, thói quen… bệnh nhân chưa cần dùng đến thuốc mà chỉ cần thay đổi thói quen sinh hoạt, thực hiện liệu pháp khắc phục như:

Liệu pháp nhận thức hành vi (CBT-I): Liệu pháp nhận thức hành vi bao gồm:

Liệu pháp kiểm soát kích thích: Phương pháp này giúp loại bỏ các yếu tố khiến bạn bị mất ngủ. Với liệu pháp này, người bệnh chỉ nằm trên giường khi buồn ngủ, chỉ sử dụng phòng và giường ngủ cho mục đích để ngủ hay quan hệ tình dục. Nếu bạn không thể ngủ được sau 15 – 20 phút nằm trên giường thì ra khỏi giường, thực hiện một số hoạt động thư giãn và quay lại giường sau khi cảm thấy buồn ngủ.

Liệu pháp thư giãn: Liệu pháp này hướng dẫn người bệnh cách điều chỉnh trạng thái tâm lý, thư giãn tinh thần, cơ thể để giảm căng thẳng và lo lắng, cũng như là cách dễ ngủ vào ban đêm.

Liệu pháp hạn chế giấc ngủ: Liệu pháp này làm giảm thời gian ở trên giường và tránh ngủ trưa vào ban ngày.

Giáo dục vệ sinh giấc ngủ: Một số trường hợp rối loạn do thói quen xấu trong sinh hoạt gây ra như: hút thuốc, uống quá nhiều caffein và rượu…Liệu pháp này hướng dẫn người bệnh thực hiện một lối sống khoa học, phát triển một thói quen ngủ lành mạnh.

Liệu pháp nhận thức và liệu pháp tâm lý: Phương pháp này được sử dụng để giúp người bệnh xác định những suy nghĩ và cảm giác tiêu cực. Sau đó, người bệnh sẽ học cách đối phó với những suy nghĩ tiêu cực, nâng cao sự tự tin, loại bỏ những lo lắng ra khỏi tâm trí.

Châm cứu: là phương pháp trị liệu bằng y học cổ truyền, áp dụng y lý Đông y. Châm cứu giúp giải phóng các chất thúc đẩy giấc ngủ, sản sinh các hormone như serotonin có tác dụng an thần.

Chế độ ăn uống khoa học: bổ sung thực phẩm giúp ngủ ngon chứa nhiều vitamin nhóm B, Magie và tryptophan. Tránh xa các chất béo như bơ, các món xào, chiên nhiều dầu mỡ, thịt xông khói, bánh kem… (vì đây là những thực phẩm cản trở tiến trình tổng hợp tryptophan).

Sử dụng các loại tinh dầu: Tinh dầu là một trong những lựa chọn tuyệt vời giúp cải thiện chất lượng giấc ngủ. Mùi hương dễ chịu của tinh dầu giúp làm dịu cảm xúc, thư giãn cả cơ thể và tâm trí để sẵn sàng cho giấc ngủ.
Sử dụng thảo dược thiên nhiên: Từ xa xưa, cha ông ta đã sử dụng một số bài thuốc đông y chữa mất ngủ từ thảo mộc dân gian như: tim sen, lạc tiên, hoa cúc, lá vông nem… để hãm trà an thần dễ ngủ uống hằng ngày giúp cải thiện tự nhiên tại nhà, an toàn mà không gây tác dụng phụ.
Điều trị bằng thuốc Tây y
Trường hợp mất ngủ mãn tính, người bị khó ngủ về đêm có thể được chỉ định thuốc ngủ đặc trị có chứa các thành phần như: Eszopiclone, Ramelteon, Zaleplon, Zolpidem…

Thông thường các loại thuốc ngủ kê đơn không được khuyến khích sử dụng lâu dài. Vì có thể gây ra một số tác dụng phụ như: chóng mặt, buồn ngủ vào ban ngày, suy giảm nhận thức, phụ thuộc thuốc, lờn thuốc… Do đó, thuốc an thần chỉ dùng cho người được kê đơn có sự hướng dẫn của bác sĩ, không được tự ý sử dụng mà cần phải trao đổi với bác sĩ chuyên khoa, sử dụng theo chỉ định của bác sĩ.

Khi sử dụng thuốc nếu như gặp bất cứ tình trạng nào, người bệnh nên đến ngay trung tâm y tế hoặc bệnh viện gần nhất để khám chữa kịp thời.

Xem thêm: Khi bị mất ngủ nên làm gì? Lời khuyên từ chuyên gia

Hỗ trợ cải thiện bằng kiểm soát gốc tự do
Theo nghiên cứu của các nhà khoa học, gốc tự do hình thành và tăng sinh quá mức trong quá trình chuyển hóa của cơ thể và gặp ác yếu tố tác động như: stress, môi trường, lạm dụng chất kích thích, chế độ sinh hoạt thiếu khoa học… là nguyên nhân gây chính gây ra tình trạng này. Khi tăng sinh quá mức, chúng sẽ tấn công làm tổn thương thành mạch máu, tạo điều kiện để các thành phần mỡ máu lắng đọng trên thành động mạch, tạo thành các mảng xơ vữa gây hẹp lòng động mạch. Từ đó, lượng máu và oxy lưu thông lên não cũng kém đi, dẫn đến bị mất ngủ đêm.

Chính vì vậy, để hỗ trợ điều trị và cải thiện một cách hiệu quả, chúng ta có thể bổ sung dưỡng chất có khả năng kiểm soát gốc tự do. Tin vui cho các bạn là mới đây nhờ ứng dụng thành tựu của ngành sinh học phân tử, các nhà khoa học Mỹ đã tìm ra bộ đôi tinh chất có thể đáp ứng được trọng trách này đó là Blueberry và Ginkgo Biloba.

Phòng tránh chứng mất ngủ làm sao?
Phòng ngừa chứng mất ngủ là điều hết sức cần thiết để cải thiện chất lượng giấc ngủ. Dưới đây là một số phương pháp bạn có thể tham khảo như:

Tạo lịch ngủ khoa học: “huấn luyện” bản thân lên giường và dậy vào một giờ nhất định. Thời gian ngủ hợp lý là trước 23h và dậy lúc 5-6h sáng.
Chú trọng không gian ngủ: Không gian cần được đảm bảo mát mẻ, sạch sẽ, tối và yên tĩnh nhất có thể. Nhiệt độ trong phòng nên duy trì ở mức 19-22 độ C. Trước khi đi ngủ 2 tiếng, bạn nên giảm ánh sáng trong nhà bằng cách bật đèn mờ hoặc dùng đèn bàn thay vì đèn trần. Nên thay gioăng cửa cách âm nếu có tiếng ồn làm gián đoạn giấc ngủ của bạn mỗi lúc đêm về.
Thay đổi thói quen ăn uống: Tránh ăn quá no và khó tiêu trong vòng 3-4 tiếng trước khi lên giường. Một số thực phẩm có thể gây rối loạn giấc ngủ, bao gồm trà, cà phê, bia rượu, nước tăng lực… cần hạn chế sử dụng trước giờ đi ngủ. Thay vào đó, bạn có thể uống thức uống tốt cho sức khỏe, chẳng hạn như: Một cốc nước ấm, pha chút mật ong hoặc chanh tươi sẽ giúp đầu óc nhẹ nhàng và thư thái.
Thực hiện các hoạt động để giảm kích thích sinh lý trước khi đi ngủ: Thiền, yoga, đọc sách hoặc nghe nhạc nhẹ, tắm nước ấm là mẹo chữa mất ngủ an toàn và hiệu quả. Trường hợp vẫn bị khi đã nằm trên giường, có thể thử ra khỏi giường và làm một cái gì đó như đọc sách, sang phòng khác… Không nên sử dụng điện thoại, tivi, máy tính vì chúng sẽ làm tình trạng này nặng nề hơn.
Tập thể dục thường xuyên: Luyện tập thể dục là một trong những cách giúp rèn luyện sức khỏe và phòng ngừa cực kỳ hiệu quả. Khi cơ thể vận động điều độ, khí huyết sẽ được lưu thông, chất lượng giấc ngủ cũng sẽ được nâng cao. Bạn chỉ cần thực hiện các bài tập đơn giản tại nhà như: chạy bộ, đạp xe, erobic, cúi gập người hay vươn vai giãn cơ… mỗi ngày ít nhất 30 phút để có được giấc ngủ ngon và sâu hơn.
Chế độ dinh dưỡng cho người mất ngủ
Một chế độ ăn uống lành mạnh, cung cấp những dưỡng chất thiết yếu cho não bộ, nhất là các loại thực phẩm tốt cho giấc ngủ có thể giúp bạn ngủ ngon hơn. Do đó, nếu bạn đang đối mặt với tình trạng mất ngủ, ngủ không sâu giấc, hãy thay đổi chế độ ăn uống, tăng cường bổ sung các loại thực phẩm dưới đây vào các bữa ăn hằng ngày để cải thiện chất lượng giấc ngủ.

Thực phẩm giàu magie:  Rau mồng tơi, rau dền, bơ, hạnh nhân, hạt bí, chuối…

Thực phẩm giàu vitamin nhóm B: Gạo lứt, thịt, cá, gà, sữa, bơ, trứng, ngũ cốc nguyên hạt, rau xanh…

Thực phẩm nhiều tryptophan: Đậu phộng, hạt sen, gạo, thịt gà, bí đỏ, chuối, mật ong…

Thực phẩm giàu protein: Cá, thịt và trứng.

Thực phẩm giàu chất chống oxy hóa: kiwi, việt quất, lựu, táo tàu, cam,…

Một số loại nước uống: Trà hoa cúc, trà hoa đậu biếc, sữa ấm,… cũng hỗ trợ điều trị mất ngủ rất tốt.

Ngoài ra, bạn cần lưu ý hạn chế sử dụng các loại thực phẩm gây khó ngủ như trà, cà phê, rượu bia, món ăn cay nóng, món ăn chiên xào nhiều dầu mỡ, thịt xông khói, nước ngọt, socola…

Thực phẩm hỗ trợ giấc ngủ

Bạn có thể xem thêm bài viết: Ăn gì chữa mất ngủ? 22 loại thực phẩm hỗ trợ giấc ngủ để có thêm thông tin về vấn đề này.

Các bài tập cho người bị mất ngủ
Theo nhiều nghiên cứu khoa học, vận động đúng cách có thể giúp cơ thể thư giãn, giảm căng thẳng, cải thiện thần kinh, nhờ đó dễ đi vào giấc ngủ và ngủ ngon giấc hơn. Vì vậy, nếu khó ngủ, ngủ không đủ giấc, bạn hãy dành ra 30 – 45 phút mỗi ngày để luyện tập các bài tập yoga giúp ngủ ngon như:

Tư thế anh hùng nằm ngửa (Hero pose)

Tư thế con cá (Fish pose)

Tư thế em bé hạnh phúc (Ananda Balasana)

Tư thế gác chân lên tường (legs up the wall pose)

Tư thế cúi gập người (Uttanasana)

Tư thế đặt chân lên ghế (legs on a chair pose)

Tư thế xác chết (Savasana)

Ngoài các bài tập yoga, đi bộ, chạy bộ chậm hoặc thiền định cũng có thể giúp cải thiện các vấn đề liên quan đến giấc ngủ.

Xem thêm: 10 bài tập yoga trị mất ngủ vô cùng hiệu quả

Các thắc mắc thường gặp về bệnh mất ngủ
Mất ngủ có nguy hiểm không?
Mất ngủ nếu diễn ra trong một khoảng thời gian ngắn (khoảng 3 – 7 ngày) chỉ khiến bạn mệt mỏi, thiếu sức sống, mất tập trung, làm giảm hiệu suất công việc,… Nhưng nếu tình trạng này diễn ra thường xuyên, kéo dài sẽ là tiền đề cho hàng loạt bệnh lý nguy hiểm xuất hiện, gây hại cho sức khỏe như: rối loạn lo âu, trầm cảm, béo phì, suy giảm sinh lý, tăng huyết áp, đau tim, đột quỵ,… Do đó, bạn tuyệt đối không được chủ quan khi bị mất ngủ.

Xem thêm chi tiết tại: Bệnh mất ngủ có chữa được không? Những chia sẻ của chuyên gia

Có thai có bị mất ngủ không?
Trong thời gian mang thai, cơ thể người phụ nữ có rất nhiều sự thay đổi như nồng độ nội tiết tố tăng cao ở 3 tháng đầu thai kỳ, sự phát triển của thai nhi ở 3 tháng cuối khiến chị em khó tìm được tư thế ngủ phù hợp, đi tiểu nhiều lần trong đêm, thường xuyên bị chuột rút,… Tất cả những điều này ảnh hưởng đến giấc ngủ của mẹ bầu, khiến họ trằn trọc, khó đi vào giấc ngủ, thiếu ngủ.

Ăn gì giảm mất ngủ?
Một số thực phẩm có thể giúp hỗ trợ ngủ ngon bao gồm thực phẩm giàu vitamin B, magie, tryptophan, protein như các loại ngũ cốc, cá, sữa, rau xanh, chuối, trà thảo mộc,… Tuy nhiên, việc bổ sung các loại thực phẩm giảm mất ngủ vào trong bữa ăn hằng ngày chỉ là giải pháp tạm thời, không thể điều trị dứt điểm được tình trạng này.

Bởi chúng không tác động vào nguyên nhân gây mất ngủ là các gốc tự do sinh ra trong các hoạt động bên trong cơ thể. Do đó, bên cạnh bổ sung thực phẩm thường ngày, bạn cũng cần thay đổi lối sống và tăng cường dưỡng chất chuyên biệt giúp chống gốc tự do.

Mất ngủ triền miên là gì?
Mất ngủ triền miên hay còn gọi là mất ngủ mãn tính, xảy ra khi bạn bị mất ngủ ít nhất 3 đêm/tuần, kéo dài trên một tháng hoặc lâu hơn.

Mất ngủ có chữa được không?
Hiện nay, mất ngủ có thể chữa khỏi được bằng nhiều phương pháp khác nhau như: thay đổi thói quen sinh hoạt, sử dụng liệu pháp hành vi nhận thức (CBT), điều trị bằng Đông y (sử dụng thảo dược, châm cứu, bấm huyệt,…), điều trị Tây y (sử dụng thuốc ngủ kê đơn hoặc không kê đơn, sản phẩm hỗ trợ giấc ngủ).

Mất ngủ có khả năng ảnh hưởng nghiêm trọng đến sức khỏe và chất lượng cuộc sống của chúng ta. Một khi bị mất ngủ, bạn nên thăm khám, điều trị bệnh sớm, không được tự ý sử dụng thuốc ngủ khi chưa có sự chỉ định của bác sĩ chuyên khoa. Để cải thiện một cách an toàn, hiệu quả, bạn nên sử dụng các dưỡng chất có tác dụng chống gốc tự do, nâng cao sức khỏe não bộ để thúc đẩy và khôi phục cơ chế tự nhiên của giấc ngủ.

Xem thêm: 10 câu hỏi về mất ngủ phổ biến được nhiều người quan tâm

Mất ngủ có khả năng ảnh hưởng nghiêm trọng đến sức khỏe và chất lượng cuộc sống của chúng ta. Một khi bị mất ngủ bạn nên thăm khám, điều trị bệnh sớm, không được tự ý sử dụng thuốc ngủ khi chưa có sự chỉ định của bác sĩ chuyên khoa. Để cải thiện một cách an toàn, hiệu quả, bạn nên sử dụng các dưỡng chất có tác dụng chống gốc tự do, nâng cao sức khỏe não bộ để thúc đẩy và khôi phục cơ chế tự nhiên của giấc ngủ.', '2025-07-22', 2, 'bai4.jpg'),
('4 điều cần làm vào buổi tối để tăng đốt mỡ khi ngủ','benh_ly', 'Khi ngủ, cơ thể vẫn tiêu hao calo để duy trì các chức năng sống như tuần hoàn máu, hô hấp, tái tạo tế bào, điều hòa hoóc môn. Một số điều chỉnh vào buổi tối sẽ tăng cường trao đổi chất, từ đó đốt nhiều calo hơn.', 'Những điều chỉnh sau sẽ giúp cơ thể đốt mỡ hiệu quả hơn nhưng không cần thay đổi quá nhiều trong sinh hoạt hằng ngày.

4 điều cần làm vào buổi tối để tăng đốt mỡ khi ngủ- Ảnh 1.
Ngủ đúng giờ trong phòng ngủ tối, mát cũng góp phần giúp hỗ trợ giảm cân

ẢNH: AI

Ăn tối sớm
Một nghiên cứu được công bố trên chuyên san Obesity cho thấy những người ăn tối sớm, cụ thể là trước 19 giờ và không ăn gì thêm sau đó có mức độ đốt mỡ cao hơn vào ban đêm so với những người ăn tối muộn, theo chuyên trang sức khỏe Healthline (Mỹ).

Ngoài ra, bữa tối nên ăn ở mức vừa phải, ít tinh bột trắng và nhiều protein. Thành phần bữa ăn cân bằng này giúp cơ thể duy trì lượng đường huyết ổn định và hạn chế tích mỡ thừa.

Có những dấu hiệu này khi thức dậy cần đi khám tim

Vận động nhẹ nhàng trước khi ngủ
Advertisements
X
Các bài tập cường độ cao vào sát giờ đi ngủ sẽ khiến thân nhiệt tăng cao, từ đó gây khó ngủ. Tuy nhiên, khoảng 15-30 phút vận động nhẹ nhàng như đi bộ sẽ đẩy nhanh quá trình trao đổi chất, tăng cường quá trình đốt mỡ ngay cả khi đang ngủ.

Uống trà thảo mộc
Một số loại trà thảo mộc như trà xanh không caffeine, trà gừng hoặc trà quế sẽ giúp tăng tốc độ trao đổi chất và ổn định đường huyết trong khi ngủ. Trong đó, trà gừng được chứng minh có khả năng tăng sinh nhiệt, tức quá trình cơ thể đốt năng lượng để tạo nhiệt.

Ngoài ra, việc uống trà ấm vào buổi tối còn giúp thư giãn hệ thần kinh và giảm mức hoóc môn căng thẳng cortisol, vốn góp phần làm tăng tích mỡ bụng.

Tắt đèn trong phòng ngủ
Ánh sáng nhân tạo vào ban đêm, đặc biệt là từ đèn, màn hình điện thoại, máy tính, có thể làm rối loạn hoóc môn điều chỉnh giấc ngủ melatonin. Melatonin không chỉ giúp ngủ ngon mà còn ảnh hưởng đến chuyển hóa năng lượng.

Một nghiên cứu trên chuyên san Journal of Pineal Research cho thấy melatonin làm tăng hoạt động của mô mỡ nâu, loại mỡ có khả năng đốt calo để tạo nhiệt.

Ngoài ra, nhiệt độ phòng ngủ cũng ảnh hưởng đến việc đốt mỡ. Theo Viện Y tế Quốc gia Mỹ (NIH), khi ngủ trong phòng mát, khoảng 19-20 độ C, cơ thể sẽ tăng hoạt động mô mỡ nâu để giữ ấm, do đó tiêu hao nhiều calo hơn, theo Healthline.', '2025-07-22', 2, 'bai5.jpg'),
('Đang quét nhà thì đau đầu dữ dội, chóng mặt do vỡ túi phình động mạch não','benh_ly', '6 giờ sáng, chị N.T.B (48 tuổi) đang quét nhà thì đột nhiên thấy chóng mặt, đau đầu dữ dội, cơn đau khiến chị tê, râm ran khắp người.', 'Ngay lập tức, chị được gia đình đưa đến cấp cứu tại một bệnh viện gần nhà rồi chuyển đến Bệnh viện đa khoa Xuyên Á (TP.HCM) điều trị. Khi nhập viện tại đây, bệnh nhân đã rơi vào trạng thái lơ mơ. Các bác sĩ khoa Sọ Não Cột Sống 2 đã tiến hành chụp CT não phát hiện có xuất huyết khoang dưới nhện. Nghi ngờ tình trạng xuất huyết do vỡ túi phình động mạch não, người bệnh tiếp tục được chỉ định chụp CT mạch máu não phát hiện xuất huyết dưới nhện này là do túi phình nằm ở động mạch thông trước đã vỡ.

Ngày 3.8, thạc sĩ - bác sĩ Lê Tấn Linh (khoa Sọ Não Cột Sống 2) cho biết, đây là tình trạng cấp cứu ngoại khoa đe dọa tính mạng, xảy ra khi thành mạch máu não bị phình giãn mỏng đi và vỡ ra, khiến máu tràn ra khoang dưới nhện gây áp lực lên não, đe dọa tính mạng người bệnh từng phút một. Nếu không nhanh chóng can thiệp loại bỏ túi phình, người bệnh sẽ có nguy cơ tử vong hoặc để lại di chứng rất nặng nề do xuất huyết tái phát.

Trước tình trạng nguy cấp, các bác sĩ đã khẩn trương hội chẩn và phẫu thuật kẹp túi phình động mạch nhằm dự phòng trước biến cố vỡ mạch máu và xuất huyết trong sọ não.

Đang quét nhà thì đau đầu dữ dội, chóng mặt do vỡ túi phình động mạch não - Ảnh 1.
Bác sĩ thăm khám cho bệnh nhân

ẢNH: X.A



Giải cứu não bộ bằng phẫu thuật vi phẫu kẹp túi phình động mạch
Advertisements
X
Sau khi mở nắp hộp sọ vùng trán, ê kíp tiếp cận được vùng đáy não, nơi túi phình vỡ. Các bác sĩ đặt một chiếc kẹp titanium nhỏ lên cổ túi phình, loại bỏ túi phình khỏi hệ thống mạch máu não để chấm dứt mối đe dọa của tử thần.

Bác sĩ Linh cho biết, phẫu thuật vi phẫu kẹp túi phình động mạch là một trong những phương pháp điều trị tiêu chuẩn đối với những trường hợp xuất huyết não do vỡ túi phình động mạch, đòi hỏi kỹ thuật cao và sự phối hợp nhịp nhàng của toàn ê kíp.

“Chỉ một sai lệch nhỏ trong thao tác cũng có thể gây chảy máu ồ ạt hoặc tổn thương não không thể hồi phục", bác sĩ Linh chia sẻ.

Sau 24 giờ được điều trị tích cực, chị B. dần tỉnh lại, bắt đầu nhận biết và giao tiếp được với người thân. Một tuần sau, chị đã có thể ngồi dậy, ăn uống và tập đi lại. Kết quả kiểm tra thang điểm glasgow là 15 điểm (đánh giá ý thức của bệnh nhân sau chấn thương não), không để lại di chứng thần kinh nào, người bệnh gần như hồi phục hoàn toàn một cách ngoạn mục.

Những nhóm đối tượng có nguy cơ bị túi phình động mạch não
Bác sĩ Linh cho biết, những nhóm đối tượng có nguy cơ bị túi phình động mạch não là bệnh nhân có xuất huyết não không rõ nguyên nhân hoặc mắc các bệnh lý về mạch máu não khác, những người có tiền sử gia đình mắc bệnh vỡ túi phình động mạch não

Túi phình động mạch não có thể âm thầm tồn tại nhiều năm mà không gây triệu chứng, cho đến khi vỡ ra. Điều đáng nói là, dấu hiệu cảnh báo duy nhất đôi khi chỉ là một cơn đau đầu đột ngột, dữ dội, thường bị nhầm với đau nửa đầu hoặc căng thẳng thần kinh.

Thống kê cho thấy, khi túi phình vỡ có khoảng 10-15% người bệnh tử vong trước khi kịp đến bệnh viện và khoảng 45% trường hợp tử vong trong vòng 30 ngày đầu. Ở những bệnh nhân sống sót sau đợt xuất huyết ban đầu, tái vỡ túi phình là nguyên nhân chính gây tàn tật và tử vong, mục tiêu phẫu thuật sớm kẹp túi phình là để giảm nguy cơ này.

"Khi xuất hiện những triệu chứng đau đầu dữ dội, đột ngột đau đầu, chúng ta cần đến cơ sở y tế uy tín để được thăm khám, điều trị ngay. Việc phát hiện sớm và can thiệp kịp thời chính là chìa khóa để giúp người bệnh vượt qua ranh giới mong manh giữa sự sống và cái chết của căn bệnh nguy hiểm này", bác sĩ Linh khuyến cáo.

', '2025-07-22', 1, 'bai6.jpg'),
('Thịt bò hay thịt gà tốt hơn: Câu trả lời bất ngờ từ khoa học','dinh_duong', 'Trong một nghiên cứu gần đây được công bố trên tạp chí khoa học Molecular Nutrition and Food Research, các nhà nghiên cứu đã tìm hiểu tác động của việc tiêu thụ thịt bò và thịt gà đối với hệ vi sinh vật đường ruột.', 'Hệ vi sinh vật đường ruột đã nổi lên như một yếu tố quan trọng đối với sức khỏe và bệnh tật, theo trang tin y khoa News Medical.

Trong khi đó, chế độ ăn uống có thể điều chỉnh sự đa dạng, thành phần và hoạt động trao đổi chất của hệ vi sinh vật.

Để đánh giá tác động của việc tiêu thụ thịt bò và thịt gà đối với hệ vi sinh vật đường ruột, các nhà khoa học từ Đại học Zaragoza, Viện nghiên cứu sức khỏe Aragon, Đại học Rovira i Virgili, Trường khoa học sức khỏe Đại học quốc tế La Rioja và Viện Y tế Quốc gia Tây Ban Nha đã tiến hành thử nghiệm bao gồm 2 giai đoạn can thiệp.

 - Ảnh 1.
Phát hiện mới về vai trò của thịt bò và thịt gà với vi sinh vật đường ruột

Ảnh: AI

Những người tham gia độ tuổi trung bình 20, khỏe mạnh không mắc bệnh. Họ được phân ngẫu nhiên vào chế độ ăn dựa trên thịt gà hoặc thịt bò nạc 3 lần một tuần, ngoài ra vẫn theo chế độ ăn thông thường.

Advertisements
X
Những người tham gia bắt đầu với chế độ ăn dựa trên thịt gà hoặc thịt bò trong 8 tuần rồi chuyển sang chế độ ăn thay thế trong 8 tuần tiếp theo, với thời gian nghỉ 5 tuần giữa hai giai đoạn. Giá trị dinh dưỡng của cả hai chế độ ăn là tương tự nhau. Họ cũng điền vào bảng câu hỏi về tần suất ăn uống khi bắt đầu mỗi can thiệp.

Các nhà nghiên cứu tính toán chỉ số chất lượng chế độ ăn uống để đánh giá thói quen ăn uống tổng thể. Họ cũng thu thập mẫu phân của người tham gia vào đầu và cuối mỗi đợt can thiệp. Sau đó, họ kiểm tra ADN vi khuẩn từ các mẫu phân để đo các thông sơ, đồng thời phân tích hệ vi sinh vật đường ruột.

Làm những điều này mỗi ngày sẽ ngăn chặn ung thư di căn

Thịt gà và thịt bò ảnh hưởng đáng kể đến hệ vi sinh vật đường ruột
Kết quả cho thấy cả hai can thiệp về chế độ ăn uống đều có ảnh hưởng đáng kể đến hệ vi khuẩn đường ruột. Cả hai đều cho thấy sự suy giảm một số vi khuẩn có lợi cho sức khỏe.

Tuy nhiên, chế độ ăn thịt gà cho thấy sự suy giảm đáng kể hơn, theo News Medical.

Ăn thịt gà có liên quan đến sự suy giảm rộng hơn về khả năng hoạt động của vi khuẩn liên quan đến tổng hợp axit béo, tổng hợp axit amin thơm.

Điều đáng ngạc nhiên là ở nhóm ăn thịt bò, hoạt động chức năng của vi sinh vật tương đối ổn định.

Các nhà nghiên cứu đã kết luận: Mặc dù cả hai chế độ ăn đều làm giảm sự phong phú và đa dạng của vi khuẩn, nhưng chế độ ăn từ thịt gà gây ra sự suy giảm đáng kể hơn. Điều này cho thấy thịt bò có thể ít gây rối loạn hệ vi sinh vật đường ruột hơn thịt gà.

Mặc dù một số nghiên cứu cho thấy tiêu thụ thịt đỏ có liên quan đến nguy cơ mắc bệnh tim, một số bệnh ung thư, tiểu đường và tử vong cao hơn, nhưng nghiên cứu chỉ ra tác động này có thể xuất phát từ thịt đã qua chế biến.

Vì vậy, nói chung, thịt bò nạc có thể phù hợp với một chế độ ăn uống cân bằng nếu được sử dụng điều độ và chưa qua chế biến.', '2025-07-22', 2, 'bai7.jpg'),
('6 dấu hiệu thận đang "kêu cứu" thường thấy ở tay nhưng ít ai để ý','benh_ly', 'Đối với bệnh thận, các dấu hiệu cảnh báo sớm sẽ không xuất hiện trên da. Tuy nhiên, khi bệnh tiến triển, có thể xuất hiện một hoặc nhiều triệu chứng sau.', 'Da khô và ngứa
Da có thể trở nên khô đến mức cảm thấy thô ráp và có vảy, căng và dễ nứt nẻ hoặc xuất hiện vảy cá. Da cực kỳ khô thường gặp ở những người mắc bệnh thận giai đoạn cuối.

Ngứa dữ dội là triệu chứng phổ biến của bệnh thận giai đoạn cuối. Cơn ngứa có thể từ khó chịu, liên tục.

Một số người bị ngứa ở một vùng da. Cơn ngứa cũng có thể lan ra hầu hết cơ thể, đặc biệt là ở tay, theo trang tin sức khỏe American Academy of Dermatology Association.

6 dấu hiệu thận đang "kêu cứu" thường thấy ở tay nhưng ít ai để ý - Ảnh 1.
Da khô đến mức cảm thấy thô ráp và có vảy thường gặp ở những người mắc bệnh thận giai đoạn cuối

Ảnh minh họa: AI

Da đổi màu do thận hoạt động kém
Advertisements
X
Khi thận hoạt động kém, độc tố sẽ tích tụ trong cơ thể. Sự tích tụ này có thể gây ra sự thay đổi màu sắc da. Người bệnh có thể nhận thấy da nhợt nhạt, sắc xám hoặc có màu vàng; các vùng da sẫm màu, có thể xuất hiện ở tay.

Thay đổi móng tay
Bệnh thận có thể ảnh hưởng đến hình dạng móng tay, móng chân hoặc cả hai. Người mắc bệnh thận tiến triển có thể xuất hiện màu trắng ở phần trên của một hoặc nhiều móng tay và màu bình thường đến nâu đỏ ở phần dưới, gọi là "móng tay nửa nọ nửa kia".

Thận đang “kêu cứu” khi có những dấu hiệu này

Sưng phù ở tay
Thận có chức năng loại bỏ chất lỏng và muối dư thừa ra khỏi cơ thể. Khi thận không còn thực hiện được chức năng này, chất lỏng và muối sẽ tích tụ trong cơ thể. Từ đó gây ra tình trạng sưng phù, có thể ở chân, mắt cá chân, bàn chân hay tay.

Phát ban
Khi thận không thể loại bỏ chất thải ra khỏi cơ thể, phát ban có thể xuất hiện. Bệnh thận giai đoạn cuối thường gây phát ban dưới dạng các nốt sần nhỏ, hình vòm và cực kỳ ngứa. Khi những nốt sần này biến mất, các nốt sần mới có thể hình thành. Đôi khi, các nốt sần nhỏ kết hợp với nhau tạo thành các mảng sần sùi, nổi lên.

Cặn canxi dưới da
Một trong những chức năng của thận là cân bằng khoáng chất trong máu. Khi thận không thể duy trì sự cân bằng lành mạnh, nồng độ canxi có thể tăng cao có thể gây tích tụ canxi dưới da. Móng tay nửa nọ nửa kia cũng là biểu hiện của tình trạng này.

Cặn canxi thường hình thành xung quanh khớp và không gây đau. Tuy nhiên, khi xuất hiện ở đầu ngón tay, có thể rất đau, theo American Academy of Dermatology Association.', '2025-07-22', 2, 'bai8.jpg'),
('Để sống thọ hơn, người lớn tuổi chỉ cần đi bộ chừng này phút','luyen_tap', 'Mặc dù lợi ích sức khỏe của việc đi bộ hằng ngày đã được chứng minh, nhưng đi bộ trong bao lâu, nhanh hay chậm là tốt nhất để giảm nguy cơ tử vong, kéo dài tuổi thọ, vẫn chưa có nhiều thông tin cụ thể.', 'Giờ đây, nghiên cứu mới vừa được công bố trên tạp chí y khoa American Journal of Preventive Medicine, đã tìm ra số phút người lớn tuổi cần đi bộ mỗi ngày và tốc độ đi bộ để sống thọ hơn.

Các nhà khoa học từ Trường Y, Đại học Vanderbilt và Trường Y - Sức khỏe cộng đồng, Đại học Wisconsin-Madison (Mỹ), đã phân tích dữ liệu của 79.856 người trong độ tuổi từ 40 đến 79 tham gia. Họ cung cấp thông tin về tốc độ và thời gian đi bộ hằng ngày, cũng như các yếu tố lối sống và tình trạng sức khỏe. Các nhà nghiên cứu cũng thu thập dữ liệu về tỷ lệ tử vong của những người tham gia.

Để sống thọ hơn, người lớn tuổi chỉ cần đi bộ chừng này phút - Ảnh 1.
Đi bộ nhanh 15 phút mỗi ngày giúp người lớn tuổi giảm gần 20% tỷ lệ tử vong

Ảnh: AI

Advertisements
X
Trong thời gian theo dõi trung bình 16,7 năm, đã xảy ra 26.862 ca tử vong.

Kết quả, đã phát hiện ra mối liên quan chặt chẽ giữa thời gian đi bộ nhanh hằng ngày và tỷ lệ tử vong do mọi nguyên nhân.

Đi bộ nhanh 15 phút/ngày giúp người lớn tuổi giảm gần 20% tỷ lệ tử vong
Cụ thể, các tác giả đã phát hiện đi bộ nhanh chỉ 15 phút mỗi ngày giúp người lớn tuổi giảm gần 20% tỷ lệ tử vong, theo American Journal of Preventive Medicine.

Trong khi đó, đi bộ chậm hơn 3 tiếng mỗi ngày chỉ giảm được 4% tỷ lệ tử vong.

Dấu hiệu cơ thể cảnh báo đột quỵ, đột tử sắp xảy ra

Kết quả cũng cho thấy mức giảm rõ rệt hơn đối với tỷ lệ tử vong do bệnh tim mạch. Đặc biệt, những người có bệnh nền ban đầu có mức giảm nguy cơ lớn hơn so với người khỏe mạnh, mặc dù tất cả mọi người đều được hưởng lợi từ việc đi bộ nhanh.

Các nhà nghiên cứu đã kết luận: Đi bộ thường xuyên, đặc biệt là đi bộ nhanh, giúp giảm tỷ lệ tử vong. Những phát hiện này nhấn mạnh tầm quan trọng của việc thúc đẩy đi bộ nhanh như một chiến lược khả thi và hiệu quả để cải thiện sức khỏe.', '2025-07-22', 1, 'bai9.jpg'),
('Gan sẽ "kêu cứu" nếu kết hợp cà phê với 4 thứ quen thuộc này','dinh_duong', 'Uống cà phê với lượng hợp lý sẽ giảm nguy cơ mắc bệnh gan nhiễm mỡ, xơ gan, thậm chí ung thư gan. Ngược lại, khi kết hợp cà phê với một số nguyên liệu không lành mạnh sẽ gây hại cho gan.', 'Dưới đây là những thứ không nên uống cùng với cà phê:

Thuốc giảm đau có paracetamol
Uống các loại thuốc giảm đau có chứa paracetamol với cà phê là sự kết hợp rất có hại cho gan. Cục Quản lý Thực phẩm và Dược phẩm Mỹ (FDA) cho biết paracetamol là một trong những nguyên nhân hàng đầu gây ngộ độc gan cấp tính tại Mỹ, nhất là khi dùng quá liều hoặc kết hợp với các chất khác ảnh hưởng đến gan như rượu hoặc caffeine.

4 thứ không nên trộn với cà phê vì gây hại gan - Ảnh 1.
Uống cà phê với thuốc giảm đau sẽ tạo ra những tác động tiêu cực đến gan

ẢNH MINH HỌA: AI

Cà phê làm tăng hoạt động men gan CYP1A2, dẫn đến làm tăng tốc độ chuyển hóa thuốc và tạo ra nhiều chất trung gian độc hại hơn. Nếu gan không kịp xử lý, các chất này sẽ gây tổn thương gan, theo Eating Well.

Thêm nhiều đường tinh luyện
Advertisements
X
Nếu cà phê đắng là hương vị quen thuộc của một số người thì số khác lại không uống được vị đắng này. Họ cho thêm đường để giảm đắng và thưởng thức hương vị cà phê. Nhưng khi lượng đường cho vào quá nhiều, đặc biệt là đường tinh luyện thì ly cà phê sẽ không còn có lợi cho gan, theo chuyên trang Eating Well (Mỹ).

Chế độ ăn uống có nhiều đường, đặc biệt là fructose trong siro và đường trắng, là nguyên nhân hàng đầu dẫn đến bệnh gan nhiễm mỡ không do rượu. Khi hòa tan lượng lớn đường vào cà phê thì gan sẽ chuyển hóa lượng đường dư thừa thành mỡ, lâu dài dẫn đến tích tụ mỡ trong gan.

Uống cà phê như thế nào để tránh tăng đường trong máu?

Kem béo
Kem béo thường được dùng để tạo độ béo và mịn cho cà phê, nhất là ở các quán cà phê pha sẵn. Nhưng đây chính là tác nhân có hại cho gan nếu dùng quá nhiều.

Nhiều loại kem béo chứa chất béo chuyển. Dùng quá nhiều loại chất béo này sẽ làm tăng nguy cơ viêm gan, tăng mỡ máu và suy giảm chức năng gan. Ngoài ra, kem béo còn có nhiều phụ gia hóa học, chất làm đặc và hương liệu tổng hợp mà gan sẽ vất vả xử lý.

Nếu bạn muốn bảo vệ gan, hãy tránh dùng kem béo công nghiệp, thay vào đó nên sử dụng sữa hạt không đường hoặc sữa tươi hữu cơ ở mức vừa phải.

Rượu
Một số người có thói quen pha rượu mạnh như whisky hoặc rượu rum với cà phê. Tuy nhiên, sự kết hợp này là sẽ gây hại gan nhiều hơn.

Trung tâm Kiểm soát và Phòng ngừa Dịch bệnh (CDC) Mỹ cho biết rượu là tác nhân hàng đầu gây xơ gan, viêm gan và suy gan mạn tính. Khi pha rượu với cà phê, caffeine sẽ che giấu cảm giác say, khiến chúng ta uống nhiều rượu hơn mà không nhận ra, từ đó gây hại nghiêm trọng cho gan mà không có dấu hiệu cảnh báo sớm. Ngoài ra, cả rượu và caffeine đều làm cơ thể mất nước. Tình trạng này khiến quá trình lọc và giải độc ở gan sẽ chịu thêm áp lực.', '2025-07-22', 1, 'bai10.jpg'),
('Bác sĩ: Rất hiếm khi đột quỵ, đột tử xảy ra ở người hoàn toàn bình thường','benh_ly', 'Theo chuyên gia, rất hiếm khi đột quỵ hay đột tử xảy ra ở một người hoàn toàn bình thường, tức một người không có bất kỳ bệnh nền, hoặc yếu tố nguy cơ gì trước đó.', 'Ngày 1.8, Phó giáo sư, tiến sĩ bác sĩ Nguyễn Huy Thắng, Trưởng khoa Bệnh lý mạch máu não, Bệnh viện Nhân dân 115 - Phó chủ tịch Hội đột quỵ Việt Nam - cho biết tỷ lệ đột tử ở người trẻ (dưới 45 tuổi) tại Việt Nam có xu hướng gia tăng, đặc biệt liên quan đến các bệnh lý tim mạch như rối loạn nhịp tim, nhồi máu cơ tim, hoặc đột quỵ não.

Việc thay đổi chế độ sinh hoạt đã làm cho người trẻ phải đối mặt với các yếu tố nguy cơ tim mạch hay đột quỵ sớm hơn rất nhiều, bao gồm tăng huyết áp, tiểu đường, béo phì, rối loạn mỡ máu, hút thuốc lá, lạm dụng chất kích thích.

Advertisements
X
Sau đại dịch Covid-19, tỷ lệ đột tử do tim mạch ở người trẻ (25-44 tuổi) cũng bị tăng đáng kể, với hơn 90.000 ca tử vong liên quan tại Mỹ trong 2 năm đầu đại dịch, một phần do viêm cơ tim hoặc tăng nguy cơ tạo huyết khối sau nhiễm bệnh.

Bác sĩ: Rất hiếm khi đột quỵ, đột tử xảy ra ở người hoàn toàn bình thường- Ảnh 1.
Tỷ lệ đột tử có xu hướng trẻ hóa, đặc biệt liên quan đến các bệnh lý tim mạch

Ảnh: AI

Huyết áp cao là "sát thủ thầm lặng" mà nhiều người chủ quan
Theo bác sĩ Nguyễn Huy Thắng, đột tử do não thường liên quan đến xuất huyết não, một dạng đột quỵ nguy hiểm với tỷ lệ tử vong cao. Nguyên nhân chính là do tăng huyết áp nhưng không được kiểm soát.

"Nhiều người trẻ rất chủ quan về tình trạng sức khỏe, dù huyết áp lúc nào cũng luôn ở mức cao. Họ không hiểu rằng, tăng huyết áp thường không có triệu chứng, cho dù mức huyết áp trên 200 mmHg. Khi xảy ra biến cố thì rất khó để trở tay", bác sĩ Thắng chia sẻ.

Dấu hiệu cơ thể cảnh báo đột quỵ, đột tử sắp xảy ra

Bác sĩ Thắng cho biết, thực tế rất hiếm khi đột quỵ hay đột tử xảy ra trên một người hoàn toàn bình thường (không có bất kỳ bệnh nền, hoặc yếu tố nguy cơ gì trước đó). Tuy nhiên, chúng ta thường mất cảnh giác với sức khỏe, đặc biệt khi không cảm nhận được sự bất thường, vì vốn dĩ các yếu tố nguy cơ có thể không gây ra những khó chịu gì trước khi gây chuyện lớn.

Dấu hiệu cảnh báo đột quỵ tim
Bác sĩ chuyên khoa 2 Phan Tất Khánh Dương - bác sĩ Khoa Nội tổng hợp - chuyên khoa Tim mạch - Bệnh viện đa khoa quốc tế Nam Sài Gòn cho biết: Sự giảm đột ngột và đáng kể lưu lượng máu đến tim gọi là cơn đau tim. Đột quỵ tim hay còn gọi là nhồi máu cơ tim cấp là hậu quả do sự hình thành các mảng xơ vữa ở động mạch vành (là động mạch cấp máu nuôi cơ tim).

Sự hình thành các mảng xơ vữa này là nguyên nhân tạo ra các cục máu đông, dẫn tới ngăn chặn một phần hoặc hoàn toàn dòng máu nuôi cơ tim. Khi bị thiếu máu nuôi dưỡng, các tế bào cơ tim sẽ dần chết đi, đồng nghĩa với việc mô cơ tim bị hủy hoại. Khoảng thời gian từ 3-6 tiếng đầu tiên sau khi đột quỵ tim xảy ra là thời điểm vàng để cấp cứu khi người bệnh gặp các dấu hiệu như đau tức ngực đột ngột, mệt, khó thở, ngất.

Dưới đây là một số dấu hiệu cảnh báo đột quỵ tim phổ biến nhất:

Đau ngực: Đây là dấu hiệu cảnh báo đột quỵ tim phổ biến nhất. Đau như có áp lực đè nặng, bóp nghẹt hoặc đau nhói và có thể lan đến vai, cổ, hàm hoặc lưng.. Cơn đau kéo dài hơn một vài phút hoặc biến mất và tái phát.

Khó thở: Xuất hiện cảm giác khó thở hoặc thở dốc bất ngờ.

Buồn nôn hoặc nôn mửa: Điều này phổ biến ở phụ nữ hơn nam giới.

Chóng mặt: Có thể cảm thấy như sắp ngất xỉu hoặc mất thăng bằng.

Đổ mồ hôi lạnh: Đổ mồ hôi nhiều, ngay cả khi trời không nóng.

Tinh thần lo lắng, hoảng loạn.

"Thông thường, các dấu hiệu đột quỵ tim xảy ra khá nhanh chóng. Người bị đột quỵ tim có thể bị đột tử do rối loạn nhịp hoặc suy tim do hoại tử cơ tim nếu tình trạng này kéo dài và không được điều trị sớm. Nếu bạn hoặc người thân gặp bất kỳ triệu chứng nào trong những triệu chứng trên, cần nhanh chóng gọi cấp cứu để nhận sự hỗ trợ từ bác sĩ", bác sĩ Dương chia sẻ.', '2025-07-22', 2, 'bai11.jpg');

-- Bảng BinhLuan
CREATE TABLE BinhLuan (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_bai_viet INT NOT NULL,
    ten NVARCHAR(255) NOT NULL,
    email NVARCHAR(255) NOT NULL,
    noi_dung TEXT NOT NULL,
    ngay_gio DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_bai_viet) REFERENCES BaiViet(id) ON DELETE CASCADE
);

-- Thêm dữ liệu bảng binhluan
INSERT INTO BinhLuan (id_bai_viet, ten, email, noi_dung, ngay_gio) VALUES
(1, 'Nguyễn Văn A', 'vana@example.com', 'Bài viết rất hay và bổ ích! Cảm ơn tác giả đã chia sẻ.', '2025-08-10 09:15:00'),
(1, 'Trần Thị B', 'thib@example.com', 'Mình đã áp dụng và thấy sức khỏe cải thiện rõ rệt.', '2025-08-09 14:30:00'),
(1, 'Hoàng Minh Đức', 'duc@example.com', 'Thông tin trong bài viết này thực sự hữu ích.', '2025-08-08 20:45:00'),
(2, 'Phạm Văn C', 'phamc@example.com', 'Mong tác giả ra thêm nhiều bài viết tương tự.', '2025-08-07 11:20:00'),
(2, 'Lê Thị D', 'led@example.com', 'Bài viết giúp mình hiểu rõ hơn về cách chăm sóc sức khỏe.', '2025-08-06 17:05:00'),
(2, 'Ngô Văn E', 'ngoe@example.com', 'Mình sẽ chia sẻ bài viết này cho bạn bè.', '2025-08-05 09:50:00'),
(3, 'Vũ Thị F', 'vutf@example.com', 'Bài viết được trình bày rõ ràng, dễ hiểu.', '2025-08-04 08:40:00'),
(3, 'Đỗ Văn G', 'dovg@example.com', 'Những kiến thức này rất hữu ích cho mọi người.', '2025-08-03 16:15:00'),
(3, 'Bùi Thị H', 'buith@example.com', 'Cảm ơn tác giả đã chia sẻ bài viết chất lượng.', '2025-08-02 13:55:00'),
(4, 'Nguyễn Văn I', 'nguyenvani@example.com', 'Bài viết hay, mong có thêm phần video minh họa.', '2025-08-01 19:25:00'),
(4, 'Trần Thị K', 'tranthik@example.com', 'Đọc xong thấy mình cần thay đổi lối sống ngay.', '2025-07-31 10:05:00'),
(4, 'Lý Văn L', 'lyvanl@example.com', 'Tác giả viết dễ hiểu và truyền cảm hứng.', '2025-07-30 15:40:00');