# TransUnion (TRU) research-stage baseline calculations
# Units: USD millions except ratios and per-share data.
# Sources: TransUnion 2025 Form 10-K (filed 2026-02-27), pp. 79-82 and Notes 12, 16, 18;
#          TransUnion Q3 2026 Form 10-Q (filed 2026-10-27), pp. 5, 7, 25-27.

$ErrorActionPreference = 'Stop'

function D([string]$value) { return [decimal]::Parse($value, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$numerator, [decimal]$denominator) { return [math]::Round([double](($numerator / $denominator) * (D '100')), 2) }

# Known-answer check required before relying on decimal calculations.
$known = (D '2') + (D '3')
if ($known -ne (D '5')) { throw 'Decimal arithmetic check failed.' }

# TTM inputs: latest fiscal year + current YTD - prior-year YTD.
$fy2025 = [ordered]@{
    Revenue = D '4576.3'; NetIncomeAttributable = D '455.4'; DA = D '574.8'; Capex = D '326.0'
    ARCashEffect = D '-119.4'; OtherAssetCashEffect = D '-1.9'; APCashEffect = D '31.3'; OtherLiabilityCashEffect = D '-127.6'
    DebtProceeds = D '0.0'; DebtRepayments = D '78.5'; SBC = D '145.6'
}
$ytd2026 = [ordered]@{
    Revenue = D '3867.8'; NetIncomeAttributable = D '696.7'; DA = D '476.8'; Capex = D '201.3'
    ARCashEffect = D '-122.7'; OtherAssetCashEffect = D '-15.2'; APCashEffect = D '55.3'; OtherLiabilityCashEffect = D '-73.3'
    DebtProceeds = D '520.0'; DebtRepayments = D '171.1'; SBC = D '113.6'
}
$ytd2025 = [ordered]@{
    Revenue = D '3405.0'; NetIncomeAttributable = D '354.2'; DA = D '427.2'; Capex = D '229.3'
    ARCashEffect = D '-105.9'; OtherAssetCashEffect = D '-1.9'; APCashEffect = D '50.1'; OtherLiabilityCashEffect = D '-178.5'
    DebtProceeds = D '0.0'; DebtRepayments = D '60.9'; SBC = D '106.9'
}

$ttm = [ordered]@{}
foreach ($line in @('Revenue','NetIncomeAttributable','DA','Capex','ARCashEffect','OtherAssetCashEffect','APCashEffect','OtherLiabilityCashEffect','DebtProceeds','DebtRepayments','SBC')) {
    $ttm[$line] = $fy2025[$line] + $ytd2026[$line] - $ytd2025[$line]
}

# Cash-flow-statement asset/liability changes are signed cash effects. Investment is the inverse of their sum.
$fy2025WCInvestment = -($fy2025.ARCashEffect + $fy2025.OtherAssetCashEffect + $fy2025.APCashEffect + $fy2025.OtherLiabilityCashEffect)
$ytd2026WCInvestment = -($ytd2026.ARCashEffect + $ytd2026.OtherAssetCashEffect + $ytd2026.APCashEffect + $ytd2026.OtherLiabilityCashEffect)
$ytd2025WCInvestment = -($ytd2025.ARCashEffect + $ytd2025.OtherAssetCashEffect + $ytd2025.APCashEffect + $ytd2025.OtherLiabilityCashEffect)
$ttmWCInvestment = -($ttm.ARCashEffect + $ttm.OtherAssetCashEffect + $ttm.APCashEffect + $ttm.OtherLiabilityCashEffect)
$ttmNetBorrowing = $ttm.DebtProceeds - $ttm.DebtRepayments
$ttmOwnerCash = $ttm.NetIncomeAttributable + $ttm.DA - $ttm.Capex - $ttmWCInvestment + $ttmNetBorrowing

# Separately identified non-capex reinvestment. These are acquisition, affiliate-investment and
# note-investment cash flows, net of proceeds from sales of affiliate investments. They are shown
# separately because the research stage does not decide what normalized recurring acquisition
# reinvestment should be. TTM consolidated-acquisition spending is FY2025 55.7 + 9M2026 603.4
# - 9M2025 55.7 = 603.4. TTM nonconsolidated/notes spending is 25.6 + 7.3 - 25.0 = 7.9,
# and TTM affiliate-sale proceeds are 0.0 + 47.3 - 0.0 = 47.3.
$ttmConsolidatedAcquisitions = (D '55.7') + (D '603.4') - (D '55.7')
$ttmAffiliateAndNoteInvestments = (D '25.6') + (D '7.3') - (D '25.0')
$ttmAffiliateSaleProceeds = (D '0.0') + (D '47.3') - (D '0.0')
$ttmOtherIdentifiedReinvestment = $ttmConsolidatedAcquisitions + $ttmAffiliateAndNoteInvestments - $ttmAffiliateSaleProceeds
$ttmOwnerCashAfterIdentifiedReinvestment = $ttmOwnerCash - $ttmOtherIdentifiedReinvestment
$fy2025OtherIdentifiedReinvestment = (D '55.7') + (D '25.6') - (D '0.0')
$ytd2026OtherIdentifiedReinvestment = (D '603.4') + (D '7.3') - (D '47.3')
$ytd2025OtherIdentifiedReinvestment = (D '55.7') + (D '25.0') - (D '0.0')
$fy2025OwnerCashAfterReinvestment = $fy2025.NetIncomeAttributable + $fy2025.DA - $fy2025.Capex - $fy2025WCInvestment + ($fy2025.DebtProceeds-$fy2025.DebtRepayments) - $fy2025OtherIdentifiedReinvestment
$ytd2026OwnerCashAfterReinvestment = $ytd2026.NetIncomeAttributable + $ytd2026.DA - $ytd2026.Capex - $ytd2026WCInvestment + ($ytd2026.DebtProceeds-$ytd2026.DebtRepayments) - $ytd2026OtherIdentifiedReinvestment
$ytd2025OwnerCashAfterReinvestment = $ytd2025.NetIncomeAttributable + $ytd2025.DA - $ytd2025.Capex - $ytd2025WCInvestment + ($ytd2025.DebtProceeds-$ytd2025.DebtRepayments) - $ytd2025OtherIdentifiedReinvestment

"Known decimal test: 2 + 3 = $known"
""
"TTM bridge (FY2025 + 9M2026 - 9M2025)"
"Line                              FY2025     9M2026     9M2025         TTM"
foreach ($line in @('Revenue','NetIncomeAttributable','DA','Capex','SBC')) {
    "{0,-30} {1,10:N1} {2,10:N1} {3,10:N1} {4,11:N1}" -f $line,$fy2025[$line],$ytd2026[$line],$ytd2025[$line],$ttm[$line]
}
"{0,-30} {1,10:N1} {2,10:N1} {3,10:N1} {4,11:N1}" -f 'WorkingCapitalInvestment',$fy2025WCInvestment,$ytd2026WCInvestment,$ytd2025WCInvestment,$ttmWCInvestment
"{0,-30} {1,10:N1} {2,10:N1} {3,10:N1} {4,11:N1}" -f 'NetBorrowing',($fy2025.DebtProceeds-$fy2025.DebtRepayments),($ytd2026.DebtProceeds-$ytd2026.DebtRepayments),($ytd2025.DebtProceeds-$ytd2025.DebtRepayments),$ttmNetBorrowing
"TTM owner cash (unadjusted) = NI attributable + D&A - capex - WC investment + net borrowing = {0:N1}" -f $ttmOwnerCash
"TTM other identified reinvestment = consolidated acquisitions {0:N1} + affiliate/notes {1:N1} - affiliate-sale proceeds {2:N1} = {3:N1}" -f $ttmConsolidatedAcquisitions,$ttmAffiliateAndNoteInvestments,$ttmAffiliateSaleProceeds,$ttmOtherIdentifiedReinvestment
"TTM owner cash after identified reinvestment (still unnormalized) = {0:N1}" -f $ttmOwnerCashAfterIdentifiedReinvestment
"Owner-cash comparison by period"
"Line                              FY2025     9M2026     9M2025         TTM"
"{0,-30} {1,10:N1} {2,10:N1} {3,10:N1} {4,11:N1}" -f 'OtherIdentifiedReinvestment',$fy2025OtherIdentifiedReinvestment,$ytd2026OtherIdentifiedReinvestment,$ytd2025OtherIdentifiedReinvestment,$ttmOtherIdentifiedReinvestment
"{0,-30} {1,10:N1} {2,10:N1} {3,10:N1} {4,11:N1}" -f 'OwnerCashAfterReinvestment',$fy2025OwnerCashAfterReinvestment,$ytd2026OwnerCashAfterReinvestment,$ytd2025OwnerCashAfterReinvestment,$ttmOwnerCashAfterIdentifiedReinvestment

# Five-year history. Net income is continuing-operations income attributable to TransUnion so the 2021 Healthcare disposal gain is excluded.
# Working-capital investment is the inverse of the sum of the four operating asset/liability cash-flow lines.
$history = @(
    [pscustomobject]@{Year=2021; Revenue=D '2960.2'; OperatingIncome=D '651.9'; ContinuingNI=D '358.7'; DA=D '377.0'; Capex=D '224.2'; WCInvestment=D '48.1'; SBC=D '70.1'},
    [pscustomobject]@{Year=2022; Revenue=D '3709.9'; OperatingIncome=D '626.3'; ContinuingNI=D '248.9'; DA=D '519.0'; Capex=D '298.2'; WCInvestment=D '508.0'; SBC=D '81.1'},
    [pscustomobject]@{Year=2023; Revenue=D '3831.2'; OperatingIncome=D '128.5'; ContinuingNI=D '-205.4'; DA=D '524.4'; Capex=D '310.7'; WCInvestment=D '73.9'; SBC=D '100.6'},
    [pscustomobject]@{Year=2024; Revenue=D '4183.8'; OperatingIncome=D '666.7'; ContinuingNI=D '284.4'; DA=D '537.8'; Capex=D '315.8'; WCInvestment=D '53.7'; SBC=D '121.2'},
    [pscustomobject]@{Year=2025; Revenue=D '4576.3'; OperatingIncome=D '857.8'; ContinuingNI=D '455.4'; DA=D '574.8'; Capex=D '326.0'; WCInvestment=D '217.6'; SBC=D '145.6'}
)

""
"Five-year history and ratios"
"Year Revenue OpMargin% ContNIMargin% DA% Capex% WCInvest% SBC%"
foreach ($h in $history) {
    "{0} {1,8:N1} {2,9:N2} {3,13:N2} {4,5:N2} {5,7:N2} {6,9:N2} {7,5:N2}" -f $h.Year,$h.Revenue,(Pct $h.OperatingIncome $h.Revenue),(Pct $h.ContinuingNI $h.Revenue),(Pct $h.DA $h.Revenue),(Pct $h.Capex $h.Revenue),(Pct $h.WCInvestment $h.Revenue),(Pct $h.SBC $h.Revenue)
}

# Latest balance-sheet and share-count judgments.
$cash = D '883.1'
$minimumOperatingCash = D '400.0' # Analyst judgment: about one month of guided 2026 revenue and below every year-end balance since 2020.
$excessCash = $cash - $minimumOperatingCash
$sharesOutstanding = D '190.7'
$incrementalDilution = (D '192.6') - (D '191.1') # Q3 2026 diluted minus basic weighted-average shares.
$estimatedDilutedShares = $sharesOutstanding + $incrementalDilution
""
"Excess cash judgment: {0:N1} cash - {1:N1} minimum = {2:N1}" -f $cash,$minimumOperatingCash,$excessCash
"Estimated diluted shares at valuation date: {0:N1} outstanding + {1:N1} incremental dilution = {2:N1}" -f $sharesOutstanding,$incrementalDilution,$estimatedDilutedShares

# Segment unit-economics proxies (the company does not disclose queries or revenue/cost per query).
$segments = @(
    [pscustomobject]@{Name='U.S. Markets'; Revenue=D '3578.7'; AdjEBITDA=D '1356.6'; ProductFulfillment=D '788.8'; Capex=D '199.4'; Assets=D '8105.3'},
    [pscustomobject]@{Name='International'; Revenue=D '1011.0'; AdjEBITDA=D '440.5'; ProductFulfillment=D '57.2'; Capex=D '126.0'; Assets=D '2471.6'}
)
""
"2025 segment economics proxies"
"Segment          Revenue AdjEBITDA Margin% Product/Fulfill% Capex% EBITDA/Assets%"
foreach ($s in $segments) {
    "{0,-14} {1,8:N1} {2,9:N1} {3,7:N2} {4,16:N2} {5,6:N2} {6,13:N2}" -f $s.Name,$s.Revenue,$s.AdjEBITDA,(Pct $s.AdjEBITDA $s.Revenue),(Pct $s.ProductFulfillment $s.Revenue),(Pct $s.Capex $s.Revenue),(Pct $s.AdjEBITDA $s.Assets)
}

# Scale comparison only, not market share: company-wide revenue includes different portfolios and Experian has a March year-end.
$peerRevenue = [ordered]@{TransUnion=D '4576.3'; Equifax=D '6074.5'; Experian=D '8445.0'}
$peerTotal = $peerRevenue.TransUnion + $peerRevenue.Equifax + $peerRevenue.Experian
""
"Public-company revenue scale proxy (not market share)"
foreach ($name in $peerRevenue.Keys) {
    "{0,-12} revenue {1,8:N1}; share of three-company total {2,6:N2}%" -f $name,$peerRevenue[$name],(Pct $peerRevenue[$name] $peerTotal)
}
