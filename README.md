# Thiết lập kiểm soát nội bộ phòng chống gian lận tài chính kế toán

> **Nhóm chuyên môn:** Tài chính Doanh nghiệp, Dòng tiền & Gọi vốn | **Kho độc lập:** `vbc-official/fin-fraud-audit-internal-controls` | **Giấy phép:** MIT

Thiết kế hệ thống kiểm soát nội bộ (Internal Controls) theo khung COSO nhằm ngăn ngừa, phát hiện và xử lý các rủi ro gian lận tài chính kế toán phổ biến tại doanh nghiệp Việt Nam (thông đồng giá mua, hóa đơn khống, biển thủ tiền, thất thoát kho).

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Thiết lập kiểm soát nội bộ phòng chống gian lận tài chính kế toán** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Doanh nghiệp phát triển nhanh, chủ doanh nghiệp không thể tự kiểm tra từng giao dịch như trước và lo ngại rủi ro thất thoát.
- Phát hiện dấu hiệu bất thường trong mua sắm, tồn kho, chi hoa hồng hoặc chênh lệch số liệu báo cáo.
- Cần chuẩn hóa hệ thống kiểm soát nội bộ để đáp ứng yêu cầu của nhà đầu tư, kiểm toán hoặc cổ đông lớn.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `fin-fraud-audit-internal-controls` để thực hiện: Thiết lập kiểm soát nội bộ phòng chống gian lận tài chính kế toán."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Thiết lập kiểm soát nội bộ phòng chống gian lận tài chính kế toán."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Thiết lập kiểm soát nội bộ phòng chống gian lận tài chính kế toán."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Khung Kiểm soát nội bộ COSO (5 thành phần: Môi trường kiểm soát, Đánh giá rủi ro, Hoạt động kiểm soát, Thông tin & Truyền thông, Giám sát).
- Luật Kế toán 2015 và Bộ luật Hình sự 2015 (tội phạm tham ô tài sản, vi phạm quy định kế toán gây hậu quả nghiêm trọng).
- Mô hình Tam giác gian lận (Fraud Triangle: Áp lực - Cơ hội - Hợp lý hóa) và các chuẩn mực phát hiện gian lận ACFE.

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Sơ đồ quy trình cốt lõi** | Các quy trình nhạy cảm: Mua hàng - Thanh toán (P2P), Bán hàng - Thu tiền (O2C), Quản lý kho, Tính lương và Quỹ tiền. |
| **Danh sách phân quyền nhân sự** | Ai là người tạo mã NCC, duyệt giá, nhận hàng, giữ tiền, duyệt chuyển khoản và hạch toán sổ sách. |
| **Lịch sử sự cố / Dữ liệu bất thường** | Các khoản chi định kỳ tăng vọt, hao hụt kho lặp lại, nhà cung cấp mới thành lập có giá trị hợp đồng lớn. |
| **Chính sách & Quy chế hiện hành** | Quy chế tài chính, quy chế mua sắm, ma trận phê duyệt DOA và biên bản kiểm kê gần nhất. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Sơ đồ quy trình cốt lõi": "<Các quy trình nhạy cảm: Mua hàng - Thanh toán (P>",
  "Danh sách phân quyền nhân sự": "<Ai là người tạo mã NCC, duyệt giá, nhận hàng, gi>",
  "Lịch sử sự cố / Dữ liệu bất thường": "<Các khoản chi định kỳ tăng vọt, hao hụt kho lặp >",
  "Chính sách & Quy chế hiện hành": "<Quy chế tài chính, quy chế mua sắm, ma trận phê >"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Đánh giá rủi ro gian lận và rà soát lỗ hổng phân tách nhiệm vụ (SoD)
  - Lập bản đồ rủi ro theo 4 chu trình trọng yếu: Tiền & Ngân hàng, Mua hàng & Công nợ phải trả, Doanh thu & Công nợ phải thu, Tồn kho & Tài sản.
  - Kiểm tra Ma trận xung đột quyền hạn (Segregation of Duties): đảm bảo không một cá nhân nào vừa có quyền tạo giao dịch, vừa duyệt, vừa giữ tài sản và vừa ghi sổ.

### Bước 2: Thiết lập chốt chặn kiểm soát chu trình Mua hàng - Thanh toán (P2P)
  - Tách biệt quyền tạo nhà cung cấp mới (Vendor Master File) khỏi bộ phận mua hàng trực tiếp; kiểm tra chéo mã số thuế, địa chỉ, tài khoản ngân hàng NCC để chống công ty sân sau.
  - Áp dụng bắt buộc đối chiếu 3 chiều (PO - Nhập kho độc lập - Hóa đơn) và quy định báo giá cạnh tranh tối thiểu 3 nhà cung cấp cho đơn hàng vượt ngưỡng.

### Bước 3: Thiết lập chốt chặn kiểm soát Tiền, Doanh thu và Tồn kho
  - Cài đặt cơ chế duyệt chuyển khoản 2 lớp (Maker - Checker) trên ngân hàng điện tử; đối chiếu sổ phụ ngân hàng bởi người độc lập.
  - Tổ chức kiểm kê kho luân phiên (Cycle Count) kết hợp kiểm kê đột xuất; kiểm soát chặt việc xuất hóa đơn hủy, chiết khấu ngoài và xóa nợ phải thu (Write-off).

### Bước 4: Triển khai các kỹ thuật phân tích dữ liệu phát hiện dấu hiệu đỏ (Red Flags)
  - Chạy kiểm tra định kỳ các dấu hiệu: hóa đơn sát ngay dưới ngưỡng phê duyệt (Split PO), thanh toán vào ngày cuối tuần/nghỉ lễ, trùng số tài khoản ngân hàng giữa nhân viên và NCC.
  - So sánh đơn giá mua hàng với giá thị trường và đối chiếu danh sách nhân sự nhận lương (Payroll) với dữ liệu chấm công thực tế để diệt 'nhân viên ma'.

### Bước 5: Thiết lập kênh tố giác an toàn và quy trình kiểm tra định kỳ
  - Xây dựng kênh tiếp nhận thông tin sai phạm bảo mật (Whistleblowing Channel) gửi thẳng Ban Kiểm soát hoặc Chủ tịch/CEO.
  - Lập lịch kiểm tra tuân thủ đột xuất hằng quý và xử lý nghiêm minh mọi vi phạm để duy trì kỷ luật môi trường kiểm soát.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Nguyên tắc SoD (Segregation of Duties): Tách biệt 4 quyền: Đề xuất/Thực hiện (Execution) - Phê duyệt (Authorization) - Bảo quản tài sản (Custody) - Ghi sổ kế toán (Recording).
- Kiểm soát Vendor Master: Mọi thay đổi số tài khoản ngân hàng của nhà cung cấp phải được Kế toán xác minh qua điện thoại/văn bản chính thức (tránh giả mạo email BEC).
- Ngưỡng báo giá: Đơn hàng giá trị lớn bắt buộc tối thiểu 3 báo giá độc lập có đóng dấu hoặc email chính thức.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Tin tưởng tuyệt đối vào nhân sự lâu năm ('người nhà') nên giao toàn quyền giữ két, giữ token ngân hàng và ghi sổ kế toán mà không kiểm tra chéo.
- [!] Chỉ kiểm soát trên giấy tờ mà bỏ qua kiểm tra thực địa (ví dụ: ký khống biên bản nhập kho khi hàng chưa về hoặc thiếu số lượng).
- [!] Thiết kế quy trình kiểm soát quá cồng kềnh, quan liêu khiến nhân viên tự tìm cách đi tắt để kịp tiến độ công việc.

### Checklist đầu ra bắt buộc
- [ ] Bản đồ Rủi ro gian lận & Ma trận Phân tách nhiệm vụ (SoD Matrix) theo phòng ban.
- [ ] Bộ Quy trình chốt chặn kiểm soát cho 4 chu trình (P2P, O2C, Kho, Tiền & Lương).
- [ ] Danh sách 15 dấu hiệu cảnh báo đỏ (Fraud Red Flags) cần quét định kỳ hàng quý.
- [ ] Chính sách bảo mật thông tin và kênh tiếp nhận phản ánh sai phạm nội bộ.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/fin-fraud-audit-internal-controls.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\fin-fraud-audit-internal-controls` (Windows) hoặc `~/.gemini/config/plugins/fin-fraud-audit-internal-controls` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/fin-fraud-audit-internal-controls/` vào `.agents/skills/fin-fraud-audit-internal-controls` hoặc `.claude/skills/fin-fraud-audit-internal-controls`.

### Cấu trúc tệp trong Repository
```text
fin-fraud-audit-internal-controls/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/fin-fraud-audit-internal-controls/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
