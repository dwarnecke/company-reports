# BBW model-stage DCF calculations
# All monetary amounts are USD millions except per-share values. Percent inputs
# are decimals. Period t ends t years after the 2026-11-14 valuation date.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Common constants and rate inputs
$valuationDate = [datetime]'2026-11-14'
$treasury10Y = [decimal]0.0515       # U.S. Treasury, 2026-11-13
$impliedERP = [decimal]0.0441        # Damodaran, 2026-11-01, TTM adjusted payout
$r = $treasury10Y + $impliedERP
$shares = [decimal]12.330489         # million diluted shares
$excessAssets = [decimal]0           # revised from research-stage $3.601m

# Latest August 1, 2026 operating balance sheet
$latestDebt = [decimal]0
$latestOperatingCash = [decimal]13.601
$latestInventory = [decimal]81.130
$latestReceivables = [decimal]16.383
$latestPrepaids = [decimal]11.378
$latestDeferredTaxAssets = [decimal]7.180
$latestOtherAssets = [decimal]5.208
$latestAccountsPayable = [decimal]16.017
$latestAccruedExpenses = [decimal]14.731
$latestGiftCards = [decimal]13.789
$latestDeferredRevenue = [decimal]3.925
$latestOtherLongTermLiabilities = [decimal]1.131
$latestNetPPE = [decimal]79.058
$latestROUAsset = [decimal]119.760
$latestCurrentLeaseLiability = [decimal]28.138
$latestLongTermLeaseLiability = [decimal]97.373

$latestOperatingWC = $latestInventory + $latestReceivables + $latestPrepaids +
    $latestDeferredTaxAssets + $latestOtherAssets - $latestAccountsPayable -
    $latestAccruedExpenses - $latestGiftCards - $latestDeferredRevenue -
    $latestOtherLongTermLiabilities
$latestNetLeasePosition = $latestROUAsset - $latestCurrentLeaseLiability - $latestLongTermLeaseLiability
$latestInvestedCapital = $latestOperatingCash + $latestOperatingWC + $latestNetPPE + $latestNetLeasePosition
$L = $latestDebt / $latestInvestedCapital

# Valuation-date opening operating balance sheet estimate. No intervening balance
# sheet was filed. The working-capital, operating-cash and net-lease balances are
# held at August 1. Net PPE is rolled by a pro-rata share of FY2026 H2 guidance.
$fy2026CapexGuide = [decimal]25
$fy2026DAGuide = [decimal]17
$h1FY2026Capex = [decimal]15.421
$h1FY2026DA = [decimal]8.114
$stubDays = [decimal]105
$halfYearDays = [decimal]182
$stubCapex = ($fy2026CapexGuide - $h1FY2026Capex) * $stubDays / $halfYearDays
$stubDA = ($fy2026DAGuide - $h1FY2026DA) * $stubDays / $halfYearDays
$openingOperatingCash = $latestOperatingCash
$openingOperatingWC = $latestOperatingWC
$openingNetPPE = $latestNetPPE + $stubCapex - $stubDA
$openingNetLeasePosition = $latestNetLeasePosition
$openingDebt = [decimal]0
$openingInvestedCapital = $openingOperatingCash + $openingOperatingWC + $openingNetPPE + $openingNetLeasePosition

# Period-1 comparison inputs from the latest filing and guidance
$fy2026RevenueGuideLow = [decimal]500
$fy2026RevenueGuideHigh = [decimal]525
$fy2026AdjustedPretaxGuideLow = [decimal]53
$fy2026AdjustedPretaxGuideHigh = [decimal]61
$fy2026TaxGuide = [decimal]0.24
$q2Revenue = [decimal]115.291
$q2ReportedPretax = [decimal]11.631
$q2InterestIncomeRemoved = [decimal]0.552
$q2SBCreditRemoved = [decimal]0.800
$q2Pretax = $q2ReportedPretax - $q2InterestIncomeRemoved - $q2SBCreditRemoved
$q2Capex = [decimal]8.552
$q2DA = [decimal]4.112
$q2TaxRate = [decimal]0.247
$q2AnnualRevenue = $q2Revenue * [decimal]4
$q2AnnualPretax = $q2Pretax * [decimal]4
$q2PretaxMargin = $q2Pretax / $q2Revenue
$q2AnnualCapex = $q2Capex * [decimal]4
$q2AnnualDA = $q2DA * [decimal]4

# Outcome assumptions. P1 segment revenue is a seasonal bridge from the FY2026
# guide to the outcome's FY2027 mechanism. P2-P5 use the first-phase growth rates.
# P6-P10 use the second-phase rates, except O2 third-party growth fades from 8%
# to 4.5%, within two percentage points of its 2.5% terminal growth.
$remainingCurrentQ4Fraction = [decimal]78 / [decimal]91
$dtcQ4RevenueShare = [decimal]0.30
$thirdQ4RevenueShare = [decimal]0.20

function Get-Period1SegmentRevenue {
    param(
        [decimal]$FY2026Revenue,
        [decimal]$FY2026ThirdRevenue,
        [decimal]$FY2027Growth,
        [bool]$IsThirdParty
    )
    $fy2026SegmentRevenue = if ($IsThirdParty) { $FY2026ThirdRevenue } else { $FY2026Revenue - $FY2026ThirdRevenue }
    $fy2027SegmentRevenue = $fy2026SegmentRevenue * ([decimal]1 + $FY2027Growth)
    $q4Share = if ($IsThirdParty) { $thirdQ4RevenueShare } else { $dtcQ4RevenueShare }
    return $fy2027SegmentRevenue + $remainingCurrentQ4Fraction * $q4Share * ($fy2026SegmentRevenue - $fy2027SegmentRevenue)
}

$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Destination revival'; Probability=[decimal]0.28
        P1DTC=(Get-Period1SegmentRevenue ([decimal]525) ([decimal]43.876) ([decimal]0.05) $false)
        P1Third=(Get-Period1SegmentRevenue ([decimal]525) ([decimal]43.876) ([decimal]0.08) $true)
        DTCGrowthHigh=[decimal]0.05; ThirdGrowthHigh=[decimal]0.08
        DTCGrowth6=[decimal]0.03; DTCGrowth10=[decimal]0.03
        ThirdGrowth6=[decimal]0.05; ThirdGrowth10=[decimal]0.05
        TerminalGrowth=[decimal]0.03
        DTCCM1=[decimal]0.25; DTCCM5=[decimal]0.255; DTCCM10=[decimal]0.255
        ThirdCM1=[decimal]0.50; ThirdCM5=[decimal]0.50; ThirdCM10=[decimal]0.49
        Overhead1=[decimal]0.15; Overhead5=[decimal]0.152; Overhead10=[decimal]0.153
        DA5=[decimal]0.030; DA10=[decimal]0.030
        Capex1=[decimal]0.050; Capex5=[decimal]0.045; Capex10=[decimal]0.040
        OWC1=[decimal]0.140; OWC5=[decimal]0.140; OWC10=[decimal]0.135
    },
    [pscustomobject]@{
        ID='O2'; Name='Partner platform'; Probability=[decimal]0.24
        P1DTC=(Get-Period1SegmentRevenue ([decimal]512.5) ([decimal]43.876) ([decimal]0.01) $false)
        P1Third=(Get-Period1SegmentRevenue ([decimal]512.5) ([decimal]43.876) ([decimal]0.12) $true)
        DTCGrowthHigh=[decimal]0.01; ThirdGrowthHigh=[decimal]0.12
        DTCGrowth6=[decimal]0.005; DTCGrowth10=[decimal]0.005
        ThirdGrowth6=[decimal]0.08; ThirdGrowth10=[decimal]0.045
        TerminalGrowth=[decimal]0.025
        DTCCM1=[decimal]0.24; DTCCM5=[decimal]0.24; DTCCM10=[decimal]0.24
        ThirdCM1=[decimal]0.50; ThirdCM5=[decimal]0.52; ThirdCM10=[decimal]0.51
        Overhead1=[decimal]0.15; Overhead5=[decimal]0.145; Overhead10=[decimal]0.143
        DA5=[decimal]0.028; DA10=[decimal]0.026
        Capex1=[decimal]0.040; Capex5=[decimal]0.034; Capex10=[decimal]0.031
        OWC1=[decimal]0.145; OWC5=[decimal]0.150; OWC10=[decimal]0.155
    },
    [pscustomobject]@{
        ID='O3'; Name='Mature plateau'; Probability=[decimal]0.36
        P1DTC=(Get-Period1SegmentRevenue ([decimal]505) ([decimal]43.876) ([decimal]0.00) $false)
        P1Third=(Get-Period1SegmentRevenue ([decimal]505) ([decimal]43.876) ([decimal]0.04) $true)
        DTCGrowthHigh=[decimal]0.00; ThirdGrowthHigh=[decimal]0.04
        DTCGrowth6=[decimal]0.01; DTCGrowth10=[decimal]0.01
        ThirdGrowth6=[decimal]0.03; ThirdGrowth10=[decimal]0.03
        TerminalGrowth=[decimal]0.02
        DTCCM1=[decimal]0.235; DTCCM5=[decimal]0.235; DTCCM10=[decimal]0.225
        ThirdCM1=[decimal]0.48; ThirdCM5=[decimal]0.48; ThirdCM10=[decimal]0.47
        Overhead1=[decimal]0.15; Overhead5=[decimal]0.153; Overhead10=[decimal]0.162
        DA5=[decimal]0.030; DA10=[decimal]0.030
        Capex1=[decimal]0.040; Capex5=[decimal]0.040; Capex10=[decimal]0.040
        OWC1=[decimal]0.140; OWC5=[decimal]0.140; OWC10=[decimal]0.138
    },
    [pscustomobject]@{
        ID='O4'; Name='Brand erosion'; Probability=[decimal]0.12
        P1DTC=(Get-Period1SegmentRevenue ([decimal]500) ([decimal]43.876) ([decimal]-0.04) $false)
        P1Third=(Get-Period1SegmentRevenue ([decimal]500) ([decimal]43.876) ([decimal]-0.02) $true)
        DTCGrowthHigh=[decimal]-0.04; ThirdGrowthHigh=[decimal]-0.02
        DTCGrowth6=[decimal]-0.01; DTCGrowth10=[decimal]-0.01
        ThirdGrowth6=[decimal]0.00; ThirdGrowth10=[decimal]0.00
        TerminalGrowth=[decimal]0.01
        DTCCM1=[decimal]0.16; DTCCM5=[decimal]0.165; DTCCM10=[decimal]0.165
        ThirdCM1=[decimal]0.35; ThirdCM5=[decimal]0.36; ThirdCM10=[decimal]0.35
        Overhead1=[decimal]0.152; Overhead5=[decimal]0.153; Overhead10=[decimal]0.152
        DA5=[decimal]0.030; DA10=[decimal]0.027
        Capex1=[decimal]0; Capex5=[decimal]0.035; Capex10=[decimal]0.030
        OWC1=[decimal]0.145; OWC5=[decimal]0.125; OWC10=[decimal]0.115
    }
)

# O4 period-1 capex is the $25m guided amount. Assigning the ratio after the
# revenue bridge keeps the dollar amount exact without duplicating its revenue.
$o4Assumptions = $outcomes | Where-Object ID -eq 'O4'
$o4Assumptions.Capex1 = [decimal]25 / ([decimal]$o4Assumptions.P1DTC + [decimal]$o4Assumptions.P1Third)

function Interpolate-ThreePoint {
    param([int]$Year, [decimal]$Value1, [decimal]$Value5, [decimal]$Value10)
    if ($Year -le 5) {
        return $Value1 + ($Value5 - $Value1) * [decimal]($Year - 1) / [decimal]4
    }
    return $Value5 + ($Value10 - $Value5) * [decimal]($Year - 5) / [decimal]5
}

function Interpolate-TwoPoint {
    param([int]$Year, [int]$StartYear, [int]$EndYear, [decimal]$StartValue, [decimal]$EndValue)
    return $StartValue + ($EndValue - $StartValue) * [decimal]($Year - $StartYear) / [decimal]($EndYear - $StartYear)
}

function New-Schedule {
    param(
        [pscustomobject]$Outcome,
        [bool]$HoldPreFade = $false
    )

    $rows = [System.Collections.Generic.List[object]]::new()
    $previousDTC = [decimal]0
    $previousThird = [decimal]0
    $previousOWC = $openingOperatingWC
    $previousNetPPE = $openingNetPPE
    $previousDebt = $openingDebt
    $discountFactor = [decimal]1

    for ($year = 1; $year -le 10; $year++) {
        if ($year -eq 1) {
            $dtcRevenue = [decimal]$Outcome.P1DTC
            $thirdRevenue = [decimal]$Outcome.P1Third
            $dtcGrowth = $null
            $thirdGrowth = $null
        } else {
            if (($year -le 5) -or $HoldPreFade) {
                $dtcGrowth = [decimal]$Outcome.DTCGrowthHigh
                $thirdGrowth = [decimal]$Outcome.ThirdGrowthHigh
            } else {
                $dtcGrowth = Interpolate-TwoPoint $year 6 10 ([decimal]$Outcome.DTCGrowth6) ([decimal]$Outcome.DTCGrowth10)
                $thirdGrowth = Interpolate-TwoPoint $year 6 10 ([decimal]$Outcome.ThirdGrowth6) ([decimal]$Outcome.ThirdGrowth10)
            }
            $dtcRevenue = $previousDTC * ([decimal]1 + $dtcGrowth)
            $thirdRevenue = $previousThird * ([decimal]1 + $thirdGrowth)
        }

        $revenue = $dtcRevenue + $thirdRevenue

        if ($HoldPreFade -and $year -ge 6) {
            $dtcCM = [decimal]$Outcome.DTCCM5
            $thirdCM = [decimal]$Outcome.ThirdCM5
            $overheadRatio = [decimal]$Outcome.Overhead5
            $daRatio = [decimal]$Outcome.DA5
            $capexRatio = [decimal]$Outcome.Capex5
            $owcRatio = [decimal]$Outcome.OWC5
        } else {
            $dtcCM = Interpolate-ThreePoint $year ([decimal]$Outcome.DTCCM1) ([decimal]$Outcome.DTCCM5) ([decimal]$Outcome.DTCCM10)
            $thirdCM = Interpolate-ThreePoint $year ([decimal]$Outcome.ThirdCM1) ([decimal]$Outcome.ThirdCM5) ([decimal]$Outcome.ThirdCM10)
            $overheadRatio = Interpolate-ThreePoint $year ([decimal]$Outcome.Overhead1) ([decimal]$Outcome.Overhead5) ([decimal]$Outcome.Overhead10)
            if ($year -eq 1) {
                $daRatio = $fy2026DAGuide / $revenue
            } else {
                $daRatio1 = $fy2026DAGuide / ([decimal]$Outcome.P1DTC + [decimal]$Outcome.P1Third)
                $daRatio = Interpolate-ThreePoint $year $daRatio1 ([decimal]$Outcome.DA5) ([decimal]$Outcome.DA10)
            }
            $capexRatio = Interpolate-ThreePoint $year ([decimal]$Outcome.Capex1) ([decimal]$Outcome.Capex5) ([decimal]$Outcome.Capex10)
            $owcRatio = Interpolate-ThreePoint $year ([decimal]$Outcome.OWC1) ([decimal]$Outcome.OWC5) ([decimal]$Outcome.OWC10)
        }

        $dtcContribution = $dtcRevenue * $dtcCM
        $thirdContribution = $thirdRevenue * $thirdCM
        $unallocatedOverhead = $revenue * $overheadRatio
        $operatingProfitBeforeInterest = $dtcContribution + $thirdContribution - $unallocatedOverhead
        $interestExpense = $previousDebt * [decimal]0
        $pretaxIncome = $operatingProfitBeforeInterest - $interestExpense
        $taxExpense = if ($pretaxIncome -gt 0) { $pretaxIncome * $fy2026TaxGuide } else { [decimal]0 }
        $netIncome = $pretaxIncome - $taxExpense

        $da = $revenue * $daRatio
        $capex = $revenue * $capexRatio
        $owc = $revenue * $owcRatio
        $wcInvestment = $owc - $previousOWC
        $otherReinvestment = [decimal]0
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = $L * $netInvestment
        $endingDebt = $previousDebt + $netBorrowing
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing

        $endingNetPPE = $previousNetPPE + $capex - $da
        $investedCapital = $openingOperatingCash + $owc + $endingNetPPE + $openingNetLeasePosition

        $discountFactor = $discountFactor * ([decimal]1 + $r)
        $pvOwnerCash = $ownerCash / $discountFactor
        $periodEnd = $valuationDate.AddYears($year).ToString('yyyy-MM-dd')

        $rows.Add([pscustomobject]@{
            Year=$year; PeriodEnd=$periodEnd
            DTCGrowth=$dtcGrowth; ThirdGrowth=$thirdGrowth
            DTCRevenue=$dtcRevenue; ThirdRevenue=$thirdRevenue; Revenue=$revenue
            DTCCM=$dtcCM; ThirdCM=$thirdCM; DTCContribution=$dtcContribution; ThirdContribution=$thirdContribution
            OverheadRatio=$overheadRatio; UnallocatedOverhead=$unallocatedOverhead
            OperatingProfit=$operatingProfitBeforeInterest; Interest=$interestExpense; Pretax=$pretaxIncome
            TaxRate=$fy2026TaxGuide; Tax=$taxExpense; NetIncome=$netIncome
            DARatio=$daRatio; DA=$da; CapexRatio=$capexRatio; Capex=$capex
            OWCRatio=$owcRatio; OWC=$owc; WCInvestment=$wcInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; L=$L; NetBorrowing=$netBorrowing
            OwnerCash=$ownerCash; OwnerCashMargin=($ownerCash/$revenue)
            OperatingCash=$openingOperatingCash; NetPPE=$endingNetPPE; NetLease=$openingNetLeasePosition
            Debt=$endingDebt; InvestedCapital=$investedCapital
            DiscountFactor=$discountFactor; PVOwnerCash=$pvOwnerCash
        })

        $previousDTC = $dtcRevenue
        $previousThird = $thirdRevenue
        $previousOWC = $owc
        $previousNetPPE = $endingNetPPE
        $previousDebt = $endingDebt
    }
    return ,$rows.ToArray()
}

function Get-Valuation {
    param(
        [pscustomobject]$Outcome,
        [object[]]$Schedule,
        [decimal]$DiscountRate = $r,
        [bool]$HoldPreFade = $false
    )

    $year10 = $Schedule[-1]
    $g = [decimal]$Outcome.TerminalGrowth
    $dtcRevenue11 = [decimal]$year10.DTCRevenue * ([decimal]1 + $g)
    $thirdRevenue11 = [decimal]$year10.ThirdRevenue * ([decimal]1 + $g)
    $revenue11 = $dtcRevenue11 + $thirdRevenue11

    if ($HoldPreFade) {
        $dtcCM = [decimal]$Outcome.DTCCM5
        $thirdCM = [decimal]$Outcome.ThirdCM5
        $overheadRatio = [decimal]$Outcome.Overhead5
        $daRatio = [decimal]$Outcome.DA5
        $capexRatio = [decimal]$Outcome.Capex5
        $owcRatio = [decimal]$Outcome.OWC5
    } else {
        $dtcCM = [decimal]$Outcome.DTCCM10
        $thirdCM = [decimal]$Outcome.ThirdCM10
        $overheadRatio = [decimal]$Outcome.Overhead10
        $daRatio = [decimal]$Outcome.DA10
        $capexRatio = [decimal]$Outcome.Capex10
        $owcRatio = [decimal]$Outcome.OWC10
    }

    $dtcContribution11 = $dtcRevenue11 * $dtcCM
    $thirdContribution11 = $thirdRevenue11 * $thirdCM
    $overhead11 = $revenue11 * $overheadRatio
    $pretax11 = $dtcContribution11 + $thirdContribution11 - $overhead11
    $tax11 = if ($pretax11 -gt 0) { $pretax11 * $fy2026TaxGuide } else { [decimal]0 }
    $netIncome11 = $pretax11 - $tax11
    $da11 = $revenue11 * $daRatio
    $capex11 = $revenue11 * $capexRatio
    $owc11 = $revenue11 * $owcRatio
    $wcInvestment11 = $owc11 - [decimal]$year10.OWC
    $otherReinvestment11 = [decimal]0
    $netInvestment11 = $capex11 - $da11 + $wcInvestment11 + $otherReinvestment11
    $netBorrowing11 = $L * $netInvestment11
    $ownerCash11 = $netIncome11 + $da11 - $capex11 - $wcInvestment11 - $otherReinvestment11 + $netBorrowing11
    $netPPE11 = [decimal]$year10.NetPPE + $capex11 - $da11
    $investedCapital11 = $openingOperatingCash + $owc11 + $netPPE11 + $openingNetLeasePosition

    $pvExplicit = [decimal]0
    $factor = [decimal]1
    foreach ($row in $Schedule) {
        $factor = $factor * ([decimal]1 + $DiscountRate)
        $pvExplicit += [decimal]$row.OwnerCash / $factor
    }
    $terminalValue10 = $ownerCash11 / ($DiscountRate - $g)
    $pvTerminal = $terminalValue10 / $factor
    $unflooredEquityValue = $pvExplicit + $pvTerminal + $excessAssets
    $equityValue = if ($unflooredEquityValue -lt 0) { [decimal]0 } else { $unflooredEquityValue }
    $perShare = $equityValue / $shares
    $unflooredPerShare = $unflooredEquityValue / $shares
    $reinvestmentRate = $netInvestment11 / $netIncome11
    $impliedReturnOnNewCapital = $g / $reinvestmentRate
    $incrementalInvestedCapital = $investedCapital11 - [decimal]$year10.InvestedCapital
    $balanceSheetRONIC = ([decimal]$netIncome11 - [decimal]$year10.NetIncome) / $incrementalInvestedCapital

    return [pscustomobject]@{
        ID=$Outcome.ID; Name=$Outcome.Name; DiscountRate=$DiscountRate; G=$g
        PVExplicit=$pvExplicit; TerminalRevenue=$revenue11; TerminalPretax=$pretax11
        TerminalPretaxMargin=($pretax11/$revenue11); TerminalNetIncome=$netIncome11
        TerminalDA=$da11; TerminalDARatio=$daRatio; TerminalCapex=$capex11; TerminalCapexRatio=$capexRatio
        TerminalOWC=$owc11; TerminalOWCRatio=$owcRatio; TerminalWCInvestment=$wcInvestment11
        TerminalOtherReinvestment=$otherReinvestment11; TerminalNetInvestment=$netInvestment11
        TerminalNetBorrowing=$netBorrowing11; TerminalOwnerCash=$ownerCash11
        TerminalOwnerCashMargin=($ownerCash11/$revenue11); TerminalValue10=$terminalValue10
        PVTerminal=$pvTerminal; UnflooredEquityValue=$unflooredEquityValue; EquityValue=$equityValue
        UnflooredPerShare=$unflooredPerShare; PerShare=$perShare
        ReinvestmentRate=$reinvestmentRate; ImpliedReturnOnNewCapital=$impliedReturnOnNewCapital
        TerminalInvestedCapital=$investedCapital11; IncrementalInvestedCapital=$incrementalInvestedCapital
        BalanceSheetRONIC=$balanceSheetRONIC
    }
}

function Pct([decimal]$Value) { return $Value * [decimal]100 }

# Known-value arithmetic and policy checks
$decimalCheck = [decimal]1 / [decimal]8
if ($decimalCheck -ne [decimal]0.125) { throw 'Decimal arithmetic check failed' }
if ($r -ne [decimal]0.0956) { throw "Rate check failed: $r" }
$probabilityTotal = [decimal](($outcomes | Measure-Object -Property Probability -Sum).Sum)
if ($probabilityTotal -ne [decimal]1) { throw "Probability check failed: $probabilityTotal" }

"Decimal test: 1 / 8 = {0} (expected 0.125)" -f $decimalCheck
"Rate: {0:P4} = Treasury {1:P2} + ERP {2:P2}" -f $r,$treasury10Y,$impliedERP
"Latest operating WC: {0:N3}" -f $latestOperatingWC
"Latest net lease position: {0:N3}" -f $latestNetLeasePosition
"Latest invested capital: {0:N3}; debt {1:N3}; L {2:P4}" -f $latestInvestedCapital,$latestDebt,$L
"Stub capex {0:N3}; stub D&A {1:N3}; valuation-date opening net PPE {2:N3}; opening IC {3:N3}" -f $stubCapex,$stubDA,$openingNetPPE,$openingInvestedCapital
"Diluted shares: {0:N6}m; excess assets: {1:N3}; probability total: {2:N9}" -f $shares,$excessAssets,$probabilityTotal

"`nPeriod-1 comparison basis:"
"FY2026 revenue guide {0:N1}-{1:N1}; adjusted pretax guide {2:N1}-{3:N1}; capex {4:N1}; D&A {5:N1}; tax {6:P1}" -f $fy2026RevenueGuideLow,$fy2026RevenueGuideHigh,$fy2026AdjustedPretaxGuideLow,$fy2026AdjustedPretaxGuideHigh,$fy2026CapexGuide,$fy2026DAGuide,$fy2026TaxGuide
"Q2 normalized pretax {0:N3} = reported {1:N3} - interest income {2:N3} - unusual SBC credit {3:N3}" -f $q2Pretax,$q2ReportedPretax,$q2InterestIncomeRemoved,$q2SBCreditRemoved
"Q2 annualized: revenue {0:N3}; pretax {1:N3}; margin {2:P2}; capex {3:N3}; D&A {4:N3}; tax {5:P1}" -f $q2AnnualRevenue,$q2AnnualPretax,$q2PretaxMargin,$q2AnnualCapex,$q2AnnualDA,$q2TaxRate

$modelResults = [System.Collections.Generic.List[object]]::new()
$weightedValue = [decimal]0

foreach ($outcome in $outcomes) {
    $schedule = New-Schedule $outcome $false
    $priorICForCheck = $openingInvestedCapital
    foreach ($checkRow in $schedule) {
        $bridgeCheck = [decimal]$checkRow.NetIncome + [decimal]$checkRow.DA - [decimal]$checkRow.Capex - [decimal]$checkRow.WCInvestment - [decimal]$checkRow.OtherReinvestment + [decimal]$checkRow.NetBorrowing
        if ([math]::Abs([decimal]($bridgeCheck - [decimal]$checkRow.OwnerCash)) -gt [decimal]0.000000001) { throw "Owner-cash bridge failed for $($outcome.ID) P$($checkRow.Year)" }
        $capitalChangeCheck = [decimal]$checkRow.InvestedCapital - $priorICForCheck
        if ([math]::Abs([decimal]($capitalChangeCheck - [decimal]$checkRow.NetInvestment)) -gt [decimal]0.000000001) { throw "Invested-capital roll failed for $($outcome.ID) P$($checkRow.Year)" }
        $priorICForCheck = [decimal]$checkRow.InvestedCapital
    }
    $valuation = Get-Valuation $outcome $schedule $r $false
    $lowRateValuation = Get-Valuation $outcome $schedule ($r - [decimal]0.01) $false
    $highRateValuation = Get-Valuation $outcome $schedule ($r + [decimal]0.01) $false
    $preFadeSchedule = New-Schedule $outcome $true
    $preFadeValuation = Get-Valuation $outcome $preFadeSchedule $r $true
    $weightedValue += [decimal]$outcome.Probability * [decimal]$valuation.PerShare

    $modelResults.Add([pscustomobject]@{
        ID=$outcome.ID; Name=$outcome.Name; Probability=$outcome.Probability
        Schedule=$schedule; Valuation=$valuation
        LowRatePerShare=$lowRateValuation.PerShare; HighRatePerShare=$highRateValuation.PerShare
        PreFadePerShare=$preFadeValuation.PerShare; PreFadeValuation=$preFadeValuation
    })

    "`n===== {0} {1} =====" -f $outcome.ID,$outcome.Name
    "P1 revenue {0:N3}; pretax margin {1:P2}; capex {2:N3}; D&A {3:N3}; tax {4:P1}" -f $schedule[0].Revenue,($schedule[0].Pretax/$schedule[0].Revenue),$schedule[0].Capex,$schedule[0].DA,$schedule[0].TaxRate
    "Income and owner-cash schedule:"
    $schedule | Select-Object Year,PeriodEnd,
        @{N='DTCRev';E={"{0:N3}" -f $_.DTCRevenue}},
        @{N='ThirdRev';E={"{0:N3}" -f $_.ThirdRevenue}},
        @{N='Revenue';E={"{0:N3}" -f $_.Revenue}},
        @{N='Pretax';E={"{0:N3}" -f $_.Pretax}},
        @{N='PretaxMargin';E={"{0:P2}" -f ($_.Pretax/$_.Revenue)}},
        @{N='Tax';E={"{0:N3}" -f $_.Tax}},
        @{N='NetIncome';E={"{0:N3}" -f $_.NetIncome}},
        @{N='DA';E={"{0:N3}" -f $_.DA}},
        @{N='Capex';E={"{0:N3}" -f $_.Capex}},
        @{N='WCInv';E={"{0:N3}" -f $_.WCInvestment}},
        @{N='NetBorrow';E={"{0:N3}" -f $_.NetBorrowing}},
        @{N='OwnerCash';E={"{0:N3}" -f $_.OwnerCash}},
        @{N='OCFMargin';E={"{0:P2}" -f $_.OwnerCashMargin}} | Format-Table -AutoSize

    "Operating balance sheet and discount schedule:"
    $schedule | Select-Object Year,PeriodEnd,
        @{N='OpCash';E={"{0:N3}" -f $_.OperatingCash}},
        @{N='OWC';E={"{0:N3}" -f $_.OWC}},
        @{N='NetPPE';E={"{0:N3}" -f $_.NetPPE}},
        @{N='NetLease';E={"{0:N3}" -f $_.NetLease}},
        @{N='Debt';E={"{0:N3}" -f $_.Debt}},
        @{N='InvestedCapital';E={"{0:N3}" -f $_.InvestedCapital}},
        @{N='DiscountFactor';E={"{0:N6}" -f $_.DiscountFactor}},
        @{N='PVOwnerCash';E={"{0:N3}" -f $_.PVOwnerCash}} | Format-Table -AutoSize

    "Terminal: revenue {0:N3}; pretax margin {1:P2}; net income {2:N3}; D&A {3:N3}; capex {4:N3}; OWC {5:N3}; WC investment {6:N3}; net reinvestment {7:N3}; owner cash {8:N3} ({9:P2})" -f $valuation.TerminalRevenue,$valuation.TerminalPretaxMargin,$valuation.TerminalNetIncome,$valuation.TerminalDA,$valuation.TerminalCapex,$valuation.TerminalOWC,$valuation.TerminalWCInvestment,$valuation.TerminalNetInvestment,$valuation.TerminalOwnerCash,$valuation.TerminalOwnerCashMargin
    "Terminal reinvestment rate {0:P2}; g/reinvestment {1:P2}; balance-sheet RONIC {2:P2}; hurdle {3:P2}" -f $valuation.ReinvestmentRate,$valuation.ImpliedReturnOnNewCapital,$valuation.BalanceSheetRONIC,$r
    "PV explicit {0:N3}; terminal value at P10 {1:N3}; PV terminal {2:N3}; equity {3:N3}; unfloored/share {4:C2}; reported/share {5:C2}" -f $valuation.PVExplicit,$valuation.TerminalValue10,$valuation.PVTerminal,$valuation.EquityValue,$valuation.UnflooredPerShare,$valuation.PerShare
    "Sensitivity per share: r-100bp {0:C2}; base {1:C2}; r+100bp {2:C2}; P6-P10 ratios held at P5 {3:C2}" -f $lowRateValuation.PerShare,$valuation.PerShare,$highRateValuation.PerShare,$preFadeValuation.PerShare
}

"`nWeighted scenario value per share: {0:C2}" -f $weightedValue
"Outcome summary:"
$modelResults | ForEach-Object {
    [pscustomobject]@{
        ID=$_.ID; Name=$_.Name; Probability=("{0:P0}" -f $_.Probability)
        PerShare=("{0:C2}" -f $_.Valuation.PerShare)
        Weighted=("{0:C2}" -f ([decimal]$_.Probability * [decimal]$_.Valuation.PerShare))
        ZeroBorrowing=("{0:C2}" -f $_.Valuation.PerShare)
        LowRate=("{0:C2}" -f $_.LowRatePerShare)
        HighRate=("{0:C2}" -f $_.HighRatePerShare)
        PreFade=("{0:C2}" -f $_.PreFadePerShare)
    }
} | Format-Table -AutoSize

"`nCompact reproducibility rows (USD millions):"
foreach ($result in $modelResults) {
    "DETAIL|{0}|Period|DTC|Third|Revenue|Pretax|Tax|NetIncome|DA|Capex|WCInvestment|OtherReinvestment|NetBorrowing|OwnerCash|OWC|NetPPE|InvestedCapital|PVOwnerCash" -f $result.ID
    foreach ($row in $result.Schedule) {
        "DETAIL|{0}|{1}|{2:N3}|{3:N3}|{4:N3}|{5:N3}|{6:N3}|{7:N3}|{8:N3}|{9:N3}|{10:N3}|{11:N3}|{12:N3}|{13:N3}|{14:N3}|{15:N3}|{16:N3}|{17:N3}" -f $result.ID,$row.PeriodEnd,$row.DTCRevenue,$row.ThirdRevenue,$row.Revenue,$row.Pretax,$row.Tax,$row.NetIncome,$row.DA,$row.Capex,$row.WCInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCash,$row.OWC,$row.NetPPE,$row.InvestedCapital,$row.PVOwnerCash
    }
}
