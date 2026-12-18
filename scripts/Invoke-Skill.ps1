<#
.SYNOPSIS
PowerShell runner for standalone skill repository reb-coworking-serviced-office-ops.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/reb-coworking-serviced-office-ops'
)

$ErrorActionPreference = 'Stop'
$SkillId = '349'
$SkillSlug = 'reb-coworking-serviced-office-ops'
$RepoUrl = 'https://github.com/vbc-official/reb-coworking-serviced-office-ops.git'

$RequiredInputs = @(
    @{ Field = 'Thông số mặt bằng đầu vào'; Detail = 'Diện tích thuê sàn (NLA), giá thuê gốc từ chủ tòa nhà (USD/m2), phí dịch vụ, thời gian miễn tiền thuê Fit-out và chi phí đầu tư ban đầu (CapEx).' },
    @{ Field = 'Cơ cấu phân khu sản phẩm'; Detail = 'Tỷ lệ phân bổ diện tích cho Phòng riêng (Private Office - thường 55-65%), Khu chỗ ngồi chung (Hot/Dedicated Desk), Phòng họp và Khu tiện ích chung.' },
    @{ Field = 'Chi phí vận hành hàng tháng (OPEX)'; Detail = 'Tiền thuê mặt bằng, nhân sự lễ tân/cộng đồng, internet băng thông rộng, điện nước, trà cà phê, vệ sinh và phần mềm quản lý.' },
    @{ Field = 'Chính sách tòa nhà về đăng ký kinh doanh'; Detail = 'Chủ tòa nhà có cho phép xuất giấy tờ xác nhận địa chỉ để khách thuê đăng ký trụ sở/chi nhánh (Business Registration) hay không.' }
)
$Checklist = @(
    'Mô hình tài chính Coworking (Space Mix, CapEx, OPEX, Break-even Occupancy, Payback).',
    'Bảng giá và quyền lợi chi tiết các gói Membership (Virtual, Hot Desk, Dedicated, Private Office).',
    'Mẫu Hợp đồng dịch vụ thành viên (Membership Agreement) và Nội quy không gian chung.',
    'SOP vận hành hàng ngày (Onboarding, Quản lý thư tín, Đặt phòng họp, Thanh lý hợp đồng).'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Vận hành mô hình văn phòng chia sẻ (Coworking) và cho thuê chỗ ngồi'
            Category = 'Bất động sản, Xây dựng & Đấu thầu'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
