# Walmart Inc. (WMT) review-stage independent final audit
# Valuation date: 2026-11-15. Monetary amounts are USD millions except per-share values.
# All calculation arithmetic uses [decimal]; discount factors use repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Load only the outcome driver arrays from the refute script. The valuation calculations
# below are independently implemented and all touched balance-sheet inputs are rebuilt.
. .\04-refute-recompute.ps1 | Out-Null
$ReviewOutcomes = $Outcomes

# Policy and market-rate inputs.
[decimal]$rvTreasury = 0.0515
[decimal]$rvERP = 0.0441
[decimal]$rvRate = $rvTreasury + $rvERP
[decimal]$rvShares = 7957.746241

# Independently rebuilt TTM baseline: FY2026 + H1 FY2027 - H1 FY2026.
[decimal]$rvTTMRevenue = 713163 + 365688 - 343011
[decimal]$rvTTMCommonNI = 21893 + 11696 - 11513
[decimal]$rvTTMDA = 14203 + 7746 - 6856
[decimal]$rvTTMCapex = 26642 + 14181 - 11409
[decimal]$rvTTMWC = -752 + 2663 - 1149
[decimal]$rvTTMNetBorrow = 4881 + 5850 - 3867
[decimal]$rvTTMOther = 53
[decimal]$rvTTMOwner = $rvTTMCommonNI + $rvTTMDA - $rvTTMCapex - $rvTTMWC - $rvTTMOther + $rvTTMNetBorrow

# TTM segment driver bases.
[decimal]$rvBaseUS = 485599 + 244034 - 234359
[decimal]$rvBaseIntl = 131988 + 71159 - 61715
[decimal]$rvBaseSams = 95540 + 50446 - 46926
[decimal]$rvBaseCorp = 36 + 49 - 11

# July 31, 2026 operating balance sheet, rebuilt from filing line items.
[decimal]$rvFiledDebt = 10479 + 3470 + 36462 + 880 + 5952
[decimal]$rvFiledCash = 11529
[decimal]$rvInvestments = 4867
[decimal]$rvCashFloor = 13500
[decimal]$rvOperatingWC = 88703 - 64318 - 30074 - 746
[decimal]$rvLongLived = 142482 + 15650 + 6178 + 28260 + (12641 - 4867)
[decimal]$rvOtherOperatingLiabilities = 1714 + 14798 + 16273
[decimal]$rvFiledIC = $rvOperatingWC + $rvLongLived - $rvOtherOperatingLiabilities
[decimal]$rvFiledL = $rvFiledDebt / $rvFiledIC

# October 23 offering. CAD amounts translated at C$1.4106/US$.
[decimal]$rvFX = 1.4106
[decimal]$rvNewPrincipal = 3000 + 5000/$rvFX
[decimal]$rvNewProceeds = 2983.579345 + 4975.860825/$rvFX
[decimal]$rvProFormaDebt = $rvFiledDebt + $rvNewPrincipal
[decimal]$rvProFormaCash = $rvFiledCash + $rvNewProceeds
[decimal]$rvNewExcessCash = [math]::Max([decimal]0,$rvProFormaCash-$rvCashFloor)
[decimal]$rvOperatingCashIncrease = ($rvProFormaCash-$rvNewExcessCash)-$rvFiledCash
[decimal]$rvExcessAssets = $rvInvestments + $rvNewExcessCash
[decimal]$rvProFormaIC = $rvFiledIC + $rvOperatingCashIncrease
[decimal]$rvProFormaL = $rvProFormaDebt/$rvProFormaIC

$rvNotes = @(
    [pscustomobject]@{Principal=[decimal]750;Coupon=[decimal]0.0505;Maturity=2029},
    [pscustomobject]@{Principal=[decimal]500;Coupon=[decimal]0.0515;Maturity=2031},
    [pscustomobject]@{Principal=[decimal]1000;Coupon=[decimal]0.0535;Maturity=2033},
    [pscustomobject]@{Principal=[decimal]750;Coupon=[decimal]0.0555;Maturity=2036},
    [pscustomobject]@{Principal=([decimal]750/$rvFX);Coupon=[decimal]0.0415;Maturity=2030},
    [pscustomobject]@{Principal=([decimal]2000/$rvFX);Coupon=[decimal]0.0445;Maturity=2033},
    [pscustomobject]@{Principal=([decimal]1750/$rvFX);Coupon=[decimal]0.0495;Maturity=2038},
    [pscustomobject]@{Principal=([decimal]500/$rvFX);Coupon=[decimal]0.0525;Maturity=2056}
)
[decimal[]]$rvInterestPath = @(0.0360,0.0385,0.0410,0.0430,0.0445,0.0455,0.0465,0.0470,0.0475,0.0475)

function RvN2([decimal]$x){ return $x.ToString('N2') }

function Get-RvNewNoteInterest {
    param([int]$EndYear)
    [decimal]$principal=0; [decimal]$interest=0
    foreach($note in $rvNotes){
        if($note.Maturity -ge $EndYear){
            $principal += $note.Principal
            $interest += $note.Principal*$note.Coupon
        }
    }
    [pscustomobject]@{Principal=$principal;Interest=$interest}
}

function Build-RvRunRates {
    param([hashtable]$Outcome,[switch]$HoldPreFade)
    [decimal]$us=$rvBaseUS;[decimal]$intl=$rvBaseIntl;[decimal]$sams=$rvBaseSams;[decimal]$corp=$rvBaseCorp
    $result=@()
    for($t=1;$t -le 10;$t++){
        $i=$t-1
        $j=if($HoldPreFade -and $t -gt 5){4}else{$i}
        $us*=1+$Outcome.USGrowth[$j]
        $intl*=1+$Outcome.IntlGrowth[$j]
        $sams*=1+$Outcome.SamsGrowth[$j]
        $corp*=1+$Outcome.CorpGrowth[$j]
        $result += [pscustomobject]@{US=$us;Intl=$intl;Sams=$sams;Corp=$corp}
    }
    return $result
}

function Invoke-RvDCF {
    param(
        [hashtable]$Outcome,
        [ValidateSet('Original','DebtCorrected','Final')] [string]$Case,
        [switch]$HoldPreFade,
        [switch]$BugInterestIndex
    )
    [bool]$debtFix=$Case -ne 'Original'
    [bool]$timingFix=$Case -eq 'Final'
    [decimal]$openingDebt=if($debtFix){$rvProFormaDebt}else{$rvFiledDebt}
    [decimal]$openingIC=if($debtFix){$rvProFormaIC}else{$rvFiledIC}
    [decimal]$leverage=if($debtFix){$rvProFormaL}else{$rvFiledL}
    [decimal]$excess=if($debtFix){$rvExcessAssets}else{$rvInvestments}
    [decimal]$debt=$openingDebt
    [decimal]$longLived=$rvLongLived
    [decimal]$operatingWC=$rvOperatingWC+$(if($debtFix){$rvOperatingCashIncrease}else{0})
    [decimal]$df=1;[decimal]$pv=0
    $run=Build-RvRunRates -Outcome $Outcome -HoldPreFade:$HoldPreFade

    # Fiscal 2027 guide proxy and latest-quarter segment mix.
    [decimal]$guideTotal=713163*(1+[decimal]0.045)
    [decimal]$qUS=125939*4;[decimal]$qIntl=35624*4;[decimal]$qSams=26367*4;[decimal]$qCorp=7*4
    [decimal]$qTotal=$qUS+$qIntl+$qSams+$qCorp
    $f0=[pscustomobject]@{US=$guideTotal*$qUS/$qTotal;Intl=$guideTotal*$qIntl/$qTotal;Sams=$guideTotal*$qSams/$qTotal;Corp=$guideTotal*$qCorp/$qTotal}

    $schedule=@()
    for($t=1;$t -le 10;$t++){
        $i=$t-1
        $j=if($HoldPreFade -and $t -gt 5){4}else{$i}
        if($timingFix){
            $prior=if($t -eq 1){$f0}else{$run[$t-2]}
            $current=$run[$t-1]
            [decimal]$us=$prior.US*([decimal]2.5/12)+$current.US*([decimal]9.5/12)
            [decimal]$intl=$prior.Intl*([decimal]2.5/12)+$current.Intl*([decimal]9.5/12)
            [decimal]$sams=$prior.Sams*([decimal]2.5/12)+$current.Sams*([decimal]9.5/12)
            [decimal]$corp=$prior.Corp*([decimal]2.5/12)+$current.Corp*([decimal]9.5/12)
        } else {
            [decimal]$us=$run[$i].US;[decimal]$intl=$run[$i].Intl;[decimal]$sams=$run[$i].Sams;[decimal]$corp=$run[$i].Corp
        }
        [decimal]$revenue=$us+$intl+$sams+$corp
        [decimal]$oi=$us*$Outcome.USMargin[$j]+$intl*$Outcome.IntlMargin[$j]+$sams*$Outcome.SamsMargin[$j]-$revenue*$Outcome.CorpExpense[$j]
        [decimal]$openingPeriodDebt=$debt
        [int]$rateIndex=if($BugInterestIndex -and $HoldPreFade -and $t -gt 5){4}else{$i}
        if($debtFix){
            $newNotes=Get-RvNewNoteInterest -EndYear (2027+$i)
            [decimal]$interest=($openingPeriodDebt-$newNotes.Principal)*$rvInterestPath[$rateIndex]+$newNotes.Interest
        } else {
            [decimal]$interest=$openingPeriodDebt*$rvInterestPath[$rateIndex]
        }
        [decimal]$commonNI=($oi-$interest)*(1-$Outcome.TaxRate)-$revenue*$Outcome.NCIPctRevenue
        [decimal]$da=$revenue*$Outcome.DA[$j]
        [decimal]$capex=$revenue*$Outcome.Capex[$j]
        [decimal]$wc=$revenue*$Outcome.WC[$j]
        [decimal]$other=$revenue*$Outcome.Other[$j]
        [decimal]$netInvestment=$capex-$da+$wc+$other
        [decimal]$netBorrow=$leverage*$netInvestment
        [decimal]$owner=$commonNI+$da-$capex-$wc-$other+$netBorrow
        $debt+=$netBorrow
        $longLived+=$capex-$da+$other
        $operatingWC+=$wc
        [decimal]$ic=$longLived+$operatingWC-$rvOtherOperatingLiabilities
        $df*=1+$rvRate
        [decimal]$periodPV=$owner/$df
        $pv+=$periodPV
        $schedule += [pscustomobject]@{Period=$t;Revenue=$revenue;OI=$oi;CommonNI=$commonNI;DA=$da;Capex=$capex;WC=$wc;Other=$other;NetInvestment=$netInvestment;NetBorrow=$netBorrow;Owner=$owner;Debt=$debt;IC=$ic;PV=$periodPV}
    }

    [decimal]$g=$Outcome.TerminalGrowth
    $last=$schedule[-1]
    if($timingFix){
        $f10=$run[-1]
        [decimal]$tUS=$f10.US*([decimal]2.5/12)+$f10.US*(1+$g)*([decimal]9.5/12)
        [decimal]$tIntl=$f10.Intl*([decimal]2.5/12)+$f10.Intl*(1+$g)*([decimal]9.5/12)
        [decimal]$tSams=$f10.Sams*([decimal]2.5/12)+$f10.Sams*(1+$g)*([decimal]9.5/12)
        [decimal]$tCorp=$f10.Corp*([decimal]2.5/12)+$f10.Corp*(1+$g)*([decimal]9.5/12)
    } else {
        [decimal]$tUS=$run[-1].US*(1+$g);[decimal]$tIntl=$run[-1].Intl*(1+$g);[decimal]$tSams=$run[-1].Sams*(1+$g);[decimal]$tCorp=$run[-1].Corp*(1+$g)
    }
    [decimal]$tRevenue=$tUS+$tIntl+$tSams+$tCorp
    [int]$terminalDriverIndex=if($HoldPreFade){4}else{9}
    [decimal]$tOI=$tUS*$Outcome.USMargin[$terminalDriverIndex]+$tIntl*$Outcome.IntlMargin[$terminalDriverIndex]+$tSams*$Outcome.SamsMargin[$terminalDriverIndex]-$tRevenue*$Outcome.CorpExpense[$terminalDriverIndex]
    [int]$terminalRateIndex=if($BugInterestIndex -and $HoldPreFade){4}else{9}
    if($debtFix){
        $terminalNotes=Get-RvNewNoteInterest -EndYear 2037
        [decimal]$tInterest=($last.Debt-$terminalNotes.Principal)*$rvInterestPath[$terminalRateIndex]+$terminalNotes.Interest
    } else {
        [decimal]$tInterest=$last.Debt*$rvInterestPath[$terminalRateIndex]
    }
    [decimal]$tCommonNI=($tOI-$tInterest)*(1-$Outcome.TaxRate)-$tRevenue*$Outcome.NCIPctRevenue
    [decimal]$tDA=$tRevenue*$Outcome.DA[$terminalDriverIndex]
    [decimal]$tCapex=$tRevenue*$Outcome.Capex[$terminalDriverIndex]
    [decimal]$tWC=$tRevenue*$Outcome.WC[$terminalDriverIndex]
    [decimal]$tOther=$tRevenue*$Outcome.Other[$terminalDriverIndex]
    [decimal]$tNetInvestment=$tCapex-$tDA+$tWC+$tOther
    [decimal]$tBorrow=$leverage*$tNetInvestment
    [decimal]$tOwner=$tCommonNI+$tDA-$tCapex-$tWC-$tOther+$tBorrow
    [decimal]$pvTerminal=($tOwner/($rvRate-$g))/$df
    [decimal]$unfloored=$pv+$pvTerminal+$excess
    [decimal]$perShare=if($unfloored -lt 0){0}else{$unfloored/$rvShares}
    [pscustomobject]@{ID=$Outcome.ID;Name=$Outcome.Name;Probability=$Outcome.Probability;Schedule=$schedule;PVExplicit=$pv;PVTerminal=$pvTerminal;Excess=$excess;Unfloored=$unfloored;PerShare=$perShare;TerminalRevenue=$tRevenue;TerminalOwner=$tOwner}
}

"KNOWN TEST: 1.25 + 2.75 = $([decimal]1.25+[decimal]2.75); repeated 1.10 x 1.10 = $([decimal]1.10*[decimal]1.10)"
"BASELINE: Revenue=$(RvN2 $rvTTMRevenue)|CommonNI=$(RvN2 $rvTTMCommonNI)|DA=$(RvN2 $rvTTMDA)|Capex=$(RvN2 $rvTTMCapex)|WC=$(RvN2 $rvTTMWC)|Other=$(RvN2 $rvTTMOther)|NetBorrow=$(RvN2 $rvTTMNetBorrow)|Owner=$(RvN2 $rvTTMOwner)"
"OPENING: FiledDebt=$(RvN2 $rvFiledDebt)|FiledIC=$(RvN2 $rvFiledIC)|FiledL=$(RvN2 ($rvFiledL*100))%|NewPrincipal=$(RvN2 $rvNewPrincipal)|NewProceeds=$(RvN2 $rvNewProceeds)|FinalDebt=$(RvN2 $rvProFormaDebt)|FinalIC=$(RvN2 $rvProFormaIC)|FinalL=$(RvN2 ($rvProFormaL*100))%|Excess=$(RvN2 $rvExcessAssets)"

$audit=@()
[decimal]$probabilitySum=0
[decimal]$weightedOriginal=0;[decimal]$weightedDebt=0;[decimal]$weightedFinal=0
[decimal]$weightedR1=0;[decimal]$weightedR2=0;[decimal]$weightedR3=0
"RECOMPUTATION: ID|Original|DebtCorrected|Final|PVExplicit|PVTerminal|ExcessAssets|R1Effect|R2Effect"
foreach($outcome in $ReviewOutcomes){
    $original=Invoke-RvDCF -Outcome $outcome -Case Original
    $debt=Invoke-RvDCF -Outcome $outcome -Case DebtCorrected
    $final=Invoke-RvDCF -Outcome $outcome -Case Final
    $preFadeBug=Invoke-RvDCF -Outcome $outcome -Case Original -HoldPreFade -BugInterestIndex
    $preFadeFixed=Invoke-RvDCF -Outcome $outcome -Case Original -HoldPreFade
    [decimal]$r1=$debt.PerShare-$original.PerShare
    [decimal]$r2=$final.PerShare-$debt.PerShare
    [decimal]$r3=$preFadeFixed.PerShare-$preFadeBug.PerShare
    $audit += [pscustomobject]@{Outcome=$outcome;Original=$original;Debt=$debt;Final=$final;PreFadeBug=$preFadeBug;PreFadeFixed=$preFadeFixed;R1=$r1;R2=$r2;R3=$r3}
    $probabilitySum += $outcome.Probability
    $weightedOriginal += $outcome.Probability*$original.PerShare
    $weightedDebt += $outcome.Probability*$debt.PerShare
    $weightedFinal += $outcome.Probability*$final.PerShare
    $weightedR1 += $outcome.Probability*$r1
    $weightedR2 += $outcome.Probability*$r2
    $weightedR3 += $outcome.Probability*$r3
    "$($outcome.ID)|$(RvN2 $original.PerShare)|$(RvN2 $debt.PerShare)|$(RvN2 $final.PerShare)|$(RvN2 $final.PVExplicit)|$(RvN2 $final.PVTerminal)|$(RvN2 $final.Excess)|$(RvN2 $r1)|$(RvN2 $r2)"
}
"WEIGHTED|$(RvN2 $weightedOriginal)|$(RvN2 $weightedDebt)|$(RvN2 $weightedFinal)|n/a|n/a|n/a|$(RvN2 $weightedR1)|$(RvN2 $weightedR2)"
"R3 PRE-FADE: ID|BugValue|FixedValue|Effect"
foreach($x in $audit){"$($x.Outcome.ID)|$(RvN2 $x.PreFadeBug.PerShare)|$(RvN2 $x.PreFadeFixed.PerShare)|$(RvN2 $x.R3)"}
"Weighted|n/a|n/a|$(RvN2 $weightedR3)"

# Final outcome table and rounded-value weighted check.
$expected=@(
    [pscustomobject]@{ID='O1';Name='Platform Flywheel';Probability=[decimal]0.30;FairValue=[decimal]44.24},
    [pscustomobject]@{ID='O2';Name='Store-Led Compounder';Probability=[decimal]0.45;FairValue=[decimal]32.43},
    [pscustomobject]@{ID='O3';Name='Price Defense';Probability=[decimal]0.20;FairValue=[decimal]24.26},
    [pscustomobject]@{ID='O4';Name='Omnichannel Retrenchment';Probability=[decimal]0.05;FairValue=[decimal]3.84}
)
[decimal]$roundedWeighted=0
foreach($e in $expected){$roundedWeighted += $e.Probability*$e.FairValue}

# Exact final deliverable JSON candidate.
$json=@'
[
  {"name": "Platform Flywheel", "probability": 0.30, "fair_value": 44.24},
  {"name": "Store-Led Compounder", "probability": 0.45, "fair_value": 32.43},
  {"name": "Price Defense", "probability": 0.20, "fair_value": 24.26},
  {"name": "Omnichannel Retrenchment", "probability": 0.05, "fair_value": 3.84}
]
'@
$parsed=$json | ConvertFrom-Json

# Assertions: calculations, transition effects, final table and JSON.
if([math]::Abs([double]($probabilitySum-1)) -gt 1e-9){throw "Probability sum failed: $probabilitySum"}
if([math]::Round([double]$weightedFinal,2) -ne 32.91){throw "Unrounded weighted value failed: $weightedFinal"}
if([math]::Round([double]$roundedWeighted,2) -ne 32.91){throw "Rounded-table weighted value failed: $roundedWeighted"}
if($parsed.Count -ne 4){throw 'JSON outcome count is not four'}

for($i=0;$i -lt 4;$i++){
    $a=$audit[$i];$e=$expected[$i];$j=$parsed[$i]
    if($a.Outcome.ID -ne $e.ID -or $a.Outcome.Name -ne $e.Name){throw "Outcome identity mismatch at $i"}
    if([math]::Round([double]$a.Final.PerShare,2) -ne [double]$e.FairValue){throw "Final value mismatch $($e.ID)"}
    if([math]::Abs([double]($a.Outcome.Probability-$e.Probability)) -gt 1e-9){throw "Probability mismatch $($e.ID)"}
    $properties=@($j.PSObject.Properties.Name)
    if(($properties -join '|') -ne 'name|probability|fair_value'){throw "JSON fields mismatch $($e.ID): $($properties -join ',')"}
    if($j.name -ne $e.Name){throw "JSON name mismatch $($e.ID)"}
    if([math]::Abs([double]([decimal]$j.probability-$e.Probability)) -gt 1e-9){throw "JSON probability mismatch $($e.ID)"}
    if([decimal]$j.fair_value -ne $e.FairValue){throw "JSON value mismatch $($e.ID)"}
    foreach($row in $a.Final.Schedule){
        [decimal]$bridge=$row.CommonNI+$row.DA-$row.Capex-$row.WC-$row.Other+$row.NetBorrow
        if([math]::Abs([double]($bridge-$row.Owner)) -gt 1e-7){throw "Owner bridge failed $($e.ID) P$($row.Period)"}
        if([math]::Abs([double](($row.Debt/$row.IC)-$rvProFormaL)) -gt 1e-7){throw "Leverage failed $($e.ID) P$($row.Period)"}
    }
}

# Rounded transition checks against the refute ledger/change log.
$expectedOriginal=@([decimal]43.76,[decimal]31.79,[decimal]23.53,[decimal]3.02)
$expectedDebt=@([decimal]44.53,[decimal]32.64,[decimal]24.40,[decimal]3.86)
$expectedFinal=@([decimal]44.24,[decimal]32.43,[decimal]24.26,[decimal]3.84)
$expectedR3Bug=@([decimal]40.51,[decimal]31.79,[decimal]24.27,[decimal]0.82)
$expectedR3Fixed=@([decimal]40.29,[decimal]31.56,[decimal]24.04,[decimal]0.61)
for($i=0;$i -lt 4;$i++){
    if([math]::Round([double]$audit[$i].Original.PerShare,2) -ne [double]$expectedOriginal[$i]){throw "R1 before mismatch $i"}
    if([math]::Round([double]$audit[$i].Debt.PerShare,2) -ne [double]$expectedDebt[$i]){throw "R1 after mismatch $i"}
    if([math]::Round([double]$audit[$i].Final.PerShare,2) -ne [double]$expectedFinal[$i]){throw "R2 after mismatch $i"}
    if([math]::Round([double]$audit[$i].PreFadeBug.PerShare,2) -ne [double]$expectedR3Bug[$i]){throw "R3 bug mismatch $i"}
    if([math]::Round([double]$audit[$i].PreFadeFixed.PerShare,2) -ne [double]$expectedR3Fixed[$i]){throw "R3 fix mismatch $i"}
}
if([math]::Round([double]$weightedR3,2) -ne -0.22){throw "R3 weighted effect mismatch"}

"FINAL AUDIT: probability=$(RvN2 $probabilitySum)|weighted-unrounded=$(RvN2 $weightedFinal)|weighted-from-rounded-table=$(RvN2 $roundedWeighted)|json-count=$($parsed.Count)|json-fields=name,probability,fair_value"
"VALIDATION: 4 identities, 4 probabilities, 4 values, 40 owner-cash bridges, 40 operating balance sheets, R1/R2/R3 transitions, weighted value and JSON all pass."
