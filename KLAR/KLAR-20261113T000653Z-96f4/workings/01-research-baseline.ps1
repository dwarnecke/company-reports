# Klarna (KLAR) research-stage baseline calculations.
# Units are USD millions unless stated otherwise. 2021 historical inputs are SEK millions.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required arithmetic sanity check before material calculations.
if (([decimal]1 + [decimal]2) -ne [decimal]3) { throw 'Decimal arithmetic sanity check failed.' }

# TTM bridge: FY2025 + H1 2026 - H1 2025.
$fy25 = [ordered]@{
    Revenue = [decimal]3509; NetIncome = [decimal]-273; CommonNetIncome = [decimal]-294
    DA = [decimal]125; Capex = [decimal]30; WorkingCapitalInvestment = [decimal]172
    SBC = [decimal]157
}
$h126 = [ordered]@{
    Revenue = [decimal]2054; NetIncome = [decimal]10; CommonNetIncome = [decimal]-1
    DA = [decimal]44; Capex = [decimal]16; WorkingCapitalInvestment = [decimal]-12
    SBC = [decimal]67
}
$h125 = [ordered]@{
    Revenue = [decimal]1524; NetIncome = [decimal]-152; CommonNetIncome = [decimal]-153
    DA = [decimal]77; Capex = [decimal]14; WorkingCapitalInvestment = [decimal]-165
    SBC = [decimal]85
}

# Historical ratios. Working-capital investment is positive when cash is absorbed.
# It excludes consumer receivables, consumer deposits, notes/borrowings and, where separately disclosed,
# liquidity securities. The 2021 and 2022 statutory cash-flow presentations are less disaggregated.
$history = @(
    # 2021 is the predecessor group's consolidated net loss proxy; attribution was not separately presented.
    [ordered]@{Year=2021; Currency='SEK'; Revenue=[decimal]15929; Operating=[decimal]-6595; CommonNI=[decimal]-7123; DA=[decimal]746; Capex=[decimal]888; WC=[decimal]5727; SBC=[decimal]479},
    [ordered]@{Year=2022; Currency='USD'; Revenue=[decimal]1904; Operating=[decimal]-980; CommonNI=[decimal]-1038; DA=[decimal]162; Capex=[decimal]105; WC=[decimal]500; SBC=[decimal]56},
    [ordered]@{Year=2023; Currency='USD'; Revenue=[decimal]2276; Operating=[decimal]-323; CommonNI=[decimal]-249; DA=[decimal]227; Capex=[decimal]85; WC=[decimal]-183; SBC=[decimal]43},
    [ordered]@{Year=2024; Currency='USD'; Revenue=[decimal]2811; Operating=[decimal]-121; CommonNI=[decimal]3; DA=[decimal]189; Capex=[decimal]45; WC=[decimal]-120; SBC=[decimal]92},
    [ordered]@{Year=2025; Currency='USD'; Revenue=[decimal]3509; Operating=[decimal]-230; CommonNI=[decimal]-294; DA=[decimal]125; Capex=[decimal]30; WC=[decimal]172; SBC=[decimal]157}
)

# 2025 and H1 2026 transaction unit economics.
$unitPeriods = @(
    # Klarna reports TMD of $1,238m; the component subtraction yields $1,239m
    # because each cost line is rounded to the nearest million. Use the reported subtotal.
    [ordered]@{Period='FY2025'; GMV=[decimal]127862; Revenue=[decimal]3509; Processing=[decimal]809; Credit=[decimal]794; Funding=[decimal]667; TMD=[decimal]1238; AdjustedOI=[decimal]65; Operating=[decimal]-230},
    [ordered]@{Period='H1 2026'; GMV=[decimal]70316; Revenue=[decimal]2054; Processing=[decimal]499; Credit=[decimal]378; Funding=[decimal]342; TMD=[decimal]835; AdjustedOI=[decimal]159; Operating=[decimal]44}
)

# Other owner-cash-flow bridge components (positive = investment or borrowing, as labelled).
$consumerReceivableInvestmentTTM = [decimal]3578 + [decimal]74 - [decimal]1485
$otherFinancialAssetInvestmentTTM = [decimal]0 + [decimal]565 - [decimal]0
$liquiditySecuritiesInvestmentTTM = [decimal]852 + [decimal]1042 - [decimal]742
$depositNetBorrowingTTM = [decimal]2148 + [decimal]-604 - [decimal]3155
$notesNetBorrowingTTM = ([decimal]903 - [decimal]86) + ([decimal]392 - [decimal]251) - ([decimal]197 - [decimal]30)
$coreOwnerCashBeforeLending = [decimal]-142 + [decimal]92 - [decimal]32 - [decimal]325

# Gross potential ordinary-share equivalents as of the latest supported dates.
$ordinaryOutstanding = [decimal]379160066
$groupRSUs = [decimal]1340808
$ordinaryOptions = [decimal]27535121
$classCOptionsCurrent = [decimal]27908823
$legacyRSUEquivalent = [decimal]2497915
$subsidiaryWarrantEquivalent = [decimal]24738360
$grossPotentialShares = $ordinaryOutstanding + $groupRSUs + $ordinaryOptions + ($classCOptionsCurrent / [decimal]2) + $legacyRSUEquivalent + $subsidiaryWarrantEquivalent

# Latest liquid resources and minimum reserve judgment.
$cash = [decimal]2672
$debtSecurities = [decimal]2593
$mandatoryDeposits = [decimal]93
$pledgedSecurities = [decimal]171
$availableLiquidity = $cash + $debtSecurities - $mandatoryDeposits - $pledgedSecurities
$minimumOperatingLiquidity = [decimal]5001
$excessLiquidity = $availableLiquidity - $minimumOperatingLiquidity

# Return on attributable common equity.
$roe2024 = [decimal]3 / (([decimal]2192 + [decimal]2086) / [decimal]2)
$roe2025 = [decimal]-294 / (([decimal]2086 + [decimal]2507) / [decimal]2)

'TTM bridge (USD millions)'
foreach ($line in @('Revenue','NetIncome','CommonNetIncome','DA','Capex','WorkingCapitalInvestment','SBC')) {
    $ttm = $fy25[$line] + $h126[$line] - $h125[$line]
    '{0,-26} FY25={1,8:N0} H1-26={2,8:N0} H1-25={3,8:N0} TTM={4,8:N0}' -f $line,$fy25[$line],$h126[$line],$h125[$line],$ttm
}

''
'Five-year ratios (% of revenue; margin is operating income/revenue)'
foreach ($row in $history) {
    '{0} {1}: op={2,8:N2}% net-common={3,8:N2}% D&A={4,8:N2}% capex={5,8:N2}% WC-invest={6,8:N2}% SBC={7,8:N2}%' -f `
        $row.Year,$row.Currency,([decimal]100*$row.Operating/$row.Revenue),([decimal]100*$row.CommonNI/$row.Revenue),` 
        ([decimal]100*$row.DA/$row.Revenue),([decimal]100*$row.Capex/$row.Revenue),([decimal]100*$row.WC/$row.Revenue),([decimal]100*$row.SBC/$row.Revenue)
}

''
'Transaction unit economics (% of GMV)'
foreach ($row in $unitPeriods) {
    '{0}: revenue={1:N3}% processing={2:N3}% credit={3:N3}% funding={4:N3}% TMD={5:N3}% adjusted-OI={6:N3}% operating={7:N3}%' -f `
        $row.Period,([decimal]100*$row.Revenue/$row.GMV),([decimal]100*$row.Processing/$row.GMV),([decimal]100*$row.Credit/$row.GMV),` 
        ([decimal]100*$row.Funding/$row.GMV),([decimal]100*$row.TMD/$row.GMV),([decimal]100*$row.AdjustedOI/$row.GMV),([decimal]100*$row.Operating/$row.GMV)
}

''
'Owner-cash-flow bridge research components (USD millions)'
"Common NI + D&A - capex - non-financing WC investment, TTM: $coreOwnerCashBeforeLending"
"Consumer receivable investment, TTM: $consumerReceivableInvestmentTTM"
"Other financial asset investment, TTM: $otherFinancialAssetInvestmentTTM"
"Liquidity-securities investment, TTM: $liquiditySecuritiesInvestmentTTM"
"Consumer-deposit net borrowing, TTM: $depositNetBorrowingTTM"
"Notes/other-borrowings net borrowing, TTM: $notesNetBorrowingTTM"

''
'Dilution and liquidity'
'Gross potential ordinary-share equivalents: {0:N0}' -f $grossPotentialShares
'Available liquid resources: {0:N0}; minimum operating/liquidity balance (judgment): {1:N0}; excess: {2:N0}' -f $availableLiquidity,$minimumOperatingLiquidity,$excessLiquidity

''
'Attributable common ROE'
'2024: {0:N2}%; 2025: {1:N2}%' -f ([decimal]100*$roe2024),([decimal]100*$roe2025)
