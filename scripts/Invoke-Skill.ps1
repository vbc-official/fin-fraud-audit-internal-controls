<#
.SYNOPSIS
PowerShell runner for standalone skill repository fin-fraud-audit-internal-controls.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/fin-fraud-audit-internal-controls'
)

$ErrorActionPreference = 'Stop'
$SkillId = '249'
$SkillSlug = 'fin-fraud-audit-internal-controls'
$RepoUrl = 'https://github.com/vbc-official/fin-fraud-audit-internal-controls.git'

$RequiredInputs = @(
    @{ Field = 'Sơ đồ quy trình cốt lõi'; Detail = 'Các quy trình nhạy cảm: Mua hàng - Thanh toán (P2P), Bán hàng - Thu tiền (O2C), Quản lý kho, Tính lương và Quỹ tiền.' },
    @{ Field = 'Danh sách phân quyền nhân sự'; Detail = 'Ai là người tạo mã NCC, duyệt giá, nhận hàng, giữ tiền, duyệt chuyển khoản và hạch toán sổ sách.' },
    @{ Field = 'Lịch sử sự cố / Dữ liệu bất thường'; Detail = 'Các khoản chi định kỳ tăng vọt, hao hụt kho lặp lại, nhà cung cấp mới thành lập có giá trị hợp đồng lớn.' },
    @{ Field = 'Chính sách & Quy chế hiện hành'; Detail = 'Quy chế tài chính, quy chế mua sắm, ma trận phê duyệt DOA và biên bản kiểm kê gần nhất.' }
)
$Checklist = @(
    'Bản đồ Rủi ro gian lận & Ma trận Phân tách nhiệm vụ (SoD Matrix) theo phòng ban.',
    'Bộ Quy trình chốt chặn kiểm soát cho 4 chu trình (P2P, O2C, Kho, Tiền & Lương).',
    'Danh sách 15 dấu hiệu cảnh báo đỏ (Fraud Red Flags) cần quét định kỳ hàng quý.',
    'Chính sách bảo mật thông tin và kênh tiếp nhận phản ánh sai phạm nội bộ.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Thiết lập kiểm soát nội bộ phòng chống gian lận tài chính kế toán'
            Category = 'Tài chính Doanh nghiệp, Dòng tiền & Gọi vốn'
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
