[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
$shareCount = 572.584966d
# MarketScreener projected income statement, live display viewed 2026-12-16.
$outside = @{ Q426Sales=5663d; Q426Ni=262d; FY27Sales=23773d; FY27Ni=1494d
    Q427Sales=5603d; Q427Ni=182d; FY28Sales=22959d; FY28Ni=614.5d
    FY27Debt=5786d; FY28Debt=4540d }
$annual = Import-Csv (Join-Path $PSScriptRoot '03-refute-annual.csv')
$values = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$stub = 15d/92d
$fy28Weight = 351d/366d

function ShowMoney([decimal]$amount) { $amount.ToString('0.00',[cultureinfo]::InvariantCulture) }
function OutputRow($p,$label,$sales,$income,$shares) {
    [pscustomobject]@{Period=$p; Series=$label; Revenue=(ShowMoney $sales)
        NetIncome=(ShowMoney $income); Eps=(ShowMoney ($income/$shares))}
}
$rows = @()
$gaps = @()
foreach ($period in @(1,2)) {
    $current = @($annual | Where-Object P -eq $period)
    $baseCase = $current | Where-Object ID -eq 'A'
    $weightedSales = 0d
    $weightedIncome = 0d
    foreach ($case in $values) {
        $line = $current | Where-Object ID -eq $case.ID
        if ($case.ID -eq 'F') { $line = $baseCase }
        $weightedSales += [decimal]$line.Sales*[decimal]$case.Probability
        $weightedIncome += [decimal]$line.NI*[decimal]$case.Probability
    }
    if ($period -eq 1) {
        $consensusSales = $outside.FY27Sales+$stub*($outside.Q426Sales-$outside.Q427Sales)
        $consensusIncome = $outside.FY27Ni+$stub*($outside.Q426Ni-$outside.Q427Ni)
    } else {
        $consensusSales = $outside.FY28Sales*$fy28Weight+$outside.Q427Sales*$stub
        $consensusIncome = $outside.FY28Ni*$fy28Weight+$outside.Q427Ni*$stub
    }
    $aSales = [decimal]$baseCase.Sales
    $aIncome = [decimal]$baseCase.NI
    $gap = [math]::Round($consensusIncome,2)-[math]::Round($aIncome,2)
    $scale = [math]::Round(($consensusSales-$aSales)*($aIncome/$aSales),2)
    $rows += OutputRow $period 'MarketScreener rebased' $consensusSales $consensusIncome $shareCount
    $rows += OutputRow $period 'Corrected probability-weighted' $weightedSales $weightedIncome $shareCount
    $rows += OutputRow $period 'Corrected A' $aSales $aIncome $shareCount
    $gaps += [pscustomobject]@{Period=$period; NetIncomeGap=(ShowMoney $gap); Scale=(ShowMoney $scale)
        BasisAndMargin=(ShowMoney ($gap-$scale))}
}
$rows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$gaps | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-gaps.csv')
$rows | Format-Table -AutoSize
$gaps | Format-Table -AutoSize

# Create display schedules from the independent calculation, with all amounts
# rounded only after valuation. All cases whose cash-flow schedules changed.
function Whole([decimal]$amount) { $amount.ToString('0',[cultureinfo]::InvariantCulture) }
$lines = @('# Corrected schedules','')
foreach ($case in $values) {
    if ($case.ID -eq 'F') { continue }
    $lines += "## $($case.ID) $($case.Name)",''
    $lines += '| P | Sales | EBIT | Interest / tax | NI | D&A / capex | Delta WC / other | Borrow | Owner / PV | NWC | PP&E + intang. | Other net | Debt / equity |'
    $lines += '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($entry in ($annual | Where-Object ID -eq $case.ID)) {
        $parts = @($entry.P,(Whole $entry.Sales),(Whole $entry.Ebit),((Whole $entry.Interest)+' / '+(Whole $entry.Tax)),
            (Whole $entry.NI),((Whole $entry.Dda)+' / '+(Whole $entry.Capex)),((Whole $entry.DeltaWC)+' / '+(Whole $entry.Other)),
            (Whole $entry.Borrow),((Whole $entry.Owner)+' / '+(Whole $entry.PV)),(Whole $entry.Working),
            (Whole $entry.PPEIntangible),(Whole $entry.OtherNet),((Whole $entry.Debt)+' / '+(Whole $entry.Equity)))
        $lines += '| '+($parts -join ' | ')+' |'
    }
    $lines += ''
}
$lines | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-corrected-schedules.md')
