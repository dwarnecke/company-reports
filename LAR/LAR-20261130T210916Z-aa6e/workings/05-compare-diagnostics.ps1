# Diagnostic comparisons only. Uses the corrected Refute cash flows.
$marketScreenerAnnualIncome = [decimal[]]@(6.559,-25.610) # FY2026 and FY2027
$marketScreenerQuarterIncome = [decimal[]]@(3.852,1.534,3.770,5.773,6.703) # Q4 2026 to Q4 2027
$qddAnnualEps = [decimal[]]@(0.17,0.17,0.11) # FY2026 to FY2028, opened report, provider EPS basis
$gngAnnualEps = [decimal[]]@(0.16,0.23) # FY2026 and FY2027, reported EPS basis
$q3ExarShipments = [decimal]10.488 # Q4 shipments assumed level with Q3 per earnings call
$decemberRealization = [decimal]13.0
$nextMonthsRealization = [decimal]13.8
$decemberCashCost = [decimal]6.85
$nextMonthsCashCost = [decimal]6.95
$basicShares = [decimal]164.2
$frenzyEquityRate = [decimal]0.1360
$stage2StudyRate = [decimal]0.08
$stage2StudyLife = 40
$ppgDeckRate = [decimal]0.08
$ppgReportRate = [decimal]0.10
$ppgStudyLife = 33
$ppgUndilutedShare = [decimal]0.33
$valuationCorrections = 31

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | Out-Null

function Rebase-December([decimal]$PriorYear,[decimal]$CurrentYear) {
    ($PriorYear+11*$CurrentYear)/12
}

function Get-WeightedValue([decimal]$DiscountRate) {
    $total = [decimal]0
    for ($i=0;$i -lt $ids.Count;$i++) {
        $total += $p[$i]*(ValueCase $ids[$i] $DiscountRate 'Base' $valuationCorrections).Price
    }
    $total
}

function Get-PerShareTail([decimal]$Cash11,[decimal]$DiscountRate,[int]$FinalPeriod) {
    $tailPeriods=$FinalPeriod-10
    ($Cash11/($DiscountRate-$g)) / (Factor $DiscountRate 10) * (Factor $g $tailPeriods) / (Factor $DiscountRate $tailPeriods) / $shareCount
}

if ((Rebase-December 12 24) -ne 23 -or (Factor ([decimal]0.10) 2) -ne [decimal]1.21) {
    throw 'Known decimal calculation failed.'
}

$base = @{}
foreach ($id in $ids) { $base[$id] = ValueCase $id $r 'Base' $valuationCorrections }
$weighted = Get-WeightedValue $r
if ([Math]::Round($weighted,8) -ne [decimal]3.38905090) { throw 'Unexpected Refute baseline.' }
'Refute baseline: {0:F8}' -f $weighted

for ($period=1;$period -le 2;$period++) {
    $weightedSales=[decimal]0; $weightedIncome=[decimal]0
    for ($i=0;$i -lt $ids.Count;$i++) {
        $forecast=$base[$ids[$i]].Years[$period-1]
        $weightedSales += $p[$i]*$forecast.Sales
        $weightedIncome += $p[$i]*$forecast.NI
        'P{0} {1}: Parent revenue=0; attributed sales={2:F6}; common NI={3:F6}; EPS={4:F8}' -f $period,$ids[$i],$forecast.Sales,$forecast.NI,($forecast.NI/$shareCount)
    }
    'P{0} weighted: Parent revenue=0; attributed sales={1:F6}; common NI={2:F6}; EPS={3:F8}' -f $period,$weightedSales,$weightedIncome,($weightedIncome/$shareCount)
}

$annualIncome=Rebase-December $marketScreenerAnnualIncome[0] $marketScreenerAnnualIncome[1]
$quarterIncome=$marketScreenerQuarterIncome[0]/3 + $marketScreenerQuarterIncome[1]+$marketScreenerQuarterIncome[2]+$marketScreenerQuarterIncome[3]+2*$marketScreenerQuarterIncome[4]/3
$quartersFy27=$marketScreenerQuarterIncome[1]+$marketScreenerQuarterIncome[2]+$marketScreenerQuarterIncome[3]+$marketScreenerQuarterIncome[4]
'Annual consensus P1: NI={0:F6}; EPS on model shares={1:F8}; NI gaps versus A={2:F6}, B={3:F6}' -f $annualIncome,($annualIncome/$shareCount),($annualIncome-$base['A'].Years[0].NI),($annualIncome-$base['B'].Years[0].NI)
'Quarter consensus P1 alternative: NI={0:F6}; EPS on model shares={1:F8}; NI gaps versus A={2:F6}, B={3:F6}; FY27 quarterly sum={4:F6}' -f $quarterIncome,($quarterIncome/$shareCount),($quarterIncome-$base['A'].Years[0].NI),($quarterIncome-$base['B'].Years[0].NI),$quartersFy27
'QDD date-only EPS P1={0:F6}, P2={1:F6}; GNG date-only EPS P1={2:F6}' -f (Rebase-December $qddAnnualEps[0] $qddAnnualEps[1]),(Rebase-December $qddAnnualEps[1] $qddAnnualEps[2]),(Rebase-December $gngAnnualEps[0] $gngAnnualEps[1])

# Substitute the terminal normal-return convention, holding the explicit forecast.
$normalReturnEffect=[decimal]0
for ($i=0;$i -lt $ids.Count;$i++) {
    $id=$ids[$i]; $valuation=$base[$id]
    $jujuyWeight=[decimal]1; $jujuyWithholding=[decimal]0.07
    if ($id -in 'B','C') { $jujuyWithholding -= [decimal]0.035*$jujuyVolume[9]/($existingVolume[9]+$jujuyVolume[9]) }
    if ($id -eq 'C') { $jujuyWeight = $j*($existingVolume[9]+$jujuyVolume[9])*$prices[9]/$valuation.Years[9].Sales }
    $effectiveWithholding=$jujuyWeight*$jujuyWithholding+(1-$jujuyWeight)*[decimal]0.035
    $additionalInvestment=$g/$r*$valuation.Nopat11-$valuation.Investment11
    $effectOnCash=-(1-$leverage)*$additionalInvestment*(1-$effectiveWithholding)
    $raw=$valuation.Raw+$effectOnCash/($r-$g)/(Factor $r 10)/$shareCount
    $normalReturnEffect+=$p[$i]*((Positive $raw)-$valuation.Price)
}
'Morningstar terminal normal returns, equity analogue: delta={0:F8}; endpoint={1:F8}' -f $normalReturnEffect,($weighted+$normalReturnEffect)

$frenzy=Get-WeightedValue $frenzyEquityRate
'Frenzy cost of equity only: delta={0:F8}; endpoint={1:F8}' -f ($frenzy-$weighted),$frenzy
$basicValue=$weighted*$shareCount/$basicShares
'Basic share-count only: delta={0:F8}; endpoint={1:F8}' -f ($basicValue-$weighted),$basicValue

# Use the difference between adjacent scenarios to approximate each project's contribution.
$stageA=ValueCase 'A' $stage2StudyRate 'Base' $valuationCorrections
$stageB=ValueCase 'B' $stage2StudyRate 'Base' $valuationCorrections
$stageProbability=$p[1]+$p[2]
$stageRateEffect=$stageProbability*(($stageB.Price-$stageA.Price)-($base['B'].Price-$base['A'].Price))
$stageLifeEffect=-$stageProbability*(Get-PerShareTail ($stageB.Cash11-$stageA.Cash11) $stage2StudyRate $stage2StudyLife)
'Stage 2 rate only: delta={0:F8}; endpoint={1:F8}; then finite life delta={2:F8}, endpoint={3:F8}' -f $stageRateEffect,($weighted+$stageRateEffect),$stageLifeEffect,($weighted+$stageRateEffect+$stageLifeEffect)

foreach ($studyRate in @($ppgDeckRate,$ppgReportRate)) {
    $saltaB=ValueCase 'B' $studyRate 'Base' $valuationCorrections
    $saltaC=ValueCase 'C' $studyRate 'Base' $valuationCorrections
    $rateEffect=$p[2]*(($saltaC.Price-$saltaB.Price)-($base['C'].Price-$base['B'].Price))
    $lifeEffect=-$p[2]*(Get-PerShareTail ($saltaC.Cash11-$saltaB.Cash11) $studyRate $ppgStudyLife)
    $refuteShare=$s
    $s=$ppgUndilutedShare
    $undiluted=ValueCase 'C' $studyRate 'Base' $valuationCorrections
    $s=$refuteShare
    $ownershipEffect=$p[2]*(($undiluted.Price-$saltaC.Price)-(Get-PerShareTail ($undiluted.Cash11-$saltaC.Cash11) $studyRate $ppgStudyLife))
    'PPG rate {0:P2}: delta={1:F8}; endpoint={2:F8}; then finite life delta={3:F8}, endpoint={4:F8}; then ownership delta={5:F8}, endpoint={6:F8}' -f $studyRate,$rateEffect,($weighted+$rateEffect),$lifeEffect,($weighted+$rateEffect+$lifeEffect),$ownershipEffect,($weighted+$rateEffect+$lifeEffect+$ownershipEffect)
}

# Only the sourced C1 correction enters the selected DCF.
$updatedDecemberShipments=$q3ExarShipments/3
$updatedP1Shipments=$updatedDecemberShipments+$nextVol
$existingVolume[0]=$updatedP1Shipments
$limitedVolume[0]=$updatedP1Shipments
$prices[0]=($updatedDecemberShipments*$decemberRealization+$nextVol*$nextMonthsRealization)/$updatedP1Shipments
$existingC2[0]=($updatedDecemberShipments*$decemberCashCost+$nextVol*$nextMonthsCashCost)/$updatedP1Shipments
'C1 Q4 production={0:F6}; Q4 shipments={1:F6}; December shipments={2:F6}; P1 shipments={3:F6}; realization={4:F6}; C2={5:F6}' -f $q4,$q3ExarShipments,$updatedDecemberShipments,$updatedP1Shipments,$prices[0],$existingC2[0]
$selected=Get-WeightedValue $r
'Compare weighted after C1={0:F8}; C1 change={1:+0.00000000;-0.00000000;0}' -f $selected,($selected-$weighted)
$totalSales=[decimal[]]@(0,0); $totalIncome=[decimal[]]@(0,0)
for ($i=0;$i -lt $ids.Count;$i++) {
    $id=$ids[$i]
    $result=ValueCase $id $r 'Base' $valuationCorrections
    $low=ValueCase $id ($r-[decimal]0.01) 'Base' $valuationCorrections
    $high=ValueCase $id ($r+[decimal]0.01) 'Base' $valuationCorrections
    $noBorrow=ValueCase $id $r 'Cash' $valuationCorrections
    $preFade=ValueCase $id $r 'Frozen' $valuationCorrections
    $old=$base[$id]; $y1=$result.Years[0]; $y2=$result.Years[1]
    for ($year=0;$year -lt 2;$year++) {
        $totalSales[$year]+=$p[$i]*$result.Years[$year].Sales
        $totalIncome[$year]+=$p[$i]*$result.Years[$year].NI
    }
    '{0} old={1:F8}; revised={2:F8}; low={3:F8}; high={4:F8}; noBorrow={5:F8}; preFade={6:F8}' -f $id,$old.Price,$result.Price,$low.Price,$high.Price,$noBorrow.Price,$preFade.Price
    ' P1 sales={0:F6}; NI={1:F6}; EPS={2:F8}; FCFE={3:F6}; annual NI gap={4:F6}; quarterly NI gap={5:F6}; P2 NI={6:F6}' -f $y1.Sales,$y1.NI,($y1.NI/$shareCount),$y1.FCFE,($annualIncome-$y1.NI),($quarterIncome-$y1.NI),$y2.NI
}
for ($year=0;$year -lt 2;$year++) {
    'Corrected P{0} weighted sales={1:F6}; NI={2:F6}; EPS={3:F8}' -f ($year+1),$totalSales[$year],$totalIncome[$year],($totalIncome[$year]/$shareCount)
}
