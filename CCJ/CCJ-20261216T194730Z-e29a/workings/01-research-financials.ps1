$ErrorActionPreference = 'Stop'
$usdPerEur = [decimal]1.0704
$cadPerEur = [decimal]1.5461
# CAD thousands. 2025 / 2024 / 2023 / 9M 2026 / 9M 2025.
# Filed values from 2025 and 2024 annual statements and 2026 Q3 interim statements.
$financials = [ordered]@{
    'Revenue' = @(3481933,3135772,2587758,2278201,2281003)
    'Operating income' = @(618142,510114,282861,314937,444801)
    'Net income' = @(589542,171842,360816,198670,390479)
    'D&A' = @(293094,280702,220324,203436,206182)
    'Cash PP&E capex' = @(333025,211635,153631,321505,223891)
    'Working-capital investment' = @(-237035,11566,26568,274500,-46137)
    'Equity-settled SBC expense' = @(15268,11656,8152,13761,11099)
    'Cash-settled SBC expense' = @(71361,37201,59225,53248,51550)
    'SBC noncash addback' = @(9656,6775,3692,8779,6897)
    'Cash acquisitions' = @(0,0,3028977,113197,0)
    'Expensed exploration' = @(27630,19419,17551,27953,21927)
    'Expensed R&D' = @(38467,36540,21036,36472,23556)
    'Cash reclamation' = @(27583,34746,38982,19741,20943)
    'Reported operating cash flow' = @(1408432,905288,688136,112044,731107)
    'Distributions from equity investees' = @(446749,185447,113642,246059,206717)
    'Finance costs' = @(115175,147171,115869,88857,85133)
    'Interest on long-term debt' = @(55061,91921,50690,37678,41281)
    'Interest paid' = @(52642,88818,40798,29667,31162)
}
# CAD thousands: 2025 revenue / 2024 revenue / 2025 EBIT from note 27 rows.
$segments = [ordered]@{
    Uranium = @(2873950,2676620,(803108-27630+22221-2292))
    'Fuel services' = @(562421,459152,(173808+6112-825))
    Westinghouse = @(3457633,2892467,(800333-416007))
    'Westinghouse elimination' = @(-3457633,-2892467,-(800333-416007))
    Other = @(45562,0,(-6643-311250-38467))
}
if (([decimal]100 / 4) -ne 25 -or ([decimal]100 + 30 - 20) -ne 110) {
    throw 'Known calculation failed'
}
$rate = $usdPerEur / $cadPerEur
function Convert-CadThousandsToUsdMillions([decimal]$amount) {
    ($amount * $rate / 1000).ToString('F2', [cultureinfo]::InvariantCulture)
}
$financialTable = @(
    '| Line | TTM Sep 2026 | FY2025 | FY2024 | FY2023 |'
    '|---|---:|---:|---:|---:|'
    foreach ($entry in $financials.GetEnumerator()) {
        $v = $entry.Value
        $ttm = [decimal]$v[0] + $v[3] - $v[4]
        $results = @($ttm, $v[0], $v[1], $v[2]) | ForEach-Object { Convert-CadThousandsToUsdMillions $_ }
        '| {0} | {1} |' -f $entry.Key, ($results -join ' | ')
    }
)
$segmentTable = @(
    '| Segment | FY2025 revenue | FY2024 revenue | FY2025 operating income |'
    '|---|---:|---:|---:|'
    foreach ($entry in $segments.GetEnumerator()) {
        $results = $entry.Value | ForEach-Object { Convert-CadThousandsToUsdMillions $_ }
        '| {0} | {1} |' -f $entry.Key, ($results -join ' | ')
    }
)
Write-Output "USD per CAD: $rate"
$financialTable | Set-Content -Encoding utf8 (Join-Path $PSScriptRoot '01-research-financials.md')
$segmentTable | Set-Content -Encoding utf8 (Join-Path $PSScriptRoot '01-research-segments.md')
Write-Output $financialTable
Write-Output $segmentTable


