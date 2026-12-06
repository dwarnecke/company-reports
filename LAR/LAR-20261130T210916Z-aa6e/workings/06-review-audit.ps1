# Review uses the operating drivers and a separate cash-flow calculation.
# Amounts are USD millions, kt and USD thousands per tonne.
$ErrorActionPreference = 'Stop'
$shareCount = [decimal]173.1
$rate = [decimal]0.0493 + [decimal]0.0441
$growth = [decimal]0.02
$moatReturn = [decimal]0.11
$valuationDate = [datetime]'2026-11-30'
$exemptionDate = ([datetime]'2026-05-09').AddYears(3)
$duty = [decimal]0.0431
$jujuy = [decimal]0.448
$salta = [decimal]0.33 * [decimal]0.80
$parentDebt = [decimal]180
$septemberOldDebt = [decimal]258.750
$januaryOldDebt = [decimal]58.750
$collection = [decimal]13.692
$cashAfterEvents = [decimal]312.332 - [decimal]198.400 - [decimal]0.943 + $collection
$excess = $cashAfterEvents - [decimal]35 - $januaryOldDebt * (1 + [decimal]0.0175/2)
$parentWc = [decimal]57.461 + [decimal]0.748 - [decimal]60.002 - [decimal]6.196
$exarWc = [decimal]398.514 - [decimal]59.505 + [decimal]111.6 - [decimal]112.5
$exarDebt = [decimal]357.570 - [decimal]112.5
$exarUndrawn = [decimal]170 - [decimal]36
$saltaBook = [decimal]532.049 - [decimal]0.944 - [decimal]50.988
$fixedAssets = $jujuy * [decimal]1374.536 + [decimal]0.670 + [decimal]1.400 + $saltaBook
$fixedCashAndLiabilities = 35 + $jujuy * (30 - [decimal]175.002) - [decimal]0.247
$openingOperatingCapital = $fixedAssets + $parentWc + $jujuy*$exarWc + $fixedCashAndLiabilities
$leverage = ($septemberOldDebt+$parentDebt+$jujuy*$exarDebt) / $openingOperatingCapital
$larLoanSeptember = [decimal]295.995
$claimShare = $larLoanSeptember / [decimal]845.291
$grossLoan = ($larLoanSeptember-$collection)/$claimShare
$netClaimShare = $claimShare - $jujuy
$jemseBook = [decimal]8.674
$q4Production = [decimal]9.5
$q4Shipments = [decimal]10.488
$early2027Shipments = [decimal]35.9
$decemberPrice = [decimal]13
$decemberCost = [decimal]6.85
$early2027Price = [decimal]13.8
$early2027Cost = [decimal]6.95

# P1 cash and volume are built separately for the two December estimates.
$stage1Volumes = [decimal[]]@(0,39.5,40,40,40,40,40,40,40,40)
$damagedVolumes = [decimal[]]@(0,34,31,31,32,32,32,32,32,32)
$carbonatePrices = [decimal[]]@(0,14,14.7,15.2,15.45,15.5,15.5,15.6,15.912,16.23024)
$stage1CashCost = [decimal[]]@(0,7,7.03,7.08,7.13,7.27,7.42,7.60,7.752,7.90704)
$damageCost = [decimal[]]@(0,0.5,0.8,0.9,0.8,0.76,0.70,0.70,0.714,0.72828)
$stage1DAndA = [decimal[]]@(61,57,53,49,47,45,44,43,42,42.84)
$stage1Capex = [decimal[]]@(26,28,27,28,29,30,33,36,42,0)
$stage1SmallWorks = [decimal[]]@(8,7,0,0,0,0,0,0,0,0)
$damageCapex = [decimal[]]@(0,12,15,12,9,6,6,5,5,0)
$stage1VariableWc = [decimal[]]@(0.25,0.25,0.25,0.25,0.25,0.25,0.245,0.24,0.235,0.235)
$stage2Volumes = [decimal[]]@(0,3,9,16,30,40,44,45,45,45)
$stage2CashCost = [decimal[]]@(0,8.6,7.8,7.3,6.85,6.65,6.72,6.9,7.038,7.17876)
$stage2LaunchCost = [decimal[]]@(3,4,3,2,1,0,0,0,0,0)
$stage2Construction = [decimal[]]@(60,150,185,255,265,100,0,0,0,0)
$ppgVolumes = [decimal[]]@(0,0,0,0,0,15,34,45,49,49)
$ppgCashCost = [decimal[]]@(0,0,0,0,0,8.9,7.5,7.1,7.242,7.38684)
$ppgConstruction = [decimal[]]@(5,75,250,375,300,95,0,0,0,0)
$ppgInventory = [decimal[]]@(0,0,0,10,25,0,0,0,0,0)
$principalSchedule = [decimal[]]@(0,0,1.557,31.426,31.597,41.261,52.814,44.218,93.122,0)
$forecastIds = @('A','B','C','D','E','F')

# The historical figures below are in FY2025, 9M2026, 9M2025 order.
$exarSalesHistory = [decimal[]]@(271.467,526.797,179.942)
$exarEbitHistory = [decimal[]]@(1.379,280.969,-13.677)
$exarNetHistory = [decimal[]]@(-38.761,113.061,-69.951)
$parentCommonHistory = [decimal[]]@(-75.449,23.268,-75.711)
$parentOpCostHistory = [decimal[]]@(37.456,30.527,28.517)
$parentSbcHistory = [decimal[]]@(15.055,13.183,11.792)

# Expected results are used only after calculating forecasts and weights.
$expectedWeighted = [decimal[]]@(3.18445319,3.41595552,3.39946979,3.39946979,3.40109356,3.38905090,3.39152767)
$expectedFrozenBefore = [decimal[]]@(1.3392045,5.9202283,8.0613310,0.4271380,0.6547519)
$expectedFrozenAfter = [decimal[]]@(1.3429344,5.9239582,8.0655765,0.4306627,0.6584817)

function Power([decimal]$Base,[int]$Exponent) {
    $answer = [decimal]1
    for ($n=0; $n -lt $Exponent; $n++) { $answer *= $Base }
    $answer
}
function Nonnegative([decimal]$Amount) { [Math]::Max([decimal]0,$Amount) }
function Trailing([decimal[]]$Series) { $Series[0]+$Series[1]-$Series[2] }

function Calculate-Equity([string]$Id,[int]$Step,[decimal]$Discount,[string]$Stress) {
    if ($Id -eq 'F') {
        $recoveries = [decimal]75 + [decimal]0.15*($larLoanSeptember-$collection) + [decimal]0.12*[decimal]144.428 + [decimal]0.10*$saltaBook
        $claims = $parentDebt+$januaryOldDebt+55+12
        $raw = ($recoveries-$claims)/(1+$Discount)/$shareCount
        return [pscustomobject]@{Price=(Nonnegative $raw); Raw=$raw}
    }
    $doStage2 = $Id -in 'B','C'
    $doPpg = $Id -eq 'C'
    $damaged = $Id -eq 'D'
    $partnerReset = $Id -eq 'E'
    $noNew = $Stress -eq 'NoBorrow'
    $freeze = $Stress -eq 'Freeze'
    $returnOnNewCapital = $moatReturn
    if ($damaged) { $returnOnNewCapital=$Discount }
    $debtFraction = $leverage
    if ($noNew) { $debtFraction=[decimal]0 }

    $q4 = $q4Production
    if ($Step -ge 6) { $q4=$q4Shipments }
    $decQty = $q4 / 3
    $firstQty = $decQty + $early2027Shipments
    $firstSales = $decQty*$decemberPrice + $early2027Shipments*$early2027Price
    $firstCost = $decQty*$decemberCost + $early2027Shipments*$early2027Cost

    $projectDebtJ = $exarDebt
    $projectDebtS = [decimal]0
    $shareholderLoan = $grossLoan
    $jemse = $jemseBook
    $arrears = [decimal]0
    $capitalizedWork = $fixedAssets
    $additionalBuildFunding = [decimal]0
    $priorWcJ = $exarWc
    $priorWcS = [decimal]0
    $priorWcGroup = $jujuy*$exarWc+$parentWc
    $equity = $openingOperatingCapital + $netClaimShare*$grossLoan + $jemseBook - $parentDebt - $jujuy*$exarDebt
    $lossJ = [decimal]0
    $lossS = [decimal]0
    $explicitPv = [decimal]0
    $discountFactor = [decimal]1
    $records = @()

    for ($period=1; $period -le 10; $period++) {
        $i=$period-1
        $end=$valuationDate.AddYears($period)
        $inflation=Power (1+$growth) $i
        $price=$carbonatePrices[$i]
        $v1=$stage1Volumes[$i]
        $c1=$stage1Capex[$i]
        $d1=$stage1DAndA[$i]
        $cost1=$stage1CashCost[$i]
        if ($damaged) {
            $v1=$damagedVolumes[$i]
            if ($i -gt 0) { $d1=$d1*$v1/$stage1Volumes[$i] }
            $c1+=$damageCapex[$i]
            $cost1+=$damageCost[$i]
        } elseif (!$doStage2) { $c1+=$stage1SmallWorks[$i] }
        $sales1=$v1*$price
        $expense1=$v1*$cost1
        if ($period -eq 1) {
            $price=$firstSales/$firstQty
            $sales1=$firstSales
            $expense1=$firstCost
        }
        $ebit1=$sales1-$expense1-$d1
        $sales2=[decimal]0; $d2=[decimal]0; $c2=[decimal]0; $ebit2=[decimal]0
        if ($doStage2) {
            $qty=$stage2Volumes[$i]
            $sales2=$qty*$price
            $d2=$qty*[decimal]0.75*$inflation
            $c2=$stage2Construction[$i]+$qty*[decimal]0.60*$inflation
            $ebit2=$sales2-$qty*$stage2CashCost[$i]-$stage2LaunchCost[$i]-$d2
            if ($Step -ge 1 -and $end -ge $exemptionDate) {
                $start=$end.AddYears(-1).AddDays(1)
                $firstExemptDay=[datetime]::new([Math]::Max($start.Ticks,$exemptionDate.Ticks))
                $fraction=([decimal](1+($end-$firstExemptDay).Days))/([decimal](1+($end-$start).Days))
                $ebit2+=$sales2*$duty*$fraction
            }
        }
        $sales3=[decimal]0; $d3=[decimal]0; $c3=[decimal]0; $ebit3=[decimal]0
        if ($doPpg) {
            $qty=$ppgVolumes[$i]
            $sales3=$qty*$price
            $d3=$qty*[decimal]0.70*$inflation
            $c3=$ppgConstruction[$i]+$qty*[decimal]0.41*$inflation
            $ebit3=$sales3-$qty*$ppgCashCost[$i]-$d3
        }
        $holdDA=[decimal]0.30*$inflation
        $holdExpense=([decimal]22.7+[decimal]14+[decimal]0.3)*$inflation
        if (!$doPpg) { $holdExpense+=[decimal]1.5*$inflation }
        if ($period -ge 3 -and $damaged) { $holdExpense-=10*$inflation }
        if ($period -ge 3 -and $partnerReset) { $holdExpense-=3*$inflation }
        $salesGroup=$jujuy*($sales1+$sales2)+$salta*$sales3
        $wcJ=180*$inflation+$sales1*$stage1VariableWc[$i]+$sales2*[decimal]0.24
        $wcS=$sales3*[decimal]0.24
        if ($doPpg) { $wcS+=$ppgInventory[$i] }
        $wcHold=$parentWc
        if ($period -eq 8) {
            $freezeData=@($salesGroup,$ebit1,$ebit2,$ebit3,$d1,$d2,$d3,$c1,$c2,$c3,$holdDA,$holdExpense,$wcJ,$wcS)
        }
        if ($freeze -and $period -gt 8) {
            $scale=$salesGroup/$freezeData[0]
            $ebit1=$freezeData[1]*$scale; $ebit2=$freezeData[2]*$scale; $ebit3=$freezeData[3]*$scale
            $d1=$freezeData[4]*$scale; $d2=$freezeData[5]*$scale; $d3=$freezeData[6]*$scale
            $c1=$freezeData[7]*$scale; $c2=$freezeData[8]*$scale; $c3=$freezeData[9]*$scale
            $holdDA=$freezeData[10]*$scale; $holdExpense=$freezeData[11]*$scale
            $wcJ=$freezeData[12]*$scale; $wcS=$freezeData[13]*$scale
            if ($Step -ge 3) { $wcHold=$parentWc*$scale }
        }
        $wcGroup=$jujuy*$wcJ+$salta*$wcS+$wcHold
        $wcChange=$wcGroup-$priorWcGroup
        $groupDA=$jujuy*($d1+$d2)+$salta*$d3+$holdDA
        $groupEbit=$jujuy*($ebit1+$ebit2)+$salta*$ebit3-$holdExpense
        $nopat=$groupEbit-$jujuy*([decimal]0.35*(Nonnegative $ebit1)+[decimal]0.25*(Nonnegative $ebit2))-$salta*[decimal]0.25*(Nonnegative $ebit3)
        if ($period -eq 10 -and !$freeze) {
            $groupTarget=$groupDA-$wcChange+$nopat*$growth/$returnOnNewCapital
            $c1=Nonnegative (($groupTarget-$jujuy*$c2-$salta*$c3-$holdDA)/$jujuy)
        }
        $groupCapex=$jujuy*($c1+$c2)+$salta*$c3+$holdDA
        $netSpendJ=$c1+$c2-$d1-$d2+$wcJ-$priorWcJ
        $netSpendS=$c3-$d3+$wcS-$priorWcS

        $drawJ=[decimal]0; $drawS=[decimal]0
        if (!$noNew) {
            $headroom=Nonnegative ($exarDebt+$exarUndrawn-$projectDebtJ)
            if ($damaged -or $partnerReset) { $headroom=[decimal]0 }
            $drawJ=[Math]::Min($headroom,[Math]::Max(-$projectDebtJ,$netSpendJ*$debtFraction))
            if ($doPpg -and $period -le 6) { $drawS=[Math]::Min(330-$projectDebtS,[decimal]0.30*(Nonnegative $netSpendS)) }
            if ($doPpg -and $period -ge 8) { $drawS=-$projectDebtS*[decimal]0.10 }
        }
        $interestHold=$parentDebt*[decimal]0.04
        if ($period -ge 7) { $interestHold=$parentDebt*[decimal]0.08 }
        $interestJ=$projectDebtJ*[decimal]0.07
        $interestS=$projectDebtS*[decimal]0.08
        $legacyInterest=$shareholderLoan*[decimal]0.086
        $taxable2=$ebit2
        $taxable3=$ebit3-$interestS
        if ($Step -ge 4) {
            $taxable2-=$lossJ; $taxable3-=$lossS
            $lossJ=Nonnegative (-$taxable2); $lossS=Nonnegative (-$taxable3)
        }
        $tax1=[decimal]0.35*(Nonnegative ($ebit1-$interestJ-$legacyInterest))
        $tax2=[decimal]0.25*(Nonnegative $taxable2)
        $tax3=[decimal]0.25*(Nonnegative $taxable3)
        $available=Nonnegative ($ebit1+$ebit2-$interestJ-$tax1-$tax2-$netSpendJ+$drawJ)
        $legacyInterestPaid=[Math]::Min($available,$legacyInterest)
        $cashForPrincipal=$available-$legacyInterestPaid
        $arrears+=$principalSchedule[$i]*($larLoanSeptember-$collection)/$larLoanSeptember/$claimShare
        $principalPaid=[Math]::Min($shareholderLoan,[Math]::Min($cashForPrincipal,[Math]::Max($arrears,[decimal]0.30*$cashForPrincipal)))
        $arrears=Nonnegative ($arrears-$principalPaid)
        $exarDividend=Nonnegative ($cashForPrincipal-$principalPaid)
        $loanChange=$legacyInterest-$legacyInterestPaid-$principalPaid
        $jemseReceipt=[decimal]0
        if ($period -ge 4 -and !$damaged -and !$partnerReset) { $jemseReceipt=[Math]::Min($jemse,[decimal]1.5) }
        if ($period -ge 7 -and ($damaged -or $partnerReset)) { $jemseReceipt=[Math]::Min($jemse,[decimal]0.75) }
        if ($Step -ge 5) { $jemseReceipt=[Math]::Min($jemseReceipt,$exarDividend*[decimal]0.085*[decimal]0.49/3) }
        $capitalCall=[decimal]0
        if ($doStage2) { $capitalCall=([decimal]0.49-$jujuy)*$stage2Construction[$i] }
        $otherInvestment=$netClaimShare*$loanChange+$capitalCall-$jemseReceipt
        $whtJ=[decimal]0.07
        $whtS=[decimal]0.07
        if ($doStage2 -and $period -ge 8) { $whtJ-=[decimal]0.035*$sales2/($sales1+$sales2) }
        if ($doPpg -and $period -ge 9) { $whtS=[decimal]0.035 }
        $saltaDividend=Nonnegative ($ebit3-$interestS-$tax3-$netSpendS+$drawS)
        $withholding=$jujuy*$whtJ*$exarDividend+$salta*$whtS*$saltaDividend
        $concession=[decimal]0
        if ($partnerReset -and $period -ge 3) { $concession=[decimal]0.18*$jujuy*(Nonnegative ($ebit1-$interestJ-$tax1)) }
        $ownerNI=$groupEbit-$interestHold-$jujuy*($interestJ+$tax1+$tax2)-$salta*($interestS+$tax3)+$legacyInterest*$netClaimShare-$withholding-$concession
        $newDebt=$jujuy*$drawJ+$salta*$drawS
        $fcfe=$ownerNI-($groupCapex-$groupDA+$wcChange+$otherInvestment)+$newDebt
        $discountFactor*=1+$Discount
        $explicitPv+=$fcfe/$discountFactor

        $equity+=$ownerNI-$fcfe
        $capitalizedWork+=$groupCapex-$groupDA
        $projectDebtJ+=$drawJ; $projectDebtS+=$drawS
        $shareholderLoan+=$loanChange; $jemse-=$jemseReceipt; $additionalBuildFunding+=$capitalCall
        $operatingCapital=$capitalizedWork+$wcGroup+$fixedCashAndLiabilities+$netClaimShare*$shareholderLoan+$jemse+$additionalBuildFunding
        $finDebt=$parentDebt+$jujuy*$projectDebtJ+$salta*$projectDebtS
        if ([Math]::Abs($operatingCapital-$finDebt-$equity) -gt [decimal]0.00000001) {
            throw "Balance check failed for $Id period $period step $Step test $Stress."
        }
        $records += [pscustomobject]@{End=$end; Sales=$salesGroup; NetIncome=$ownerNI; Fcfe=$fcfe; Tax2=$tax2; Tax3=$tax3; Jemse=$jemseReceipt; Wc=$wcGroup; Capex=$groupCapex; DAndA=$groupDA; Ebit=$groupEbit; Equity=$equity}
        $priorWcJ=$wcJ; $priorWcS=$wcS; $priorWcGroup=$wcGroup
    }
    $tNopat=$nopat*(1+$growth)
    $investment=$tNopat*$growth/$returnOnNewCapital
    if ($freeze) {
        $terminalWcBase=$wcGroup-$parentWc
        if ($Step -ge 3) { $terminalWcBase=$wcGroup }
        $investment=($groupCapex-$groupDA)*(1+$growth)+$terminalWcBase*$growth
    }
    $t1=$ebit1*(1+$growth)-$projectDebtJ*[decimal]0.07
    $t2=$ebit2*(1+$growth)
    $t3=$ebit3*(1+$growth)-$projectDebtS*[decimal]0.08
    $netJ=$jujuy*($t1+$t2-[decimal]0.35*(Nonnegative $t1)-[decimal]0.25*(Nonnegative $t2))
    $netS=$salta*($t3-[decimal]0.25*(Nonnegative $t3))
    $deduction=$investment
    if ($Step -ge 2) { $deduction*=(1-$debtFraction) }
    $jujuyAllocation=$jujuy*($sales1+$sales2)/$salesGroup
    $tWht=$whtJ*(Nonnegative ($netJ-(Nonnegative ($deduction*$jujuyAllocation))))
    $tWht+=$whtS*(Nonnegative ($netS-(Nonnegative ($deduction*(1-$jujuyAllocation)))))
    $tNi=$netJ+$netS-$interestHold-$holdExpense*(1+$growth)-$tWht
    if ($partnerReset) { $tNi-=[decimal]0.18*(Nonnegative $netJ) }
    $tFcfe=$tNi-(1-$debtFraction)*$investment
    $terminal=$tFcfe/($Discount-$growth)
    $residual=[decimal]0.65*$shareholderLoan*$netClaimShare
    $raw=($excess+$explicitPv+($terminal+$residual)/$discountFactor)/$shareCount
    [pscustomobject]@{Price=(Nonnegative $raw); Raw=$raw; Records=$records; Nopat11=$tNopat; Investment11=$investment; Fcfe11=$tFcfe; Terminal=$terminal; ExplicitPv=$explicitPv; LegacyPv=$residual/$discountFactor}
}

function Read-OutcomeTable([string]$Path) {
    $inside=$false
    foreach ($line in Get-Content -Encoding UTF8 -LiteralPath $Path) {
        if ($line -match '^## Outcome table') { $inside=$true; continue }
        if ($inside -and $line -match '^## ') { break }
        if ($inside -and $line -match '^\| ([A-F]) \| (.*?) \| ([0-9.]+) \| \$([0-9.]+) \|') {
            [pscustomobject]@{Id=$Matches[1]; Name=$Matches[2]; Probability=[decimal]$Matches[3]; Price=[decimal]$Matches[4]}
        }
    }
}

function Read-ChangeTable([string]$Path) {
    $inside=$false
    foreach ($line in Get-Content -Encoding UTF8 -LiteralPath $Path) {
        if ($line -match '^## Change log') { $inside=$true; continue }
        if ($inside -and $line -match '^## ') { break }
        if ($inside -and $line -match '^\| ([RC][1-6]) \| ([A-F]) \| ([0-9.]+) \S+ ([0-9.]+) \| \$([0-9.]+) \S+ \$([0-9.]+) \|') {
            [pscustomobject]@{Finding=$Matches[1]; Id=$Matches[2]; OldP=[decimal]$Matches[3]; NewP=[decimal]$Matches[4]; OldV=[decimal]$Matches[5]; NewV=[decimal]$Matches[6]}
        }
    }
}

function Read-SensitivityTable([string]$Path) {
    $inside=$false
    foreach ($line in Get-Content -Encoding UTF8 -LiteralPath $Path) {
        if ($line -match '^## Sensitivities') { $inside=$true; continue }
        if ($inside -and $line -match '^## ') { break }
        if ($inside -and $line -match '^\| ([A-F]) \| \$([0-9.]+) \| \$([0-9.]+) \| \$([0-9.]+) \| \$([0-9.]+) \|') {
            [pscustomobject]@{Id=$Matches[1]; Low=[decimal]$Matches[2]; High=[decimal]$Matches[3]; NoBorrow=[decimal]$Matches[4]; Freeze=[decimal]$Matches[5]}
        }
    }
}

if ((Power ([decimal]1.10) 2) -ne [decimal]1.21) { throw 'Known decimal discount-factor check failed.' }
$runRoot=Split-Path -Parent $PSScriptRoot
$refuteFile=Join-Path $runRoot '04-refute.md'
$compareFile=Join-Path $runRoot '05-compare.md'
$refuteTable=@(Read-OutcomeTable $refuteFile)
$compareTable=@(Read-OutcomeTable $compareFile)
if ($refuteTable.Count -ne 6 -or $compareTable.Count -ne 6) { throw 'The recorded outcome table has missing rows.' }
$results=@{}
$weighted=[decimal[]]@(0,0,0,0,0,0,0)
$printedWeight=[decimal]0; $sumP=[decimal]0
for ($i=0; $i -lt $forecastIds.Count; $i++) {
    $id=$forecastIds[$i]
    $refute=$refuteTable[$i]; $compare=$compareTable[$i]
    if ($compare.Id -ne $id -or $refute.Id -ne $id -or !$compare.Name -or $compare.Name -ne $refute.Name) { throw "Invalid outcome label for $id." }
    $p=$compare.Probability
    if ($p -ne $refute.Probability -or $p % [decimal]0.05 -ne 0) { throw "Invalid probability for $id." }
    $sumP+=$p
    for ($step=0; $step -le 6; $step++) {
        $run=Calculate-Equity $id $step $rate 'Base'
        $results["$id/$step"]=$run
        $weighted[$step]+=$p*$run.Price
    }
    $baseline=$results["$id/5"]; $final=$results["$id/6"]
    if ([Math]::Round($baseline.Price,4) -ne $refute.Price -or [Math]::Round($final.Price,4) -ne $compare.Price) { throw "Prior tables differ for $id." }
    $printedWeight+=$p*[Math]::Round($final.Price,2)
    if ($id -eq 'F') {
        'F raw={0:F8}; floored={1:F8}' -f $final.Raw,$final.Price
        continue
    }

    $originalFrozen=Calculate-Equity $id 2 $rate 'Freeze'
    $revisedFrozen=Calculate-Equity $id 3 $rate 'Freeze'
    if ([Math]::Round($originalFrozen.Price,7) -ne $expectedFrozenBefore[$i] -or [Math]::Round($revisedFrozen.Price,7) -ne $expectedFrozenAfter[$i]) { throw "R3 differs for $id." }
    'OUTCOME {0} refute={1:F8}; compare={2:F8}; P1 FCFE={3:F6}; P11 NOPAT={4:F6}; P11 investment={5:F6}; undiscounted terminal={6:F6}; PV annual={7:F6}; PV legacy={8:F6}' -f $id,$baseline.Price,$final.Price,$final.Records[0].Fcfe,$final.Nopat11,$final.Investment11,$final.Terminal,$final.ExplicitPv,$final.LegacyPv
}
if ([Math]::Abs(1-$sumP) -gt [decimal]0.000000001) { throw 'Probabilities do not total one.' }
for ($step=0; $step -le 6; $step++) {
    if ([Math]::Round($weighted[$step],8) -ne $expectedWeighted[$step]) { throw "Weighted result differs at step $step." }
    if ($step -gt 0) { 'STEP {0}: value={1:F8}; change={2:+0.00000000;-0.00000000;0}' -f $step,$weighted[$step],($weighted[$step]-$weighted[$step-1]) }
}

$refuteChanges=@(Read-ChangeTable $refuteFile)
$compareChanges=@(Read-ChangeTable $compareFile)
$checksets=@(
    @{Stage=5; Changes=$refuteChanges; Sensitivities=@(Read-SensitivityTable $refuteFile)},
    @{Stage=6; Changes=$compareChanges; Sensitivities=@(Read-SensitivityTable $compareFile)}
)
foreach ($set in $checksets) {
    $table=$set.Sensitivities
    foreach ($row in $table) {
        $down=Calculate-Equity $row.Id $set.Stage ($rate-[decimal]0.01) 'Base'
        $up=Calculate-Equity $row.Id $set.Stage ($rate+[decimal]0.01) 'Base'
        $cash=Calculate-Equity $row.Id $set.Stage $rate 'NoBorrow'
        $held=Calculate-Equity $row.Id $set.Stage $rate 'Freeze'
        if ([Math]::Round($down.Price,4) -ne $row.Low -or [Math]::Round($up.Price,4) -ne $row.High -or [Math]::Round($cash.Price,4) -ne $row.NoBorrow -or [Math]::Round($held.Price,4) -ne $row.Freeze) {
            throw "Sensitivity differs for $($row.Id) in stage $($set.Stage)."
        }
    }
    foreach ($row in $set.Changes) {
        $id=$row.Id
        $position=[int]($row.Finding.Substring(1))
        if ($row.Finding -eq 'R3') {
            $previous=(Calculate-Equity $id 2 $rate 'Freeze').Price
            $after=(Calculate-Equity $id 3 $rate 'Freeze').Price
        } elseif ($row.Finding -eq 'C2') {
            $previous=$results["$id/6"].Price; $after=$previous
        } else {
            if ($row.Finding -eq 'C1') { $position=6 }
            $previous=$results["$id/$($position-1)"].Price
            $after=$results["$id/$position"].Price
        }
        $correctP=($compareTable | Where-Object Id -eq $id).Probability
        if ($row.OldP -ne $correctP -or $row.NewP -ne $correctP -or $row.OldV -ne [Math]::Round($previous,2) -or $row.NewV -ne [Math]::Round($after,2)) {
            throw "Change-log mismatch for $($row.Finding) $id."
        }
    }
}
$expectedChangeKeys=@('R1/B','R1/C','R2/A','R2/B','R2/C','R2/D','R2/E','R3/A','R3/B','R3/C','R3/D','R3/E','R4/B','R4/C','R5/A','R5/B','R5/C','R5/D','R5/E','C1/A','C1/B','C1/C','C1/D','C1/E','C2/B','C2/C')
$actualChangeKeys=@(($refuteChanges+$compareChanges) | ForEach-Object { "$($_.Finding)/$($_.Id)" })
if ($actualChangeKeys.Count -ne $expectedChangeKeys.Count -or @(Compare-Object $expectedChangeKeys $actualChangeKeys).Count -ne 0) { throw 'Missing or extra change-log rows.' }

'BASELINE TTM Exar revenue={0:F3}; Exar EBIT={1:F3}; Exar NI={2:F3}; LAR common NI={3:F3}; LAR direct costs={4:F3}; LAR SBC={5:F3}' -f (Trailing $exarSalesHistory),(Trailing $exarEbitHistory),(Trailing $exarNetHistory),(Trailing $parentCommonHistory),(Trailing $parentOpCostHistory),(Trailing $parentSbcHistory)
'OPENING rate={0:F4}; L={1}; excess={2:F8}' -f $rate,$leverage,$excess
'P1 C1 sales at 100%={0:F6}; LAR attributable={1:F6}; P1 ends {2:yyyy-MM-dd}; P10 ends {3:yyyy-MM-dd}' -f ($q4Shipments/3*$decemberPrice+$early2027Shipments*$early2027Price),$results['A/6'].Records[0].Sales,$results['A/6'].Records[0].End,$results['A/6'].Records[9].End
'WEIGHT probability sum={0:F9}; rounded input sum={1:F8}; fair value={2:F2}' -f $sumP,$printedWeight,$printedWeight
if ([Math]::Round($printedWeight,2) -ne [Math]::Round($weighted[6],2)) { throw 'Weighted value differs at the cent.' }
$jsonRows=@(foreach ($row in $compareTable) {
    $cents=[Math]::Round($results["$($row.Id)/6"].Price,2)
    $nameJson=ConvertTo-Json -InputObject $row.Name -Compress
    $properties=[string]::Format([Globalization.CultureInfo]::InvariantCulture,'"name": {0}, "probability": {1:F2}, "fair_value": {2:F2}',$nameJson,$row.Probability,$cents)
    '  {'+$properties+'}'
})
$json='['+[Environment]::NewLine+($jsonRows -join (','+[Environment]::NewLine))+[Environment]::NewLine+']'
$decoded=ConvertFrom-Json -InputObject $json
if ($decoded.Count -ne 6) { throw 'JSON outcome count differs.' }
for ($i=0; $i -lt $decoded.Count; $i++) {
    $decodedRow=$decoded[$i]; $reportRow=$compareTable[$i]
    if (($decodedRow.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $decodedRow.name -ne $reportRow.Name -or [decimal]$decodedRow.probability -ne $reportRow.Probability -or
        [decimal]$decodedRow.fair_value -ne [Math]::Round($reportRow.Price,2)) { throw 'JSON outcome does not match the final table.' }
}
$json
