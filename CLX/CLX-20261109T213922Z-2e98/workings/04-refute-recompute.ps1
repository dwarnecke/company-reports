# CLX refute-stage independent recomputation
# Units: USD millions except per-share amounts and ratios.
# The outcome-driver arrays are imported as stated assumptions from the model,
# but no modeled schedule, cash flow, discount factor, or valuation is reused.

. .\03-model-dcf.ps1 > $null

Write-Output ("Known decimal test: 7 - 2 = {0}" -f ([decimal]7 - [decimal]2))

# Independently re-derived filing baseline: FY2026 + Q1 FY2027 - Q1 FY2026.
$filing = [ordered]@{
    Revenue = @([decimal]6720,[decimal]1905,[decimal]1429)
    CommonNI = @([decimal]587,[decimal]170,[decimal]80)
    DA = @([decimal]247,[decimal]74,[decimal]56)
    Capex = @([decimal]207,[decimal]38,[decimal]36)
    WCInvestment = @([decimal]-120,[decimal]74,[decimal]18)
    SBC = @([decimal]48,[decimal]9,[decimal]10)
}
Write-Output "TTM independent recomputation"
foreach ($name in $filing.Keys) {
    $x = $filing[$name]
    $ttm = $x[0] + $x[1] - $x[2]
    Write-Output ("{0}|{1}|{2}|{3}|{4}" -f $name,$x[0],$x[1],$x[2],$ttm)
}

$oldRate = [decimal]'0.0486' + [decimal]'0.0441'
$correctRate = [decimal]'0.0488' + [decimal]'0.0441'
Write-Output ("Rates|old {0}|correct {1}" -f $oldRate,$correctRate)

function Get-IndependentValue {
    param(
        [System.Collections.IDictionary]$Outcome,
        [decimal]$Rate,
        [decimal]$SegmentScale = [decimal]1,
        [decimal]$TerminalRONCCap = [decimal]0,
        [switch]$CapTerminalRONC,
        [switch]$HoldP5
    )

    $seg = [ordered]@{
        HW = [decimal]3050 * $SegmentScale
        HH = [decimal]1848 * $SegmentScale
        LS = [decimal]1161 * $SegmentScale
        IN = [decimal]1141 * $SegmentScale
    }
    $debt = [decimal]5158
    $nwc = [decimal]58
    $ppe = [decimal]1482
    $intangibles = [decimal]1581
    $goodwill = [decimal]1944
    $otherNoa = [decimal]180
    $discountFactor = [decimal]1
    $pv = [decimal]0
    $rows = @()
    $defaulted = $false
    $previousRevenue=$seg.HW+$seg.HH+$seg.LS+$seg.IN

    for ($t=1; $t -le 10; $t++) {
        $i=$t-1
        $useIndex=$i
        if ($HoldP5 -and $t -ge 6) { $useIndex=4 }
        if ($Outcome.DefaultPeriod -gt 0 -and $t -gt $Outcome.DefaultPeriod) { $defaulted=$true }
        $discountFactor *= ([decimal]1 + $Rate)
        if ($defaulted) {
            $rows += [pscustomobject]@{ Period=$t; Revenue=0; EBIT=0; NOPAT=0; NI=0; DA=0; Capex=0; WC=0; WCInv=0; Other=0; NetInv=0; Borrow=0; OwnerCash=0; Debt=$debt; IC=($nwc+$ppe+$intangibles+$goodwill+$otherNoa); DF=$discountFactor; EBITDA=0; Interest=0 }
            continue
        }

        $seg.HW *= ([decimal]1 + $Outcome.HwGrowth[$useIndex])
        $seg.HH *= ([decimal]1 + $Outcome.HhGrowth[$useIndex])
        $seg.LS *= ([decimal]1 + $Outcome.LsGrowth[$useIndex])
        $seg.IN *= ([decimal]1 + $Outcome.InGrowth[$useIndex])
        $revenue = $seg.HW+$seg.HH+$seg.LS+$seg.IN
        $growth=($revenue/$previousRevenue)-[decimal]1
        $ebit = $revenue*$Outcome.EbitMargin[$useIndex]
        $da = $revenue*$Outcome.DaPct[$useIndex]
        $capex = $revenue*$Outcome.CapexPct[$useIndex]
        $interest = $debt*$Outcome.InterestRate[$useIndex]
        $ebt = $ebit-$interest
        $tax=[decimal]0
        $nci=[decimal]0
        if ($ebt -gt 0) {
            $tax=$ebt*$Outcome.TaxRate[$useIndex]
            $nci=$revenue*[decimal]'0.0015'
        }
        $ni=$ebt-$tax-$nci
        $targetNwc=$revenue*$Outcome.NwcPct[$useIndex]
        $wcInv=$targetNwc-$nwc
        $other=$revenue*$Outcome.OtherPct[$useIndex]
        $netInv=$capex-$da+$wcInv+$other
        $borrow=$L*$netInv
        $ownerCash=$ni+$da-$capex-$wcInv-$other+$borrow
        $debt += $borrow
        $ppe += $capex-($da*[decimal]'0.65')
        $intangibles += $other-($da*[decimal]'0.35')-$Outcome.IntangibleImpairment[$i]
        if ($intangibles -lt 0) { $intangibles=[decimal]0 }
        $goodwill -= $Outcome.GoodwillImpairment[$i]
        if ($goodwill -lt 0) { $goodwill=[decimal]0 }
        $nwc=$targetNwc
        $ic=$nwc+$ppe+$intangibles+$goodwill+$otherNoa
        $nopat=$ebit*([decimal]1-$Outcome.TaxRate[$useIndex])
        $pv += $ownerCash/$discountFactor
        $rows += [pscustomobject]@{ Period=$t; Revenue=$revenue; Growth=$growth; EBIT=$ebit; NOPAT=$nopat; NI=$ni; DA=$da; Capex=$capex; WC=$nwc; WCInv=$wcInv; Other=$other; NetInv=$netInv; Borrow=$borrow; OwnerCash=$ownerCash; Debt=$debt; IC=$ic; DF=$discountFactor; EBITDA=($ebit+$da); Interest=$interest }
        $previousRevenue=$revenue
    }

    $terminalPv=[decimal]0
    $terminalRonc=[decimal]0
    $terminalNetInv=[decimal]0
    if ($Outcome.DefaultPeriod -eq 0) {
        $last=$rows[-1]
        $g=$Outcome.TerminalGrowth
        $termEbitMargin=$Outcome.TerminalEbitMargin
        $termDaPct=$Outcome.TerminalDaPct
        $termCapexPct=$Outcome.TerminalCapexPct
        $termNwcPct=$Outcome.TerminalNwcPct
        $termOtherPct=$Outcome.TerminalOtherPct
        $termTaxRate=$Outcome.TerminalTaxRate
        $termInterestRate=$Outcome.TerminalInterestRate
        if ($HoldP5) {
            $g=$last.Growth
            $termEbitMargin=$Outcome.EbitMargin[4]
            $termDaPct=$Outcome.DaPct[4]
            $termCapexPct=$Outcome.CapexPct[4]
            $termNwcPct=$Outcome.NwcPct[4]
            $termOtherPct=$Outcome.OtherPct[4]
            $termTaxRate=$Outcome.TaxRate[4]
            $termInterestRate=$Outcome.InterestRate[4]
        }
        $revenue=$last.Revenue*([decimal]1+$g)
        $ebit=$revenue*$termEbitMargin
        $nopat=$ebit*([decimal]1-$termTaxRate)
        $da=$revenue*$termDaPct
        $capex=$revenue*$termCapexPct
        $interest=$last.Debt*$termInterestRate
        $ebt=$ebit-$interest
        $tax=[decimal]0
        $nci=[decimal]0
        if ($ebt -gt 0) {
            $tax=$ebt*$termTaxRate
            $nci=$revenue*[decimal]'0.0015'
        }
        $ni=$ebt-$tax-$nci
        $targetNwc=$revenue*$termNwcPct
        $wcInv=$targetNwc-$last.WC
        $other=$revenue*$termOtherPct
        $netInv=$capex-$da+$wcInv+$other
        $effectiveRoncCap=$TerminalRONCCap
        if ($CapTerminalRONC) { $effectiveRoncCap=$Rate }
        if ($effectiveRoncCap -gt 0 -and $g -gt 0 -and $nopat -gt 0) {
            $required=$nopat*$g/$effectiveRoncCap
            if ($required -gt $netInv) { $netInv=$required }
        }
        $borrow=$L*$netInv
        $ownerCash=$ni-([decimal]1-$L)*$netInv
        $terminalValue=$ownerCash/($Rate-$g)
        $terminalPv=$terminalValue/$last.DF
        $terminalNetInv=$netInv
        if ($netInv -ne 0) { $terminalRonc=$g/($netInv/$nopat) }
    }

    $unfloored=$pv+$terminalPv+[decimal]34
    $floored=$unfloored
    if ($floored -lt 0) { $floored=[decimal]0 }
    return [pscustomobject]@{
        Value=$floored/[decimal]'121.555396'; Unfloored=$unfloored/[decimal]'121.555396'
        PV=$pv; TerminalPV=$terminalPv; TerminalRONC=$terminalRonc; TerminalNetInv=$terminalNetInv
        Rows=$rows
    }
}

$segmentScale=[decimal]7196/[decimal]7200
$weightedModel=[decimal]0
$weightedIndependent=[decimal]0
$weightedRate=[decimal]0
$weightedScale=[decimal]0
$weightedCorrected=[decimal]0

Write-Output "Outcome|Model|Independent old r|Correct r|Correct r + segment-scale sensitivity|Corrected terminal RONC"
foreach ($id in $outcomes.Keys) {
    $ind=Get-IndependentValue -Outcome $outcomes[$id] -Rate $oldRate
    $rateOnly=Get-IndependentValue -Outcome $outcomes[$id] -Rate $correctRate
    $scaled=Get-IndependentValue -Outcome $outcomes[$id] -Rate $correctRate -SegmentScale $segmentScale
    $corrected=Get-IndependentValue -Outcome $outcomes[$id] -Rate $correctRate -CapTerminalRONC
    $model=$results[$id].Base.PerShare
    $weightedModel += $probabilities[$id]*$model
    $weightedIndependent += $probabilities[$id]*$ind.Value
    $weightedRate += $probabilities[$id]*$rateOnly.Value
    $weightedScale += $probabilities[$id]*$scaled.Value
    $weightedCorrected += $probabilities[$id]*$corrected.Value
    Write-Output ("{0}|{1:N6}|{2:N6}|{3:N6}|{4:N6}|{5:N6}|term RONC {6:P4}|term reinv {7:N3}" -f $id,$model,$ind.Value,$rateOnly.Value,$scaled.Value,$corrected.Value,$corrected.TerminalRONC,$corrected.TerminalNetInv)
}
Write-Output ("Weighted|{0:N6}|{1:N6}|{2:N6}|{3:N6}|{4:N6}" -f $weightedModel,$weightedIndependent,$weightedRate,$weightedScale,$weightedCorrected)

# FY2026 adjusted ROIC: $775m adjusted after-tax profit / $4,202m average capital employed.
$fy26AdjustedRoic=[decimal]775/[decimal]4202
$weightedHistoryCap=[decimal]0
Write-Output ("Historical adjusted ROIC terminal-return bound|{0:P6}" -f $fy26AdjustedRoic)
foreach ($id in $outcomes.Keys) {
    $historyCap=Get-IndependentValue -Outcome $outcomes[$id] -Rate $correctRate -TerminalRONCCap $fy26AdjustedRoic
    $rateOnly=Get-IndependentValue -Outcome $outcomes[$id] -Rate $correctRate
    $weightedHistoryCap += $probabilities[$id]*$historyCap.Value
    Write-Output ("{0}|base {1:N6}|bound {2:N6}|effect {3:N6}|term RONC {4:P4}" -f $id,$rateOnly.Value,$historyCap.Value,($historyCap.Value-$rateOnly.Value),$historyCap.TerminalRONC)
}
Write-Output ("Weighted historical-ROIC bound|{0:N6}|effect {1:N6}" -f $weightedHistoryCap,($weightedHistoryCap-$weightedRate))

Write-Output "Pre-fade and identity checks"
foreach ($id in $outcomes.Keys) {
    $held=Get-IndependentValue -Outcome $outcomes[$id] -Rate $oldRate -HoldP5
    $base=Get-IndependentValue -Outcome $outcomes[$id] -Rate $oldRate
    $maxBridge=[decimal]0
    $maxDebt=[decimal]0
    $maxIc=[decimal]0
    $maxFinancing=[decimal]0
    $priorDebt=[decimal]5158
    $priorIc=[decimal]5245
    foreach ($row in $base.Rows) {
        $bridge=$row.NI+$row.DA-$row.Capex-$row.WCInv-$row.Other+$row.Borrow-$row.OwnerCash
        if ([math]::Abs([double]$bridge) -gt [double]$maxBridge) { $maxBridge=[decimal][math]::Abs([double]$bridge) }
        $debtResidual=$priorDebt+$row.Borrow-$row.Debt
        if ([math]::Abs([double]$debtResidual) -gt [double]$maxDebt) { $maxDebt=[decimal][math]::Abs([double]$debtResidual) }
        $i=$row.Period-1
        $impair=$outcomes[$id].GoodwillImpairment[$i]+$outcomes[$id].IntangibleImpairment[$i]
        $icResidual=$priorIc+$row.NetInv-$impair-$row.IC
        if ([math]::Abs([double]$icResidual) -gt [double]$maxIc) { $maxIc=[decimal][math]::Abs([double]$icResidual) }
        $financingResidual=$row.Borrow-($L*$row.NetInv)
        if ([math]::Abs([double]$financingResidual) -gt [double]$maxFinancing) { $maxFinancing=[decimal][math]::Abs([double]$financingResidual) }
        $priorDebt=$row.Debt
        $priorIc=$row.IC
    }
    Write-Output ("{0}|model held {1:N6}|independent held {2:N6}|bridge residual {3}|debt residual {4}|IC residual {5}|financing residual {6}" -f $id,$results[$id].PreFade.PerShare,$held.Value,$maxBridge,$maxDebt,$maxIc,$maxFinancing)
}

Write-Output "Coverage diagnostics (modeled EBITDA / modeled interest)"
foreach ($id in @('GOJ','ERO')) {
    $x=Get-IndependentValue -Outcome $outcomes[$id] -Rate $correctRate
    foreach ($row in $x.Rows) {
        $coverage=[decimal]0
        if ($row.Interest -ne 0) { $coverage=$row.EBITDA/$row.Interest }
        Write-Output ("{0}|P{1}|{2:N3}" -f $id,$row.Period,$coverage)
    }
}
