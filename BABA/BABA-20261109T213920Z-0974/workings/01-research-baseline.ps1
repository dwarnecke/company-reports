# Alibaba Group Holding Limited (BABA) research-stage calculations
# Units are RMB millions unless labelled otherwise. Shares are ordinary shares.
# Every financial input below is transcribed from the cited primary-source filing
# tables described in the accompanying research report.

$ErrorActionPreference = 'Stop'

function D([string]$s) { return [decimal]::Parse($s, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$n, [decimal]$d) { return [math]::Round([double]($n / $d * (D '100')), 2) }
function Show([string]$label, [decimal]$value) { '{0,-48} {1,18:N3}' -f $label, $value }

# Required arithmetic sanity check before material calculations.
$known = (D '100') + (D '25') - (D '10')
if ($known -ne (D '115')) { throw "Decimal arithmetic sanity check failed" }
"Known decimal test: 100 + 25 - 10 = $known (expected 115)"

# TTM = FY2026 + June-quarter 2026 - June-quarter 2025.
$ttm = [ordered]@{
    Revenue = @((D '1023670'), (D '268953'), (D '247652'))
    NetIncomeAttributableToOrdinaryShareholders = @((D '105904'), (D '10537'), (D '43116'))
    DepreciationImpairmentAndLandUseLeaseCost = @((D '37067'), (D '11814'), (D '6891'))
    AmortizationOfIntangibleAndLicensedCopyrights = @((D '10051'), (D '665'), (D '807'))
    CapitalExpenditures = @((D '126063'), (D '67678'), (D '38676'))
}

"`nTTM bridge"
foreach ($key in $ttm.Keys) {
    $v = $ttm[$key]
    $result = $v[0] + $v[1] - $v[2]
    '{0,-48} FY {1,12:N0} + CYTD {2,10:N0} - PYTD {3,10:N0} = {4,12:N0}' -f $key,$v[0],$v[1],$v[2],$result
}
$ttmDA = ($ttm.DepreciationImpairmentAndLandUseLeaseCost[0] + $ttm.AmortizationOfIntangibleAndLicensedCopyrights[0]) +
         ($ttm.DepreciationImpairmentAndLandUseLeaseCost[1] + $ttm.AmortizationOfIntangibleAndLicensedCopyrights[1]) -
         ($ttm.DepreciationImpairmentAndLandUseLeaseCost[2] + $ttm.AmortizationOfIntangibleAndLicensedCopyrights[2])
Show 'TTM filing-defined D&A-like total' $ttmDA

# Net borrowing follows the owner-cash-flow policy: new debt less repayments.
# FY2026 includes bank/other borrowings, both convertible issues and the
# exchangeable issue; quarterly releases disclose net bank borrowing.
$fy26NetBorrowing = (D '84228') - (D '78458') + (D '22276') + (D '10986')
$jun26NetBorrowing = D '11005'
$jun25NetBorrowing = D '3287'
$ttmNetBorrowing = $fy26NetBorrowing + $jun26NetBorrowing - $jun25NetBorrowing
Show 'TTM net borrowing' $ttmNetBorrowing

# Operating working capital proxy from balance sheets. Excludes cash, investments,
# debt and restricted cash. Investment is the increase in operating NWC.
function OperatingWC([decimal]$assets,[decimal]$tax,[decimal]$ap,[decimal]$merchant,[decimal]$deferred) {
    return $assets - $tax - $ap - $merchant - $deferred
}
$wcMar25 = OperatingWC (D '202175') (D '11638') (D '332537') (D '274') (D '68335')
$wcMar26 = OperatingWC (D '251837') (D '10630') (D '359893') (D '236') (D '77415')
$wcJun25 = OperatingWC (D '228197') (D '8939') (D '371624') (D '255') (D '68225')
$wcJun26 = OperatingWC (D '296572') (D '9204') (D '412767') (D '233') (D '79439')
$wcFYInvestment = $wcMar26 - $wcMar25
$wcCYTDInvestment = $wcJun26 - $wcMar26
$wcPYTDInvestment = $wcJun25 - $wcMar25
$wcTTMInvestment = $wcFYInvestment + $wcCYTDInvestment - $wcPYTDInvestment
"`nBalance-sheet operating working-capital proxy"
Show 'Operating WC at March 31 2025' $wcMar25
Show 'Operating WC at March 31 2026' $wcMar26
Show 'Operating WC at June 30 2025' $wcJun25
Show 'Operating WC at June 30 2026' $wcJun26
'{0,-48} FY {1,12:N0} + CYTD {2,10:N0} - PYTD {3,10:N0} = {4,12:N0}' -f 'TTM operating-WC investment',$wcFYInvestment,$wcCYTDInvestment,$wcPYTDInvestment,$wcTTMInvestment

# Five-year history. D&A-like combines the filing's depreciation/impairment/land
# use lease line and amortization line. WC investment is the negative sum of the
# five operating-asset/liability change lines in the audited cash-flow statement.
$history = @(
    [pscustomobject]@{FY=2022; Revenue=(D '853062'); OpIncome=(D '69638'); NI=(D '61959'); DA=(D '48065'); Capex=(D '53309'); WCInv=(D '18150'); SBC=(D '23971')},
    [pscustomobject]@{FY=2023; Revenue=(D '868687'); OpIncome=(D '100351'); NI=(D '72509'); DA=(D '46938'); Capex=(D '34330'); WCInv=(D '-13482'); SBC=(D '30831')},
    [pscustomobject]@{FY=2024; Revenue=(D '941168'); OpIncome=(D '113350'); NI=(D '79741'); DA=(D '44504'); Capex=(D '32087'); WCInv=(D '13749'); SBC=(D '18546')},
    [pscustomobject]@{FY=2025; Revenue=(D '996347'); OpIncome=(D '140905'); NI=(D '129470'); DA=(D '42459'); Capex=(D '85972'); WCInv=(D '23988'); SBC=(D '15577')},
    [pscustomobject]@{FY=2026; Revenue=(D '1023670'); OpIncome=(D '50150'); NI=(D '105904'); DA=(D '47118'); Capex=(D '126063'); WCInv=(D '22547'); SBC=(D '14821')}
)
"`nFive-year history and ratios"
'FY    Revenue   Op margin    NI margin    D&A-like    D&A %    Capex    Capex %    WC inv    WC %    SBC    SBC %'
foreach ($h in $history) {
    '{0} {1,10:N0} {2,10:N2}% {3,11:N2}% {4,10:N0} {5,8:N2}% {6,9:N0} {7,8:N2}% {8,9:N0} {9,7:N2}% {10,8:N0} {11,7:N2}%' -f $h.FY,$h.Revenue,(Pct $h.OpIncome $h.Revenue),(Pct $h.NI $h.Revenue),$h.DA,(Pct $h.DA $h.Revenue),$h.Capex,(Pct $h.Capex $h.Revenue),$h.WCInv,(Pct $h.WCInv $h.Revenue),$h.SBC,(Pct $h.SBC $h.Revenue)
}

# Latest-quarter segment margins use adjusted EBITA, not GAAP segment profit.
$segments = @(
    [pscustomobject]@{Name='Alibaba E-commerce Group'; Revenue=(D '205862'); EBITA=(D '39749')},
    [pscustomobject]@{Name='AI Cloud and Compute Services'; Revenue=(D '48437'); EBITA=(D '5628')},
    [pscustomobject]@{Name='AI Labs and Applications'; Revenue=(D '3338'); EBITA=(D '-13861')},
    [pscustomobject]@{Name='All Others'; Revenue=(D '28803'); EBITA=(D '-3343')}
)
"`nJune-quarter 2026 segment adjusted-EBITA margins"
foreach ($s in $segments) { '{0,-34} revenue {1,10:N0}  EBITA {2,10:N0}  margin {3,8:N2}%' -f $s.Name,$s.Revenue,$s.EBITA,(Pct $s.EBITA $s.Revenue) }

# Debt and excess-asset bridge at June 30, plus disclosed post-quarter items.
# The pro-forma bridge is not a substitute for a September balance sheet: it
# adjusts only for the August placement, the scheduled July dividend, and
# Alibaba's portion of the July DOJ resolution. Both USD items use the filing's
# June 30 convenience rate and therefore are estimates, not payment-date facts.
$debt = (D '30614') + (D '56007') + (D '115716') + (D '54905') + (D '9288')
$liquid = D '474505'
$restricted = D '42585'
$minimumOperatingCash = D '150000' # judgment, explained in report
$placementNetHKD = D '79700'
$rmbPerHKDAtJuneFiling = D '0.86855' # company June-quarter translation rate; pro-forma approximation
$rmbPerUSDAtJuneFiling = D '6.7851'
$placementNetRMB = $placementNetHKD * $rmbPerHKDAtJuneFiling
$fy26DividendUSD = D '2500'
$fy26DividendRMB = $fy26DividendUSD * $rmbPerUSDAtJuneFiling
$alibabaDOJUSD = D '325'
$alibabaDOJRMB = $alibabaDOJUSD * $rmbPerUSDAtJuneFiling
$proFormaLiquid = $liquid + $placementNetRMB - $fy26DividendRMB - $alibabaDOJRMB
$excessLiquid = $proFormaLiquid - $minimumOperatingCash
$currentAndNoncurrentEquityOther = (D '88130') + (D '343018')
$treasuryInsideEquityOther = $liquid - (D '142914') - (D '154653')
$nonTreasuryEquityOther = $currentAndNoncurrentEquityOther - $treasuryInsideEquityOther
$equityMethodInvestments = D '203207'
"`nDebt and excess assets"
Show 'June 30 debt carrying amount' $debt
Show 'June 30 unrestricted liquid investments' $liquid
Show 'June 30 restricted cash (excluded)' $restricted
Show 'Placement net proceeds (HKD millions)' $placementNetHKD
Show 'Placement proceeds pro-forma RMB' $placementNetRMB
Show 'FY2026 dividend paid post-quarter, est. RMB' $fy26DividendRMB
Show 'Alibaba DOJ payment, est. RMB' $alibabaDOJRMB
Show 'Pro-forma liquid assets after known items' $proFormaLiquid
Show 'Minimum operating balance (judgment)' $minimumOperatingCash
Show 'Pro-forma excess liquid assets' $excessLiquid
Show 'Non-treasury equity/other investments' $nonTreasuryEquityOther
Show 'Equity-method investments' $equityMethodInvestments
Show 'Operating-cash days at TTM revenue' ($minimumOperatingCash / (D '1044971') * (D '365'))

# Valuation-date share count: October monthly return issued shares plus every
# disclosed outstanding option/RSU. Convertibles are excluded here because debt
# remains in the debt bridge; the all-converted alternative removes that debt.
$issued = D '19901959514'
$options = D '27424000'
$rsus = (D '84019208') + (D '108244861')
$convertibleMaximum = (D '519056000') + (D '173801552')
$ordinaryDebtConsistent = $issued + $options + $rsus
$adsDebtConsistent = $ordinaryDebtConsistent / (D '8')
$ordinaryAllConverted = $ordinaryDebtConsistent + $convertibleMaximum
$adsAllConverted = $ordinaryAllConverted / (D '8')
"`nValuation-date diluted share count"
Show 'Issued ordinary shares Oct. 31 2026' $issued
Show 'Outstanding options' $options
Show 'Outstanding RSUs' $rsus
Show 'Debt-consistent diluted ordinary shares' $ordinaryDebtConsistent
Show 'Debt-consistent diluted ADS equivalent' $adsDebtConsistent
Show 'Max convertible/exchangeable shares' $convertibleMaximum
Show 'All-converted ordinary shares' $ordinaryAllConverted
Show 'All-converted ADS equivalent' $adsAllConverted

# TTM non-GAAP-reconciliation items that flag one-offs. These are not an owner-
# cash-flow calculation and must not be blindly added back; tax and overlaps matter.
$ttmGainInvestmentDisposals = (D '74416') + (D '5364') - (D '13128')
$ttmImpairmentAndOther = (D '17746') + (D '9202') - (D '1013')
"`nTTM one-off flags from company non-GAAP reconciliations"
Show 'Investment/disposal/revaluation gains' $ttmGainInvestmentDisposals
Show 'Impairment and other excluded items' $ttmImpairmentAndOther

# Recheck core equalities explicitly.
if (($ttm.Revenue[0] + $ttm.Revenue[1] - $ttm.Revenue[2]) -ne (D '1044971')) { throw 'Revenue TTM recheck failed' }
if (($ttm.NetIncomeAttributableToOrdinaryShareholders[0] + $ttm.NetIncomeAttributableToOrdinaryShareholders[1] - $ttm.NetIncomeAttributableToOrdinaryShareholders[2]) -ne (D '73325')) { throw 'Net income TTM recheck failed' }
if ($ttmDA -ne (D '51899')) { throw 'D&A-like TTM recheck failed' }
if (($ttm.CapitalExpenditures[0] + $ttm.CapitalExpenditures[1] - $ttm.CapitalExpenditures[2]) -ne (D '155065')) { throw 'Capex TTM recheck failed' }
if ($wcTTMInvestment -ne (D '15775')) { throw 'Working-capital TTM recheck failed' }
if ($ttmNetBorrowing -ne (D '46750')) { throw 'Net-borrowing TTM recheck failed' }
$rawOwnerCashFlow = (D '73325') + $ttmDA - (D '155065') - $wcTTMInvestment + $ttmNetBorrowing
Show 'Raw TTM owner-cash-flow bridge (unnormalized)' $rawOwnerCashFlow

# Recent capital-allocation record (FY2024-FY2026).
$threeYearRepurchases = (D '88745') + (D '86662') + (D '7638')
$threeYearDividends = (D '17946') + (D '29077') + (D '33732')
$threeYearNciPurchases = (D '5821') + (D '21949') + (D '16768')
"`nFY2024-FY2026 capital allocation totals"
Show 'Share repurchases' $threeYearRepurchases
Show 'Dividends' $threeYearDividends
Show 'Purchases of subsidiary minority interests' $threeYearNciPurchases
"`nAll TTM rechecks passed."
