# VRT research-stage calculations
# All amounts are USD millions except shares, ratios, and per-share figures.
# Inputs are from VRT's 2025 Form 10-K, Q3 2026 Form 10-Q, 2022 Form 10-K,
# 2026 proxy, and 2026 subsequent-event filings. See the research report for
# filing URLs and precise locators.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { return $null }
    return [decimal]100 * $Numerator / $Denominator
}

function Ttm([decimal]$FiscalYear, [decimal]$CurrentYtd, [decimal]$PriorYtd) {
    return $FiscalYear + $CurrentYtd - $PriorYtd
}

function Show([string]$Label, [decimal]$Value, [string]$Format = 'N1') {
    '{0,-48} {1,18}' -f $Label, $Value.ToString($Format)
}

'DECIMAL ARITHMETIC CHECK'
$known = ([decimal]1.20 + [decimal]2.30) / [decimal]0.50
Show 'Known check: (1.20 + 2.30) / 0.50' $known 'N2'
if ($known -ne [decimal]7.00) { throw 'Decimal arithmetic check failed.' }

# TTM bridge: FY2025 + nine months ended 2026-09-30 - nine months ended 2025-09-30.
$ttmInputs = [ordered]@{
    Revenue             = @([decimal]10229.9, [decimal]10236.6, [decimal]7349.9)
    NetIncome           = @([decimal]1332.8,  [decimal]1652.4,  [decimal]887.2)
    DandA               = @([decimal]308.6,   [decimal]331.4,   [decimal]220.3)
    PPECapex            = @([decimal]220.0,   [decimal]425.0,   [decimal]126.7)
    CapitalizedSoftware = @([decimal]6.4,     [decimal]5.3,     [decimal]4.7)
    WcCashContribution  = @([decimal]339.3,   [decimal]540.5,   [decimal]-166.7)
    NetBorrowing        = @([decimal]-20.9,   [decimal]12.0,    [decimal]-15.7)
    OperatingProfit     = @([decimal]1829.7,  [decimal]2061.8,  [decimal]1249.8)
    ProductRevenue      = @([decimal]8390.6,  [decimal]8419.6,  [decimal]6030.1)
    ProductCost         = @([decimal]5447.2,  [decimal]5307.7,  [decimal]3980.8)
    ServiceRevenue      = @([decimal]1839.3,  [decimal]1817.0,  [decimal]1319.8)
    ServiceCost         = @([decimal]1067.5,  [decimal]1050.9,  [decimal]775.3)
}

'TTM BRIDGE'
$ttm = [ordered]@{}
foreach ($line in $ttmInputs.Keys) {
    $x = $ttmInputs[$line]
    $ttm[$line] = Ttm $x[0] $x[1] $x[2]
    '{0,-24} FY25 {1,10:N1} + 9M26 {2,10:N1} - 9M25 {3,10:N1} = TTM {4,10:N1}' -f $line, $x[0], $x[1], $x[2], $ttm[$line]
}
$ttmCapex = $ttm.PPECapex + $ttm.CapitalizedSoftware
$ttmWcInvestment = -$ttm.WcCashContribution
$ttmOwnerCashBeforeOtherReinvestment = $ttm.NetIncome + $ttm.DandA - $ttmCapex - $ttmWcInvestment + $ttm.NetBorrowing
Show 'TTM capex incl. capitalized software' $ttmCapex
Show 'TTM working-capital investment (release is negative)' $ttmWcInvestment
Show 'Mechanical owner cash before other reinvestment' $ttmOwnerCashBeforeOtherReinvestment
Show 'TTM reported operating margin (%)' (Pct $ttm.OperatingProfit $ttm.Revenue) 'N2'
Show 'TTM product gross margin (%)' (Pct ($ttm.ProductRevenue - $ttm.ProductCost) $ttm.ProductRevenue) 'N2'
Show 'TTM service gross margin (%)' (Pct ($ttm.ServiceRevenue - $ttm.ServiceCost) $ttm.ServiceRevenue) 'N2'

# Fiscal-year history. Capex includes PP&E and capitalized software.
$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]4998.1; GrossProfit=[decimal]1522.7; OperatingProfit=[decimal]259.9; NetIncome=[decimal]119.6; DandA=[decimal]227.0; Capex=[decimal]84.6;  WcInvestment=[decimal]132.8;  SBC=[decimal]23.2 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]5691.5; GrossProfit=[decimal]1616.1; OperatingProfit=[decimal]223.4; NetIncome=[decimal]76.6;  DandA=[decimal]302.4; Capex=[decimal]111.0; WcInvestment=[decimal]449.2;  SBC=[decimal]24.7 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]6863.2; GrossProfit=[decimal]2400.5; OperatingProfit=[decimal]872.2; NetIncome=[decimal]460.2; DandA=[decimal]271.0; Capex=[decimal]134.6; WcInvestment=[decimal]-66.7; SBC=[decimal]25.0 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]8011.8; GrossProfit=[decimal]2934.2; OperatingProfit=[decimal]1367.4;NetIncome=[decimal]495.8; DandA=[decimal]277.0; Capex=[decimal]184.1; WcInvestment=[decimal]-114.1;SBC=[decimal]34.6 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]10229.9;GrossProfit=[decimal]3715.2;OperatingProfit=[decimal]1829.7;NetIncome=[decimal]1332.8;DandA=[decimal]308.6; Capex=[decimal]226.4; WcInvestment=[decimal]-339.3;SBC=[decimal]45.9 }
)

'FIVE-YEAR HISTORY AND RATIOS'
'Year Revenue GrossMargin% OpMargin% NetMargin% D&A/Rev% Capex/Rev% WCInvest/Rev% SBC/Rev%'
foreach ($h in $history) {
    '{0} {1,8:N1} {2,12:N2} {3,9:N2} {4,10:N2} {5,9:N2} {6,10:N2} {7,13:N2} {8,8:N2}' -f `
        $h.Year, $h.Revenue, (Pct $h.GrossProfit $h.Revenue), (Pct $h.OperatingProfit $h.Revenue), (Pct $h.NetIncome $h.Revenue), `
        (Pct $h.DandA $h.Revenue), (Pct $h.Capex $h.Revenue), (Pct $h.WcInvestment $h.Revenue), (Pct $h.SBC $h.Revenue)
}

# Segment net sales and segment profit; 2021-22 use the segment presentation in the 2022 10-K.
$segments = @(
    [pscustomobject]@{Year=2021; Region='Americas'; Sales=[decimal]2187.4; Profit=[decimal]441.2},
    [pscustomobject]@{Year=2021; Region='Asia Pacific'; Sales=[decimal]1609.0; Profit=[decimal]253.4},
    [pscustomobject]@{Year=2021; Region='EMEA'; Sales=[decimal]1201.7; Profit=[decimal]217.6},
    [pscustomobject]@{Year=2022; Region='Americas'; Sales=[decimal]2728.6; Profit=[decimal]426.1},
    [pscustomobject]@{Year=2022; Region='Asia Pacific'; Sales=[decimal]1601.3; Profit=[decimal]274.4},
    [pscustomobject]@{Year=2022; Region='EMEA'; Sales=[decimal]1361.6; Profit=[decimal]234.6},
    [pscustomobject]@{Year=2023; Region='Americas'; Sales=[decimal]3844.5; Profit=[decimal]762.4},
    [pscustomobject]@{Year=2023; Region='Asia Pacific'; Sales=[decimal]1527.8; Profit=[decimal]147.4},
    [pscustomobject]@{Year=2023; Region='EMEA'; Sales=[decimal]1490.9; Profit=[decimal]297.7},
    [pscustomobject]@{Year=2024; Region='Americas'; Sales=[decimal]4500.6; Profit=[decimal]1097.8},
    [pscustomobject]@{Year=2024; Region='Asia Pacific'; Sales=[decimal]1717.8; Profit=[decimal]175.2},
    [pscustomobject]@{Year=2024; Region='EMEA'; Sales=[decimal]1793.4; Profit=[decimal]439.4},
    [pscustomobject]@{Year=2025; Region='Americas'; Sales=[decimal]6386.3; Profit=[decimal]1714.3},
    [pscustomobject]@{Year=2025; Region='Asia Pacific'; Sales=[decimal]2019.2; Profit=[decimal]222.1},
    [pscustomobject]@{Year=2025; Region='EMEA'; Sales=[decimal]1824.4; Profit=[decimal]377.4},
    [pscustomobject]@{Year=2026; Region='Americas (9M)'; Sales=[decimal]6874.0; Profit=[decimal]1938.9},
    [pscustomobject]@{Year=2026; Region='Asia Pacific (9M)'; Sales=[decimal]2012.9; Profit=[decimal]295.4},
    [pscustomobject]@{Year=2026; Region='EMEA (9M)'; Sales=[decimal]1349.7; Profit=[decimal]330.0}
)

'SEGMENT HISTORY'
'Year Region                  NetSales SegmentProfit SegmentMargin%'
foreach ($s in $segments) {
    '{0} {1,-24} {2,8:N1} {3,13:N1} {4,14:N2}' -f $s.Year, $s.Region, $s.Sales, $s.Profit, (Pct $s.Profit $s.Sales)
}

# Balance sheet and excess-assets judgment. The known $1.45bn UIG cash payment is
# deducted after quarter end. KES consideration was undisclosed, so it is not deducted.
$cashSep2026 = [decimal]3512.9
$shortInvestmentsSep2026 = [decimal]198.8
$restrictedCashSep2026 = [decimal]70.3
$uigUpfrontCash = [decimal]1450.0
$minimumOperatingCash = [decimal]750.0
$postUigUnrestrictedCashAndInvestments = $cashSep2026 + $shortInvestmentsSep2026 - $uigUpfrontCash
$excessAssetsBeforeKes = $postUigUnrestrictedCashAndInvestments - $minimumOperatingCash

'BALANCE SHEET AND SHARES'
Show 'Unrestricted cash + short investments at 2026-09-30' ($cashSep2026 + $shortInvestmentsSep2026)
Show 'Restricted cash excluded' $restrictedCashSep2026
Show 'Less: known UIG upfront cash paid after quarter end' $uigUpfrontCash
Show 'Post-UIG unrestricted cash + investments, pre-KES' $postUigUnrestrictedCashAndInvestments
Show 'Judgment: minimum operating cash' $minimumOperatingCash
Show 'Excess assets before undisclosed KES consideration' $excessAssetsBeforeKes

$coverShares = [decimal]385060421
$quarterDilutiveAwards = [decimal]7686353
$valuationDilutedShares = $coverShares + $quarterDilutiveAwards
Show 'Cover shares outstanding' $coverShares 'N0'
Show 'Q3 dilutive equity awards' $quarterDilutiveAwards 'N0'
Show 'Best-supported valuation-date diluted shares' $valuationDilutedShares 'N0'
Show 'Diluted shares in millions' ($valuationDilutedShares / [decimal]1000000) 'N3'

# Debt principal and carrying value at 2026-09-30.
$debtPrincipal = [decimal]850 + [decimal]600 + [decimal]500 + [decimal]500 + [decimal]500 + [decimal]5.2
$unamortizedDebtCosts = [decimal]26.7
$debtCarrying = $debtPrincipal - $unamortizedDebtCosts
Show 'Debt principal' $debtPrincipal
Show 'Less: unamortized discount/issuance costs' $unamortizedDebtCosts
Show 'Debt carrying value' $debtCarrying

# 2025 GAAP ROIC cross-check using average net financial capital.
$capital2024 = [decimal]21.0 + [decimal]2907.2 + [decimal]2434.3 - [decimal]1227.6
$capital2025 = [decimal]20.9 + [decimal]2892.1 + [decimal]3941.3 - [decimal]1728.4 - [decimal]99.5
$averageCapital = ($capital2024 + $capital2025) / [decimal]2
$taxRate2025 = [decimal]409.1 / [decimal]1741.9
$nopat2025 = [decimal]1829.7 * ([decimal]1 - $taxRate2025)
$roic2025 = Pct $nopat2025 $averageCapital
'ROIC CROSS-CHECK'
Show '2024 net financial capital' $capital2024
Show '2025 net financial capital' $capital2025
Show 'Average net financial capital' $averageCapital
Show '2025 effective tax rate (%)' ([decimal]100 * $taxRate2025) 'N2'
Show '2025 GAAP NOPAT' $nopat2025
Show '2025 GAAP ROIC (%)' $roic2025 'N2'

# Disclosed adjustment items in the TTM bridge.
$ttmRestructuring = Ttm ([decimal]54.5) ([decimal]-8.6) ([decimal]33.7)
$ttmDebtExtinguishment = Ttm ([decimal]1.7) ([decimal]6.2) ([decimal]1.7)
$ttmContingentConsideration = Ttm ([decimal]4.9) ([decimal]96.1) ([decimal]0.0)
$ttmAcquisitionCosts = Ttm ([decimal]5.2) ([decimal]6.9) ([decimal]0.0)
$ttmAcquiredIntangibleAmortization = Ttm ([decimal]200.4) ([decimal]216.6) ([decimal]141.1)
'TTM DISCLOSED ADJUSTMENT ITEMS'
Show 'Restructuring expense (credit negative)' $ttmRestructuring
Show 'Loss on debt extinguishment' $ttmDebtExtinguishment
Show 'Contingent-consideration remeasurement expense' $ttmContingentConsideration
Show 'Acquisition costs' $ttmAcquisitionCosts
Show 'Acquired-intangible amortization (not called one-off)' $ttmAcquiredIntangibleAmortization

# Acquisition cash is shown separately because it is other identified reinvestment,
# not capex and not included in the mechanical owner-cash subtotal above.
$ttmAcquisitionCash = Ttm ([decimal]1184.8) ([decimal]278.1) ([decimal]195.7)
$ttmAffiliateInvestments = Ttm ([decimal]0.0) ([decimal]29.0) ([decimal]0.0)
$ttmOtherIdentifiedReinvestment = $ttmAcquisitionCash + $ttmAffiliateInvestments
Show 'TTM acquisition cash, before post-quarter UIG/KES' $ttmAcquisitionCash
Show 'TTM investments in affiliates' $ttmAffiliateInvestments
Show 'TTM other identified reinvestment' $ttmOtherIdentifiedReinvestment
Show 'Mechanical owner cash less identified reinvestment' ($ttmOwnerCashBeforeOtherReinvestment - $ttmOtherIdentifiedReinvestment)
