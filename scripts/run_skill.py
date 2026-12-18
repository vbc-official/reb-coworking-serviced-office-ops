#!/usr/bin/env python3
"""Python runner and input validator for reb-coworking-serviced-office-ops."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "349",
  "slug": "reb-coworking-serviced-office-ops",
  "title": "Vận hành mô hình văn phòng chia sẻ (Coworking) và cho thuê chỗ ngồi",
  "description": "Thiết lập mô hình kinh doanh, cấu trúc sản phẩm, hợp đồng dịch vụ thành viên (Membership Agreement), định giá và quy trình vận hành không gian làm việc chung (Coworking Space / Serviced Office) tối ưu công suất và lợi nhuận.",
  "category": "Bất động sản, Xây dựng & Đấu thầu",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Thông số mặt bằng đầu vào",
      "detail": "Diện tích thuê sàn (NLA), giá thuê gốc từ chủ tòa nhà (USD/m2), phí dịch vụ, thời gian miễn tiền thuê Fit-out và chi phí đầu tư ban đầu (CapEx)."
    },
    {
      "field": "Cơ cấu phân khu sản phẩm",
      "detail": "Tỷ lệ phân bổ diện tích cho Phòng riêng (Private Office - thường 55-65%), Khu chỗ ngồi chung (Hot/Dedicated Desk), Phòng họp và Khu tiện ích chung."
    },
    {
      "field": "Chi phí vận hành hàng tháng (OPEX)",
      "detail": "Tiền thuê mặt bằng, nhân sự lễ tân/cộng đồng, internet băng thông rộng, điện nước, trà cà phê, vệ sinh và phần mềm quản lý."
    },
    {
      "field": "Chính sách tòa nhà về đăng ký kinh doanh",
      "detail": "Chủ tòa nhà có cho phép xuất giấy tờ xác nhận địa chỉ để khách thuê đăng ký trụ sở/chi nhánh (Business Registration) hay không."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Thiết kế cơ cấu sản phẩm và tối ưu mặt bằng khai thác (Space Yield)",
      "actions": [
        "Phân bổ mặt bằng tối ưu: ưu tiên Phòng riêng (Private Office) tạo dòng tiền ổn định, kết hợp Khu chỗ ngồi linh hoạt, Phòng họp cho thuê theo giờ và Văn phòng ảo (Virtual Office) có biên lợi nhuận cao.",
        "Tính mật độ chỗ ngồi hợp lý (thường 4,5 - 6 m2 NLA cho mỗi đầu người bao gồm cả không gian chung) để đảm bảo trải nghiệm."
      ]
    },
    {
      "stepTitle": "Xây dựng bảng giá gói dịch vụ và tính điểm hòa vốn công suất",
      "actions": [
        "Định giá từng gói: Private Office (theo đầu người/tháng), Dedicated Desk, Hot Desk, Virtual Office (đăng ký địa chỉ + nhận thư) và Meeting Room Credits.",
        "Tính Điểm hòa vốn công suất (Break-even Occupancy) so với tổng chi phí thuê mặt bằng + OPEX + khấu hao CapEx."
      ]
    },
    {
      "stepTitle": "Soạn thảo Hợp đồng dịch vụ thành viên (Membership Service Agreement)",
      "actions": [
        "Thiết kế dưới dạng Hợp đồng dịch vụ văn phòng (kèm quyền sử dụng không gian không độc quyền ở khu chung) để linh hoạt hơn hợp đồng thuê địa điểm truyền thống.",
        "Quy định rõ điều kiện đặt cọc (thường 2 tháng), thông báo chấm dứt (30-60 ngày), chính sách sử dụng địa chỉ đăng ký kinh doanh và nghĩa vụ gỡ bỏ địa chỉ ngay khi hết hạn."
      ]
    },
    {
      "stepTitle": "Chuẩn hóa quy trình Onboarding khách hàng và quản lý vận hành",
      "actions": [
        "Thiết lập quy trình Onboarding trong 24h: ký hợp đồng, thu cọc, cấp thẻ từ/tài khoản Wi-Fi, hướng dẫn đặt phòng họp qua app và giới thiệu cộng đồng.",
        "Quản lý lịch đặt phòng họp, kiểm soát in ấn, tiếp nhận bưu phẩm cho khách Virtual Office và bảo trì thiết bị hàng ngày."
      ]
    },
    {
      "stepTitle": "Theo dõi KPI doanh thu, tỷ lệ gia hạn (Retention) và Upsell",
      "actions": [
        "Theo dõi hàng tháng các chỉ số: Tỷ lệ lấp đầy (Occupancy %), Doanh thu trên mỗi m2 (RevPAS), Tỷ lệ rời bỏ (Churn Rate) và doanh thu phụ trợ (phòng họp, sự kiện).",
        "Chủ động làm việc với khách thuê trước khi hết hạn hợp đồng 60 ngày để gia hạn hoặc nâng cấp lên phòng lớn hơn."
      ]
    }
  ],
  "rules": [
    "Mật độ khai thác chuẩn Coworking: Diện tích sàn cho thuê bình quân = 4,5 - 6 m2/chỗ ngồi (bao gồm lối đi và khu tiện ích chung).",
    "Điểm hòa vốn công suất (%) = Tổng chi phí cố định hàng tháng (Tiền thuê + OPEX) / Doanh thu tối đa ở mức lấp đầy 100%.",
    "Doanh thu trên mỗi m2 (RevPAS) = Tổng doanh thu thực tế trong tháng / Tổng diện tích sàn vận hành (NLA)."
  ],
  "pitfalls": [
    "Phân bổ quá nhiều diện tích cho Hot Desk giá rẻ và quá ít Phòng riêng (Private Office), khiến doanh thu không đủ bù tiền thuê mặt bằng cố định.",
    "Không kiểm tra sự đồng ý của chủ tòa nhà về việc cho phép khách thuê phụ đăng ký địa chỉ kinh doanh (Virtual Office), gây tranh chấp hợp đồng thuê chính.",
    "Quên điều khoản buộc khách hàng chuyển địa chỉ đăng ký kinh doanh khi thanh lý hợp đồng, dẫn đến rủi ro cơ quan thuế liên hệ địa chỉ dù khách đã rời đi."
  ],
  "checklist": [
    "Mô hình tài chính Coworking (Space Mix, CapEx, OPEX, Break-even Occupancy, Payback).",
    "Bảng giá và quyền lợi chi tiết các gói Membership (Virtual, Hot Desk, Dedicated, Private Office).",
    "Mẫu Hợp đồng dịch vụ thành viên (Membership Agreement) và Nội quy không gian chung.",
    "SOP vận hành hàng ngày (Onboarding, Quản lý thư tín, Đặt phòng họp, Thanh lý hợp đồng)."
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
