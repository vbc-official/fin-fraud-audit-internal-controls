#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="249"
SKILL_SLUG="fin-fraud-audit-internal-controls"
REPO_URL="https://github.com/vbc-official/fin-fraud-audit-internal-controls.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Sơ đồ quy trình cốt lõi" "Các quy trình nhạy cảm: Mua hàng - Thanh toán (P2P), Bán hàng - Thu tiền (O2C), Quản lý kho, Tính lương và Quỹ tiền."
  printf '  - %s: %s\n' "Danh sách phân quyền nhân sự" "Ai là người tạo mã NCC, duyệt giá, nhận hàng, giữ tiền, duyệt chuyển khoản và hạch toán sổ sách."
  printf '  - %s: %s\n' "Lịch sử sự cố / Dữ liệu bất thường" "Các khoản chi định kỳ tăng vọt, hao hụt kho lặp lại, nhà cung cấp mới thành lập có giá trị hợp đồng lớn."
  printf '  - %s: %s\n' "Chính sách & Quy chế hiện hành" "Quy chế tài chính, quy chế mua sắm, ma trận phê duyệt DOA và biên bản kiểm kê gần nhất."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bản đồ Rủi ro gian lận & Ma trận Phân tách nhiệm vụ (SoD Matrix) theo phòng ban."
  printf '%s\n' "2. [ ] Bộ Quy trình chốt chặn kiểm soát cho 4 chu trình (P2P, O2C, Kho, Tiền & Lương)."
  printf '%s\n' "3. [ ] Danh sách 15 dấu hiệu cảnh báo đỏ (Fraud Red Flags) cần quét định kỳ hàng quý."
  printf '%s\n' "4. [ ] Chính sách bảo mật thông tin và kênh tiếp nhận phản ánh sai phạm nội bộ."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Đánh giá rủi ro gian lận và rà soát lỗ hổng phân tách nhiệm vụ (SoD)"
  printf '   - %s\n' "Lập bản đồ rủi ro theo 4 chu trình trọng yếu: Tiền & Ngân hàng, Mua hàng & Công nợ phải trả, Doanh thu & Công nợ phải thu, Tồn kho & Tài sản."
  printf '   - %s\n' "Kiểm tra Ma trận xung đột quyền hạn (Segregation of Duties): đảm bảo không một cá nhân nào vừa có quyền tạo giao dịch, vừa duyệt, vừa giữ tài sản và vừa ghi sổ."
  printf '%s\n' "2. Thiết lập chốt chặn kiểm soát chu trình Mua hàng - Thanh toán (P2P)"
  printf '   - %s\n' "Tách biệt quyền tạo nhà cung cấp mới (Vendor Master File) khỏi bộ phận mua hàng trực tiếp; kiểm tra chéo mã số thuế, địa chỉ, tài khoản ngân hàng NCC để chống công ty sân sau."
  printf '   - %s\n' "Áp dụng bắt buộc đối chiếu 3 chiều (PO - Nhập kho độc lập - Hóa đơn) và quy định báo giá cạnh tranh tối thiểu 3 nhà cung cấp cho đơn hàng vượt ngưỡng."
  printf '%s\n' "3. Thiết lập chốt chặn kiểm soát Tiền, Doanh thu và Tồn kho"
  printf '   - %s\n' "Cài đặt cơ chế duyệt chuyển khoản 2 lớp (Maker - Checker) trên ngân hàng điện tử; đối chiếu sổ phụ ngân hàng bởi người độc lập."
  printf '   - %s\n' "Tổ chức kiểm kê kho luân phiên (Cycle Count) kết hợp kiểm kê đột xuất; kiểm soát chặt việc xuất hóa đơn hủy, chiết khấu ngoài và xóa nợ phải thu (Write-off)."
  printf '%s\n' "4. Triển khai các kỹ thuật phân tích dữ liệu phát hiện dấu hiệu đỏ (Red Flags)"
  printf '   - %s\n' "Chạy kiểm tra định kỳ các dấu hiệu: hóa đơn sát ngay dưới ngưỡng phê duyệt (Split PO), thanh toán vào ngày cuối tuần/nghỉ lễ, trùng số tài khoản ngân hàng giữa nhân viên và NCC."
  printf '   - %s\n' "So sánh đơn giá mua hàng với giá thị trường và đối chiếu danh sách nhân sự nhận lương (Payroll) với dữ liệu chấm công thực tế để diệt 'nhân viên ma'."
  printf '%s\n' "5. Thiết lập kênh tố giác an toàn và quy trình kiểm tra định kỳ"
  printf '   - %s\n' "Xây dựng kênh tiếp nhận thông tin sai phạm bảo mật (Whistleblowing Channel) gửi thẳng Ban Kiểm soát hoặc Chủ tịch/CEO."
  printf '   - %s\n' "Lập lịch kiểm tra tuân thủ đột xuất hằng quý và xử lý nghiêm minh mọi vi phạm để duy trì kỷ luật môi trường kiểm soát."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Nguyên tắc SoD (Segregation of Duties): Tách biệt 4 quyền: Đề xuất/Thực hiện (Execution) - Phê duyệt (Authorization) - Bảo quản tài sản (Custody) - Ghi sổ kế toán (Recording)."
  printf '  * %s\n' "Kiểm soát Vendor Master: Mọi thay đổi số tài khoản ngân hàng của nhà cung cấp phải được Kế toán xác minh qua điện thoại/văn bản chính thức (tránh giả mạo email BEC)."
  printf '  * %s\n' "Ngưỡng báo giá: Đơn hàng giá trị lớn bắt buộc tối thiểu 3 báo giá độc lập có đóng dấu hoặc email chính thức."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
