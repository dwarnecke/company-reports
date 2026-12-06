$ErrorActionPreference = 'Stop'

# YUM China refute-stage independent recomputation.
# Amounts are US$ millions except per-share figures; rates are decimals.
# The model-stage file is dot-sourced only to load its disclosed inputs and outcome
# driver arrays.  All cash-flow, balance-sheet, discount and correction formulas
# below are independently written for this stage.
$modelStageOutput = . .\03-model-dcf.ps1

function Sum-Dec([object[]]$values) {
    $total = [decimal]0
    foreach ($value in $values) { $total += [decimal]$value }
    return $total
}
function F2([decimal]$value) { return ('{0:F2}' -f $value) }
function Pct([decimal]$value) { return ('{0:F4}%' -f ($value * [decimal]100)) }

# Required decimal-arithmetic check.
$known = ([decimal]125 + [decimal]25 - [decimal]50) / [decimal]4
if ($known -ne [decimal]25) { throw "Decimal arithmetic test failed: $known" }
Write-Output "Known decimal test: (125 + 25 - 50) / 4 = $known"

# Re-derived TTM baseline: FY2025 + 9M2026 - 9M2025.
$ttm = [ordered]@{
    Revenue = [decimal]11797 + [decimal]9886 - [decimal]8974
    NetIncomeCommon = [decimal]929 + [decimal]864 - [decimal]789
    DA = [decimal]448 + [decimal]358 - [decimal]333
    Capex = [decimal]626 + [decimal]417 - [decimal]385
    WCInvestment = [decimal]109 + [decimal]-93 - [decimal]8
    SBC = [decimal]42 + [decimal]33 - [decimal]32
}
$ttmOperatingOwnerCash = $ttm.NetIncomeCommon + $ttm.DA - $ttm.Capex - $ttm.WCInvestment
$ttmFullOwnerCash = $ttmOperatingOwnerCash - [decimal]1202 + [decimal]1510
Write-Output ("TTM|Revenue={0}|NI_common={1}|DA={2}|Capex={3}|WC_investment={4}|SBC={5}|Operating_owner_cash={6}|Full_owner_cash={7}" -f $ttm.Revenue,$ttm.NetIncomeCommon,$ttm.DA,$ttm.Capex,$ttm.WCInvestment,$ttm.SBC,$ttmOperatingOwnerCash,$ttmFullOwnerCash)

# Re-derived capitalization.  Operating/non-excess cash is $500 minimum cash plus
# $21 restricted cash; only the $1,816 excess-liquidity amount is subtracted.
$reportedEquity = [decimal]6096
$debt = [decimal]1549 + [decimal]53
$equityInvestmentsBook = [decimal]390
$correctInvestedCapital = $reportedEquity + $debt - [decimal]1816 - $equityInvestmentsBook
$correctL = $debt / $correctInvestedCapital
$modelInvestedCapital = [decimal]4971
$modelL = $debt / $modelInvestedCapital
Write-Output ("CAPITAL|Equity={0}|Debt={1}|Excess_liquidity={2}|Equity_investments_book={3}|Correct_IC={4}|Correct_L={5}|Model_IC={6}|Model_L={7}" -f $reportedEquity,$debt,1816,$equityInvestmentsBook,$correctInvestedCapital,(Pct $correctL),$modelInvestedCapital,(Pct $modelL))

function Get-GrowthCap([string]$id, [int]$period) {
    $caps = switch ($id) {
        'O1' { @([decimal]9,[decimal]0.07,[decimal]0.07,[decimal]0.07,[decimal]0.07,[decimal]0.06,[decimal]0.055,[decimal]0.05,[decimal]0.045,[decimal]0.04) }
        'O2' { @([decimal]9,[decimal]0.05,[decimal]0.05,[decimal]0.05,[decimal]0.05,[decimal]0.04,[decimal]0.035,[decimal]0.03,[decimal]0.025,[decimal]0.02) }
        'O4' { @([decimal]9,[decimal]0.04,[decimal]0.04,[decimal]0.04,[decimal]0.04,[decimal]0.035,[decimal]0.03,[decimal]0.025,[decimal]0.02,[decimal]0.015) }
        default { @([decimal]9,[decimal]9,[decimal]9,[decimal]9,[decimal]9,[decimal]9,[decimal]9,[decimal]9,[decimal]9,[decimal]9) }
    }
    return [decimal]$caps[$period-1]
}

function Invoke-IndependentModel {
    param(
        [object]$Config,
        [bool]$CorrectPeriod1,
        [bool]$CorrectPhMaturity,
        [bool]$EnforceOutcomeGrowth,
        [bool]$CorrectO1CashMargin,
        [bool]$CorrectCapital,
        [bool]$CorrectTerminalWC
    )

    $rows = @()
    $kfcOwned=[decimal]$start.KfcOwned; $kfcFran=[decimal]$start.KfcFranchise
    $phOwned=[decimal]$start.PhOwned; $phFran=[decimal]$start.PhFranchise
    $otherOwned=[decimal]$start.OtherOwned; $otherFran=[decimal]$start.OtherFranchise
    $kfcUnit=[decimal]$baseKfcUnitSales; $phUnit=[decimal]$basePhUnitSales; $otherUnit=[decimal]$baseOtherUnitSales
    $useIC = if($CorrectCapital){$correctInvestedCapital}else{$modelInvestedCapital}
    $useL = if($CorrectCapital){$correctL}else{$modelL}
    $wcBalance=[decimal]$openingWorkingCapital
    $fixedOther=$useIC-$wcBalance
    $debtBalance=[decimal]$openingDebt
    $discount=[decimal]1
    $priorPositivePhOwned=[decimal]0; $priorPositivePhFran=[decimal]0
    $cumFranchiseAdds=[decimal]0; $cumAdds=[decimal]0
    $highWater=[decimal]$startTotalStores; $priorCombinedSss=[decimal]0

    for($index=0; $index -lt 10; $index++) {
        $period=$index+1
        $kfcUnit *= ([decimal]1 + [decimal]$Config.KfcSss[$index])
        $phUnit *= ([decimal]1 + [decimal]$Config.PhSss[$index])
        $otherUnit *= ([decimal]1 + [decimal]$Config.OtherSss[$index])

        $mix=[decimal]$Config.FranchiseMix[$index]
        $kAdd=[decimal]$Config.KfcAdds[$index]; $pAdd=[decimal]$Config.PhAdds[$index]; $oAdd=[decimal]$Config.OtherAdds[$index]
        $kf=$kAdd*$mix; $pf=$pAdd*$mix; $of=$oAdd*$mix
        $ko=$kAdd-$kf; $po=$pAdd-$pf; $oo=$oAdd-$of
        $currentFactor=[decimal]0.35; $negativeFactor=[decimal]0.5

        $kEffOwned=$kfcOwned + $(if($ko -ge 0){$currentFactor*$ko}else{$negativeFactor*$ko})
        $kEffFran=$kfcFran + $(if($kf -ge 0){$currentFactor*$kf}else{$negativeFactor*$kf})
        $pEffOwned=$phOwned + $(if($po -ge 0){$currentFactor*$po}else{$negativeFactor*$po})
        $pEffFran=$phFran + $(if($pf -ge 0){$currentFactor*$pf}else{$negativeFactor*$pf})
        if($CorrectPhMaturity) {
            # Company says a new Pizza Hut takes about three years to mature.  A
            # central 35%/75%/100% revenue ramp replaces the model's 35%/100% ramp.
            $pEffOwned -= [decimal]0.25*$priorPositivePhOwned
            $pEffFran -= [decimal]0.25*$priorPositivePhFran
        }
        $oEffOwned=$otherOwned + $(if($oo -ge 0){$currentFactor*$oo}else{$negativeFactor*$oo})
        $oEffFran=$otherFran + $(if($of -ge 0){$currentFactor*$of}else{$negativeFactor*$of})

        $kfcSales=$kEffOwned*$kfcUnit
        $phSales=$pEffOwned*$phUnit
        $otherSales=$oEffOwned*$otherUnit
        $franchiseSystem=$kEffFran*$kfcUnit+$pEffFran*$phUnit+$oEffFran*$otherUnit
        $fees=$franchiseSystem*[decimal]0.055
        $transactions=$franchiseSystem*[decimal]0.25
        $otherRevenue=[decimal]$baseOtherRevenue
        for($j=0;$j -le $index;$j++){$otherRevenue*=[decimal]1.03}
        $rawRevenue=$kfcSales+$phSales+$otherSales+$fees+$transactions+$otherRevenue
        $scale=[decimal]1
        if($CorrectPeriod1 -and $period -eq 1) {
            $timedRevenue=([decimal]$q3AnnualRevenue*[decimal]51/[decimal]365)+($rawRevenue*[decimal]314/[decimal]365)
            $scale=$timedRevenue/$rawRevenue
        }
        if($EnforceOutcomeGrowth -and $period -ge 2) {
            $candidate=$rawRevenue*$scale
            $cap=Get-GrowthCap $Config.Id $period
            $maximum=$rows[-1].Revenue*([decimal]1+$cap)
            if($period -le 5 -and $Config.Id -in @('O1','O2')) {
                # The weigh stage defined a P1-P5 company-revenue CAGR, not an
                # annual upper bound.  Preserve the independently timed P1, then
                # interpolate evenly to the upper end of the stated P5 CAGR band.
                $cagrCeiling=if($Config.Id -eq 'O1'){[decimal]0.07}else{[decimal]0.05}
                $p5Maximum=[decimal]$ttm.Revenue*[decimal]([math]::Pow([double](1+$cagrCeiling),5))
                $step=[decimal]([math]::Pow([double]($p5Maximum/$rows[0].Revenue),[double]0.25))
                $maximum=$rows[0].Revenue
                2..$period | ForEach-Object {$maximum*=$step}
            }
            if($candidate -gt $maximum){$scale*=$maximum/$candidate}
        }
        $kfcSales*=$scale; $phSales*=$scale; $otherSales*=$scale
        $franchiseSystem*=$scale; $fees*=$scale; $transactions*=$scale; $otherRevenue*=$scale
        $revenue=$rawRevenue*$scale
        $companySales=$kfcSales+$phSales+$otherSales
        $restaurantProfit=$kfcSales*[decimal]$Config.KfcRestMargin[$index]+$phSales*[decimal]$Config.PhRestMargin[$index]+$otherSales*[decimal]0.05
        $restaurantMargin=$restaurantProfit/$companySales

        $op=$revenue*[decimal]$Config.OpMargin[$index]
        $interestRate=if($period -eq 1){[decimal]0.025}else{[decimal]0.03}
        $interest=$debtBalance*$interestRate
        $pretax=$op-$interest
        $tax=if($pretax -gt 0){$pretax*[decimal]$Config.TaxRate[$index]}else{[decimal]0}
        $nci=$revenue*[decimal]$Config.NciRatio[$index]
        $netIncome=$pretax-$tax-$nci
        $da=$revenue*[decimal]$Config.DaRatio[$index]
        $capex=if($period -eq 1){[decimal]$Config.P1Capex}else{$revenue*[decimal]$Config.CapexRatio[$index]}
        $wcInvestment=$revenue*[decimal]$Config.WcRatio[$index]
        if($CorrectO1CashMargin -and $Config.Id -eq 'O1' -and $period -ge 6) {
            # The retained O1 path requires pre-financing owner-cash margin to
            # reach at least 7.5% by P10.  Interpolate from the actual P5 result
            # and solve operating profit for that after-tax cash margin.
            $p5CashMargin=[decimal]$rows[4].PrefinOwnerCashMargin
            $targetCashMargin=$p5CashMargin+([decimal]0.075-$p5CashMargin)*[decimal]($period-5)/[decimal]5
            $currentPrefin=$netIncome+$da-$capex-$wcInvestment
            $requiredPrefin=$revenue*$targetCashMargin
            if($currentPrefin -lt $requiredPrefin) {
                $op += ($requiredPrefin-$currentPrefin)/([decimal]1-[decimal]$Config.TaxRate[$index])
                $pretax=$op-$interest
                $tax=$pretax*[decimal]$Config.TaxRate[$index]
                $netIncome=$pretax-$tax-$nci
            }
        }
        $netInvestment=$capex-$da+$wcInvestment
        $netBorrowing=$useL*$netInvestment
        $ownerCash=$netIncome+$da-$capex-$wcInvestment+$netBorrowing

        $fixedOther += $capex-$da
        $wcBalance += $wcInvestment
        $investedCapital=$fixedOther+$wcBalance
        $openingDebtForRow=$debtBalance
        $debtBalance += $netBorrowing
        $discount *= ([decimal]1+[decimal]$r)
        $pv=$ownerCash/$discount

        $kfcOwned+=$ko; $kfcFran+=$kf; $phOwned+=$po; $phFran+=$pf; $otherOwned+=$oo; $otherFran+=$of
        $priorPositivePhOwned=if($po -gt 0){$po}else{[decimal]0}
        $priorPositivePhFran=if($pf -gt 0){$pf}else{[decimal]0}
        $totalStores=$kfcOwned+$kfcFran+$phOwned+$phFran+$otherOwned+$otherFran
        if($totalStores -gt $highWater){$highWater=$totalStores}
        $drawdown=($highWater-$totalStores)/$highWater
        $netAdds=$kAdd+$pAdd+$oAdd
        $openingStores=$totalStores-$netAdds
        $netGrowth=$netAdds/$openingStores
        $cumFranchiseAdds += $kf+$pf+$of; $cumAdds += $netAdds
        $cumFranchisePct=if($cumAdds -ne 0){$cumFranchiseAdds/$cumAdds}else{[decimal]0}
        $systemSales=$companySales+$franchiseSystem
        $systemCagr=[decimal]([math]::Pow([double]($systemSales/[decimal]$baseSystemSales),[double](1/$period))-[double]1)
        $combinedSss=([decimal]$Config.KfcSss[$index]+[decimal]$Config.PhSss[$index])/[decimal]2
        $twoYearSss=if($period -eq 1){$combinedSss}else{($priorCombinedSss+$combinedSss)/[decimal]2}
        $priorCombinedSss=$combinedSss
        $rows += [pscustomobject]@{
            Period=$period; Revenue=$revenue; KfcSales=$kfcSales; PhSales=$phSales; OtherSales=$otherSales
            Fees=$fees; Transactions=$transactions; OtherRevenue=$otherRevenue; CompanySales=$companySales
            OperatingProfit=$op; Interest=$interest; Tax=$tax; NCI=$nci; NetIncome=$netIncome
            DA=$da; Capex=$capex; WCInvestment=$wcInvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OpeningDebt=$openingDebtForRow; EndingDebt=$debtBalance
            FixedOther=$fixedOther; WorkingCapital=$wcBalance; InvestedCapital=$investedCapital
            Discount=$discount; PV=$pv; TotalStores=$totalStores; NetGrowth=$netGrowth; Drawdown=$drawdown
            CumFranchisePct=$cumFranchisePct; SystemSales=$systemSales; SystemCagr=$systemCagr
            TwoYearSss=$twoYearSss; RestaurantMargin=$restaurantMargin
            PrefinOwnerCashMargin=(($ownerCash-$netBorrowing)/$revenue)
            Delivery=[decimal]$Config.DeliveryMix[$index]; Channel=[decimal]$Config.ChannelCause[$index]
            Closure=[decimal]$Config.ClosureRatio[$index]; Payback=[decimal]$Config.Payback[$index]
            CapitalRetrench=[decimal]$Config.CapitalRetrench[$index]
            PhMargin=[decimal]$Config.PhRestMargin[$index]; OpMargin=($op/$revenue)
        }
    }

    $last=$rows[-1]; $g=[decimal]$Config.TerminalGrowth
    $termRevenue=$last.Revenue*([decimal]1+$g)
    $termOp=$termRevenue*$last.OpMargin
    $termInterest=$last.EndingDebt*[decimal]0.03
    $termPretax=$termOp-$termInterest
    $termTax=$termPretax*[decimal]$Config.TaxRate[9]
    $termNci=$termRevenue*[decimal]$Config.NciRatio[9]
    $termNI=$termPretax-$termTax-$termNci
    $termDA=$termRevenue*[decimal]$Config.DaRatio[9]
    $termCapex=$termRevenue*[decimal]$Config.CapexRatio[9]
    $termWC=if($CorrectTerminalWC){$last.WorkingCapital*$g}else{$termRevenue*[decimal]$Config.WcRatio[9]}
    $termNetInvestment=$termCapex-$termDA+$termWC
    $termBorrowing=$useL*$termNetInvestment
    $termOwnerCash=$termNI+$termDA-$termCapex-$termWC+$termBorrowing
    $terminalValue=$termOwnerCash/([decimal]$r-$g)
    $pvExplicit=Sum-Dec @($rows | ForEach-Object {$_.PV})
    $pvTerminal=$terminalValue/$last.Discount
    $equityValue=$pvExplicit+$pvTerminal+[decimal]$excessAssets
    $perShare=$equityValue/[decimal]$shares

    $termNopat=$termOp*([decimal]1-[decimal]$Config.TaxRate[9])
    $reinvestmentRate=$termNetInvestment/$termNopat
    $impliedRonic=$g/$reinvestmentRate
    $deltaNopat=$termNopat-($last.OperatingProfit*([decimal]1-[decimal]$Config.TaxRate[9]))
    $balanceSheetRonic=$deltaNopat/$termNetInvestment

    # Downward bound if no terminal new-capital return above r were supported.
    $requiredNetInvestment=$termNopat*$g/[decimal]$r
    $hurdleOwnerCash=$termNI-([decimal]1-$useL)*$requiredNetInvestment
    $hurdleTv=$hurdleOwnerCash/([decimal]$r-$g)
    $hurdlePerShare=($pvExplicit+$hurdleTv/$last.Discount+[decimal]$excessAssets)/[decimal]$shares

    return [pscustomobject]@{
        Id=$Config.Id; Name=$Config.Name; Probability=[decimal]$Config.Probability; Rows=$rows
        L=$useL; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; EquityValue=$equityValue; PerShare=$perShare
        TerminalRevenue=$termRevenue; TerminalWC=$termWC; TerminalNetInvestment=$termNetInvestment
        TerminalOwnerCash=$termOwnerCash; TerminalNopat=$termNopat; ReinvestmentRate=$reinvestmentRate
        ImpliedRonic=$impliedRonic; BalanceSheetRonic=$balanceSheetRonic; HurdlePerShare=$hurdlePerShare
    }
}

function Get-NoFadeValue([object]$model, [object]$config) {
    $p5=$model.Rows[4]
    $growth=$p5.Revenue/$model.Rows[3].Revenue-[decimal]1
    $opRatio=$p5.OperatingProfit/$p5.Revenue
    $daRatio=$p5.DA/$p5.Revenue; $capexRatio=$p5.Capex/$p5.Revenue; $wcRatio=$p5.WCInvestment/$p5.Revenue
    $taxRate=[decimal]$config.TaxRate[4]; $nciRatio=[decimal]$config.NciRatio[4]
    $pv=Sum-Dec @($model.Rows[0..4] | ForEach-Object {$_.PV})
    $df=$p5.Discount; $revenue=$p5.Revenue; $debtBalance=$p5.EndingDebt
    for($period=6;$period -le 10;$period++) {
        $revenue*=([decimal]1+$growth)
        $op=$revenue*$opRatio; $interest=$debtBalance*[decimal]0.03; $pretax=$op-$interest
        $tax=if($pretax -gt 0){$pretax*$taxRate}else{[decimal]0};$nci=$revenue*$nciRatio
        $ni=$pretax-$tax-$nci;$da=$revenue*$daRatio;$capex=$revenue*$capexRatio;$wc=$revenue*$wcRatio
        $investment=$capex-$da+$wc;$borrowing=$model.L*$investment;$ocf=$ni+$da-$capex-$wc+$borrowing
        $debtBalance+=$borrowing;$df*=([decimal]1+[decimal]$r);$pv+=$ocf/$df
    }
    $g=[decimal]$config.TerminalGrowth;$termRevenue=$revenue*([decimal]1+$g)
    $op=$termRevenue*$opRatio;$interest=$debtBalance*[decimal]0.03;$pretax=$op-$interest
    $tax=if($pretax -gt 0){$pretax*$taxRate}else{[decimal]0};$nci=$termRevenue*$nciRatio
    $ni=$pretax-$tax-$nci;$da=$termRevenue*$daRatio;$capex=$termRevenue*$capexRatio;$wc=$termRevenue*$wcRatio
    $investment=$capex-$da+$wc;$borrowing=$model.L*$investment;$ocf=$ni+$da-$capex-$wc+$borrowing
    return ($pv+($ocf/([decimal]$r-$g))/$df+[decimal]$excessAssets)/[decimal]$shares
}

$variants = [ordered]@{
    Base = @{P1=$false;PH=$false;Growth=$false;CashMargin=$false;Capital=$false;TermWC=$false}
    R1 = @{P1=$true;PH=$false;Growth=$false;CashMargin=$false;Capital=$false;TermWC=$false}
    R2 = @{P1=$true;PH=$true;Growth=$false;CashMargin=$false;Capital=$false;TermWC=$false}
    R3 = @{P1=$true;PH=$true;Growth=$true;CashMargin=$false;Capital=$false;TermWC=$false}
    R4 = @{P1=$true;PH=$true;Growth=$true;CashMargin=$true;Capital=$false;TermWC=$false}
    R5 = @{P1=$true;PH=$true;Growth=$true;CashMargin=$true;Capital=$true;TermWC=$false}
    R6 = @{P1=$true;PH=$true;Growth=$true;CashMargin=$true;Capital=$true;TermWC=$true}
}
$results=[ordered]@{}
foreach($variant in $variants.GetEnumerator()) {
    $models=@()
    foreach($config in $configs) {
        $v=$variant.Value
        $models += Invoke-IndependentModel $config $v.P1 $v.PH $v.Growth $v.CashMargin $v.Capital $v.TermWC
    }
    $results[$variant.Key]=$models
}

$o5=[decimal]0
$probabilities=[ordered]@{O1=[decimal]0.33;O2=[decimal]0.41;O3=[decimal]0.15;O4=[decimal]0.09;O5=[decimal]0.02}
$probabilityTotal=[decimal]0
foreach($entry in $probabilities.GetEnumerator()){$probabilityTotal += [decimal]$entry.Value}
Write-Output ("CHECKS|r={0}|Probability_total={1}" -f ([decimal]$treasury10y+[decimal]$impliedErp),$probabilityTotal)
if([math]::Abs([double]($probabilityTotal-[decimal]1)) -gt 0.000000001){throw 'Probability total failed'}

Write-Output "`nVARIANT_VALUES"
foreach($name in $variants.Keys) {
    $weighted=[decimal]0
    $line=@($name)
    foreach($model in $results[$name]) {$weighted += $model.Probability*$model.PerShare; $line+=(F2 $model.PerShare)}
    $weighted += $probabilities.O5*$o5
    $line+=(F2 $o5);$line+=(F2 $weighted)
    Write-Output ($line -join '|')
}

Write-Output "`nINCREMENTAL_EFFECTS"
$variantNames=@('Base','R1','R2','R3','R4','R5','R6')
for($i=1;$i -lt $variantNames.Count;$i++) {
    $before=$results[$variantNames[$i-1]]; $after=$results[$variantNames[$i]]
    $weightedEffect=[decimal]0;$line=@($variantNames[$i])
    for($j=0;$j -lt $before.Count;$j++) {
        $effect=$after[$j].PerShare-$before[$j].PerShare
        $weightedEffect+=$after[$j].Probability*$effect
        $line+=(F2 $effect)
    }
    $line+=(F2 0);$line+=(F2 $weightedEffect)
    Write-Output ($line -join '|')
}

Write-Output "`nFINAL_RECOMPUTATION_DETAILS"
foreach($model in $results.R5) {
    $p1=$model.Rows[0];$p5=$model.Rows[4];$p10=$model.Rows[9]
    Write-Output ("{0}|P1_rev={1}|P1_NI={2}|P1_DA={3}|P1_capex={4}|P1_WC={5}|P1_NB={6}|P1_OCF={7}|P5_rev={8}|P10_rev={9}|P10_IC={10}|P10_debt={11}|Term_rev={12}|Term_WC={13}|Term_netinv={14}|Term_OCF={15}|Reinv_rate={16}|RONIC={17}|BS_RONIC={18}|PV_explicit={19}|PV_terminal={20}|Equity={21}|Per_share={22}|Hurdle_per_share={23}" -f $model.Id,(F2 $p1.Revenue),(F2 $p1.NetIncome),(F2 $p1.DA),(F2 $p1.Capex),(F2 $p1.WCInvestment),(F2 $p1.NetBorrowing),(F2 $p1.OwnerCash),(F2 $p5.Revenue),(F2 $p10.Revenue),(F2 $p10.InvestedCapital),(F2 $p10.EndingDebt),(F2 $model.TerminalRevenue),(F2 $model.TerminalWC),(F2 $model.TerminalNetInvestment),(F2 $model.TerminalOwnerCash),(Pct $model.ReinvestmentRate),(Pct $model.ImpliedRonic),(Pct $model.BalanceSheetRonic),(F2 $model.PVExplicit),(F2 $model.PVTerminal),(F2 $model.EquityValue),(F2 $model.PerShare),(F2 $model.HurdlePerShare))
    Write-Output ("{0}_P1_BRIDGE|NI={1}|DA={2}|Capex={3}|WC={4}|Other=0.00|NetBorrowing={5}|OwnerCash={6}" -f $model.Id,(F2 $p1.NetIncome),(F2 $p1.DA),(F2 $p1.Capex),(F2 $p1.WCInvestment),(F2 $p1.NetBorrowing),(F2 $p1.OwnerCash))
}

Write-Output "`nCORRECTED_NO_FADE_SENSITIVITY"
foreach($model in $results.R5) {
    $config=$configs | Where-Object {$_.Id -eq $model.Id}
    $noFade=Get-NoFadeValue $model $config
    Write-Output ("{0}|Corrected={1}|Hold_P5_ratios={2}|Effect={3}" -f $model.Id,(F2 $model.PerShare),(F2 $noFade),(F2 ($noFade-$model.PerShare)))
}

Write-Output "`nFINAL_ANNUAL_SCHEDULES"
foreach($model in $results.R5) {
    Write-Output ("OUTCOME|{0}|{1}" -f $model.Id,$model.Name)
    Write-Output 'P|Revenue|OP|Interest|Tax|NCI|NI_common|DA|Capex|WC_investment|Net_borrowing|Owner_cash|Working_capital|Invested_capital|Ending_debt|PV'
    foreach($x in $model.Rows) {
        Write-Output ("{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}" -f $x.Period,(F2 $x.Revenue),(F2 $x.OperatingProfit),(F2 $x.Interest),(F2 $x.Tax),(F2 $x.NCI),(F2 $x.NetIncome),(F2 $x.DA),(F2 $x.Capex),(F2 $x.WCInvestment),(F2 $x.NetBorrowing),(F2 $x.OwnerCash),(F2 $x.WorkingCapital),(F2 $x.InvestedCapital),(F2 $x.EndingDebt),(F2 $x.PV))
    }
}

Write-Output "`nPARTITION_RETEST"
foreach($model in $results.R5) {
    $config=$configs | Where-Object {$_.Id -eq $model.Id}
    $platformPrior=$false; $retrenchPrior=$false
    foreach($x in $model.Rows) {
        $platformRaw=($x.Period -ge 2 -and $x.Delivery -ge [decimal]0.50 -and $x.Channel -eq 1 -and ($x.RestaurantMargin -le [decimal]0.15 -or $x.PrefinOwnerCashMargin -le [decimal]0.045))
        $platformPersistent=($platformRaw -and $platformPrior)
        $retreatSignal=($x.Drawdown -ge [decimal]0.05 -or ($x.NetGrowth -le [decimal]0.01 -and $x.Closure -ge [decimal]0.005) -or $x.Payback -gt [decimal]4 -or ($x.TwoYearSss -le [decimal]-0.02 -and $x.CapitalRetrench -eq 1))
        $weakCash=($x.PrefinOwnerCashMargin -le [decimal]0.05 -or $x.OpMargin -le [decimal]0.095)
        $retrenchRaw=($x.Period -ge 3 -and $retreatSignal -and $weakCash -and $x.Channel -eq 0)
        $retrenchPersistent=($retrenchRaw -and $retrenchPrior)
        $flywheel=$false
        if($x.Period -eq 5) {
            $avgOcf=($model.Rows[2].PrefinOwnerCashMargin+$model.Rows[3].PrefinOwnerCashMargin+$model.Rows[4].PrefinOwnerCashMargin)/[decimal]3
            $phPass=(($model.Rows[2].PhMargin -ge [decimal]0.165 -and $model.Rows[3].PhMargin -ge [decimal]0.165) -or ($model.Rows[2].PhMargin -ge [decimal]0.165 -and $model.Rows[4].PhMargin -ge [decimal]0.165) -or ($model.Rows[3].PhMargin -ge [decimal]0.165 -and $model.Rows[4].PhMargin -ge [decimal]0.165))
            $flywheel=($x.TotalStores -ge [decimal]30000 -and $x.SystemCagr -ge [decimal]0.05 -and $x.CumFranchisePct -ge [decimal]0.35 -and $x.OpMargin -ge [decimal]0.115 -and $phPass -and $avgOcf -ge [decimal]0.07)
        }
        if($platformPersistent -or $retrenchPersistent -or $flywheel -or $x.Period -in @(5,10)) {
            Write-Output ("{0}|P{1}|platform_raw={2}|platform_persistent={3}|retrench_raw={4}|retrench_persistent={5}|flywheel={6}|stores={7}|system_CAGR={8}|franchise_add_pct={9}|restaurant_margin={10}|prefin_OCF_margin={11}" -f $model.Id,$x.Period,[int]$platformRaw,[int]$platformPersistent,[int]$retrenchRaw,[int]$retrenchPersistent,[int]$flywheel,(F2 $x.TotalStores),(Pct $x.SystemCagr),(Pct $x.CumFranchisePct),(Pct $x.RestaurantMargin),(Pct $x.PrefinOwnerCashMargin))
        }
        $platformPrior=$platformRaw; $retrenchPrior=$retrenchRaw
    }
}

Write-Output "`nROLL_FORWARD_CHECKS"
foreach($model in $results.R5) {
    $sumInvestment=Sum-Dec @($model.Rows | ForEach-Object {$_.NetInvestment})
    $sumBorrowing=Sum-Dec @($model.Rows | ForEach-Object {$_.NetBorrowing})
    $icDifference=$model.Rows[-1].InvestedCapital-($correctInvestedCapital+$sumInvestment)
    $debtDifference=$model.Rows[-1].EndingDebt-([decimal]$openingDebt+$sumBorrowing)
    Write-Output ("{0}|IC_difference={1}|Debt_difference={2}" -f $model.Id,$icDifference,$debtDifference)
}
