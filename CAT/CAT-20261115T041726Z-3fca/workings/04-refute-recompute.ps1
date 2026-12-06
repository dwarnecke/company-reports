# Caterpillar Stage 04 refute: independent recomputation and correction
# All monetary values are USD millions except per-share values.
# Driver arrays are imported from the disclosed Stage 03 assumption register;
# no Stage 03 schedule result is used in the independent recomputation.

$ErrorActionPreference = 'Stop'

# Import the stated Stage 03 constants and outcome-driver arrays. Suppress that
# script's printed schedules, then retain its results only as the comparison
# column labelled "modeled".
$null = . .\03-model-dcf.ps1
$ModeledResults = $Results

# ---------- Filing-derived baseline recheck ----------
[decimal]$FyRevenue = 67589; [decimal]$CyRevenue = 58640; [decimal]$PyRevenue = 48456
[decimal]$FyNetIncome = 8884; [decimal]$CyNetIncome = 9429; [decimal]$PyNetIncome = 6482
[decimal]$FyDa = 2262; [decimal]$CyDa = 1826; [decimal]$PyDa = 1664
[decimal]$FyCapex = 2821; [decimal]$CyCapex = 2012; [decimal]$PyCapex = 1923
[decimal]$FyWc = 348; [decimal]$CyWc = 1678; [decimal]$PyWc = 806

$Ttm = [pscustomobject]@{
    Revenue = $FyRevenue + $CyRevenue - $PyRevenue
    NetIncome = $FyNetIncome + $CyNetIncome - $PyNetIncome
    DA = $FyDa + $CyDa - $PyDa
    Capex = $FyCapex + $CyCapex - $PyCapex
    WorkingCapitalInvestment = $FyWc + $CyWc - $PyWc
}
[decimal]$TtmOperatingProfit = 11151 + 11594 - 8491
[decimal]$TtmNopatProxy = $TtmOperatingProfit * (1 - (D '.23'))
[decimal]$TtmNopatOnOpeningBookCapital = $TtmNopatProxy / $OpeningInvestedCapital
[decimal]$Period1GuidanceMid = 67589 * (D '1.17')
[decimal]$ImpliedQ4GuidanceMid = $Period1GuidanceMid - 58640
[decimal]$FutureQ4GuidancePiece = $ImpliedQ4GuidanceMid * 47 / 92

function Invoke-IndependentModel {
    param(
        [pscustomobject]$O,
        [decimal]$Rate,
        [bool]$CorrectLeaseFunding = $false,
        [bool]$ZeroNetBorrowing = $false,
        [bool]$HoldPreFade = $false
    )

    # Rebuild every statement from the disclosed drivers. These variables do
    # not read Stage 03 schedule rows.
    [decimal]$pe = $O.Pe1; [decimal]$ci = $O.Ci1
    [decimal]$ri = $O.Ri1; [decimal]$fp = $O.Fp1
    [decimal]$debt = $OpeningMpeDebt
    [decimal]$ownerIc = $OpeningInvestedCapital - $OpeningMpeDebt
    [decimal]$nwc = $OpeningNwc
    [decimal]$netPpe = $OpeningNetPpe
    [decimal]$finRec = $OpeningFinanceReceivables
    [decimal]$assetFunding = -$OpeningAssetLinkedFunding
    [decimal]$previousFp = $BaseFp
    [decimal]$pvExplicit = 0
    [decimal]$discountFactor = 1
    [decimal]$maxBalanceError = 0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $growthIndex = $i
            if ($HoldPreFade -and ($i + 1 -gt $O.PreFadeYear)) {
                $growthIndex = $O.PreFadeYear - 1
            }
            $pe *= 1 + $O.PeGrowth[$growthIndex]
            $ci *= 1 + $O.CiGrowth[$growthIndex]
            $ri *= 1 + $O.RiGrowth[$growthIndex]
            $fp *= 1 + $O.FpGrowth[$growthIndex]
        }

        $ratioIndex = $i
        if ($HoldPreFade -and ($i + 1 -gt $O.PreFadeYear)) {
            $ratioIndex = $O.PreFadeYear - 1
        }

        [decimal]$grossMpe = $pe + $ci + $ri
        [decimal]$revenue = $grossMpe * (1 - (D '.08')) + $fp
        [decimal]$operatingProfit = `
            $pe * $O.PeMargin[$ratioIndex] + `
            $ci * $O.CiMargin[$ratioIndex] + `
            $ri * $O.RiMargin[$ratioIndex] + `
            $fp * $O.FpMargin[$ratioIndex] - `
            $grossMpe * $O.CorpCostRatio[$ratioIndex]

        [decimal]$openingDebt = $debt
        [decimal]$interest = $openingDebt * $O.MpeInterestRate[$ratioIndex]
        [decimal]$pbt = $operatingProfit - $interest
        [decimal]$tax = if ($pbt -gt 0) { $pbt * $GuidanceTax } else { 0 }
        [decimal]$netIncome = $pbt - $tax
        [decimal]$nopat = $operatingProfit * (1 - $GuidanceTax)

        [decimal]$capex = $revenue * $O.CapexRatio[$ratioIndex]
        [decimal]$da = $revenue * $O.DaRatio[$ratioIndex]
        [decimal]$wcInvestment = $revenue * $O.WcInvestmentRatio[$ratioIndex]
        [decimal]$leasedNet = $revenue * $O.LeasedNetRatio[$ratioIndex]
        [decimal]$financeAssetGrowth = if ($previousFp -ne 0) {
            $finRec * (($fp / $previousFp) - 1)
        } else { 0 }

        # Stage 03 funded only finance-receivable growth. The correction also
        # funds modeled net leased-equipment growth because the filing reports
        # that nearly all leased-equipment purchases sit in Financial Products.
        [decimal]$fundingEligibleGrowth = $financeAssetGrowth
        if ($CorrectLeaseFunding) { $fundingEligibleGrowth += $leasedNet }
        [decimal]$linkedFundingGrowth = $fundingEligibleGrowth * $FpFundedShare
        [decimal]$otherReinvestment = $financeAssetGrowth + $leasedNet - $linkedFundingGrowth
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($ZeroNetBorrowing) { 0 } else { $L * $netInvestment }
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing

        $debt += $netBorrowing
        $ownerIc += $netInvestment - $netBorrowing
        $nwc += $wcInvestment
        $netPpe += $capex + $leasedNet - $da
        $finRec += $financeAssetGrowth
        $assetFunding += $linkedFundingGrowth

        [decimal]$operatingIc = $OpeningRequiredLiquidity + $nwc + $netPpe + `
            $OpeningGoodwillIntangibles + $OpeningOtherNetOperatingAssets + `
            $finRec - $assetFunding
        [decimal]$financingIc = $debt + $ownerIc
        [decimal]$balanceError = $operatingIc - $financingIc
        if ($balanceError -lt 0) { $balanceError = -$balanceError }
        if ($balanceError -gt $maxBalanceError) { $maxBalanceError = $balanceError }

        $discountFactor *= 1 + $Rate
        [decimal]$pv = $ownerCash / $discountFactor
        $pvExplicit += $pv

        $rows += [pscustomobject]@{
            Period = $i + 1; EndDate = ('{0}-11-14' -f (2027 + $i))
            Revenue = $revenue; OperatingProfit = $operatingProfit
            OperatingMargin = $operatingProfit / $revenue; Interest = $interest; Tax = $tax
            NOPAT = $nopat; NetIncome = $netIncome; DA = $da; Capex = $capex
            WCInvestment = $wcInvestment; LeasedNet = $leasedNet
            FinanceAssetGrowth = $financeAssetGrowth; LinkedFundingGrowth = $linkedFundingGrowth
            OtherReinvestment = $otherReinvestment; NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing; OwnerCash = $ownerCash; Debt = $debt
            OwnerIC = $ownerIc; OperatingIC = $operatingIc; DiscountFactor = $discountFactor
        }
        $previousFp = $fp
    }

    $last = $rows[-1]
    [decimal]$terminalValue = ($last.OwnerCash * (1 + $O.TerminalGrowth)) / ($Rate - $O.TerminalGrowth)
    [decimal]$pvTerminal = $terminalValue / $last.DiscountFactor
    [decimal]$equityValue = $pvExplicit + $pvTerminal + $ExcessAssets
    [decimal]$perShare = $equityValue / $Shares

    # Refute-stage terminal test: operating return on new capital, measured on
    # NOPAT and total operating invested capital, before owner/debt allocation.
    [decimal]$nopatReinvestmentRate = if ($last.NOPAT -ne 0) {
        $last.NetInvestment / $last.NOPAT
    } else { 0 }
    [decimal]$growthImpliedRoc = if ($nopatReinvestmentRate -ne 0) {
        $O.TerminalGrowth / $nopatReinvestmentRate
    } else { 0 }
    [decimal]$bsIncrementalRoc = if (($rows[-1].OperatingIC - $rows[-2].OperatingIC) -ne 0) {
        ($rows[-1].NOPAT - $rows[-2].NOPAT) / ($rows[-1].OperatingIC - $rows[-2].OperatingIC)
    } else { 0 }

    [pscustomobject]@{
        Outcome = $O; Rows = $rows; PVExplicit = $pvExplicit; PVTerminal = $pvTerminal
        TerminalValue = $terminalValue; EquityValue = $equityValue; PerShare = $perShare
        NopatReinvestmentRate = $nopatReinvestmentRate; GrowthImpliedRoc = $growthImpliedRoc
        BsIncrementalRoc = $bsIncrementalRoc; MaxBalanceError = $maxBalanceError
    }
}

"Decimal sanity: {0}" -f ((D '.1') + (D '.2'))
"Rate recheck: {0} + {1} = {2}" -f $Treasury10Y,$ImpliedErp,$R
"TTM line | FY2025 | 9M2026 | 9M2025 | TTM"
"Revenue | {0} | {1} | {2} | {3}" -f $FyRevenue,$CyRevenue,$PyRevenue,$Ttm.Revenue
"Net income | {0} | {1} | {2} | {3}" -f $FyNetIncome,$CyNetIncome,$PyNetIncome,$Ttm.NetIncome
"D&A | {0} | {1} | {2} | {3}" -f $FyDa,$CyDa,$PyDa,$Ttm.DA
"Capex | {0} | {1} | {2} | {3}" -f $FyCapex,$CyCapex,$PyCapex,$Ttm.Capex
"Working-capital investment | {0} | {1} | {2} | {3}" -f $FyWc,$CyWc,$PyWc,$Ttm.WorkingCapitalInvestment
"TTM NOPAT proxy | operating profit {0} | tax 23% | NOPAT {1} | NOPAT/opening book IC {2:P6}" -f `
    $TtmOperatingProfit,$TtmNopatProxy,$TtmNopatOnOpeningBookCapital
"Period-1 timing recheck | FY guidance midpoint {0} | implied Q4 {1} | 47/92 future Q4 {2}" -f `
    $Period1GuidanceMid,$ImpliedQ4GuidanceMid,$FutureQ4GuidancePiece
""

$Audit = @{}
[decimal]$probability = 0
[decimal]$weightedModeled = 0
[decimal]$weightedCorrected = 0
foreach ($o in $Outcomes) {
    $modeledIndependent = Invoke-IndependentModel -O $o -Rate $R
    $corrected = Invoke-IndependentModel -O $o -Rate $R -CorrectLeaseFunding $true
    $correctedZero = Invoke-IndependentModel -O $o -Rate $R -CorrectLeaseFunding $true -ZeroNetBorrowing $true
    $correctedHold = Invoke-IndependentModel -O $o -Rate $R -CorrectLeaseFunding $true -HoldPreFade $true
    $correctedLow = Invoke-IndependentModel -O $o -Rate ($R - (D '.01')) -CorrectLeaseFunding $true
    $correctedHigh = Invoke-IndependentModel -O $o -Rate ($R + (D '.01')) -CorrectLeaseFunding $true
    $reported = $ModeledResults[$o.Id].Base.PerShare
    $reproductionError = $modeledIndependent.PerShare - $reported
    $effect = $corrected.PerShare - $reported
    $Audit[$o.Id] = [pscustomobject]@{
        Reported = $reported; IndependentOriginal = $modeledIndependent; Corrected = $corrected
        CorrectedZero = $correctedZero; CorrectedHold = $correctedHold
        CorrectedLow = $correctedLow; CorrectedHigh = $correctedHigh
        ReproductionError = $reproductionError; Effect = $effect
    }
    $probability += $o.Probability
    $weightedModeled += $o.Probability * $reported
    $weightedCorrected += $o.Probability * $corrected.PerShare

    "{0} | modeled {1:N6} | independent-original {2:N6} | reproduction error {3:N9} | corrected {4:N6} | effect {5:+0.000000;-0.000000;0.000000}" -f `
        $o.Id,$reported,$modeledIndependent.PerShare,$reproductionError,$corrected.PerShare,$effect
    "  PV explicit {0:N3}; PV terminal {1:N3}; zero-NB {2:N6}; pre-fade hold {3:N6}; r-100bp {4:N6}; r+100bp {5:N6}" -f `
        $corrected.PVExplicit,$corrected.PVTerminal,$correctedZero.PerShare,$correctedHold.PerShare,$correctedLow.PerShare,$correctedHigh.PerShare
    "  terminal NOPAT reinvestment {0:P6}; g/reinvestment {1:P6}; BS incremental NOPAT return {2:P6}; max balance error {3:N9}" -f `
        $corrected.NopatReinvestmentRate,$corrected.GrowthImpliedRoc,$corrected.BsIncrementalRoc,$corrected.MaxBalanceError
}

[decimal]$fundingReceipt1 = -1800
[decimal]$fundingReceipt2 = -2500
[decimal]$fundingDf1 = 1 + $R
[decimal]$fundingDf2 = $fundingDf1 * (1 + $R)
[decimal]$fundingPv = $fundingReceipt1 / $fundingDf1 + $fundingReceipt2 / $fundingDf2
[decimal]$fundingUnfloored = $fundingPv / $Shares
[decimal]$fundingFloored = if ($fundingUnfloored -lt 0) { 0 } else { $fundingUnfloored }
$probability += (D '.01')
$weightedModeled += (D '.01') * $fundingFloored
$weightedCorrected += (D '.01') * $fundingFloored

[decimal]$excessPerShareBound = -$ExcessAssets / $Shares
[decimal]$weightedExcessBound = $excessPerShareBound * (D '.99')
""
"O6 | owner funding PV {0:N6} | unfloored/share {1:N6} | floored/share {2:N6}" -f $fundingPv,$fundingUnfloored,$fundingFloored
"Probability total: {0:N9}" -f $probability
"Weighted modeled: {0:N6}; weighted corrected: {1:N6}; correction: {2:+0.000000;-0.000000;0.000000}" -f `
    $weightedModeled,$weightedCorrected,($weightedCorrected-$weightedModeled)
"Unsupported excess-asset downside bound: each operating outcome {0:N6}; weighted {1:N6}" -f `
    $excessPerShareBound,$weightedExcessBound
