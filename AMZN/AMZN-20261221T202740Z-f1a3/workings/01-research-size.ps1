$ErrorActionPreference = 'Stop'

# Reported Amazon sales in USD billions. FY25 and year-to-date segment and revenue group data come from the filed statements.
$revenueNow = 797.455
$awsNow = 161.382
$storesNow = 636.073
$stores2021 = 407.620
$aws2021 = 62.202
$revenue2021 = 469.822
$priorTtmRevenue = 637.959 + 503.538 - 450.167
$priorTtmAws = 107.556 + 93.146 - 78.770
$adNow = 68.635 + 56.689 - 47.318
$onlineNow = 269.287 + 203.156 - 186.299
$physicalNow = 22.561 + 17.289 - 16.706
$sellerFeesNow = 172.162 + 134.850 - 119.346
$northAmericaNow = 460.255
$cloudInfrastructureNow = 558.0  # TechInsights / Synergy TTM Sept 2026.
$ownEquipmentNow = 130.0        # Judgment anchored to Synergy's enterprise hardware and software surveys.
$retailQuarter = 1941.858      # Census Q3 2026 seasonally adjusted US retail, all channels.
$retailGrowth = 0.04           # Judgment, nominal 10-year growth.
$usShareOfNorthAmerica = 0.92  # Judgment. Amazon does not report US non-AWS sales or transaction value.
$sellerServicesPerGmv = 0.30   # Working judgment including referral and fulfillment, excludes ads.
$adsMarketNow = 1300.0         # WPP 2026 full-year projected worldwide all-media market.
$adsMarketGrowth = 0.05        # Judgment for the long run, across formats.
$telecomMarket2025 = 2500.0    # ITU's broad global telecom market proxy including fixed/mobile.
$telecomGrowth = 0.02         # Judgment, broad market including non-substitutable telecom revenues.

# Midpoints by dominant driver, not independent event probabilities. Non-AWS includes Leo where applicable.
$scenarios = @(
    @{ Id='A'; Probability=0.40; Aws5=475; Aws10=950; Stores5=955; Stores10=1300; Cloud10=3500; RetailGmv10=1040 }
    @{ Id='B'; Probability=0.15; Aws5=725; Aws10=1650; Stores5=955; Stores10=1300; Cloud10=5300 }
    @{ Id='C'; Probability=0.10; Aws5=250; Aws10=460; Stores5=900; Stores10=1220; Cloud10=2150 }
    @{ Id='D'; Probability=0.10; Aws5=475; Aws10=950; Stores5=845; Stores10=1110; Cloud10=3500; RetailGmv10=930 }
    @{ Id='E'; Probability=0.05; Aws5=305; Aws10=620; Stores5=955; Stores10=1300; Cloud10=3500 }
    @{ Id='F'; Probability=0.05; Aws5=475; Aws10=950; Stores5=925; Stores10=1230; Cloud10=3500; Ads10=145 }
    @{ Id='G'; Probability=0.05; Aws5=475; Aws10=950; Stores5=825; Stores10=1010; Cloud10=3500; RetailGmv10=800 }
    @{ Id='H'; Probability=0.05; Aws5=475; Aws10=950; Stores5=1045; Stores10=1520; Cloud10=3500; RetailGmv10=1270 }
    @{ Id='I'; Probability=0.04; Aws5=475; Aws10=950; Stores5=967; Stores10=1340; Cloud10=3500; Leo5=12; Leo10=40 }
    @{ Id='J'; Probability=0.01 }
)

function Get-Cagr($first, $last, $years) { [Math]::Pow($last / $first, 1.0 / $years) - 1 }
$cloudNow = $cloudInfrastructureNow + $ownEquipmentNow
$retailNow = 4 * $retailQuarter
$retail10 = $retailNow * [Math]::Pow(1 + $retailGrowth, 10)
$retailGmvNow = ($onlineNow + $physicalNow + $sellerFeesNow / $sellerServicesPerGmv) * ($northAmericaNow / $storesNow) * $usShareOfNorthAmerica
$adsMarket10 = $adsMarketNow * [Math]::Pow(1 + $adsMarketGrowth, 10)
$telecomNow = $telecomMarket2025 * (1 + $telecomGrowth)
$telecom10 = $telecomNow * [Math]::Pow(1 + $telecomGrowth, 10)
$sum = ($scenarios | ForEach-Object { [decimal]$_.Probability } | Measure-Object -Sum).Sum
if ([decimal]$sum -ne 1.00) { throw 'Probabilities must sum to one.' }
'Probability sum: {0:N2}' -f $sum
'FY21 to TTM Sep26, Amazon/AWS/non-AWS annualized over 4.75 years: {0:P1}/{1:P1}/{2:P1}' -f (Get-Cagr $revenue2021 $revenueNow 4.75), (Get-Cagr $aws2021 $awsNow 4.75), (Get-Cagr $stores2021 $storesNow 4.75)
'Latest TTM YoY, Amazon/AWS/non-AWS: {0:P1}/{1:P1}/{2:P1}' -f (Get-Cagr $priorTtmRevenue $revenueNow 1), (Get-Cagr $priorTtmAws $awsNow 1), (Get-Cagr ($priorTtmRevenue - $priorTtmAws) $storesNow 1)
'Cloud broad today: {0:N0}bn; AWS revenue share {1:P1}' -f $cloudNow, ($awsNow / $cloudNow)
'US all-channel retail market today/P10: {0:N1}/{1:N1}bn; US Amazon GMV proxy today {2:N0}bn or {3:P1}' -f $retailNow, $retail10, $retailGmvNow, ($retailGmvNow / $retailNow)
'All media ad market today/P10: {0:N0}/{1:N0}bn; Amazon ads {2:N1}bn today or {3:P1}' -f $adsMarketNow, $adsMarket10, $adNow, ($adNow / $adsMarketNow)
'Global telecom context today/P10: {0:N0}/{1:N0}bn' -f $telecomNow, $telecom10
$output = @(
    '| ID | P5 revenue $bn | P10 revenue $bn | Broad compute market today / P10 $bn | AWS revenue share of broad compute today / P10 | CAGR 0-5 / 5-10 / 0-10 |'
    '|---|---:|---:|---:|---:|---:|'
)
foreach ($case in $scenarios) {
    if ($case.Id -eq 'J') {
        $output += '| J | n/a | n/a | n/a | n/a | n/a |'
        continue
    }
    $year5 = $case.Aws5 + $case.Stores5
    $year10 = $case.Aws10 + $case.Stores10
    $output += ('| {0} | {1:N0} | {2:N0} | {3:N0} / {4:N0} | {5:P1} / {6:P1} | {7:P1} / {8:P1} / {9:P1} |' -f $case.Id, $year5, $year10, $cloudNow, $case.Cloud10, ($awsNow / $cloudNow), ($case.Aws10 / $case.Cloud10), (Get-Cagr $revenueNow $year5 5), (Get-Cagr $year5 $year10 5), (Get-Cagr $revenueNow $year10 10))
    '{0} AWS / non-AWS: {1}/{2} P5, {3}/{4} P10. P10 CAGR AWS / non-AWS: {5:P1}/{6:P1}. Broad compute CAGR: {7:P1}' -f $case.Id, $case.Aws5, $case.Stores5, $case.Aws10, $case.Stores10, (Get-Cagr $awsNow $case.Aws10 10), (Get-Cagr $storesNow $case.Stores10 10), (Get-Cagr $cloudNow $case.Cloud10 10)
    if ($case.RetailGmv10) { 'US retail GMV share: {0:P1}' -f ($case.RetailGmv10 / $retail10) }
    if ($case.Ads10) { 'Global ads revenue share: {0:P1}' -f ($case.Ads10 / $adsMarket10) }
    if ($case.Leo10) { 'Global telecom revenue share: {0:P1}' -f ($case.Leo10 / $telecom10) }
}
$output | Set-Content -LiteralPath (Join-Path $PSScriptRoot '01-research-size-generated.md') -Encoding UTF8
$output
