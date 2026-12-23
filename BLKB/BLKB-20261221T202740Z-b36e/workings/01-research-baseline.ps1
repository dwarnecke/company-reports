$ErrorActionPreference = 'Stop'

# Statement amounts in USD thousands, ordered FY25, FY24, FY23, 9M26, 9M25.
# Blackbaud FY25 10-K pp. 69-70, 106 and Q3 2026 10-Q pp. 4-5, 19.
$periods = @('FY25','FY24','FY23','9M26','9M25')
$statement = [ordered]@{
    Revenue                 = @(1128365,1154624,1107080,864378,833109)
    OperatingIncome         = @(190754,-271377,46353,173412,131612)
    NetIncome               = @(114970,-299524,3018,112565,78281)
    InterestExpense         = @(67970,55634,39922,49724,52130)
    InterestIncome          = @(7892,9846,8821,5850,5994)
    DepreciationAmortization= @(86215,121665,109487,62595,64652)
    StockCompCashFlow       = @(92910,104968,127762,67682,71079)
    OperatingCashFlow       = @(265550,295969,199634,284244,207540)
    PropertyCapex           = @(7767,7443,4685,7320,4805)
    CapitalizedDevelopment  = @(54236,59757,59443,38635,40268)
    CashAcquisitions        = @(700,0,13,0,0)
    CashBusinessDispositions= @(12235,1179,0,0,12235)
    OtherInvestingOutflows  = @(0,5029,250,8675,0)
    TreasuryCashInclExcise  = @(217152,418034,18831,129933,133338)
    EquityAwardTaxWithheld  = @(40403,56828,35867,25696,39669)
    Contractual             = @(721820,774540,740152,555949,538577)
    Transactional           = @(384341,353703,333016,292857,276829)
    OneTimeRevenue          = @(22204,26381,33912,15572,17703)
    ARCashImpact            = @(-938,4729,-3237,-817,-2422)
    PrepaidsOtherCashImpact = @(-4487,3193,16713,-8832,-9707)
    APCashImpact            = @(-23535,28336,-18576,11750,-3233)
    AccrualsOtherCashImpact = @(-10826,-12990,-29672,13242,2033)
    DeferredRevCashImpact   = @(9737,-1861,7209,12929,22991)
    EVERFICharge            = @(0,405360,0,0,0)
    SecurityIncidentExpense = @(3100,13700,53400,900,2800)
    WorkforceTransition     = @(0,0,0,8400,0)
    CapitalizedSoftwareImpairmentSeparate = @(0,0,0,1100,0)
    DCEverfiLeaseRelease    = @(24300,0,0,0,24300)
}

# Balance sheet capital inputs in USD millions, ending 2022, 2023, 2024 and 2025.
# FY23 and FY25 annual consolidated balance sheets. Debt at carrying amount.
$debtCarrying = @(859.043,779.664,1074.985,1109.697)
$equityBook = @(744.032,808.705,126.839,85.054)
$cashUnrestricted = @(31.691,31.251,67.628,38.914)
$illustrativeTaxRate = 0.25
$closeoutAddbacks = @(53.4,419.060,27.4)

# Dec. 1 8-K Items 1.01/2.03, 13D/A Item 5, Sep. 2026 10-Q cover/Notes 3, 5-7,
# and FY25 10-K Note 9. USD millions except share counts and rates.
$octoberBasicShares = 44978875
$blockSharesRetired = 8000000
$quarterlyTreasuryMethodIncrement = 693772
$quarterlyAntidilutiveShares = 794049
$revolverAfter = 633
$revolverCommitment = 700
$termSeptember = 755
$realEstateSeptember = 51.892
$supplierDebtSeptember = 13.802
$unrestrictedSeptember = 35.734
$blockPurchase = 414.160
$septemberRevolverRate = 0.0609
$leverageManagement = 3.1
$leverageCap = 3.75
$capitalFacilityQuarterlyAmortization = 5
$termPaymentsBeforeApr29 = 10
$yearEnd2023Shares = 53625440

$ttm = [ordered]@{}
foreach ($row in $statement.Keys) {
    $values = $statement[$row]
    $ttm[$row] = $values[0] + $values[3] - $values[4]
}
$wcInputs = @('ARCashImpact','PrepaidsOtherCashImpact','APCashImpact','AccrualsOtherCashImpact','DeferredRevCashImpact')
$workingCapital = for ($i = 0; $i -lt $periods.Count; $i++) {
    -($wcInputs | ForEach-Object { $statement[$_][$i] } | Measure-Object -Sum).Sum
}
$statement['WorkingCapitalInvestment'] = @($workingCapital)
$ttm['WorkingCapitalInvestment'] = $workingCapital[0] + $workingCapital[3] - $workingCapital[4]
$present = foreach ($key in $statement.Keys) {
    [pscustomobject][ordered]@{ Line=$key; TTM=$ttm[$key]/1000; FY25=$statement[$key][0]/1000; FY24=$statement[$key][1]/1000; FY23=$statement[$key][2]/1000; '9M26'=$statement[$key][3]/1000; '9M25'=$statement[$key][4]/1000 }
}
$present | Format-Table -AutoSize

$capital = for ($i=0; $i -lt $debtCarrying.Count; $i++) {
    $debtCarrying[$i] + $equityBook[$i] - $cashUnrestricted[$i]
}
$returns = foreach ($i in 0..2) {
    $averageCapital = ($capital[$i] + $capital[$i+1]) / 2
    $fyColumn = 2 - $i
    $ebit = $statement.OperatingIncome[$fyColumn] / 1000
    [pscustomobject]@{
        FiscalYear=2023+$i
        AverageInvestedCapital=[math]::Round($averageCapital,3)
        ReportedEBITROICPct=[math]::Round(100*$ebit*(1-$illustrativeTaxRate)/$averageCapital,2)
        EBITExSelectedItemsROICPct=[math]::Round(100*($ebit+$closeoutAddbacks[$i])*(1-$illustrativeTaxRate)/$averageCapital,2)
    }
}
$returns | Format-Table -AutoSize

$postBlockBasic = $octoberBasicShares - $blockSharesRetired
$grossPrincipalBridge = $revolverAfter + $termSeptember + $realEstateSeptember + $supplierDebtSeptember
$annualBlockInterestIllustration = $blockPurchase * $septemberRevolverRate
$ttmCompanyFCF = ($ttm.OperatingCashFlow - $ttm.PropertyCapex - $ttm.CapitalizedDevelopment)/1000
[pscustomobject][ordered]@{
    PostBlockBasic = $postBlockBasic
    CurrentDilutedProxy = $postBlockBasic + $quarterlyTreasuryMethodIncrement
    ExcludedQuarterlyAntidilutiveShares = $quarterlyAntidilutiveShares
    GrossPrincipalBridge = $grossPrincipalBridge
    NetPrincipalBridge = $grossPrincipalBridge - $unrestrictedSeptember
    RevolverAvailable = $revolverCommitment - $revolverAfter
    CashPlusRevolverMixedDates = $unrestrictedSeptember + $revolverCommitment - $revolverAfter
    ApproximateApril2029BankBalloon = $revolverAfter + $termSeptember - $capitalFacilityQuarterlyAmortization*$termPaymentsBeforeApr29
    MechanicalEBITDAHeadroomPct = [math]::Round(100*(1-$leverageManagement/$leverageCap),2)
    IncrementalAnnualInterestAtSeptRate = $annualBlockInterestIllustration
    TrailingGAAPEBITCoverage = $ttm.OperatingIncome/$ttm.InterestExpense
    MechanicalEBITCoverageIncludingBlock = ($ttm.OperatingIncome/1000)/($ttm.InterestExpense/1000+$annualBlockInterestIllustration)
    TrailingCompanyFCF = $ttmCompanyFCF
    FCFMinusSBC = $ttmCompanyFCF - $ttm.StockCompCashFlow/1000
    Sep26RevenueMixContractualPct = 100*$ttm.Contractual/$ttm.Revenue
    Sep26RevenueMixTransactionalPct = 100*$ttm.Transactional/$ttm.Revenue
    BasicShareDeclineSince2023Pct = 100*(1-$postBlockBasic/$yearEnd2023Shares)
    TrailingOperatingMarginPct = 100*$ttm.OperatingIncome/$ttm.Revenue
} | Format-List
