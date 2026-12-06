$ErrorActionPreference = 'Stop'

# NBIS research-stage baseline calculations.
# Currency: USD millions unless explicitly labelled RUB millions or shares.
# Sources:
# - Nebius Group 2025 Form 20-F, F-8 to F-11 and Note 15.
# - Nebius Group Q3 2026 interim financial statements, F-2 to F-8 and Notes 12-13.
# - Nebius Group 2024 Form 20-F, F-8 to F-10 (2022 as then presented).
# - Yandex 2021 Form 20-F, F-7 to F-9 (legacy group; RUB millions).

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { return $null }
    return ($Numerator / $Denominator) * [decimal]100
}

function Line([string]$Name, [decimal]$FY, [decimal]$CYTD, [decimal]$PYTD) {
    $ttm = $FY + $CYTD - $PYTD
    [pscustomobject]@{
        Line = $Name
        FY2025 = $FY
        NineMonths2026 = $CYTD
        NineMonths2025 = $PYTD
        TTM = $ttm
    }
}

# Required tool sanity check: exact decimal arithmetic.
$known = [decimal]100 + [decimal]30 - [decimal]20
if ($known -ne [decimal]110) { throw "Decimal arithmetic sanity check failed." }
Write-Output "Decimal sanity check: 100 + 30 - 20 = $known (expected 110)"

# Working-capital investment uses the owner-cash-flow sign convention:
# positive = cash invested; negative = working capital was a source of cash.
$wc2025CashEffect = [decimal](-714.6 - 17.8 - 29.0 + 1565.8 - 339.2 - 101.8)
$wc9m2026CashEffect = [decimal](-3333.9 - 119.0 - 116.4 + 7829.0 - 842.3 - 32.8)
$wc9m2025CashEffect = [decimal](-81.8 - 5.9 - 54.4 - 0.7 - 172.3 - 109.0)
$wc2025Investment = -$wc2025CashEffect
$wc9m2026Investment = -$wc9m2026CashEffect
$wc9m2025Investment = -$wc9m2025CashEffect

$baseline = @(
    Line 'Revenue' 529.8 1962.1 302.1
    Line 'Operating income / (loss)' -611.7 -253.5 -361.7
    Line 'Net income, continuing operations' 9.8 393.3 278.6
    Line 'Depreciation and amortization' 417.9 826.4 223.3
    Line 'Capital expenditures' 4066.0 15430.7 2010.0
    Line 'Working-capital investment' $wc2025Investment $wc9m2026Investment $wc9m2025Investment
    Line 'Share-based compensation' 83.2 196.5 58.3
)

Write-Output "`nTTM bridge (FY2025 + 9M2026 - 9M2025):"
$baseline | Format-Table -AutoSize | Out-String | Write-Output

$ttmRevenue = ($baseline | Where-Object Line -eq 'Revenue').TTM
Write-Output "TTM ratios:"
foreach ($row in $baseline | Where-Object Line -ne 'Revenue') {
    '{0}: {1:N2}%' -f $row.Line, (Pct $row.TTM $ttmRevenue) | Write-Output
}

# Five filed fiscal years. 2021 is the legacy Yandex group in RUB millions;
# 2022 is the continuing-business perimeter then presented and still included
# Toloka. The latest 2025 filing only supplies comparable retained-group figures
# for 2023-2025.
$wc2021CashEffectRUB = [decimal](-18011 - 22405 - 4756 + 22835 + 3806 + 304 - 194 - 11740 + 1711)
$wc2022CashEffect = [decimal](-2.7 - 17.9 + 13.0 + 0.8 - 5.0 + 1.8)
$wc2023CashEffect = [decimal](2.3 - 5.6 + 1.5 + 1.9 - 7.8 + 6.8)
$wc2024CashEffect = [decimal](-9.8 - 14.8 - 28.0 + 10.0 - 23.7 - 6.1)

$history = @(
    [pscustomobject]@{ Year=2021; Scope='Legacy Yandex; non-comparable'; Currency='RUBm'; Revenue=[decimal]356171; OperatingIncome=[decimal](-13277); NetIncome=[decimal](-14653); DA=[decimal]24111; Capex=[decimal]44621; WCInvestment=-$wc2021CashEffectRUB; SBC=[decimal]20829 }
    [pscustomobject]@{ Year=2022; Scope='Former continuing perimeter incl. Toloka; non-comparable'; Currency='USDm'; Revenue=[decimal]13.5; OperatingIncome=[decimal](-158.0); NetIncome=[decimal](-180.0); DA=[decimal]27.5; Capex=[decimal]14.6; WCInvestment=-$wc2022CashEffect; SBC=[decimal]9.6 }
    [pscustomobject]@{ Year=2023; Scope='Current retained group'; Currency='USDm'; Revenue=[decimal]9.8; OperatingIncome=[decimal](-285.7); NetIncome=[decimal](-299.0); DA=[decimal]29.3; Capex=[decimal]82.9; WCInvestment=-$wc2023CashEffect; SBC=[decimal]28.8 }
    [pscustomobject]@{ Year=2024; Scope='Current retained group'; Currency='USDm'; Revenue=[decimal]91.5; OperatingIncome=[decimal](-399.6); NetIncome=[decimal](-352.0); DA=[decimal]77.1; Capex=[decimal]807.5; WCInvestment=-$wc2024CashEffect; SBC=[decimal]54.5 }
    [pscustomobject]@{ Year=2025; Scope='Current retained group'; Currency='USDm'; Revenue=[decimal]529.8; OperatingIncome=[decimal](-611.7); NetIncome=[decimal]9.8; DA=[decimal]417.9; Capex=[decimal]4066.0; WCInvestment=$wc2025Investment; SBC=[decimal]83.2 }
)

$historyRatios = foreach ($h in $history) {
    [pscustomobject]@{
        Year = $h.Year
        Scope = $h.Scope
        OperatingMarginPct = Pct $h.OperatingIncome $h.Revenue
        NetMarginPct = Pct $h.NetIncome $h.Revenue
        DAPctRevenue = Pct $h.DA $h.Revenue
        CapexPctRevenue = Pct $h.Capex $h.Revenue
        WCInvestmentPctRevenue = Pct $h.WCInvestment $h.Revenue
        SBCPctRevenue = Pct $h.SBC $h.Revenue
    }
}
Write-Output "`nFive filed fiscal years of ratios (scope warnings are integral):"
$historyRatios | Format-Table Year,Scope,@{L='Op margin %';E={'{0:N2}' -f $_.OperatingMarginPct}},@{L='Net margin %';E={'{0:N2}' -f $_.NetMarginPct}},@{L='D&A/rev %';E={'{0:N2}' -f $_.DAPctRevenue}},@{L='Capex/rev %';E={'{0:N2}' -f $_.CapexPctRevenue}},@{L='WC inv/rev %';E={'{0:N2}' -f $_.WCInvestmentPctRevenue}},@{L='SBC/rev %';E={'{0:N2}' -f $_.SBCPctRevenue}} -AutoSize | Out-String | Write-Output

# Material TTM normalization flags; these are not automatically removed from a
# later model. They identify non-recurring or valuation-separate lines.
$ttmInvestmentRevaluationGain = [decimal]598.9 + [decimal]780.6 - [decimal]597.4
$ttmStrategicPartnershipRevenue = [decimal]0 + [decimal]409.1 - [decimal]0
$ttmInducedConversionExpense = [decimal]0 + [decimal]49.5 - [decimal]0
$ttmOneOffAndTransactionExpense = [decimal]45.7 + [decimal]62.1 - [decimal]0.4
Write-Output "`nTTM normalization flags (USDm):"
Write-Output ("Investment revaluation gain: 598.9 + 780.6 - 597.4 = {0:N1}" -f $ttmInvestmentRevaluationGain)
Write-Output ("Strategic-partnership revenue described as non-recurring in nature: 0 + 409.1 - 0 = {0:N1}" -f $ttmStrategicPartnershipRevenue)
Write-Output ("Induced conversion expense: 0 + 49.5 - 0 = {0:N1}" -f $ttmInducedConversionExpense)
Write-Output ("One-off restructuring plus acquisition/corporate-transaction expense: 45.7 + 62.1 - 0.4 = {0:N1}" -f $ttmOneOffAndTransactionExpense)

# Valuation-date share count.
$classA = [decimal]259597352
$classB = [decimal]33305053
$preFundedWarrant = [decimal]21065936
$unvestedRSUs = [decimal]5493478
$options = [decimal]6735333
$issuedCommon = $classA + $classB
$basicEquivalent = $issuedCommon + $preFundedWarrant
$conservativeDiluted = $basicEquivalent + $unvestedRSUs + $options
Write-Output "Share count:"
Write-Output ("Issued Class A + B: {0:N0}" -f $issuedCommon)
Write-Output ("Basic-equivalent incl. pre-funded warrant: {0:N0}" -f $basicEquivalent)
Write-Output ("Conservative diluted incl. all unvested RSUs and options: {0:N0}" -f $conservativeDiluted)

# Excess cash judgment and separately valued investments at September 30, 2026.
$cash = [decimal]7425.6
$restrictedCash = [decimal]1215.5
$minimumOperatingCash = [decimal]2000.0
$excessCash = $cash - $minimumOperatingCash
$nonMarketableInvestments = [decimal]1603.9
Write-Output "`nBalance-sheet classifications (USDm):"
Write-Output ("Unrestricted cash {0:N1} - minimum operating cash {1:N1} = excess cash {2:N1}" -f $cash,$minimumOperatingCash,$excessCash)
Write-Output ("Restricted cash excluded from excess assets: {0:N1}" -f $restrictedCash)
Write-Output ("Separately valued non-marketable investments: {0:N1}" -f $nonMarketableInvestments)

# Gross principal debt schedule at September 30, 2026.
$debt = @(
    [pscustomobject]@{ Instrument='2.00% notes'; Maturity='2029-06'; Principal=[decimal]105.0 }
    [pscustomobject]@{ Instrument='1.00% notes'; Maturity='2030-09'; Principal=[decimal]1818.4 }
    [pscustomobject]@{ Instrument='0.50% notes'; Maturity='2030-02'; Principal=[decimal]3795.0 }
    [pscustomobject]@{ Instrument='Term loan'; Maturity='2030-10'; Principal=[decimal]751.8 }
    [pscustomobject]@{ Instrument='3.00% notes'; Maturity='2031-06'; Principal=[decimal]109.4 }
    [pscustomobject]@{ Instrument='1.25% notes'; Maturity='2031-03'; Principal=[decimal]3105.0 }
    [pscustomobject]@{ Instrument='2.75% notes'; Maturity='2032-09'; Principal=[decimal]1818.4 }
    [pscustomobject]@{ Instrument='2.625% notes'; Maturity='2033-03'; Principal=[decimal]2100.0 }
    [pscustomobject]@{ Instrument='4.50% notes'; Maturity='2034-02'; Principal=[decimal]2875.0 }
)
$principalDebt = ($debt | Measure-Object Principal -Sum).Sum
Write-Output "`nGross principal debt schedule (USDm):"
$debt | Sort-Object Maturity | Format-Table -AutoSize | Out-String | Write-Output
Write-Output ("Total principal debt: {0:N1}" -f $principalDebt)
Write-Output "Reported carrying amount in Note 12: 14,162.8 (after unamortized accretion and issuance costs)."

# Directly comparable Q3 2026 operating margins from primary filings.  These are
# included only to establish current industry economics, not as forecast inputs.
$peerQuarter = @(
    [pscustomobject]@{ Company='AWS'; Revenue=[decimal]45984; OperatingIncome=[decimal]17773 }
    [pscustomobject]@{ Company='Google Cloud'; Revenue=[decimal]30709; OperatingIncome=[decimal]11121 }
    [pscustomobject]@{ Company='CoreWeave'; Revenue=[decimal]3661; OperatingIncome=[decimal]207 }
    [pscustomobject]@{ Company='Nebius Group'; Revenue=[decimal]980.7; OperatingIncome=[decimal]50.4 }
)
Write-Output "`nQ3 2026 peer operating margins from primary filings:"
$peerQuarter | ForEach-Object {
    [pscustomobject]@{
        Company = $_.Company
        RevenueUSDm = $_.Revenue
        OperatingIncomeUSDm = $_.OperatingIncome
        OperatingMarginPct = Pct $_.OperatingIncome $_.Revenue
    }
} | Format-Table Company,RevenueUSDm,OperatingIncomeUSDm,@{L='Operating margin %';E={'{0:N2}' -f $_.OperatingMarginPct}} -AutoSize | Out-String | Write-Output

# Reasonableness check for the operating-cash judgment: one quarter of Q3
# operating expense before D&A was cost of revenue + product development +
# SG&A.  This is conservative because it still includes non-cash SBC.
$q3CashOperatingCost = [decimal]219.7 + [decimal]118.6 + [decimal]237.4
$cashCoverageQuarters = $minimumOperatingCash / $q3CashOperatingCost
Write-Output ("Minimum operating cash coverage: 2,000.0 / (219.7 + 118.6 + 237.4) = {0:N2} Q3 pre-D&A expense quarters (conservatively including SBC)" -f $cashCoverageQuarters)
