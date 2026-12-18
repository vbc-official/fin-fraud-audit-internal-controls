import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
