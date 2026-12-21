param([ValidateSet('Original','F1','F2','F3','Corrected')][string]$Stage='Corrected',
      [ValidateSet('Summary','Data','Files')][string]$Mode='Summary')
$ErrorActionPreference = 'Stop'

# Filed balance and contract inputs, model driver assumptions, real USD millions unless noted.
$valuation = [datetime]'2026-12-19'
[decimal]$r = [decimal]0.0498 + [decimal]0.0462
[decimal]$g = 0.02
[decimal]$shares = [decimal]123.747774 + [decimal]0.080
[decimal]$financeLease = [decimal]24 - [decimal]0.684
[decimal]$fundingShare = (5003+$financeLease)/(5003+$financeLease+[decimal]6415.262)
[decimal]$nci = 0.49
[decimal]$bookPPE = 14136.384
[decimal]$bookARO = [decimal]263.751 + [decimal]4.470
[decimal]$bookWorking = ([decimal]1238.275-11.756-58.357-6.815) -
    ([decimal]2322.390-647.266-198.376-180.994-27.804-80.386-69.242-4.470)
[decimal]$parentOpening = 2250+900+750+750+$financeLease
[decimal]$jvOpening = 1002-160+850
[decimal]$nciBook = 364.854
[decimal]$shareholderBook = [decimal]6415.262-[decimal]54.14-$nciBook
[decimal]$bookResidual = ($parentOpening+$jvOpening+$shareholderBook+$nciBook)-($bookPPE+$bookWorking-$bookARO)
[decimal]$parentFirstInterest = 2250*[decimal]0.0575+900*[decimal]0.065+750*[decimal]0.0625+750*[decimal]0.06+$financeLease*[decimal]0.065
[decimal]$jvFirstInterest = (1002-160)*[decimal]0.0691+850*[decimal]0.07125
[decimal]$jvRate = 0.071
[decimal]$parentRate = 0.064
$taxDepreciation = [decimal[]]@(0.25,0.22,0.18,0.14,0.10,0.07,0.04,0.02,0,0)
$midstreamGrowthCapex = [decimal[]]@(130,110,35,45,40,30,24,20,17,15)
$janToDec = [decimal[]]@(90,91,92,80)
$oilQuarter = [decimal[]]@(85.32,82.66,77.03,70.94)

# Columns after the name: prior probability, oil price, residue hub/basis, seven branch multipliers,
# then oil, gas-equivalent, midstream gas and new-well calendar yield by year.
$drivers = @'
A|Shale Replacement|.30|68|4.15|-.75|1,1,1,1,1,1,1|140,145,132,139,151,153,151,146,138,137|644,685,642,690,740,750,760,760,760,760|810,945,835,950,1020,1060,1090,1110,1120,1125|1,1,1,1,.99,.98,.97,.96,.95,.95
B|Spare Capacity|.20|52|4.15|-1.17|.93,.82,.99,.71,.91,.98,.94|140,135,111,113,124,119,112,103,95,94|644,656,595,610,640,610,585,550,522,520|810,875,730,830,905,900,885,850,830,825|1,1,1.03,1.03,1,.99,.99,.99,.98,.98
C|Scarce Barrels|.15|86|4.15|-.62|1.03,1.12,1.07,1.14,1.12,1.08,1.08|140,153,140,153,172,175,178,174,170,169|644,733,675,735,800,827,848,865,878,880|810,1015,890,1050,1155,1195,1230,1245,1255,1260|1,1,.98,.98,.96,.95,.94,.94,.94,.94
D|Woodford Repeatability|.05|68|4.15|-.75|1.12,1.25,1.02,1.10,1.08,1.02,.98|140,150,137,155,174,187,200,207,209,210|644,729,673,784,900,975,1050,1090,1110,1120|810,980,870,1060,1170,1240,1280,1320,1330,1340|1,1,1,1.01,1.06,1.10,1.13,1.15,1.15,1.15
E|Inventory Erosion|.10|68|4.15|-.75|1.04,.83,.96,.88,.90,1.10,.96|140,134,115,113,119,111,102,92,85,84|644,675,619,645,670,630,590,550,522,520|810,905,765,850,910,890,865,850,835,830|1,.98,.91,.88,.85,.82,.81,.81,.81,.81
F|Gathering Bypass|.04|68|4.15|-.75|1,.70,.72,.99,.74,1.05,1|140,145,132,138,150,151,149,141,133,132|644,684,640,675,730,735,730,717,711,710|810,900,780,840,875,860,820,790,755,750|1,1,1,1,.99,.98,.97,.96,.95,.95
H|Federal Bottleneck|.05|68|4.15|-.75|1.02,.83,.93,1.05,.94,1.08,1|140,130,111,116,120,118,115,112,110,109|644,651,595,634,670,664,661,656,651,650|810,875,760,840,895,910,925,935,940,945|1,.97,.93,.90,.89,.90,.91,.92,.92,.92
J|LNG Tightness|.10|68|5.5|-.10|1.08,1.16,1.04,1.10,1.12,1.06,1|140,146,132,139,151,153,151,146,138,137|644,741,682,785,860,902,943,974,1010,1020|810,997,885,1045,1150,1200,1240,1270,1290,1300|1,1,1,1,.99,.98,.97,.96,.95,.95
W|Water Bottleneck|.02|68|4.15|-.75|1,.95,.94,1,.96,1.05,1|140,140,116,120,133,136,136,132,125,124|644,665,600,638,680,700,705,705,705,705|810,900,760,835,920,975,1000,1010,1010,1015|1,1,1,1,.99,.98,.97,.96,.95,.95
'@

$fixTiming = $Stage -ne 'Original'
$addIncentives = $Stage -in 'F2','F3','Corrected'
$fixNopat = $Stage -in 'F3','Corrected'
$addWater = $Stage -eq 'Corrected'

function Positive([decimal]$value) { if ($value -gt 0) { $value } else { [decimal]0 } }
function Lower([decimal]$a,[decimal]$b) { if ($a -lt $b) { $a } else { $b } }
function Collar([decimal]$price,[decimal]$bottom,[decimal]$top) {
    (Positive ($bottom-$price)) - (Positive ($price-$top))
}
if ((Collar 80 55 76) -ne -4 -or [decimal]121/([decimal]1.1*[decimal]1.1) -ne 100) {
    throw 'Known number test failed.'
}

function Rebuild($case, [decimal]$requiredReturn, [bool]$noBorrow, [bool]$freeze) {
    $id,$name,$probText,$wtiText,$gasText,$basisText,$multipliers,$oilText,$gasVolumes,$plantText,$productivityText = $case -split '\|'
    [decimal]$probability = $probText
    if ($addWater -and $id -eq 'H') { $probability -= [decimal]0.02 }
    [decimal[]]$multipliers = $multipliers -split ','
    [decimal[]]$oilPlan = $oilText -split ','
    [decimal[]]$gasPlan = $gasVolumes -split ','
    [decimal[]]$plant = $plantText -split ','
    [decimal[]]$productivity = $productivityText -split ','
    [decimal]$wtiNormal = $wtiText
    [decimal]$basis = $basisText
    [decimal]$hub = $gasText
    [decimal]$priorOil = 137
    [decimal]$priorGas = 618
    [decimal]$youngOil = 28
    [decimal]$youngGas = 116
    [decimal]$ppe = $bookPPE
    [decimal]$aro = $bookARO
    [decimal]$wc = $bookWorking
    [decimal]$jvWc = 16
    [decimal]$parentDebt = $parentOpening
    [decimal]$jvDebt = $jvOpening
    [decimal]$parentEquity = $shareholderBook
    [decimal]$jvEquity = $nciBook
    [decimal]$taxLoss = 75
    [decimal]$credit = 10.4
    [decimal]$cpi = 1
    [decimal]$discount = 1
    [decimal]$pvOperating = 0
    [decimal]$forecast2027Oil = 78.85
    [decimal]$signed2027Hedge = (Collar $forecast2027Oil 55 76)*[decimal]3.65*353/365
    if ($fixTiming) {
        $forecast2027Oil = 0
        $signed2027Hedge = 0
        for ($q=0; $q -lt 4; $q++) {
            $forecast2027Oil += $janToDec[$q]*$oilQuarter[$q]/353
            $signed2027Hedge += $janToDec[$q]/365*[decimal]3.65*(Collar $oilQuarter[$q] 55 76)
        }
    }
    $rows = [System.Collections.Generic.List[object]]::new()
    $p5 = $null
    for ($i=0; $i -lt 10; $i++) {
        $p = $i+1
        $start = $valuation.AddYears($i)
        $end = $valuation.AddYears($p)
        [decimal]$days = ($end-$start).Days
        $discount /= 1+$requiredReturn
        [decimal]$oilAim = $oilPlan[$i]; [decimal]$gasAim = $gasPlan[$i]
        [decimal]$nglShare = if ($id -eq 'J' -and $p -gt 1) {[decimal]0.30} else {[decimal]0.35}
        [decimal]$wti = $wtiNormal
        [decimal]$reportedGasPrice = (1-$nglShare)*($hub+$basis) + $nglShare*$wtiNormal*[decimal]0.05
        [decimal]$basisOil = -2
        $cohortMix,$capBuild,$externalMix,$acres,$marketingMix,$fieldMix,$replacement = $multipliers
        if ($p -eq 1) {
            $oilAim = (12*137+353*[decimal]140.5)/365
            $gasAim = (12*618+353*645)/[decimal]365
            $wti = (12*78+353*$forecast2027Oil)/365
            $reportedGasPrice = (12*[decimal]3.29+353*[decimal]2.91)/365*[decimal]1.03+[decimal]0.05
            $basisOil = -1
            $cohortMix=$capBuild=$externalMix=$acres=$marketingMix=$fieldMix=1
        } elseif ($p -le 3) {
            $wti = ($wti*3+[decimal]78.85)/4
            $reportedGasPrice = ($reportedGasPrice*4+[decimal]3.05)/5
            if ($p -eq 3) { $wti *= [decimal]0.49; $reportedGasPrice *= [decimal]0.54 }
        } elseif ($p -eq 4) {
            $wti *= [decimal]0.86
            $reportedGasPrice *= [decimal]0.87
        }
        $oilBase = $priorOil*[decimal]0.81-$youngOil*[decimal]0.13
        $gasBase = $priorGas*[decimal]0.83-$youngGas*[decimal]0.13
        $youngOil = Positive ($oilAim-$oilBase)
        $youngGas = Positive ($gasAim-$gasBase)
        $oilWells = $youngOil/([decimal]0.333*$productivity[$i])
        $gasFromOil = Lower $youngGas ($oilWells*[decimal]1.32*$productivity[$i]*$cohortMix)
        $gasWells = ($youngGas-$gasFromOil)/[decimal]3.5
        $priorOil = $oilBase+$youngOil
        $priorGas = $gasBase+$youngGas
        $production = ($priorOil+$priorGas/6)*$days/1000
        $extractionSales = $days*$cpi/1000*($priorOil*($wti+$basisOil)+$priorGas*$reportedGasPrice)
        $water = (412+($priorGas-[decimal]590.7)*[decimal]0.24)*$externalMix
        $gatheredOil = [decimal]38.3+($priorOil-[decimal]132.019)*[decimal]0.20
        $fees = $days*$cpi/1000*($plant[$i]*[decimal]1.57+$water*[decimal]0.62+$gatheredOil*[decimal]0.93)
        $renewalDiscount = if ($id -eq 'F' -and $p -gt 3) { 1-[decimal]0.026*($p-3) } else { [decimal]1 }
        $insideFees = $fees*[decimal]0.62
        $outsideFees = $fees*[decimal]0.38*$externalMix*$renewalDiscount
        $marketing = (245+($plant[$i]-695)*[decimal]0.13)*$cpi*$marketingMix
        if ($p -eq 3) { $marketing *= [decimal]0.68 }
        $sales = $extractionSales+$outsideFees+$marketing
        $grossMidstream = $insideFees+$outsideFees+$marketing*[decimal]0.65
        $plantCost = $cpi*(87+$days/1000*($plant[$i]*[decimal]0.345+$water*[decimal]0.185+$gatheredOil*[decimal]0.20))
        $waterUpgrade = [decimal]0
        if ($id -eq 'W' -and $p -gt 1) {
            $plantCost += $water*$days/1000*$cpi*[decimal]0.32*[decimal]0.80
            $waterUpgrade = (@(0,45,70,60,35,15,15,15,15,15)[$i])*$cpi
        }
        $leaseAndTransport = $production*$cpi*([decimal]5.58*$fieldMix+[decimal]1.58)
        $outputTax = $extractionSales*[decimal]0.073
        $accretion = $aro*[decimal]0.037
        $aroDelta = $accretion-14*$cpi
        $plantDa = 79*$cpi*(1+[decimal]0.033*$i)*(1+($capBuild-1)*[decimal]0.60)
        $depletion = $production*[decimal]15.02*$cpi*(1+[decimal]0.008*$i)
        $grossDa = $depletion+$plantDa+4*$cpi
        $jvDa = $plantDa*[decimal]0.85
        $ebit = $extractionSales+$outsideFees+$marketing*[decimal]0.224-$plantCost-
            $leaseAndTransport-$outputTax-108*$cpi-$accretion-$grossDa
        $jvEbit = ($insideFees+$outsideFees-$plantCost)*[decimal]0.85+
            $marketing*[decimal]0.224*[decimal]0.65*[decimal]0.78-$jvDa
        $serviceRate = [decimal]1
        if ($p -gt 1 -and $id -eq 'B') { $serviceRate = [decimal]0.95 }
        if ($p -gt 1 -and $id -eq 'C') { $serviceRate = [decimal]1.07 }
        if ($p -eq 3) { $serviceRate *= [decimal]0.91 }
        $upstreamCapex = $cpi*(($oilWells+$gasWells*[decimal]0.90)*([decimal]8.42*$serviceRate+[decimal]1.35)+83+[decimal]1.85*$production)
        if ($p -eq 1) { $upstreamCapex += 95 }
        if ($p -gt 6) {
            $upstreamCapex += ($p-6)/[decimal]4*(Positive ($production*[decimal]16.8*$cpi*$replacement-$upstreamCapex))
        }
        $plantCapex = ($insideFees+$outsideFees)*[decimal]0.083+$midstreamGrowthCapex[$i]*$cpi*$capBuild+$waterUpgrade
        $grossCapex = $upstreamCapex+$plantCapex+6*$cpi
        $jvCapex = $plantCapex*[decimal]0.85
        $land = $production*$cpi*[decimal]1.90*$acres
        $workingEnd = $sales*[decimal]0.020
        $jvWorkingEnd = $grossMidstream*[decimal]0.018
        if ($p -eq 5) {
            $p5 = @(($ebit/$sales),($jvEbit/$sales),($grossCapex/$sales),($jvCapex/$sales),
                ($grossDa/$sales),($jvDa/$sales),($workingEnd/$sales),($jvWorkingEnd/$grossMidstream))
        }
        if ($freeze -and $p -gt 5) {
            $ebit,$jvEbit,$grossCapex,$jvCapex,$grossDa,$jvDa,$workingEnd = @(0..6 | ForEach-Object {$p5[$_]*$sales})
            $jvWorkingEnd = $p5[7]*$grossMidstream
        }
        [decimal]$hedging = 0
        if ($p -le 3) {
            [decimal]$hscDays = $days
            if ($p -eq 3) {
                $hscDays = if ($fixTiming) { ([datetime]'2029-09-30'-$start).Days } else { 284 }
            }
            $hedging -= $hscDays*[decimal]124.944/1096*[decimal]0.03
        }
        if ($p -eq 1) {
            $hedging += (Collar 78 52.75 66.36)*[decimal]6.164*12/92+$signed2027Hedge
            $hedging += ((Collar 3.29 3.50 6.70)-[decimal]1.57)*[decimal]13.8*12/92-[decimal]20.884*12/92
        }
        if ($p -eq 3) {
            $priorWTI = ($wtiNormal*3+[decimal]78.85)/4*[decimal]1.02
            $coverage = if ($id -eq 'B') {[decimal]0.55} else {[decimal]0.40}
            $hedging += (Collar ($wti*$cpi) ($priorWTI*[decimal]0.86) ($priorWTI*[decimal]1.16))*$oilPlan[1]*$days/1000*$coverage
        }
        $interestParent = $parentDebt*$parentRate
        $interestJv = $jvDebt*$jvRate
        $jvCovenantRate = $jvRate
        if ($p -eq 1) {
            $interestParent = $parentFirstInterest
            $interestJv = $jvFirstInterest
            $jvCovenantRate = $jvFirstInterest/$jvOpening
        }
        [decimal]$parentMultiple = 3.5
        if ($p -eq 3 -and $id -eq 'B') {
            $parentMultiple = 4
            $interestParent += $parentDebt*[decimal]0.005
        }
        $entityTax = [decimal]0.015*(Positive ($jvEbit-$interestJv))
        $outsideIncome = $nci*($jvEbit-$interestJv-$entityTax)
        $incomeBeforeTax = $ebit+$hedging-$interestParent-$interestJv-$entityTax-$outsideIncome
        $taxable = $incomeBeforeTax-$upstreamCapex*$taxDepreciation[$i]
        $used = Lower $taxLoss (Positive ($taxable*[decimal]0.80))
        $taxLoss += (Positive (-$taxable))-$used
        $federal = [decimal]0.21*(Positive ($taxable-$used))
        $creditUsed = Lower $credit $federal
        $credit -= $creditUsed
        $cashTax = $federal-$creditUsed+[decimal]0.04*(Positive $taxable)
        $income = $incomeBeforeTax-$cashTax
        $jvInvestment = $jvCapex-$jvDa+$jvWorkingEnd-$jvWc
        $grossOther = $land-$aroDelta
        $parentInvestment = $grossCapex-$grossDa+$workingEnd-$wc+$grossOther-$jvInvestment
        $allowedJvEbitda = Positive ($jvEbit+$jvDa)
        $jvCeiling = Lower (5*$allowedJvEbitda) ($allowedJvEbitda/([decimal]2.5*$jvCovenantRate))
        $parentCeiling = $parentMultiple*(Positive ($ebit+$grossDa+$hedging+30*$cpi+$accretion-$allowedJvEbitda))
        $jvBorrow = 0; $parentBorrow = 0
        if (!$noBorrow) {
            $jvBorrow = (Positive ($jvDebt+$jvInvestment*$fundingShare))-$jvDebt
            $parentBorrow = (Positive ($parentDebt+$parentInvestment*$fundingShare))-$parentDebt
        }
        $jvBorrow = Lower $jvBorrow ($jvCeiling-$jvDebt)
        $parentBorrow = Lower $parentBorrow ($parentCeiling-$parentDebt)
        $commonBorrow = $parentBorrow+(1-$nci)*$jvBorrow
        $incentive = [decimal]0
        if ($addIncentives -and $p -le 2) { $incentive = (@(13,10)[$i])*[decimal]0.79 }
        $commonDa = $grossDa-$nci*$jvDa
        $commonCapex = $grossCapex-$nci*$jvCapex
        $commonWc = $workingEnd-$wc-$nci*($jvWorkingEnd-$jvWc)
        $ownerCash = $income+$commonDa-$commonCapex-$commonWc-$grossOther+$commonBorrow+$incentive
        $outsideCash = $outsideIncome+$nci*($jvBorrow-$jvInvestment)
        $equityDraw = $income+$incentive-$ownerCash
        $parentEquity += $equityDraw
        $jvEquity += $outsideIncome-$outsideCash
        $parentDebt += $parentBorrow
        $jvDebt += $jvBorrow
        $ppe += $grossCapex-$grossDa+$land
        $aro += $aroDelta
        $wc = $workingEnd
        $jvWc = $jvWorkingEnd
        $assets = $ppe+$wc-$aro+$bookResidual
        $claims = $parentDebt+$jvDebt+$parentEquity+$jvEquity
        if ([math]::Abs($assets-$claims) -gt [decimal]0.000000001) { throw "$id period $p balance failed." }
        $pv = $ownerCash*$discount
        $pvOperating += $pv
        $rows.Add([pscustomobject]@{
            ID=$id; P=$p; Date=$end.ToString('yyyy-MM-dd'); Oil=$priorOil; Gas=$priorGas; Wells=$oilWells+$gasWells
            WTI=$wti*$cpi; Sales=$sales; RealSales=$sales/$cpi; MidGross=$grossMidstream; Elimination=$insideFees
            EBIT=$ebit; JVEBIT=$jvEbit; Hedge=$hedging; Interest=$interestParent+$interestJv; Taxes=$cashTax+$entityTax
            CommonPretax=$incomeBeforeTax; ParentCashTax=$cashTax; JVCashTax=$entityTax
            NCI=$outsideIncome; NI=$income; DA=$commonDa; Capex=$commonCapex; WCInvestment=$commonWc; Other=$grossOther
            Borrow=$commonBorrow; Incentive=$incentive; OwnerCash=$ownerCash; PV=$pv; ParentCeiling=$parentCeiling
            ParentDebt=$parentDebt; JVDebt=$jvDebt; PPE=$ppe; WC=$wc; ARO=$aro; OperatingAssets=$assets; Claims=$claims; Equity=$parentEquity+$jvEquity
        })
        $cpi *= 1+$g
    }
    $terminalEbit = $ebit*(1+$g)
    $terminalJvEbit = $jvEbit*(1+$g)
    $terminalJvInterest = $jvDebt*$jvRate
    $terminalJvTax = [decimal]0.015*(Positive ($terminalJvEbit-$terminalJvInterest))
    $terminalNI = ($terminalEbit-$parentDebt*$parentRate-(1-$nci)*($terminalJvInterest+$terminalJvTax)-$nci*$terminalJvEbit)*[decimal]0.75
    $operatingEntityTax = [decimal]0
    if ($fixNopat) { $operatingEntityTax = (1-$nci)*[decimal]0.015*(Positive $terminalJvEbit) }
    $terminalNOPAT = ($terminalEbit-$nci*$terminalJvEbit-$operatingEntityTax)*[decimal]0.75
    $investment = $g/$requiredReturn*$terminalNOPAT
    if ($freeze) {
        $investment = ($commonCapex-$commonDa+$grossOther)*(1+$g)+($wc-$nci*$jvWc)*$g
    }
    $terminalFunding = if ($noBorrow) {[decimal]0} else {$fundingShare*$investment}
    $terminalFlow = $terminalNI-$investment+$terminalFunding
    $terminalPV = $terminalFlow/($requiredReturn-$g)*$discount
    $rawPrice = ($terminalPV+$pvOperating)/$shares
    [pscustomobject]@{
        ID=$id; Name=$name; Prob=$probability; Value=(Positive $rawPrice); Raw=$rawPrice; Rows=$rows.ToArray()
        TerminalNI=$terminalNI; NOPAT=$terminalNOPAT; Investment=$investment; TerminalBorrow=$terminalFunding
        TerminalFlow=$terminalFlow; TerminalPV=$terminalPV; AnnualPV=$pvOperating
    }
}

$cases = $drivers -split '\r?\n' | Where-Object {$addWater -or !($_.StartsWith('W|'))}
$outcomes = @($cases | ForEach-Object { Rebuild $_ $r $false $false })
$defaultDeficit = 3950+300+100+[decimal]0.51*(Positive (1450-$jvOpening))-375-$parentOpening
$defaultRaw = $defaultDeficit/$shares/((1+$r)*(1+$r)*(1+$r))
$outcomes += [pscustomobject]@{ID='G'; Name='Credit Restructuring'; Prob=[decimal]0.01; Value=(Positive $defaultRaw); Raw=$defaultRaw; Rows=@()}
$sensitivity = @($cases | ForEach-Object {
    [pscustomobject]@{ ID=$_.Substring(0,1)
        Minus=(Rebuild $_ ($r-[decimal]0.01) $false $false).Value
        Plus=(Rebuild $_ ($r+[decimal]0.01) $false $false).Value
        NoNew=(Rebuild $_ $r $true $false).Value
        Held=(Rebuild $_ $r $false $true).Value }
})
[decimal]$sumProb = 0
[decimal]$weighted = 0
[decimal]$printed = 0
foreach ($outcome in $outcomes) {
    $sumProb += $outcome.Prob
    $weighted += $outcome.Prob*$outcome.Value
    $printed += $outcome.Prob*[decimal]::Round($outcome.Value,2)
}
if ([math]::Abs($sumProb-1) -gt [decimal]0.000000001) { throw 'Probability total failed.' }
$result = [pscustomobject]@{Outcomes=$outcomes; Sensitivities=$sensitivity; Weighted=$weighted; Printed=$printed; R=$r; Shares=$shares; L=$fundingShare; Probability=$sumProb}
if ($Mode -eq 'Data') { return $result }
if ($Mode -eq 'Files') {
    $outcomes | ForEach-Object {$_.Rows} | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot "03-refute-$Stage-annual.csv")
    $sensitivity | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot "03-refute-$Stage-sensitivities.csv")
}
"$Stage weighted $($weighted.ToString('F8')) printed sum $($printed.ToString('F6'))"
$outcomes | Select-Object ID,Prob,Value,Raw,AnnualPV,TerminalPV,NOPAT,Investment | Format-Table -AutoSize
$sensitivity | Format-Table -AutoSize
