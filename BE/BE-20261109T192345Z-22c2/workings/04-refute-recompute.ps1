# Bloom Energy refute-stage independent recomputation.
# Monetary values are USD millions; shares are millions; capacity is MW.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Decimal-arithmetic self-test required by the analytical policy.
[decimal]$rfKnown = [decimal]2 + [decimal]3
if ($rfKnown -ne [decimal]5) { throw 'Decimal arithmetic self-test failed' }

# Load only the model's stated outcome-driver arrays. All schedules and values
# below are rebuilt by Refute-Build and Refute-Value, not read from its rows.
$null = . .\03-model-dcf.ps1

function RF-F([decimal]$number, [int]$digits = 3) {
    return $number.ToString("N$digits")
}

function RF-P([decimal]$number, [int]$digits = 4) {
    return (([decimal]100 * $number).ToString("N$digits") + '%')
}

function RF-Discount([decimal]$rate, [int]$period) {
    [decimal]$factor = 1
    if ($period -gt 0) {
        1..$period | ForEach-Object { $factor *= ([decimal]1 + $rate) }
    }
    return $factor
}

# Primary-source inputs independently restated.
[decimal]$rfTreasury10Y = 0.0486
[decimal]$rfERP = 0.0420
[decimal]$rfR = $rfTreasury10Y + $rfERP
[decimal]$rfShares = 325.188689
[decimal]$rfExcessAssets = 1486.702
[decimal]$rfFormalDebtCarrying = 2476.449
[decimal]$rfFormalDebtPrincipal = 2525.721
[decimal]$rfFinancingObligations = 184.995
[decimal]$rfCommonEquity = 1932.877
[decimal]$rfNCI = 30.233
[decimal]$rfPPandE = 539.726
[decimal]$rfOpeningNWC = ([decimal]634.743 + [decimal]858.646 + [decimal]927.670 + [decimal]117.610 + [decimal]178.244) -
                           ([decimal]493.033 + [decimal]70.267 + [decimal]479.782 + [decimal]278.985 + [decimal]475.395)
[decimal]$rfRefiRate = [decimal]0.0391294 + [decimal]0.0225
[decimal]$rfAllDebtCurrentRate = ([decimal]7.525 * [decimal]4) / ($rfFormalDebtCarrying + $rfFinancingObligations)
[decimal]$rfCorporateCurrentRate = ([decimal]3.545 * [decimal]4) / $rfFormalDebtCarrying
[decimal]$rfManagedAnnualCost = ([decimal]7.525 - [decimal]3.545) * [decimal]4
[decimal]$rfOracleCurrentConsideration = 90.967
[decimal]$rfOracleFutureCurrentCharge = $rfOracleCurrentConsideration * ([decimal]325/[decimal]365)
[decimal]$rfOracleNoncurrentConsideration = 215.533

# TTM inputs: FY2025 + 9M2026 - 9M2025, in USD millions.
$rfTtm = [ordered]@{
    Revenue = @([decimal]2023.994,[decimal]3052.256,[decimal]1246.311)
    CommonNI = @([decimal]-88.434,[decimal]517.214,[decimal]-89.526)
    DA = @([decimal]50.566,[decimal]40.830,[decimal]37.382)
    Capex = @([decimal]56.759,[decimal]231.310,[decimal]33.805)
    WCInvestment = @([decimal]175.093,[decimal]185.367,[decimal]428.774)
    SBC = @([decimal]145.015,[decimal]173.515,[decimal]100.532)
}
[decimal]$rfConversionInducement = 66.241
[decimal]$rfImpairments = 15.843
[decimal]$rfFailedSaleGain = 22.927
[decimal]$rfOtherLongTermInvestment = [decimal]11.092 + [decimal]274.668 - [decimal]-1.728
[decimal]$rfJVInvestment = [decimal]36.491 + [decimal]26.577 - [decimal]24.570
[decimal]$rfTtmOtherReinvestment = $rfOtherLongTermInvestment + $rfJVInvestment
[decimal]$rfTtmNetBorrowing = ([decimal]2500.000-[decimal]975.945) + ([decimal]0-[decimal]1.347) - ([decimal]0-[decimal]0)

function RF-RatioIndex($cfg, [int]$i, [bool]$holdPreFade) {
    if ($holdPreFade -and $cfg.PreFade -gt 0 -and $i -ge $cfg.PreFade) {
        return [int]$cfg.PreFade - 1
    }
    return $i
}

# capitalMode:
# original = prior model's debt-like classification and omission of NCI.
# reclass  = managed-service financing is operating; NCI still omitted.
# nci      = reclass plus NCI as a capital claim.
function Refute-Build($cfg, [ValidateSet('original','reclass','nci')][string]$capitalMode,
                       [bool]$principalAtRefinancing, [bool]$holdPreFade,
                       [bool]$includeOracleCurrentCharge) {
    [bool]$managedIsOperating = $capitalMode -ne 'original'
    [decimal]$corporateDebt = if ($managedIsOperating) { $rfFormalDebtCarrying } else { $rfFormalDebtCarrying + $rfFinancingObligations }
    [decimal]$openingIC = if ($capitalMode -eq 'original') {
        $rfFormalDebtCarrying + $rfFinancingObligations + $rfCommonEquity - $rfExcessAssets
    } elseif ($capitalMode -eq 'reclass') {
        $rfFormalDebtCarrying + $rfCommonEquity - $rfExcessAssets
    } else {
        $rfFormalDebtCarrying + $rfCommonEquity + $rfNCI - $rfExcessAssets
    }
    [decimal]$leverage = $corporateDebt / $openingIC
    [decimal]$otherCapital = $openingIC - $rfPPandE - $rfOpeningNWC
    [decimal]$installedMW = 1800

    # Pro-forma the Sept. 30 operating balance sheet to the Nov. 9 valuation date.
    [int]$p1ri = RF-RatioIndex $cfg 0 $holdPreFade
    [decimal]$p1Product = $cfg.MW[0] * $cfg.Price[0]
    [decimal]$p1Install = $p1Product * $cfg.InstallPct[0]
    [decimal]$p1Service = ($installedMW + [decimal]0.5*$cfg.MW[0]) * $cfg.ServiceFee[0]
    [decimal]$p1Revenue = $p1Product + $p1Install + $p1Service + $cfg.Electricity[0]
    [decimal]$stub = [decimal]40/[decimal]365
    [decimal]$nwc = $rfOpeningNWC + $stub*($p1Revenue*$cfg.NWCPct[$p1ri]-$rfOpeningNWC)
    [decimal]$ppe = $rfPPandE + $stub*($p1Revenue*($cfg.CapexPct[$p1ri]-$cfg.DAPct[$p1ri]))
    $otherCapital += $stub*($p1Revenue*$cfg.OtherPct[$p1ri])

    $rows = @()
    for ($i=0; $i -lt 10; $i++) {
        [int]$period = $i+1
        if ($cfg.Id -eq 'O5' -and $period -ge 5) {
            $rows += [pscustomobject]@{
                Period=$period; Product=[decimal]0; Installation=[decimal]0; Service=[decimal]0; Electricity=[decimal]0; Revenue=[decimal]0
                GrossProfit=[decimal]0; OperatingIncome=[decimal]0; ManagedCost=[decimal]0; Interest=[decimal]0; Tax=[decimal]0; NCICharge=[decimal]0; NetIncome=[decimal]0
                DA=[decimal]0; Capex=[decimal]0; EndNWC=[decimal]0; WCInvestment=[decimal]0; Other=[decimal]0; NetInvestment=[decimal]0; NetBorrowing=[decimal]0; OwnerCash=[decimal]0; PreFinOwnerCash=[decimal]0
                PPandE=[decimal]0; OtherCapital=[decimal]0; InvestedCapital=[decimal]0; Debt=[decimal]0; Equity=[decimal]0; BalanceError=[decimal]0
            }
            continue
        }

        [int]$ri = RF-RatioIndex $cfg $i $holdPreFade
        if ($principalAtRefinancing -and $period -eq 5) {
            # The 0% notes mature six days into P5. Refinancing repays principal,
            # not the net carrying amount; the catch-up is not cash net borrowing.
            $corporateDebt += ($rfFormalDebtPrincipal-$rfFormalDebtCarrying)
        }
        [decimal]$product = $cfg.MW[$i]*$cfg.Price[$i]
        [decimal]$installation = $product*$cfg.InstallPct[$i]
        [decimal]$service = ($installedMW+[decimal]0.5*$cfg.MW[$i])*$cfg.ServiceFee[$i]
        [decimal]$electricity = $cfg.Electricity[$i]
        [decimal]$revenue = $product+$installation+$service+$electricity
        [decimal]$gp = $product*$cfg.ProductGM[$ri] + $installation*$cfg.InstallGM[$ri] + $service*$cfg.ServiceGM[$ri] + $electricity*$cfg.ElectricityGM[$ri]
        [decimal]$managedCost = 0
        if ($managedIsOperating -and $period -le 8) { $managedCost = $rfManagedAnnualCost }
        [decimal]$oracleCharge = if ($includeOracleCurrentCharge -and $period -eq 1) { $rfOracleFutureCurrentCharge } else { [decimal]0 }
        [decimal]$operatingIncome = $gp-$revenue*$cfg.OpexPct[$ri]-$managedCost-$oracleCharge
        [decimal]$debtRate = if ($period -le 4) {
            if ($managedIsOperating) { $rfCorporateCurrentRate } else { $rfAllDebtCurrentRate }
        } else { $rfRefiRate }
        [decimal]$interest = $corporateDebt*$debtRate
        [decimal]$pretax = $operatingIncome-$interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax*$cfg.TaxRate[$ri] } else { [decimal]0 }
        [decimal]$nciCharge = $revenue*$cfg.NciPct[$ri]
        [decimal]$netIncome = $pretax-$tax-$nciCharge
        [decimal]$da = $revenue*$cfg.DAPct[$ri]
        [decimal]$capex = $revenue*$cfg.CapexPct[$ri]
        [decimal]$endNWC = $revenue*$cfg.NWCPct[$ri]
        [decimal]$wcInvestment = $endNWC-$nwc
        [decimal]$other = $revenue*$cfg.OtherPct[$ri]
        [decimal]$netInvestment = $capex-$da+$wcInvestment+$other
        [decimal]$financingShare = if ($cfg.Id -eq 'O5' -and $period -ge 3) { [decimal]0 } else { $leverage }
        [decimal]$netBorrowing = $financingShare*$netInvestment
        [decimal]$preFinOwnerCash = $netIncome+$da-$capex-$wcInvestment-$other
        [decimal]$ownerCash = $preFinOwnerCash+$netBorrowing

        $ppe += $capex-$da
        $nwc = $endNWC
        $otherCapital += $other
        [decimal]$ic = $ppe+$nwc+$otherCapital
        $corporateDebt += $netBorrowing
        [decimal]$equity = $ic-$corporateDebt
        [decimal]$balanceError = $ic-$corporateDebt-$equity
        $rows += [pscustomobject]@{
            Period=$period; Product=$product; Installation=$installation; Service=$service; Electricity=$electricity; Revenue=$revenue
            GrossProfit=$gp; OperatingIncome=$operatingIncome; ManagedCost=$managedCost; OracleCharge=$oracleCharge; Interest=$interest; Tax=$tax; NCICharge=$nciCharge; NetIncome=$netIncome
            DA=$da; Capex=$capex; EndNWC=$endNWC; WCInvestment=$wcInvestment; Other=$other; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; PreFinOwnerCash=$preFinOwnerCash
            PPandE=$ppe; OtherCapital=$otherCapital; InvestedCapital=$ic; Debt=$corporateDebt; Equity=$equity; BalanceError=$balanceError
        }
        $installedMW += $cfg.MW[$i]
    }
    return [pscustomobject]@{Config=$cfg; Rows=$rows; L=$leverage; CapitalMode=$capitalMode; PrincipalFix=$principalAtRefinancing; HoldPreFade=$holdPreFade}
}

function Refute-OneTailYear($model, [int]$period, $previous, [decimal]$debt) {
    $cfg = $model.Config
    [int]$ri = RF-RatioIndex $cfg 9 $model.HoldPreFade
    [decimal]$q = [decimal]1+$cfg.TerminalG
    [decimal]$product = $previous.Product*$q
    [decimal]$installation = $previous.Installation*$q
    [decimal]$service = $previous.Service*$q
    [decimal]$electricity = $previous.Electricity*$q
    [decimal]$revenue = $previous.Revenue*$q
    [decimal]$gp = $product*$cfg.ProductGM[$ri] + $installation*$cfg.InstallGM[$ri] + $service*$cfg.ServiceGM[$ri] + $electricity*$cfg.ElectricityGM[$ri]
    [decimal]$op = $gp-$revenue*$cfg.OpexPct[$ri]
    [decimal]$interest = $debt*$rfRefiRate
    [decimal]$pretax = $op-$interest
    [decimal]$tax = if ($pretax -gt 0) { $pretax*$cfg.TaxRate[$ri] } else { [decimal]0 }
    [decimal]$nciCharge = $revenue*$cfg.NciPct[$ri]
    [decimal]$ni = $pretax-$tax-$nciCharge
    [decimal]$da = $revenue*$cfg.DAPct[$ri]
    [decimal]$capex = $revenue*$cfg.CapexPct[$ri]
    [decimal]$endNWC = $revenue*$cfg.NWCPct[$ri]
    [decimal]$wc = $endNWC-$previous.EndNWC
    [decimal]$other = $revenue*$cfg.OtherPct[$ri]
    [decimal]$netInvestment = $capex-$da+$wc+$other
    [decimal]$netBorrowing = $model.L*$netInvestment
    [decimal]$ownerCash = $ni+$da-$capex-$wc-$other+$netBorrowing
    return [pscustomobject]@{
        Period=$period; Product=$product; Installation=$installation; Service=$service; Electricity=$electricity; Revenue=$revenue
        EndNWC=$endNWC; OperatingIncome=$op; Interest=$interest; Tax=$tax; NetIncome=$ni; DA=$da; Capex=$capex; Other=$other
        WCInvestment=$wc; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; Debt=($debt+$netBorrowing)
    }
}

function Refute-Value($model, [ValidateSet('gordon','converging')][string]$tailMethod) {
    [decimal]$pvExplicit = 0
    foreach ($row in $model.Rows) {
        $pvExplicit += $row.OwnerCash/(RF-Discount $rfR $row.Period)
    }
    [decimal]$pvTail = 0
    [decimal]$residualBound = 0
    $tail11 = $null
    $tail12 = $null
    if ($model.Config.Id -ne 'O5') {
        $previous = $model.Rows[9]
        [decimal]$debt = $previous.Debt
        $tail11 = Refute-OneTailYear $model 11 $previous $debt
        if ($tailMethod -eq 'gordon') {
            [decimal]$tv = $tail11.OwnerCash/($rfR-$model.Config.TerminalG)
            $pvTail = $tv/(RF-Discount $rfR 10)
            $tail12 = Refute-OneTailYear $model 12 $tail11 $tail11.Debt
        } else {
            # Extend the exact debt/interest roll until the discounted residual is
            # immaterial. No terminal shortcut is used in this recomputation.
            $previous = $model.Rows[9]
            $debt = $previous.Debt
            for ($period=11; $period -le 300; $period++) {
                $x = Refute-OneTailYear $model $period $previous $debt
                if ($period -eq 11) { $tail11 = $x }
                if ($period -eq 12) { $tail12 = $x }
                $pvTail += $x.OwnerCash/(RF-Discount $rfR $period)
                $previous = $x
                $debt = $x.Debt
            }
            [decimal]$absoluteLastCash = if ($previous.OwnerCash -lt 0) { -$previous.OwnerCash } else { $previous.OwnerCash }
            $residualBound = ($absoluteLastCash/($rfR-$model.Config.TerminalG))/(RF-Discount $rfR 300)
        }
    }
    [decimal]$unfloored = $pvExplicit+$pvTail+$rfExcessAssets
    [decimal]$equity = if ($unfloored -gt 0) { $unfloored } else { [decimal]0 }
    return [pscustomobject]@{
        PVExplicit=$pvExplicit; PVTail=$pvTail; Unfloored=$unfloored; PerShare=$equity/$rfShares; UnflooredPerShare=$unfloored/$rfShares
        Tail11=$tail11; Tail12=$tail12; ResidualBound=$residualBound
    }
}

# Recompute the original and each correction sequentially.
$rfResults = @{}
foreach ($cfg in $outcomes) {
    $m0 = Refute-Build $cfg 'original' $false $false $false
    $m1 = $m0
    $m2 = Refute-Build $cfg 'reclass' $false $false $false
    $m3 = Refute-Build $cfg 'nci' $false $false $false
    $m4 = Refute-Build $cfg 'nci' $true $false $false
    $m5 = Refute-Build $cfg 'nci' $true $false $true
    $mHoldOriginal = Refute-Build $cfg 'original' $false $true $false
    $mHold = Refute-Build $cfg 'nci' $true $true $true
    $rfResults[$cfg.Id] = [pscustomobject]@{
        Modeled=(Refute-Value $m0 'gordon')
        Stable=(Refute-Value $m1 'converging')
        Reclass=(Refute-Value $m2 'converging')
        WithNCI=(Refute-Value $m3 'converging')
        PreOracle=(Refute-Value $m4 'converging')
        Corrected=(Refute-Value $m5 'converging')
        ModelReportedHold=$preFadeValues[$cfg.Id]
        HoldOriginal=(Refute-Value $mHoldOriginal 'converging')
        HoldPreFade=(Refute-Value $mHold 'converging')
        CorrectedModel=$m5
    }
}

function RF-Weighted([string]$property) {
    [decimal]$total=0
    foreach ($cfg in $outcomes) { $total += $cfg.Probability*$rfResults[$cfg.Id].$property.PerShare }
    return $total
}

Write-Output "Decimal self-test: 2 + 3 = $rfKnown"
Write-Output "RATE"
Write-Output ("Treasury {0} + ERP {1} = r {2}" -f (RF-P $rfTreasury10Y 2),(RF-P $rfERP 2),(RF-P $rfR 2))

Write-Output "TTM RECOMPUTATION"
foreach ($key in $rfTtm.Keys) {
    $a=$rfTtm[$key]
    [decimal]$result = if ($key -eq 'WCInvestment') { $a[0]+$a[1]-$a[2] } else { $a[0]+$a[1]-$a[2] }
    Write-Output ("{0}: {1} + {2} - {3} = {4}" -f $key,(RF-F $a[0]),(RF-F $a[1]),(RF-F $a[2]),(RF-F $result))
}
[decimal]$rfReportedBridge = [decimal]518.306+[decimal]54.014-[decimal]254.264-[decimal]-68.314
[decimal]$rfNormalizedNI = [decimal]518.306+$rfConversionInducement+$rfImpairments-$rfFailedSaleGain
[decimal]$rfNormalizedBridge = $rfNormalizedNI+[decimal]54.014-[decimal]254.264-[decimal]-68.314-$rfTtmOtherReinvestment+$rfTtmNetBorrowing
Write-Output ("Reported mechanical bridge before other reinvestment/net borrowing: 518.306+54.014-254.264-(-68.314)={0}" -f (RF-F $rfReportedBridge))
Write-Output ("Normalized NI judgment: 518.306+66.241+15.843-22.927={0}; Oracle consideration retained" -f (RF-F $rfNormalizedNI))
Write-Output ("Other reinvestment: other LT {0} + JV {1} = {2}; net borrowing {3}; normalized owner cash {4}" -f (RF-F $rfOtherLongTermInvestment),(RF-F $rfJVInvestment),(RF-F $rfTtmOtherReinvestment),(RF-F $rfTtmNetBorrowing),(RF-F $rfNormalizedBridge))

Write-Output "CAPITAL CLASSIFICATION"
[decimal]$originalIC=$rfFormalDebtCarrying+$rfFinancingObligations+$rfCommonEquity-$rfExcessAssets
[decimal]$reclassIC=$rfFormalDebtCarrying+$rfCommonEquity-$rfExcessAssets
[decimal]$nciIC=$reclassIC+$rfNCI
Write-Output ("Original L: ({0}+{1})/{2}={3}" -f (RF-F $rfFormalDebtCarrying),(RF-F $rfFinancingObligations),(RF-F $originalIC),(RF-P (($rfFormalDebtCarrying+$rfFinancingObligations)/$originalIC)))
Write-Output ("Reclassified L: {0}/{1}={2}; with NCI: {0}/{3}={4}" -f (RF-F $rfFormalDebtCarrying),(RF-F $reclassIC),(RF-P ($rfFormalDebtCarrying/$reclassIC)),(RF-F $nciIC),(RF-P ($rfFormalDebtCarrying/$nciIC)))
Write-Output ("Formal principal catch-up at refinancing: {0}-{1}={2}" -f (RF-F $rfFormalDebtPrincipal),(RF-F $rfFormalDebtCarrying),(RF-F ($rfFormalDebtPrincipal-$rfFormalDebtCarrying)))

Write-Output "VALUE RECOMPUTATION"
Write-Output '|ID|Prior-formula recompute|Stable tail|Asset funding reclass|NCI in capital|Principal at refinance|Oracle current contra-revenue|Reported P5-held|True P5-held under original inputs|True P5-held corrected|'
Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($cfg in $outcomes) {
    $z=$rfResults[$cfg.Id]
    Write-Output ("|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|" -f $cfg.Id,(RF-F $z.Modeled.PerShare 4),(RF-F $z.Stable.PerShare 4),(RF-F $z.Reclass.PerShare 4),(RF-F $z.WithNCI.PerShare 4),(RF-F $z.PreOracle.PerShare 4),(RF-F $z.Corrected.PerShare 4),(RF-F $z.ModelReportedHold.PerShare 4),(RF-F $z.HoldOriginal.PerShare 4),(RF-F $z.HoldPreFade.PerShare 4))
}
Write-Output ("Weighted: modeled {0}; stable {1}; reclass {2}; NCI {3}; principal {4}; corrected {5}" -f (RF-F (RF-Weighted 'Modeled') 4),(RF-F (RF-Weighted 'Stable') 4),(RF-F (RF-Weighted 'Reclass') 4),(RF-F (RF-Weighted 'WithNCI') 4),(RF-F (RF-Weighted 'PreOracle') 4),(RF-F (RF-Weighted 'Corrected') 4))
Write-Output ("Oracle current consideration future estimate: {0} x 325/365 = {1}" -f (RF-F $rfOracleCurrentConsideration),(RF-F $rfOracleFutureCurrentCharge))
[decimal]$maxTailResidualPerShare=0
foreach($cfg in $outcomes){
    [decimal]$candidate=$rfResults[$cfg.Id].Corrected.ResidualBound/$rfShares
    if($candidate-gt$maxTailResidualPerShare){$maxTailResidualPerShare=$candidate}
}
Write-Output ("Maximum omitted post-P300 tail bound per share: {0}" -f (RF-F $maxTailResidualPerShare 8))

Write-Output "CORRECTED VALUE COMPONENTS"
Write-Output '|ID|PV P1-P10|PV explicit tail P11-P300|Excess assets|Unfloored value/share|Reported value/share|'
Write-Output '|---|---:|---:|---:|---:|---:|'
foreach ($cfg in $outcomes) {
    $z=$rfResults[$cfg.Id].Corrected
    Write-Output ("|{0}|{1}|{2}|{3}|{4}|{5}|" -f $cfg.Id,
        (RF-F $z.PVExplicit),(RF-F $z.PVTail),(RF-F $rfExcessAssets),
        (RF-F $z.UnflooredPerShare 4),(RF-F $z.PerShare 4))
}

Write-Output "TERMINAL STABILITY TEST"
Write-Output '|ID|g|P11 owner cash|P12 owner cash|P12 growth|P10 debt|P11 net borrowing|P11 debt growth|'
Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|'
foreach ($cfg in $outcomes | Where-Object Id -ne 'O5') {
    $z=$rfResults[$cfg.Id].Stable
    [decimal]$ocGrowth=$z.Tail12.OwnerCash/$z.Tail11.OwnerCash-[decimal]1
    [decimal]$p10Debt=$z.Tail11.Debt-$z.Tail11.NetBorrowing
    [decimal]$debtGrowth=$z.Tail11.NetBorrowing/$p10Debt
    Write-Output ("|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|" -f $cfg.Id,(RF-P $cfg.TerminalG 2),(RF-F $z.Tail11.OwnerCash),(RF-F $z.Tail12.OwnerCash),(RF-P $ocGrowth 3),(RF-F $p10Debt),(RF-F $z.Tail11.NetBorrowing),(RF-P $debtGrowth 3))
}

Write-Output "SCHEDULE CHECKS"
Write-Output '|ID|Maximum balance error|P1 reported revenue|P1 gross margin|P1 capex|P1 D&A|P1 tax|P8-P10 pre-fin owner-cash margin|Assigned|'
Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---|'
foreach ($cfg in $outcomes) {
    $m=$rfResults[$cfg.Id].CorrectedModel
    [decimal]$maxError=0
    foreach($row in $m.Rows){ if([math]::Abs([double]$row.BalanceError)-gt[double]$maxError){$maxError=[decimal][math]::Abs([double]$row.BalanceError)} }
    $p1=$m.Rows[0]
    [decimal]$p1ReportedRevenue=$p1.Revenue-$p1.OracleCharge
    [decimal]$p1ReportedGrossProfit=$p1.GrossProfit-$p1.OracleCharge
    [decimal]$gm=if($p1ReportedRevenue-ne0){$p1ReportedGrossProfit/$p1ReportedRevenue}else{0}
    [decimal]$matureMargin=if($cfg.Id-eq'O5'){0}else{(($m.Rows[7].PreFinOwnerCash/$m.Rows[7].Revenue)+($m.Rows[8].PreFinOwnerCash/$m.Rows[8].Revenue)+($m.Rows[9].PreFinOwnerCash/$m.Rows[9].Revenue))/3}
    [decimal]$matureMW=($cfg.MW[7]+$cfg.MW[8]+$cfg.MW[9])/3
    [decimal]$matureConc=($cfg.Concentration[7]+$cfg.Concentration[8]+$cfg.Concentration[9])/3
    [bool]$o5=$cfg.Distress[9]-eq1
    [bool]$o4=($cfg.InternalDelay[4]-ge750-or$cfg.Damage[4]-gt750)-and($matureMW-lt1000-or$matureMargin-lt[decimal]0.03)
    [bool]$o3=($cfg.NamedMW[4]-lt1500-and$cfg.ExternalDelay[4]-ge750)-and$matureMW-lt1250
    [bool]$o1=($cfg.NamedMW[4]-ge3000-and$cfg.Groups[4]-ge3-and$cfg.MfgGW[4]-ge5)-and$cfg.Repeat[9]-ge2-and($matureMW-ge2500-and$matureConc-le[decimal]0.40)
    [string]$assigned=if($o5){'O5'}elseif($o4){'O4'}elseif($o3){'O3'}elseif($o1){'O1'}else{'O2'}
    Write-Output ("|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|" -f $cfg.Id,(RF-F $maxError 9),(RF-F $p1ReportedRevenue),(RF-P $gm 2),(RF-F $p1.Capex),(RF-F $p1.DA),(RF-F $p1.Tax),(RF-P $matureMargin 2),$assigned)
}

Write-Output "P1 BENCHMARK DEVIATIONS"
Write-Output '|ID|Revenue vs Q3 annualized|Revenue vs FY2026 guidance midpoint|Capex vs Q3 annualized|D&A vs Q3 annualized|'
Write-Output '|---|---:|---:|---:|---:|'
[decimal]$rfQ3AnnualRevenue=4943.348
[decimal]$rfFY26GuidanceMidpoint=4500.000
[decimal]$rfQ3AnnualCapex=613.948
[decimal]$rfQ3AnnualDA=55.220
foreach ($cfg in $outcomes) {
    $p1=$rfResults[$cfg.Id].CorrectedModel.Rows[0]
    [decimal]$p1ReportedRevenue=$p1.Revenue-$p1.OracleCharge
    Write-Output ("|{0}|{1}|{2}|{3}|{4}|" -f $cfg.Id,
        (RF-P ($p1ReportedRevenue/$rfQ3AnnualRevenue-[decimal]1) 2),
        (RF-P ($p1ReportedRevenue/$rfFY26GuidanceMidpoint-[decimal]1) 2),
        (RF-P ($p1.Capex/$rfQ3AnnualCapex-[decimal]1) 2),
        (RF-P ($p1.DA/$rfQ3AnnualDA-[decimal]1) 2))
}

Write-Output "FINDING EFFECTS (sequential per share)"
Write-Output '|ID|O1|O2|O3|O4|O5|Weighted|'
Write-Output '|---|---:|---:|---:|---:|---:|---:|'
$steps=@(
    @('R1','Modeled','Stable'),
    @('R2','Stable','Reclass'),
    @('R3','Reclass','WithNCI'),
    @('R4','WithNCI','PreOracle'),
    @('R5','PreOracle','Corrected')
)
foreach($step in $steps){
    [decimal]$weighted=0; $effects=@()
    foreach($cfg in $outcomes){
        [decimal]$effect=$rfResults[$cfg.Id].($step[2]).PerShare-$rfResults[$cfg.Id].($step[1]).PerShare
        $effects+=$effect; $weighted+=$cfg.Probability*$effect
    }
    Write-Output ("|{0}|{1}|{2}|{3}|{4}|{5}|{6}|" -f $step[0],(RF-F $effects[0] 4),(RF-F $effects[1] 4),(RF-F $effects[2] 4),(RF-F $effects[3] 4),(RF-F $effects[4] 4),(RF-F $weighted 4))
}
[decimal]$rfHoldWeighted=0
$rfHoldEffects=@()
foreach($cfg in $outcomes){
    [decimal]$effect=$rfResults[$cfg.Id].HoldOriginal.PerShare-$rfResults[$cfg.Id].ModelReportedHold.PerShare
    $rfHoldEffects+=$effect
    $rfHoldWeighted+=$cfg.Probability*$effect
}
Write-Output ("|R8 sensitivity only|{0}|{1}|{2}|{3}|{4}|{5}|" -f
    (RF-F $rfHoldEffects[0] 4),(RF-F $rfHoldEffects[1] 4),(RF-F $rfHoldEffects[2] 4),
    (RF-F $rfHoldEffects[3] 4),(RF-F $rfHoldEffects[4] 4),(RF-F $rfHoldWeighted 4))

Write-Output "UNAPPLIED ORACLE NONCURRENT TIMING BOUND"
Write-Output '|ID|If recognized in P2|If recognized in P10|'
Write-Output '|---|---:|---:|'
[decimal]$oracleEarlyWeighted=0
[decimal]$oracleLateWeighted=0
foreach($cfg in $outcomes){
    [decimal]$earlyTax=$cfg.TaxRate[1]
    [decimal]$lateTax=$cfg.TaxRate[9]
    [decimal]$early=-$rfOracleNoncurrentConsideration*([decimal]1-$earlyTax)/(RF-Discount $rfR 2)/$rfShares
    [decimal]$late=-$rfOracleNoncurrentConsideration*([decimal]1-$lateTax)/(RF-Discount $rfR 10)/$rfShares
    # O4 and O5 remain at the common-equity floor, so their reported effect is zero.
    if($cfg.Id -in @('O1','O2','O3')){
        $oracleEarlyWeighted += $cfg.Probability*$early
        $oracleLateWeighted += $cfg.Probability*$late
    }
    Write-Output ("|{0}|{1}|{2}|" -f $cfg.Id,(RF-F $early 4),(RF-F $late 4))
}
Write-Output ("Weighted reported-value bound for O1-O3: P2 {0}; P10 {1}" -f (RF-F $oracleEarlyWeighted 4),(RF-F $oracleLateWeighted 4))
