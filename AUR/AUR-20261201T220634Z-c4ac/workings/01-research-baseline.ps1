$ErrorActionPreference = 'Stop'

# USD millions unless indicated. Aurora FY2025 10-K pp. 60, 62-63 and
# September 2026 10-Q pp. 5, 9 and 13-16. Use signed cash-flow inputs.
$periods = @(
    @{ Name='FY2025'; Revenue=3; CostOfRevenue=17; RAndD=745; SGAndA=142; Operating=-901; Net=-816; DA=30; Capex=31; SBC=188; OtherAssets=-9; OtherLiabilities=67; LeaseLiabilities=-29; CFO=-581; Derivative=29; OtherIncome=56; EquityProceeds=916; AwardTax=79 },
    @{ Name='FY2024'; Revenue=0; CostOfRevenue=0; RAndD=676; SGAndA=110; Operating=-786; Net=-748; DA=21; Capex=34; SBC=144; OtherAssets=-22; OtherLiabilities=-3; LeaseLiabilities=-26; CFO=-611; Derivative=-24; OtherIncome=62; EquityProceeds=497; AwardTax=2 },
    @{ Name='FY2023'; Revenue=0; CostOfRevenue=0; RAndD=716; SGAndA=119; Operating=-835; Net=-796; DA=21; Capex=15; SBC=160; OtherAssets=1; OtherLiabilities=22; LeaseLiabilities=-25; CFO=-598; Derivative=-20; OtherIncome=59; EquityProceeds=840; AwardTax=7 },
    @{ Name='9M2026'; Revenue=6; CostOfRevenue=21; RAndD=609; SGAndA=143; Operating=-767; Net=-727; DA=18; Capex=92; SBC=160; OtherAssets=-2; OtherLiabilities=2; LeaseLiabilities=-19; CFO=-554; Derivative=-4; OtherIncome=44; EquityProceeds=293; AwardTax=67 },
    @{ Name='9M2025'; Revenue=2; CostOfRevenue=11; RAndD=551; SGAndA=103; Operating=-663; Net=-610; DA=17; Capex=23; SBC=140; OtherAssets=-6; OtherLiabilities=46; LeaseLiabilities=-21; CFO=-435; Derivative=12; OtherIncome=41; EquityProceeds=896; AwardTax=66 }
)
$classA = [decimal]1730329427
$classB = [decimal]290118430
$rsus = [decimal]109
$options = [decimal]77
$optionStrike = [decimal]2.26
$earnout = [decimal]5
$illustrativePrice = [decimal]4.18 # ChartExchange Dec. 1 historical row.
$cash = [decimal]141
$shortInvestments = [decimal]893
$restrictedCash = [decimal]17
$leaseCurrent = [decimal]10
$leaseLongTerm = [decimal]70
$shares2022 = [decimal]1166
$shares2023 = [decimal]1529
$shares2025 = [decimal]1943
$atmGross = [decimal]1174785034
$atmShares = [decimal]189522984
$tons2024 = [decimal]11.27
$tons2023 = [decimal]11.41
$freight2024 = [decimal]906
$freight2023 = [decimal]1004
$taasMiles = [decimal]200000
$daasMiles = [decimal]250000
$taasRate = [decimal]2
$daasRate = [decimal]0.85
$q3Revenue = [decimal]3
$q3Cost = [decimal]8
$fy2022OperatingLoss = [decimal]-1852
$fy2022Impairment = [decimal]1114
$liquidityInputs = @(
    @{ Name='FY2025'; Cash=221; Short=1055; Long=183 },
    @{ Name='FY2024'; Cash=211; Short=1012; Long=0 },
    @{ Name='FY2023'; Cash=501; Short=699; Long=148 }
)

function Get-TrailingValue([decimal]$Annual, [decimal]$CurrentYtd, [decimal]$PriorYtd) {
    $Annual + $CurrentYtd - $PriorYtd
}

if ((Get-TrailingValue 100 80 70) -ne [decimal]110 -or [decimal]0.1 + [decimal]0.2 -ne [decimal]0.3) {
    throw 'Known decimal calculation failed.'
}

$trailing = @{ Name='TTM2026-09' }
foreach ($key in $periods[0].Keys) {
    if ($key -ne 'Name') {
        $trailing[$key] = Get-TrailingValue $periods[0][$key] $periods[3][$key] $periods[4][$key]
    }
}

foreach ($period in @($trailing) + $periods) {
    $grossProfit = [decimal]$period.Revenue - $period.CostOfRevenue
    $workingCapital = -([decimal]$period.OtherAssets + $period.OtherLiabilities)
    $cashAfterCapex = [decimal]$period.CFO - $period.Capex
    $netExDerivative = [decimal]$period.Net - $period.Derivative
    Write-Output "$($period.Name)"
    [pscustomobject]$period | Format-List | Out-String | Write-Output
    Write-Output "Gross profit $grossProfit | Working capital investment $workingCapital | CFO after capex $cashAfterCapex | Net result excluding derivative marks $netExDerivative"
}

$basicShares = ($classA + $classB) / [decimal]1000000
$optionIncrement = $options * (1 - $optionStrike / $illustrativePrice)
$historicalCashUse = -([decimal]$trailing.CFO - $trailing.Capex)
Write-Output "Basic economic shares (millions): $basicShares"
Write-Output "Illustrative option increment (millions): $optionIncrement"
Write-Output "Illustrative diluted shares before earnout (millions): $($basicShares + $rsus + $optionIncrement)"
Write-Output "Gross share exposure including contingent earnout (millions): $($basicShares + $rsus + $options + $earnout)"
Write-Output "Unrestricted liquidity: $($cash + $shortInvestments) | Restricted cash: $restrictedCash | Operating lease liabilities: $($leaseCurrent + $leaseLongTerm)"
Write-Output "Unrestricted liquidity / historic annual cash use: $(($cash + $shortInvestments) / $historicalCashUse)"
Write-Output "Share-count growth from FY2022: $(100 * ($basicShares / $shares2022 - 1))% | from FY2023: $(100 * ($basicShares / $shares2023 - 1))% | from FY2025: $(100 * ($basicShares / $shares2025 - 1))%"
Write-Output "Aggregate ATM gross proceeds per share: $($atmGross / $atmShares)"
Write-Output "FY2023-25 R&D: $([decimal]$periods[0].RAndD + $periods[1].RAndD + $periods[2].RAndD) | FY2023-25 CFO less capex: $([decimal]$periods[0].CFO + $periods[1].CFO + $periods[2].CFO - $periods[0].Capex - $periods[1].Capex - $periods[2].Capex)"
Write-Output "Industry 2024 tonnage growth: $(100 * ($tons2024 / $tons2023 - 1))% | gross revenue growth: $(100 * ($freight2024 / $freight2023 - 1))%"
Write-Output "Illustrative annual TaaS and DaaS revenue per truck: $($taasMiles * $taasRate), $($daasMiles * $daasRate)"
Write-Output "Q3 aggregate gross profit: $($q3Revenue - $q3Cost)"
Write-Output "FY2022 operating result excluding goodwill impairment: $($fy2022OperatingLoss + $fy2022Impairment)"
foreach ($balance in $liquidityInputs) {
    Write-Output "$($balance.Name) cash and investments: $([decimal]$balance.Cash + $balance.Short + $balance.Long)"
}
