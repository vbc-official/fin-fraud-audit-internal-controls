#!/usr/bin/env python3
"""Python runner and input validator for fin-fraud-audit-internal-controls."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "249",
  "slug": "fin-fraud-audit-internal-controls",
  "title": "Thiết lập kiểm soát nội bộ phòng chống gian lận tài chính kế toán",
  "description": "Thiết kế hệ thống kiểm soát nội bộ (Internal Controls) theo khung COSO nhằm ngăn ngừa, phát hiện và xử lý các rủi ro gian lận tài chính kế toán phổ biến tại doanh nghiệp Việt Nam (thông đồng giá mua, hóa đơn khống, biển thủ tiền, thất thoát kho).",
  "category": "Tài chính Doanh nghiệp, Dòng tiền & Gọi vốn",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Sơ đồ quy trình cốt lõi",
      "detail": "Các quy trình nhạy cảm: Mua hàng - Thanh toán (P2P), Bán hàng - Thu tiền (O2C), Quản lý kho, Tính lương và Quỹ tiền."
    },
    {
      "field": "Danh sách phân quyền nhân sự",
      "detail": "Ai là người tạo mã NCC, duyệt giá, nhận hàng, giữ tiền, duyệt chuyển khoản và hạch toán sổ sách."
    },
    {
      "field": "Lịch sử sự cố / Dữ liệu bất thường",
      "detail": "Các khoản chi định kỳ tăng vọt, hao hụt kho lặp lại, nhà cung cấp mới thành lập có giá trị hợp đồng lớn."
    },
    {
      "field": "Chính sách & Quy chế hiện hành",
      "detail": "Quy chế tài chính, quy chế mua sắm, ma trận phê duyệt DOA và biên bản kiểm kê gần nhất."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Đánh giá rủi ro gian lận và rà soát lỗ hổng phân tách nhiệm vụ (SoD)",
      "actions": [
        "Lập bản đồ rủi ro theo 4 chu trình trọng yếu: Tiền & Ngân hàng, Mua hàng & Công nợ phải trả, Doanh thu & Công nợ phải thu, Tồn kho & Tài sản.",
        "Kiểm tra Ma trận xung đột quyền hạn (Segregation of Duties): đảm bảo không một cá nhân nào vừa có quyền tạo giao dịch, vừa duyệt, vừa giữ tài sản và vừa ghi sổ."
      ]
    },
    {
      "stepTitle": "Thiết lập chốt chặn kiểm soát chu trình Mua hàng - Thanh toán (P2P)",
      "actions": [
        "Tách biệt quyền tạo nhà cung cấp mới (Vendor Master File) khỏi bộ phận mua hàng trực tiếp; kiểm tra chéo mã số thuế, địa chỉ, tài khoản ngân hàng NCC để chống công ty sân sau.",
        "Áp dụng bắt buộc đối chiếu 3 chiều (PO - Nhập kho độc lập - Hóa đơn) và quy định báo giá cạnh tranh tối thiểu 3 nhà cung cấp cho đơn hàng vượt ngưỡng."
      ]
    },
    {
      "stepTitle": "Thiết lập chốt chặn kiểm soát Tiền, Doanh thu và Tồn kho",
      "actions": [
        "Cài đặt cơ chế duyệt chuyển khoản 2 lớp (Maker - Checker) trên ngân hàng điện tử; đối chiếu sổ phụ ngân hàng bởi người độc lập.",
        "Tổ chức kiểm kê kho luân phiên (Cycle Count) kết hợp kiểm kê đột xuất; kiểm soát chặt việc xuất hóa đơn hủy, chiết khấu ngoài và xóa nợ phải thu (Write-off)."
      ]
    },
    {
      "stepTitle": "Triển khai các kỹ thuật phân tích dữ liệu phát hiện dấu hiệu đỏ (Red Flags)",
      "actions": [
        "Chạy kiểm tra định kỳ các dấu hiệu: hóa đơn sát ngay dưới ngưỡng phê duyệt (Split PO), thanh toán vào ngày cuối tuần/nghỉ lễ, trùng số tài khoản ngân hàng giữa nhân viên và NCC.",
        "So sánh đơn giá mua hàng với giá thị trường và đối chiếu danh sách nhân sự nhận lương (Payroll) với dữ liệu chấm công thực tế để diệt 'nhân viên ma'."
      ]
    },
    {
      "stepTitle": "Thiết lập kênh tố giác an toàn và quy trình kiểm tra định kỳ",
      "actions": [
        "Xây dựng kênh tiếp nhận thông tin sai phạm bảo mật (Whistleblowing Channel) gửi thẳng Ban Kiểm soát hoặc Chủ tịch/CEO.",
        "Lập lịch kiểm tra tuân thủ đột xuất hằng quý và xử lý nghiêm minh mọi vi phạm để duy trì kỷ luật môi trường kiểm soát."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc SoD (Segregation of Duties): Tách biệt 4 quyền: Đề xuất/Thực hiện (Execution) - Phê duyệt (Authorization) - Bảo quản tài sản (Custody) - Ghi sổ kế toán (Recording).",
    "Kiểm soát Vendor Master: Mọi thay đổi số tài khoản ngân hàng của nhà cung cấp phải được Kế toán xác minh qua điện thoại/văn bản chính thức (tránh giả mạo email BEC).",
    "Ngưỡng báo giá: Đơn hàng giá trị lớn bắt buộc tối thiểu 3 báo giá độc lập có đóng dấu hoặc email chính thức."
  ],
  "pitfalls": [
    "Tin tưởng tuyệt đối vào nhân sự lâu năm ('người nhà') nên giao toàn quyền giữ két, giữ token ngân hàng và ghi sổ kế toán mà không kiểm tra chéo.",
    "Chỉ kiểm soát trên giấy tờ mà bỏ qua kiểm tra thực địa (ví dụ: ký khống biên bản nhập kho khi hàng chưa về hoặc thiếu số lượng).",
    "Thiết kế quy trình kiểm soát quá cồng kềnh, quan liêu khiến nhân viên tự tìm cách đi tắt để kịp tiến độ công việc."
  ],
  "checklist": [
    "Bản đồ Rủi ro gian lận & Ma trận Phân tách nhiệm vụ (SoD Matrix) theo phòng ban.",
    "Bộ Quy trình chốt chặn kiểm soát cho 4 chu trình (P2P, O2C, Kho, Tiền & Lương).",
    "Danh sách 15 dấu hiệu cảnh báo đỏ (Fraud Red Flags) cần quét định kỳ hàng quý.",
    "Chính sách bảo mật thông tin và kênh tiếp nhận phản ánh sai phạm nội bộ."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
