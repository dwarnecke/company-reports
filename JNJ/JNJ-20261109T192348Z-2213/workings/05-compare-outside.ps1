Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Stage 05 outside-comparison calculations. USD millions except per-share data.
# Inputs are stated here so the consensus rebase and every diagnostic can be rerun.
$null = . .\04-refute-recompute.ps1

# Primary-source correction: J&J disclosed approximately $0.9bn of remaining
# opioid-settlement payments at 2026-09-27. Exhibit M to the national Janssen
# settlement schedules payments each July through 2031. J&J does not disclose
# the current annual split, so the $900m is spread evenly over P1-P5.
[decimal]$RemainingOpioidSettlement = 900
$OpioidSchedule = @(
    [decimal]180,[decimal]180,[decimal]180,[decimal]180,[decimal]180,
    [decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0
)
$LegalReserveCashSchedule = for ($i=0; $i -lt 10; $i++) {
    [decimal]$CurrentClassifiedTalc[$i] + [decimal]$OpioidSchedule[$i]
}

# Consensus inputs. Simply Wall St's analyst-aggregate table supplies FY2026-28
# revenue and net income. 9M2026 actuals are from J&J's Q3 2026 Form 10-Q.
[decimal]$ConsensusFY26Revenue = 101222
[decimal]$ConsensusFY26NetIncome = 16558
[decimal]$Actual9M26Revenue = 74771
[decimal]$Actual9M26NetIncome = 10979
[decimal]$ConsensusFY27Revenue = 107749
[decimal]$ConsensusFY27NetIncome = 23793
[decimal]$ConsensusFY28Revenue = 116507
[decimal]$ConsensusFY28NetIncome = 27392
[decimal]$FY27ResidualFractionP2 = [decimal]55/[decimal]364
[decimal]$FY28IncludedFractionP2 = [decimal]311/[decimal]364 # leap-year P2 has 366 days

# Outside-method inputs.
[decimal]$WorldMarketAtlasRate = 0.085
[decimal]$WorldMarketAtlasGrowth = 0.025
[decimal]$WorldMarketAtlasTerminalRonic = 0.13
[decimal]$WorldMarketAtlasShares = 2448.6
[decimal]$MorningstarCostOfCapital = 0.072
[decimal]$MCHShares = 2420

# Required arithmetic self-test.
[decimal]$known = [decimal]100/[decimal]1.10
if ([math]::Abs([double]($known-[decimal]90.90909090909090909090909091)) -gt 1e-12) {
    throw 'Decimal arithmetic self-test failed.'
}

function Get-DecimalDiscountFactor([decimal]$Rate, [int]$Period) {
    [decimal]$factor = 1
    for ($k=1; $k -le $Period; $k++) { $factor *= (1+$Rate) }
    return $factor
}

function Get-RebuiltScenario([pscustomobject]$Outcome, [decimal[]]$CashSchedule) {
    [decimal]$lateIMReduction = 0
    $uncut = Invoke-AuditScenario $Outcome $OperatingInterestOffset $CashSchedule
    $final = $uncut
    if ($Outcome.Id -eq 'O3') {
        [decimal]$avgLateOCM = (($uncut.Rows[6..9] | ForEach-Object { $_.OwnerCash/$_.Revenue }) | Measure-Object -Average).Average
        [decimal]$lateMarginSensitivity = (($uncut.Rows[6..9] | ForEach-Object { ($_.IM/$_.Revenue)*(1-$Outcome.TaxRate[$_.T-1]) }) | Measure-Object -Average).Average
        $lateIMReduction = ($avgLateOCM-[decimal]0.15)/$lateMarginSensitivity
        $final = Invoke-AuditScenario $Outcome $OperatingInterestOffset $CashSchedule $lateIMReduction
    }
    return [pscustomobject]@{ Result=$final; LateIMMarginReduction=$lateIMReduction }
}

$compared = [ordered]@{}
foreach ($outcome in $Outcomes) {
    $compared[$outcome.Id] = Get-RebuiltScenario $outcome $LegalReserveCashSchedule
}

[decimal]$weightedBefore = 0
[decimal]$weightedAfter = 0
$correctionTable = foreach ($outcome in $Outcomes) {
    $before = $audit[$outcome.Id].Final
    $after = $compared[$outcome.Id].Result
    $weightedBefore += $outcome.Probability*$before.PerShare
    $weightedAfter += $outcome.Probability*$after.PerShare
    [pscustomobject]@{
        ID=$outcome.Id; Probability=$outcome.Probability
        Before=$before.PerShare; After=$after.PerShare
        Effect=$after.PerShare-$before.PerShare
        ExplicitPV=$after.PVExplicit; TerminalPV=$after.PVTerminal
        EquityValue=$after.EquityValue; Unfloored=$after.Unfloored
        LateIMMarginReduction=$compared[$outcome.Id].LateIMMarginReduction
    }
}

# Rebase annual consensus onto the same valuation-date periods.
[decimal]$ConsensusQ4Revenue = $ConsensusFY26Revenue-$Actual9M26Revenue
[decimal]$ConsensusQ4NetIncome = $ConsensusFY26NetIncome-$Actual9M26NetIncome
[decimal]$ConsensusP1Revenue = $ConsensusQ4Revenue*$Q4RemainingFraction + $ConsensusFY27Revenue*$FY27IncludedFraction
[decimal]$ConsensusP1NetIncome = $ConsensusQ4NetIncome*$Q4RemainingFraction + $ConsensusFY27NetIncome*$FY27IncludedFraction
[decimal]$ConsensusP2Revenue = $ConsensusFY27Revenue*$FY27ResidualFractionP2 + $ConsensusFY28Revenue*$FY28IncludedFractionP2
[decimal]$ConsensusP2NetIncome = $ConsensusFY27NetIncome*$FY27ResidualFractionP2 + $ConsensusFY28NetIncome*$FY28IncludedFractionP2

function Get-ModelPeriod([int]$Index) {
    [decimal]$revenue = 0
    [decimal]$netIncome = 0
    foreach ($outcome in $Outcomes) {
        $row = $compared[$outcome.Id].Result.Rows[$Index]
        $revenue += $outcome.Probability*$row.Revenue
        $netIncome += $outcome.Probability*$row.NetIncome
    }
    return [pscustomobject]@{ Revenue=$revenue; NetIncome=$netIncome; EPS=$netIncome/$Shares }
}

$modelP1 = Get-ModelPeriod 0
$modelP2 = Get-ModelPeriod 1
$o2p1 = $compared['O2'].Result.Rows[0]
$o2p2 = $compared['O2'].Result.Rows[1]

$consensusTable = @(
    [pscustomobject]@{Period='P1 to 2027-11-08'; Series='GAAP consensus, rebased'; Revenue=$ConsensusP1Revenue; NetIncome=$ConsensusP1NetIncome; EPS=$ConsensusP1NetIncome/$Shares},
    [pscustomobject]@{Period='P1 to 2027-11-08'; Series='Probability-weighted model'; Revenue=$modelP1.Revenue; NetIncome=$modelP1.NetIncome; EPS=$modelP1.EPS},
    [pscustomobject]@{Period='P1 to 2027-11-08'; Series='O2 Managed Transition'; Revenue=$o2p1.Revenue; NetIncome=$o2p1.NetIncome; EPS=$o2p1.NetIncome/$Shares},
    [pscustomobject]@{Period='P2 to 2028-11-08'; Series='GAAP consensus, rebased'; Revenue=$ConsensusP2Revenue; NetIncome=$ConsensusP2NetIncome; EPS=$ConsensusP2NetIncome/$Shares},
    [pscustomobject]@{Period='P2 to 2028-11-08'; Series='Probability-weighted model'; Revenue=$modelP2.Revenue; NetIncome=$modelP2.NetIncome; EPS=$modelP2.EPS},
    [pscustomobject]@{Period='P2 to 2028-11-08'; Series='O2 Managed Transition'; Revenue=$o2p2.Revenue; NetIncome=$o2p2.NetIncome; EPS=$o2p2.NetIncome/$Shares}
)

# Gap convention: consensus minus O2. Basis is the after-tax income on excess
# assets that the owner-cash model deliberately removes but reported GAAP earnings
# include. Scale is the revenue difference at O2's modeled net margin. Margin is
# the exact residual, including any unidentifiable GAAP/adjusted-basis differences.
function Get-Gap([decimal]$ConsensusRevenue,[decimal]$ConsensusNI,[pscustomobject]$O2Row,[int]$TaxIndex) {
    [decimal]$gap = $ConsensusNI-$O2Row.NetIncome
    [decimal]$basis = $ExcessAssetIncomeRemoved*(1-$audit['O2'].Outcome.TaxRate[$TaxIndex])
    [decimal]$netMargin = $O2Row.NetIncome/$O2Row.Revenue
    [decimal]$scale = ($ConsensusRevenue-$O2Row.Revenue)*$netMargin
    [decimal]$margin = $gap-$basis-$scale
    return [pscustomobject]@{ Gap=$gap; Basis=$basis; Scale=$scale; Margin=$margin; Check=$basis+$scale+$margin-$gap; O2NetMargin=$netMargin }
}
$gapP1 = Get-Gap $ConsensusP1Revenue $ConsensusP1NetIncome $o2p1 0
$gapP2 = Get-Gap $ConsensusP2Revenue $ConsensusP2NetIncome $o2p2 1

# Diagnostic value helpers. They do not alter the adopted model.
function Get-ValueAtAlternativeRate([pscustomobject]$Result,[decimal]$Rate) {
    if ($Result.Rows.Count -eq 0) { throw 'Missing rows.' }
    if ($Result.Terminal -eq $null) {
        [decimal]$v = $Result.Rows[0].OwnerCash/(1+$Rate)/$Shares
        if ($v -lt 0) { return [decimal]0 }
        return $v
    }
    [decimal]$pv = 0
    foreach ($row in $Result.Rows) { $pv += $row.OwnerCash/(Get-DecimalDiscountFactor $Rate $row.T) }
    $pv += ($Result.Terminal.OwnerCash/($Rate-$Result.OutcomeG))/(Get-DecimalDiscountFactor $Rate 10)
    $pv += $ExcessAssets
    return $pv/$Shares
}

# The audit result does not carry Outcome/G as top-level properties, so rate
# diagnostics use this wrapper to supply the outcome terminal growth.
function Get-RateValue([string]$Id,[decimal]$Rate) {
    $result=$compared[$Id].Result
    $outcome=$audit[$Id].Outcome
    if ($Id -eq 'O5') { return [decimal]0 }
    [decimal]$pv=0
    foreach($row in $result.Rows){$pv += $row.OwnerCash/(Get-DecimalDiscountFactor $Rate $row.T)}
    $pv += ($result.Terminal.OwnerCash/($Rate-$outcome.G))/(Get-DecimalDiscountFactor $Rate 10)
    $pv += $ExcessAssets
    return $pv/$Shares
}

function Get-MidyearValue([string]$Id) {
    if ($Id -eq 'O5') { return [decimal]0 }
    $result=$compared[$Id].Result
    [decimal]$halfYearFactor=[decimal][math]::Sqrt([double](1+$auditRate))
    return (($result.PVExplicit+$result.PVTerminal)*$halfYearFactor+$ExcessAssets)/$Shares
}

function Get-TerminalConventionValue([string]$Id,[decimal]$Growth,[decimal]$Ronic) {
    if ($Id -eq 'O5') { return [decimal]0 }
    $result=$compared[$Id].Result
    $outcome=$audit[$Id].Outcome
    $last=$result.Rows[9]
    [decimal]$terminalRevenue=$last.Revenue*(1+$Growth)
    [decimal]$im11=$last.IM*(1+$Growth)
    [decimal]$mt11=$last.MTExOrtho*(1+$Growth)
    [decimal]$ortho11=$last.Ortho*(1+$Growth)
    [decimal]$imMargin11=$outcome.MarginIM[9]
    if($Id -eq 'O3'){$imMargin11-=$compared[$Id].LateIMMarginReduction}
    [decimal]$ebit11=$im11*$imMargin11+$mt11*$outcome.MarginMT[9]+$ortho11*$outcome.MarginOrtho[9]-$terminalRevenue*$outcome.CorpCost[9]
    [decimal]$interest11=$last.ClosingDebt*$InterestRate[9]-$OperatingInterestOffset
    [decimal]$tax11=($ebit11-$interest11)*$outcome.TaxRate[9]
    [decimal]$netIncome11=$ebit11-$interest11-$tax11
    [decimal]$nopat10=$last.EBIT*(1-$outcome.TaxRate[9])
    [decimal]$netInvestment11=($nopat10*$Growth)/$Ronic
    [decimal]$ownerCash11=$netIncome11-(1-$L)*$netInvestment11
    [decimal]$terminalPV=($ownerCash11/($auditRate-$Growth))/(Get-DecimalDiscountFactor $auditRate 10)
    return ($result.PVExplicit+$terminalPV+$ExcessAssets)/$Shares
}

function Get-ShareCountValue([string]$Id,[decimal]$OutsideShares) {
    if ($Id -eq 'O5') { return [decimal]0 }
    return $compared[$Id].Result.EquityValue/$OutsideShares
}

function Get-WeightedDiagnostic([scriptblock]$ValueFunction) {
    [decimal]$weighted=0
    foreach($outcome in $Outcomes){$weighted += $outcome.Probability*(& $ValueFunction $outcome.Id)}
    return $weighted
}

$wmaRateWeighted=Get-WeightedDiagnostic { param($id) Get-RateValue $id $WorldMarketAtlasRate }
$morningstarRateWeighted=Get-WeightedDiagnostic { param($id) Get-RateValue $id $MorningstarCostOfCapital }
$midyearWeighted=Get-WeightedDiagnostic { param($id) Get-MidyearValue $id }
$wmaGrowthWeighted=Get-WeightedDiagnostic { param($id) $outcome=$audit[$id].Outcome; Get-TerminalConventionValue $id $WorldMarketAtlasGrowth ($auditRate*$outcome.TerminalRonicMultiple) }
$wmaRonicWeighted=Get-WeightedDiagnostic { param($id) $outcome=$audit[$id].Outcome; Get-TerminalConventionValue $id $outcome.G $WorldMarketAtlasTerminalRonic }
$wmaSharesWeighted=Get-WeightedDiagnostic { param($id) Get-ShareCountValue $id $WorldMarketAtlasShares }
$mchSharesWeighted=Get-WeightedDiagnostic { param($id) Get-ShareCountValue $id $MCHShares }

$ronicByOutcome = foreach($outcome in $Outcomes){
    if($outcome.Id -eq 'O5'){continue}
    [decimal]$outside=Get-TerminalConventionValue $outcome.Id $outcome.G $WorldMarketAtlasTerminalRonic
    [pscustomobject]@{ID=$outcome.Id; Current=$compared[$outcome.Id].Result.PerShare; OutsideRONIC=$outside; Effect=$outside-$compared[$outcome.Id].Result.PerShare}
}

$diagnosticByOutcome = foreach($outcome in $Outcomes){
    $id=$outcome.Id
    [decimal]$current=$compared[$id].Result.PerShare
    [decimal]$rate85=Get-RateValue $id $WorldMarketAtlasRate
    [decimal]$rate72=Get-RateValue $id $MorningstarCostOfCapital
    [decimal]$midyear=Get-MidyearValue $id
    [decimal]$growth25=if($id -eq 'O5'){0}else{Get-TerminalConventionValue $id $WorldMarketAtlasGrowth ($auditRate*$outcome.TerminalRonicMultiple)}
    [decimal]$ronic13=if($id -eq 'O5'){0}else{Get-TerminalConventionValue $id $outcome.G $WorldMarketAtlasTerminalRonic}
    [decimal]$sharesWMA=Get-ShareCountValue $id $WorldMarketAtlasShares
    [decimal]$sharesMCH=Get-ShareCountValue $id $MCHShares
    [pscustomobject]@{
        ID=$id; Current=$current
        Rate85Effect=$rate85-$current; Rate72Effect=$rate72-$current
        MidyearEffect=$midyear-$current; Growth25Effect=$growth25-$current
        Ronic13Effect=$ronic13-$current
        WMASharesEffect=$sharesWMA-$current; MCHSharesEffect=$sharesMCH-$current
    }
}

$partitionAfter = foreach($outcome in $Outcomes){
    $rows=$compared[$outcome.Id].Result.Rows
    [decimal]$avgLateOCM=(($rows[6..9]|ForEach-Object{$_.OwnerCash/$_.Revenue})|Measure-Object -Average).Average
    [decimal]$avgLateMTM=((6..9|ForEach-Object{($rows[$_].MTExOrtho*$outcome.MarginMT[$_]+$rows[$_].Ortho*$outcome.MarginOrtho[$_])/($rows[$_].MTExOrtho+$rows[$_].Ortho)})|Measure-Object -Average).Average
    [decimal]$avgMidMTM=((3..5|ForEach-Object{($rows[$_].MTExOrtho*$outcome.MarginMT[$_]+$rows[$_].Ortho*$outcome.MarginOrtho[$_])/($rows[$_].MTExOrtho+$rows[$_].Ortho)})|Measure-Object -Average).Average
    [bool]$distress=$outcome.DistressFrom -gt 0
    [bool]$o4pass=(($outcome.ExtraLegal[0..4]|Measure-Object -Sum).Sum -gt 15000 -and $outcome.ForcedActionFrom -gt 0)
    [bool]$o1pass=($outcome.RenewalCoverage[5] -ge 1 -and (($outcome.Platforms[6..9]|Measure-Object -Minimum).Minimum) -ge 2 -and $avgLateMTM -ge .15 -and $avgLateOCM -ge .20)
    [bool]$o3pass=($outcome.RenewalCoverage[5] -lt 1 -and (($outcome.GrowthIM[3] -lt 0 -and $outcome.GrowthIM[4] -lt 0) -or $avgMidMTM -le .12) -and $avgLateOCM -le .15)
    [string]$assignment=if($distress){'O5'}elseif($o4pass){'O4'}elseif($o1pass){'O1'}elseif($o3pass){'O3'}else{'O2'}
    [pscustomobject]@{ID=$outcome.Id; LateOCM=$avgLateOCM; LateMTM=$avgLateMTM; Assignment=$assignment}
}

"Decimal test: 100/1.10 = $known"
"Opioid schedule total=$(($OpioidSchedule|Measure-Object -Sum).Sum); combined legal reserve schedule total=$(($LegalReserveCashSchedule|Measure-Object -Sum).Sum)"
"Correction"
$correctionTable | Format-Table ID,@{n='Before';e={('{0:N6}'-f$_.Before)}},@{n='After';e={('{0:N6}'-f$_.After)}},@{n='Effect';e={('{0:+0.000000;-0.000000}'-f$_.Effect)}},@{n='ExplicitPV';e={('{0:N2}'-f$_.ExplicitPV)}},@{n='TerminalPV';e={('{0:N2}'-f$_.TerminalPV)}},@{n='IMCut';e={('{0:P6}'-f$_.LateIMMarginReduction)}} -AutoSize
"Weighted before=$weightedBefore; weighted after=$weightedAfter; effect=$($weightedAfter-$weightedBefore)"
"Consensus annual-to-period inputs and outputs"
[pscustomobject]@{Q4Revenue=$ConsensusQ4Revenue; Q4NI=$ConsensusQ4NetIncome; P1Revenue=$ConsensusP1Revenue; P1NI=$ConsensusP1NetIncome; P2Revenue=$ConsensusP2Revenue; P2NI=$ConsensusP2NetIncome} | Format-List
$consensusTable | Format-Table Period,Series,@{n='Revenue';e={('{0:N2}'-f$_.Revenue)}},@{n='NetIncome';e={('{0:N2}'-f$_.NetIncome)}},@{n='EPS';e={('{0:N4}'-f$_.EPS)}} -AutoSize
"Gaps: consensus minus O2"
[pscustomobject]@{Period='P1';Gap=$gapP1.Gap;Basis=$gapP1.Basis;Scale=$gapP1.Scale;Margin=$gapP1.Margin;Check=$gapP1.Check;O2Margin=$gapP1.O2NetMargin},[pscustomobject]@{Period='P2';Gap=$gapP2.Gap;Basis=$gapP2.Basis;Scale=$gapP2.Scale;Margin=$gapP2.Margin;Check=$gapP2.Check;O2Margin=$gapP2.O2NetMargin} | Format-Table Period,@{n='Gap';e={('{0:N4}'-f$_.Gap)}},@{n='Basis';e={('{0:N4}'-f$_.Basis)}},@{n='Scale';e={('{0:N4}'-f$_.Scale)}},@{n='Margin';e={('{0:N4}'-f$_.Margin)}},Check,@{n='O2Margin';e={('{0:P4}'-f$_.O2Margin)}} -AutoSize
"Weighted outside-method diagnostics"
[pscustomobject]@{
    Adopted=$weightedAfter
    WMA_Rate85=$wmaRateWeighted; WMA_RateEffect=$wmaRateWeighted-$weightedAfter
    Morningstar_Rate72=$morningstarRateWeighted; Morningstar_RateEffect=$morningstarRateWeighted-$weightedAfter
    WMA_Midyear=$midyearWeighted; WMA_MidyearEffect=$midyearWeighted-$weightedAfter
    WMA_Growth25=$wmaGrowthWeighted; WMA_GrowthEffect=$wmaGrowthWeighted-$weightedAfter
    WMA_RONIC13=$wmaRonicWeighted; WMA_RONICEffect=$wmaRonicWeighted-$weightedAfter
    WMA_Shares2448_6=$wmaSharesWeighted; WMA_SharesEffect=$wmaSharesWeighted-$weightedAfter
    MCH_Shares2420=$mchSharesWeighted; MCH_SharesEffect=$mchSharesWeighted-$weightedAfter
} | Format-List
"13% terminal RONIC effect by outcome"
$ronicByOutcome | Format-Table ID,@{n='Current';e={('{0:N6}'-f$_.Current)}},@{n='RONIC13';e={('{0:N6}'-f$_.OutsideRONIC)}},@{n='Effect';e={('{0:+0.000000;-0.000000}'-f$_.Effect)}} -AutoSize
"All diagnostic effects by outcome"
$diagnosticByOutcome | Format-Table ID,@{n='Rate8.5';e={('{0:+0.000;-0.000}'-f$_.Rate85Effect)}},@{n='Rate7.2';e={('{0:+0.000;-0.000}'-f$_.Rate72Effect)}},@{n='Midyear';e={('{0:+0.000;-0.000}'-f$_.MidyearEffect)}},@{n='g2.5';e={('{0:+0.000;-0.000}'-f$_.Growth25Effect)}},@{n='RONIC13';e={('{0:+0.000;-0.000}'-f$_.Ronic13Effect)}},@{n='WMAshares';e={('{0:+0.000;-0.000}'-f$_.WMASharesEffect)}},@{n='MCHshares';e={('{0:+0.000;-0.000}'-f$_.MCHSharesEffect)}} -AutoSize
"Partition assignments after opioid correction"
$partitionAfter | Format-Table ID,@{n='LateOCM';e={('{0:P6}'-f$_.LateOCM)}},@{n='LateMTM';e={('{0:P4}'-f$_.LateMTM)}},Assignment -AutoSize
