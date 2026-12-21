$ErrorActionPreference = 'Stop'

# SEC FY26 10-K and August 2026 10-Q. Monetary inputs are filed USD thousands.
$financials = [ordered]@{
    'Revenue' = 611311,228569,165575,341875,80934
    'Operating income' = -236462,-72175,-98338,-62379,-9762
    'Net income, consolidated' = -184339,-231065,-149671,-184055,-16926
    'Net income, common holders' = -250263,-233680,-149274,-237082,-18502
    'D&A, cash-flow line' = 67387,97945,79360,41912,4152
    'SBC, cash-flow line' = 220135,22704,17362,66499,15465
    'Cash capex and other assets' = 2865765,681603,141809,2074698,249914
    'Operating cash flow' = 89685,-115402,13794,63921,-81531
    'Finance lease prepayments' = 0,6178,50089,0,0
    'Loans to related parties' = 58632,0,0,0,0
    'Investment purchases' = 17000,4873,391,8181,0
    'HPC rent and other rental revenue' = 114702,0,0,79120,0
    'HPC base rental revenue' = 99811,0,0,65800,0
    'HPC services revenue' = 270602,0,0,183518,26296
    'Bitcoin hosting revenue' = 154403,144193,136618,37755,37921
    'ChronoScale revenue' = 71604,84376,28957,41482,16718
}
# Cash-flow changes in operating assets and liabilities, including deposits, accruals,
# operating lease changes and other operating assets. Sign reversed below for investment.
$workingCapitalCashChanges = @(
    @(-49268,-36164,-51483,627,0,947,0,-1182,106223,5258,17513),
    @(-2934,-8309,2979,2306,-1549,-34080,-1692,-78256,-12127,-8195,-7524),
    @(-3765,899,327,-8770,-2261,-9494,168,41840,21601,13002,-47479),
    @(-56977,-47786,107,34480,-7981,106701,1383,5856,1886,14516),
    @(-29525,-6962,627,-2316,-77784,28684,-1753,-9598,0,1930)
)
$contractedMW = 400,200,300,300,210,150
$baseTermYears = 15,15,15,15,15,18
$leaseValueBillion = [decimal]10.71,4.82,7.50,7.50,5.20,5.40
$estimatedAnnualNoiBillion = [decimal]2.30
$capexPerMWMillion = [decimal]11,13
$liveMW = 250,25
$marketTodayGW = [decimal]115
$market2030GW = [decimal]200
$growthAfter2030 = [decimal]0.10
$marketExtrapolationYears = 6
$outcomes = @(
    @{ Id='A'; P5Core=[decimal]3.25; P10Core=[decimal]4.40; P5Cloud=[decimal]0.90; P10Cloud=[decimal]1.00; P5GW=[decimal]1.80; P10GW=[decimal]2.35; Probability=[decimal]0.40 },
    @{ Id='B'; P5Core=[decimal]4.75; P10Core=[decimal]8.55; P5Cloud=[decimal]0.90; P10Cloud=[decimal]1.00; P5GW=[decimal]2.60; P10GW=[decimal]4.50; Probability=[decimal]0.25 },
    @{ Id='C'; P5Core=[decimal]2.65; P10Core=[decimal]2.75; P5Cloud=[decimal]0.90; P10Cloud=[decimal]1.00; P5GW=[decimal]1.56; P10GW=[decimal]1.56; Probability=[decimal]0.10 },
    @{ Id='D'; P5Core=[decimal]2.25; P10Core=[decimal]2.95; P5Cloud=[decimal]0.90; P10Cloud=[decimal]1.00; P5GW=[decimal]1.25; P10GW=[decimal]1.65; Probability=[decimal]0.10 },
    @{ Id='E'; Probability=[decimal]0.05 },
    @{ Id='F'; P5Core=[decimal]2.60; P10Core=[decimal]3.85; P5Cloud=[decimal]0.90; P10Cloud=[decimal]1.00; P5GW=[decimal]1.45; P10GW=[decimal]2.05; Probability=[decimal]0.10 }
)
$revolver, $drawn, $lettersOfCredit = [decimal]430.0,82.390,241.0
$debtAtQuarter, $newNotes, $newNotePrice, $newCoupon, $noteEscrow = [decimal]6721.605,1489,0.95607,0.085,989
$quarterCash, $projectHoldCoCash = [decimal]2949.909,2909.372
$basicShares, $RSUs, $PSUs, $warrants, $convertibleShares = [decimal]302387140,7767668,7475000,28100000,46100000
$conditionalPreferredResidual, $rounding = [decimal]2300000,6
$buybackShares, $buybackSpend = [decimal]4258397,31342000
$reportedInterestExpenseQ, $capitalizedInterestQ = [decimal]77.383,35.7
$bitcoinHostingMW, $bitcoinHostingFY26Revenue, $bitcoinHostingFY26ServiceCosts = [decimal]286,154.403,102.980
$hpcFitOutRevenue, $hpcFitOutCost = [decimal]270.602,258.147
$otherFY26Loss, $chronoFY26Loss = [decimal]323.926,37.043
$naicsRevenue2002, $naicsRevenue2003 = [decimal]53792,53070
$issuedFY24, $treasuryFY24 = [decimal]144083944,5032802

function Get-CompoundFactor([decimal]$rate, [int]$years) {
    $factor = [decimal]1
    for ($year = 0; $year -lt $years; $year++) { $factor *= 1 + $rate }
    return $factor
}

function Get-Cagr([decimal]$start, [decimal]$end, [int]$years) {
    $lower = [decimal]-1
    $upper = [decimal]1
    while ((Get-CompoundFactor $upper $years) -lt $end / $start) { $upper *= 2 }
    while ($upper - $lower -gt [decimal]0.000000001) {
        $midpoint = ($lower + $upper) / 2
        if ((Get-CompoundFactor $midpoint $years) -lt $end / $start) { $lower = $midpoint }
        else { $upper = $midpoint }
    }
    return ($lower + $upper) / 2
}

$checkFactor = Get-CompoundFactor ([decimal]0.1) 2
$checkGrowth = Get-Cagr 100 121 2
if ($checkFactor -ne [decimal]1.21 -or [math]::Abs($checkGrowth - [decimal]0.10) -gt [decimal]0.00000001) {
    throw 'Known-value check failed.'
}
'Known-value check passed. USD 100 grows to USD 121 at 10% over two years.'

$financials['Operating working-capital investment, broad'] = @(
    foreach ($changes in $workingCapitalCashChanges) {
        $cashChange = [decimal]0
        foreach ($change in $changes) { $cashChange += [decimal]$change }
        -$cashChange
    }
)
$financialRows = foreach ($entry in $financials.GetEnumerator()) {
    [decimal]$fy26, [decimal]$fy25, [decimal]$fy24, [decimal]$q26, [decimal]$q25 = $entry.Value
    [pscustomobject]@{ Line=$entry.Key; TTM=($fy26+$q26-$q25)/1000; FY26=$fy26/1000; FY25=$fy25/1000; FY24=$fy24/1000; Aug26=$q26/1000; Aug25=$q25/1000 }
}
$financialRows | Format-Table -AutoSize

$annualBaseRent = [decimal]0
$sumMW = [decimal]0
for ($site = 0; $site -lt $contractedMW.Count; $site++) {
    $annualBaseRent += $leaseValueBillion[$site] / $baseTermYears[$site]
    $sumMW += $contractedMW[$site]
}
$marketP10GW = $market2030GW * (Get-CompoundFactor $growthAfter2030 $marketExtrapolationYears)
$currentMW = [decimal]0
foreach ($siteMW in $liveMW) { $currentMW += $siteMW }
$consolidated = $financialRows | Where-Object Line -eq 'Revenue'
$cloud = $financialRows | Where-Object Line -eq 'ChronoScale revenue'
$legacy = $financialRows | Where-Object Line -eq 'Bitcoin hosting revenue'
$rental = $financialRows | Where-Object Line -eq 'HPC rent and other rental revenue'
$baseRental = $financialRows | Where-Object Line -eq 'HPC base rental revenue'
$consolidatedTtmBillion = $consolidated.TTM / 1000
$coreTtmBillion = ($consolidated.TTM - $cloud.TTM) / 1000
$recurringComparisonTtmBillion = ($legacy.TTM + $rental.TTM) / 1000
$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) { $probabilitySum += $outcome.Probability }
if ($probabilitySum -ne 1) { throw 'Probabilities must sum to 1.' }

[pscustomobject]@{
    ContractMW=$sumMW; YetToDeliverMW=$sumMW-$currentMW; InvestmentGradeMWPct=100*($sumMW-$contractedMW[0])/$sumMW
    ContractBaseTermBillion=41.13; TermAverageRentBillion=[decimal]::Round($annualBaseRent,$rounding)
    RentPerMWMillion=[decimal]::Round(1000*$annualBaseRent/$sumMW,$rounding)
    ImpliedSiteCostPerMWMillion=1000*($annualBaseRent-$estimatedAnnualNoiBillion)/$sumMW
    NoiYieldOnCapexLow=100*$estimatedAnnualNoiBillion*1000/($sumMW*$capexPerMWMillion[1])
    NoiYieldOnCapexHigh=100*$estimatedAnnualNoiBillion*1000/($sumMW*$capexPerMWMillion[0])
    LiveMW=$currentMW; CurrentMarketSharePct=$currentMW/10/$marketTodayGW; Period10MarketGW=$marketP10GW
    HistoricalConsolidatedCagrPct=100*(Get-Cagr $consolidated.FY24 $consolidated.FY26 2)
    HistoricalCoreCagrPct=100*(Get-Cagr ($consolidated.FY24-$cloud.FY24) ($consolidated.FY26-$cloud.FY26) 2)
    HistoricalFY26GrowthPct=100*($consolidated.FY26/$consolidated.FY25-1)
    HistoricalFY25GrowthPct=100*($consolidated.FY25/$consolidated.FY24-1)
    HpcFitOutGrossMarginPct=100*($hpcFitOutRevenue-$hpcFitOutCost)/$hpcFitOutRevenue
    UnallocatedFY26LossMillion=$otherFY26Loss-$chronoFY26Loss
    CensusProxy2003DeclinePct=100*($naicsRevenue2003/$naicsRevenue2002-1)
    LegacyFy26RevenuePerMWMillion=$bitcoinHostingFY26Revenue/$bitcoinHostingMW
    LegacyFy26DirectCostPerMWMillion=$bitcoinHostingFY26ServiceCosts/$bitcoinHostingMW
    LegacyFy26DirectProfitPerMWMillion=($bitcoinHostingFY26Revenue-$bitcoinHostingFY26ServiceCosts)/$bitcoinHostingMW
} | Format-List

foreach ($outcome in $outcomes) {
    if ($outcome.Id -eq 'E') { continue }
    $revenueP5 = $outcome.P5Core + $outcome.P5Cloud
    $revenueP10 = $outcome.P10Core + $outcome.P10Cloud
    [pscustomobject]@{
        Id=$outcome.Id; P5Revenue=$revenueP5; P10Revenue=$revenueP10
        P5CagrPct=[decimal]::Round(100*(Get-Cagr $consolidatedTtmBillion $revenueP5 5),1)
        P10CagrPct=[decimal]::Round(100*(Get-Cagr $consolidatedTtmBillion $revenueP10 10),1)
        P5ToP10CagrPct=[decimal]::Round(100*(Get-Cagr $revenueP5 $revenueP10 5),1)
        P5CoreCagrPct=[decimal]::Round(100*(Get-Cagr $coreTtmBillion $outcome.P5Core 5),1)
        P10CoreCagrPct=[decimal]::Round(100*(Get-Cagr $coreTtmBillion $outcome.P10Core 10),1)
        P5RecurringComparisonCagrPct=[decimal]::Round(100*(Get-Cagr $recurringComparisonTtmBillion $outcome.P5Core 5),1)
        P10SharePct=[decimal]::Round(100*$outcome.P10GW/$marketP10GW,2)
    } | Format-List
}

[pscustomobject]@{
    UndrawnCommittedCreditMillion=$revolver-$drawn-$lettersOfCredit
    QuarterDebtPlusNewIssueMillion=$debtAtQuarter+$newNotes
    NewIssueProceedsBeforeFeesMillion=$newNotes*$newNotePrice
    NewIssueAnnualCouponMillion=$newNotes*$newCoupon
    NewIssueGrossProceedsLessEscrowMillion=$newNotes*$newNotePrice-$noteEscrow
    QuarterEbitToExpense=[decimal]-62.379/$reportedInterestExpenseQ
    QuarterEbitToExpensePlusCapitalized=[decimal]-62.379/($reportedInterestExpenseQ+$capitalizedInterestQ)
    AwardAndGrossWarrantShareCount=$basicShares+$RSUs+$PSUs+$warrants
    GrossIfConvertedAndExercisedShares=$basicShares+$RSUs+$PSUs+$warrants+$convertibleShares+$conditionalPreferredResidual
    EndFY24BasicShares=$issuedFY24-$treasuryFY24
    FY25BuybackAverageDollars=$buybackSpend/$buybackShares
    CashOutsideTopCo2Million=$quarterCash-$projectHoldCoCash
    LegacyPlusHpcBaseRentTTMMillion=$baseRental.TTM+$legacy.TTM
    CoreReportedTTMMillion=$consolidated.TTM-$cloud.TTM
    ProbabilitySum=$probabilitySum
} | Format-List
