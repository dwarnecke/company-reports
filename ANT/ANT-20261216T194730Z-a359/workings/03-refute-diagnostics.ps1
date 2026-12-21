[CmdletBinding()]
param([switch]$WriteJson)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Undervaluable, Analyst estimates by fiscal year, December 16. FY26 NI lacks a usable YTD basis.
$streetRevenue = [decimal[]]@(54.74,131.96,242.67)
$streetReportedNI = [decimal[]]@(1.18,1.09,3.49)
$reportedNineMonthRevenue = [decimal]33.242
$shares = [decimal]17.500920360
$sizeTargets = @{ A=@(240,430); B=@(125,190); C=@(480,1050); S=@(165,270); R=@(115,230) }
$valuations = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$schedules = Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$expectations = @()
$checkProbability = [decimal]0
$checkWeighted = [decimal]0

function Sum-Decimal($terms) {
    $total = [decimal]0
    foreach ($term in $terms) { $total += [decimal]$term }
    $total
}
function Print-Money([decimal]$v) { $v.ToString('0.00',[cultureinfo]::InvariantCulture) }
if (([decimal]15/100+[decimal]85/100) -ne 1) { throw 'Decimal allocation smoke test' }

$streetP1Revenue = ($streetRevenue[0]-$reportedNineMonthRevenue)*([decimal]15/92)+$streetRevenue[1]*([decimal]350/365)
$streetP2Revenue = $streetRevenue[1]*([decimal]15/365)+$streetRevenue[2]*([decimal]351/366)
$streetP2NI = $streetReportedNI[1]*([decimal]15/365)+$streetReportedNI[2]*([decimal]351/366)
foreach ($p in 1,2) {
    $frames = @($schedules | Where-Object { [int]$_.P -eq $p })
    $central = $frames | Where-Object ID -eq 'A'
    $partialSales = [decimal]0
    $partialEarnings = [decimal]0
    foreach ($row in $frames) {
        $weight = [decimal](($valuations | Where-Object ID -eq $row.ID).Probability)
        $partialSales += [decimal]$row.Revenue*$weight
        $partialEarnings += [decimal]$row.NetIncome*$weight
    }
    $streetSales = if ($p -eq 1) { $streetP1Revenue } else { $streetP2Revenue }
    $streetNI = if ($p -eq 1) { $null } else { $streetP2NI }
    $centralMargin = [decimal]$central.NetIncome/[decimal]$central.Revenue
    $scaleGap = ($streetSales-[decimal]$central.Revenue)*$centralMargin
    $gap = if ($null -ne $streetNI) { $streetNI-[decimal]$central.NetIncome } else { $null }
    $expectations += [pscustomobject]@{
        Period=$p; StreetSales=$streetSales; StreetNI=$streetNI
        StreetEPS=$(if ($null -ne $streetNI) { $streetNI/$shares })
        OperatingCaseContribution=$partialSales; OperatingNIContribution=$partialEarnings
        OperatingEPSContribution=$partialEarnings/$shares
        ConditionalOperatingSales=$partialSales/[decimal]0.96; ConditionalOperatingNI=$partialEarnings/[decimal]0.96
        ConditionalOperatingEPS=$partialEarnings/[decimal]0.96/$shares
        ARevenue=[decimal]$central.Revenue; ANI=[decimal]$central.NetIncome; AEPS=[decimal]$central.NetIncome/$shares
        NetGap=$gap; ScaleGap=$scaleGap; BasisAndMargin=$(if ($null -ne $gap) { $gap-$scaleGap })
    }
}
$economics = foreach ($valuation in $valuations) {
    $caseFrames = @($schedules | Where-Object ID -eq $valuation.ID)
    if ($caseFrames.Count -eq 0) { continue }
    $p5 = $caseFrames[4]; $p10 = $caseFrames[9]; $last = $caseFrames[-1]
    $fade = if ($valuation.ID -eq 'C') { $caseFrames[11] } else { $caseFrames[5] }
    $compact = [decimal]0
    $lowPoint = [decimal]0
    foreach ($row in $caseFrames) {
        $compact += [decimal]$row.FCFE
        $lowPoint = [math]::Min($lowPoint,$compact)
    }
    [pscustomobject]@{
        ID=$valuation.ID; P5=[decimal]$p5.Revenue; P10=[decimal]$p10.Revenue
        P5Variance=[decimal]$p5.Revenue/[decimal]$sizeTargets[$valuation.ID][0]-1
        P10Variance=[decimal]$p10.Revenue/[decimal]$sizeTargets[$valuation.ID][1]-1
        IncrementalEBIT=([decimal]$p10.EBIT-[decimal]$p5.EBIT)/([decimal]$p10.Revenue-[decimal]$p5.Revenue)
        IncrementalNetInvestment=([decimal]$p10.NetInvestment-[decimal]$p5.NetInvestment)/([decimal]$p10.Revenue-[decimal]$p5.Revenue)
        LastGrowth=[decimal]$last.Revenue/[decimal]$caseFrames[-2].Revenue-1
        FadeMargin=[decimal]$fade.Margin; FinalMargin=[decimal]$last.Margin
        LargestCashShortfall=-$lowPoint
    }
}

$lines = foreach ($v in $valuations) {
    $prob = [decimal]$v.Probability
    $fair = [math]::Round([decimal]$v.Value,2)
    $checkProbability += $prob
    $checkWeighted += $prob*$fair
    if ($prob -ge [decimal]0.10 -and $prob % [decimal]0.05 -ne 0) { throw "Invalid probability for $($v.ID)" }
    if ($prob % [decimal]0.01 -ne 0) { throw "Probability precision for $($v.ID)" }
    $name = ConvertTo-Json -InputObject $v.Name -Compress
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $name,(Print-Money $prob),(Print-Money $fair)
}
$json = "[`n"+($lines -join ",`n")+"`n]"
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne $valuations.Count) { throw 'JSON outcome count' }
if ([math]::Abs($checkProbability-1) -gt [decimal]0.000000001) { throw 'Probabilities do not add to 1' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    if (($parsed[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'JSON keys' }
    if ($parsed[$i].name -cne $valuations[$i].Name -or [decimal]$parsed[$i].probability -ne [decimal]$valuations[$i].Probability -or
        [decimal]$parsed[$i].fair_value -ne [math]::Round([decimal]$valuations[$i].Value,2)) { throw 'JSON value mismatch' }
}
$expectations | Format-List
$economics | Format-List
"Probability total $checkProbability, weighted from printed rows $checkWeighted or $(Print-Money $checkWeighted) per share"
$json
if ($WriteJson) { Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-final-outcomes.json') -Value $json -Encoding UTF8 }
