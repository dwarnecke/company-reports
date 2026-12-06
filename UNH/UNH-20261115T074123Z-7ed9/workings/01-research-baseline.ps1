# UnitedHealth Group research-stage calculations
# All monetary inputs are USD millions; share inputs are millions.
# Sources: UNH 2021-2025 Forms 10-K and Q3 2026 Form 10-Q.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known arithmetic test required by the analytical policy.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed.' }

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    return [math]::Round(($Numerator / $Denominator) * [decimal]100, 3)
}

# TTM inputs: FY 2025 + nine months ended September 30, 2026 - comparable 2025 period.
$ttmInputs = [ordered]@{
    Revenue = @([decimal]447567, [decimal]336447, [decimal]334352)
    NetIncomeCommon = @([decimal]12056, [decimal]15874, [decimal]12046)
    DepreciationAmortization = @([decimal]4361, [decimal]3142, [decimal]3244)
    CapitalExpenditures = @([decimal]3622, [decimal]2421, [decimal]2674)
    StockBasedCompensation = @([decimal]971, [decimal]843, [decimal]795)
}

# Working-capital cash contribution is the sum of the five operating-asset/liability
# movements in the cash-flow statement. Investment is the opposite sign: a cash
# source is a negative investment.
$workingCapitalCashContribution = [ordered]@{
    FY2025 = [decimal](-764 - 4606 + 5824 + 1665 + 163)
    YTD2026 = [decimal](2560 + 1736 - 49 + 88 - 8)
    YTD2025 = [decimal](65 - 3105 + 6178 - 417 + 56)
}
$workingCapitalInvestment = [ordered]@{
    FY2025 = -$workingCapitalCashContribution.FY2025
    YTD2026 = -$workingCapitalCashContribution.YTD2026
    YTD2025 = -$workingCapitalCashContribution.YTD2025
}

$ttm = [ordered]@{}
foreach ($line in $ttmInputs.Keys) {
    $v = $ttmInputs[$line]
    $ttm[$line] = $v[0] + $v[1] - $v[2]
}
$ttm.WorkingCapitalInvestment = $workingCapitalInvestment.FY2025 + $workingCapitalInvestment.YTD2026 - $workingCapitalInvestment.YTD2025

# Net borrowing: debt proceeds less debt repayments (short- and long-term).
$netBorrowing = [ordered]@{
    FY2025 = [decimal](807 + 2969 - 3050)
    YTD2026 = [decimal](575 + 0 - 3650)
    YTD2025 = [decimal](1469 + 2969 - 2000)
}
$ttmNetBorrowing = $netBorrowing.FY2025 + $netBorrowing.YTD2026 - $netBorrowing.YTD2025
$acquisitionReinvestment = [ordered]@{
    FY2025 = [decimal]4509
    YTD2026 = [decimal]1538
    YTD2025 = [decimal]4436
}
$ttmAcquisitionReinvestment = $acquisitionReinvestment.FY2025 + $acquisitionReinvestment.YTD2026 - $acquisitionReinvestment.YTD2025
$netLoanReinvestment = [ordered]@{
    FY2025 = [decimal](4795 - 1980)
    YTD2026 = [decimal](4533 - 2301)
    YTD2025 = [decimal](3282 - 994)
}
$ttmNetLoanReinvestment = $netLoanReinvestment.FY2025 + $netLoanReinvestment.YTD2026 - $netLoanReinvestment.YTD2025
$providerLoanRecovery = [ordered]@{
    FY2025 = [decimal]1680
    YTD2026 = [decimal]282
    YTD2025 = [decimal]1543
}
$ttmProviderLoanRecovery = $providerLoanRecovery.FY2025 + $providerLoanRecovery.YTD2026 - $providerLoanRecovery.YTD2025
$ttmOtherIdentifiedReinvestment = $ttmAcquisitionReinvestment + $ttmNetLoanReinvestment - $ttmProviderLoanRecovery
$ttmOwnerCashUnnormalized = $ttm.NetIncomeCommon + $ttm.DepreciationAmortization - $ttm.CapitalExpenditures - $ttm.WorkingCapitalInvestment - $ttmOtherIdentifiedReinvestment + $ttmNetBorrowing

# Five-year history. Working-capital investment is positive when cash is invested.
$history = @(
    [pscustomobject]@{Year=2021; Revenue=[decimal]287597; OperatingIncome=[decimal]23970; NetIncomeCommon=[decimal]17285; DA=[decimal]3103; Capex=[decimal]2454; WCInvestment=[decimal]-1522; SBC=[decimal]800},
    [pscustomobject]@{Year=2022; Revenue=[decimal]324162; OperatingIncome=[decimal]28435; NetIncomeCommon=[decimal]20120; DA=[decimal]3400; Capex=[decimal]2802; WCInvestment=[decimal]-2246; SBC=[decimal]925},
    [pscustomobject]@{Year=2023; Revenue=[decimal]371622; OperatingIncome=[decimal]32358; NetIncomeCommon=[decimal]22381; DA=[decimal]3972; Capex=[decimal]3386; WCInvestment=[decimal]-1643; SBC=[decimal]1059},
    [pscustomobject]@{Year=2024; Revenue=[decimal]400278; OperatingIncome=[decimal]32287; NetIncomeCommon=[decimal]14405; DA=[decimal]4099; Capex=[decimal]3499; WCInvestment=[decimal]808; SBC=[decimal]1018},
    [pscustomobject]@{Year=2025; Revenue=[decimal]447567; OperatingIncome=[decimal]18964; NetIncomeCommon=[decimal]12056; DA=[decimal]4361; Capex=[decimal]3622; WCInvestment=[decimal]-2282; SBC=[decimal]971}
)

# Capital-allocation cash flows, 2021-2025.
$capitalAllocation = @(
    [pscustomobject]@{Year=2021; Acquisitions=[decimal]4821; Capex=[decimal]2454; Buybacks=[decimal]5000; Dividends=[decimal]5280},
    [pscustomobject]@{Year=2022; Acquisitions=[decimal]21458; Capex=[decimal]2802; Buybacks=[decimal]7000; Dividends=[decimal]5991},
    [pscustomobject]@{Year=2023; Acquisitions=[decimal]10136; Capex=[decimal]3386; Buybacks=[decimal]8000; Dividends=[decimal]6761},
    [pscustomobject]@{Year=2024; Acquisitions=[decimal]13408; Capex=[decimal]3499; Buybacks=[decimal]9000; Dividends=[decimal]7533},
    [pscustomobject]@{Year=2025; Acquisitions=[decimal]4509; Capex=[decimal]3622; Buybacks=[decimal]5545; Dividends=[decimal]7916}
)

# September 30 / October 30, 2026 balance-sheet and share inputs.
$consolidatedCash = [decimal]25845
$unrestrictedCashAvailableToParent = [decimal]1200
$minimumUnrestrictedOperatingCash = [decimal]1000 # judgment; see report
$excessCash = $unrestrictedCashAvailableToParent - $minimumUnrestrictedOperatingCash
$currentDebt = [decimal]5617
$longTermDebt = [decimal]68714
$totalDebt = $currentDebt + $longTermDebt
$coverShares = [decimal]896.022611
$latestDilutiveEquivalents = [decimal]5
$valuationDilutedShares = $coverShares + $latestDilutiveEquivalents

# 2025 unit-economics denominators from the annual filing.
$uhcMembers = [decimal]49.760
$rxScripts = [decimal]1659
$unitEconomics = [ordered]@{
    UHCRevenuePerYearEndMember = [decimal]344903 / $uhcMembers
    UHCOperatingIncomePerYearEndMember = [decimal]9425 / $uhcMembers
    OptumRxRevenuePerScript = [decimal]154726 / $rxScripts
    OptumRxOperatingIncomePerScript = [decimal]7193 / $rxScripts
    OptumRxCapexPerScript = [decimal]399 / $rxScripts
}
$segmentEconomics = [ordered]@{
    UHCOperatingMargin = Pct ([decimal]9425) ([decimal]344903)
    OptumHealthOperatingMargin = Pct ([decimal]-278) ([decimal]101957)
    OptumInsightOperatingMargin = Pct ([decimal]2624) ([decimal]19417)
    OptumRxOperatingMargin = Pct ([decimal]7193) ([decimal]154726)
    OptumHealthAffiliateRevenueShare = Pct ([decimal]63615) ([decimal]101957)
    OptumInsightAffiliateRevenueShare = Pct ([decimal]12948) ([decimal]19417)
    OptumRxAffiliateRevenueShare = Pct ([decimal]96873) ([decimal]154726)
    RevenueChange2021To2025 = Pct (([decimal]447567)-([decimal]287597)) ([decimal]287597)
    CommonNetIncomeChange2021To2025 = Pct (([decimal]12056)-([decimal]17285)) ([decimal]17285)
    GoodwillShareOfAssets2025 = Pct ([decimal]110499) ([decimal]309581)
    MedicareAdvantageMemberChange2025ToQ32026 = Pct (([decimal]7.605)-([decimal]8.445)) ([decimal]8.445)
}

Write-Output "Known decimal test: 2 + 3 = $known"
Write-Output ""
Write-Output 'TTM bridge (FY2025 + YTD2026 - YTD2025):'
foreach ($line in $ttmInputs.Keys) {
    $v = $ttmInputs[$line]
    Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $line,$v[0],$v[1],$v[2],$ttm[$line])
}
Write-Output ("WorkingCapitalInvestment: {0} + {1} - ({2}) = {3}" -f $workingCapitalInvestment.FY2025,$workingCapitalInvestment.YTD2026,$workingCapitalInvestment.YTD2025,$ttm.WorkingCapitalInvestment)
Write-Output ("NetBorrowing: {0} + {1} - {2} = {3}" -f $netBorrowing.FY2025,$netBorrowing.YTD2026,$netBorrowing.YTD2025,$ttmNetBorrowing)
Write-Output ("Acquisition reinvestment: {0} + {1} - {2} = {3}" -f $acquisitionReinvestment.FY2025,$acquisitionReinvestment.YTD2026,$acquisitionReinvestment.YTD2025,$ttmAcquisitionReinvestment)
Write-Output ("Net ordinary-loan reinvestment: {0} + {1} - {2} = {3}" -f $netLoanReinvestment.FY2025,$netLoanReinvestment.YTD2026,$netLoanReinvestment.YTD2025,$ttmNetLoanReinvestment)
Write-Output ("Cyber provider-loan recovery: {0} + {1} - {2} = {3}" -f $providerLoanRecovery.FY2025,$providerLoanRecovery.YTD2026,$providerLoanRecovery.YTD2025,$ttmProviderLoanRecovery)
Write-Output ("Other identified reinvestment: acquisitions {0} + ordinary loans {1} - provider-loan recovery {2} = {3}" -f $ttmAcquisitionReinvestment,$ttmNetLoanReinvestment,$ttmProviderLoanRecovery,$ttmOtherIdentifiedReinvestment)
Write-Output ("Unnormalized owner cash: {0} + {1} - {2} - ({3}) - {4} + ({5}) = {6}" -f $ttm.NetIncomeCommon,$ttm.DepreciationAmortization,$ttm.CapitalExpenditures,$ttm.WorkingCapitalInvestment,$ttmOtherIdentifiedReinvestment,$ttmNetBorrowing,$ttmOwnerCashUnnormalized)
Write-Output ""
Write-Output 'Five-year ratios:'
foreach ($row in $history) {
    Write-Output ("{0}: op margin {1}%; common net margin {2}%; D&A/revenue {3}%; capex/revenue {4}%; WC investment/revenue {5}%; SBC/revenue {6}%" -f $row.Year,(Pct $row.OperatingIncome $row.Revenue),(Pct $row.NetIncomeCommon $row.Revenue),(Pct $row.DA $row.Revenue),(Pct $row.Capex $row.Revenue),(Pct $row.WCInvestment $row.Revenue),(Pct $row.SBC $row.Revenue))
}
Write-Output ""
Write-Output 'Five-year capital allocation totals:'
foreach ($field in @('Acquisitions','Capex','Buybacks','Dividends')) {
    [decimal]$sum = 0
    foreach ($row in $capitalAllocation) { $sum += $row.$field }
    Write-Output ("{0}: {1}" -f $field,$sum)
}
Write-Output ""
Write-Output ("Debt: {0} current + {1} long-term = {2}" -f $currentDebt,$longTermDebt,$totalDebt)
Write-Output ("Excess-cash judgment: {0} available to parent - {1} minimum = {2}; consolidated cash is {3}, principally in regulated subsidiaries" -f $unrestrictedCashAvailableToParent,$minimumUnrestrictedOperatingCash,$excessCash,$consolidatedCash)
Write-Output ("Valuation-date diluted-share proxy: {0} cover shares + {1} latest diluted equivalents = {2}" -f $coverShares,$latestDilutiveEquivalents,$valuationDilutedShares)
Write-Output ""
Write-Output '2025 unit economics (blended; year-end denominators):'
foreach ($key in $unitEconomics.Keys) { Write-Output ("{0}: {1:N2}" -f $key,$unitEconomics[$key]) }
Write-Output ""
Write-Output 'Other derived diagnostics:'
foreach ($key in $segmentEconomics.Keys) { Write-Output ("{0}: {1}%" -f $key,$segmentEconomics[$key]) }
