[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$caseNames = [ordered]@{
    A = 'Installed Base'; B = 'Platform Adoption'; C = 'Modular Migration'
    D = 'Issuer Insourcing'; E = 'Service Failure'; F = 'Creditor Restructuring'
}
$researchSales = @{
    A = @(16800,20850); B = @(18600,25000); C = @(15150,17600)
    D = @(15700,19150); E = @(12600,15700)
}
$annualPath = Join-Path $PSScriptRoot '02-model-schedules.md'
$reviewPath = Join-Path $PSScriptRoot '02-model-valuation-tables.md'
$values = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-Final-values.csv')
$initial = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-Initial-values.csv')
$ranges = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-Final-ranges.csv')
$initialRanges = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-Initial-ranges.csv')
$schedules = @{}

function Whole ($value) { '{0:0}' -f [decimal]$value }
function Price ($value) { '{0:0.00}' -f [decimal]$value }
function Pct ($value) { '{0:0.00}%' -f (100*[decimal]$value) }

$annual = foreach ($id in @('A','B','C','D','E')) {
    $schedule = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-Final-$id.csv")
    $schedules[$id]=$schedule
    "### $id $($caseNames[$id])"
    ''
    '| P | Legacy / issuer / capital / other | Sales | Growth | EBITDA | EBIT / margin | Interest | Cash tax | Net to common | D&A | Capex | Change in WC | Other reinv. | Net borrowing | FCFE | PV |'
    '|---:|---|---:|---:|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $schedule) {
        if ([math]::Abs([decimal]$row.Balance) -gt 0.000001d) { throw "Operating balance error $id P$($row.Period)" }
        $owner=[decimal]$row.NetIncome+[decimal]$row.DA-[decimal]$row.Capex-[decimal]$row.WCInvestment-[decimal]$row.OtherInvestment+[decimal]$row.NetBorrow
        if ([math]::Abs($owner-[decimal]$row.Owner) -gt 0.000001d) { throw "Cash bridge error $id P$($row.Period)" }
        $line = @($row.Period,"$(Whole $row.Legacy) / $(Whole $row.Issuer) / $(Whole $row.Capital) / $(Whole $row.Corporate)",
                  (Whole $row.Revenue),(Pct $row.Growth),(Whole $row.AdjEBITDA),"$(Whole $row.EBIT) / $(Pct $row.Margin)",
                  (Whole $row.Interest),(Whole $row.CashTax),(Whole $row.NetIncome),(Whole $row.DA),(Whole $row.Capex),
                  (Whole $row.WCInvestment),(Whole $row.OtherInvestment),(Whole $row.NetBorrow),(Whole $row.Owner),(Whole $row.PV))
        '| ' + ($line -join ' | ') + ' |'
    }
    ''
    '| P | WC / contract assets | PP&E / software | Acquired intangibles / goodwill | Net IC | Debt / operating equity |'
    '|---:|---|---|---|---:|---|'
    foreach ($row in $schedule) {
        "| $($row.Period) | $(Whole $row.WC) / $(Whole $row.ContractAssets) | $(Whole $row.PPENet) / $(Whole $row.SoftwareNet) | $(Whole $row.AcquiredNet) / $(Whole $row.Goodwill) | $(Whole $row.InvestedCapital) | $(Whole $row.Debt) / $(Whole $row.OpEquity) |"
    }
    ''
}
$annual | Set-Content -LiteralPath $annualPath -Encoding UTF8

$review = @(
    '## Terminal and values'
    ''
    '| ID | Sales | EBIT | Interest | NOPAT | Net to common | Net invest | New debt | FCFE | R / share reinvested | PV explicit | PV TV | Finite tax PV | Value |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---|---:|---:|---:|---:|'
    foreach ($val in $values | Select-Object -First 5) {
        $line = @($val.ID,(Whole $val.TermSales),(Whole $val.TermEbit),(Whole $val.TermInterest),(Whole $val.TermNOPAT),
                  (Whole $val.TermNI),(Whole $val.TermInvest),(Whole $val.TermBorrow),(Whole $val.TermFCFE),
                  "$(Pct $val.R) / $(Pct $val.Reinvest)",(Whole $val.ExpPV),(Whole $val.TVPV),(Whole $val.FiniteTaxPV),(Price $val.Base))
        '| ' + ($line -join ' | ') + ' |'
    }
    ''
    '| ID | -100 bp | +100 bp | No new borrowing | Held at P6 | Initial | Final | Raw |'
    '|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($val in $values) {
        $before = $initial | Where-Object ID -eq $val.ID
        $line = @($val.ID,(Price $val.LowRate),(Price $val.HighRate),(Price $val.NoLoan),(Price $val.PreFade),(Price $before.Base),(Price $val.Base),(Price $val.Raw))
        '| ' + ($line -join ' | ') + ' |'
    }
    ''
    '| Key | Initial low-end / high-end value | Final low-end / high-end value | Initial swing |'
    '|---|---|---|---:|'
    foreach ($range in $initialRanges) {
        $finalRange = $ranges | Where-Object Key -eq $range.Key
        "| $($range.Key) | $(Price $range.ValueLow) / $(Price $range.ValueHigh) | $(Price $finalRange.ValueLow) / $(Price $finalRange.ValueHigh) | $(Price $range.Swing) |"
    }
    ''
    '| ID | P1-P10 operating margin | P10 capex / D&A / WC | P10 net invest | P10 capital / issuer / legacy |'
    '|---|---|---|---:|---|'
    foreach ($id in @('A','B','C','D','E')) {
        $schedule = $schedules[$id]
        $last = $schedule[-1]
        $ratios = @($last.Capex,$last.DA,$last.WC) | ForEach-Object { Pct ([decimal]$_/[decimal]$last.Revenue) }
        "| $id | $(($schedule | ForEach-Object { Pct $_.Margin }) -join ' ') | $($ratios -join ' / ') | $(Whole $last.NetInvestment) | $(Whole $last.Capital) / $(Whole $last.Issuer) / $(Whole $last.Legacy) |"
    }
    ''
    '| ID | P5 sales / research | P10 sales / research | Revenue difference P5 / P10 | P10 banking and issuing share |'
    '|---|---|---|---|---:|'
    foreach ($id in @('A','B','C','D','E')) {
        $p5=[decimal]$schedules[$id][4].Revenue
        $last=$schedules[$id][9]
        $p10=[decimal]$last.Revenue
        $reference=$researchSales[$id]
        $share=([decimal]$last.Legacy+[decimal]$last.Issuer)/177630
        "| $id | $(Whole $p5) / $($reference[0]) | $(Whole $p10) / $($reference[1]) | $(Pct ($p5/$reference[0]-1)) / $(Pct ($p10/$reference[1]-1)) | $(Pct $share) |"
    }
    ''
    $weighted = [decimal]0
    $weightedBefore = [decimal]0
    foreach ($val in $values) { $weighted += [decimal]$val.Base*[decimal]$val.Prob }
    foreach ($val in $initial) { $weightedBefore += [decimal]$val.Base*[decimal]$val.Prob }
    "Initial weighted $(Price $weightedBefore). Final weighted $(Price $weighted)."
)
$review | Set-Content -LiteralPath $reviewPath -Encoding UTF8
$review
