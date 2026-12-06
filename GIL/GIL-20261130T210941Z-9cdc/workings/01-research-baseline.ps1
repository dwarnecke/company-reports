$ErrorActionPreference = 'Stop'

# Filed Gildan inputs in thousands of USD; costs that use cash are positive.
# FY2025 40-F exhibits 99.1/99.2, FY2024 and FY2022 40-F financial statements,
# and September 2026 6-K exhibits 99.1/99.2, including the supplemental cash flow notes.
$periods = [ordered]@{
    FY2025 = [ordered]@{ Sales = 3619236; EBIT = 619938; ContinuingNetIncome = 393935; NetIncome = 398879; DA = 147566; PPandE = 106436; IntangibleCapex = 7371; WorkingCapital = 11177; TaxWorkingCapitalCashSource = 10578; SBC = 47951; CashAcquisitions = 122717; CashDispositions = 0; CFO = 606315; CompanyAdjustedEBIT = 778700 }
    FY2024 = [ordered]@{ Sales = 3270590; EBIT = 618239; ContinuingNetIncome = 400865; NetIncome = 400865; DA = 138202; PPandE = 145332; IntangibleCapex = 5020; WorkingCapital = 65921; TaxWorkingCapitalCashSource = 27588; SBC = 64529; CashAcquisitions = 0; CashDispositions = 0; CFO = 501388; CompanyAdjustedEBIT = 695600 }
    FY2023 = [ordered]@{ Sales = 3195911; EBIT = 643853; ContinuingNetIncome = 533580; NetIncome = 533580; DA = 121644; PPandE = 203289; IntangibleCapex = 4720; WorkingCapital = 84468; TaxWorkingCapitalCashSource = -4841; SBC = 26957; CashAcquisitions = 0; CashDispositions = 0; CFO = 546606; CompanyAdjustedEBIT = 552900 }
    FY2022 = [ordered]@{ Sales = 3240482; EBIT = 603385; ContinuingNetIncome = 541540; NetIncome = 541540; DA = 124926; PPandE = 239128; IntangibleCapex = 5426; WorkingCapital = 307094; TaxWorkingCapitalCashSource = $null; SBC = 32393; CashAcquisitions = 0; CashDispositions = 33543; CFO = 413488; CompanyAdjustedEBIT = $null }
    FY2021 = [ordered]@{ Sales = 2922570; EBIT = 651889; ContinuingNetIncome = 607183; NetIncome = 607183; DA = 135402; PPandE = 127457; IntangibleCapex = 2766; WorkingCapital = 96739; TaxWorkingCapitalCashSource = $null; SBC = 37659; CashAcquisitions = 163968; CashDispositions = 0; CFO = 617510; CompanyAdjustedEBIT = 591400 }
    NineMonths2026 = [ordered]@{ Sales = 4215067; EBIT = 528283; ContinuingNetIncome = 288474; NetIncome = 143626; DA = 179007; PPandE = 73463; IntangibleCapex = 5032; WorkingCapital = -100459; TaxWorkingCapitalCashSource = -44382; SBC = 29055; CashAcquisitions = 0; CashDispositions = -21945; CFO = 700630; CompanyAdjustedEBIT = 915400 }
    NineMonths2025 = [ordered]@{ Sales = 2540743; EBIT = 521245; ContinuingNetIncome = 342766; NetIncome = 342766; DA = 105072; PPandE = 77114; IntangibleCapex = 4771; WorkingCapital = 229504; TaxWorkingCapitalCashSource = 22264; SBC = 35978; CashAcquisitions = 0; CashDispositions = 0; CFO = 269903; CompanyAdjustedEBIT = 555700 }
}

# Q3 2026 6-K and supplementary 2025 pro forma revenue, in thousands of USD.
$q3Sales = [decimal]1466649
$q3Wholesale = [decimal]734770
$q3Retail = [decimal]731879
$nineMonthsWholesale = [decimal]2056215
$nineMonthsRetail = [decimal]2158852
$nineMonthsUS = [decimal]3836957
$q3ProFormaWholesale = [decimal]823400
$q3ProFormaRetail = [decimal]786800
$fy2025ProFormaWholesale = [decimal]3024900
$fy2025ProFormaRetail = [decimal]3064200
$q4ProFormaWholesale = [decimal]733700
$q4ProFormaRetail = [decimal]734100
$q3AdjustedEbit = [decimal]396200
$q3TariffRefund = [decimal]176900
$nineMonthsTariffRefund = [decimal]201500
$nineMonthsEDGF = [decimal]43700
$q3EDGF = [decimal]6200
$fy2026GuidanceLow = [decimal]5400000
$fy2026GuidanceHigh = [decimal]5500000

# Q3 2026 notes 7, 12 and 13 and MD&A sections 8.2, 8.5 and 8.7.
$debt = [decimal]3980813
$cash = [decimal]249908
$leases = [decimal]309027
$swapAdjustment = [decimal](-3900)
$haaProceeds = [decimal]490000
$termLoanRepaid = [decimal]500000
$observedShares = [decimal]185203126
$incrementalQuarterDilution = [decimal]33000
$outstandingOptions = [decimal]27999
$outstandingTreasuryRSUs = [decimal]1606456
$maturities = [ordered]@{
    'Short-term commercial paper' = @(390593)
    '2028' = @(106095, 141460, 600000)
    '2029' = @(353650, 300000)
    '2030' = @(247555, 600000)
    '2031' = @(141460)
    '2035' = @(600000)
}

# BEA NIPA table 2.4.5, FRED DCLORC1A027NBEA, in billions of USD.
$clothing2024 = [decimal]'529.730'
$clothing2025 = [decimal]'559.768'

function Get-TrailingValue([decimal]$priorYear, [decimal]$currentYtd, [decimal]$priorYtd) {
    $priorYear + $currentYtd - $priorYtd
}

if ((Get-TrailingValue 100 95 75) -ne [decimal]120) {
    throw 'Trailing-period arithmetic check failed.'
}
if ((Get-TrailingValue $periods.FY2025.Sales 0 $periods.NineMonths2025.Sales) -ne [decimal]1078493) {
    throw 'The fiscal 2025 fourth-quarter sales reconciliation failed.'
}

$trailing = [ordered]@{}
foreach ($line in $periods.FY2025.Keys) {
    $trailing[$line] = Get-TrailingValue $periods.FY2025[$line] $periods.NineMonths2026[$line] $periods.NineMonths2025[$line]
}

$financials = [ordered]@{ TTM = $trailing }
foreach ($period in $periods.Keys) {
    $financials[$period] = $periods[$period]
}

'Financial baseline in USD millions. Dispositions are net proceeds, so a negative amount is cash paid.'
foreach ($period in $financials.Keys) {
    "`n$period"
    $values = $financials[$period]
    foreach ($line in $values.Keys) {
        if ($null -ne $values[$line]) { '{0,-29} {1,12:N3}' -f $line, ([decimal]$values[$line] / [decimal]1000) }
    }
    $capex = [decimal]$values.PPandE + [decimal]$values.IntangibleCapex
    '{0,-29} {1,12:N3}' -f 'Gross capex', ($capex / [decimal]1000)
    '{0,-29} {1,12:N3}' -f 'CFO less gross capex', (([decimal]$values.CFO - $capex) / [decimal]1000)
    if ($null -ne $values.TaxWorkingCapitalCashSource) {
        $operatingWorkingCapital = [decimal]$values.WorkingCapital + [decimal]$values.TaxWorkingCapitalCashSource
        '{0,-29} {1,12:N3}' -f 'WC investment excl tax', ($operatingWorkingCapital / [decimal]1000)
    }
}

$q3ProFormaTotal = $q3ProFormaWholesale + $q3ProFormaRetail
$fy2025ProForma = $fy2025ProFormaWholesale + $fy2025ProFormaRetail
$q4ProForma = $q4ProFormaWholesale + $q4ProFormaRetail
$nineMonthsProForma = $fy2025ProForma - $q4ProForma
$q3EbitExRefund = $q3AdjustedEbit - $q3TariffRefund
$nineMonthsEbitExRefund = [decimal]$periods.NineMonths2026.CompanyAdjustedEBIT - $nineMonthsTariffRefund
$ttmEbitExRefund = $trailing.CompanyAdjustedEBIT - $nineMonthsTariffRefund
$continuingNetDebt = $debt - $cash
$postSaleNetDebt = $continuingNetDebt - $haaProceeds

"`nRevenue and EBIT comparisons"
'Q3 comparable growth: total {0:P2}, wholesale {1:P2}, retail {2:P2}' -f ($q3Sales / $q3ProFormaTotal - 1), ($q3Wholesale / $q3ProFormaWholesale - 1), ($q3Retail / $q3ProFormaRetail - 1)
'Nine-month comparable growth: total {0:P2}, wholesale {1:P2}, retail {2:P2}' -f ([decimal]$periods.NineMonths2026.Sales / $nineMonthsProForma - 1), ($nineMonthsWholesale / ($fy2025ProFormaWholesale - $q4ProFormaWholesale) - 1), ($nineMonthsRetail / ($fy2025ProFormaRetail - $q4ProFormaRetail) - 1)
'Nine-month US sales mix: {0:P2}' -f ($nineMonthsUS / [decimal]$periods.NineMonths2026.Sales)
'FY2026 guidance vs FY2025 pro forma: {0:P2} to {1:P2}' -f ($fy2026GuidanceLow / $fy2025ProForma - 1), ($fy2026GuidanceHigh / $fy2025ProForma - 1)
$q4GuidanceLow = $fy2026GuidanceLow - [decimal]$periods.NineMonths2026.Sales
$q4GuidanceHigh = $fy2026GuidanceHigh - [decimal]$periods.NineMonths2026.Sales
'Implied Q4 guidance in USD millions: {0:N3} to {1:N3} ({2:P2} to {3:P2} comparable)' -f ($q4GuidanceLow / 1000), ($q4GuidanceHigh / 1000), ($q4GuidanceLow / $q4ProForma - 1), ($q4GuidanceHigh / $q4ProForma - 1)
'Adjusted EBIT excluding refund in USD millions: Q3 {0:N1} ({1:P2}); nine months {2:N1} ({3:P2}); TTM {4:N1} ({5:P2})' -f ($q3EbitExRefund / 1000), ($q3EbitExRefund / $q3Sales), ($nineMonthsEbitExRefund / 1000), ($nineMonthsEbitExRefund / [decimal]$periods.NineMonths2026.Sales), ($ttmEbitExRefund / 1000), ($ttmEbitExRefund / $trailing.Sales)
'Adjusted EBIT excluding refund and EDGF in USD millions: Q3 {0:N1}; nine months {1:N1}; TTM {2:N1}' -f (($q3EbitExRefund - $q3EDGF) / 1000), (($nineMonthsEbitExRefund - $nineMonthsEDGF) / 1000), (($ttmEbitExRefund - $nineMonthsEDGF) / 1000)
'BEA nominal clothing and footwear spending growth: {0:P2}' -f ($clothing2025 / $clothing2024 - 1)

"`nDebt in USD millions, allowing only for the disclosed October sale and repayment"
'September continuing financial debt less cash: {0:N3}' -f ($continuingNetDebt / 1000)
'Post-sale gross financial debt: {0:N3}' -f (($debt - $termLoanRepaid) / 1000)
'Post-sale illustrative continuing cash: {0:N3}' -f (($cash + $haaProceeds - $termLoanRepaid) / 1000)
'Post-sale net financial debt: {0:N3}' -f ($postSaleNetDebt / 1000)
'Post-sale swap-adjusted net financial debt: {0:N3}' -f (($postSaleNetDebt + $swapAdjustment) / 1000)
'Post-sale swap-adjusted net debt including ongoing leases: {0:N3}' -f (($postSaleNetDebt + $swapAdjustment + $leases) / 1000)
$maturityTotal = [decimal]0
foreach ($bucket in $maturities.Keys) {
    $principal = [decimal]0
    foreach ($amount in $maturities[$bucket]) { $principal += [decimal]$amount }
    $maturityTotal += $principal
    '{0,-29} {1,12:N3}' -f $bucket, ($principal / 1000)
}
if ($maturityTotal -ne ($debt - $termLoanRepaid)) { throw 'Debt maturity reconciliation failed.' }

"`nNYSE common shares"
'Latest disclosed basic shares: {0:N0}' -f $observedShares
'Diluted proxy from quarterly incremental dilution: {0:N0}' -f ($observedShares + $incrementalQuarterDilution)
'Gross shares assuming exercise and vesting of all specifically disclosed awards: {0:N0}' -f ($observedShares + $outstandingOptions + $outstandingTreasuryRSUs)
