# Inputs are USD millions. Columns: FY23, FY24, FY25, 9M25, 9M26.
# Final prospectus, Form 424B4 accession 0001628280-26-074944, F-8, F-13 and Notes 2, 7, 15.
$inputs = [ordered]@{
    Revenue                      = 41, 386, 4585, 2545, 33242
    Consumption                  = 39, 288, 3796, 2125, 26306
    Subscription                 = 2, 98, 789, 420, 6936
    Compute                      = 433, 2522, 7326, 4381, 18808
    OperatingIncome              = -551, -2980, -8060, -5224, -1260
    NetIncome                    = -1531, -8309, -41965, -25107, -104039
    DandA                        = 3, 21, 40, 24, 250
    CashCapex                    = 2, 15, 131, 111, 925
    LeaseAndEquipmentPrepayments = 0, 0, 54, 51, 1955
    OtherInvestingOutflow        = 0, 7, 23, 23, 248
    AcquisitionConsideration     = 0, 0, 171, 0, 589
    SBC_CashFlow                 = 29, 192, 1158, 584, 3255
    SBC_IncomeStatement          = 29, 192, 1165, 591, 3255
    ReceivablesCF                = -10, -90, -834, -500, -7076
    PrepaidAndOtherAssetsCF       = -1253, -3190, 1771, 779, 1435
    PayablesAndOtherLiabilitiesCF = 84, 222, 2079, 1867, 4377
    DeferredRevenueCF            = 7, 21, 241, 194, 1702
    OperatingCashFlow            = -1627, -5692, -2637, -2024, 6569
    BartzExpense                 = 0, 0, 1500, 1500, 0
    NotesAndSafeNoncashLoss      = 1045, 5434, 34308, 20107, 94324
    OtherInstrumentNoncashLoss  = 0, 0, 0, 0, 10277
    InterestIncome           = 69, 106, 431, 239, 2359
    DonationMatchingCFAddback    = 0, 0, 541, 0, 2086
}
if (([decimal]121 / [decimal]100) -ne [decimal]1.21) { throw 'Decimal check failed' }
$workingCapital = @()
for ($i = 0; $i -lt 5; $i++) {
    $workingCapital += -([decimal]$inputs.ReceivablesCF[$i] + [decimal]$inputs.PrepaidAndOtherAssetsCF[$i] +
        [decimal]$inputs.PayablesAndOtherLiabilitiesCF[$i] + [decimal]$inputs.DeferredRevenueCF[$i])
}
$inputs['WorkingCapitalInvestment'] = $workingCapital
$ltmRevenue = [decimal]$inputs.Revenue[2] + [decimal]$inputs.Revenue[4] - [decimal]$inputs.Revenue[3]
$rows = foreach ($entry in $inputs.GetEnumerator()) {
    $values = [decimal[]]$entry.Value
    [pscustomobject]@{
        Line = $entry.Key
        LTM = $values[2] + $values[4] - $values[3]
        FY25 = $values[2]
        FY24 = $values[1]
        FY23 = $values[0]
    }
}
$rows | Format-Table -AutoSize
'Operating margin, LTM: {0:P2}' -f (([decimal]$rows[4].LTM) / $ltmRevenue)
'9M26 YoY revenue growth: {0:P1}' -f (([decimal]$inputs.Revenue[4] / [decimal]$inputs.Revenue[3]) - 1)
'Cash-flow-statement SBC is the cash flow reconciliation line; the income statement has a noncash $7m repurchase-related difference in 2025.'
'Acquisition consideration is a transaction value, not additive to capex, investing outflows or net cash payments.'

