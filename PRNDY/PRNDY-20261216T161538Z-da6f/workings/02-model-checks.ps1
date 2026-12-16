[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Match the full precision DCF without using a floating point root.
$ShareCount = 1286.5745175d
$NetAssets = 1408.076412d
$Rate = 0.0946d
$DebtShare = 0.4605456444148386890338795207d
$ExpectedCycle = -0.08d
$Tolerance = 0.000001d
$Forecast = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-forecast.csv')
$Segments = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-segments.csv')
$Terminal = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-terminal.csv')

function AnnualRate([decimal]$First, [decimal]$Last, [int]$Years) {
    $low = 0.50d
    $high = 2d
    $ratio = $Last/$First
    foreach ($iteration in 1..80) {
        $mid = ($low+$high)/2d
        $factor = 1d
        foreach ($period in 1..$Years) { $factor *= $mid }
        if ($factor -lt $ratio) { $low = $mid } else { $high = $mid }
    }
    ($low+$high)/2d-1d
}

$checkOutput = foreach ($term in $Terminal) {
    $annual = @($Forecast | Where-Object ID -eq $term.ID)
    $discount = 1d
    $explicitPV = 0d
    foreach ($row in $annual) {
        $discount /= 1d+$Rate
        $netInvestment = [decimal]$row.Capex-[decimal]$row.DA+[decimal]$row.TradeInvestment+
            [decimal]$row.AgingInvestment+[decimal]$row.OtherReinvestment
        $ownerFlow = [decimal]$row.NI-$netInvestment+$DebtShare*$netInvestment
        $explicitPV += $ownerFlow*$discount
        $regionTotal = 0d
        $regionalCapex = 0d
        foreach ($region in ($Segments | Where-Object { $_.ID -eq $term.ID -and $_.Period -eq $row.Period })) {
            $regionTotal += [decimal]$region.Sales
            $regionalCapex += [decimal]$region.EconomicCapex
        }
        if ([Math]::Abs([decimal]$row.BalanceCheck) -gt $Tolerance -or
            [Math]::Abs($regionTotal-[decimal]$row.Revenue) -gt $Tolerance -or
            [Math]::Abs($regionalCapex-[decimal]$row.Capex) -gt $Tolerance -or
            [Math]::Abs([decimal]$row.OwnerCF-$ownerFlow) -gt $Tolerance) {
            throw "Roll-forward, regional reconciliation or cash flow error for $($row.ID) period $($row.Period)."
        }
    }
    $value = ($explicitPV+[decimal]$term.TerminalValue*$discount+$NetAssets)/$ShareCount
    $cycle = [decimal]$annual[7].Revenue/[decimal]$annual[6].Revenue-1d
    $size5 = [decimal]$term.Actual5/[decimal]$term.Target5-1d
    $size10 = [decimal]$term.Actual10/[decimal]$term.Target10-1d
    if ([Math]::Abs([decimal]$term.Value-$value) -gt $Tolerance -or
        [Math]::Abs($cycle-$ExpectedCycle) -gt $Tolerance -or
        [Math]::Abs($size5) -gt 0.25d -or [Math]::Abs($size10) -gt 0.25d) {
        throw "Value, cycle or research size reconciliation failed for $($term.ID)."
    }
    [pscustomobject]@{
        ID=$term.ID; P5VsResearch=$size5; P10VsResearch=$size10; P8Growth=$cycle
        AnnualP1To5=AnnualRate $annual[0].Revenue $annual[4].Revenue 4
        AnnualP5To10=AnnualRate $annual[4].Revenue $annual[9].Revenue 5
        AverageMarginP6To10=([decimal]$annual[5].Margin+[decimal]$annual[6].Margin+
            [decimal]$annual[7].Margin+[decimal]$annual[8].Margin+[decimal]$annual[9].Margin)/5d
        IndependentlyReconciledValue=$value
    }
}
$checkOutput | Format-List | Out-String | Tee-Object -FilePath (Join-Path $PSScriptRoot '02-model-checks.md')
