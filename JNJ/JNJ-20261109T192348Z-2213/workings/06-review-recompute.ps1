Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Stage 06 final review. USD millions except per-share values.
# Load only the stage-03 driver arrays/constants, then independently rebuild the
# post-Compare model. No stage-04/05 valuation function is called.
$null = . .\03-model-dcf.ps1 -View Summary

function Review-DiscountFactor([decimal]$Rate, [int]$Period) {
    [decimal]$factor = 1
    for ($k=1; $k -le $Period; $k++) { $factor *= (1+$Rate) }
    return $factor
}

[decimal]$known = [decimal]100/[decimal]1.10
if ([math]::Abs([double]($known-[decimal]90.90909090909090909090909091)) -gt 1e-12) {
    throw 'Decimal arithmetic self-test failed.'
}

# Applied Refute/Compare inputs, reconstructed from their recorded primary evidence.
[decimal]$CompareRate = [decimal]0.0486+[decimal]0.0441
[decimal]$ReviewRate = [decimal]0.0488+[decimal]0.0441
[decimal]$CompanyNetInterestMidpoint = 175
[decimal]$CompareExcessAssetShortRate = 0.0402
[decimal]$ReviewExcessAssetShortRate = 0.0404
[decimal]$CompareExcessAssetIncomeRemoved = $ExcessAssets*$CompareExcessAssetShortRate
[decimal]$ReviewExcessAssetIncomeRemoved = $ExcessAssets*$ReviewExcessAssetShortRate
[decimal]$CompareNormalizedP1NetInterest = $CompanyNetInterestMidpoint+$CompareExcessAssetIncomeRemoved
[decimal]$ReviewNormalizedP1NetInterest = $CompanyNetInterestMidpoint+$ReviewExcessAssetIncomeRemoved
[decimal]$ModeledP1GrossInterest = $OpeningDebt*$InterestRate[0]
[decimal]$CompareOperatingInterestOffset = $ModeledP1GrossInterest-$CompareNormalizedP1NetInterest
[decimal]$ReviewOperatingInterestOffset = $ModeledP1GrossInterest-$ReviewNormalizedP1NetInterest

$ReviewTalc = @(
    [decimal]4500,
    [decimal]750,[decimal]750,[decimal]750,[decimal]750,
    [decimal]750,[decimal]750,[decimal]750,[decimal]750,
    [decimal]0
)
$ReviewOpioid = @(
    [decimal]180,[decimal]180,[decimal]180,[decimal]180,[decimal]180,
    [decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0
)
$ReviewLegalReserveCash = for ($i=0; $i -lt 10; $i++) {
    [decimal]$ReviewTalc[$i]+[decimal]$ReviewOpioid[$i]
}

# V1: a twelve-month period from the 2026-11-09 valuation date ends on the
# anniversary, not the day before. Cash after the date comprises 55/98 of Q4
# 2026 (Nov. 10-Jan. 3) and 310/364 of FY2027 (Jan. 4-Nov. 9), or 365 days.
[decimal]$ReviewQ4Fraction = [decimal]55/[decimal]98
[decimal]$CompareFY27Fraction = [decimal]309/[decimal]364
[decimal]$ReviewFY27Fraction = [decimal]310/[decimal]364
$CompareEnds = 1..10 | ForEach-Object { ([datetime]'2026-11-08').AddYears($_).ToString('yyyy-MM-dd') }
$ReviewEnds = 1..10 | ForEach-Object { ([datetime]'2026-11-09').AddYears($_).ToString('yyyy-MM-dd') }

function Invoke-ReviewScenario {
    param(
        [pscustomobject]$Outcome,
        [decimal]$FY27Fraction,
        [string[]]$Ends,
        [decimal]$Rate,
        [decimal]$InterestOffset,
        [decimal]$LateIMMarginReduction = 0
    )

    $rows = @()
    [decimal]$debt = $OpeningDebt
    [decimal]$investedCapital = $OpeningInvestedCapital
    [decimal]$priorRevenue = 99335
    [decimal]$cumulativeExtraLegal = 0
    $revenue = [ordered]@{}
    $segmentNames = @('IM','MTExOrtho','Ortho')

    for ($j=0; $j -lt 3; $j++) {
        $segment = $segmentNames[$j]
        [decimal]$fy27 = $FY26Segment[$segment]*(1+$Outcome.FY27GrowthIM[$j])
        $revenue[$segment] = $Q4Segment[$segment]*$ReviewQ4Fraction+$fy27*$FY27Fraction
    }

    for ($t=1; $t -le 10; $t++) {
        $i=$t-1
        if ($t -gt 1) {
            $revenue.IM *= (1+$Outcome.GrowthIM[$i-1])
            $revenue.MTExOrtho *= (1+$Outcome.GrowthMT[$i-1])
            $revenue.Ortho *= (1+$Outcome.GrowthOrtho[$i-1])
        }

        [decimal]$totalRevenue = $revenue.IM+$revenue.MTExOrtho+$revenue.Ortho
        [decimal]$imMargin = $Outcome.MarginIM[$i]
        if ($Outcome.Id -eq 'O3' -and $t -ge 7) { $imMargin -= $LateIMMarginReduction }
        [decimal]$segmentProfit = $revenue.IM*$imMargin+$revenue.MTExOrtho*$Outcome.MarginMT[$i]+$revenue.Ortho*$Outcome.MarginOrtho[$i]
        [decimal]$ebit = $segmentProfit-$totalRevenue*$Outcome.CorpCost[$i]
        [decimal]$grossInterest = $debt*$InterestRate[$i]
        [decimal]$netInterest = $grossInterest-$InterestOffset
        [decimal]$extraLegal = $Outcome.ExtraLegal[$i]
        [decimal]$tax = ($ebit-$netInterest)*$Outcome.TaxRate[$i]-$extraLegal*$Outcome.TaxRate[$i]*[decimal]0.5
        if ($tax -lt 0) { $tax=0 }
        [decimal]$netIncome = $ebit-$netInterest-$extraLegal-$tax
        [decimal]$da = $totalRevenue*$Outcome.DARatio[$i]
        [decimal]$capex = $totalRevenue*$Outcome.CapexRatio[$i]
        [decimal]$tradeWC = ($totalRevenue-$priorRevenue)*$TradeWorkingCapitalShare
        [decimal]$reserveCash = $ReviewLegalReserveCash[$i]
        [decimal]$workingCapitalInvestment = $tradeWC+$reserveCash
        [decimal]$otherReinvestment = $totalRevenue*$Outcome.OtherReinvRatio[$i]
        [decimal]$netInvestment = $capex-$da+$workingCapitalInvestment+$otherReinvestment
        [decimal]$netBorrowing = $L*$netInvestment
        [decimal]$ownerCash = $netIncome+$da-$capex-$workingCapitalInvestment-$otherReinvestment+$netBorrowing
        [decimal]$openingDebt = $debt
        [decimal]$openingIC = $investedCapital
        $debt += $netBorrowing
        $investedCapital += $netInvestment
        $cumulativeExtraLegal += $extraLegal
        [decimal]$discountFactor = Review-DiscountFactor $Rate $t

        $rows += [pscustomobject]@{
            T=$t; End=$Ends[$i]; IM=$revenue.IM; MTExOrtho=$revenue.MTExOrtho; Ortho=$revenue.Ortho
            Revenue=$totalRevenue; EBIT=$ebit; IMMarginUsed=$imMargin; GrossInterest=$grossInterest
            Interest=$netInterest; ExtraLegal=$extraLegal; Tax=$tax; NetIncome=$netIncome
            DA=$da; Capex=$capex; TradeWC=$tradeWC; ReserveCash=$reserveCash
            WorkingCapitalInvestment=$workingCapitalInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            OwnerCashMargin=$ownerCash/$totalRevenue; DiscountFactor=$discountFactor
            PVOwnerCash=$ownerCash/$discountFactor; OpeningDebt=$openingDebt; ClosingDebt=$debt
            OpeningIC=$openingIC; ClosingIC=$investedCapital; CumExtraLegal=$cumulativeExtraLegal
            DebtBalanceError=$debt-$openingDebt-$netBorrowing
            ICBalanceError=$investedCapital-$openingIC-$netInvestment
        }
        $priorRevenue=$totalRevenue
    }

    if ($Outcome.Id -eq 'O5') {
        [decimal]$preEventPV=$rows[0].OwnerCash/(1+$Rate)
        [decimal]$unfloored=$preEventPV/$Shares
        return [pscustomobject]@{
            Rows=$rows; Terminal=$null; PVExplicit=$preEventPV; PVTerminal=[decimal]0
            EquityValue=$preEventPV; Unfloored=$unfloored; PerShare=[decimal]0
        }
    }

    $last=$rows[9]
    [decimal]$terminalRevenue=$last.Revenue*(1+$Outcome.G)
    [decimal]$im11=$last.IM*(1+$Outcome.G)
    [decimal]$mt11=$last.MTExOrtho*(1+$Outcome.G)
    [decimal]$ortho11=$last.Ortho*(1+$Outcome.G)
    [decimal]$imMargin11=$Outcome.MarginIM[9]
    if ($Outcome.Id -eq 'O3') { $imMargin11-=$LateIMMarginReduction }
    [decimal]$ebit11=$im11*$imMargin11+$mt11*$Outcome.MarginMT[9]+$ortho11*$Outcome.MarginOrtho[9]-$terminalRevenue*$Outcome.CorpCost[9]
    [decimal]$interest11=$last.ClosingDebt*$InterestRate[9]-$InterestOffset
    [decimal]$tax11=($ebit11-$interest11)*$Outcome.TaxRate[9]
    [decimal]$netIncome11=$ebit11-$interest11-$tax11
    [decimal]$nopat10=$last.EBIT*(1-$Outcome.TaxRate[9])
    [decimal]$targetRONIC=$Rate*$Outcome.TerminalRonicMultiple
    [decimal]$netInvestment11=($nopat10*$Outcome.G)/$targetRONIC
    [decimal]$da11=$terminalRevenue*$Outcome.DARatio[9]
    [decimal]$capex11=$terminalRevenue*$Outcome.CapexRatio[9]
    [decimal]$wc11=($terminalRevenue-$last.Revenue)*$TradeWorkingCapitalShare
    [decimal]$other11=$netInvestment11-($capex11-$da11+$wc11)
    [decimal]$netBorrowing11=$L*$netInvestment11
    [decimal]$ownerCash11=$netIncome11+$da11-$capex11-$wc11-$other11+$netBorrowing11
    [decimal]$reinvestmentRate=$netInvestment11/$nopat10
    [decimal]$terminalValue=$ownerCash11/($Rate-$Outcome.G)
    [decimal]$pvExplicit=0
    foreach ($row in $rows) { $pvExplicit += $row.PVOwnerCash }
    [decimal]$pvTerminal=$terminalValue/(Review-DiscountFactor $Rate 10)
    [decimal]$equityValue=$pvExplicit+$pvTerminal+$ExcessAssets
    [decimal]$perShare=$equityValue/$Shares
    $terminal=[pscustomobject]@{
        Revenue=$terminalRevenue; EBIT=$ebit11; Interest=$interest11; NetIncome=$netIncome11
        DA=$da11; Capex=$capex11; WC=$wc11; OtherReinvestment=$other11
        NetInvestment=$netInvestment11; NetBorrowing=$netBorrowing11; OwnerCash=$ownerCash11
        ReinvestmentRate=$reinvestmentRate; ImpliedRONIC=$Outcome.G/$reinvestmentRate
        BalanceSheetRONIC=(($ebit11*(1-$Outcome.TaxRate[9]))-$nopat10)/$netInvestment11
        TerminalValue=$terminalValue; PVTerminal=$pvTerminal
    }
    return [pscustomobject]@{
        Rows=$rows; Terminal=$terminal; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal
        EquityValue=$equityValue; Unfloored=$perShare; PerShare=$perShare
    }
}

function Get-ReviewBundle([pscustomobject]$Outcome,[decimal]$FY27Fraction,[string[]]$Ends,[decimal]$Rate,[decimal]$InterestOffset) {
    [decimal]$lateCut=0
    $uncut=Invoke-ReviewScenario $Outcome $FY27Fraction $Ends $Rate $InterestOffset
    $final=$uncut
    if ($Outcome.Id -eq 'O3') {
        [decimal]$avgLateOCM=(($uncut.Rows[6..9] | ForEach-Object { $_.OwnerCash/$_.Revenue }) | Measure-Object -Average).Average
        [decimal]$sensitivity=(($uncut.Rows[6..9] | ForEach-Object { ($_.IM/$_.Revenue)*(1-$Outcome.TaxRate[$_.T-1]) }) | Measure-Object -Average).Average
        $lateCut=($avgLateOCM-[decimal]0.15)/$sensitivity
        $final=Invoke-ReviewScenario $Outcome $FY27Fraction $Ends $Rate $InterestOffset $lateCut
    }
    return [pscustomobject]@{ Result=$final; LateIMMarginReduction=$lateCut }
}

$PriorReported=[ordered]@{
    O1=[decimal]179.012563
    O2=[decimal]112.600688
    O3=[decimal]68.669823
    O4=[decimal]91.812140
    O5=[decimal]0
}
$oldTiming=[ordered]@{}
$timingCorrected=[ordered]@{}
$reviewed=[ordered]@{}
foreach ($outcome in $Outcomes) {
    $oldTiming[$outcome.Id]=Get-ReviewBundle $outcome $CompareFY27Fraction $CompareEnds $CompareRate $CompareOperatingInterestOffset
    $timingCorrected[$outcome.Id]=Get-ReviewBundle $outcome $ReviewFY27Fraction $ReviewEnds $CompareRate $CompareOperatingInterestOffset
    $reviewed[$outcome.Id]=Get-ReviewBundle $outcome $ReviewFY27Fraction $ReviewEnds $ReviewRate $ReviewOperatingInterestOffset
}

# Verify balances, Compare-stage reproduction, outcome assignments and table state.
$recomputeTable=foreach ($outcome in $Outcomes) {
    $id=$outcome.Id
    $old=$oldTiming[$id].Result
    $afterV1=$timingCorrected[$id].Result
    $new=$reviewed[$id].Result
    [decimal]$maxDebtError=0; [decimal]$maxICError=0
    foreach($row in $new.Rows){
        [decimal]$de=[decimal][math]::Abs([double]$row.DebtBalanceError)
        [decimal]$ie=[decimal][math]::Abs([double]$row.ICBalanceError)
        if($de-gt$maxDebtError){$maxDebtError=$de}; if($ie-gt$maxICError){$maxICError=$ie}
    }
    [pscustomobject]@{
        ID=$id; Probability=$outcome.Probability; Reported=$PriorReported[$id]
        RecomputedOld=$old.PerShare; OldDifference=$old.PerShare-$PriorReported[$id]
        AfterV1=$afterV1.PerShare; V1Effect=$afterV1.PerShare-$old.PerShare
        Corrected=$new.PerShare; V2Effect=$new.PerShare-$afterV1.PerShare; Effect=$new.PerShare-$old.PerShare
        PVExplicit=$new.PVExplicit; PVTerminal=$new.PVTerminal
        Unfloored=$new.Unfloored; LateCut=$reviewed[$id].LateIMMarginReduction
        DebtError=$maxDebtError; ICError=$maxICError
    }
}

$partitionTable=foreach($outcome in $Outcomes){
    $rows=$reviewed[$outcome.Id].Result.Rows
    [decimal]$avgLateOCM=(($rows[6..9]|ForEach-Object{$_.OwnerCash/$_.Revenue})|Measure-Object -Average).Average
    [decimal]$avgLateMTM=((6..9|ForEach-Object{($rows[$_].MTExOrtho*$outcome.MarginMT[$_]+$rows[$_].Ortho*$outcome.MarginOrtho[$_])/($rows[$_].MTExOrtho+$rows[$_].Ortho)})|Measure-Object -Average).Average
    [decimal]$avgMidMTM=((3..5|ForEach-Object{($rows[$_].MTExOrtho*$outcome.MarginMT[$_]+$rows[$_].Ortho*$outcome.MarginOrtho[$_])/($rows[$_].MTExOrtho+$rows[$_].Ortho)})|Measure-Object -Average).Average
    [bool]$distress=$outcome.DistressFrom-gt0
    [decimal]$cumExtraP5=($outcome.ExtraLegal[0..4]|Measure-Object -Sum).Sum
    [bool]$forced=$outcome.ForcedActionFrom-gt0
    [bool]$o4Pass=($cumExtraP5-gt15000)-and$forced
    [bool]$o1Pass=($outcome.RenewalCoverage[5]-ge1)-and(($outcome.Platforms[6..9]|Measure-Object -Minimum).Minimum-ge2)-and($avgLateMTM-ge[decimal]0.15)-and($avgLateOCM-ge[decimal]0.20)
    [bool]$o3Pass=($outcome.RenewalCoverage[5]-lt1)-and((($outcome.GrowthIM[3]-lt0)-and($outcome.GrowthIM[4]-lt0))-or($avgMidMTM-le[decimal]0.12))-and($avgLateOCM-le[decimal]0.15)
    [string]$assignment=if($distress){'O5'}elseif($o4Pass){'O4'}elseif($o1Pass){'O1'}elseif($o3Pass){'O3'}else{'O2'}
    [pscustomobject]@{ID=$outcome.Id; Assignment=$assignment; CumExtraP5=$cumExtraP5; Forced=$forced; LateMTM=$avgLateMTM; LateOCM=$avgLateOCM; O1Pass=$o1Pass; O3Pass=$o3Pass}
}

[decimal]$probabilityTotal=0; [decimal]$weighted=0
foreach($outcome in $Outcomes){
    $probabilityTotal+=$outcome.Probability
    $weighted+=$outcome.Probability*$reviewed[$outcome.Id].Result.PerShare
}
if([math]::Abs([double]($probabilityTotal-1))-gt1e-9){throw "Probability total failed: $probabilityTotal"}
if(@($Outcomes.Id|Select-Object -Unique).Count-ne$Outcomes.Count){throw 'Duplicate outcome ID.'}
if(@($partitionTable|Where-Object{$_.ID-ne$_.Assignment}).Count-ne0){throw 'Partition representative-path assignment failed.'}

$descriptions=[ordered]@{
    O1='New protected medicines replace legacy erosion, at least two MedTech platforms scale, and the Orthopaedics separation is completed without a capital constraint.'
    O2='Product successes and failures offset, legacy erosion is substantially but incompletely replaced, and MedTech grows near procedure demand without major margin expansion.'
    O3='Patent and price erosion overwhelms new-product revenue while MedTech competition prevents recovery, but the company remains solvent.'
    O4='Operations remain viable, but incremental legal, regulatory, or product liabilities force financing or capital-allocation constraints.'
    O5='A compound operating and liability shock causes default, coercive exchange, restructuring, bankruptcy, or liquidation.'
}
$jsonObjects=foreach($outcome in $Outcomes){
    [pscustomobject][ordered]@{
        id=$outcome.Id
        name=$outcome.Name
        description=$descriptions[$outcome.Id]
        probability=[decimal]$outcome.Probability
        fair_value=[decimal][math]::Round([decimal]$reviewed[$outcome.Id].Result.PerShare,2,[MidpointRounding]::AwayFromZero)
    }
}
$jsonText=$jsonObjects|ConvertTo-Json -Depth 3
$parsed=$jsonText|ConvertFrom-Json
if($parsed.Count-ne$Outcomes.Count){throw 'JSON count mismatch.'}
if(@($parsed.id|Select-Object -Unique).Count-ne$parsed.Count){throw 'JSON IDs are not unique.'}
for($i=0;$i-lt$parsed.Count;$i++){
    if($parsed[$i].probability-is[string] -or $parsed[$i].fair_value-is[string]){throw 'JSON numeric field serialized as text.'}
    if($parsed[$i].id-ne$Outcomes[$i].Id -or $parsed[$i].name-ne$Outcomes[$i].Name -or [decimal]$parsed[$i].probability-ne$Outcomes[$i].Probability){throw 'JSON/table identity mismatch.'}
    [decimal]$rounded=[decimal][math]::Round([decimal]$reviewed[$Outcomes[$i].Id].Result.PerShare,2,[MidpointRounding]::AwayFromZero)
    if([decimal]$parsed[$i].fair_value-ne$rounded){throw 'JSON/table fair-value mismatch.'}
}
[decimal]$jsonWeighted=0
foreach($item in $parsed){$jsonWeighted += [decimal]$item.probability*[decimal]$item.fair_value}
if([math]::Round($jsonWeighted,2,[MidpointRounding]::AwayFromZero)-ne[math]::Round($weighted,2,[MidpointRounding]::AwayFromZero)){throw 'Rounded JSON weighted value mismatch.'}

"Decimal test: 100/1.10=$known"
"Timing: old Q4=$ReviewQ4Fraction plus FY27=$CompareFY27Fraction, ends $($CompareEnds[0]); corrected Q4=$ReviewQ4Fraction plus FY27=$ReviewFY27Fraction, ends $($ReviewEnds[0])"
"Rates: Compare=$CompareRate (10Y 4.86% + ERP 4.41%); Review=$ReviewRate (10Y 4.88% + ERP 4.41%)"
"Probability total=$probabilityTotal; weighted full precision=$weighted; weighted rounded=$([math]::Round($weighted,2,[MidpointRounding]::AwayFromZero))"
"JSON/table weighted=$jsonWeighted; rounded=$([math]::Round($jsonWeighted,2,[MidpointRounding]::AwayFromZero))"
"Legal schedules: talc total=$(($ReviewTalc|Measure-Object -Sum).Sum); opioid total=$(($ReviewOpioid|Measure-Object -Sum).Sum); combined=$(($ReviewLegalReserveCash|Measure-Object -Sum).Sum)"
"Interest: Compare short rate=$CompareExcessAssetShortRate, normalized P1=$CompareNormalizedP1NetInterest, offset=$CompareOperatingInterestOffset; Review short rate=$ReviewExcessAssetShortRate, normalized P1=$ReviewNormalizedP1NetInterest, offset=$ReviewOperatingInterestOffset"
"Recomputation"
$recomputeTable|Format-Table ID,@{n='Reported';e={('{0:N6}'-f$_.Reported)}},@{n='OldRecalc';e={('{0:N6}'-f$_.RecomputedOld)}},@{n='OldDiff';e={('{0:+0.000000;-0.000000}'-f$_.OldDifference)}},@{n='AfterV1';e={('{0:N6}'-f$_.AfterV1)}},@{n='V1';e={('{0:+0.000000;-0.000000}'-f$_.V1Effect)}},@{n='Corrected';e={('{0:N6}'-f$_.Corrected)}},@{n='V2';e={('{0:+0.000000;-0.000000}'-f$_.V2Effect)}},@{n='Total';e={('{0:+0.000000;-0.000000}'-f$_.Effect)}},@{n='ExplicitPV';e={('{0:N2}'-f$_.PVExplicit)}},@{n='TerminalPV';e={('{0:N2}'-f$_.PVTerminal)}},@{n='Unfloored';e={('{0:N6}'-f$_.Unfloored)}},@{n='LateCut';e={('{0:P6}'-f$_.LateCut)}},DebtError,ICError -AutoSize
"Partition"
$partitionTable|Format-Table ID,Assignment,@{n='CumExtraP5';e={('{0:N0}'-f$_.CumExtraP5)}},Forced,@{n='LateMTM';e={('{0:P4}'-f$_.LateMTM)}},@{n='LateOCM';e={('{0:P6}'-f$_.LateOCM)}},O1Pass,O3Pass -AutoSize

foreach($outcome in $Outcomes){
    $result=$reviewed[$outcome.Id].Result
    "Schedule $($outcome.Id) $($outcome.Name)"
    $rowsToPrint=if($outcome.Id-eq'O5'){@($result.Rows[0])}else{$result.Rows}
    $rowsToPrint|Select-Object T,End,@{n='Revenue';e={('{0:N2}'-f$_.Revenue)}},@{n='NI';e={('{0:N2}'-f$_.NetIncome)}},@{n='D&A';e={('{0:N2}'-f$_.DA)}},@{n='Capex';e={('{0:N2}'-f$_.Capex)}},@{n='WC';e={('{0:N2}'-f$_.WorkingCapitalInvestment)}},@{n='Other';e={('{0:N2}'-f$_.OtherReinvestment)}},@{n='Borrow';e={('{0:N2}'-f$_.NetBorrowing)}},@{n='OwnerCash';e={('{0:N2}'-f$_.OwnerCash)}},@{n='DF';e={('{0:N8}'-f$_.DiscountFactor)}},@{n='PV';e={('{0:N2}'-f$_.PVOwnerCash)}}|Format-Table -AutoSize
    if($result.Terminal){$result.Terminal|Format-List}
}
"JSON validation passed"
$jsonText
