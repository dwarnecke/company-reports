# KLAR (Klarna Group plc) Stage 04 independent refutation and recomputation
# Units: USD millions except per-share amounts, percentages, and GMV (also USD millions).

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required arithmetic sanity check.
if (([decimal]10 / [decimal]4) -ne [decimal]2.5) { throw 'Decimal arithmetic sanity check failed.' }

# Re-derived TTM inputs: FY2025 + H1 2026 - H1 2025.
$ttmInputs = [ordered]@{
    Revenue = [decimal[]](3509,2054,1524)
    CommonNetIncome = [decimal[]](-294,-1,-153)
    DaAndImpairments = [decimal[]](125,44,77)
    Capex = [decimal[]](30,16,14)
    WorkingCapitalInvestment = [decimal[]](172,-12,-165)
    Sbc = [decimal[]](157,67,85)
}

function Get-Ttm([decimal[]]$x) { return $x[0] + $x[1] - $x[2] }

# Common valuation constants, independently re-entered from the primary sources.
[decimal]$treasury10y = [decimal]5.10 / [decimal]100
[decimal]$impliedErp = [decimal]4.41 / [decimal]100
[decimal]$r = $treasury10y + $impliedErp
[decimal]$shares = [decimal]449.226682
[decimal]$excessAssets = 0

# June 30, 2026 funding claims.
[decimal]$seniorNotes = 399
[decimal]$subordinatedNotes = 179
[decimal]$commercialPaper = 92
[decimal]$leaseLiabilities = 65
[decimal]$generalDebtJune = $seniorNotes + $subordinatedNotes + $commercialPaper + $leaseLiabilities
[decimal]$commonEquityJune = 2441
[decimal]$nonControllingEquityJune = 225
[decimal]$totalEquityJune = $commonEquityJune + $nonControllingEquityJune

# The modeled ratio omitted non-controlling equity. The corrected operating-capital ratio includes
# every financing claim that funds the consolidated operating balance sheet.
[decimal]$modeledInvestedCapitalJune = $generalDebtJune + $commonEquityJune
[decimal]$correctInvestedCapitalJune = $generalDebtJune + $totalEquityJune
[decimal]$modeledL = $generalDebtJune / $modeledInvestedCapitalJune
[decimal]$correctL = $generalDebtJune / $correctInvestedCapitalJune

# June 30 operating-balance-sheet anchors. The 88% allocation is retained as an unverified model
# allocation so this script isolates arithmetic and transcription differences from assumption disputes.
[decimal]$grossCreditPartnerAssetsJune = 8831 + 718 + 204 + 279
[decimal]$allocatedOperatingFundingJune = $grossCreditPartnerAssetsJune * [decimal]0.88
[decimal]$netCreditPartnerAssetsJune = $grossCreditPartnerAssetsJune - $allocatedOperatingFundingJune
[decimal]$fixedAssetsJune = 34 + 345
[decimal]$goodwillJune = 664
[decimal]$modeledOtherOperatingNetJune = $modeledInvestedCapitalJune - $netCreditPartnerAssetsJune - $fixedAssetsJune - $goodwillJune
[decimal]$correctOtherOperatingNetJune = $correctInvestedCapitalJune - $netCreditPartnerAssetsJune - $fixedAssetsJune - $goodwillJune

# June 30 to November 12 roll-forward: receipts during this interval are excluded from the DCF.
[decimal]$fy26RevenueGuideMid = 4120
[decimal]$h1Revenue = 2054
[decimal]$q3RevenueGuideMid = 960
[decimal]$q4RevenueImplied = $fy26RevenueGuideMid - $h1Revenue - $q3RevenueGuideMid
[decimal]$postJuneRevenue = $q3RevenueGuideMid + ([decimal]43 / [decimal]92) * $q4RevenueImplied
[decimal]$postJuneDa = $postJuneRevenue * [decimal]0.0214
[decimal]$postJuneCapex = $postJuneRevenue * [decimal]0.0078
[decimal]$postJuneWc = $postJuneRevenue * [decimal]0.0050
[decimal]$postJuneOther = $postJuneRevenue * [decimal]0.0270
[decimal]$postJuneNetInvestment = $postJuneCapex - $postJuneDa + $postJuneWc + $postJuneOther

# FY2026 component timing used to re-derive period 1.
[decimal]$fy26GmvGuideMid = 150000
[decimal]$h1Gmv = 70316
[decimal]$q2Gmv = 36648
[decimal]$q1Gmv = $h1Gmv - $q2Gmv
[decimal]$q3GmvGuideMid = 35500
[decimal]$q4GmvImplied = $fy26GmvGuideMid - $h1Gmv - $q3GmvGuideMid
[decimal]$q1Revenue = 1012
[decimal]$q2Revenue = 1042
[decimal]$q3Revenue = 960
[decimal]$q4Revenue = 1106
[decimal]$futureQ4Fraction = [decimal]49 / [decimal]92
[decimal]$nextQ4ElapsedFraction = [decimal]43 / [decimal]92
[decimal]$fy27GmvElapsedFraction = ($q1Gmv + $q2Gmv + $q3GmvGuideMid + $nextQ4ElapsedFraction * $q4GmvImplied) / $fy26GmvGuideMid
[decimal]$fy27RevenueElapsedFraction = ($q1Revenue + $q2Revenue + $q3Revenue + $nextQ4ElapsedFraction * $q4Revenue) / $fy26RevenueGuideMid

function New-Outcome {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal]$Fy27GmvGrowth, [decimal]$Fy27TakeRate,
        [decimal[]]$GmvGrowth, [decimal[]]$TakeRate,
        [decimal[]]$PreInterestAdjustedMargin, [decimal[]]$DaPct,
        [decimal[]]$CapexPct, [decimal[]]$WcPct, [decimal[]]$SbcPct,
        [decimal[]]$RestructuringPct, [decimal[]]$NetOtherPct,
        [decimal]$OperatingFundingShare, [decimal[]]$GeneralDebtRate,
        [decimal[]]$TaxRate, [decimal[]]$NciPct, [decimal]$TerminalGrowth
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; Fy27GmvGrowth=$Fy27GmvGrowth; Fy27TakeRate=$Fy27TakeRate
        GmvGrowth=$GmvGrowth; TakeRate=$TakeRate; PreInterestAdjustedMargin=$PreInterestAdjustedMargin
        DaPct=$DaPct; CapexPct=$CapexPct; WcPct=$WcPct; SbcPct=$SbcPct
        RestructuringPct=$RestructuringPct; NetOtherPct=$NetOtherPct
        OperatingFundingShare=$OperatingFundingShare; GeneralDebtRate=$GeneralDebtRate
        TaxRate=$TaxRate; NciPct=$NciPct; TerminalGrowth=$TerminalGrowth
    }
}

$outcomes = @(
    (New-Outcome -Id 'O1' -Name 'Capital-light network' -Probability 0.23 -Fy27GmvGrowth 0.18 -Fy27TakeRate 0.0282 `
        -GmvGrowth ([decimal[]](0.15,0.12,0.10,0.08,0.07,0.06,0.05,0.04,0.03)) `
        -TakeRate ([decimal[]](0.0284,0.0286,0.0287,0.0287,0.0286,0.0285,0.0283,0.0282,0.0282)) `
        -PreInterestAdjustedMargin ([decimal[]](0.130,0.150,0.170,0.185,0.195,0.202,0.207,0.210,0.211,0.211)) `
        -DaPct ([decimal[]](0.021,0.020,0.019,0.018,0.017,0.016,0.015,0.015,0.015,0.015)) `
        -CapexPct ([decimal[]](0.008,0.009,0.010,0.011,0.012,0.013,0.014,0.015,0.015,0.015)) `
        -WcPct ([decimal[]](0.010,0.008,0.007,0.006,0.005,0.005,0.005,0.005,0.005,0.005)) `
        -SbcPct ([decimal[]](0.033,0.030,0.027,0.025,0.023,0.021,0.019,0.017,0.015,0.015)) `
        -RestructuringPct ([decimal[]](0.002,0,0,0,0,0,0,0,0,0)) `
        -NetOtherPct ([decimal[]](0.045,0.043,0.040,0.038,0.036,0.034,0.032,0.030,0.028,0.028)) `
        -OperatingFundingShare 0.90 -GeneralDebtRate ([decimal[]](0.070,0.069,0.068,0.067,0.066,0.065,0.065,0.065,0.065,0.065)) `
        -TaxRate ([decimal[]](0.30,0.28,0.27,0.26,0.25,0.25,0.25,0.25,0.25,0.25)) `
        -NciPct ([decimal[]](0.0050,0.0047,0.0043,0.0040,0.0037,0.0035,0.0033,0.0031,0.0030,0.0030)) -TerminalGrowth 0.03),
    (New-Outcome -Id 'O2' -Name 'Deposit-bank expansion' -Probability 0.39 -Fy27GmvGrowth 0.15 -Fy27TakeRate 0.0290 `
        -GmvGrowth ([decimal[]](0.13,0.11,0.09,0.08,0.07,0.06,0.05,0.04,0.03)) `
        -TakeRate ([decimal[]](0.0295,0.0300,0.0303,0.0303,0.0302,0.0301,0.0300,0.0300,0.0300)) `
        -PreInterestAdjustedMargin ([decimal[]](0.115,0.130,0.145,0.157,0.167,0.175,0.180,0.183,0.186,0.186)) `
        -DaPct ([decimal[]](0.021,0.020,0.019,0.018,0.017,0.016,0.015,0.015,0.015,0.015)) `
        -CapexPct ([decimal[]](0.008,0.009,0.010,0.011,0.012,0.013,0.014,0.015,0.015,0.015)) `
        -WcPct ([decimal[]](0.010,0.008,0.007,0.006,0.005,0.005,0.005,0.005,0.005,0.005)) `
        -SbcPct ([decimal[]](0.033,0.031,0.029,0.027,0.025,0.023,0.021,0.019,0.018,0.018)) `
        -RestructuringPct ([decimal[]](0.002,0,0,0,0,0,0,0,0,0)) `
        -NetOtherPct ([decimal[]](0.045,0.046,0.046,0.045,0.043,0.041,0.040,0.038,0.037,0.037)) `
        -OperatingFundingShare 0.88 -GeneralDebtRate ([decimal[]](0.070,0.069,0.068,0.067,0.066,0.065,0.065,0.065,0.065,0.065)) `
        -TaxRate ([decimal[]](0.30,0.28,0.27,0.26,0.25,0.25,0.25,0.25,0.25,0.25)) `
        -NciPct ([decimal[]](0.0050,0.0048,0.0046,0.0044,0.0042,0.0040,0.0038,0.0036,0.0035,0.0035)) -TerminalGrowth 0.03),
    (New-Outcome -Id 'O3' -Name 'Checkout commoditization' -Probability 0.24 -Fy27GmvGrowth 0.06 -Fy27TakeRate 0.0270 `
        -GmvGrowth ([decimal[]](0.06,0.05,0.04,0.035,0.030,0.030,0.028,0.026,0.025)) `
        -TakeRate ([decimal[]](0.0268,0.0265,0.0262,0.0260,0.0258,0.0257,0.0256,0.0255,0.0255)) `
        -PreInterestAdjustedMargin ([decimal[]](0.070,0.080,0.090,0.095,0.100,0.105,0.108,0.110,0.112,0.112)) `
        -DaPct ([decimal[]](0.022,0.022,0.021,0.021,0.020,0.020,0.020,0.020,0.020,0.020)) `
        -CapexPct ([decimal[]](0.010,0.012,0.014,0.016,0.018,0.020,0.020,0.020,0.020,0.020)) `
        -WcPct ([decimal[]](0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005)) `
        -SbcPct ([decimal[]](0.035,0.034,0.032,0.030,0.029,0.028,0.027,0.026,0.025,0.025)) `
        -RestructuringPct ([decimal[]](0.003,0.002,0.001,0,0,0,0,0,0,0)) `
        -NetOtherPct ([decimal[]](0.030,0.028,0.025,0.022,0.019,0.016,0.014,0.012,0.011,0.011)) `
        -OperatingFundingShare 0.80 -GeneralDebtRate ([decimal[]](0.075,0.075,0.074,0.073,0.072,0.071,0.070,0.070,0.070,0.070)) `
        -TaxRate ([decimal[]](0.30,0.28,0.27,0.26,0.25,0.25,0.25,0.25,0.25,0.25)) `
        -NciPct ([decimal[]](0.0052,0.0050,0.0048,0.0046,0.0044,0.0042,0.0040,0.0038,0.0037,0.0037)) -TerminalGrowth 0.025),
    (New-Outcome -Id 'O4' -Name 'Credit retrenchment' -Probability 0.11 -Fy27GmvGrowth -0.10 -Fy27TakeRate 0.0265 `
        -GmvGrowth ([decimal[]](-0.08,-0.05,-0.02,0,0.01,0.015,0.02,0.018,0.015)) `
        -TakeRate ([decimal[]](0.0260,0.0255,0.0250,0.0247,0.0245,0.0245,0.0245,0.0245,0.0245)) `
        -PreInterestAdjustedMargin ([decimal[]](-0.030,-0.050,-0.040,-0.020,0,0.020,0.040,0.060,0.082,0.082)) `
        -DaPct ([decimal[]](0.023,0.024,0.024,0.023,0.023,0.022,0.022,0.022,0.022,0.022)) `
        -CapexPct ([decimal[]](0.007,0.008,0.010,0.013,0.016,0.019,0.022,0.022,0.022,0.022)) `
        -WcPct ([decimal[]](-0.010,-0.008,-0.005,-0.002,0,0.001,0.002,0.002,0.002,0.002)) `
        -SbcPct ([decimal[]](0.035,0.040,0.040,0.038,0.035,0.032,0.030,0.028,0.025,0.025)) `
        -RestructuringPct ([decimal[]](0.010,0.020,0.020,0.010,0.005,0,0,0,0,0)) `
        -NetOtherPct ([decimal[]](-0.050,-0.040,-0.030,-0.010,0,0.005,0.010,0.015,0.020,0.020)) `
        -OperatingFundingShare 0.75 -GeneralDebtRate ([decimal[]](0.090,0.100,0.100,0.095,0.090,0.085,0.080,0.080,0.080,0.080)) `
        -TaxRate ([decimal[]](0,0,0,0,0,0,0.25,0.25,0.25,0.25)) `
        -NciPct ([decimal[]](0.0060,0.0060,0.0060,0.0060,0.0060,0.0055,0.0050,0.0045,0.0040,0.0040)) -TerminalGrowth 0.015)
)

function Get-PeriodOneDrivers([object]$o) {
    [decimal]$fy27Gmv = $fy26GmvGuideMid * ([decimal]1 + $o.Fy27GmvGrowth)
    [decimal]$fy27Revenue = $fy27Gmv * $o.Fy27TakeRate
    [pscustomobject]@{
        Gmv = $futureQ4Fraction * $q4GmvImplied + $fy27GmvElapsedFraction * $fy27Gmv
        Revenue = $futureQ4Fraction * $q4Revenue + $fy27RevenueElapsedFraction * $fy27Revenue
    }
}

function Invoke-RecomputedModel {
    param([object]$Outcome, [decimal]$Leverage, [bool]$ExactTerminal, [bool]$ZeroBorrowing = $false)

    [decimal]$openingInvestedCapital = ($generalDebtJune + $commonEquityJune + $(if ($Leverage -eq $correctL) { $nonControllingEquityJune } else { 0 })) + $postJuneNetInvestment
    [decimal]$debt = $generalDebtJune + $Leverage * $postJuneNetInvestment
    [decimal]$grossCreditAssets = $grossCreditPartnerAssetsJune + $postJuneOther / ([decimal]1 - [decimal]0.88)
    [decimal]$operatingFunding = $allocatedOperatingFundingJune + [decimal]0.88 * $postJuneOther / ([decimal]1 - [decimal]0.88)
    [decimal]$fixedAssets = $fixedAssetsJune + $postJuneCapex - $postJuneDa
    [decimal]$goodwill = $goodwillJune
    [decimal]$otherOperatingNet = $(if ($Leverage -eq $correctL) { $correctOtherOperatingNetJune } else { $modeledOtherOperatingNetJune }) + $postJuneWc
    [decimal]$investedCapital = $openingInvestedCapital
    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    [decimal]$priorGmv = 0
    [decimal]$maxBalanceError = 0
    $p1 = Get-PeriodOneDrivers $Outcome
    $rows = @()

    for ($t=1; $t -le 10; $t++) {
        if ($t -eq 1) { [decimal]$gmv=$p1.Gmv; [decimal]$revenue=$p1.Revenue }
        else { [decimal]$gmv=$priorGmv*([decimal]1+$Outcome.GmvGrowth[$t-2]); [decimal]$revenue=$gmv*$Outcome.TakeRate[$t-2] }
        [decimal]$openingDebt=$debt
        [decimal]$preInterestAdjustedOi=$revenue*$Outcome.PreInterestAdjustedMargin[$t-1]
        [decimal]$interest=$openingDebt*$Outcome.GeneralDebtRate[$t-1]
        [decimal]$reportedAdjustedOi=$preInterestAdjustedOi-$interest
        [decimal]$da=$revenue*$Outcome.DaPct[$t-1]
        [decimal]$capex=$revenue*$Outcome.CapexPct[$t-1]
        [decimal]$sbc=$revenue*$Outcome.SbcPct[$t-1]
        [decimal]$restructuring=$revenue*$Outcome.RestructuringPct[$t-1]
        [decimal]$operatingProfit=$reportedAdjustedOi-$da-$sbc-$restructuring
        [decimal]$tax=0
        if ($operatingProfit -gt 0) { $tax=$operatingProfit*$Outcome.TaxRate[$t-1] }
        [decimal]$nciClaim=$revenue*$Outcome.NciPct[$t-1]
        [decimal]$commonNi=$operatingProfit-$tax-$nciClaim
        [decimal]$wc=$revenue*$Outcome.WcPct[$t-1]
        [decimal]$other=$revenue*$Outcome.NetOtherPct[$t-1]
        [decimal]$netInvestment=$capex-$da+$wc+$other
        [decimal]$netBorrow=if ($ZeroBorrowing) { 0 } else { $Leverage*$netInvestment }
        [decimal]$ownerCash=$commonNi+$da-$capex-$wc-$other+$netBorrow
        [decimal]$grossCreditInvestment=$other/([decimal]1-$Outcome.OperatingFundingShare)
        [decimal]$fundingChange=$grossCreditInvestment*$Outcome.OperatingFundingShare
        $discountFactor=$discountFactor*([decimal]1+$r)
        [decimal]$pv=$ownerCash/$discountFactor
        $pvExplicit += $pv

        $grossCreditAssets += $grossCreditInvestment
        $operatingFunding += $fundingChange
        $fixedAssets += $capex-$da
        $otherOperatingNet += $wc
        $investedCapital += $netInvestment
        $debt += $netBorrow
        [decimal]$assetCapital=($grossCreditAssets-$operatingFunding)+$fixedAssets+$goodwill+$otherOperatingNet
        [decimal]$balanceError=$assetCapital-$investedCapital
        if ([math]::Abs([double]$balanceError) -gt [math]::Abs([double]$maxBalanceError)) { $maxBalanceError=$balanceError }
        [decimal]$nopat=($operatingProfit+$interest)*([decimal]1-$Outcome.TaxRate[$t-1])

        $rows += [pscustomobject]@{
            Period=$t; Gmv=$gmv; Revenue=$revenue; ReportedAdjustedOi=$reportedAdjustedOi; Interest=$interest
            Da=$da; Capex=$capex; Sbc=$sbc; Restructuring=$restructuring; OperatingProfit=$operatingProfit
            Tax=$tax; NciClaim=$nciClaim; CommonNi=$commonNi; Wc=$wc; Other=$other
            NetInvestment=$netInvestment; NetBorrow=$netBorrow; OwnerCash=$ownerCash; Pv=$pv
            Nopat=$nopat; InvestedCapital=$investedCapital; Debt=$debt
        }
        $priorGmv=$gmv
    }

    $last=$rows[-1]
    if ($ExactTerminal) {
        [decimal]$terminalRevenue=$last.Revenue*([decimal]1+$Outcome.TerminalGrowth)
        [decimal]$terminalPreInterestAdjustedOi=$terminalRevenue*$Outcome.PreInterestAdjustedMargin[9]
        [decimal]$terminalInterest=$last.Debt*$Outcome.GeneralDebtRate[9]
        [decimal]$terminalDa=$terminalRevenue*$Outcome.DaPct[9]
        [decimal]$terminalCapex=$terminalRevenue*$Outcome.CapexPct[9]
        [decimal]$terminalSbc=$terminalRevenue*$Outcome.SbcPct[9]
        [decimal]$terminalRestructuring=$terminalRevenue*$Outcome.RestructuringPct[9]
        [decimal]$terminalOperatingProfit=$terminalPreInterestAdjustedOi-$terminalInterest-$terminalDa-$terminalSbc-$terminalRestructuring
        [decimal]$terminalTax=0
        if ($terminalOperatingProfit -gt 0) { $terminalTax=$terminalOperatingProfit*$Outcome.TaxRate[9] }
        [decimal]$terminalNci=$terminalRevenue*$Outcome.NciPct[9]
        [decimal]$terminalCommonNi=$terminalOperatingProfit-$terminalTax-$terminalNci
        [decimal]$terminalWc=$terminalRevenue*$Outcome.WcPct[9]
        [decimal]$terminalOther=$terminalRevenue*$Outcome.NetOtherPct[9]
        [decimal]$terminalNetInvestment=$terminalCapex-$terminalDa+$terminalWc+$terminalOther
        [decimal]$terminalNetBorrow=if ($ZeroBorrowing) { 0 } else { $Leverage*$terminalNetInvestment }
        [decimal]$terminalOwnerCash=$terminalCommonNi+$terminalDa-$terminalCapex-$terminalWc-$terminalOther+$terminalNetBorrow
    } else {
        [decimal]$terminalRevenue=$last.Revenue*([decimal]1+$Outcome.TerminalGrowth)
        [decimal]$terminalOwnerCash=$last.OwnerCash*([decimal]1+$Outcome.TerminalGrowth)
        [decimal]$terminalNetInvestment=$last.NetInvestment*([decimal]1+$Outcome.TerminalGrowth)
        [decimal]$terminalNetBorrow=$last.NetBorrow*([decimal]1+$Outcome.TerminalGrowth)
        [decimal]$terminalInterest=$last.Interest*([decimal]1+$Outcome.TerminalGrowth)
    }
    [decimal]$terminalValue=$terminalOwnerCash/($r-$Outcome.TerminalGrowth)
    # Recompute the period-10 discount factor directly.
    [decimal]$df10=1
    1..10 | ForEach-Object { $df10=$df10*([decimal]1+$r) }
    [decimal]$pvTerminal=$terminalValue/$df10
    [decimal]$unfloored=$pvExplicit+$pvTerminal+$excessAssets
    [decimal]$equity=if ($unfloored -gt 0) { $unfloored } else { 0 }
    [decimal]$perShare=$equity/$shares

    [decimal]$terminalNopat=$last.Nopat*([decimal]1+$Outcome.TerminalGrowth)
    if ($ExactTerminal) {
        $terminalNopat=($terminalPreInterestAdjustedOi-$terminalDa-$terminalSbc-$terminalRestructuring)*([decimal]1-$Outcome.TaxRate[9])
    }
    [decimal]$terminalReinvestmentRate=if ($terminalNopat -ne 0) { $terminalNetInvestment/$terminalNopat } else { 0 }
    [decimal]$impliedRonc=if ($terminalReinvestmentRate -ne 0) { $Outcome.TerminalGrowth/$terminalReinvestmentRate } else { 0 }
    [decimal]$marginalRonc=0
    $prior=$rows[-2]
    if (($last.InvestedCapital-$prior.InvestedCapital) -ne 0) { $marginalRonc=($last.Nopat-$prior.Nopat)/($last.InvestedCapital-$prior.InvestedCapital) }

    [pscustomobject]@{
        Outcome=$Outcome; Rows=$rows; PvExplicit=$pvExplicit; TerminalRevenue=$terminalRevenue
        TerminalOwnerCash=$terminalOwnerCash; TerminalNetInvestment=$terminalNetInvestment
        TerminalNetBorrow=$terminalNetBorrow; TerminalInterest=$terminalInterest; TerminalNopat=$terminalNopat
        TerminalReinvestmentRate=$terminalReinvestmentRate; ImpliedRonc=$impliedRonc; MarginalRonc=$marginalRonc
        TerminalValue=$terminalValue; PvTerminal=$pvTerminal; Unfloored=$unfloored; PerShare=$perShare
        MaxBalanceError=$maxBalanceError; ExactTerminal=$ExactTerminal; Leverage=$Leverage
    }
}

function Get-PreFadeSensitivity([object]$Model,[int]$Period=5) {
    $o=$Model.Outcome; $i=$Period-1; $last=$Model.Rows[-1]
    [decimal]$rev=$last.Revenue*([decimal]1+$o.TerminalGrowth)
    [decimal]$pre=$rev*$o.PreInterestAdjustedMargin[$i]
    [decimal]$interest=$last.Debt*$o.GeneralDebtRate[$i]
    [decimal]$da=$rev*$o.DaPct[$i]
    [decimal]$capex=$rev*$o.CapexPct[$i]
    [decimal]$sbc=$rev*$o.SbcPct[$i]
    [decimal]$restruct=$rev*$o.RestructuringPct[$i]
    [decimal]$profit=$pre-$interest-$da-$sbc-$restruct
    [decimal]$tax=if ($profit -gt 0) { $profit*$o.TaxRate[$i] } else { 0 }
    [decimal]$commonNi=$profit-$tax-$rev*$o.NciPct[$i]
    [decimal]$wc=$rev*$o.WcPct[$i]
    [decimal]$other=$rev*$o.NetOtherPct[$i]
    [decimal]$netInv=$capex-$da+$wc+$other
    [decimal]$ownerCash=$commonNi+$da-$capex-$wc-$other+$Model.Leverage*$netInv
    [decimal]$tv=$ownerCash/($r-$o.TerminalGrowth)
    [decimal]$df=1; 1..10 | ForEach-Object { $df=$df*([decimal]1+$r) }
    [decimal]$eq=$Model.PvExplicit+$tv/$df
    if ($eq -lt 0) { $eq=0 }
    return $eq/$shares
}

function Get-ValueAtRate([object]$Model,[decimal]$DiscountRate) {
    [decimal]$df=1; [decimal]$pv=0
    foreach ($x in $Model.Rows) { $df=$df*([decimal]1+$DiscountRate); $pv += $x.OwnerCash/$df }
    [decimal]$tv=$Model.TerminalOwnerCash/($DiscountRate-$Model.Outcome.TerminalGrowth)
    [decimal]$eq=$pv+$tv/$df
    if ($eq -lt 0) { $eq=0 }
    return $eq/$shares
}

$modeled=@{}; $r1=@{}; $corrected=@{}; $correctedZeroBorrow=@{}
[decimal]$probabilitySum=0
foreach ($o in $outcomes) {
    $modeled[$o.Id]=Invoke-RecomputedModel $o $modeledL $false
    $r1[$o.Id]=Invoke-RecomputedModel $o $correctL $false
    $corrected[$o.Id]=Invoke-RecomputedModel $o $correctL $true
    $correctedZeroBorrow[$o.Id]=Invoke-RecomputedModel $o $correctL $true $true
    $probabilitySum += $o.Probability
}
$probabilitySum += [decimal]0.03
if ([math]::Abs([double]($probabilitySum-[decimal]1)) -gt 0.000000001) { throw "Probability total failed: $probabilitySum" }

'CHECKS'
'r={0:P6}; probability sum={1:N12}; old L={2:P8}; corrected L={3:P8}' -f $r,$probabilitySum,$modeledL,$correctL
'TTM line | FY2025 | H1 2026 | H1 2025 | result'
foreach ($k in $ttmInputs.Keys) { $x=$ttmInputs[$k]; '{0} | {1} | {2} | {3} | {4}' -f $k,$x[0],$x[1],$x[2],(Get-Ttm $x) }
''

'RECOMPUTATION'
'ID | modeled reproduction | after L correction | fully corrected | R1 effect | R2 effect | explicit PV | terminal PV | unfloored | max BS error'
[decimal]$weightedModeled=0; [decimal]$weightedR1=0; [decimal]$weightedCorrected=0
foreach ($o in $outcomes) {
    $m=$modeled[$o.Id]; $a=$r1[$o.Id]; $c=$corrected[$o.Id]
    $weightedModeled += $o.Probability*$m.PerShare
    $weightedR1 += $o.Probability*$a.PerShare
    $weightedCorrected += $o.Probability*$c.PerShare
    '{0} | {1:N9} | {2:N9} | {3:N9} | {4:N9} | {5:N9} | {6:N6} | {7:N6} | {8:N6} | {9:E6}' -f $o.Id,$m.PerShare,$a.PerShare,$c.PerShare,($a.PerShare-$m.PerShare),($c.PerShare-$a.PerShare),$c.PvExplicit,$c.PvTerminal,$c.Unfloored,$c.MaxBalanceError
}
'Weighted | {0:N9} | {1:N9} | {2:N9} | {3:N9} | {4:N9}' -f $weightedModeled,$weightedR1,$weightedCorrected,($weightedR1-$weightedModeled),($weightedCorrected-$weightedR1)
'Corrected zero-net-borrowing sensitivity: O1={0:N9}; O2={1:N9}; O3={2:N9}; O4={3:N9}' -f $correctedZeroBorrow['O1'].PerShare,$correctedZeroBorrow['O2'].PerShare,$correctedZeroBorrow['O3'].PerShare,$correctedZeroBorrow['O4'].PerShare
'Unfloored per-share detail (modeled | after L | fully corrected)'
foreach ($o in $outcomes) {
    '{0} | {1:N9} | {2:N9} | {3:N9}' -f $o.Id,($modeled[$o.Id].Unfloored/$shares),($r1[$o.Id].Unfloored/$shares),($corrected[$o.Id].Unfloored/$shares)
}
''

'PERIOD 1 AND TERMINAL TESTS'
'ID | P1 revenue | margin after interest | capex | D&A | tax assumption | terminal OCF | terminal net investment | terminal NOPAT | g/net-reinvestment | P9-P10 marginal RONC | P5-ratios sensitivity'
foreach ($o in $outcomes) {
    $c=$corrected[$o.Id]; $p1=$c.Rows[0]
    '{0} | {1:N6} | {2:P6} | {3:N6} | {4:N6} | {5:P4} | {6:N6} | {7:N6} | {8:N6} | {9:P6} | {10:P6} | {11:N9}' -f $o.Id,$p1.Revenue,($p1.ReportedAdjustedOi/$p1.Revenue),$p1.Capex,$p1.Da,$o.TaxRate[0],$c.TerminalOwnerCash,$c.TerminalNetInvestment,$c.TerminalNopat,$c.ImpliedRonc,$c.MarginalRonc,(Get-PreFadeSensitivity $c)
}
[decimal]$q2AnnualizedRevenue=1042*4
[decimal]$h1AnnualizedCapex=16*2
[decimal]$h1AnnualizedDa=44*2
'P1 comparison: ID | revenue vs FY26 guide midpoint | revenue vs Q2 annualized | capex vs H1 annualized | D&A vs H1 annualized'
foreach ($o in $outcomes) {
    $p1=$corrected[$o.Id].Rows[0]
    '{0} | {1:P6} | {2:P6} | {3:P6} | {4:P6}' -f $o.Id,($p1.Revenue/$fy26RevenueGuideMid-1),($p1.Revenue/$q2AnnualizedRevenue-1),($p1.Capex/$h1AnnualizedCapex-1),($p1.Da/$h1AnnualizedDa-1)
}
'Corrected rate sensitivity: ID | r-100bp | r | r+100bp'
foreach ($o in $outcomes) {
    $c=$corrected[$o.Id]
    '{0} | {1:N9} | {2:N9} | {3:N9}' -f $o.Id,(Get-ValueAtRate $c ($r-[decimal]0.01)),$c.PerShare,(Get-ValueAtRate $c ($r+[decimal]0.01))
}
''

'TERMINAL SHORTCUT DETAIL'
'ID | shortcut terminal OCF after R1 | exact terminal OCF | difference | shortcut interest | exact interest'
foreach ($o in $outcomes) {
    $a=$r1[$o.Id]; $c=$corrected[$o.Id]
    '{0} | {1:N9} | {2:N9} | {3:N9} | {4:N9} | {5:N9}' -f $o.Id,$a.TerminalOwnerCash,$c.TerminalOwnerCash,($c.TerminalOwnerCash-$a.TerminalOwnerCash),$a.TerminalInterest,$c.TerminalInterest
}
''

'CORRECTED OWNER-CASH SCHEDULES'
foreach ($o in $outcomes) {
    $c=$corrected[$o.Id]
    'OUTCOME {0} {1}' -f $o.Id,$o.Name
    'P | End date | Revenue | Common NI | D&A | Capex | WC | Other reinvestment | Net borrowing | Owner cash | PV owner cash'
    foreach ($x in $c.Rows) {
        '{0} | {1} | {2:N6} | {3:N6} | {4:N6} | {5:N6} | {6:N6} | {7:N6} | {8:N6} | {9:N6} | {10:N6}' -f $x.Period,([datetime]'2026-11-12').AddYears($x.Period).ToString('yyyy-MM-dd'),$x.Revenue,$x.CommonNi,$x.Da,$x.Capex,$x.Wc,$x.Other,$x.NetBorrow,$x.OwnerCash,$x.Pv
    }
    'Terminal first receipt | {0:N6} revenue | {1:N6} NOPAT | {2:N6} net investment | {3:N6} net borrowing | {4:N6} owner cash' -f $c.TerminalRevenue,$c.TerminalNopat,$c.TerminalNetInvestment,$c.TerminalNetBorrow,$c.TerminalOwnerCash
}
''

'SHARE-COUNT BOUND (not applied)'
[decimal]$uncertainSubsidiaryEquivalent=24.738360
[decimal]$lowerShareCount=$shares-$uncertainSubsidiaryEquivalent
'If only the valuation-dependent subsidiary-warrant equivalents were excluded, shares would be {0:N6}m rather than {1:N6}m.' -f $lowerShareCount,$shares
foreach ($o in $outcomes) {
    $c=$corrected[$o.Id]
    [decimal]$boundValue=if ($c.Unfloored -gt 0) { $c.Unfloored/$lowerShareCount } else { 0 }
    '{0} upper-bound effect: {1:N9}' -f $o.Id,($boundValue-$c.PerShare)
}
[decimal]$weightedShareBound=0
foreach ($o in $outcomes) { $c=$corrected[$o.Id]; if ($c.Unfloored -gt 0) { $weightedShareBound += $o.Probability*($c.Unfloored/$lowerShareCount) } }
'Weighted upper-bound effect: {0:N9}' -f ($weightedShareBound-$weightedCorrected)
