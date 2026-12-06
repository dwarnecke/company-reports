$ErrorActionPreference = 'Stop'

# MarketScreener Projected Income Statement, retrieved 2026-11-30.
# USD millions. Quarterly order is Q4 FY26, Q1-Q4 FY27, Q1-Q3 FY28.
$outsideStatements = [ordered]@{
    Revenue = @{Quarterly=[decimal[]](4371,4498,4698,4854,5139,5277,5516,5723); FY28=[decimal]22778}
    Income = @{Quarterly=[decimal[]](447.8,480.2,453.7,583,644.2,707.1,715,879.2); FY28=[decimal]3334}
    Pretax = @{Quarterly=[decimal[]](600.1,674,566.3,756,835.3,874.5,873.7,1061); FY28=[decimal]4476}
}
$reportedRatios = @{FY26=[decimal]1.429; FY27=[decimal]2.098; FY28=[decimal]3.103}
$reportedConsensusIncome = @{FY26=[decimal]1500; FY27=[decimal]2255; FY28=[decimal]3334}

# Published outside conventions, used solely in separately printed diagnostics.
$morningstarApproxRate = [decimal]0.087
$morningstarLateGrowthProxy = [decimal]0.05
$morningstarLateGrowthYears = 3
$fundamentalyticsRate = [decimal]0.085
$fundamentalyticsGrowth = [decimal]0.025
$fundamentalyticsShares = [decimal]1038
$fundamentalyticsNetDebt = [decimal]2900
$mchRate = [decimal]0.095
$mchHorizon = 5
$mchShares = [decimal]1040
$mchNetDebt = [decimal]2853
$mchExit = [decimal]18
$mchGrowth = [decimal]0.025
$neymanRates = [decimal[]](0.067,0.102)
$neymanGrowths = [decimal[]](0.03,0.05)
$neymanExit = [decimal]12
$ifastMultiple = [decimal]24

$knownCheck = [decimal]100/([decimal]1.1*[decimal]1.1)
if ([math]::Round($knownCheck,2) -ne [decimal]82.64) { throw 'Decimal check failed.' }

# Reuse the independently verified R2/R3 implementation, never the outside forecasts.
$null = . (Join-Path $PSScriptRoot '04-refute-audit.ps1')
$verified = [ordered]@{}
foreach($scenario in @('A','B','C')) { $verified[$scenario] = Rebuild-Scenario $scenario $r $true $true }
$goingProbability = $probabilities.A + $probabilities.B + $probabilities.C

function Get-Rebased([decimal[]]$quarters,[decimal]$fy28) {
    $q4fy28 = $fy28 - $quarters[5] - $quarters[6] - $quarters[7]
    $p1 = $quarters[0]/3 + $quarters[1] + $quarters[2] + $quarters[3] + $quarters[4]*2/3
    $p2 = $quarters[4]/3 + $quarters[5] + $quarters[6] + $quarters[7] + $q4fy28*2/3
    return [decimal[]]($p1,$p2,$q4fy28)
}

function Show-Comparable([string]$label,[decimal]$sales,[decimal]$income) {
    '{0} Sales {1:F4}, Net income {2:F4}, EPS {3:F6}' -f $label,$sales,$income,($income/$shares)
}

$rebasedRevenue = Get-Rebased $outsideStatements.Revenue.Quarterly $outsideStatements.Revenue.FY28
$rebasedNet = Get-Rebased $outsideStatements.Income.Quarterly $outsideStatements.Income.FY28
$rebasedPretax = Get-Rebased $outsideStatements.Pretax.Quarterly $outsideStatements.Pretax.FY28
"FY28 Q4 residual revenue={0:F3}; NI={1:F3}; EBT={2:F3}" -f $rebasedRevenue[2],$rebasedNet[2],$rebasedPretax[2]
foreach ($year in @('FY26','FY27','FY28')) {
    "{0} vendor reported NI/EPS implied shares={1:F3}; re-denominated EPS={2:F4}" -f $year, `
        ($reportedConsensusIncome[$year]/$reportedRatios[$year]),($reportedConsensusIncome[$year]/$shares)
}
for ($periodIndex=0; $periodIndex -le 1; $periodIndex++) {
    $expectedRevenue = [decimal]0
    $expectedIncome = [decimal]0
    foreach ($id in $verified.Keys) {
        $row = $verified[$id].Rows[$periodIndex]
        $expectedRevenue += $probabilities[$id]*$row.Revenue
        $expectedIncome += $probabilities[$id]*$row.NI
        Show-Comparable "P$($periodIndex+1) $id" $row.Revenue $row.NI
    }
    Show-Comparable "P$($periodIndex+1) continuing contribution" $expectedRevenue $expectedIncome
    Show-Comparable "P$($periodIndex+1) conditional weighted" ($expectedRevenue/$goingProbability) ($expectedIncome/$goingProbability)
    Show-Comparable "P$($periodIndex+1) consensus" $rebasedRevenue[$periodIndex] $rebasedNet[$periodIndex]
    $central = $verified.A.Rows[$periodIndex]
    $gap = $rebasedNet[$periodIndex]-$central.NI
    $scale = ($rebasedRevenue[$periodIndex]-$central.Revenue)*($central.NI/$central.Revenue)
    $taxBasisProxy = $rebasedNet[$periodIndex]-$rebasedPretax[$periodIndex]*(1-$taxRate)
    "Net gap={0:F4}; scale={1:F4}; total non-scale gap={2:F4}; consensus EBT={3:F4}; tax rate convention proxy={4:F4}; non-scale after tax proxy={5:F4}" -f `
        $gap,$scale,($gap-$scale),$rebasedPretax[$periodIndex],$taxBasisProxy,($gap-$scale-$taxBasisProxy)
}
$decemberSeveranceAfterTax = $q4Revenue*[decimal]0.01/3*(1-$taxRate)
"Model December severance normalization after tax={0:F4}." -f $decemberSeveranceAfterTax

function Get-BridgeValue([decimal]$discount,[int]$horizon,[string]$cashBasis,[string]$terminalForm,
    [decimal]$shareBasis,[decimal]$equityBridge,[decimal]$growthOverride=[decimal]-1,[decimal]$exitMultiple=[decimal]0,
    [bool]$excessReturnsEnd=$false,[int]$lateGrowthYears=0,[decimal]$lateGrowth=[decimal]0) {
    $weightedBridge = [decimal]0
    foreach ($id in $verified.Keys) {
        $flows = $verified[$id].Rows
        $last = $flows[$horizon-1]
        $pv = [decimal]0
        $discountFactor = [decimal]1
        for ($j=0; $j -lt $horizon; $j++) {
            $f = $flows[$j]
            $cash = $f.Owner
            if ($cashBasis -eq 'firm') { $cash = $f.Owner + $f.Interest*(1-$taxRate) - $f.Borrowing }
            $discountFactor *= 1+$discount
            $pv += $cash/$discountFactor
        }
        $g = $longGrowth[$id]
        if ($growthOverride -ge 0) { $g=$growthOverride }
        if ($discount -le $g) { throw 'Discount rate must exceed terminal growth.' }
        $returnOnNew = $verified[$id].R
        if ($excessReturnsEnd) { $returnOnNew=$discount }
        $terminalEBIT = $last.EBIT
        if ($lateGrowthYears -gt 0) {
            $lastExplicitGrowth = $last.Revenue/$flows[$horizon-2].Revenue-1
            $growth = ($lastExplicitGrowth+$lateGrowth)/2
            for ($j=0; $j -le $lateGrowthYears; $j++) {
                $terminalEBIT *= 1+$growth
                $discountFactor *= 1+$discount
                $periodNopat = $terminalEBIT*(1-$taxRate)
                $pv += ($periodNopat-$periodNopat*$growth/$returnOnNew)/$discountFactor
                $growth = $lateGrowth
            }
        }
        $nopat = $terminalEBIT*(1+$g)*(1-$taxRate)
        $newInvestment = $nopat*$g/$returnOnNew
        $terminalCash = $nopat-$newInvestment
        if ($cashBasis -eq 'owner') {
            $terminalInterest = Get-Coupon $last.Debt ($valuationDate.AddYears($horizon)) ($valuationDate.AddYears($horizon+1)) $couponReset[$id] $true
            $terminalCash += $newInvestment*$debtShare-$terminalInterest*(1-$taxRate)
        }
        $terminal = $terminalCash/($discount-$g)
        switch ($terminalForm) {
            'fcf-multiple' { $terminal = ($last.Owner+$last.Interest*(1-$taxRate)-$last.Borrowing)*$exitMultiple }
            'ebitda-multiple' { $terminal = ($last.EBIT+$last.DA)*$exitMultiple }
            'last-fcf-growth' { $terminal = ($last.Owner+$last.Interest*(1-$taxRate)-$last.Borrowing)*(1+$g)/($discount-$g) }
        }
        $perShare = [math]::Max([decimal]0,($pv+$terminal/$discountFactor+$equityBridge)/$shareBasis)
        $weightedBridge += $perShare*$probabilities[$id]
    }
    # D retains the zero recovery already established in Refute.
    return $weightedBridge
}

function Show-Bridge([string]$name,[decimal]$before,[decimal]$after) {
    '{0}: value={1:F6}, effect={2:F6}' -f $name,$after,($after-$before)
}

$modelBase = Get-BridgeValue $r 10 'owner' 'return-based' $shares $excess
Verify-Near $modelBase $finalTotal 'Compare base against Refute'
$ownNetCashOverlay = $excess-$opening.Debt
$firmBase = Get-BridgeValue $r 10 'firm' 'return-based' $shares $ownNetCashOverlay
Show-Bridge 'Morningstar enterprise cash flow at run rate proxy' $modelBase $firmBase
$morningRate = Get-BridgeValue $morningstarApproxRate 10 'firm' 'return-based' $shares $ownNetCashOverlay
Show-Bridge 'Morningstar approximate WACC via attributed profile' $firmBase $morningRate
$morningNoExcess = Get-BridgeValue $morningstarApproxRate 10 'firm' 'return-based' $shares $ownNetCashOverlay -excessReturnsEnd $true
Show-Bridge 'Morningstar Phase III R at WACC from P11 proxy' $morningRate $morningNoExcess
$morningGrowthWindow = Get-BridgeValue $morningstarApproxRate 10 'firm' 'return-based' $shares $ownNetCashOverlay `
    -excessReturnsEnd $true -lateGrowthYears $morningstarLateGrowthYears -lateGrowth $morningstarLateGrowthProxy
Show-Bridge 'Morningstar late 2030s growth window proxy' $morningNoExcess $morningGrowthWindow

Show-Bridge 'Fundamentalytics enterprise cash flow at run rate' $modelBase $firmBase
$fundRate = Get-BridgeValue $fundamentalyticsRate 10 'firm' 'return-based' $shares $ownNetCashOverlay
Show-Bridge 'Fundamentalytics 8.5 percent rate' $firmBase $fundRate
$fundGrowth = Get-BridgeValue $fundamentalyticsRate 10 'firm' 'return-based' $shares $ownNetCashOverlay -growthOverride $fundamentalyticsGrowth
Show-Bridge 'Fundamentalytics 2.5 percent terminal growth' $fundRate $fundGrowth
$fundTerminal = Get-BridgeValue $fundamentalyticsRate 10 'firm' 'last-fcf-growth' $shares $ownNetCashOverlay -growthOverride $fundamentalyticsGrowth
Show-Bridge 'Fundamentalytics direct year-ten cash-flow growth' $fundGrowth $fundTerminal
$fundShares = Get-BridgeValue $fundamentalyticsRate 10 'firm' 'last-fcf-growth' $fundamentalyticsShares $ownNetCashOverlay -growthOverride $fundamentalyticsGrowth
Show-Bridge 'Fundamentalytics published 1038m share basis' $fundTerminal $fundShares
$fundCash = Get-BridgeValue $fundamentalyticsRate 10 'firm' 'last-fcf-growth' $fundamentalyticsShares (-$fundamentalyticsNetDebt) -growthOverride $fundamentalyticsGrowth
Show-Bridge 'Fundamentalytics published minus 2900m net cash' $fundShares $fundCash

$m1 = Get-BridgeValue $mchRate 10 'owner' 'return-based' $shares $excess
Show-Bridge 'MCH 9.5 percent rate' $modelBase $m1
$m2 = Get-BridgeValue $mchRate 10 'firm' 'return-based' $shares $ownNetCashOverlay
Show-Bridge 'MCH enterprise cash flow' $m1 $m2
$m3 = Get-BridgeValue $mchRate $mchHorizon 'firm' 'return-based' $shares $ownNetCashOverlay
Show-Bridge 'MCH horizon five' $m2 $m3
$m4 = Get-BridgeValue $mchRate $mchHorizon 'firm' 'return-based' $mchShares $ownNetCashOverlay
Show-Bridge 'MCH opening shares 1040m' $m3 $m4
$m5 = Get-BridgeValue $mchRate $mchHorizon 'firm' 'return-based' $mchShares (-$mchNetDebt)
Show-Bridge 'MCH June net debt bridge' $m4 $m5
$m6 = Get-BridgeValue $mchRate $mchHorizon 'firm' 'fcf-multiple' $mchShares (-$mchNetDebt) -exitMultiple $mchExit
Show-Bridge 'MCH 18x year-five firm cash' $m5 $m6
$mg1 = Get-BridgeValue $mchRate $mchHorizon 'firm' 'return-based' $mchShares (-$mchNetDebt) -growthOverride $mchGrowth
Show-Bridge 'MCH Gordon branch 2.5 percent growth' $m5 $mg1
$mg2 = Get-BridgeValue $mchRate $mchHorizon 'firm' 'last-fcf-growth' $mchShares (-$mchNetDebt) -growthOverride $mchGrowth
Show-Bridge 'MCH Gordon branch direct year-five FCF growth' $mg1 $mg2

Show-Bridge 'Neyman enterprise cash flow at run rate' $modelBase $firmBase
foreach ($nRate in $neymanRates) {
    $rateValue = Get-BridgeValue $nRate 10 'firm' 'return-based' $shares $ownNetCashOverlay
    Show-Bridge "Neyman rate endpoint $nRate" $firmBase $rateValue
    foreach ($nGrowth in $neymanGrowths) {
        $rangeValue = Get-BridgeValue $nRate 10 'firm' 'return-based' $shares $ownNetCashOverlay -growthOverride $nGrowth
        Show-Bridge "Neyman growth endpoint $nGrowth at $nRate" $rateValue $rangeValue
    }
}
$neyFive = Get-BridgeValue $r 5 'firm' 'return-based' $shares $ownNetCashOverlay
Show-Bridge 'Neyman five-year horizon at run rate' $firmBase $neyFive
$neyFiveMultiple = Get-BridgeValue $r 5 'firm' 'ebitda-multiple' $shares $ownNetCashOverlay -exitMultiple $neymanExit
Show-Bridge 'Neyman 12x EBITDA at year five' $neyFive $neyFiveMultiple
$neyTenMultiple = Get-BridgeValue $r 10 'firm' 'ebitda-multiple' $shares $ownNetCashOverlay -exitMultiple $neymanExit
Show-Bridge 'Neyman 12x EBITDA at year ten' $firmBase $neyTenMultiple

$peBridge = [decimal]0
foreach ($id in $verified.Keys) {
    $calendarIncome = ($verified[$id].Rows[1].NI*11+$verified[$id].Rows[2].NI)/12
    $peBridge += [math]::Max([decimal]0,$calendarIncome/$shares*$ifastMultiple)*$probabilities[$id]
}
Show-Bridge 'iFAST 24x CY28 on this run earnings basis' $modelBase $peBridge
