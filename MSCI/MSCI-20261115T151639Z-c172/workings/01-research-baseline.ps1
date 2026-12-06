$ErrorActionPreference = 'Stop'

# MSCI research-stage calculations. USD millions except shares/ratios.
# Inputs are transcribed from MSCI's filed 2021-2025 Forms 10-K and
# September 30, 2026 Form 10-Q. Positive working-capital investment is a
# use of cash. Capitalized software and acquisitions are kept separate from
# property capex so later stages can change their treatment without retyping.

$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed' }

function D([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$n, [decimal]$d) { if ($d -eq 0) { return $null }; return $n / $d * (D '100') }
function F([decimal]$x, [int]$digits = 3) { return $x.ToString("N$digits", [Globalization.CultureInfo]::InvariantCulture) }

$history = @(
    [pscustomobject]@{ Year=2021; Revenue=D('2043.544'); OperatingIncome=D('1072.725'); NetIncome=D('725.983'); IntangibleAmort=D('80.592'); Depreciation=D('28.901'); PropertyCapex=D('13.509'); CapitalizedSoftware=D('39.285'); SBC=D('58.488'); WCCash=(D '-99.203')+(D '15.264')+(D '-4.240')+(D '-2.195')+(D '33.903')+(D '42.719')+(D '-9.249')+(D '116.863') }
    [pscustomobject]@{ Year=2022; Revenue=D('2248.598'); OperatingIncome=D('1207.640'); NetIncome=D('870.573'); IntangibleAmort=D('91.079'); Depreciation=D('26.893'); PropertyCapex=D('13.617'); CapitalizedSoftware=D('59.278'); SBC=D('58.043'); WCCash=(D '-6.624')+(D '-31.684')+(D '-3.781')+(D '1.337')+(D '-49.296')+(D '-22.432')+(D '10.654')+(D '72.752') }
    [pscustomobject]@{ Year=2023; Revenue=D('2528.920'); OperatingIncome=D('1384.609'); NetIncome=D('1148.592'); IntangibleAmort=D('114.429'); Depreciation=D('21.009'); PropertyCapex=D('22.757'); CapitalizedSoftware=D('68.094'); SBC=D('73.043'); WCCash=(D '-149.529')+(D '-21.931')+(D '1.564')+(D '-6.044')+(D '14.721')+(D '23.218')+(D '3.536')+(D '171.968') }
    [pscustomobject]@{ Year=2024; Revenue=D('2856.128'); OperatingIncome=D('1528.518'); NetIncome=D('1109.128'); IntangibleAmort=D('164.037'); Depreciation=D('16.978'); PropertyCapex=D('33.762'); CapitalizedSoftware=D('81.356'); SBC=D('96.365'); WCCash=(D '10.226')+(D '10.721')+(D '-9.622')+(D '4.963')+(D '16.183')+(D '6.445')+(D '9.589')+(D '46.060') }
    [pscustomobject]@{ Year=2025; Revenue=D('3134.459'); OperatingIncome=D('1713.567'); NetIncome=D('1202.305'); IntangibleAmort=D('169.480'); Depreciation=D('23.405'); PropertyCapex=D('39.319'); CapitalizedSoftware=D('90.542'); SBC=D('111.837'); WCCash=(D '-164.236')+(D '-20.849')+(D '-7.591')+(D '0.559')+(D '28.609')+(D '20.612')+(D '61.599')+(D '96.426') }
)

$historyCalculated = foreach ($h in $history) {
    $da = $h.IntangibleAmort + $h.Depreciation
    $combinedCapex = $h.PropertyCapex + $h.CapitalizedSoftware
    $wcInvestment = -$h.WCCash
    [pscustomobject]@{
        Year = $h.Year
        Revenue = F $h.Revenue
        OperatingMarginPct = F (Pct $h.OperatingIncome $h.Revenue) 2
        NetMarginPct = F (Pct $h.NetIncome $h.Revenue) 2
        DandA = F $da
        DandARevenuePct = F (Pct $da $h.Revenue) 2
        PropertyCapex = F $h.PropertyCapex
        CapitalizedSoftware = F $h.CapitalizedSoftware
        CombinedCapexRevenuePct = F (Pct $combinedCapex $h.Revenue) 2
        WCInvestment = F $wcInvestment
        WCInvestmentRevenuePct = F (Pct $wcInvestment $h.Revenue) 2
        SBC = F $h.SBC
        SBCRevenuePct = F (Pct $h.SBC $h.Revenue) 2
    }
}

$fy = [ordered]@{
    Revenue=D('3134.459'); NetIncome=D('1202.305'); DandA=(D '169.480')+(D '23.405')
    PropertyCapex=D('39.319'); CapitalizedSoftware=D('90.542')
    WCInvestment=-($history | Where-Object Year -eq 2025).WCCash
    DebtProceeds=D('2805.963'); DebtRepayments=D('1101.875')
    Acquisitions=D('0'); AcquisitionDeferredPayments=D('12.145')
}
$cytd = [ordered]@{
    Revenue=D('2609.8'); NetIncome=D('1099.0'); DandA=(D '130.9')+(D '18.6')
    PropertyCapex=D('27.2'); CapitalizedSoftware=D('96.7')
    WCInvestment=-((D '126.8')+(D '-21.6')+(D '-12.1')+(D '-9.5')+(D '-15.2')+(D '-23.5')+(D '-14.0')+(D '-200.4'))
    DebtProceeds=D('1250.0'); DebtRepayments=D('740.0')
    Acquisitions=D('174.7'); AcquisitionDeferredPayments=D('10.9')
}
$pytd = [ordered]@{
    Revenue=D('2311.9'); NetIncome=D('917.6'); DandA=(D '128.6')+(D '15.9')
    PropertyCapex=D('26.9'); CapitalizedSoftware=D('66.7')
    WCInvestment=-((D '79.3')+(D '-47.1')+(D '-1.0')+(D '1.1')+(D '31.9')+(D '-28.5')+(D '27.3')+(D '-162.3'))
    DebtProceeds=D('1931.9'); DebtRepayments=D('926.9')
    Acquisitions=D('0'); AcquisitionDeferredPayments=D('12.1')
}

$ttm = [ordered]@{}
foreach ($key in $fy.Keys) { $ttm[$key] = $fy[$key] + $cytd[$key] - $pytd[$key] }
$ttmNetBorrowing = $ttm.DebtProceeds - $ttm.DebtRepayments
$ttmAcquisitionReinvestment = $ttm.Acquisitions + $ttm.AcquisitionDeferredPayments
$ttmOwnerCash = $ttm.NetIncome + $ttm.DandA - $ttm.PropertyCapex - $ttm.WCInvestment - $ttm.CapitalizedSoftware - $ttmAcquisitionReinvestment + $ttmNetBorrowing
$ttmOwnerCashExNetBorrowing = $ttmOwnerCash - $ttmNetBorrowing

$segments = @(
    [pscustomobject]@{ Segment='Index'; Rev2025=D('1786.808'); Rev2024=D('1596.145'); Profit2025=D('1366.008'); Profit2024=D('1222.054') }
    [pscustomobject]@{ Segment='Analytics'; Rev2025=D('714.397'); Rev2024=D('675.089'); Profit2025=D('342.530'); Profit2024=D('328.295') }
    [pscustomobject]@{ Segment='Sustainability and Climate'; Rev2025=D('353.915'); Rev2024=D('326.601'); Profit2025=D('128.477'); Profit2024=D('104.708') }
    [pscustomobject]@{ Segment='Private Assets'; Rev2025=D('279.339'); Rev2024=D('258.293'); Profit2025=D('69.437'); Profit2024=D('61.427') }
)
$segmentCalculated = foreach ($s in $segments) {
    [pscustomobject]@{
        Segment=$s.Segment; Rev2025=F $s.Rev2025; Rev2024=F $s.Rev2024
        AdjEBITDA2025=F $s.Profit2025; AdjEBITDA2024=F $s.Profit2024
        Margin2025Pct=F (Pct $s.Profit2025 $s.Rev2025) 2
        Margin2024Pct=F (Pct $s.Profit2024 $s.Rev2024) 2
    }
}
$incrementalMargin = Pct ((D '1906.452')-(D '1716.484')) ((D '3134.459')-(D '2856.128'))
$indexEtfAum2025 = D('2011.0') # average equity ETF AUM, USD billions
$indexAbf2025 = D('770.670')
$indexUpperBoundBps = ($indexAbf2025 / $indexEtfAum2025) * (D '10') # $m/$bn converts to one-tenth of a basis point

$capitalAllocation = @(
    [pscustomobject]@{ Year=2021; Acquisitions=D('948.989'); Repurchases=D('198.374'); Dividends=D('302.449'); NetBorrowing=D('751.940') }
    [pscustomobject]@{ Year=2022; Acquisitions=D('0'); Repurchases=D('1397.506'); Dividends=D('372.915'); NetBorrowing=D('347.812') }
    [pscustomobject]@{ Year=2023; Acquisitions=D('727.342'); Repurchases=D('504.188'); Dividends=D('440.993'); NetBorrowing=(D '-8.750') }
    [pscustomobject]@{ Year=2024; Acquisitions=D('27.467'); Repurchases=D('885.266'); Dividends=D('509.109'); NetBorrowing=(D '556.875')-(D '559.063') }
    [pscustomobject]@{ Year=2025; Acquisitions=D('0'); Repurchases=D('2484.305'); Dividends=D('556.521'); NetBorrowing=(D '2805.963')-(D '1101.875') }
)
$capTotals = [pscustomobject]@{
    Acquisitions=($capitalAllocation | Measure-Object Acquisitions -Sum).Sum
    Repurchases=($capitalAllocation | Measure-Object Repurchases -Sum).Sum
    Dividends=($capitalAllocation | Measure-Object Dividends -Sum).Sum
    NetBorrowing=($capitalAllocation | Measure-Object NetBorrowing -Sum).Sum
}

$debt = @(
    [pscustomobject]@{ Instrument='4.000% notes'; Maturity='2029-11-15'; Principal=D('1000') }
    [pscustomobject]@{ Instrument='3.625% notes'; Maturity='2030-09-01'; Principal=D('900') }
    [pscustomobject]@{ Instrument='Revolver'; Maturity='2030-08-20'; Principal=D('810') }
    [pscustomobject]@{ Instrument='3.875% notes'; Maturity='2031-02-15'; Principal=D('1000') }
    [pscustomobject]@{ Instrument='3.625% notes'; Maturity='2031-11-01'; Principal=D('600') }
    [pscustomobject]@{ Instrument='3.250% notes'; Maturity='2033-08-15'; Principal=D('700') }
    [pscustomobject]@{ Instrument='5.250% notes'; Maturity='2035-09-01'; Principal=D('1250') }
    [pscustomobject]@{ Instrument='5.150% notes'; Maturity='2036-03-15'; Principal=D('500') }
)
$debtPrincipal = ($debt | Measure-Object Principal -Sum).Sum
$unrestrictedCash = (D '261.0') - (D '3.6')
$minimumOperatingCash = D('250.0')
$excessCash = $unrestrictedCash - $minimumOperatingCash
if ($excessCash -lt [decimal]0) { $excessCash = [decimal]0 }
$dilutedShares = (D '71.5') + (D '0.2')

"Decimal arithmetic test: 2 + 3 = $known"
"`nFIVE-YEAR HISTORY (USD millions; percentages of revenue)"
"Year | Revenue | Op margin | Net margin | D&A | D&A/revenue | Property capex | Capitalized software | Combined capex/revenue | WC investment | WC investment/revenue | SBC | SBC/revenue"
foreach ($row in $historyCalculated) {
    "$($row.Year) | $($row.Revenue) | $($row.OperatingMarginPct)% | $($row.NetMarginPct)% | $($row.DandA) | $($row.DandARevenuePct)% | $($row.PropertyCapex) | $($row.CapitalizedSoftware) | $($row.CombinedCapexRevenuePct)% | $($row.WCInvestment) | $($row.WCInvestmentRevenuePct)% | $($row.SBC) | $($row.SBCRevenuePct)%"
}

"TTM RECONCILIATION (FY2025 + 9M2026 - 9M2025)"
foreach ($key in @('Revenue','NetIncome','DandA','PropertyCapex','CapitalizedSoftware','WCInvestment','DebtProceeds','DebtRepayments','Acquisitions','AcquisitionDeferredPayments')) {
    "{0,-29} FY {1,12} + CYTD {2,12} - PYTD {3,12} = TTM {4,12}" -f $key,(F $fy[$key]),(F $cytd[$key]),(F $pytd[$key]),(F $ttm[$key])
}
"Net borrowing, TTM: $(F $ttmNetBorrowing)"
"Acquisition reinvestment, TTM: $(F $ttmAcquisitionReinvestment)"
"Owner cash incl. net borrowing, TTM: $(F $ttmOwnerCash)"
"Owner cash before net borrowing, TTM: $(F $ttmOwnerCashExNetBorrowing)"

"`nSEGMENTS (filed profit measure is Adjusted EBITDA)"
$segmentCalculated | Format-Table -AutoSize | Out-String -Width 200
"Consolidated incremental Adjusted EBITDA margin, 2024-2025: $(F $incrementalMargin 2)%"
"Index ABF / average equity ETF AUM upper-bound yield: $(F $indexUpperBoundBps 3) bps"

"`nCAPITAL ALLOCATION, 2021-2025 CASH FLOWS"
$capitalAllocation | Format-Table -AutoSize | Out-String -Width 180
"Totals: acquisitions $(F $capTotals.Acquisitions); repurchases $(F $capTotals.Repurchases); dividends $(F $capTotals.Dividends); net borrowing $(F $capTotals.NetBorrowing)"

"`nBALANCE SHEET / SHARES"
$debt | Format-Table -AutoSize | Out-String -Width 120
"Debt principal: $(F $debtPrincipal); filed carrying amount: 6,716.900"
"Unrestricted cash: $(F $unrestrictedCash); minimum operating cash judgment: $(F $minimumOperatingCash); excess cash: $(F $excessCash)"
"Diluted share count judgment: cover shares 71.500 + recent dilutive effect 0.200 = $(F $dilutedShares) million"
