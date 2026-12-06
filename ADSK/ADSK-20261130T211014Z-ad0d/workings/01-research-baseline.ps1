$ErrorActionPreference = 'Stop'

# Column order: FY26, FY25, FY24, nine months FY27, nine months FY26, FY23.
# Sources: FY26 10-K Item 8, Q3 FY27 10-Q Part I Item 1, FY25 10-K Item 8.
# U.S. dollars in millions, except share counts in millions.
$inputs = [ordered]@{
    Revenue                 = 7206, 6131, 5497, 6140, 5249, 5005
    GrossProfit             = 6556, 5553, 4986, 5585, 4765, 4525
    OperatingIncome         = 1578, 1354, 1128, 1691, 1147, 989
    PretaxIncome            = 1603, 1384, 1136, 1715, 1158, 946
    IncomeTaxExpense        = 479, 272, 230, 169, 350, 123
    NetIncome               = 1124, 1112, 906, 1546, 808, 823
    ResearchAndDevelopment  = 1643, 1485, 1373, 1384, 1223, 1219
    DepAmortAccretion       = 195, 180, 139, 190, 145, 150
    StockCompensation       = 788, 683, 703, 525, 607, 657
    CommissionAmortization  = 536, 212, 140, 520, 364, 138
    RestructuringExpense    = 216, 15, 0, 30, 116, 0
    AccountsReceivableCF    = -431, -132, 86, 520, 202, -247
    PrepaidAndOtherAssetsCF = -1051, -488, -256, -454, -819, -182
    PayablesAndOtherLiabCF  = 455, 238, 27, -342, 95, 36
    DeferredRevenueCF       = 555, -134, -316, -517, -286, 798
    AccruedIncomeTaxCF      = -29, 58, 8, 48, 50, 149
    OperatingCashFlow       = 2452, 1607, 1313, 1986, 1463, 2071
    CapitalExpenditures     = 43, 40, 31, 44, 26, 40
    PurchasedIntangibles    = 33, 62, 30, 96, 27, 6
    AcquisitionsNetOfCash   = 0, 825, 70, 3584, 0, 96
    StrategicInvestments    = 216, 22, 27, 14, 9, $null
    BuybacksCash            = 1402, 852, 795, 1251, 1071, 1101
    EquityAwardTaxCash      = 289, 256, 187, 189, 238, 160
    DilutedWeightedShares   = 215, 217, 216, 211, 215, 218
}

# Cloud arrangement gross capitalized cost balances. Changes are not cash additions.
$grossCloudCosts = @{ Oct26 = 403; Oct25 = 371; Jan26 = 380; Jan25 = 327; Jan24 = 254; Jan23 = 190 }
$latestBasicShares = [decimal]208
$latestQuarterDilutiveEffect = [decimal]1
$q3DiscreteTaxBenefit = [decimal]105
$fy26CumulativeEspCorrection = [decimal]54

# Q3 FY27 10-Q balance sheet and Note 11, latest filed date October 31, 2026.
$cash = [decimal]1677
$currentMarketable = [decimal]36
$longTermMarketable = [decimal]188
$paperPrincipal = [decimal]1000
$paperCarrying = [decimal]993
$currentNotesCarrying = [decimal]499
$longTermNotesCarrying = [decimal]2977
$notes = @(
    [pscustomobject]@{ Maturity = '2027-06-15'; Principal = [decimal]500; Coupon = [decimal]0.0350; FairValue = [decimal]496 }
    [pscustomobject]@{ Maturity = '2029-09-15'; Principal = [decimal]500; Coupon = [decimal]0.0505; FairValue = [decimal]498 }
    [pscustomobject]@{ Maturity = '2030-01-15'; Principal = [decimal]500; Coupon = [decimal]0.0285; FairValue = [decimal]463 }
    [pscustomobject]@{ Maturity = '2031-12-15'; Principal = [decimal]1000; Coupon = [decimal]0.0240; FairValue = [decimal]859 }
    [pscustomobject]@{ Maturity = '2033-09-15'; Principal = [decimal]500; Coupon = [decimal]0.0565; FairValue = [decimal]497 }
    [pscustomobject]@{ Maturity = '2035-06-15'; Principal = [decimal]500; Coupon = [decimal]0.0530; FairValue = [decimal]477 }
)
$maintainXNetCashPrice = [decimal]3538
$maintainXGoodwill = [decimal]3120
$maintainXGrossConsideration = [decimal]3660

$discountFactor = [decimal]1
for ($year = 0; $year -lt 2; $year++) {
    $discountFactor *= [decimal]1.10
}
$testPresentValue = [decimal]::Round(([decimal]100 / $discountFactor), 6)
if ($testPresentValue -ne [decimal]82.644628) { throw 'Decimal arithmetic check failed.' }
Write-Output "Decimal check: 100 divided by 1.10 twice = $testPresentValue"

$periods = [ordered]@{ LTM = [ordered]@{}; FY26 = [ordered]@{}; FY25 = [ordered]@{}; FY24 = [ordered]@{}; FY23 = [ordered]@{} }
foreach ($entry in $inputs.GetEnumerator()) {
    $v = $entry.Value
    $interimWeight = [decimal]1
    if ($entry.Key -eq 'DilutedWeightedShares') { $interimWeight = [decimal]0.75 }
    $periods.LTM[$entry.Key] = [decimal]$v[0] + $interimWeight * ([decimal]$v[3] - [decimal]$v[4])
    $periods.FY26[$entry.Key] = [decimal]$v[0]
    $periods.FY25[$entry.Key] = [decimal]$v[1]
    $periods.FY24[$entry.Key] = [decimal]$v[2]
    $periods.FY23[$entry.Key] = $v[5]
}

foreach ($entry in $periods.GetEnumerator()) {
    $p = $entry.Value
    $p.WorkingCapitalInvestmentExTax = -($p.AccountsReceivableCF + $p.PrepaidAndOtherAssetsCF + $p.PayablesAndOtherLiabCF + $p.DeferredRevenueCF)
    $p.WorkingCapitalInvestmentInclTax = $p.WorkingCapitalInvestmentExTax - $p.AccruedIncomeTaxCF
    $p.FreeCashFlow = $p.OperatingCashFlow - $p.CapitalExpenditures
    $p.FreeCashFlowLessPurchasedIntangibles = $p.FreeCashFlow - $p.PurchasedIntangibles
    $p.GrossMarginPct = [decimal]::Round(100 * [decimal]$p.GrossProfit / $p.Revenue, 2)
    $p.OperatingMarginPct = [decimal]::Round(100 * [decimal]$p.OperatingIncome / $p.Revenue, 2)
    $p.StockCompPct = [decimal]::Round(100 * [decimal]$p.StockCompensation / $p.Revenue, 2)
    $p.EffectiveTaxPct = [decimal]::Round(100 * [decimal]$p.IncomeTaxExpense / $p.PretaxIncome, 2)
}
$periods.LTM.CloudGrossBalanceChange = [decimal]$grossCloudCosts.Oct26 - $grossCloudCosts.Oct25
$periods.FY26.CloudGrossBalanceChange = [decimal]$grossCloudCosts.Jan26 - $grossCloudCosts.Jan25
$periods.FY25.CloudGrossBalanceChange = [decimal]$grossCloudCosts.Jan25 - $grossCloudCosts.Jan24
$periods.FY24.CloudGrossBalanceChange = [decimal]$grossCloudCosts.Jan24 - $grossCloudCosts.Jan23

$rows = foreach ($name in $periods.LTM.Keys) {
    [pscustomobject]@{ Line = $name; LTM = $periods.LTM[$name]; FY26 = $periods.FY26[$name]; FY25 = $periods.FY25[$name]; FY24 = $periods.FY24[$name]; FY23 = $periods.FY23[$name] }
}
$rows | Format-Table -AutoSize | Out-String | Write-Output

$principal = $paperPrincipal
$bondFairValue = [decimal]0
$annualBondCoupons = [decimal]0
foreach ($note in $notes) {
    $principal += $note.Principal
    $bondFairValue += $note.FairValue
    $annualBondCoupons += $note.Principal * $note.Coupon
}
$liquidity = $cash + $currentMarketable + $longTermMarketable
$carryingDebt = $paperCarrying + $currentNotesCarrying + $longTermNotesCarrying
[pscustomobject]@{
    EstimatedCurrentDilutedShares = $latestBasicShares + $latestQuarterDilutiveEffect
    CarryingDebt                   = $carryingDebt
    PrincipalDebt                  = $principal
    CashAndMarketableSecurities    = $liquidity
    PrincipalNetDebt               = $principal - $liquidity
    CarryingNetDebt                = $carryingDebt - $liquidity
    SeniorNotesFairValue           = $bondFairValue
    AnnualSeniorNotesCoupons       = $annualBondCoupons
    MaintainXGoodwillPct           = [decimal]::Round(100 * $maintainXGoodwill / $maintainXGrossConsideration, 2)
    OtherAcquisitionCash           = $periods.LTM.AcquisitionsNetOfCash - $maintainXNetCashPrice
    LTMNetIncomeLessQ3TaxBenefit   = $periods.LTM.NetIncome - $q3DiscreteTaxBenefit
    LTMOperatingIncomeExRestruct   = $periods.LTM.OperatingIncome + $periods.LTM.RestructuringExpense
    FY26OperatingIncomeExSpecific  = $periods.FY26.OperatingIncome + $periods.FY26.RestructuringExpense + $fy26CumulativeEspCorrection
    FY25OperatingIncomeExRestruct  = $periods.FY25.OperatingIncome + $periods.FY25.RestructuringExpense
} | Format-List | Out-String | Write-Output
