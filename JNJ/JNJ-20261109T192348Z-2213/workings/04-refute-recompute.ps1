Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Stage 04 independent audit and corrections. USD millions except per-share data.
# This script loads the outcome driver arrays from stage 03, then independently
# reconstructs every statement line, owner-cash bridge, balance sheet, terminal
# value and discounting. It does not call stage 03's valuation function.
$null = . .\03-model-dcf.ps1 -View Summary

function Audit-DiscountFactor([decimal]$rate, [int]$period) {
    [decimal]$factor = 1
    for ($k = 1; $k -le $period; $k++) { $factor *= (1 + $rate) }
    return $factor
}

# Required arithmetic self-test.
[decimal]$known = [decimal]100 / [decimal]1.10
if ([math]::Abs([double]($known - [decimal]90.90909090909090909090909091)) -gt 1e-12) {
    throw 'Decimal arithmetic self-test failed.'
}

# Re-derived TTM baseline: FY2025 + 9M2026 - 9M2025.
$baseline = [ordered]@{
    Revenue    = @([decimal]94193, [decimal]74771, [decimal]69629)
    NetIncome  = @([decimal]26804, [decimal]10979, [decimal]21688)
    DA         = @([decimal]7503,  [decimal]6080,  [decimal]5492)
    Capex      = @([decimal]4832,  [decimal]3732,  [decimal]2995)
    TradeWC    = @([decimal]854,   [decimal]1462,  [decimal]2465)
    SBC        = @([decimal]1354,  [decimal]1115,  [decimal]1045)
}

"Decimal test: 100/1.10 = $known"
"TTM baseline"
$baselineTable = foreach ($line in $baseline.Keys) {
    [decimal]$ttm = $baseline[$line][0] + $baseline[$line][1] - $baseline[$line][2]
    [pscustomobject]@{ Line=$line; FY2025=$baseline[$line][0]; NineM2026=$baseline[$line][1]; NineM2025=$baseline[$line][2]; TTM=$ttm }
}
$baselineTable | Format-Table -AutoSize

[decimal]$auditRate = [decimal]0.0486 + [decimal]0.0441
[decimal]$probabilityTotal = 0
foreach ($outcome in $Outcomes) { $probabilityTotal += $outcome.Probability }
"Rate check: 0.0486 + 0.0441 = $auditRate"
"Probability total: $probabilityTotal"

# R1: Stage 03 subtracted gross debt interest but did not include interest income.
# Management's FY2026 net-interest midpoint is $175m. Because stage 03 separately
# values $6.052bn of excess assets, their income is removed at the contemporaneous
# one-month Treasury rate (4.02%); normalized operating net interest is therefore
# $175m + $6.052bn*4.02% = $418.2904m. The difference from stage 03 P1 gross
# interest is held constant in nominal dollars after P1, a conservative judgment.
[decimal]$CompanyNetInterestMidpoint = 175
[decimal]$ExcessAssetShortRate = 0.0402
[decimal]$ExcessAssetIncomeRemoved = $ExcessAssets * $ExcessAssetShortRate
[decimal]$NormalizedP1NetInterest = $CompanyNetInterestMidpoint + $ExcessAssetIncomeRemoved
[decimal]$ModeledP1GrossInterest = $OpeningDebt * $InterestRate[0]
[decimal]$OperatingInterestOffset = $ModeledP1GrossInterest - $NormalizedP1NetInterest

# R2: approximately half of the $9bn talc reserve was current at 2026-09-27,
# while the $9bn itself was explicitly a present value. Stage 03 used only the
# ovarian agreement's $3bn 2027 cap as P1 and treated $9bn as nominal. The latest
# J&J-specific disclosed conversion was $11.6bn PV to $13.5bn nominal at FY2024;
# applying that ratio to $9bn gives $10.47bn. The correction therefore uses the
# disclosed approximately $4.5bn current amount in P1 and retains $0.75bn in
# P2-P9: $10.5bn nominal, close to the company-specific conversion. This remains
# an estimate because the 2026 reserve's exact expected nominal schedule is absent.
$OriginalTalc = @($TalcReserveRelease | ForEach-Object { [decimal]$_ })
[decimal]$PriorTalcPV = 11600
[decimal]$PriorTalcNominal = 13500
[decimal]$AnalogNominalReserve = [decimal]9000*$PriorTalcNominal/$PriorTalcPV
$CurrentClassifiedTalc = @(
    [decimal]4500,
    [decimal]750,[decimal]750,[decimal]750,[decimal]750,
    [decimal]750,[decimal]750,[decimal]750,[decimal]750,
    [decimal]0
)

function Invoke-AuditScenario {
    param(
        [pscustomobject]$Outcome,
        [decimal]$InterestOffset,
        [decimal[]]$TalcSchedule,
        [decimal]$LateIMMarginReduction = 0
    )

    $rows = @()
    [decimal]$debt = $OpeningDebt
    [decimal]$ic = $OpeningInvestedCapital
    [decimal]$priorRevenue = 99335
    $revenue = [ordered]@{}
    $segmentNames = @('IM','MTExOrtho','Ortho')

    for ($j=0; $j -lt 3; $j++) {
        $segment = $segmentNames[$j]
        [decimal]$fy27 = $FY26Segment[$segment] * (1 + $Outcome.FY27GrowthIM[$j])
        $revenue[$segment] = $Q4Segment[$segment] * $Q4RemainingFraction + $fy27 * $FY27IncludedFraction
    }

    for ($t=1; $t -le 10; $t++) {
        $i = $t - 1
        if ($t -gt 1) {
            $revenue.IM *= (1 + $Outcome.GrowthIM[$i-1])
            $revenue.MTExOrtho *= (1 + $Outcome.GrowthMT[$i-1])
            $revenue.Ortho *= (1 + $Outcome.GrowthOrtho[$i-1])
        }

        [decimal]$totalRevenue = $revenue.IM + $revenue.MTExOrtho + $revenue.Ortho
        [decimal]$imMarginUsed = $Outcome.MarginIM[$i]
        if ($Outcome.Id -eq 'O3' -and $t -ge 7) { $imMarginUsed -= $LateIMMarginReduction }
        [decimal]$segmentProfit = $revenue.IM*$imMarginUsed + $revenue.MTExOrtho*$Outcome.MarginMT[$i] + $revenue.Ortho*$Outcome.MarginOrtho[$i]
        [decimal]$corporateCost = $totalRevenue * $Outcome.CorpCost[$i]
        [decimal]$ebit = $segmentProfit - $corporateCost
        [decimal]$grossInterest = $debt * $InterestRate[$i]
        [decimal]$netInterest = $grossInterest - $InterestOffset
        [decimal]$legal = $Outcome.ExtraLegal[$i]
        [decimal]$pretax = $ebit - $netInterest - $legal
        [decimal]$tax = ($ebit-$netInterest)*$Outcome.TaxRate[$i] - $legal*$Outcome.TaxRate[$i]*[decimal]0.5
        if ($tax -lt 0) { $tax = 0 }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $totalRevenue * $Outcome.DARatio[$i]
        [decimal]$capex = $totalRevenue * $Outcome.CapexRatio[$i]
        [decimal]$tradeWC = ($totalRevenue-$priorRevenue) * $TradeWorkingCapitalShare
        [decimal]$talcWC = $TalcSchedule[$i]
        [decimal]$workingCapitalInvestment = $tradeWC + $talcWC
        [decimal]$otherReinvestment = $totalRevenue * $Outcome.OtherReinvRatio[$i]
        [decimal]$netInvestment = $capex-$da+$workingCapitalInvestment+$otherReinvestment
        [decimal]$netBorrowing = $L*$netInvestment
        [decimal]$ownerCash = $netIncome+$da-$capex-$workingCapitalInvestment-$otherReinvestment+$netBorrowing
        [decimal]$openingDebtThisPeriod = $debt
        [decimal]$openingICThisPeriod = $ic
        $debt += $netBorrowing
        $ic += $netInvestment

        $rows += [pscustomobject]@{
            T=$t; IM=$revenue.IM; MTExOrtho=$revenue.MTExOrtho; Ortho=$revenue.Ortho
            Revenue=$totalRevenue; EBIT=$ebit; IMMarginUsed=$imMarginUsed; OpeningDebt=$openingDebtThisPeriod
            GrossInterest=$grossInterest; Interest=$netInterest; Legal=$legal; Tax=$tax
            NetIncome=$netIncome; DA=$da; Capex=$capex; TradeWC=$tradeWC; TalcWC=$talcWC
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OpeningIC=$openingICThisPeriod
            ClosingDebt=$debt; ClosingIC=$ic
            DebtBalanceError=$debt-$openingDebtThisPeriod-$netBorrowing
            ICBalanceError=$ic-$openingICThisPeriod-$netInvestment
        }
        $priorRevenue = $totalRevenue
    }

    if ($Outcome.Id -eq 'O5') {
        [decimal]$pv = $rows[0].OwnerCash / (1+$auditRate)
        [decimal]$unfloored = $pv / $Shares
        return [pscustomobject]@{ Rows=$rows; Terminal=$null; PVExplicit=$pv; PVTerminal=0; EquityValue=$pv; Unfloored=$unfloored; PerShare=[decimal]0 }
    }

    $last = $rows[9]
    [decimal]$terminalRevenue = $last.Revenue*(1+$Outcome.G)
    [decimal]$im11 = $last.IM*(1+$Outcome.G)
    [decimal]$mt11 = $last.MTExOrtho*(1+$Outcome.G)
    [decimal]$ortho11 = $last.Ortho*(1+$Outcome.G)
    [decimal]$imMargin11 = $Outcome.MarginIM[9]
    if ($Outcome.Id -eq 'O3') { $imMargin11 -= $LateIMMarginReduction }
    [decimal]$ebit11 = $im11*$imMargin11 + $mt11*$Outcome.MarginMT[9] + $ortho11*$Outcome.MarginOrtho[9] - $terminalRevenue*$Outcome.CorpCost[9]
    [decimal]$interest11 = $last.ClosingDebt*$InterestRate[9] - $InterestOffset
    [decimal]$tax11 = ($ebit11-$interest11)*$Outcome.TaxRate[9]
    [decimal]$netIncome11 = $ebit11-$interest11-$tax11
    [decimal]$nopat10 = $last.EBIT*(1-$Outcome.TaxRate[9])
    [decimal]$targetRonic = $auditRate*$Outcome.TerminalRonicMultiple
    [decimal]$netInvestment11 = ($nopat10*$Outcome.G)/$targetRonic
    [decimal]$da11 = $terminalRevenue*$Outcome.DARatio[9]
    [decimal]$capex11 = $terminalRevenue*$Outcome.CapexRatio[9]
    [decimal]$wc11 = ($terminalRevenue-$last.Revenue)*$TradeWorkingCapitalShare
    [decimal]$other11 = $netInvestment11-($capex11-$da11+$wc11)
    [decimal]$netBorrowing11 = $L*$netInvestment11
    [decimal]$ownerCash11 = $netIncome11+$da11-$capex11-$wc11-$other11+$netBorrowing11
    [decimal]$terminalValue = $ownerCash11/($auditRate-$Outcome.G)
    [decimal]$pvExplicit = 0
    foreach ($row in $rows) { $pvExplicit += $row.OwnerCash/(Audit-DiscountFactor $auditRate $row.T) }
    [decimal]$pvTerminal = $terminalValue/(Audit-DiscountFactor $auditRate 10)
    [decimal]$equityValue = $pvExplicit+$pvTerminal+$ExcessAssets
    [decimal]$perShare = $equityValue/$Shares
    [decimal]$reinvestmentRate = $netInvestment11/$nopat10
    [decimal]$incrementalNopat = $ebit11*(1-$Outcome.TaxRate[9])-$nopat10
    [decimal]$balanceSheetRonic = $incrementalNopat/$netInvestment11

    $terminal = [pscustomobject]@{
        Revenue=$terminalRevenue; EBIT=$ebit11; Interest=$interest11; NetIncome=$netIncome11
        DA=$da11; Capex=$capex11; WC=$wc11; OtherReinvestment=$other11
        NetInvestment=$netInvestment11; NetBorrowing=$netBorrowing11; OwnerCash=$ownerCash11
        ReinvestmentRate=$reinvestmentRate; ImpliedRONIC=$Outcome.G/$reinvestmentRate
        BalanceSheetRONIC=$balanceSheetRonic; TerminalValue=$terminalValue
    }
    return [pscustomobject]@{ Rows=$rows; Terminal=$terminal; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; EquityValue=$equityValue; Unfloored=$perShare; PerShare=$perShare }
}

$audit = [ordered]@{}
foreach ($outcome in $Outcomes) {
    $original = Invoke-AuditScenario $outcome 0 $OriginalTalc
    $r1 = Invoke-AuditScenario $outcome $OperatingInterestOffset $OriginalTalc
    $corrected = Invoke-AuditScenario $outcome $OperatingInterestOffset $CurrentClassifiedTalc
    [decimal]$lateIMReduction = 0
    $final = $corrected
    if ($outcome.Id -eq 'O3') {
        [decimal]$avgLateOCM = (($corrected.Rows[6..9] | ForEach-Object { $_.OwnerCash/$_.Revenue }) | Measure-Object -Average).Average
        [decimal]$lateMarginSensitivity = (($corrected.Rows[6..9] | ForEach-Object { ($_.IM/$_.Revenue)*(1-$outcome.TaxRate[$_.T-1]) }) | Measure-Object -Average).Average
        $lateIMReduction = ($avgLateOCM-[decimal]0.15)/$lateMarginSensitivity
        $final = Invoke-AuditScenario $outcome $OperatingInterestOffset $CurrentClassifiedTalc $lateIMReduction
    }
    [decimal]$maxDebtError = 0
    [decimal]$maxICError = 0
    foreach ($row in $final.Rows) {
        if ([math]::Abs([double]$row.DebtBalanceError) -gt $maxDebtError) { $maxDebtError=[decimal][math]::Abs([double]$row.DebtBalanceError) }
        if ([math]::Abs([double]$row.ICBalanceError) -gt $maxICError) { $maxICError=[decimal][math]::Abs([double]$row.ICBalanceError) }
    }
    $audit[$outcome.Id] = [pscustomobject]@{ Outcome=$outcome; Original=$original; R1=$r1; Corrected=$corrected; Final=$final; LateIMMarginReduction=$lateIMReduction; MaxDebtError=$maxDebtError; MaxICError=$maxICError }
}

"Interest correction inputs"
[pscustomobject]@{
    CompanyNetInterestMidpoint=$CompanyNetInterestMidpoint
    ExcessAssetShortRate=$ExcessAssetShortRate
    ExcessAssetIncomeRemoved=$ExcessAssetIncomeRemoved
    NormalizedP1NetInterest=$NormalizedP1NetInterest
    ModeledP1GrossInterest=$ModeledP1GrossInterest
    OperatingInterestOffset=$OperatingInterestOffset
} | Format-List

"Outcome recomputation and corrections"
$resultTable = foreach ($id in $audit.Keys) {
    $bundle=$audit[$id]
    [pscustomobject]@{
        ID=$id; Probability=$bundle.Outcome.Probability
        Modeled=$Results[$id].Main.PerShare
        Recomputed=$bundle.Original.PerShare
        AfterR1=$bundle.R1.PerShare
        AfterR2=$bundle.Corrected.PerShare
        Corrected=$bundle.Final.PerShare
        R1Effect=$bundle.R1.PerShare-$bundle.Original.PerShare
        R2Effect=$bundle.Corrected.PerShare-$bundle.R1.PerShare
        R3Effect=$bundle.Final.PerShare-$bundle.Corrected.PerShare
        LateIMMarginReduction=$bundle.LateIMMarginReduction
        UnflooredCorrected=$bundle.Final.Unfloored
        DebtError=$bundle.MaxDebtError; ICError=$bundle.MaxICError
    }
}
$resultTable | Format-Table ID,Probability,@{n='Modeled';e={('{0:N6}'-f$_.Modeled)}},@{n='Recomputed';e={('{0:N6}'-f$_.Recomputed)}},@{n='AfterR1';e={('{0:N6}'-f$_.AfterR1)}},@{n='AfterR2';e={('{0:N6}'-f$_.AfterR2)}},@{n='Corrected';e={('{0:N6}'-f$_.Corrected)}},@{n='R1Effect';e={('{0:+0.000000;-0.000000}'-f$_.R1Effect)}},@{n='R2Effect';e={('{0:+0.000000;-0.000000}'-f$_.R2Effect)}},@{n='R3Effect';e={('{0:+0.000000;-0.000000}'-f$_.R3Effect)}},@{n='IMCut';e={('{0:P4}'-f$_.LateIMMarginReduction)}},@{n='Unfloored';e={('{0:N6}'-f$_.UnflooredCorrected)}},DebtError,ICError -AutoSize

[decimal]$weightedOriginal=0
[decimal]$weightedR1=0
[decimal]$weightedR2=0
[decimal]$weightedCorrected=0
foreach ($id in $audit.Keys) {
    $p=$audit[$id].Outcome.Probability
    $weightedOriginal += $p*$audit[$id].Original.PerShare
    $weightedR1 += $p*$audit[$id].R1.PerShare
    $weightedR2 += $p*$audit[$id].Corrected.PerShare
    $weightedCorrected += $p*$audit[$id].Final.PerShare
}
"Weighted original=$weightedOriginal; after R1=$weightedR1; after R2=$weightedR2; corrected=$weightedCorrected"
"Weighted R1 effect=$($weightedR1-$weightedOriginal); weighted R2 effect=$($weightedR2-$weightedR1); weighted R3 effect=$($weightedCorrected-$weightedR2); total=$($weightedCorrected-$weightedOriginal)"

[decimal]$modeledTalcPV=0
for ($t=1; $t -le 10; $t++) { $modeledTalcPV += $OriginalTalc[$t-1]/(Audit-DiscountFactor $auditRate $t) }
"Original talc cash schedule nominal total=$(($OriginalTalc|Measure-Object -Sum).Sum); PV at r=$modeledTalcPV"
"Prior JNJ talc PV-to-nominal analog: 9000*13500/11600=$AnalogNominalReserve"
"Corrected current-classification schedule nominal total=$(($CurrentClassifiedTalc|Measure-Object -Sum).Sum)"

"Corrected terminal checks"
$terminalTable = foreach ($id in @('O1','O2','O3','O4')) {
    $terminal=$audit[$id].Final.Terminal
    [pscustomobject]@{ID=$id; Revenue=$terminal.Revenue; OwnerCash=$terminal.OwnerCash; ReinvestmentRate=$terminal.ReinvestmentRate; ImpliedRONIC=$terminal.ImpliedRONIC; BalanceSheetRONIC=$terminal.BalanceSheetRONIC}
}
$terminalTable | Format-Table ID,@{n='Revenue';e={('{0:N2}'-f$_.Revenue)}},@{n='OwnerCash';e={('{0:N2}'-f$_.OwnerCash)}},@{n='Reinvestment';e={('{0:P4}'-f$_.ReinvestmentRate)}},@{n='ImpliedRONIC';e={('{0:P4}'-f$_.ImpliedRONIC)}},@{n='BSRONIC';e={('{0:P4}'-f$_.BalanceSheetRONIC)}} -AutoSize

"Corrected period-1 checks"
$period1Table = foreach ($id in $audit.Keys) {
    $row=$audit[$id].Final.Rows[0]
    [pscustomobject]@{ID=$id; Revenue=$row.Revenue; Interest=$row.Interest; NI=$row.NetIncome; DA=$row.DA; Capex=$row.Capex; OwnerCash=$row.OwnerCash; Talc=$row.TalcWC}
}
$period1Table | Format-Table ID,@{n='Revenue';e={('{0:N2}'-f$_.Revenue)}},@{n='Interest';e={('{0:N2}'-f$_.Interest)}},@{n='NI';e={('{0:N2}'-f$_.NI)}},@{n='D&A';e={('{0:N2}'-f$_.DA)}},@{n='Capex';e={('{0:N2}'-f$_.Capex)}},@{n='OwnerCash';e={('{0:N2}'-f$_.OwnerCash)}},Talc -AutoSize

"Corrected partition and stated-range checks"
$partitionTable = foreach ($id in $audit.Keys) {
    $bundle=$audit[$id]
    $rows=$bundle.Final.Rows
    $outcome=$bundle.Outcome
    $growth=@()
    [decimal]$prior=99335
    foreach($row in $rows){$growth += $row.Revenue/$prior-1; $prior=$row.Revenue}
    $ocm=@($rows|ForEach-Object{$_.OwnerCash/$_.Revenue})
    $mtm=@()
    for($i=0;$i-lt10;$i++){$mtm += ($rows[$i].MTExOrtho*$outcome.MarginMT[$i]+$rows[$i].Ortho*$outcome.MarginOrtho[$i])/($rows[$i].MTExOrtho+$rows[$i].Ortho)}
    [decimal]$avgOCM7to10=($ocm[6..9]|Measure-Object -Average).Average
    [decimal]$avgMTM7to10=($mtm[6..9]|Measure-Object -Average).Average
    [decimal]$avgMTM4to6=($mtm[3..5]|Measure-Object -Average).Average
    [bool]$distress=$outcome.DistressFrom -gt 0
    [decimal]$cumLegalP5=($outcome.ExtraLegal[0..4]|Measure-Object -Sum).Sum
    [bool]$o4pass=($cumLegalP5 -gt 15000 -and $outcome.ForcedActionFrom -gt 0)
    [bool]$o1pass=($outcome.RenewalCoverage[5] -ge 1 -and (($outcome.Platforms[6..9] | Measure-Object -Minimum).Minimum) -ge 2 -and $avgMTM7to10 -ge [decimal]0.15 -and $avgOCM7to10 -ge [decimal]0.20)
    [bool]$twoIMContractions=($outcome.GrowthIM[3] -lt 0 -and $outcome.GrowthIM[4] -lt 0)
    [bool]$o3pass=($outcome.RenewalCoverage[5] -lt 1 -and ($twoIMContractions -or $avgMTM4to6 -le [decimal]0.12) -and $avgOCM7to10 -le [decimal]0.15)
    [string]$assignment=if($distress){'O5'}elseif($o4pass){'O4'}elseif($o1pass){'O1'}elseif($o3pass){'O3'}else{'O2'}
    [pscustomobject]@{
        ID=$id; Assignment=$assignment; P6Coverage=$outcome.RenewalCoverage[5]
        MTM4to6=$avgMTM4to6; MTM7to10=$avgMTM7to10; OCM7to10=$avgOCM7to10
        GrowthP1to3Min=($growth[0..2]|Measure-Object -Minimum).Minimum; GrowthP1to3Max=($growth[0..2]|Measure-Object -Maximum).Maximum
        GrowthP4to6Min=($growth[3..5]|Measure-Object -Minimum).Minimum; GrowthP4to6Max=($growth[3..5]|Measure-Object -Maximum).Maximum
        GrowthP7to10Min=($growth[6..9]|Measure-Object -Minimum).Minimum; GrowthP7to10Max=($growth[6..9]|Measure-Object -Maximum).Maximum
        OCMP1to3Min=($ocm[0..2]|Measure-Object -Minimum).Minimum; OCMP1to3Max=($ocm[0..2]|Measure-Object -Maximum).Maximum
        OCMP4to6Min=($ocm[3..5]|Measure-Object -Minimum).Minimum; OCMP4to6Max=($ocm[3..5]|Measure-Object -Maximum).Maximum
        OCMP7to10Min=($ocm[6..9]|Measure-Object -Minimum).Minimum; OCMP7to10Max=($ocm[6..9]|Measure-Object -Maximum).Maximum
    }
}
$partitionTable | Format-Table ID,Assignment,@{n='P6Cover';e={('{0:P0}'-f$_.P6Coverage)}},@{n='MTM4-6';e={('{0:P2}'-f$_.MTM4to6)}},@{n='MTM7-10';e={('{0:P2}'-f$_.MTM7to10)}},@{n='OCM7-10';e={('{0:P2}'-f$_.OCM7to10)}} -AutoSize
$partitionTable | Format-Table ID,@{n='G1-3';e={('{0:P1}..{1:P1}'-f$_.GrowthP1to3Min,$_.GrowthP1to3Max)}},@{n='G4-6';e={('{0:P1}..{1:P1}'-f$_.GrowthP4to6Min,$_.GrowthP4to6Max)}},@{n='G7-10';e={('{0:P1}..{1:P1}'-f$_.GrowthP7to10Min,$_.GrowthP7to10Max)}},@{n='OCM1-3';e={('{0:P1}..{1:P1}'-f$_.OCMP1to3Min,$_.OCMP1to3Max)}},@{n='OCM4-6';e={('{0:P1}..{1:P1}'-f$_.OCMP4to6Min,$_.OCMP4to6Max)}},@{n='OCM7-10';e={('{0:P1}..{1:P1}'-f$_.OCMP7to10Min,$_.OCMP7to10Max)}} -AutoSize

[decimal]$excessAssetPerShareBound = $ExcessAssets/$Shares
[decimal]$weightedExcessAssetBound = ([decimal]1-$audit['O5'].Outcome.Probability)*$excessAssetPerShareBound
"Excess-asset availability bound: per operating outcome=$excessAssetPerShareBound; weighted=$weightedExcessAssetBound"
