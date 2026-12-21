# UTC and currency assumptions are in the companion refutation. All financial amounts below are USD millions.
# S&P Global Market Intelligence via Simply Wall St, figures last confirmed December 15, 2026.
# MarketScreener's Projected Income Statement provides the same annual series at higher sales
# precision and provides EBIT, interest, and the separately sampled fourth-quarter estimates.
$consensus = @{
    2026 = @{ Revenue=[decimal]43.15; Net=[decimal]-441.9; EPS=[decimal]-3.33; EBIT=[decimal]-447.5; Interest=[decimal]-1.498 }
    2027 = @{ Revenue=[decimal]87.21; Net=[decimal]-442.9; EPS=[decimal]-3.00; EBIT=[decimal]-444.1; Interest=[decimal]-5.322 }
    2028 = @{ Revenue=[decimal]218.0; Net=[decimal]-354.3; EPS=[decimal]-2.25; EBIT=[decimal]-338.5; Interest=[decimal]-4.201 }
}
$fourthQuarter = @{
    2026 = @{ Revenue=[decimal]13.73; Net=[decimal]-111.9; EBIT=[decimal]-115; Interest=[decimal]-1.325 }
    2027 = @{ Revenue=[decimal]33.23; Net=[decimal]-107.1; EBIT=[decimal]-106; Interest=[decimal]-2.05 }
}
$forecast=Get-Content -Raw (Join-Path $PSScriptRoot '03-refute-recomputed.json') | ConvertFrom-Json
$shares=[decimal]$forecast.Shares
$anchor=[datetime]'2026-12-16'
$centuryClose=[datetime]'2026-12-31'
$fullFirstQuarterLength=[decimal]($centuryClose-[datetime]'2026-09-30').Days
$firstStub=[decimal]($centuryClose-$anchor).Days/$fullFirstQuarterLength
$thirdStub=[decimal]($anchor.AddYears(2)-$centuryClose.AddYears(1)).Days/[decimal]366
function Rebase([int]$year, [string]$line) {
    if ($year -eq 1) {
        return $consensus[2027][$line]+($fourthQuarter[2026][$line]-$fourthQuarter[2027][$line])*$firstStub
    }
    return $consensus[2028][$line]*$thirdStub+$fourthQuarter[2027][$line]*$firstStub
}
$results=@(foreach ($year in 1,2) {
    $revenue=Rebase $year 'Revenue'
    $income=Rebase $year 'Net'
    $ebit=Rebase $year 'EBIT'
    $interest=Rebase $year 'Interest'
    $caseA=$forecast.Schedules.Corrected.A.Schedule[$year-1]
    $operatingWeight=[decimal]0
    $contributionRevenue=[decimal]0
    $contributionIncome=[decimal]0
    foreach ($case in $forecast.Cases) {
        if ($case.ID -in @('F','H')) { continue }
        $forecastRow=$forecast.Schedules.Corrected.($case.ID).Schedule[$year-1]
        $weight=[decimal]$case.probability
        $operatingWeight+=$weight
        $contributionRevenue+=$weight*[decimal]$forecastRow.Revenue
        $contributionIncome+=$weight*[decimal]$forecastRow.NI
    }
    $grossGap=$income-[decimal]$caseA.NI
    $scale=($revenue-[decimal]$caseA.Revenue)*([decimal]$caseA.NI/[decimal]$caseA.Revenue)
    $basis=($income-$ebit)-([decimal]$caseA.NI-[decimal]$caseA.EBIT)
    $interestBasis=$interest+[decimal]$caseA.Interest
    $margin=$grossGap-$scale-$basis
    if (($basis+$scale+$margin-$grossGap) -gt [decimal]0.000001 -or
        ($basis+$scale+$margin-$grossGap) -lt [decimal]-0.000001) { throw 'Consensus gap fails reconciliation' }
    [pscustomobject]@{
        Period=$year; ConsensusRevenue=$revenue; ConsensusNI=$income; ConsensusEPS=$income/$shares
        ModelOperatingMass=$operatingWeight; ModelKnownRevContribution=$contributionRevenue
        ModelKnownNIContribution=$contributionIncome; OperatingConditionalRevenue=$contributionRevenue/$operatingWeight
        OperatingConditionalNI=$contributionIncome/$operatingWeight; OperatingConditionalEPS=$contributionIncome/$operatingWeight/$shares
        ARevenue=[decimal]$caseA.Revenue; ANI=[decimal]$caseA.NI; AEPS=[decimal]$caseA.NI/$shares
        Gap=$grossGap; Basis=$basis; Scale=$scale; Margin=$margin; ConsensusEBIT=$ebit; ConsensusInterest=$interest
        ReportedInterestBasis=$interestBasis; UnclassifiedBelowEBITBasis=$basis-$interestBasis
    }
})
$results | ConvertTo-Json -Depth 4
