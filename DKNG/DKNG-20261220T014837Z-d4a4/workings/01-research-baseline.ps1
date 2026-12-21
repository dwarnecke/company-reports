$ErrorActionPreference = 'Stop'

# Source amounts in USD thousands unless noted. DKNG FY25 10-K, statements of
# operations and cash flows and Item 7; Q3 FY26 10-Q, same and Notes 5 and 8.
$periods = [ordered]@{
    FY2025 = @{
        Revenue=6054525; EBIT=-15817; NetIncome=3710; DA=275488; PPE=15352
        Receivables=-57695; Prepaid=-16423; Payables=132182; SBC=339311
        Software=131154; Licenses=7956; Acquisitions=16381; AcquisitionEquity=28708
        CFO=662855; CashInterest=27881; Transaction=13213; Litigation=0; Advocacy=2000
        WarrantGain=4747; DebtGain=0; Sports=3827091; Casino=1804613; Other=422821; GamingTax=2110590
    }
    FY2024 = @{
        Revenue=4767699; EBIT=-608999; NetIncome=-507285; DA=270854; PPE=10176
        Receivables=-10116; Prepaid=-26266; Payables=-18200; SBC=381367
        Software=95698; Licenses=14983; Acquisitions=441487; AcquisitionEquity=376702
        CFO=417767; CashInterest=0; Transaction=26386; Litigation=81246; Advocacy=16049
        WarrantGain=-4945; DebtGain=0; Sports=2902857; Casino=1507808; Other=357034; GamingTax=1658114
    }
    FY2023 = @{
        Revenue=3665393; EBIT=-789225; NetIncome=-802142; DA=201920; PPE=20902
        Receivables=3558; Prepaid=2451; Payables=103593; SBC=398463
        Software=80378; Licenses=12105; Acquisitions=0; AcquisitionEquity=0
        CFO=-1751; CashInterest=0; Transaction=3060; Litigation=34500; Advocacy=0
        WarrantGain=-57543; DebtGain=0; Sports=2106403; Casino=1216749; Other=342241; GamingTax=1235272
    }
    NineMonths2025 = @{
        Revenue=4065332; EBIT=-167577; NetIncome=-132716; DA=201486; PPE=11396
        Receivables=-17673; Prepaid=-25097; Payables=54988; SBC=236020
        Software=93432; Licenses=4343; Acquisitions=0; AcquisitionEquity=0
        CFO=342382; CashInterest=18630; Transaction=6860; Litigation=0; Advocacy=0
        WarrantGain=877; DebtGain=0; Sports=2475948; Casino=1304431; Other=284953; GamingTax=1440781
    }
    NineMonths2026 = @{
        Revenue=4418374; EBIT=-555456; NetIncome=-515260; DA=229383; PPE=55431
        Receivables=13797; Prepaid=-18092; Payables=127675; SBC=233794
        Software=113460; Licenses=2068; Acquisitions=0; AcquisitionEquity=0
        CFO=63026; CashInterest=29602; Transaction=0; Litigation=0; Advocacy=59063
        WarrantGain=0; DebtGain=18556; Sports=2770062; Casino=1384153; Other=264159; GamingTax=1609036
    }
}
$latestClassAShares = 498.291090
$outstandingOptions = 15.447
$averageOptionStrike = 10.34
$timeBasedRSUs = 18.190
$performanceRSUs = 13.288
$longTermRSUs = 0.162
$septemberCash = 1100.921
$revolverAvailable = 738.1
$revolverCommitment = 750.0
$springingThreshold = 0.40
$termB1 = 591.0
$termB2 = 700.0
$convertible = 945.0
$termB1Rate = 0.0554
$termB2Rate = 0.0567
$principalDue2028 = 958.0
$aircraftContractPrice = 25.5
$investedCapitalInputs = [ordered]@{
    FY2023 = @{ Debt=1265.0; Equity=840.306; Cash=1270.503 }
    FY2024 = @{ Debt=1265.0; Equity=1010.626; Cash=788.287 }
    FY2025 = @{ Debt=1860.5; Equity=631.461; Cash=1127.545 }
    September2026 = @{ Debt=2236.0; Equity=179.636; Cash=1100.921 }
}

$ttm = @{}
foreach ($line in $periods.FY2025.Keys) {
    $ttm[$line] = $periods.FY2025[$line] + $periods.NineMonths2026[$line] - $periods.NineMonths2025[$line]
}
$displayPeriods = [ordered]@{ TTM=$ttm; FY2025=$periods.FY2025; FY2024=$periods.FY2024; FY2023=$periods.FY2023 }
$lines = @('Revenue','EBIT','NetIncome','DA','PPE','CoreWCInvestment','SBC','Software',
    'Licenses','Acquisitions','AcquisitionEquity','CFO','CashInterest','Transaction',
    'Litigation','Advocacy','WarrantGain','DebtGain','Sports','Casino','Other','GamingTax','CFOlessCoreCapex')
foreach ($data in $displayPeriods.Values) {
    $data.CoreWCInvestment = -($data.Receivables + $data.Prepaid + $data.Payables)
    $data.CFOlessCoreCapex = $data.CFO - $data.PPE - $data.Software - $data.Licenses
}
$financialRows = foreach ($line in $lines) {
    $row = [ordered]@{ Line=$line }
    foreach ($period in $displayPeriods.Keys) {
        $row[$period] = $displayPeriods[$period][$line] / 1000
    }
    [pscustomobject]$row
}
$financialRows | Format-Table -AutoSize | Out-String -Width 130

$runRateInterest = $termB1*$termB1Rate + $termB2*$termB2Rate
$grossDebt = $termB1 + $termB2 + $convertible
$capital = @{}
foreach ($period in $investedCapitalInputs.Keys) {
    $inputCapital = $investedCapitalInputs[$period]
    $capital[$period] = $inputCapital.Debt + $inputCapital.Equity - $inputCapital.Cash
}
[pscustomobject][ordered]@{
    DilutedGrossClassASharesM = $latestClassAShares + $outstandingOptions + $timeBasedRSUs + $performanceRSUs + $longTermRSUs
    GrossOptionExerciseProceedsM = $outstandingOptions * $averageOptionStrike
    NetDebtM = $grossDebt - $septemberCash
    CashPlusAvailableRevolverM = $septemberCash + $revolverAvailable
    RevolverSpringTestAboveM = $revolverCommitment * $springingThreshold
    CashBefore2028AmortizationAndOperationsLess2028PrincipalM = $septemberCash - $principalDue2028
    RunRateTermInterestM = $runRateInterest
    TTM_EBIT_OverRunRateInterest = $ttm.EBIT / 1000 / $runRateInterest
    TTM_EBITDA_IncludingSBC_OverRunRateInterest = ($ttm.EBIT + $ttm.DA) / 1000 / $runRateInterest
    CorePropertyCapexExAircraftApproxM = $ttm.PPE / 1000 - $aircraftContractPrice
    FY2024_PretaxReturnOnAverageCapitalPct = 100 * ($periods.FY2024.EBIT / 1000) / (($capital.FY2023 + $capital.FY2024) / 2)
    FY2025_PretaxReturnOnAverageCapitalPct = 100 * ($periods.FY2025.EBIT / 1000) / (($capital.FY2024 + $capital.FY2025) / 2)
    TTM_PretaxReturnOnApproxAverageCapitalPct = 100 * ($ttm.EBIT / 1000) / (($capital.FY2025 + $capital.September2026) / 2)
} | Format-List | Out-String -Width 130
