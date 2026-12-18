#!/usr/bin/env python3
"""Python runner and input validator for sls-key-account-management-qbr."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
