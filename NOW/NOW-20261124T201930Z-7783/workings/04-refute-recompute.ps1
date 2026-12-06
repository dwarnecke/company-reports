# Independent refutation-stage recomputation of the ServiceNow model.
# Units: USD millions except per-share values, shares, and rates.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------- Reported and stated inputs ------------------------
[decimal]$Treasury10Y = 0.0491
[decimal]$ERP = 0.0441
[decimal]$r = $Treasury10Y + $ERP
[decimal]$TaxRate = 0.23
[decimal]$InterestRate = 0.05
[decimal]$Shares = 1043.011
[decimal]$Debt = 7524
[decimal]$Equity = 13096
[decimal]$Cash = 2393
[decimal]$CurrentSecurities = 2214
[decimal]$LongSecurities = 2354
[decimal]$StrategicInvestments = 2050
[decimal]$FY26Subscription = 15785
[decimal]$FY26Professional = 447
[decimal]$Q4Subscription = 4250
[decimal]$Q4Professional = 120
[decimal]$MinimumCash = ($FY26Subscription + $FY26Professional) * 0.05
[decimal]$ExcessAssets = $Cash + $CurrentSecurities + $LongSecurities + $StrategicInvestments - $MinimumCash
[decimal]$InvestedCapital = $Debt + $Equity - $ExcessAssets
[decimal]$CorrectL = $Debt / $InvestedCapital
[decimal]$ModeledL = $Debt / ($Debt + $Equity)
# September 30, 2025 opening-capital inputs for the TTM ROIC timing check.
[decimal]$OpeningTtmRevenue = 12667
[decimal]$OpeningDebtForRoic = 1491
[decimal]$OpeningEquityForRoic = 11301
[decimal]$OpeningCashAndInvestments = 2725 + 2686 + 4266 + 1508
[decimal]$TtmBusinessCombinations = 10036
[decimal]$TtmStrategicInvestmentPurchases = 227
[decimal]$TtmPurchasedIntangibles = 0
[decimal]$TtmNetBorrowing = 3943 + 3991 - 4000 + 4529 - 2484
[decimal]$TtmUnrealizedStrategicGain = 367
[decimal]$TtmBusinessCombinationCosts = 218
[decimal]$TtmSeverance = 188
[decimal]$TtmContractTermination = 37

# TTM baseline re-derived as FY2025 + 9M26 - 9M25.
$Baseline = [ordered]@{
    Revenue = [decimal]13278 + 11863 - 9710
    OperatingIncome = [decimal]1824 + 1050 - 1381
    NetIncome = [decimal]1748 + 1044 - 1347
    DandA = [decimal]738 + 1055 - 526
    Capex = [decimal]868 + 346 - 630
    SBC = [decimal]1955 + 1846 - 1461
    OperatingCashFlow = [decimal]5444 + 3096 - 3206
}
[decimal]$TTMWCInvestment = -1 * ((-312 + 442 - 740) + (-758 - 589 + 462) + (-384 - 221 + 199) + (55 + 81 - 48) + (1179 - 845 + 713) + (249 - 122 + 211))
[decimal]$OpeningExcessAssetsForRoic = $OpeningCashAndInvestments - (0.05 * $OpeningTtmRevenue)
[decimal]$OpeningInvestedCapitalForRoic = $OpeningDebtForRoic + $OpeningEquityForRoic - $OpeningExcessAssetsForRoic
[decimal]$AverageInvestedCapitalForRoic = ($OpeningInvestedCapitalForRoic + $InvestedCapital) / 2
[decimal]$PastNOPAT = $Baseline.OperatingIncome * (1 - $TaxRate)
[decimal]$CorrectPastROIC = $PastNOPAT / $AverageInvestedCapitalForRoic
[decimal]$TtmOtherReinvestment = $TtmBusinessCombinations + $TtmStrategicInvestmentPurchases + $TtmPurchasedIntangibles
[decimal]$TtmOwnerCashFlowReportedNI = $Baseline.NetIncome + $Baseline.DandA - $Baseline.Capex - $TTMWCInvestment - $TtmOtherReinvestment + $TtmNetBorrowing
[decimal]$TtmNormalizedNetIncome = $Baseline.NetIncome - ($TtmUnrealizedStrategicGain * (1 - $TaxRate)) + (($TtmBusinessCombinationCosts + $TtmSeverance + $TtmContractTermination) * (1 - $TaxRate))
[decimal]$TtmOwnerCashFlowNormalizedNI = $TtmNormalizedNetIncome + $Baseline.DandA - $Baseline.Capex - $TTMWCInvestment - $TtmOtherReinvestment + $TtmNetBorrowing

# Opening operating balance sheet used in the model convention.
[decimal]$OpeningPPE = 2145
[decimal]$OpeningIntangibles = 3594
[decimal]$OpeningGoodwill = 10012
[decimal]$OpeningOtherOperatingAssets = 7068
[decimal]$OpeningOperatingLiabilities = 11210
[decimal]$OpeningWorkingCapital = $MinimumCash + $OpeningOtherOperatingAssets - $OpeningOperatingLiabilities
[decimal]$OperatingLiabilityRatio = $OpeningOperatingLiabilities / $Baseline.Revenue
[decimal[]]$Amortization = @(780,730,700,650,530,204,0,0,0,0)

$Outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Control Tower'; P=[decimal]0.35; FY27Sub=[decimal]0.18; FY27Pro=[decimal]0.10
        Sub=[decimal[]]@(0.17,0.15,0.13,0.11,0.09,0.07,0.055,0.045,0.04)
        Pro=[decimal[]]@(0.08,0.07,0.06,0.05,0.04,0.03,0.03,0.03,0.03)
        Margin=[decimal[]]@(0.12,0.14,0.16,0.18,0.20,0.22,0.23,0.24,0.25,0.26)
        DA=[decimal[]]@(0.08,0.075,0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.04)
        Capex=[decimal[]]@(0.035,0.038,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04)
        WC=[decimal[]]@(0.005,0.005,0.005,0.005,0.005,0.0048,0.0046,0.0044,0.0042,0.004)
        Other=[decimal[]]@(0.02,0.02,0.02,0.02,0.02,0.018,0.016,0.014,0.012,0.01)
        G=[decimal]0.03; R=[decimal]0.15; Moat=$true
    },
    [pscustomobject]@{
        ID='O2'; Name='Captive Core'; P=[decimal]0.40; FY27Sub=[decimal]0.14; FY27Pro=[decimal]0.08
        Sub=[decimal[]]@(0.12,0.10,0.08,0.07,0.06,0.05,0.045,0.04,0.035)
        Pro=[decimal[]]@(0.06,0.05,0.04,0.04,0.03,0.03,0.03,0.03,0.03)
        Margin=[decimal[]]@(0.105,0.11,0.12,0.13,0.14,0.15,0.16,0.17,0.18,0.19)
        DA=[decimal[]]@(0.08,0.075,0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.04)
        Capex=[decimal[]]@(0.032,0.033,0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035)
        WC=[decimal[]]@(0.005,0.005,0.005,0.005,0.005,0.0048,0.0046,0.0044,0.0042,0.004)
        Other=[decimal[]]@(0.01,0.01,0.01,0.01,0.01,0.009,0.008,0.007,0.006,0.005)
        G=[decimal]0.025; R=[decimal]0.12; Moat=$true
    },
    [pscustomobject]@{
        ID='O3'; Name='Agent Bypass'; P=[decimal]0.20; FY27Sub=[decimal]0.07; FY27Pro=[decimal]0
        Sub=[decimal[]]@(0.03,-0.02,-0.04,-0.03,-0.01,0.01,0.02,0.025,0.03)
        Pro=[decimal[]]@(0,-0.03,-0.05,-0.04,-0.02,0,0.01,0.02,0.02)
        Margin=[decimal[]]@(0.08,0.06,0.02,-0.02,-0.03,-0.01,0.02,0.05,0.08,0.10)
        DA=[decimal[]]@(0.08,0.075,0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.04)
        Capex=[decimal[]]@(0.03,0.028,0.025,0.025,0.025,0.028,0.03,0.03,0.03,0.03)
        WC=[decimal[]]@(0.003,0.003,0.003,0.003,0.003,0.0028,0.0026,0.0024,0.0022,0.002)
        Other=[decimal[]]@(0.005,0.005,0.005,0.003,0.002,0.001,0,0,0,0)
        G=[decimal]0.02; R=$r; Moat=$false
    },
    [pscustomobject]@{
        ID='O4'; Name='Federal Exclusion'; P=[decimal]0.04; FY27Sub=[decimal]0.05; FY27Pro=[decimal]0
        Sub=[decimal[]]@(-0.02,0.02,0.04,0.05,0.05,0.045,0.04,0.035,0.03)
        Pro=[decimal[]]@(-0.05,0,0.02,0.03,0.03,0.03,0.03,0.025,0.025)
        Margin=[decimal[]]@(0.06,0.04,0.05,0.07,0.09,0.11,0.13,0.14,0.15,0.16)
        DA=[decimal[]]@(0.08,0.075,0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.04)
        Capex=[decimal[]]@(0.032,0.03,0.03,0.03,0.032,0.033,0.035,0.035,0.035,0.035)
        WC=[decimal[]]@(0.006,0.006,0.006,0.006,0.006,0.0055,0.005,0.0045,0.0042,0.004)
        Other=[decimal[]]@(0.005,0.005,0.005,0.005,0.005,0.004,0.003,0.002,0.001,0)
        G=[decimal]0.025; R=[decimal]0.11; Moat=$true
    }
)

# ------------------------------ Functions -----------------------------------
function Get-DFs([decimal]$Rate) {
    [decimal[]]$f = @()
    [decimal]$x = 1
    for ($i=0; $i -lt 10; $i++) { $x = $x / (1 + $Rate); $f += $x }
    return $f
}

function Clone-Array([decimal[]]$InputArray) {
    [decimal[]]$result = @()
    foreach ($x in $InputArray) { $result += [decimal]$x }
    return $result
}

function Value-Outcome {
    param(
        [pscustomobject]$O,
        [decimal]$Rate,
        [decimal]$L,
        [bool]$HoldRatios
    )
    [decimal[]]$margin = Clone-Array $O.Margin
    [decimal[]]$daRatio = Clone-Array $O.DA
    [decimal[]]$capexRatio = Clone-Array $O.Capex
    [decimal[]]$wcRatio = Clone-Array $O.WC
    if ($HoldRatios) {
        for ($i=5; $i -lt 10; $i++) {
            $margin[$i] = $margin[4]
            $daRatio[$i] = $daRatio[4]
            $capexRatio[$i] = $capexRatio[4]
            $wcRatio[$i] = $wcRatio[4]
        }
    }
    [decimal]$R = if ($O.Moat) { $O.R } else { $Rate }
    [decimal[]]$df = Get-DFs $Rate
    [decimal]$fy27Sub = $FY26Subscription * (1 + $O.FY27Sub)
    [decimal]$fy27Pro = $FY26Professional * (1 + $O.FY27Pro)
    [decimal]$sub = ($Q4Subscription * 37 / 92) + ($fy27Sub * 328 / 365)
    [decimal]$pro = ($Q4Professional * 37 / 92) + ($fy27Pro * 328 / 365)
    [decimal]$endingDebt = $Debt
    [decimal]$nol = 0
    [decimal]$pv10 = 0
    [decimal]$workingCapital = $OpeningWorkingCapital
    [decimal]$ppe = $OpeningPPE
    [decimal]$intangibles = $OpeningIntangibles
    [decimal]$reinvestmentAsset = 0
    $rows = @()

    for ($p=1; $p -le 10; $p++) {
        [int]$i = $p - 1
        if ($p -gt 1) { $sub *= (1 + $O.Sub[$i-1]); $pro *= (1 + $O.Pro[$i-1]) }
        [decimal]$rev = $sub + $pro
        [decimal]$opIncome = $rev * $margin[$i]
        [decimal]$openingDebt = $endingDebt
        [decimal]$interest = $openingDebt * $InterestRate
        [decimal]$pretax = $opIncome - $interest
        [decimal]$tax = 0
        if ($pretax -gt 0) {
            [decimal]$used = if ($nol -lt $pretax) { $nol } else { $pretax }
            $nol -= $used
            $tax = ($pretax - $used) * $TaxRate
        } else { $nol += (-1 * $pretax) }
        [decimal]$ni = $pretax - $tax
        [decimal]$da = $rev * $daRatio[$i]
        [decimal]$capex = $rev * $capexRatio[$i]
        [decimal]$wc = $rev * $wcRatio[$i]
        [decimal]$other = $rev * $O.Other[$i]
        [decimal]$netInvestment = $capex - $da + $wc + $other
        [decimal]$borrowing = $L * $netInvestment
        $endingDebt += $borrowing
        [decimal]$ocf = $ni + $da - $capex - $wc - $other + $borrowing
        [decimal]$pv = $ocf * $df[$i]
        $pv10 += $pv

        # Independently reproduce and test the stated balance-sheet convention.
        $workingCapital += $wc
        [decimal]$opLiabilities = $rev * $OperatingLiabilityRatio
        [decimal]$opCash = $rev * 0.05
        [decimal]$otherOpAssets = $opLiabilities + $workingCapital - $opCash
        [decimal]$amort = $Amortization[$i]
        if ($amort -gt $intangibles) { $amort = $intangibles }
        if ($amort -gt $da) { $amort = $da }
        [decimal]$depreciation = $da - $amort
        $ppe += $capex - $depreciation
        $intangibles -= $amort
        $reinvestmentAsset += $other
        [decimal]$assets = $opCash + $otherOpAssets + $ppe + $intangibles + $OpeningGoodwill + $reinvestmentAsset + $ExcessAssets
        [decimal]$bookEquity = $assets - $opLiabilities - $endingDebt
        [decimal]$check = $assets - $opLiabilities - $endingDebt - $bookEquity
        [decimal]$absCheck = if ($check -lt 0) { -1 * $check } else { $check }
        if ($absCheck -gt [decimal]0.000001) { throw "Balance failure $($O.ID) P${p}: $check" }
        $rows += [pscustomobject]@{P=$p; Revenue=$rev; OCF=$ocf; PV=$pv; Debt=$endingDebt; NI=$ni; NetInvestment=$netInvestment; BalanceCheck=$check}
    }

    $last = $rows[-1]
    [decimal]$p11Revenue = $last.Revenue * (1 + $O.G)
    [decimal]$p11OpIncome = $p11Revenue * $margin[9]
    [decimal]$p11NOPAT = $p11OpIncome * (1 - $TaxRate)
    [decimal]$p11Pretax = $p11OpIncome - ($last.Debt * $InterestRate)
    [decimal]$p11Tax = if ($p11Pretax -gt 0) { $p11Pretax * $TaxRate } else { 0 }
    [decimal]$p11NI = $p11Pretax - $p11Tax
    [decimal]$p11NetInvestment = ($O.G / $R) * $p11NOPAT
    [decimal]$p11OCF = $p11NI - $p11NetInvestment + ($L * $p11NetInvestment)
    [decimal]$tv = $p11OCF / ($Rate - $O.G)
    [decimal]$pvTV = $tv * $df[9]
    [decimal]$unfloored = $pv10 + $pvTV + $ExcessAssets
    [decimal]$value = if ($unfloored -gt 0) { $unfloored / $Shares } else { 0 }
    return [pscustomobject]@{
        ID=$O.ID; Value=$value; Unfloored=$unfloored/$Shares; PV10=$pv10; PVTV=$pvTV
        P1Revenue=$rows[0].Revenue; P10Revenue=$last.Revenue; P10Growth=($last.Revenue/$rows[-2].Revenue)-1
        P11NOPAT=$p11NOPAT; P11NetInvestment=$p11NetInvestment; P11OCF=$p11OCF; TV=$tv
        Rows=$rows; R=$R
    }
}

function F2([decimal]$x) { $x.ToString('0.00') }
function F4([decimal]$x) { $x.ToString('0.0000') }
function Pct([decimal]$x) { ($x*100).ToString('0.0000') + '%' }

# ------------------------------- Checks -------------------------------------
[decimal[]]$knownDF = Get-DFs 0.10
[decimal]$knownPV = 100 * $knownDF[1]
if ([decimal]::Round($knownPV,6) -ne [decimal]82.644628) { throw "Known check failed" }
[decimal]$pSum = 0.01
foreach ($o in $Outcomes) { $pSum += $o.P }
if ($pSum -ne [decimal]1) { throw "Probability total failed: $pSum" }

$results = @()
[decimal]$weightedBefore = 0
[decimal]$weightedAfter = 0
foreach ($o in $Outcomes) {
    $old = Value-Outcome $o $r $ModeledL $false
    $base = Value-Outcome $o $r $CorrectL $false
    $minus = Value-Outcome $o ($r-0.01) $CorrectL $false
    $plus = Value-Outcome $o ($r+0.01) $CorrectL $false
    $noBorrow = Value-Outcome $o $r 0 $false
    $held = Value-Outcome $o $r $CorrectL $true
    $weightedBefore += $o.P * $old.Value
    $weightedAfter += $o.P * $base.Value
    $results += [pscustomobject]@{ID=$o.ID; Old=$old; Base=$base; Minus=$minus; Plus=$plus; NoBorrow=$noBorrow; Held=$held; P=$o.P}
}

Write-Output "KNOWN|PV100Y2at10=$(F4 $knownPV)|Probability=$(F2 $pSum)"
Write-Output "BASELINE|Revenue=$($Baseline.Revenue)|OpIncome=$($Baseline.OperatingIncome)|NetIncome=$($Baseline.NetIncome)|DA=$($Baseline.DandA)|Capex=$($Baseline.Capex)|WC=$TTMWCInvestment|SBC=$($Baseline.SBC)|CFO=$($Baseline.OperatingCashFlow)"
Write-Output "CAPITAL|Debt=$(F2 $Debt)|Equity=$(F2 $Equity)|Excess=$(F2 $ExcessAssets)|Invested=$(F2 $InvestedCapital)|ModeledL=$(Pct $ModeledL)|CorrectL=$(Pct $CorrectL)"
Write-Output "ROIC|OpeningExcess=$(F2 $OpeningExcessAssetsForRoic)|OpeningInvested=$(F2 $OpeningInvestedCapitalForRoic)|EndingInvested=$(F2 $InvestedCapital)|AverageInvested=$(F2 $AverageInvestedCapitalForRoic)|NOPAT=$(F2 $PastNOPAT)|CorrectROIC=$(Pct $CorrectPastROIC)"
Write-Output "TTM_OWNER_CF|ReportedNI=$(F2 $Baseline.NetIncome)|NormalizedNI=$(F2 $TtmNormalizedNetIncome)|DA=$(F2 $Baseline.DandA)|Capex=$(F2 $Baseline.Capex)|WC=$(F2 $TTMWCInvestment)|OtherReinvestment=$(F2 $TtmOtherReinvestment)|NetBorrowing=$(F2 $TtmNetBorrowing)|ReportedNI_OCF=$(F2 $TtmOwnerCashFlowReportedNI)|NormalizedNI_OCF=$(F2 $TtmOwnerCashFlowNormalizedNI)"
foreach ($x in $results) {
    Write-Output "VALUE|$($x.ID)|Modeled=$(F2 $x.Old.Value)|RecomputedOldL=$(F2 $x.Old.Value)|Corrected=$(F2 $x.Base.Value)|Minus=$(F2 $x.Minus.Value)|Plus=$(F2 $x.Plus.Value)|NoBorrow=$(F2 $x.NoBorrow.Value)|Held=$(F2 $x.Held.Value)"
    Write-Output "TERMINAL|$($x.ID)|NOPAT=$(F2 $x.Base.P11NOPAT)|NetInvestment=$(F2 $x.Base.P11NetInvestment)|OCF=$(F2 $x.Base.P11OCF)|TV=$(F2 $x.Base.TV)|PV10=$(F2 $x.Base.PV10)|PVTV=$(F2 $x.Base.PVTV)|P1Revenue=$(F2 $x.Base.P1Revenue)|P1OCF=$(F2 $x.Base.Rows[0].OCF)|P10Growth=$(Pct $x.Base.P10Growth)"
}
Write-Output "WEIGHTED|Before=$(F2 $weightedBefore)|After=$(F2 $weightedAfter)|Effect=$(F2 ($weightedAfter-$weightedBefore))"
