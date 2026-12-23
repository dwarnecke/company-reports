$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

# Source amounts in RMB millions except where marked. Judgment inputs in USD billions.
$CnyPerUsd = 7.1782 / 1.0707
$TrailingRevenue = 1068695
$Fy24Revenue = 941168
$Fy26Revenue = 1023670
$Fy24OldCloudRevenue = 106374
$Fy26OldCloudRevenue = 158132
$Fy24ChinaCommerceRevenue = 490101
$Fy26ChinaCommerceRevenue = 554217
$PriorAnnualRetailCny = 50120200
$YtdRetailGrowth = .01
$LastPublishedChinaGmvCny = 7976000
$ReferenceRetail2022Cny = 43973300
$CurrentChinaGmvCnyJudgment = 7500000
$CloudPublicQuarter = 14.7
$OmdiaCloudGrowth = .26
$CloudPublicShare = .37
$DomesticCloudRevenueJudgment = 24.0
$CurrentComputeMarketJudgment = 130.0
$Aws2020 = 45.370
$Aws2025 = 128.725

# ID, probability, consolidated revenue Y5/Y10, of which external global cloud Y5/Y10,
# broad domestic compute market Y10, domestic Alibaba cloud Y10, domestic retail Y10,
# Alibaba China merchandise GMV Y10. These are midpoint scenario judgments.
$Cases = @(
    [pscustomobject]@{Id='A1'; Probability=.35; Year5=225; Year10=320; Cloud5=54; Cloud10=90; Compute=390; DomesticCloud=70; Retail=10900; Gmv=1580}
    [pscustomobject]@{Id='A2'; Probability=.20; Year5=285; Year10=455; Cloud5=88; Cloud10=165; Compute=550; DomesticCloud=140; Retail=10900; Gmv=1600}
    [pscustomobject]@{Id='A3'; Probability=.15; Year5=191; Year10=246; Cloud5=34; Cloud10=45; Compute=310; DomesticCloud=40; Retail=10900; Gmv=1490}
    [pscustomobject]@{Id='A4'; Probability=.15; Year5=190; Year10=249; Cloud5=53; Cloud10=85; Compute=390; DomesticCloud=67; Retail=10900; Gmv=855}
    [pscustomobject]@{Id='A5'; Probability=.10; Year5=204; Year10=273; Cloud5=43; Cloud10=52; Compute=400; DomesticCloud=41; Retail=10900; Gmv=1560}
    [pscustomobject]@{Id='A6'; Probability=.04; Year5=225; Year10=320; Cloud5=54; Cloud10=90; Compute=390; DomesticCloud=70; Retail=10900; Gmv=1580}
    [pscustomobject]@{Id='A7'; Probability=.01}
)

function Growth($start, $end, $years) {
    return [Math]::Pow(($end / $start), (1.0 / $years)) - 1
}

$retailToday = $PriorAnnualRetailCny*(1+$YtdRetailGrowth)/$CnyPerUsd/1000
$currentRetailShare = $CurrentChinaGmvCnyJudgment / ($PriorAnnualRetailCny*(1+$YtdRetailGrowth))
$baseRevenue = $TrailingRevenue / $CnyPerUsd / 1000
$probabilityTotal = [decimal]0
$rows = @(
    '| ID | Period-5 revenue | Period-10 revenue | Main markets today -> P10 (USD bn) | Alibaba share today -> P10 | P5/P10 external cloud, and consolidated annual growth |'
    '|---|---:|---:|---|---|---|'
)
foreach ($case in $Cases) {
    $probability = [decimal]$case.Probability
    $probabilityTotal += $probability
    if ($probability -lt .01 -or ($probability -ge .10 -and ($probability % .05) -ne 0)) {
        throw "Invalid probability for $($case.Id)"
    }
    if ($null -eq $case.Year5) {
        $rows += '| {0} | n/a | n/a | n/a | n/a | Creditor recovery path |' -f $case.Id
        continue
    }
    $rows += '| {0} | {1:N0} | {2:N0} | China broad retail {3:N0} -> {4:N0}, broad China compute {5:N0} -> {6:N0} | Retail {7:P1} -> {8:P1}, compute {9:P1} -> {10:P1} | ${11:N0}bn / ${12:N0}bn, {13:P1} / {14:P1} (P6-10 {15:P1}) |' -f $case.Id,$case.Year5,$case.Year10,$retailToday,$case.Retail,$CurrentComputeMarketJudgment,$case.Compute,$currentRetailShare,($case.Gmv/$case.Retail),($DomesticCloudRevenueJudgment/$CurrentComputeMarketJudgment),($case.DomesticCloud/$case.Compute),$case.Cloud5,$case.Cloud10,(Growth $baseRevenue $case.Year5 5),(Growth $baseRevenue $case.Year10 10),(Growth $case.Year5 $case.Year10 5)
}
if ($probabilityTotal -ne 1) { throw "Probabilities sum to $probabilityTotal" }
$rows | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-size.md') -Encoding UTF8

$marketRows = foreach ($case in $Cases) {
    if ($null -ne $case.Year5) {
        '{0}: China retail CAGR {1:P1}, broad China compute CAGR {2:P1}, domestic cloud revenue P10 {3:N0}bn, Alibaba China GMV P10 {4:N0}bn' -f $case.Id,(Growth $retailToday $case.Retail 10),(Growth $CurrentComputeMarketJudgment $case.Compute 10),$case.DomesticCloud,$case.Gmv
    }
}
$output = @( 
    'Probability total: {0:N2}' -f $probabilityTotal
    'Historical FY24-26 revenue CAGR: {0:P1}' -f (Growth $Fy24Revenue $Fy26Revenue 2)
    'Historical FY24-26 China commerce and cloud CAGR on FY26 segment definitions: {0:P1}, {1:P1}' -f (Growth $Fy24ChinaCommerceRevenue $Fy26ChinaCommerceRevenue 2),(Growth $Fy24OldCloudRevenue $Fy26OldCloudRevenue 2)
    'TTM revenue versus FY26: {0:P1}; TTM baseline USD bn: {1:N2}' -f ($TrailingRevenue / $Fy26Revenue - 1),$baseRevenue
    'China FY22 GMV / CY22 retail indicator: {0:P1}' -f ($LastPublishedChinaGmvCny / $ReferenceRetail2022Cny)
    'Current broad retail run-rate USD bn: {0:N0}' -f $retailToday
    'Public cloud Q4 annualized at Omdia 2026 growth USD bn: {0:N1}' -f ($CloudPublicQuarter*4*(1+$OmdiaCloudGrowth))
    'Omdia supplier revenue implied by measured share, Q4 2025 annualized USD bn: {0:N1}' -f ($CloudPublicQuarter*4*$CloudPublicShare)
    'AWS FY20-25 CAGR: {0:P1}' -f (Growth $Aws2020 $Aws2025 5)
) + $marketRows
$output | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-size-results.txt') -Encoding UTF8
$rows
$output
