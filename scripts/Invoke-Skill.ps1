<#
.SYNOPSIS
PowerShell runner for standalone skill repository sls-key-account-management-qbr.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/sls-key-account-management-qbr'
)

$ErrorActionPreference = 'Stop'
$SkillId = '189'
$SkillSlug = 'sls-key-account-management-qbr'
$RepoUrl = 'https://github.com/vbc-official/sls-key-account-management-qbr.git'

$RequiredInputs = @(
    @{ Field = 'Danh sách khách hàng trọng điểm'; Detail = 'Top 10-20% khách hàng theo doanh thu hiện tại hoặc tiềm năng mở rộng (Potential ARR).' },
    @{ Field = 'Dữ liệu sử dụng & Giá trị đạt được'; Detail = 'Số liệu vận hành thực tế, tỷ lệ sử dụng tính năng, số lượng đơn hàng/ticket đã xử lý trong quý vừa qua.' },
    @{ Field = 'Sơ đồ tổ chức khách hàng'; Detail = 'Danh sách các phòng ban đang dùng, các lãnh đạo cấp cao và mức độ ủng hộ của từng người.' },
    @{ Field = 'Mục tiêu kinh doanh của khách hàng'; Detail = 'Kế hoạch mở rộng chi nhánh, ra mắt sản phẩm mới hoặc mục tiêu cắt giảm chi phí năm nay của khách.' }
)
$Checklist = @(
    'Mẫu Kế hoạch tài khoản chiến lược (Key Account Plan) gồm sơ đồ quan hệ và White Space Map.',
    'Bộ Slide chuẩn cho cuộc họp QBR/EBR (10-12 trang) tập trung vào ROI và Lộ trình tương lai.',
    'Mẫu Biên bản hành động chung (Mutual Action Plan) sau QBR.',
    'Lịch trình chăm sóc và kích hoạt gia hạn sớm (Renewal Playbook) 90 ngày trước hạn.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Quản trị khách hàng trọng điểm (KAM) và họp đánh giá quý (QBR)'
            Category = 'Bán hàng B2B/B2C, CRM & Chăm sóc Khách hàng'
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
