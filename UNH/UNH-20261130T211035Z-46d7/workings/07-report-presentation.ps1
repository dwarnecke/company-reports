$ErrorActionPreference = 'Stop'

# Source inputs in USD millions except per-share values, probabilities and ratios.
# FY2025/FY2024 segment recast, FY2025 Form 10-K, and Q3 2026 Form 10-Q.
$segments = @(
    @{ Name='UnitedHealthcare'; Current=344903; Prior=298208; OperatingIncome=9425 }
    @{ Name='Optum Health'; Current=100051; Prior=103516; OperatingIncome=-1115 }
    @{ Name='Optum Insight'; Current=21034; Prior=20356; OperatingIncome=3461 }
    @{ Name='Optum Rx'; Current=154726; Prior=133231; OperatingIncome=7193 }
)
$history = [ordered]@{
    Revenue=@(449662,447567,400278,371622)
    Premium=@(350406,352229,308810,290827)
    MedicalCost=@(307870,313995,264185,241894)
    EBIT=@(23924,18964,32287,32358)
    Interest=@(3854,4002,3906,3246)
    GroupNetIncome=@(16669,12807,15242,23144)
    CommonNetIncome=@(15884,12056,14405,22381)
    DA=@(4259,4361,4099,3972)
    SoftwareAmortization=@($null,1700,1400,1200)
    SBC=@(1019,971,1018,1059)
    WC=@(-3832,-2282,808,-1643)
    OperatingCashFlow=@(26195,19697,24204,29068)
    Capex=@(3369,3622,3499,3386)
    OperatingCashLessCapex=@(22826,16075,20705,25682)
    Acquisition=@(1611,4509,13408,10136)
    AcquiredIntangibles=@($null,525,10602,2174)
    Disposition=@(1460,561,2041,685)
    OrdinaryLoanInvestment=@(2759,2815,1569,1051)
    ChangeProviderLoan=@(-419,-1680,4519,0)
}

# USD per share. Compare supplies the latest recalculated A, C and G rows.
# Refute supplies B, D, E and the distress recovery rows.
$sensitivities = [ordered]@{
    'Underwriting Repair'=@(417.91,305.05,314.99,387.49)
    'Care Delivery Gains'=@(514.54,367.05,375.63,469.64)
    'Public Payer Reset'=@(219.88,161.72,164.40,188.35)
    'Pharmacy Unbundling'=@(352.77,259.62,268.30,327.23)
    'Claims Network Erosion'=@(377.69,277.36,286.33,353.02)
    'Capital Distress'=@(0,0,$null,$null)
    'Provider Separation'=@(391.07,285.56,294.06,363.27)
}
$observedClose = [decimal]355.13

function Format-PerShare([decimal]$amount) {
    $digits = 0
    if ([math]::Abs($amount) -lt 5) { $digits = 2 }
    $rounded = [math]::Round($amount,$digits,[MidpointRounding]::AwayFromZero)
    return $rounded.ToString("F$digits",[Globalization.CultureInfo]::InvariantCulture)
}

function Format-Billions([decimal]$million) {
    return ([math]::Round($million/1000,2,[MidpointRounding]::AwayFromZero)).ToString('F2')
}

function Format-Percent([decimal]$fraction,[int]$digits) {
    return ([math]::Round(100*$fraction,$digits,[MidpointRounding]::AwayFromZero)).ToString("F$digits")
}

$check = [decimal]0.60*[decimal]80+[decimal]0.40*[decimal]12.50
if ($check -ne 53) { throw 'Known weighted-value check failed.' }
$review = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '../06-review.md')
$jsonSection = [regex]::Match($review,'(?s)```json\s*(\[.*?\])\s*```')
if (-not $jsonSection.Success) { throw 'Review outcome JSON is missing.' }
$outcomes = ConvertFrom-Json -InputObject $jsonSection.Groups[1].Value
$weighted = $probability = [decimal]0
$lowest = $highest = [decimal]$outcomes[0].fair_value
foreach ($outcome in $outcomes) {
    $value = [decimal]$outcome.fair_value
    $weight = [decimal]$outcome.probability
    $weighted += $weight*$value
    $probability += $weight
    $lowest = [math]::Min($lowest,$value)
    $highest = [math]::Max($highest,$value)
    [pscustomobject]@{
        Outcome=$outcome.name; Probability=$weight; Value=(Format-PerShare $value)
    }
}
if ($probability -ne 1 -or $weighted -ne [decimal]317.4869) {
    throw 'Outcome probability or fair-value check failed.'
}
[pscustomobject]@{
    WeightedFullPrecision=$weighted; FairValue=(Format-PerShare $weighted)
    LowerValue=(Format-PerShare $lowest); UpperValue=(Format-PerShare $highest)
    USDClosingQuote=(Format-PerShare $observedClose)
} | ConvertTo-Json

$gross = [decimal]0
foreach ($segment in $segments) { $gross += $segment.Current }
$segmentRows = foreach ($segment in $segments) {
    [pscustomobject]@{
        Segment=$segment.Name; ShareOfGrossRevenue=(Format-Percent ([decimal]$segment.Current/$gross) 1)
        RevenueGrowth=(Format-Percent (([decimal]$segment.Current/$segment.Prior)-1) 1)
        IncomeBillions=(Format-Billions $segment.OperatingIncome)
        OperatingMargin=(Format-Percent ([decimal]$segment.OperatingIncome/$segment.Current) 2)
    }
}
$segmentRows | Format-Table

foreach ($label in $history.Keys) {
    $amounts = foreach ($amount in $history[$label]) {
        if ($null -eq $amount) { 'Unavailable' } else { Format-Billions $amount }
    }
    "$label   $($amounts -join ' / ')"
}
foreach ($name in $sensitivities.Keys) {
    $amounts = foreach ($amount in $sensitivities[$name]) {
        if ($null -eq $amount) { 'N/A' } else { Format-PerShare $amount }
    }
    "$name   $($amounts -join ' / ')"
}
