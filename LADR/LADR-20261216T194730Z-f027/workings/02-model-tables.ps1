param([switch]$Display)
$ErrorActionPreference = 'Stop'
$schedule = Get-Content (Join-Path $PSScriptRoot '02-model-schedules.json') -Raw | ConvertFrom-Json
$values = Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
$ranges = Import-Csv (Join-Path $PSScriptRoot '02-model-ranges.csv')

function Number($value) { ([decimal]$value).ToString('0.0', [cultureinfo]::InvariantCulture) }
function Share($value) { ([decimal]$value).ToString('0.000', [cultureinfo]::InvariantCulture) }
function Percent($value) { ([decimal]$value).ToString('0.0%', [cultureinfo]::InvariantCulture) }
function Row($cells) { '| ' + ($cells -join ' | ') + ' |' }
function Header($cells) {
    Row $cells
    Row ($cells | ForEach-Object { '---' })
}

$tables = foreach ($id in @('A', 'B', 'C')) {
    $outcome = $schedule.$id
    $name = ($values | Where-Object ID -eq $id).Name
    "## $id - $name"
    ''
    Header @('P', 'Held fundings', 'Sold', 'Loan interest and fees', 'Sales gain', 'Securities and cash yield', 'Property revenue', 'Total revenue', 'Growth')
    foreach ($year in $outcome.Rows) {
        $growth = if ($year.Period -eq 1) { '-' } else { Percent $year.Growth }
        Row @($year.Period, (Number $year.Funded), (Number $year.SentForSale), (Number ($year.LoanInterest + $year.LoanFees)), (Number $year.ConduitGain), (Number ($year.SecuritiesInterest + $year.CashInterest)), (Number $year.PropertyRevenue), (Number $year.Revenue), $growth)
    }
    ''
    Header @('P','Losses','Property cost','Cash overhead and direct costs','SBC','Asset interest','Corporate interest','D&A','Operating income','Margin','JV less tax','Common income')
    foreach ($year in $outcome.Rows) {
        Row @($year.Period, (Number $year.CreditLoss), (Number $year.PropertyCost), (Number ($year.CashOverhead + $year.Servicing + $year.ConduitCost)), (Number $year.SBC), (Number $year.AssetInterest), (Number $year.CorporateInterest), (Number $year.DA), (Number $year.OperatingIncome), (Percent $year.Margin), (Number ($year.JVIncome - $year.Tax)), (Number $year.CommonIncome))
    }
    ''
    Header @('P','Capex','WC investment','Other investment','Net investment','Net borrowing','Owner cash','Present value')
    foreach ($year in $outcome.Rows) {
        Row @($year.Period, (Number $year.Capex), (Number $year.WcInvestment), (Number $year.OtherInvestment), (Number $year.NetInvestment), (Number $year.NetBorrowing), (Number $year.OwnerCash), (Number $year.PV))
    }
    ''
    Header @('P','Loans and warehouse','Securities','Property','Other assets','Total assets','Attached debt','Other liabilities','Corporate debt','Common equity')
    foreach ($year in $outcome.Rows) {
        Row @($year.Period, (Number ($year.Loan + $year.Warehouse)), (Number $year.Securities), (Number $year.Property), (Number ($year.JV + $year.Cash + $year.Restricted + $year.OtherAssets)), (Number $year.Assets), (Number $year.AttachedDebt), (Number $year.OtherLiabilities), (Number $year.CorporateDebt), (Number $year.Common))
    }
    ''
}
$tables += '## Terminal bridge and equity valuation'
$tables += ''
$tables += Header @('ID','P11 common income','P11 NOPAT','P11 net investment','P11 net borrowing','P11 owner cash','Terminal value','PV of terminal','PV of P1-10','Unfloored $/share','Floored $/share')
foreach ($id in @('A', 'B', 'C')) {
    $o = $schedule.$id
    $tables += Row @($id, (Number $o.TerminalNetIncome), (Number $o.TerminalNopat), (Number $o.TerminalInvestment), (Number $o.TerminalBorrowing), (Number $o.TerminalCash), (Number $o.TerminalValue), (Number $o.TerminalPV), (Number $o.InterimPV), (Share $o.Raw), (Share $o.Value))
}
$tables += ''
$tables += '## Creditor restructuring'
$tables += ''
$tables += Header @('P','Loans','Securities','Property','JV','Other','Cash','Gross','Claims','Expenses','Equity residue','Unfloored $/share','Floored $/share')
$d = $schedule.Recovery
if ($null -eq $d) { $d = $schedule.D }
$tables += Row @($d.RecoveryPeriod, (Number $d.Loan), (Number $d.Securities), (Number $d.Property), (Number $d.JV), (Number $d.Other), (Number $d.FreeCash), (Number $d.Gross), (Number $d.Claims), (Number $d.Costs), (Number $d.NetRecovery), (Share $d.Raw), (Share $d.Value))
$tables | Set-Content -Path (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding UTF8

$summary = @('# Sensitivities and outcomes', '')
$summary += Header @('ID','Base minus 100 bp','Base plus 100 bp','Without new borrowing','Ratios held at pre-fade year')
foreach ($case in $values) {
    $summary += Row @($case.ID,(Share $case.Minus100),(Share $case.Plus100),(Share $case.WithoutNewDebt),(Share $case.HoldPrefade))
}
$summary += ''
$summary += Header @('ID','Name','Probability','Per-share value')
[decimal]$weighted = 0
[decimal]$probability = 0
foreach ($case in $values) {
    $summary += Row @($case.ID, $case.Name, (Percent $case.Probability), (Share $case.Value))
    $weighted += [decimal]$case.Probability * [decimal]$case.Value
    $probability += [decimal]$case.Probability
}
$summary += Row @('-', 'Probability-weighted', (Percent $probability), (Share $weighted))
$summary += ''
$summary += Header @('Input','Base','Low','High','Weighted at low','Weighted at high')
foreach ($input in $ranges) {
    $summary += Row @($input.Assumption, $input.Base, $input.Low, $input.High, (Share $input.LowValue), (Share $input.HighValue))
}
$summary | Set-Content -Path (Join-Path $PSScriptRoot '02-model-results.md') -Encoding UTF8
if ($Display) { $tables; ''; $summary }
