# USD millions and millions of shares unless otherwise specified.
# Sources: Walmart FY26 Form 10-K statements and Notes 3 and 11, and FY27 Q3 Form 10-Q statements and Notes 2 and 10 (see research).
$annual = [ordered]@{
    Revenue = [decimal[]]@(713163,680985,648125)
    NetSales = [decimal[]]@(706413,674538,642637)
    EBIT = [decimal[]]@(29825,29348,27012)
    ConsolidatedNetIncome = [decimal[]]@(22270,20157,16270)
    ParentNetIncome = [decimal[]]@(21893,19436,15511)
    DA = [decimal[]]@(14203,12973,11853)
    Capex = [decimal[]]@(26642,23783,20606)
    ReceivablesCash = [decimal[]]@(-1136,-1106,-797)
    InventoryCash = [decimal[]]@(-1443,-2755,2017)
    PayablesCash = [decimal[]]@(1611,3228,2515)
    AccruedLiabilitiesCash = [decimal[]]@(1607,379,-1324)
    CFOTaxesPayableCash = [decimal[]]@(113,435,-468)
    CFO = [decimal[]]@(41565,36443,35726)
    BusinessAcquisitions = [decimal[]]@(53,1896,9)
    OtherInvestingOutflow = [decimal[]]@(688,212,922)
    ProceedsPPEDisposals = [decimal[]]@(106,432,250)
    ProceedsStrategicDisposals = [decimal[]]@(927,4080,0)
    SBCExpense = [decimal[]]@(3603,2769,2093)
    DebtInterest = [decimal[]]@(2318,2249,2259)
    FinanceLeaseInterest = [decimal[]]@(481,479,424)
}
$nineMonth = @{
    Revenue = [decimal[]]@(554523,522507)
    NetSales = [decimal[]]@(548541,517500)
    EBIT = [decimal[]]@(24646,21117)
    ConsolidatedNetIncome = [decimal[]]@(17114,17878)
    ParentNetIncome = [decimal[]]@(16641,17656)
    DA = [decimal[]]@(11763,10462)
    Capex = [decimal[]]@(22621,18627)
    ReceivablesCash = [decimal[]]@(-1749,-2128)
    InventoryCash = [decimal[]]@(-11898,-8221)
    PayablesCash = [decimal[]]@(8842,7277)
    AccruedLiabilitiesCash = [decimal[]]@(1179,894)
    CFOTaxesPayableCash = [decimal[]]@(-283,127)
    CFO = [decimal[]]@(29436,27452)
    BusinessAcquisitions = [decimal[]]@(998,44)
    OtherInvestingOutflow = [decimal[]]@(308,1227)
    ProceedsPPEDisposals = [decimal[]]@(163,69)
    ProceedsStrategicDisposals = [decimal[]]@(115,799)
    DebtInterest = [decimal[]]@(1359,1733)
    FinanceLeaseInterest = [decimal[]]@(377,357)
}
[decimal]$latestBasicShares = 7918.469898
[decimal]$quarterlyIncrementalDilution = 21
[decimal[]]$balanceDebt = @(12277,3221,41962)
[decimal]$cash = 13432
[decimal]$potentiallyRestrictedCash = 6000
[decimal]$undrawnRevolvers = 15000

$ErrorActionPreference = 'Stop'
[decimal]$check = 121 / ([decimal]1.1 * [decimal]1.1)
if ($check -ne 100) { throw 'Decimal arithmetic check failed.' }

$columns = [ordered]@{ LTM = @{}; FY26 = @{}; FY25 = @{}; FY24 = @{} }
foreach ($line in $annual.Keys) {
    $columns.FY26[$line] = $annual[$line][0]
    $columns.FY25[$line] = $annual[$line][1]
    $columns.FY24[$line] = $annual[$line][2]
    if ($nineMonth.ContainsKey($line)) {
        $columns.LTM[$line] = $annual[$line][0] + $nineMonth[$line][0] - $nineMonth[$line][1]
    }
}
foreach ($data in $columns.Values) {
    $data.WorkingCapitalInvestment = -($data.ReceivablesCash + $data.InventoryCash + $data.PayablesCash + $data.AccruedLiabilitiesCash)
    $data.CFOLessCapex = $data.CFO - $data.Capex
    $data.EBITMarginPct = $data.EBIT / $data.Revenue * 100
    $data.GrossInterestCoverage = $data.EBIT / ($data.DebtInterest + $data.FinanceLeaseInterest)
}
foreach ($line in ($annual.Keys + @('WorkingCapitalInvestment','CFOLessCapex','EBITMarginPct','GrossInterestCoverage'))) {
    [pscustomobject]@{
        Line = $line
        LTM = $columns.LTM[$line]
        FY26 = $columns.FY26[$line]
        FY25 = $columns.FY25[$line]
        FY24 = $columns.FY24[$line]
    }
}
[pscustomobject]@{
    DilutedSharesProxy = $latestBasicShares + $quarterlyIncrementalDilution
    GrossDebtExcludingLeases = $balanceDebt[0] + $balanceDebt[1] + $balanceDebt[2]
    NetDebtExcludingLeases = $balanceDebt[0] + $balanceDebt[1] + $balanceDebt[2] - $cash
    CashAndUndrawnRevolvers = $cash + $undrawnRevolvers
    CashAndUndrawnLessPotentiallyRestrictedCash = $cash + $undrawnRevolvers - $potentiallyRestrictedCash
}

