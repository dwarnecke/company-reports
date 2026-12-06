# Compare-stage diagnostics for Intuit.
# USD millions except shares, EPS, multiples, and per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required decimal check.
[decimal]$known = [decimal]1
$known *= [decimal]'1.10'
$known *= [decimal]'1.10'
if ($known -ne [decimal]'1.2100') { throw 'Decimal check failed.' }

# Valuation-date and rebase inputs.
[decimal]$shares = [decimal]'265.015'
[decimal]$fy27Weight = [decimal]249 / [decimal]365
[decimal]$fy28Weight = [decimal]116 / [decimal]365

# QDD Research consensus at 23 November 2026. EPS is normalized/non-GAAP.
[decimal[]]$consensusRevenue = @('23279','25301','27621')
[decimal[]]$consensusEps = @('23.52','26.74','29.86')
[decimal]$mailchimpAnnualRevenue = [decimal]'1261'
[decimal]$modelP1MailchimpRevenue = $mailchimpAnnualRevenue * ([decimal]2 / [decimal]12)

# Basis adjustments from normalized EPS toward the model's earnings basis.
# FY27 is Intuit's exact non-GAAP-to-GAAP EPS guidance adjustment.
# FY28 and FY29 use the latest scheduled acquired-intangible amortization after 24% tax.
[decimal[]]$basisEps = @([decimal]0,[decimal]0,[decimal]0)
$basisEps[0] = [decimal]'2.76'
$basisEps[1] = ([decimal]'621' * ([decimal]1 - [decimal]'0.24')) / $shares
$basisEps[2] = ([decimal]'601' * ([decimal]1 - [decimal]'0.24')) / $shares

# Refute-stage period 1 and 2 schedules. E has no going-concern schedule and
# contributes zero without rescaling the probabilities.
$periodData = [ordered]@{
    A = [ordered]@{ Probability=[decimal]'0.30'; Revenue=@([decimal]'23008.7',[decimal]'25398.3'); NetIncome=@([decimal]'5194.7',[decimal]'5949.3') }
    B = [ordered]@{ Probability=[decimal]'0.40'; Revenue=@([decimal]'22701.4',[decimal]'24067.4'); NetIncome=@([decimal]'5036.0',[decimal]'5444.7') }
    C = [ordered]@{ Probability=[decimal]'0.25'; Revenue=@([decimal]'22324.3',[decimal]'22028.8'); NetIncome=@([decimal]'4354.8',[decimal]'3960.9') }
    D = [ordered]@{ Probability=[decimal]'0.04'; Revenue=@([decimal]'19210.2',[decimal]'15775.0'); NetIncome=@([decimal]'1165.9',[decimal]'305.4') }
    E = [ordered]@{ Probability=[decimal]'0.01'; Revenue=@([decimal]0,[decimal]0); NetIncome=@([decimal]0,[decimal]0) }
}

function Get-Rebased([decimal[]]$values, [int]$startIndex) {
    return $values[$startIndex] * $fy27Weight + $values[$startIndex + 1] * $fy28Weight
}

[decimal[]]$rebasedConsensusRevenue = @([decimal]0,[decimal]0)
[decimal[]]$rebasedConsensusEps = @([decimal]0,[decimal]0)
[decimal[]]$rebasedConsensusNetIncome = @([decimal]0,[decimal]0)
[decimal[]]$rebasedBasisEps = @([decimal]0,[decimal]0)
[decimal[]]$illustrativeSaleAlignedRevenue = @([decimal]0,[decimal]0)
for ($i=0; $i -lt 2; $i++) {
    $rebasedConsensusRevenue[$i] = Get-Rebased $consensusRevenue $i
    $rebasedConsensusEps[$i] = Get-Rebased $consensusEps $i
    $rebasedConsensusNetIncome[$i] = $rebasedConsensusEps[$i] * $shares
    $rebasedBasisEps[$i] = Get-Rebased $basisEps $i
    [decimal[]]$saleAlignedFiscalPair = @([decimal]0,[decimal]0)
    $saleAlignedFiscalPair[0] = $consensusRevenue[$i] - $mailchimpAnnualRevenue
    $saleAlignedFiscalPair[1] = $consensusRevenue[$i+1] - $mailchimpAnnualRevenue
    $illustrativeSaleAlignedRevenue[$i] = Get-Rebased $saleAlignedFiscalPair 0
}
$illustrativeSaleAlignedRevenue[0] += $modelP1MailchimpRevenue

[decimal[]]$weightedRevenue = @([decimal]0,[decimal]0)
[decimal[]]$weightedNetIncome = @([decimal]0,[decimal]0)
foreach ($case in $periodData.Values) {
    for ($i=0; $i -lt 2; $i++) {
        $weightedRevenue[$i] += $case.Probability * $case.Revenue[$i]
        $weightedNetIncome[$i] += $case.Probability * $case.NetIncome[$i]
    }
}

$gaps = @()
for ($i=0; $i -lt 2; $i++) {
    [decimal]$netIncomeGap = $rebasedConsensusNetIncome[$i] - $periodData.B.NetIncome[$i]
    [decimal]$basis = $rebasedBasisEps[$i] * $shares
    [decimal]$bMargin = $periodData.B.NetIncome[$i] / $periodData.B.Revenue[$i]
    [decimal]$scale = ($rebasedConsensusRevenue[$i] - $periodData.B.Revenue[$i]) * $bMargin
    [decimal]$margin = $netIncomeGap - $basis - $scale
    [decimal]$gapCheck = ($basis + $scale + $margin) - $netIncomeGap
    if ($gapCheck -lt [decimal]0) { $gapCheck = -$gapCheck }
    if ($gapCheck -gt [decimal]'0.000001') { throw 'Gap bridge failed.' }
    $gaps += [pscustomobject]@{Period=$i+1;Gap=$netIncomeGap;Basis=$basis;Scale=$scale;Margin=$margin;BMargin=$bMargin}
}

# Reuse the independently rebuilt and corrected refute-stage DCF engine.
. .\04-refute-independent.ps1 | Out-Null

function Get-WeightedDcf([decimal]$rate,[decimal]$growth) {
    [decimal]$savedGrowth = $script:g
    $script:g = $growth
    [decimal]$value = [decimal]0
    foreach ($key in $cases.Keys) {
        $value += $cases[$key].Probability * (Invoke-IndependentValuation $cases[$key] $rate -ConvergeTerminalReinvestment $true).PerShare
    }
    $script:g = $savedGrowth
    return $value
}

[decimal]$baseWeightedValue = Get-WeightedDcf ([decimal]'0.0933') ([decimal]'0.0350')
[decimal]$nambaseRateValue = Get-WeightedDcf ([decimal]'0.0880') ([decimal]'0.0350')
[decimal]$nambaseRateAndGrowthValue = Get-WeightedDcf ([decimal]'0.0880') ([decimal]'0.0250')
[decimal]$chartmillRateValue = Get-WeightedDcf ([decimal]'0.1070') ([decimal]'0.0350')

# Evercore's 15x CY2028 GAAP EPS target method. The model's period 2 ending
# 24 November 2028 is the closest available annual EPS proxy, not exact CY2028.
[decimal]$weightedModelP2Eps = $weightedNetIncome[1] / $shares
[decimal]$evercoreMultiple = [decimal]'15.0'
[decimal]$modelAtEvercoreMultiple = $weightedModelP2Eps * $evercoreMultiple
[decimal]$evercoreTarget = [decimal]'335.0'
[decimal]$evercoreImpliedEps = $evercoreTarget / $evercoreMultiple

Write-Output ('Known decimal check: {0:N4}' -f $known)
Write-Output ''
Write-Output 'CONSENSUS REBASE'
for ($i=0; $i -lt 2; $i++) {
    Write-Output ('P{0}: consensus revenue {1:N1}; normalized NI {2:N1}; normalized EPS {3:N2}; weighted model revenue {4:N1}; weighted model NI {5:N1}; weighted model EPS {6:N2}; B revenue {7:N1}; B NI {8:N1}; B EPS {9:N2}' -f ($i+1),$rebasedConsensusRevenue[$i],$rebasedConsensusNetIncome[$i],$rebasedConsensusEps[$i],$weightedRevenue[$i],$weightedNetIncome[$i],($weightedNetIncome[$i]/$shares),$periodData.B.Revenue[$i],$periodData.B.NetIncome[$i],($periodData.B.NetIncome[$i]/$shares))
}
Write-Output ''
Write-Output 'NET-INCOME GAP VERSUS B (CONSENSUS MINUS B)'
foreach ($row in $gaps) {
    Write-Output ('P{0}: gap {1:N1} = basis {2:N1} + scale {3:N1} + margin {4:N1}; B net margin {5:P2}' -f $row.Period,$row.Gap,$row.Basis,$row.Scale,$row.Margin,$row.BMargin)
}
Write-Output ('Illustrative sale-aligned revenue only: P1 {0:N1}; P2 {1:N1}; P1/P2 scale at B margins {2:N1}/{3:N1}' -f $illustrativeSaleAlignedRevenue[0],$illustrativeSaleAlignedRevenue[1],(($illustrativeSaleAlignedRevenue[0]-$periodData.B.Revenue[0])*($periodData.B.NetIncome[0]/$periodData.B.Revenue[0])),(($illustrativeSaleAlignedRevenue[1]-$periodData.B.Revenue[1])*($periodData.B.NetIncome[1]/$periodData.B.Revenue[1])))
Write-Output ''
Write-Output 'OUTSIDE-METHOD BRIDGES'
Write-Output ('Base corrected weighted DCF: {0:N2}' -f $baseWeightedValue)
Write-Output ('Nambase: r 9.33% -> 8.80% gives {0:N2} (effect {1:N2}); then g 3.50% -> 2.50% gives {2:N2} (incremental effect {3:N2})' -f $nambaseRateValue,($nambaseRateValue-$baseWeightedValue),$nambaseRateAndGrowthValue,($nambaseRateAndGrowthValue-$nambaseRateValue))
Write-Output ('ChartMill: r 9.33% -> 10.70% gives {0:N2} (effect {1:N2})' -f $chartmillRateValue,($chartmillRateValue-$baseWeightedValue))
Write-Output ('Evercore: weighted model P2 EPS proxy {0:N2}; at 15x value {1:N2} (effect {2:N2}); Evercore target implies EPS {3:N2}; substituting it gives 335.00 (incremental effect {4:N2})' -f $weightedModelP2Eps,$modelAtEvercoreMultiple,($modelAtEvercoreMultiple-$baseWeightedValue),$evercoreImpliedEps,($evercoreTarget-$modelAtEvercoreMultiple))
