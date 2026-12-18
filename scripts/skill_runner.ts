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
  "id": "189",
  "slug": "sls-key-account-management-qbr",
  "title": "Quản trị khách hàng trọng điểm (KAM) và họp đánh giá quý (QBR)",
  "description": "Thiết lập chiến lược quản trị khách hàng trọng điểm (Key Account Management), lập Kế hoạch tài khoản chiến lược (Account Plan) và tổ chức cuộc họp đánh giá định kỳ hàng quý (QBR/EBR) nhằm củng cố quan hệ cấp lãnh đạo, bảo vệ doanh thu gia hạn và mở rộng hợp đồng.",
  "category": "Bán hàng B2B/B2C, CRM & Chăm sóc Khách hàng",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Danh sách khách hàng trọng điểm",
      "detail": "Top 10-20% khách hàng theo doanh thu hiện tại hoặc tiềm năng mở rộng (Potential ARR)."
    },
    {
      "field": "Dữ liệu sử dụng & Giá trị đạt được",
      "detail": "Số liệu vận hành thực tế, tỷ lệ sử dụng tính năng, số lượng đơn hàng/ticket đã xử lý trong quý vừa qua."
    },
    {
      "field": "Sơ đồ tổ chức khách hàng",
      "detail": "Danh sách các phòng ban đang dùng, các lãnh đạo cấp cao và mức độ ủng hộ của từng người."
    },
    {
      "field": "Mục tiêu kinh doanh của khách hàng",
      "detail": "Kế hoạch mở rộng chi nhánh, ra mắt sản phẩm mới hoặc mục tiêu cắt giảm chi phí năm nay của khách."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Phân hạng khách hàng chiến lược và lập Account Plan",
      "actions": [
        "Phân loại khách hàng thành Strategic Tier 1 (chăm sóc 1-1 chuyên biệt) và Growth Tier 2 dựa trên doanh thu hiện tại và tiềm năng mở rộng.",
        "Lập bản đồ các phòng ban/chi nhánh chưa sử dụng sản phẩm (White Space Map) và chiến lược tiếp cận đa đầu mối (Multi-threading)."
      ]
    },
    {
      "stepTitle": "Chuẩn bị dữ liệu và câu chuyện giá trị cho buổi họp QBR",
      "actions": [
        "Tổng hợp số liệu chứng minh ROI thực tế trong quý qua, quy đổi thành tiền tiết kiệm được hoặc doanh thu tăng thêm cho khách hàng.",
        "Gửi trước chương trình họp (Agenda) và xin xác nhận tham dự của Lãnh đạo cấp cao (Executive Sponsor) bên khách hàng trước 7-10 ngày."
      ]
    },
    {
      "stepTitle": "Điều phối buổi họp QBR tập trung vào tương lai (Tỷ lệ 30/70)",
      "actions": [
        "Dành 30% thời gian đầu tóm tắt kết quả đã đạt được và thẳng thắn nhìn nhận các điểm tồn tại cần khắc phục.",
        "Dành 70% thời gian còn lại thảo luận định hướng kinh doanh quý tới của khách hàng, giới thiệu lộ trình sản phẩm mới và đề xuất giải pháp mở rộng."
      ]
    },
    {
      "stepTitle": "Xác lập kế hoạch hành động chung (Mutual Action Plan)",
      "actions": [
        "Ghi nhận các cam kết cụ thể của cả hai bên (ai làm gì, hạn chót ngày nào) ngay cuối buổi họp.",
        "Gửi biên bản tóm tắt (Executive Summary) kèm tài liệu trình bày trong vòng 24 giờ sau QBR."
      ]
    },
    {
      "stepTitle": "Theo dõi tiến độ và đánh giá sức khỏe tài khoản hàng tháng",
      "actions": [
        "Cập nhật chỉ số Sức khỏe tài khoản (Account Health Score) và tiến độ thực hiện các đầu việc đã cam kết trong QBR.",
        "Kích hoạt kế hoạch gia hạn sớm trước 60-90 ngày so với ngày hết hạn hợp đồng."
      ]
    }
  ],
  "rules": [
    "Quy tắc Multi-threading: Với mỗi Key Account, phải xây dựng quan hệ trực tiếp với tối thiểu 3 đầu mối ở ít nhất 2 cấp bậc khác nhau (Quản lý vận hành và Lãnh đạo duyệt chi).",
    "Tỷ lệ nội dung QBR chuẩn: 30% Quá khứ (Kết quả & Vấn đề) - 70% Tương lai (Chiến lược quý tới & Cơ hội mở rộng).",
    "Tỷ lệ giữ chân doanh thu ròng mục tiêu (NRR - Net Revenue Retention) cho nhóm KAM: >= 110% (phần bán thêm bù đắp dư phần rời bỏ)."
  ],
  "pitfalls": [
    "Biến buổi họp QBR thành buổi báo cáo lỗi kỹ thuật hoặc đọc lại các con số thống kê khô khan mà không gắn với mục tiêu kinh doanh của sếp khách hàng.",
    "Chỉ làm việc với một nhân viên đầu mối duy nhất; khi người đó nghỉ việc thì toàn bộ mối quan hệ với khách hàng bị đứt gãy.",
    "Đợi đến sát ngày hết hạn hợp đồng mới liên hệ gia hạn, mất thế chủ động khi khách hàng đòi giảm giá."
  ],
  "checklist": [
    "Mẫu Kế hoạch tài khoản chiến lược (Key Account Plan) gồm sơ đồ quan hệ và White Space Map.",
    "Bộ Slide chuẩn cho cuộc họp QBR/EBR (10-12 trang) tập trung vào ROI và Lộ trình tương lai.",
    "Mẫu Biên bản hành động chung (Mutual Action Plan) sau QBR.",
    "Lịch trình chăm sóc và kích hoạt gia hạn sớm (Renewal Playbook) 90 ngày trước hạn."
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
