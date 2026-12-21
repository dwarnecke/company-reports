$ErrorActionPreference = 'Stop'
$location = $PSScriptRoot

# BKV FY 2025 10-K/A, consolidated balance sheet, debt note and cash-flow statements.
# TTM EBIT and unrealized gains use the Q3 2026 roll-forward in 01-research-financials.ps1.
$cashReserve = [decimal]75
$financials = @(
    @('FY24', [decimal]861.365, [decimal]1552.520, [decimal]81.2, [decimal]-64.238, [decimal]-82.617),
    @('FY25', [decimal]1152.883, [decimal]2053.790, [decimal]248.427, [decimal]303.710, [decimal]117.974),
    @('TTM', [decimal]2037.751, [decimal]2395.644, [decimal]619.558, [decimal]378.234, [decimal]119.540)
)
$tax = [decimal]0.23
$priorCapital = [decimal]0
$historical = foreach ($row in $financials) {
    $capital = $row[1] + $row[2] - [math]::Max([decimal]0,$row[3]-$cashReserve)
    $den = if ($priorCapital -eq 0) { $capital } else { ($capital + $priorCapital) / 2 }
    $reported = $row[4] * (1-$tax) / $den
    $adjusted = ($row[4]-$row[5]) * (1-$tax) / $den
    '| {0} | {1:F1} | {2:F1} | {3:P2} | {4:P2} |' -f $row[0],$capital,$den,$reported,$adjusted
    $priorCapital = $capital
}

$schedule = [System.Collections.Generic.List[string]]::new()
$schedule.Add('# BKV operating and cash-flow schedules')
$schedule.Add('')
$schedule.Add('USD millions, nominal. U/P/CC are Upstream including midstream and marketing, Power, and CCUS revenue. EBIT margin includes realized hedges. Common NI is book / cash-tax normalized. BS is invested assets / debt / other financing claims / common equity.')
$schedule.Add('')
$schedule.Add('| Period | Book invested capital | ROIC denominator | Reported EBIT ROIC | EBIT less unrealized derivative marks ROIC |')
$schedule.Add('|---|---:|---:|---:|---:|')
foreach ($line in $historical) { $schedule.Add($line) }

foreach ($id in 'A','B','C','D','E') {
    $schedule.Add('')
    $schedule.Add("## $id")
    $schedule.Add('')
    $schedule.Add('| P | Sales U/P/CC | EBIT % | Interest / cash tax | Common NI book/cash | D&A / capex | WC / other | Debt / claims flow | Owner CF / PV | Closing BS |')
    $schedule.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    $rows = Import-Csv -LiteralPath (Join-Path $location "02-model-schedule-$id.csv")
    foreach ($item in $rows) {
        $up = [decimal]$item.GasSales + [decimal]$item.OilSales + [decimal]$item.NglSales + [decimal]$item.MidMkt
        $power = [decimal]$item.ExistingPower + [decimal]$item.NewPower
        $claims = [decimal]$item.Claim + [decimal]$item.Pref
        $cells = @(
            $item.Period,
            ('{0:F0}/{1:F0}/{2:F0}' -f $up,$power,[decimal]$item.CCUS),
            ('{0:P1}' -f [decimal]$item.Margin),
            ('{0:F0}/{1:F0}' -f [decimal]$item.Interest,[decimal]$item.CashTax),
            ('{0:F0}/{1:F0}' -f [decimal]$item.BookNI,[decimal]$item.CommonNI),
            ('{0:F0}/{1:F0}' -f [decimal]$item.DA,[decimal]$item.Capex),
            ('{0:F0}/{1:F0}' -f [decimal]$item.WC,[decimal]$item.Other),
            ('{0:F0}/{1:F0}' -f [decimal]$item.Borrow,[decimal]$item.ClaimFlow),
            ('{0:F0}/{1:F0}' -f [decimal]$item.OCF,[decimal]$item.PV),
            ('{0:F0}/{1:F0}/{2:F0}/{3:F0}' -f [decimal]$item.Assets,[decimal]$item.Debt,$claims,[decimal]$item.CommonBook)
        )
        if ([math]::Abs([decimal]$item.Balance) -gt [decimal]0.000001) { throw 'Schedule failed the balance check.' }
        $schedule.Add('| ' + ($cells -join ' | ') + ' |')
    }
}

$schedule | Set-Content -LiteralPath (Join-Path $location '02-model-schedules.md') -Encoding UTF8
$schedule
