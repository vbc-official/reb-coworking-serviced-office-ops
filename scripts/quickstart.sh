#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="349"
SKILL_SLUG="reb-coworking-serviced-office-ops"
REPO_URL="https://github.com/vbc-official/reb-coworking-serviced-office-ops.git"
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
  printf '  - %s: %s\n' "Thông số mặt bằng đầu vào" "Diện tích thuê sàn (NLA), giá thuê gốc từ chủ tòa nhà (USD/m2), phí dịch vụ, thời gian miễn tiền thuê Fit-out và chi phí đầu tư ban đầu (CapEx)."
  printf '  - %s: %s\n' "Cơ cấu phân khu sản phẩm" "Tỷ lệ phân bổ diện tích cho Phòng riêng (Private Office - thường 55-65%), Khu chỗ ngồi chung (Hot/Dedicated Desk), Phòng họp và Khu tiện ích chung."
  printf '  - %s: %s\n' "Chi phí vận hành hàng tháng (OPEX)" "Tiền thuê mặt bằng, nhân sự lễ tân/cộng đồng, internet băng thông rộng, điện nước, trà cà phê, vệ sinh và phần mềm quản lý."
  printf '  - %s: %s\n' "Chính sách tòa nhà về đăng ký kinh doanh" "Chủ tòa nhà có cho phép xuất giấy tờ xác nhận địa chỉ để khách thuê đăng ký trụ sở/chi nhánh (Business Registration) hay không."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Mô hình tài chính Coworking (Space Mix, CapEx, OPEX, Break-even Occupancy, Payback)."
  printf '%s\n' "2. [ ] Bảng giá và quyền lợi chi tiết các gói Membership (Virtual, Hot Desk, Dedicated, Private Office)."
  printf '%s\n' "3. [ ] Mẫu Hợp đồng dịch vụ thành viên (Membership Agreement) và Nội quy không gian chung."
  printf '%s\n' "4. [ ] SOP vận hành hàng ngày (Onboarding, Quản lý thư tín, Đặt phòng họp, Thanh lý hợp đồng)."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Thiết kế cơ cấu sản phẩm và tối ưu mặt bằng khai thác (Space Yield)"
  printf '   - %s\n' "Phân bổ mặt bằng tối ưu: ưu tiên Phòng riêng (Private Office) tạo dòng tiền ổn định, kết hợp Khu chỗ ngồi linh hoạt, Phòng họp cho thuê theo giờ và Văn phòng ảo (Virtual Office) có biên lợi nhuận cao."
  printf '   - %s\n' "Tính mật độ chỗ ngồi hợp lý (thường 4,5 - 6 m2 NLA cho mỗi đầu người bao gồm cả không gian chung) để đảm bảo trải nghiệm."
  printf '%s\n' "2. Xây dựng bảng giá gói dịch vụ và tính điểm hòa vốn công suất"
  printf '   - %s\n' "Định giá từng gói: Private Office (theo đầu người/tháng), Dedicated Desk, Hot Desk, Virtual Office (đăng ký địa chỉ + nhận thư) và Meeting Room Credits."
  printf '   - %s\n' "Tính Điểm hòa vốn công suất (Break-even Occupancy) so với tổng chi phí thuê mặt bằng + OPEX + khấu hao CapEx."
  printf '%s\n' "3. Soạn thảo Hợp đồng dịch vụ thành viên (Membership Service Agreement)"
  printf '   - %s\n' "Thiết kế dưới dạng Hợp đồng dịch vụ văn phòng (kèm quyền sử dụng không gian không độc quyền ở khu chung) để linh hoạt hơn hợp đồng thuê địa điểm truyền thống."
  printf '   - %s\n' "Quy định rõ điều kiện đặt cọc (thường 2 tháng), thông báo chấm dứt (30-60 ngày), chính sách sử dụng địa chỉ đăng ký kinh doanh và nghĩa vụ gỡ bỏ địa chỉ ngay khi hết hạn."
  printf '%s\n' "4. Chuẩn hóa quy trình Onboarding khách hàng và quản lý vận hành"
  printf '   - %s\n' "Thiết lập quy trình Onboarding trong 24h: ký hợp đồng, thu cọc, cấp thẻ từ/tài khoản Wi-Fi, hướng dẫn đặt phòng họp qua app và giới thiệu cộng đồng."
  printf '   - %s\n' "Quản lý lịch đặt phòng họp, kiểm soát in ấn, tiếp nhận bưu phẩm cho khách Virtual Office và bảo trì thiết bị hàng ngày."
  printf '%s\n' "5. Theo dõi KPI doanh thu, tỷ lệ gia hạn (Retention) và Upsell"
  printf '   - %s\n' "Theo dõi hàng tháng các chỉ số: Tỷ lệ lấp đầy (Occupancy %), Doanh thu trên mỗi m2 (RevPAS), Tỷ lệ rời bỏ (Churn Rate) và doanh thu phụ trợ (phòng họp, sự kiện)."
  printf '   - %s\n' "Chủ động làm việc với khách thuê trước khi hết hạn hợp đồng 60 ngày để gia hạn hoặc nâng cấp lên phòng lớn hơn."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Mật độ khai thác chuẩn Coworking: Diện tích sàn cho thuê bình quân = 4,5 - 6 m2/chỗ ngồi (bao gồm lối đi và khu tiện ích chung)."
  printf '  * %s\n' "Điểm hòa vốn công suất (%) = Tổng chi phí cố định hàng tháng (Tiền thuê + OPEX) / Doanh thu tối đa ở mức lấp đầy 100%."
  printf '  * %s\n' "Doanh thu trên mỗi m2 (RevPAS) = Tổng doanh thu thực tế trong tháng / Tổng diện tích sàn vận hành (NLA)."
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
