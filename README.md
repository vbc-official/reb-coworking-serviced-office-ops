# Vận hành mô hình văn phòng chia sẻ (Coworking) và cho thuê chỗ ngồi

> **Nhóm chuyên môn:** Bất động sản, Xây dựng & Đấu thầu | **Kho độc lập:** `vbc-official/reb-coworking-serviced-office-ops` | **Giấy phép:** MIT

Thiết lập mô hình kinh doanh, cấu trúc sản phẩm, hợp đồng dịch vụ thành viên (Membership Agreement), định giá và quy trình vận hành không gian làm việc chung (Coworking Space / Serviced Office) tối ưu công suất và lợi nhuận.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Vận hành mô hình văn phòng chia sẻ (Coworking) và cho thuê chỗ ngồi** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Khi chủ tòa nhà hoặc đơn vị vận hành khai thác mặt bằng thương mại theo mô hình văn phòng chia sẻ (Coworking) hoặc văn phòng trọn gói (Serviced Office).
- Khi cần thiết kế bảng giá các gói dịch vụ (Văn phòng ảo, Chỗ ngồi linh hoạt, Chỗ ngồi cố định, Phòng riêng, Phòng họp) và chỉ số KPI vận hành.
- Khi cần chuẩn hóa Hợp đồng dịch vụ văn phòng để tránh rủi ro pháp lý về đăng ký kinh doanh của khách thuê (Văn phòng ảo).

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `reb-coworking-serviced-office-ops` để thực hiện: Vận hành mô hình văn phòng chia sẻ (Coworking) và cho thuê chỗ ngồi."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Vận hành mô hình văn phòng chia sẻ (Coworking) và cho thuê chỗ ngồi."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Vận hành mô hình văn phòng chia sẻ (Coworking) và cho thuê chỗ ngồi."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Bộ luật Dân sự 2015 và Luật Thương mại 2005 (hợp đồng cung cấp dịch vụ văn phòng trọn gói vs hợp đồng thuê mặt bằng).
- Luật Doanh nghiệp 2020 (quy định về trụ sở chính của doanh nghiệp và xác minh địa chỉ đăng ký kinh doanh).
- Các chỉ số chuẩn ngành không gian làm việc linh hoạt (Flexible Workspace Metrics: Occupancy Rate, RevPAS, Break-even Occupancy).

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Thông số mặt bằng đầu vào** | Diện tích thuê sàn (NLA), giá thuê gốc từ chủ tòa nhà (USD/m2), phí dịch vụ, thời gian miễn tiền thuê Fit-out và chi phí đầu tư ban đầu (CapEx). |
| **Cơ cấu phân khu sản phẩm** | Tỷ lệ phân bổ diện tích cho Phòng riêng (Private Office - thường 55-65%), Khu chỗ ngồi chung (Hot/Dedicated Desk), Phòng họp và Khu tiện ích chung. |
| **Chi phí vận hành hàng tháng (OPEX)** | Tiền thuê mặt bằng, nhân sự lễ tân/cộng đồng, internet băng thông rộng, điện nước, trà cà phê, vệ sinh và phần mềm quản lý. |
| **Chính sách tòa nhà về đăng ký kinh doanh** | Chủ tòa nhà có cho phép xuất giấy tờ xác nhận địa chỉ để khách thuê đăng ký trụ sở/chi nhánh (Business Registration) hay không. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Thông số mặt bằng đầu vào": "<Diện tích thuê sàn (NLA), giá thuê gốc từ chủ tò>",
  "Cơ cấu phân khu sản phẩm": "<Tỷ lệ phân bổ diện tích cho Phòng riêng (Private>",
  "Chi phí vận hành hàng tháng (OPEX)": "<Tiền thuê mặt bằng, nhân sự lễ tân/cộng đồng, in>",
  "Chính sách tòa nhà về đăng ký kinh doanh": "<Chủ tòa nhà có cho phép xuất giấy tờ xác nhận đị>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Thiết kế cơ cấu sản phẩm và tối ưu mặt bằng khai thác (Space Yield)
  - Phân bổ mặt bằng tối ưu: ưu tiên Phòng riêng (Private Office) tạo dòng tiền ổn định, kết hợp Khu chỗ ngồi linh hoạt, Phòng họp cho thuê theo giờ và Văn phòng ảo (Virtual Office) có biên lợi nhuận cao.
  - Tính mật độ chỗ ngồi hợp lý (thường 4,5 - 6 m2 NLA cho mỗi đầu người bao gồm cả không gian chung) để đảm bảo trải nghiệm.

### Bước 2: Xây dựng bảng giá gói dịch vụ và tính điểm hòa vốn công suất
  - Định giá từng gói: Private Office (theo đầu người/tháng), Dedicated Desk, Hot Desk, Virtual Office (đăng ký địa chỉ + nhận thư) và Meeting Room Credits.
  - Tính Điểm hòa vốn công suất (Break-even Occupancy) so với tổng chi phí thuê mặt bằng + OPEX + khấu hao CapEx.

### Bước 3: Soạn thảo Hợp đồng dịch vụ thành viên (Membership Service Agreement)
  - Thiết kế dưới dạng Hợp đồng dịch vụ văn phòng (kèm quyền sử dụng không gian không độc quyền ở khu chung) để linh hoạt hơn hợp đồng thuê địa điểm truyền thống.
  - Quy định rõ điều kiện đặt cọc (thường 2 tháng), thông báo chấm dứt (30-60 ngày), chính sách sử dụng địa chỉ đăng ký kinh doanh và nghĩa vụ gỡ bỏ địa chỉ ngay khi hết hạn.

### Bước 4: Chuẩn hóa quy trình Onboarding khách hàng và quản lý vận hành
  - Thiết lập quy trình Onboarding trong 24h: ký hợp đồng, thu cọc, cấp thẻ từ/tài khoản Wi-Fi, hướng dẫn đặt phòng họp qua app và giới thiệu cộng đồng.
  - Quản lý lịch đặt phòng họp, kiểm soát in ấn, tiếp nhận bưu phẩm cho khách Virtual Office và bảo trì thiết bị hàng ngày.

### Bước 5: Theo dõi KPI doanh thu, tỷ lệ gia hạn (Retention) và Upsell
  - Theo dõi hàng tháng các chỉ số: Tỷ lệ lấp đầy (Occupancy %), Doanh thu trên mỗi m2 (RevPAS), Tỷ lệ rời bỏ (Churn Rate) và doanh thu phụ trợ (phòng họp, sự kiện).
  - Chủ động làm việc với khách thuê trước khi hết hạn hợp đồng 60 ngày để gia hạn hoặc nâng cấp lên phòng lớn hơn.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Mật độ khai thác chuẩn Coworking: Diện tích sàn cho thuê bình quân = 4,5 - 6 m2/chỗ ngồi (bao gồm lối đi và khu tiện ích chung).
- Điểm hòa vốn công suất (%) = Tổng chi phí cố định hàng tháng (Tiền thuê + OPEX) / Doanh thu tối đa ở mức lấp đầy 100%.
- Doanh thu trên mỗi m2 (RevPAS) = Tổng doanh thu thực tế trong tháng / Tổng diện tích sàn vận hành (NLA).

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Phân bổ quá nhiều diện tích cho Hot Desk giá rẻ và quá ít Phòng riêng (Private Office), khiến doanh thu không đủ bù tiền thuê mặt bằng cố định.
- [!] Không kiểm tra sự đồng ý của chủ tòa nhà về việc cho phép khách thuê phụ đăng ký địa chỉ kinh doanh (Virtual Office), gây tranh chấp hợp đồng thuê chính.
- [!] Quên điều khoản buộc khách hàng chuyển địa chỉ đăng ký kinh doanh khi thanh lý hợp đồng, dẫn đến rủi ro cơ quan thuế liên hệ địa chỉ dù khách đã rời đi.

### Checklist đầu ra bắt buộc
- [ ] Mô hình tài chính Coworking (Space Mix, CapEx, OPEX, Break-even Occupancy, Payback).
- [ ] Bảng giá và quyền lợi chi tiết các gói Membership (Virtual, Hot Desk, Dedicated, Private Office).
- [ ] Mẫu Hợp đồng dịch vụ thành viên (Membership Agreement) và Nội quy không gian chung.
- [ ] SOP vận hành hàng ngày (Onboarding, Quản lý thư tín, Đặt phòng họp, Thanh lý hợp đồng).

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/reb-coworking-serviced-office-ops.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\reb-coworking-serviced-office-ops` (Windows) hoặc `~/.gemini/config/plugins/reb-coworking-serviced-office-ops` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/reb-coworking-serviced-office-ops/` vào `.agents/skills/reb-coworking-serviced-office-ops` hoặc `.claude/skills/reb-coworking-serviced-office-ops`.

### Cấu trúc tệp trong Repository
```text
reb-coworking-serviced-office-ops/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/reb-coworking-serviced-office-ops/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
