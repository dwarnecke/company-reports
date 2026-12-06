[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

# Reviewed valuations per ordinary share and the corresponding probabilities.
$outcomes = @(
    @{Name='Selective Renewal'; Probability=[decimal]0.45; Value=[decimal]31.38},
    @{Name='Integrated Awards'; Probability=[decimal]0.20; Value=[decimal]53.14},
    @{Name='Network Erosion'; Probability=[decimal]0.20; Value=[decimal]4.27},
    @{Name='JV Reset'; Probability=[decimal]0.10; Value=[decimal]19.61},
    @{Name='Creditor Restructuring'; Probability=[decimal]0.05; Value=[decimal]0.00}
)

# Adient FY2026 Form 10-K, Note 17, and the segment EBIT proxies in Research.
$consolidatedSales = [decimal]15168
$segments = @(
    @{Name='Americas'; Current=[decimal]7369; Prior=[decimal]6856; OperatingIncome=[decimal]274},
    @{Name='EMEA'; Current=[decimal]4742; Prior=[decimal]4773; OperatingIncome=[decimal]13},
    @{Name='Asia'; Current=[decimal]3148; Prior=[decimal]2983; OperatingIncome=[decimal]354}
)

$carryingDebt = [decimal]2352
$investedCapital = [decimal]4131
$corporateNoteCoupon = [decimal]7.50
$residualCashReturn = [decimal]2.00
$regularSessionClose = [decimal]15.04
$regularSessionDate = '2026-11-30'

# Final applicable sensitivities, stored in displayed column order.
$sensitivities = @(
    [decimal[]]@(35.58,28.06,27.17,35.08),
    [decimal[]]@(61.71,46.52,44.54,54.00),
    [decimal[]]@(4.54,4.03,2.87,0.00),
    [decimal[]]@(22.14,17.57,15.79,19.92),
    [decimal[]]@(0.00,0.00,0.00,0.00)
)

$check = [decimal]121 / ([decimal]1.10 * [decimal]1.10)
if ($check -ne 100 -or $check.GetType() -ne [decimal]) {
    throw 'Decimal arithmetic check failed.'
}

function Format-PerShare([decimal]$Value) {
    $digits = 0
    if ([math]::Abs($Value) -lt 5) { $digits = 2 }
    $rounded = [math]::Round($Value,$digits,[MidpointRounding]::AwayFromZero)
    return $rounded.ToString("F$digits",[System.Globalization.CultureInfo]::InvariantCulture)
}

$weightedValue = [decimal]0
$probabilities = [decimal]0
foreach ($outcome in $outcomes) {
    $weightedValue += $outcome.Probability*$outcome.Value
    $probabilities += $outcome.Probability
    "$($outcome.Name) value displayed=$(Format-PerShare $outcome.Value)"
}
if ($probabilities -ne 1 -or $weightedValue -ne [decimal]27.564) {
    throw 'The reviewed outcome table does not reconcile.'
}
"Weighted fair value $weightedValue, displayed $(Format-PerShare $weightedValue)"
foreach ($segment in $segments) {
    $revenueShare = $segment.Current/$consolidatedSales*100
    $growth = ($segment.Current/$segment.Prior-1)*100
    $margin = $segment.OperatingIncome/$segment.Current*100
    "$($segment.Name) revenue share=$revenueShare percent; growth=$growth percent; EBIT margin=$margin percent"
}
$debtShare = $carryingDebt/$investedCapital*100
$marketRate = [math]::Round(($corporateNoteCoupon+$residualCashReturn)*2,0,[MidpointRounding]::AwayFromZero)/2
"Debt share=$debtShare percent; market rate=$marketRate percent; close $regularSessionDate USD $regularSessionClose, displayed $(Format-PerShare $regularSessionClose)"
for ($i=0; $i -lt $outcomes.Count; $i++) {
    $display = $sensitivities[$i] | ForEach-Object { Format-PerShare $_ }
    "$($outcomes[$i].Name) sensitivities $($display -join ' | ')"
}
