# Quản trị khách hàng trọng điểm (KAM) và họp đánh giá quý (QBR)

> **Nhóm chuyên môn:** Bán hàng B2B/B2C, CRM & Chăm sóc Khách hàng | **Kho độc lập:** `vbc-official/sls-key-account-management-qbr` | **Giấy phép:** MIT

Thiết lập chiến lược quản trị khách hàng trọng điểm (Key Account Management), lập Kế hoạch tài khoản chiến lược (Account Plan) và tổ chức cuộc họp đánh giá định kỳ hàng quý (QBR/EBR) nhằm củng cố quan hệ cấp lãnh đạo, bảo vệ doanh thu gia hạn và mở rộng hợp đồng.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Quản trị khách hàng trọng điểm (KAM) và họp đánh giá quý (QBR)** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Nhóm khách hàng VIP (chiếm 20% số lượng nhưng đóng góp 60-80% doanh thu) thiếu người chăm sóc chiến lược, chỉ liên hệ khi có sự cố hoặc sắp hết hạn hợp đồng.
- Nguy cơ mất khách hàng lớn khi nhân sự phụ trách chính bên phía khách hàng nghỉ việc hoặc đối thủ chào giá thấp hơn.
- Cần chuẩn hóa nội dung cuộc họp QBR (Quarterly Business Review) để chứng minh giá trị mang lại và đề xuất lộ trình hợp tác tiếp theo.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `sls-key-account-management-qbr` để thực hiện: Quản trị khách hàng trọng điểm (KAM) và họp đánh giá quý (QBR)."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Quản trị khách hàng trọng điểm (KAM) và họp đánh giá quý (QBR)."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Quản trị khách hàng trọng điểm (KAM) và họp đánh giá quý (QBR)."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Khung quản trị Key Account Management (Account Tiering, Relationship Mapping, White Space Analysis).
- Cấu trúc họp QBR/EBR (Executive Business Review): Nhìn lại kết quả đạt được -> So sánh ROI với cam kết ban đầu -> Đánh giá rủi ro & Kế hoạch quý tới.
- Nguyên tắc đa tầng hóa mối quan hệ (Multi-threading): Không phụ thuộc vào một đầu mối liên hệ duy nhất tại khách hàng.

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Danh sách khách hàng trọng điểm** | Top 10-20% khách hàng theo doanh thu hiện tại hoặc tiềm năng mở rộng (Potential ARR). |
| **Dữ liệu sử dụng & Giá trị đạt được** | Số liệu vận hành thực tế, tỷ lệ sử dụng tính năng, số lượng đơn hàng/ticket đã xử lý trong quý vừa qua. |
| **Sơ đồ tổ chức khách hàng** | Danh sách các phòng ban đang dùng, các lãnh đạo cấp cao và mức độ ủng hộ của từng người. |
| **Mục tiêu kinh doanh của khách hàng** | Kế hoạch mở rộng chi nhánh, ra mắt sản phẩm mới hoặc mục tiêu cắt giảm chi phí năm nay của khách. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Danh sách khách hàng trọng điểm": "<Top 10-20% khách hàng theo doanh thu hiện tại ho>",
  "Dữ liệu sử dụng & Giá trị đạt được": "<Số liệu vận hành thực tế, tỷ lệ sử dụng tính năn>",
  "Sơ đồ tổ chức khách hàng": "<Danh sách các phòng ban đang dùng, các lãnh đạo >",
  "Mục tiêu kinh doanh của khách hàng": "<Kế hoạch mở rộng chi nhánh, ra mắt sản phẩm mới >"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Phân hạng khách hàng chiến lược và lập Account Plan
  - Phân loại khách hàng thành Strategic Tier 1 (chăm sóc 1-1 chuyên biệt) và Growth Tier 2 dựa trên doanh thu hiện tại và tiềm năng mở rộng.
  - Lập bản đồ các phòng ban/chi nhánh chưa sử dụng sản phẩm (White Space Map) và chiến lược tiếp cận đa đầu mối (Multi-threading).

### Bước 2: Chuẩn bị dữ liệu và câu chuyện giá trị cho buổi họp QBR
  - Tổng hợp số liệu chứng minh ROI thực tế trong quý qua, quy đổi thành tiền tiết kiệm được hoặc doanh thu tăng thêm cho khách hàng.
  - Gửi trước chương trình họp (Agenda) và xin xác nhận tham dự của Lãnh đạo cấp cao (Executive Sponsor) bên khách hàng trước 7-10 ngày.

### Bước 3: Điều phối buổi họp QBR tập trung vào tương lai (Tỷ lệ 30/70)
  - Dành 30% thời gian đầu tóm tắt kết quả đã đạt được và thẳng thắn nhìn nhận các điểm tồn tại cần khắc phục.
  - Dành 70% thời gian còn lại thảo luận định hướng kinh doanh quý tới của khách hàng, giới thiệu lộ trình sản phẩm mới và đề xuất giải pháp mở rộng.

### Bước 4: Xác lập kế hoạch hành động chung (Mutual Action Plan)
  - Ghi nhận các cam kết cụ thể của cả hai bên (ai làm gì, hạn chót ngày nào) ngay cuối buổi họp.
  - Gửi biên bản tóm tắt (Executive Summary) kèm tài liệu trình bày trong vòng 24 giờ sau QBR.

### Bước 5: Theo dõi tiến độ và đánh giá sức khỏe tài khoản hàng tháng
  - Cập nhật chỉ số Sức khỏe tài khoản (Account Health Score) và tiến độ thực hiện các đầu việc đã cam kết trong QBR.
  - Kích hoạt kế hoạch gia hạn sớm trước 60-90 ngày so với ngày hết hạn hợp đồng.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Quy tắc Multi-threading: Với mỗi Key Account, phải xây dựng quan hệ trực tiếp với tối thiểu 3 đầu mối ở ít nhất 2 cấp bậc khác nhau (Quản lý vận hành và Lãnh đạo duyệt chi).
- Tỷ lệ nội dung QBR chuẩn: 30% Quá khứ (Kết quả & Vấn đề) - 70% Tương lai (Chiến lược quý tới & Cơ hội mở rộng).
- Tỷ lệ giữ chân doanh thu ròng mục tiêu (NRR - Net Revenue Retention) cho nhóm KAM: >= 110% (phần bán thêm bù đắp dư phần rời bỏ).

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Biến buổi họp QBR thành buổi báo cáo lỗi kỹ thuật hoặc đọc lại các con số thống kê khô khan mà không gắn với mục tiêu kinh doanh của sếp khách hàng.
- [!] Chỉ làm việc với một nhân viên đầu mối duy nhất; khi người đó nghỉ việc thì toàn bộ mối quan hệ với khách hàng bị đứt gãy.
- [!] Đợi đến sát ngày hết hạn hợp đồng mới liên hệ gia hạn, mất thế chủ động khi khách hàng đòi giảm giá.

### Checklist đầu ra bắt buộc
- [ ] Mẫu Kế hoạch tài khoản chiến lược (Key Account Plan) gồm sơ đồ quan hệ và White Space Map.
- [ ] Bộ Slide chuẩn cho cuộc họp QBR/EBR (10-12 trang) tập trung vào ROI và Lộ trình tương lai.
- [ ] Mẫu Biên bản hành động chung (Mutual Action Plan) sau QBR.
- [ ] Lịch trình chăm sóc và kích hoạt gia hạn sớm (Renewal Playbook) 90 ngày trước hạn.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/sls-key-account-management-qbr.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\sls-key-account-management-qbr` (Windows) hoặc `~/.gemini/config/plugins/sls-key-account-management-qbr` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/sls-key-account-management-qbr/` vào `.agents/skills/sls-key-account-management-qbr` hoặc `.claude/skills/sls-key-account-management-qbr`.

### Cấu trúc tệp trong Repository
```text
sls-key-account-management-qbr/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/sls-key-account-management-qbr/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
