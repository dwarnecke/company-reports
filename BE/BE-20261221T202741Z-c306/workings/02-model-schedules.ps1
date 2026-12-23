$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

$annual = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-annual-schedules.csv')
$values = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-outcome-values.csv')
$stress = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
$resolution = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-restructuring.csv')
$format = [System.Globalization.CultureInfo]::InvariantCulture

function Show($value, $style = '0.0') {
    return ([double]$value).ToString($style,$format)
}

function Join-Cells($values, $style = '0') {
    return (($values | ForEach-Object { Show $_ $style }) -join '/')
}

$annualMarkdown = [System.Collections.Generic.List[string]]::new()
$tailMarkdown = [System.Collections.Generic.List[string]]::new()
$tailMarkdown.Add('### Terminal and present-value bridge')
$tailMarkdown.Add('')
$tailMarkdown.Add('| ID | Terminal revenue/EBIT/NOPAT | Interest/tax/common NI | Capex/D&A/WC/other | Net investment/borrowing/owner CF | Undiscounted terminal | Explicit PV/terminal PV | Equity PV |')
$tailMarkdown.Add('|---|---:|---:|---:|---:|---:|---:|---:|')
$tailMarkdown.Add('')
$persistence = [System.Collections.Generic.List[string]]::new()
$persistence.Add('| ID | Last period | Growth | Margin | R&D/sales | Capex/sales | D&A/sales | NWC/sales | Return R | NOPAT reinvested |')
$persistence.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
$sizes = [System.Collections.Generic.List[string]]::new()
$sizes.Add('| ID | Research 5/10 | Forecast 5/10 | Variance 5/10 | Data-center nameplate MW at 10 | Opening-to-peak/trough EBIT margin |')
$sizes.Add('|---|---:|---:|---:|---:|---:|')

foreach ($case in $cases) {
    $lines = @($annual | Where-Object ID -eq $case.ID)
    $value = $values | Where-Object ID -eq $case.ID
    $fromTr = $lines[$case.Trough-1]
    $priorPeak = ($lines[0..($case.Trough-2)] | ForEach-Object { [double]$_.EBITMargin } | Measure-Object -Maximum).Maximum
    if ($priorPeak - [double]$fromTr.EBITMargin -lt .11599999) { throw "Missing trough depth for $($case.ID)" }
    if ($lines.Count -ne [int]$value.LastPeriod) { throw 'Wrong number of periods in schedule.' }

    $annualMarkdown.Add("### $($case.ID) $($case.Name)")
    $annualMarkdown.Add('')
    $annualMarkdown.Add('| P | MW @ $/kW | Product/install/service/power | Revenue | EBIT % | EBIT/interest/tax/NCI/common NI | Capex/D&A/ΔWC/other | Net borrowing/owner CF/PV | NWC/PPE/JV/debt | Assets/liabilities/common+NCI |')
    $annualMarkdown.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($line in $lines) {
        $check = [double]$line.OperatingAssets - [double]$line.TotalLiabilities - [double]$line.CommonEquity - [double]$line.NCIEquity
        if ([Math]::Abs($check) -gt .000001) { throw 'Annual schedule imbalance.' }
        $ownerCF = [double]$line.CommonNI-[double]$line.NetInvestment+[double]$line.NetBorrowing
        if ([Math]::Abs($ownerCF-[double]$line.OwnerCF) -gt .000001) { throw 'Owner cash reconciliation failed.' }
        $market = (Show $line.MW '0') + ' @ ' + (Show $line.Price '0')
        $segment = Join-Cells @($line.Product,$line.Installation,$line.Service,$line.Electricity)
        $earnings = Join-Cells @($line.EBIT,$line.Interest,$line.CashTax,$line.MinorityIncome,$line.CommonNI)
        $investment = Join-Cells @($line.Capex,$line.DA,$line.WcInvestment,$line.OtherInvestment)
        $cashFlow = Join-Cells @($line.NetBorrowing,$line.OwnerCF,$line.PresentValue)
        $capital = Join-Cells @($line.NWC,$line.PPandE,$line.JV,$line.ClosingDebt)
        $balance = Join-Cells @($line.OperatingAssets,$line.TotalLiabilities,([double]$line.CommonEquity+[double]$line.NCIEquity))
        $annualMarkdown.Add(('| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} |' -f $line.Period,$market,$segment,(Show $line.Revenue '0'),(Show $line.EBITMargin '0.0%'),$earnings,$investment,$cashFlow,$capital,$balance))
    }
    $annualMarkdown.Add('')
    $terminalIncome = Join-Cells @($value.TerminalRevenue,$value.TerminalEBIT,$value.TerminalNOPAT)
    $terminalCharges = Join-Cells @($value.TerminalInterest,$value.TerminalTax,$value.TerminalNI)
    $terminalInvestment = Join-Cells @($value.TerminalCapex,$value.TerminalDA,$value.TerminalWCInvestment,$value.TerminalOtherInvestment)
    $terminalCash = Join-Cells @($value.TerminalNetInvestment,$value.TerminalBorrowing,$value.TerminalCF)
    $pvParts = Join-Cells @($value.ExplicitPV,$value.TerminalPV)
    $tailMarkdown.Insert($tailMarkdown.Count-1,('| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} |' -f $case.ID,$terminalIncome,$terminalCharges,$terminalInvestment,$terminalCash,(Show $value.TerminalValue '0'),$pvParts,(Show $value.Equity '0')))
    $persistence.Add(('| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9} |' -f $case.ID,$value.LastPeriod,(Show $value.LastGrowth '0.0%'),(Show $value.LastMargin '0.0%'),(Show $value.RDRatio '0.0%'),(Show $value.CapexRatio '0.0%'),(Show $value.DARatio '0.0%'),(Show $value.WCRatio '0.0%'),(Show $value.R '0.00%'),(Show $value.NOPATReinvested '0.00%')))
    $sizes.Add(('| {0} | {1} | {2} | {3} | {4} | {5} |' -f $case.ID,(Join-Cells @($value.Size5,$value.Size10)),(Join-Cells @($value.Revenue5,$value.Revenue10)),(Join-Cells @($value.SizeGap5,$value.SizeGap10) '0.0%'),(Show $lines[9].LiveDataMW '0'),(Join-Cells @($priorPeak,$fromTr.EBITMargin) '0.0%')))
}

$outcome = [System.Collections.Generic.List[string]]::new()
$outcome.Add('| ID | Name | Probability | Per-share value |')
$outcome.Add('|---|---|---:|---:|')
$stressMarkdown = [System.Collections.Generic.List[string]]::new()
$stressMarkdown.Add('| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at peak |')
$stressMarkdown.Add('|---|---:|---:|---:|---:|')
foreach ($value in $values) {
    $sensitivity = $stress | Where-Object ID -eq $value.ID
    $outcome.Add(('| {0} | {1} | {2} | {3} |' -f $value.ID,$value.Name,(Show $value.Probability '0.00'),(Show $value.Value '0.00')))
    $stressMarkdown.Add(('| {0} | {1} | {2} | {3} | {4} |' -f $value.ID,(Show $sensitivity.LowerRate '0.00'),(Show $sensitivity.HigherRate '0.00'),(Show $sensitivity.NoBorrow '0.00'),(Show $sensitivity.Peak '0.00')))
}
$weighted = ($values | ForEach-Object { [double]$_.Probability*[double]$_.Value } | Measure-Object -Sum).Sum
$outcome.Add(('| | **Probability-weighted** | **1.00** | **{0}** |' -f (Show $weighted '0.00')))

$annualMarkdown | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-annual-schedules.md')
@($sizes.ToArray()) + @('') + @($tailMarkdown.ToArray()) + @($persistence.ToArray()) + @('') + @($stressMarkdown.ToArray()) + @('') + @($outcome.ToArray()) | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-summary-tables.md')
'{0} annual rows checked. Creditor recovery before floor: {1}m.' -f $annual.Count,(Show $resolution.Unfloored '0.0')
$sizes
$tailMarkdown
$persistence
$stressMarkdown
$outcome
