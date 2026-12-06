$ErrorActionPreference = 'Stop'
$culture = [cultureinfo]::InvariantCulture
$days = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
$values = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
$sensitivities = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
$ranges = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-assumption-ranges.csv')

function Num($value) { ([decimal]$value).ToString('0.00', $culture) }
function Percent($value) { ([decimal]$value).ToString('0.0%', $culture) }

$lines = foreach ($case in $values) {
    '### ' + $case.ID
    if ($case.ID -eq 'F') {
        'Gross proceeds ' + (Num $case.SaleProceeds) + '; raw recovery ' + (Num $case.RawRecovery) +
            '; unfloored/share ' + (Num $case.Unfloored) + '; share ' + (Num $case.Value)
        continue
    }
    'PV of years ' + (Num $case.PVYears) + '; PV of terminal ' + (Num $case.PVTerminal) +
        '; terminal value ' + (Num $case.TerminalValue) + '; share ' + (Num $case.Value)
    'Terminal revenue ' + (Num $case.TerminalSales) + '; EBIT ' + (Num $case.TerminalEbit) +
        '; NI ' + (Num $case.TerminalNI) + '; NOPAT ' + (Num $case.TerminalNopat) +
        '; investment ' + (Num $case.TerminalInvestment) + '; borrowing ' + (Num $case.TerminalBorrowing) +
        '; owner CF ' + (Num $case.TerminalOCF) + '; R ' + (Percent $case.R) +
        '; reinvestment ' + (Percent $case.ReinvestShare)
    ''
    '| P | M/F/O revenue | Revenue | EBIT / Margin | Interest / Tax | NI | D&A / Capex | WC / other | Borrow | Owner CF / PV | A/L/E | Debt |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($item in $days | Where-Object ID -eq $case.ID) {
        $equity = [decimal]$item.CommonBook + [decimal]$item.MinorityBook
        '| {0} | {1}/{2}/{3} | {4} | {5}/{6} | {7}/{8} | {9} | {10}/{11} | {12}/{13} | {14} | {15}/{16} | {17}/{18}/{19} | {20} |' -f $item.Period,
            (Num $item.Merchant), (Num $item.Financial), (Num $item.Postage), (Num $item.Revenue),
            (Num $item.Ebit), (Percent $item.Margin), (Num $item.Interest), (Num $item.Taxes), (Num $item.NI),
            (Num $item.DA), (Num $item.Capex), (Num $item.WCInvestment), (Num $item.OtherReinvestment),
            (Num $item.Borrowing), (Num $item.OCF), (Num $item.PV), (Num $item.Assets),
            (Num $item.Liabilities), (Num $equity), (Num $item.Debt)
    }
    ''
}
$lines | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md')
$lines

'| ID | Rate -100 bp | Rate +100 bp | No new borrowing | Pre-fade ratios |'
'|---|---:|---:|---:|---:|'
foreach ($item in $sensitivities) {
    '| {0} | {1} | {2} | {3} | {4} |' -f $item.ID, (Num $item.LowRate), (Num $item.HighRate),
        (Num $item.NoBorrowing), (Num $item.Freeze)
}
foreach ($item in $ranges) {
    '{0} | {1} to {2} | {3} / {4}' -f $item.Assumption, $item.Lower, $item.Higher,
        (Num $item.WeightedLow), (Num $item.WeightedHigh)
}
