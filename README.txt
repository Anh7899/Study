PHCN HÔ HẤP — HƯỚNG DẪN SỬ DỤNG
PHIÊN BẢN GIAO DIỆN XANH NƯỚC BIỂN NHẠT · FORM LƯỢNG GIÁ CHI TIẾT

TÍNH NĂNG
- Danh mục 17 phiếu lượng giá, chia theo nhóm; trạng thái riêng cho từng phiếu:
  Chưa đánh giá / Đang nhập / Đã đánh giá / Trì hoãn / Không áp dụng.
- CAT: phiếu 8 câu dạng bảng tương tự mẫu CAT, có mô tả hai đầu 0–5,
  nút tròn để chọn, cột điểm từng câu và tổng điểm tự tính.
- mMRC: bảng 5 mức độ, mỗi hàng là một lựa chọn duy nhất, mô tả đầy đủ.
- VAS: thanh trượt chạm/kéo, 0–10 cm, quy đổi sang 0–100 mm.
- NEWS2: tính điểm 7 thông số; phân biệt SpO2 Scale 2 theo khí phòng / oxy.
- GCS: E/V/M riêng, có NT (không thể kiểm tra), không cộng tổng nếu có NT.
- Borg CR10 và Borg RPE 6–20: lựa chọn / thanh trượt trực quan.
- 6MWT: ghi nhận trước – trong – sau nghiệm pháp, theo dõi SpO2 và mạch theo phút,
  số lần nghỉ, lý do dừng, oxy, Borg, SpO2 thấp nhất; tự tính 6MWD dự đoán
  theo công thức trong Hướng dẫn COPD Bộ Y tế 2026 khi đủ tuổi/giới/chiều cao/cân nặng.
- MRC Sum Score: 6 nhóm cơ, hai bên, tổng điểm /60.
- FIM: sửa phép cộng điểm nhận thức 5 mục; tổng /126.
- GOLD ABE 2026: phân nhóm A/B/E từ CAT/mMRC và tiền sử đợt cấp 12 tháng. Các phiếu còn lại tiếp tục có BMI, ACT, đo giãn nở lồng ngực, MIP/MEP/PCF,
  kỹ thuật dụng cụ hít và sàng lọc dinh dưỡng/tâm lý.
- Lưu dữ liệu cục bộ trên trình duyệt; xuất Word từng phiếu hoặc gộp tất cả 17 phiếu,
  bao gồm trạng thái chưa đánh giá / trì hoãn / không áp dụng.
- Tương thích máy tính và điện thoại; nút và vùng chạm lớn hơn, tương phản rõ.

CÀI ĐẶT
1. Giải nén thư mục phcn-web. Cần PHP 8 trở lên; không cần MySQL, Composer hay ZipArchive.
2. XAMPP (Windows): sao chép thư mục phcn-web vào C:\xampp\htdocs\, mở XAMPP Control Panel
   và Start Apache. Truy cập http://localhost/phcn-web/.
3. Hoặc mở terminal tại thư mục phcn-web, chạy: php -S 127.0.0.1:8000
   Mở http://127.0.0.1:8000/ bằng trình duyệt.
4. Có thể nhấp đúp START-WINDOWS.bat nếu PHP đã được cài hoặc XAMPP ở vị trí mặc định.

CÁCH DÙNG
1. Nhập mã hồ sơ không định danh. Có thể thêm tuổi, giới tính, chiều cao và cân nặng.
2. Nếu người bệnh đang sốt, đợt cấp chưa ổn định hoặc nghi nhiễm trùng cấp,
   đánh dấu cảnh báo an toàn.
3. Chọn phiếu trong danh mục, đọc hướng dẫn, hoàn thành các trường bắt buộc (*),
   sau đó nhấn “Lưu phiếu đánh giá”.
4. Nếu chưa đủ điều kiện hoặc không áp dụng, nhập lý do rồi chọn trạng thái tương ứng.
5. “Xuất Word phiếu này” để tải riêng; “Xuất Word tất cả” để gộp các phiếu thành .docx.
7. Trước khi tạo hồ sơ mới, hãy xuất Word nếu cần lưu lại. Ứng dụng lưu trên trình duyệt
   hiện tại, không đồng bộ giữa thiết bị.

LƯU Ý LÂM SÀNG / GIỚI HẠN
- Đây là công cụ hỗ trợ học tập và ghi nhận; không thay thế phiếu gốc, quy trình cơ sở,
  chỉ định bác sĩ hoặc đánh giá trực tiếp của nhân viên y tế.
- CAT: bản số hóa giúp nhập từng câu theo phiếu CAT tiếng Việt chính thức. CAT là công cụ
  có bản quyền/thương hiệu; khi sử dụng chính thức cần đối chiếu điều kiện sử dụng của chủ sở hữu.
  Điểm mô tả theo dải trong Phụ lục 2 và ngưỡng phân nhóm GOLD ABE trong phần 1.4.2 của
  hướng dẫn 2026 không hoàn toàn trùng nhau; ứng dụng hiển thị riêng hai cách diễn giải.
- mMRC: chọn mô tả phù hợp nhất với khó thở thường ngày; không yêu cầu người bệnh đi thử.
- VAS: thanh trượt điện tử mô phỏng đường 10 cm. VAS giấy chuẩn là đường ngang 100 mm
  với hai mốc đầu; nếu hỏi bệnh nhân chọn số 0–10 bằng lời thì đó là NRS, không phải VAS.
- NEWS2: chỉ chọn SpO2 Scale 2 khi bác sĩ xác định và chỉ định cho suy hô hấp tăng CO2;
  NEWS2 không thay thế đánh giá cấp cứu.
- 6MWT là nghiệm pháp gắng sức. Phải sàng lọc chống chỉ định, có giám sát và phương tiện xử trí.
  Nếu người bệnh không ổn định, không thực hiện chỉ để lấy điểm.
- MRC Sum Score: 6 nhóm cơ hai bên, tổng 0–60; diễn giải theo quần thể và bối cảnh.
- FIM là công cụ có điều kiện cấp phép; chỉ nhập điểm từ phiếu hợp lệ do cơ sở cho phép sử dụng.
- ACT chỉ áp dụng cho người bệnh có hen phế quản; COPD đơn thuần chọn Không áp dụng.
- Dữ liệu lưu trong localStorage của trình duyệt; không nhập thông tin định danh thật trên máy dùng chung.
  Không triển khai công khai nếu chưa bổ sung HTTPS, xác thực, phân quyền, sao lưu và kiểm định lâm sàng.

NGUỒN THAM KHẢO CHÍNH
1. Bộ Y tế, Quyết định 2131/QĐ-BYT ngày 14/07/2026 – Hướng dẫn chẩn đoán và điều trị COPD:
   https://qlcl.net/van-ban/2131qd-byt
   (Bản lưu trực tuyến của văn bản; đối chiếu bản ban hành tại cơ sở / nguồn Bộ Y tế khi áp dụng.)
2. CAT official Vietnamese questionnaire:
   https://www.catestonline.org/content/dam/global/catestonline/questionnaires/Vietnamese_CAT_combined.pdf
3. Royal College of Physicians – NEWS2:
   https://www.rcp.ac.uk/resources/national-early-warning-score-news-2/
4. Glasgow Coma Scale – official structured assessment:
   https://www.glasgowcomascale.org/
5. ERS/ATS Technical Standard – Field walking tests in chronic respiratory disease:
   https://publications.ersnet.org/content/erj/44/6/1428
6. British Heart Foundation – Borg RPE Scale:
   https://www.bhf.org.uk/-/media/files/information-and-support/cardiac-rehab/rpescale.pdf
7. UK Research and Innovation – MRC Muscle Scale:
   https://www.ukri.org/councils/mrc/facilities-and-resources/find-an-mrc-facility-or-resource/mrc-muscle-scale/
8. Australian Blood Authority – MRC Sum Score:
   https://criteria.blood.gov.au/NeurologicalScales
9. EUSEM – Guidelines for management of acute pain, VAS 100 mm:
   https://eusem.org/images/EUSEM_EPI_GUIDELINES_MARCH_2020.pdf
10. American Thoracic Society – Asthma Control Test:
    https://www.thoracic.org/members/assemblies/assemblies/srn/questionaires/act.php
11. WHO – BMI:
    https://apps.who.int/nutrition/landscape/help.aspx?helpid=420
