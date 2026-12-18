#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="189"
SKILL_SLUG="sls-key-account-management-qbr"
REPO_URL="https://github.com/vbc-official/sls-key-account-management-qbr.git"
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
  printf '  - %s: %s\n' "Danh sách khách hàng trọng điểm" "Top 10-20% khách hàng theo doanh thu hiện tại hoặc tiềm năng mở rộng (Potential ARR)."
  printf '  - %s: %s\n' "Dữ liệu sử dụng & Giá trị đạt được" "Số liệu vận hành thực tế, tỷ lệ sử dụng tính năng, số lượng đơn hàng/ticket đã xử lý trong quý vừa qua."
  printf '  - %s: %s\n' "Sơ đồ tổ chức khách hàng" "Danh sách các phòng ban đang dùng, các lãnh đạo cấp cao và mức độ ủng hộ của từng người."
  printf '  - %s: %s\n' "Mục tiêu kinh doanh của khách hàng" "Kế hoạch mở rộng chi nhánh, ra mắt sản phẩm mới hoặc mục tiêu cắt giảm chi phí năm nay của khách."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Mẫu Kế hoạch tài khoản chiến lược (Key Account Plan) gồm sơ đồ quan hệ và White Space Map."
  printf '%s\n' "2. [ ] Bộ Slide chuẩn cho cuộc họp QBR/EBR (10-12 trang) tập trung vào ROI và Lộ trình tương lai."
  printf '%s\n' "3. [ ] Mẫu Biên bản hành động chung (Mutual Action Plan) sau QBR."
  printf '%s\n' "4. [ ] Lịch trình chăm sóc và kích hoạt gia hạn sớm (Renewal Playbook) 90 ngày trước hạn."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Phân hạng khách hàng chiến lược và lập Account Plan"
  printf '   - %s\n' "Phân loại khách hàng thành Strategic Tier 1 (chăm sóc 1-1 chuyên biệt) và Growth Tier 2 dựa trên doanh thu hiện tại và tiềm năng mở rộng."
  printf '   - %s\n' "Lập bản đồ các phòng ban/chi nhánh chưa sử dụng sản phẩm (White Space Map) và chiến lược tiếp cận đa đầu mối (Multi-threading)."
  printf '%s\n' "2. Chuẩn bị dữ liệu và câu chuyện giá trị cho buổi họp QBR"
  printf '   - %s\n' "Tổng hợp số liệu chứng minh ROI thực tế trong quý qua, quy đổi thành tiền tiết kiệm được hoặc doanh thu tăng thêm cho khách hàng."
  printf '   - %s\n' "Gửi trước chương trình họp (Agenda) và xin xác nhận tham dự của Lãnh đạo cấp cao (Executive Sponsor) bên khách hàng trước 7-10 ngày."
  printf '%s\n' "3. Điều phối buổi họp QBR tập trung vào tương lai (Tỷ lệ 30/70)"
  printf '   - %s\n' "Dành 30% thời gian đầu tóm tắt kết quả đã đạt được và thẳng thắn nhìn nhận các điểm tồn tại cần khắc phục."
  printf '   - %s\n' "Dành 70% thời gian còn lại thảo luận định hướng kinh doanh quý tới của khách hàng, giới thiệu lộ trình sản phẩm mới và đề xuất giải pháp mở rộng."
  printf '%s\n' "4. Xác lập kế hoạch hành động chung (Mutual Action Plan)"
  printf '   - %s\n' "Ghi nhận các cam kết cụ thể của cả hai bên (ai làm gì, hạn chót ngày nào) ngay cuối buổi họp."
  printf '   - %s\n' "Gửi biên bản tóm tắt (Executive Summary) kèm tài liệu trình bày trong vòng 24 giờ sau QBR."
  printf '%s\n' "5. Theo dõi tiến độ và đánh giá sức khỏe tài khoản hàng tháng"
  printf '   - %s\n' "Cập nhật chỉ số Sức khỏe tài khoản (Account Health Score) và tiến độ thực hiện các đầu việc đã cam kết trong QBR."
  printf '   - %s\n' "Kích hoạt kế hoạch gia hạn sớm trước 60-90 ngày so với ngày hết hạn hợp đồng."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Quy tắc Multi-threading: Với mỗi Key Account, phải xây dựng quan hệ trực tiếp với tối thiểu 3 đầu mối ở ít nhất 2 cấp bậc khác nhau (Quản lý vận hành và Lãnh đạo duyệt chi)."
  printf '  * %s\n' "Tỷ lệ nội dung QBR chuẩn: 30% Quá khứ (Kết quả & Vấn đề) - 70% Tương lai (Chiến lược quý tới & Cơ hội mở rộng)."
  printf '  * %s\n' "Tỷ lệ giữ chân doanh thu ròng mục tiêu (NRR - Net Revenue Retention) cho nhóm KAM: >= 110% (phần bán thêm bù đắp dư phần rời bỏ)."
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
