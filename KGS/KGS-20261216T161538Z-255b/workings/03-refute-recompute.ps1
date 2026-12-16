param([switch]$Export)
$ErrorActionPreference = 'Stop'

# USD millions, millions of common shares and compression HP, and power MW.
$rate = [decimal]0.0484 + [decimal]0.0462
$growth = [decimal]0.03
$bookTaxRate = [decimal]0.25
$latestBasic = [decimal]101.377475
$weightedBasic = [decimal]101.273
$weightedDiluted = [decimal]102.191
$shares = $latestBasic + $weightedDiluted - $weightedBasic
$probability = [ordered]@{ A=0.45; B=0.30; C=0.15; D=0.08; E=0.02 }
$scenarioName = [ordered]@{ A='Grid Handoff'; B='Lasting Baseload'; C='Compression Displacement'; D='Baseload Amid Displacement'; E='Funding Restructuring' }
$target = @{ A=@(2100,2650); B=@(2750,4050); C=@(1650,1850); D=@(2300,3250) }

# Filing inputs and FY2026 fourth-quarter case, reconstructed without importing a forecast schedule.
$fiscalYearRevenue = [decimal]1308.100
$nineMonth2025Revenue = [decimal]975.229
$nineMonth2026Revenue = [decimal]1138.671
$ttmRevenue = $fiscalYearRevenue + $nineMonth2026Revenue - $nineMonth2025Revenue
$q4Revenue = @(325,37,31)
$q4Depreciation = [decimal]76
$q4Intangible = [decimal]4.994
$q4CashCapex = [decimal]215
$minimumCash = [decimal]40
$sepCash = [decimal]86.949
$sepDebt = [decimal]2817.476 + [decimal]47.386
$sepEquity = [decimal]2198.558
$debtFraction = $sepDebt / ($sepDebt + $sepEquity - ($sepCash - $minimumCash))
$elapsed = [decimal]77/92
$dividend = $latestBasic * [decimal]0.51
$draw = $minimumCash - ($sepCash + $elapsed * ([decimal]170 - $q4CashCapex) - $dividend)
$beginDebt = $sepDebt + $draw
$beginPlant = [decimal]4049.228 + [decimal]46.362 - 65 + $elapsed * ($q4CashCapex - $q4Depreciation + $q4Intangible)
$beginIntangible = [decimal]184.746 - $elapsed * $q4Intangible
$beginCapPay = [decimal]58.7
$beginWC = ([decimal]291.946 + [decimal]113.033 + [decimal]14.197 + [decimal]20.887) - ([decimal]128.944 + [decimal]161.744 - [decimal]77.998 - [decimal]7.605 - $beginCapPay + [decimal]110.879)
$otherAssets = [decimal]747.507 + [decimal]24.214 + [decimal]19.155 + [decimal]14.804
$otherLiabilities = [decimal]31.751 + [decimal]77.998 + [decimal]1.977

# Inputs are transcribed independently from the stated case assumptions and driver arrays.
$retained = @(
    @(4.69,4.79,4.81,4.95,5.25,5.55,5.95,6.40,6.74,6.87),
    @(.977,.978,.885,.914,.959,.959,.950,.945,.943,.940),
    @(24.55,25.35,23.50,24.80,26.50,27.10,27.40,27.50,27.00,27.10),
    @(360,370,330,345,352,375,405,423,438,453)
)
$displaced = @(
    @(4.69,4.79,4.81,4.88,4.90,4.95,5.03,5.16,5.38,5.44),
    @(.977,.978,.885,.861,.840,.840,.850,.860,.874,.878),
    @(24.55,25.35,23.50,23.10,23.20,23.27,23.37,23.51,23.55,23.62),
    @(360,370,330,335,342,343,345,347,349,351)
)
$bridge = @(
    @(630,875,1110,1170,860,805,800,805,820,840),
    @(.89,.89,.88,.83,.73,.75,.77,.80,.82,.83),
    @(442,450,453,447,417,415,414,415,418,421)
)
$baseload = @(
    @(630,1030,1510,1920,2190,2650,3080,3470,3810,4000),
    @(.89,.90,.90,.90,.91,.91,.90,.90,.89,.91),
    @(442,460,465,467,466,461,454,450,444,442)
)
$jobSize = @(.420,.427,.427,.430,.430,.431,.433,.435,.436,.440)
$amort = @(19.976,19.976,18.685,16.714,15.7,15.5,15.3,15.2,14.9,14.5)

function CeilingBelow([decimal]$a,[decimal]$b) { if ($a -lt $b) { return $a }; return $b }
function Nonnegative([decimal]$a) { if ($a -lt 0) { return [decimal]0 }; return $a }

function Get-CashPaths([string]$id,[bool]$noBorrow,[bool]$holdFade,[bool]$correctDates) {
    $weak = $id -in @('C','D')
    $c = $retained
    if ($weak) { $c = $displaced }
    $p = $bridge
    if ($id -in @('B','D')) { $p = $baseload }
    $oldHP = [decimal]4.63; $oldMW = [decimal]425
    $oldActiveHP = [decimal]4.54; $oldActiveMW = [decimal]390
    $oldC = [decimal]$q4Revenue[0]*365/92; $oldP = [decimal]$q4Revenue[1]*365/92; $oldO = [decimal]$q4Revenue[2]*365/92
    $oldAmort = $q4Intangible*365/92
    $plant=$beginPlant; $intang=$beginIntangible; $debt=$beginDebt; $wcPrior=$beginWC; $capitalPayPrior=$beginCapPay
    $depositsPrior=[decimal]65; $deferredTax=[decimal]178.899; $fedNol=[decimal]1700; $stateNol=[decimal]125; $interestLosses=[decimal]375
    $equity=$minimumCash+$plant+$intang+$wcPrior+$depositsPrior+$otherAssets-$debt-$capitalPayPrior-$deferredTax-$otherLiabilities
    $wage=[decimal]1; $capitalPrice=[decimal]1
    foreach ($n in 0..9) {
        $y = $n+1
        $days=[decimal]365
        if ($correctDates -and [datetime]::IsLeapYear(2027+$n)) { $days=366 }
        $installedHP=[decimal]$c[0][$n]; $installedMW=[decimal]$p[0][$n]/[decimal]$p[1][$n]
        $calActiveHP=$installedHP*[decimal]$c[1][$n]; $calActiveMW=[decimal]$p[0][$n]
        $calC=$calActiveHP*[decimal]$c[2][$n]*12; $calP=$calActiveMW*[decimal]$p[2][$n]/1000; $calO=[decimal]$c[3][$n]*[decimal]$jobSize[$n]
        $currentWeight=($days-15)/$days; $previousWeight=15/$days
        if ($correctDates -and $y -gt 1) {
            $previousDays=[decimal]365
            if ([datetime]::IsLeapYear(2026+$n)) { $previousDays=366 }
            $previousWeight=15/$previousDays
        }
        $comp=$calC*$currentWeight+$oldC*$previousWeight
        $power=$calP*$currentWeight+$oldP*$previousWeight
        $other=$calO*$currentWeight+$oldO*$previousWeight
        $sales=$comp+$power+$other
        $activeHP=$calActiveHP*$currentWeight+$oldActiveHP*(1-$currentWeight)
        $activeMW=$calActiveMW*$currentWeight+$oldActiveMW*(1-$currentWeight)
        $wage*=[decimal]1.018; $capitalPrice*=[decimal]1.02
        $network=(56+(Nonnegative ($installedHP-$activeHP))*26+(Nonnegative ($installedHP-[decimal]4.6))*12)*$wage
        $pressure=[decimal]0
        if ($y -ge 6) { $pressure=($y-5)*[decimal]1.25 }
        if ($weak -and $y -ge 4) { $pressure+=[decimal]5.5 }
        $compCost=$activeHP*(72*$wage+$pressure)+$network
        $powerCost=$activeMW*[decimal]0.125*$wage+(Nonnegative ($installedMW-$activeMW))*[decimal]0.125+5+$power*[decimal]0.03
        $otherCost=$other*[decimal]0.87
        if ($y -eq 3 -or ($weak -and $y -ge 4)) { $otherCost=$other*[decimal]0.885 }
        $overhead=82*$wage+$sales*[decimal]0.03
        $sbc=14*$wage+$sales*[decimal]0.01
        $capComp=(Nonnegative ($installedHP-$oldHP))*1175+$oldHP*[decimal]0.023*1175+$installedHP*[decimal]18.5
        $capPower=(Nonnegative ($installedMW-$oldMW))*[decimal]1.4+$oldMW*([decimal]0.043*[decimal]1.4+[decimal]0.026)
        $build=($capComp+$capPower+27)*$capitalPrice+$sales*[decimal]0.008
        if ($y -eq 1) { $build=$build*350/365+$q4CashCapex*15/92 }
        $capitalPay=$build*[decimal]0.075
        $cashCapex=$build+$capitalPayPrior-$capitalPay
        $amortization=CeilingBelow $intang ([decimal]$amort[$n]*$currentWeight+$oldAmort*$previousWeight)
        $tangibleDep=$plant*[decimal]0.063+$build*[decimal]0.021
        $dep=$amortization+$tangibleDep
        $ebit=$sales-$compCost-$powerCost-$otherCost-$overhead-$sbc-$dep
        $ar=($comp*59+$power*66+$other*72)/365
        $inventory=($installedHP*[decimal]20.5+$installedMW*[decimal]0.039)*$capitalPrice
        $contracts=$other*[decimal]0.09+$power*[decimal]0.03
        $prepaids=$sales*[decimal]0.014
        $opPay=($compCost+$powerCost+$otherCost)*[decimal]0.175+$overhead*[decimal]0.19+$comp*[decimal]0.058+$power*[decimal]0.065+$other*[decimal]0.055
        $wcNext=$ar+$inventory+$contracts+$prepaids-$opPay
        if ($y -eq 2) { $startRatios=@(($ebit/$sales),($cashCapex/$sales),($dep/$sales),($wcNext/$sales)) }
        if ($holdFade -and $y -gt 2) {
            $ebit=$sales*$startRatios[0]; $cashCapex=$sales*$startRatios[1]; $dep=$sales*$startRatios[2]; $wcNext=$sales*$startRatios[3]
            $tangibleDep=$dep-$amortization; $build=$cashCapex+$capitalPay-$capitalPayPrior
        }
        $futureMW=$installedMW*(1+$growth)
        if ($y -lt 10) { $futureMW=[decimal]$p[0][$y]/[decimal]$p[1][$y] }
        $depositNext=16+(Nonnegative ($futureMW-$installedMW))*[decimal]1.40*$capitalPrice*[decimal]0.23
        $costOfDebt=[decimal]0.063
        if ($y -ge 5) { $costOfDebt=[decimal]0.068; if ($weak) { $costOfDebt=[decimal]0.072 } }
        $interest=$debt*$costOfDebt
        $taxBefore=$ebit-$interest
        $currentInterest=CeilingBelow $interest (Nonnegative (($ebit+$dep)*[decimal]0.30))
        $carriedInterestUsed=CeilingBelow $interestLosses (Nonnegative (($ebit+$dep)*[decimal]0.30-$currentInterest))
        $interestLosses+=$interest-$currentInterest-$carriedInterestUsed
        $federalIncome=$ebit-$currentInterest-$carriedInterestUsed-[decimal]0.35*($build-$tangibleDep)
        $federalNolUsed=CeilingBelow $fedNol ((Nonnegative $federalIncome)*[decimal]0.80)
        $fedNol+=$(Nonnegative (-$federalIncome))-$federalNolUsed
        $stateInc=Nonnegative $taxBefore
        $stateNolUsed=CeilingBelow $stateNol ($stateInc/2)
        $stateNol-=$stateNolUsed
        $taxCash=(Nonnegative ($federalIncome-$federalNolUsed))*[decimal]0.21+($stateInc-$stateNolUsed)*[decimal]0.035
        $wcUse=$wcNext-$wcPrior; $depositUse=$depositNext-$depositsPrior
        $investment=$cashCapex-$dep+$wcUse+$depositUse
        $borrow=CeilingBelow ($debtFraction*$investment) ([decimal]4.75*($ebit+$dep)-$debt)
        if ($noBorrow) { $borrow=[decimal]0 }
        $settlement=[decimal]0
        if ($y -eq 1) { $settlement=[decimal]2.400016 }
        $bookIncome=$taxBefore*(1-$bookTaxRate)
        $ownerIncome=$taxBefore-$taxCash
        $fcfe=$ownerIncome-$investment+$borrow-$settlement
        $debt+=$borrow; $plant+=$build-$tangibleDep; $intang-=$amortization
        $deferredTax+=$taxBefore*$bookTaxRate-$taxCash; $equity+=$bookIncome-$settlement-$fcfe
        $assetTotal=$minimumCash+$plant+$intang+$wcNext+$opPay+$depositNext+$otherAssets
        $liabEquity=$debt+$capitalPay+$deferredTax+$otherLiabilities+$opPay+$equity
        if ([math]::Abs($assetTotal-$liabEquity) -gt [decimal]0.000001) { throw "Balance failure: $id / $y" }
        [pscustomobject]@{
            ID=$id; P=$y; C=$comp; Power=$power; Other=$other; Revenue=$sales; EBIT=$ebit; Margin=$ebit/$sales
            DirectComp=$compCost; DirectPower=$powerCost; DirectOther=$otherCost; SBC=$sbc; Interest=$interest; Tax=$taxCash
            NI=$bookIncome; GAAPBridgedNI=$bookIncome-$settlement; OwnerNet=$ownerIncome; DA=$dep; Capex=$cashCapex; WCUse=$wcUse; OtherUse=$depositUse
            Borrow=$borrow; FCFE=$fcfe; BookDebt=$debt; Rate=$costOfDebt; NOL=$fedNol; InterestLosses=$interestLosses
            Assets=$assetTotal; LiabEquity=$liabEquity; Equity=$equity; WC=$wcNext; Plant=$plant
        }
        $oldHP=$installedHP; $oldMW=$installedMW; $oldActiveHP=$calActiveHP; $oldActiveMW=$calActiveMW
        $oldC=$calC; $oldP=$calP; $oldO=$calO; $oldAmort=[decimal]$amort[$n]
        $wcPrior=$wcNext; $capitalPayPrior=$capitalPay; $depositsPrior=$depositNext
    }
}

function Invoke-IndependentValue([string]$id,[decimal]$r,[bool]$financeFix,[bool]$dateFix,[bool]$noBorrow=$false,[bool]$holdFade=$false,[bool]$terminalTaxFix=$false) {
    [decimal]$factor=1
    if ($id -eq 'E') {
        foreach ($j in 1..4) { $factor*=1+$r }
        $deficiency=[decimal]4800*[decimal]0.54+180+40-3500-160
        return [pscustomobject]@{ ID=$id; Raw=$deficiency/$factor/$shares; Value=[decimal]0; Rows=@() }
    }
    $forecast=@(Get-CashPaths $id $noBorrow $holdFade $dateFix)
    [decimal]$pv=0
    foreach ($row in $forecast) { $factor*=1+$r; $present=$row.FCFE/$factor; $pv+=$present; $row | Add-Member -NotePropertyName PV -NotePropertyValue $present }
    $end=$forecast[9]
    $terminalEbit=$end.EBIT*(1+$growth)
    $nopat=$terminalEbit*(1-$bookTaxRate)
    $terminalInvest=$nopat*$growth/$r
    $terminalNewDebt=$debtFraction*$terminalInvest
    if ($noBorrow) { $terminalNewDebt=[decimal]0 }
    $yearOneTerminalInterest=$end.BookDebt*$end.Rate
    $fcfe11=$nopat-$yearOneTerminalInterest*(1-$bookTaxRate)-$terminalInvest+$terminalNewDebt
    $terminalGordon=$fcfe11/($r-$growth)
    $financeAdjustment=[decimal]0
    if ($financeFix) {
        # Preserve B11 = L * investment and first terminal opening debt. Interest on
        # the stock above or below B11/g is level; only the matched debt component grows.
        $levelInterest=($end.BookDebt-$terminalNewDebt/$growth)*$end.Rate*(1-$bookTaxRate)
        $financeAdjustment=$levelInterest*(1/($r-$growth)-1/$r)
        [decimal]$projectedDebt=$end.BookDebt
        [decimal]$borrowing=$terminalNewDebt
        [decimal]$beforeFinancing=($nopat-$terminalInvest)
        [decimal]$divisor=1
        [decimal]$longSum=0
        foreach ($period in 1..500) {
            $divisor*=1+$r
            $longSum+=($beforeFinancing+$borrowing-$projectedDebt*$end.Rate*(1-$bookTaxRate))/$divisor
            $projectedDebt+=$borrowing
            $borrowing*=1+$growth
            $beforeFinancing*=1+$growth
        }
        if ([math]::Abs(($terminalGordon+$financeAdjustment)-$longSum) -gt [decimal]0.000001) {
            throw "Reconciled terminal perpetuity fails direct debt roll: $id"
        }
    }
    $futureEbit=$terminalEbit; $futureDep=$end.DA*(1+$growth); $interest=$yearOneTerminalInterest
    $availableNol=$end.NOL; $availableCarry=$end.InterestLosses
    $tailDiscount=[decimal]1; $tailPV=[decimal]0; $tailDebt=$end.BookDebt; $newDebt=$terminalNewDebt
    $tailLimit=20
    if ($terminalTaxFix) { $tailLimit=60 }
    for ($j=1; $j -le $tailLimit; $j++) {
        if (!$terminalTaxFix -and $availableNol -le 0 -and $availableCarry -le 0) { break }
        $tailDiscount*=1+$r
        $deductionLimit=($futureEbit+$futureDep)*[decimal]0.30
        $disallowed=[decimal]0
        if ($terminalTaxFix) { $disallowed=Nonnegative ($interest-$deductionLimit) }
        $interestRoom=Nonnegative ($deductionLimit-$interest)
        if ($financeFix) { $interestRoom=CeilingBelow $interestRoom (Nonnegative ($futureEbit-$interest+$disallowed)) }
        $carry=CeilingBelow $availableCarry $interestRoom
        $usedNol=CeilingBelow $availableNol ((Nonnegative ($futureEbit-$interest+$disallowed-$carry))*[decimal]0.80)
        $availableCarry+=$disallowed-$carry; $availableNol-=$usedNol
        $tailPV+=($carry+$usedNol-$disallowed)*[decimal]0.21/$tailDiscount
        $futureEbit*=1+$growth; $futureDep*=1+$growth
        if ($financeFix) {
            $tailDebt+=$newDebt; $newDebt*=1+$growth; $interest=$tailDebt*$end.Rate
        } else { $interest*=1+$growth }
    }
    $value=($pv+($terminalGordon+$financeAdjustment+$tailPV)/$factor)/$shares
    return [pscustomobject]@{
        ID=$id; Raw=$value; Value=(Nonnegative $value); Rows=$forecast; TerminalEBIT=$terminalEbit; NOPAT=$nopat; Invest=$terminalInvest
        Borrow=$terminalNewDebt; TerminalInterest=$yearOneTerminalInterest; TerminalCF=$fcfe11; TV=$terminalGordon; FinancePV=$financeAdjustment/$factor
        TailTaxPV=$tailPV/$factor; ExplicitPV=$pv; PVTerminal=$terminalGordon/$factor; Discount=$factor; Equity=$value*$shares
    }
}

if (([decimal]1.10*[decimal]1.10) -ne [decimal]1.21) { throw 'Discount factor check failed' }
[decimal]$checkProbability=0
foreach ($id in $probability.Keys) { $checkProbability+=[decimal]$probability[$id] }
if ([math]::Abs($checkProbability-1) -gt [decimal]0.000000001) { throw 'Probabilities do not sum to one' }

$summary=foreach ($id in $probability.Keys) {
    $legacy=Invoke-IndependentValue $id $rate $false $false
    $f1=Invoke-IndependentValue $id $rate $true $false
    $f2=Invoke-IndependentValue $id $rate $true $true
    $final=Invoke-IndependentValue $id $rate $true $true $false $false $true
    [pscustomobject]@{
        ID=$id; Name=$scenarioName[$id]; Probability=$probability[$id]; Legacy=$legacy.Value; AfterF1=$f1.Value; AfterF2=$f2.Value; Final=$final.Value; Raw=$final.Raw
        LowR=(Invoke-IndependentValue $id ($rate-[decimal]0.01) $true $true $false $false $true).Value
        HighR=(Invoke-IndependentValue $id ($rate+[decimal]0.01) $true $true $false $false $true).Value
        NoBorrow=(Invoke-IndependentValue $id $rate $true $true $true $false $true).Value
        NoFade=(Invoke-IndependentValue $id $rate $true $true $false $true $true).Value
    }
}
$finalValues=foreach ($id in $probability.Keys) { Invoke-IndependentValue $id $rate $true $true $false $false $true }
$legacyValues=foreach ($id in $probability.Keys) { Invoke-IndependentValue $id $rate $false $false }
"History and opening: TTM sales $ttmRevenue, shares $shares, borrowing fraction $debtFraction, opening debt $beginDebt, working capital $beginWC"
$summary | Format-Table -AutoSize
[decimal]$oldWeighted=0; [decimal]$middleWeighted=0; [decimal]$f2Weighted=0; [decimal]$finalWeighted=0; [decimal]$printedWeighted=0
foreach ($item in $summary) {
    $p=[decimal]$item.Probability
    $oldWeighted+=$p*$item.Legacy; $middleWeighted+=$p*$item.AfterF1; $f2Weighted+=$p*$item.AfterF2; $finalWeighted+=$p*$item.Final
    $printedWeighted+=$p*[decimal]::Round($item.Final,2)
}
"Weighted old $oldWeighted; F1 $middleWeighted; F2 $f2Weighted; internal final $finalWeighted; from printed rows $printedWeighted; headline $([decimal]::Round($printedWeighted,2))"

if ($Export) {
    $summary | Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation
    $finalValues.Rows | Export-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv') -NoTypeInformation
    $finalValues | Select-Object -Property * -ExcludeProperty Rows | Export-Csv (Join-Path $PSScriptRoot '03-refute-terminal.csv') -NoTypeInformation
    $legacyValues.Rows | Export-Csv (Join-Path $PSScriptRoot '03-refute-reproduced.csv') -NoTypeInformation
}

