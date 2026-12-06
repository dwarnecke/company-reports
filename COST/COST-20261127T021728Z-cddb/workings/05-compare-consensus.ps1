# COST compare-stage consensus rebasing, gap decomposition and method bridges.
# Reuses the corrected refute-stage schedules; units are USD millions except
# per-share amounts and explicit rates.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---------- Inputs ----------
[decimal]$runShares = 443.603349
[decimal]$runR = 0.0926
[decimal]$runWeightedValue = 299.585878
[decimal]$specialDividendCommitted = 13300
[decimal]$specialDividendPerShare = 30
[decimal]$openingDebt = 7575
[decimal]$taxRate = 0.25

# QDD consensus as available on 2026-11-26. EPS is normalized/adjusted.
[decimal]$consRevenue2027 = 329894
[decimal]$consRevenue2028 = 355729
[decimal]$consRevenue2029 = 379938
[decimal]$consEPS2027 = 22.82
[decimal]$consEPS2028 = 25.07
[decimal]$consEPS2029 = 27.60

# Filed FY2026 seasonal weights used to place fiscal-year consensus onto the
# run's November-to-November annual periods.
[decimal]$revenueQ1Weight = 67307 / 303154
[decimal]$netIncomeQ1Weight = 2001 / 9226

# Outside-method inputs.
[decimal]$qsiWacc = 0.084
[decimal]$qsiTerminalGrowth = 0.025
[decimal]$qsiTerminalReturn = 0.15
[decimal]$morningstarWacc = 0.074
[decimal]$morningstarCurrentCostOfCapital = 0.070
[decimal]$morningstarShares = 444
[decimal]$trefisWacc = 0.067
[decimal]$trefisTerminalGrowth = 0.030
[decimal]$slateFinchDiscountRate = 0.097

# Small decimal/repeated-multiplication control: 1.10 squared must be 1.21.
[decimal]$knownControl = 1
foreach ($controlPeriod in 1..2) { $knownControl *= [decimal]1.10 }
if ($knownControl -ne [decimal]1.21) { throw 'Decimal multiplication control failed.' }

# Load the corrected scenario engine without displaying its own audit output.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

function Get-RebasedPeriod([decimal]$CurrentFY, [decimal]$NextFY, [decimal]$Weight) {
    return ((1-$Weight)*$CurrentFY)+($Weight*$NextFY)
}

function Copy-CaseWithTerminal {
    param([Parameter(Mandatory)]$Case,[decimal]$Growth,[decimal]$Return)
    $copy=$Case.PSObject.Copy()
    $copy.g=$Growth
    $copy.R=$Return
    $copy.Moat=$true
    return $copy
}

function Get-OwnerWeightedValue {
    param([decimal]$DiscountRate,[bool]$SetGrowth=$false,[decimal]$Growth=0,[bool]$SetReturn=$false,[decimal]$Return=0,[decimal]$ShareCount=$runShares)
    [decimal]$value=0
    foreach($case in $cases){
        $useCase=$case
        if($SetGrowth -or $SetReturn){
            [decimal]$useGrowth=if($SetGrowth){$Growth}else{[decimal]$case.g}
            [decimal]$useReturn=if($SetReturn){$Return}else{[decimal]$case.R}
            $useCase=Copy-CaseWithTerminal -Case $case -Growth $useGrowth -Return $useReturn
        }
        [decimal]$terminalR=if($SetReturn){$Return}elseif($case.Moat){[decimal]$case.R}else{$DiscountRate}
        $result=Invoke-IndependentValuation -Case $useCase -DiscountRate $DiscountRate -TerminalR $terminalR -SeasonalP1 $true -IncludeOtherReinvestment $true
        $value += [decimal]$case.Probability*([decimal]$result.EquityValue/$ShareCount)
    }
    return $value
}

function Get-FCFFWeightedValue {
    param([decimal]$DiscountRate,[decimal]$Growth,[decimal]$Return,[decimal]$ShareCount=$runShares)
    [decimal]$weighted=0
    foreach($case in $cases){
        $useCase=Copy-CaseWithTerminal -Case $case -Growth $Growth -Return $Return
        $levered=Invoke-IndependentValuation -Case $useCase -DiscountRate $DiscountRate -TerminalR $Return -SeasonalP1 $true -IncludeOtherReinvestment $true
        [decimal]$df=1
        [decimal]$factor=1/(1+$DiscountRate)
        [decimal]$explicitPV=0
        foreach($row in $levered.Rows){
            [decimal]$netInvestment=[decimal]$row.Capex-[decimal]$row.DA+[decimal]$row.WCI+[decimal]$row.OtherReinvestment
            [decimal]$fcff=([decimal]$row.EBIT*(1-$taxRate))-$netInvestment
            $df*=$factor
            $explicitPV+=$fcff*$df
        }
        $year10=$levered.Rows[9]
        [decimal]$revenue11=[decimal]$year10.Revenue*(1+$Growth)
        [decimal]$nopat11=$revenue11*[decimal]$useCase.OpMargin[9]*(1-$taxRate)
        [decimal]$investment11=($Growth/$Return)*$nopat11
        [decimal]$fcff11=$nopat11-$investment11
        [decimal]$terminalValue=$fcff11/($DiscountRate-$Growth)
        [decimal]$equityValue=$explicitPV+($terminalValue*$df)+1-$openingDebt
        $weighted += [decimal]$case.Probability*($equityValue/$ShareCount)
    }
    return $weighted
}

function Get-FCFFWeightedValueCaseTerms {
    param([decimal]$DiscountRate,[decimal]$ShareCount=$runShares)
    [decimal]$weighted=0
    foreach($case in $cases){
        [decimal]$growth=[decimal]$case.g
        [decimal]$return=if($case.Moat){[decimal]$case.R}else{$DiscountRate}
        $levered=Invoke-IndependentValuation -Case $case -DiscountRate $DiscountRate -TerminalR $return -SeasonalP1 $true -IncludeOtherReinvestment $true
        [decimal]$df=1
        [decimal]$factor=1/(1+$DiscountRate)
        [decimal]$explicitPV=0
        foreach($row in $levered.Rows){
            [decimal]$netInvestment=[decimal]$row.Capex-[decimal]$row.DA+[decimal]$row.WCI+[decimal]$row.OtherReinvestment
            [decimal]$fcff=([decimal]$row.EBIT*(1-$taxRate))-$netInvestment
            $df*=$factor
            $explicitPV+=$fcff*$df
        }
        $year10=$levered.Rows[9]
        [decimal]$revenue11=[decimal]$year10.Revenue*(1+$growth)
        [decimal]$nopat11=$revenue11*[decimal]$case.OpMargin[9]*(1-$taxRate)
        [decimal]$investment11=($growth/$return)*$nopat11
        [decimal]$fcff11=$nopat11-$investment11
        [decimal]$terminalValue=$fcff11/($DiscountRate-$growth)
        [decimal]$equityValue=$explicitPV+($terminalValue*$df)+1-$openingDebt
        $weighted += [decimal]$case.Probability*($equityValue/$ShareCount)
    }
    return $weighted
}

# ---------- Corrected operating schedules ----------
$results=@{}
foreach($case in $cases){
    $results[$case.Id]=Invoke-IndependentValuation -Case $case -SeasonalP1 $true -IncludeOtherReinvestment $true
}

[decimal]$goingConcernProbability=0.95
foreach($periodIndex in 0,1){
    [decimal]$pwRevenue=0; [decimal]$pwNI=0
    foreach($case in $cases){
        $pwRevenue += [decimal]$case.Probability*[decimal]$results[$case.Id].Rows[$periodIndex].Revenue
        $pwNI += [decimal]$case.Probability*[decimal]$results[$case.Id].Rows[$periodIndex].NI
    }
    $pwRevenue/=$goingConcernProbability
    $pwNI/=$goingConcernProbability
    $o2=$results['O2'].Rows[$periodIndex]
    Write-Output (("MODEL P{0}: PW conditional revenue={1:N3}; NI={2:N3}; EPS={3:N4}; O2 revenue={4:N3}; NI={5:N3}; EPS={6:N4}") -f ($periodIndex+1),$pwRevenue,$pwNI,($pwNI/$runShares),$o2.Revenue,$o2.NI,([decimal]$o2.NI/$runShares))
}

# ---------- Consensus rebase ----------
[decimal]$consNI2027=$consEPS2027*$runShares
[decimal]$consNI2028=$consEPS2028*$runShares
[decimal]$consNI2029=$consEPS2029*$runShares
[decimal]$consP1Revenue=Get-RebasedPeriod $consRevenue2027 $consRevenue2028 $revenueQ1Weight
[decimal]$consP2Revenue=Get-RebasedPeriod $consRevenue2028 $consRevenue2029 $revenueQ1Weight
[decimal]$consP1NI=Get-RebasedPeriod $consNI2027 $consNI2028 $netIncomeQ1Weight
[decimal]$consP2NI=Get-RebasedPeriod $consNI2028 $consNI2029 $netIncomeQ1Weight
Write-Output (("CONSENSUS weights: revenue={0:P6}; NI={1:P6}") -f $revenueQ1Weight,$netIncomeQ1Weight)
Write-Output (("CONSENSUS P1: revenue={0:N3}; NI={1:N3}; EPS={2:N4}") -f $consP1Revenue,$consP1NI,($consP1NI/$runShares))
Write-Output (("CONSENSUS P2: revenue={0:N3}; NI={1:N3}; EPS={2:N4}") -f $consP2Revenue,$consP2NI,($consP2NI/$runShares))

foreach($periodIndex in 0,1){
    $o2=$results['O2'].Rows[$periodIndex]
    [decimal]$consRevenue=if($periodIndex -eq 0){$consP1Revenue}else{$consP2Revenue}
    [decimal]$consNI=if($periodIndex -eq 0){$consP1NI}else{$consP2NI}
    [decimal]$gap=$consNI-[decimal]$o2.NI
    [decimal]$scale=($consRevenue-[decimal]$o2.Revenue)*([decimal]$o2.NI/[decimal]$o2.Revenue)
    [decimal]$marginResidual=$gap-$scale
    Write-Output (("GAP P{0}: total={1:N3}; scale={2:N3}; margin/basis residual={3:N3}; check={4:N9}") -f ($periodIndex+1),$gap,$scale,$marginResidual,($gap-$scale-$marginResidual))
}

# ---------- Sequential method bridges ----------
[decimal]$impliedDividendFromApproximateTotal=$specialDividendCommitted/$runShares
[decimal]$preDividendCashEffect=$specialDividendPerShare
Write-Output (("DIVIDEND CONTROL: exact declared/share={0:N6}; approximate total/run shares={1:N6}") -f $specialDividendPerShare,$impliedDividendFromApproximateTotal)
[decimal]$qsiRateValue=Get-OwnerWeightedValue -DiscountRate $qsiWacc
[decimal]$qsiGrowthValue=Get-OwnerWeightedValue -DiscountRate $qsiWacc -SetGrowth $true -Growth $qsiTerminalGrowth
[decimal]$qsiReturnValue=Get-OwnerWeightedValue -DiscountRate $qsiWacc -SetGrowth $true -Growth $qsiTerminalGrowth -SetReturn $true -Return $qsiTerminalReturn
[decimal]$qsiFCFFValue=Get-FCFFWeightedValue -DiscountRate $qsiWacc -Growth $qsiTerminalGrowth -Return $qsiTerminalReturn
Write-Output (("QSI bridge: start={0:N6}; pre-div cash effect={1:N6}; rate effect={2:N6}; growth effect={3:N6}; R effect={4:N6}; FCFF effect={5:N6}; bridged subtotal={6:N6}") -f $runWeightedValue,$preDividendCashEffect,($qsiRateValue-$runWeightedValue),($qsiGrowthValue-$qsiRateValue),($qsiReturnValue-$qsiGrowthValue),($qsiFCFFValue-$qsiReturnValue),($qsiFCFFValue+$preDividendCashEffect))

[decimal]$morningstarRateValue=Get-OwnerWeightedValue -DiscountRate $morningstarWacc
[decimal]$morningstarShareValue=Get-OwnerWeightedValue -DiscountRate $morningstarWacc -ShareCount $morningstarShares
Write-Output (("MORNINGSTAR disclosed-old-method bridge: rate effect={0:N6}; share effect={1:N6}; subtotal={2:N6}; year-20 fade not recomputable") -f ($morningstarRateValue-$runWeightedValue),($morningstarShareValue-$morningstarRateValue),$morningstarShareValue)

[decimal]$morningstarCurrentRateValue=Get-OwnerWeightedValue -DiscountRate $morningstarCurrentCostOfCapital
[decimal]$morningstarCurrentFCFFValue=Get-FCFFWeightedValueCaseTerms -DiscountRate $morningstarCurrentCostOfCapital
Write-Output (("MORNINGSTAR current-secondary-method bridge: pre-div cash effect={0:N6}; rate effect={1:N6}; FCFF effect={2:N6}; subtotal={3:N6}; 20-year excess-return period and operating forecast not recomputable") -f $preDividendCashEffect,($morningstarCurrentRateValue-$runWeightedValue),($morningstarCurrentFCFFValue-$morningstarCurrentRateValue),($morningstarCurrentFCFFValue+$preDividendCashEffect))

[decimal]$trefisRateValue=Get-OwnerWeightedValue -DiscountRate $trefisWacc
[decimal]$trefisGrowthValue=Get-OwnerWeightedValue -DiscountRate $trefisWacc -SetGrowth $true -Growth $trefisTerminalGrowth
Write-Output (("TREFIS bridge: rate effect={0:N6}; growth effect={1:N6}; subtotal={2:N6}; proprietary forecast and terminal R not recomputable") -f ($trefisRateValue-$runWeightedValue),($trefisGrowthValue-$trefisRateValue),$trefisGrowthValue)

[decimal]$slateFinchRateValue=Get-OwnerWeightedValue -DiscountRate $slateFinchDiscountRate
Write-Output (("SLATE FINCH bridge: rate effect={0:N6}; subtotal={1:N6}; historical cash-earnings scenarios not recomputable") -f ($slateFinchRateValue-$runWeightedValue),$slateFinchRateValue)
