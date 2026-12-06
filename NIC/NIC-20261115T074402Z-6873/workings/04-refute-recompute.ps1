# Nicolet Bankshares (NIC) - Stage 04 independent refutation calculations
# All monetary inputs and outputs are USD millions unless stated otherwise.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Decimal sanity check required by the analytical policy.
[decimal]$known = [decimal]7 / [decimal]4
if ($known -ne [decimal]1.75) { throw 'Decimal arithmetic sanity check failed.' }

# Rate and valuation constants, re-entered from their cited primary sources.
[decimal]$treasury10Y = 0.0515
[decimal]$impliedErp = 0.0441
[decimal]$r = $treasury10Y + $impliedErp
[decimal]$g = 0.0200
[decimal]$shares = 21.397385
[decimal]$excessAssets = 0
[decimal]$taxRate = 0.215
[decimal]$debtRate = 0.0612

# Re-derived TTM filing inputs: FY2025 + 9M2026 - 9M2025.
$ttmInputs = @(
    [pscustomobject]@{Line='NII'; FY=[decimal]306.473; CYTD=[decimal]393.260; PYTD=[decimal]225.579},
    [pscustomobject]@{Line='Noninterest income'; FY=[decimal]85.567; CYTD=[decimal]93.773; PYTD=[decimal]62.475},
    [pscustomobject]@{Line='Net income'; FY=[decimal]150.686; CYTD=[decimal]135.825; PYTD=[decimal]110.362},
    [pscustomobject]@{Line='D&A/accretion proxy'; FY=[decimal]14.988; CYTD=[decimal]4.501; PYTD=[decimal]10.981},
    [pscustomobject]@{Line='Net capex'; FY=[decimal]1.768; CYTD=[decimal]10.987; PYTD=[decimal]1.003},
    [pscustomobject]@{Line='Other-asset cash flow'; FY=[decimal]-5.195; CYTD=[decimal]16.608; PYTD=[decimal]-2.254},
    [pscustomobject]@{Line='Other-liability cash flow'; FY=[decimal]3.038; CYTD=[decimal]3.157; PYTD=[decimal]9.829},
    [pscustomobject]@{Line='SBC'; FY=[decimal]7.340; CYTD=[decimal]12.989; PYTD=[decimal]5.278}
)
foreach ($line in $ttmInputs) {
    Add-Member -InputObject $line -NotePropertyName TTM -NotePropertyValue ($line.FY + $line.CYTD - $line.PYTD)
}
[decimal]$ttmRevenue = ($ttmInputs | Where-Object Line -eq 'NII').TTM + ($ttmInputs | Where-Object Line -eq 'Noninterest income').TTM
[decimal]$ttmNetIncome = ($ttmInputs | Where-Object Line -eq 'Net income').TTM
[decimal]$ttmProxy = ($ttmInputs | Where-Object Line -eq 'D&A/accretion proxy').TTM
[decimal]$ttmCapex = ($ttmInputs | Where-Object Line -eq 'Net capex').TTM
[decimal]$ttmAssetCF = ($ttmInputs | Where-Object Line -eq 'Other-asset cash flow').TTM
[decimal]$ttmLiabilityCF = ($ttmInputs | Where-Object Line -eq 'Other-liability cash flow').TTM
[decimal]$ttmWcInvestment = -($ttmAssetCF + $ttmLiabilityCF)
[decimal]$ttmNetBorrowing = -141.106
[decimal]$ttmOwnerCashBeforeDa = $ttmNetIncome - $ttmCapex - $ttmWcInvestment + $ttmNetBorrowing
[decimal]$ttmProxyOwnerCash = $ttmOwnerCashBeforeDa + $ttmProxy

# Opening operating balance sheet, independently entered from the 9/30/26 filing.
[decimal]$cash = 510.531
[decimal]$afs = 1980.623
[decimal]$otherInvestments = 118.067
[decimal]$loans = 10882.449
[decimal]$loansHfs = 9.080
[decimal]$earningAssets0 = $cash + $afs + $otherInvestments + $loans + $loansHfs
[decimal]$deposits0 = 12596.635
[decimal]$debt0 = 92.750
[decimal]$equity0 = 2234.240
[decimal]$totalAssets0 = 15064.808
[decimal]$otherLiabilities0 = 141.183
[decimal]$investedCapital0 = $debt0 + $equity0
[decimal]$otherOperatingAssets0 = $totalAssets0 - $earningAssets0
[decimal]$tce = 1274.581
[decimal]$tangibleAssets = 14105.149
[decimal]$ownerFundedAssetShare = ($tce + $debt0) / $tangibleAssets
[decimal]$depositFundedShare = 1 - $ownerFundedAssetShare
[decimal]$L = $debt0 / $investedCapital0
[decimal]$loanShare = $loans / $earningAssets0

[decimal]$workingCapitalPct = 0.005
[decimal[]]$daPath = @(42.069,39.800,36.700,33.400,28.500,24.000,22.000,21.000,20.500,20.000)
[decimal[]]$durbin = @(3.714,7.943,8.500,8.670,8.843,9.020,9.200,9.384,9.572,9.763)
[decimal]$baseFees = 32.786 * 4

# Forecast drivers transcribed from the model-stage assumption register, not
# from its calculated schedules.
$outcomes = @(
    [pscustomobject]@{Id='O1'; Name='Integration compounds'; P=[decimal]0.28;
        Asset=[decimal[]]@(0.050,0.055,0.050,0.045,0.040,0.035,0.030,0.027,0.023,0.020);
        Fee=[decimal[]]@(0.060,0.060,0.055,0.050,0.045,0.040,0.035,0.030,0.025,0.020);
        Spread=[decimal[]]@(0.0417,0.0410,0.0400,0.0390,0.0380,0.0370,0.0360,0.0350,0.0340,0.0325);
        Expense=[decimal[]]@(0.520,0.505,0.500,0.505,0.510,0.515,0.520,0.525,0.530,0.535);
        Provision=[decimal[]]@(0.0015,0.0015,0.0017,0.0018,0.0019,0.0020,0.0020,0.0020,0.0020,0.0020);
        Fixed=$null; Capex=[decimal[]]@(0.040,0.039,0.038,0.037,0.036,0.035,0.035,0.035,0.035,0.035);
        Synergy=[decimal[]]@(2,5,8,10,12,13,14,15,16,17); Restore=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)},
    [pscustomobject]@{Id='O2'; Name='Accretion normalizes'; P=[decimal]0.46;
        Asset=[decimal[]]@(0.035,0.040,0.040,0.035,0.032,0.030,0.027,0.025,0.022,0.020);
        Fee=[decimal[]]@(0.020,0.030,0.035,0.035,0.032,0.030,0.028,0.025,0.022,0.020);
        Spread=[decimal[]]@(0.0405,0.0385,0.0365,0.0350,0.0340,0.0332,0.0327,0.0324,0.0322,0.0320);
        Expense=[decimal[]]@(0.560,0.560,0.565,0.570,0.575,0.580,0.585,0.590,0.595,0.600);
        Provision=[decimal[]]@(0.0020,0.0020,0.0020,0.0020,0.0020,0.0020,0.0020,0.0020,0.0020,0.0020);
        Fixed=$null; Capex=[decimal[]]@(0.038,0.038,0.037,0.037,0.036,0.035,0.035,0.035,0.035,0.035);
        Synergy=[decimal[]]@(0,0,0,0,0,0,0,0,0,0); Restore=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)},
    [pscustomobject]@{Id='O3'; Name='Franchise leakage'; P=[decimal]0.15;
        Asset=[decimal[]]@(-0.020,0.000,0.010,0.015,0.020,0.022,0.022,0.021,0.020,0.020);
        Fee=[decimal[]]@(-0.080,-0.030,0.000,0.010,0.015,0.020,0.020,0.020,0.020,0.020);
        Spread=[decimal[]]@(0.0375,0.0340,0.0320,0.0310,0.0308,0.0308,0.0310,0.0312,0.0315,0.0320);
        Expense=[decimal[]]@(0.650,0.670,0.660,0.640,0.620,0.610,0.600,0.600,0.600,0.600);
        Provision=[decimal[]]@(0.0025,0.0030,0.0028,0.0025,0.0022,0.0020,0.0020,0.0020,0.0020,0.0020);
        Fixed=$null; Capex=[decimal[]]@(0.034,0.032,0.032,0.033,0.034,0.035,0.035,0.035,0.035,0.035);
        Synergy=[decimal[]]@(0,0,0,0,0,0,0,0,0,0); Restore=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)},
    [pscustomobject]@{Id='O4'; Name='Credit retrenchment'; P=[decimal]0.10;
        Asset=[decimal[]]@(-0.040,-0.050,-0.020,0.000,0.010,0.020,0.022,0.022,0.021,0.020);
        Fee=[decimal[]]@(-0.050,-0.070,-0.030,0.000,0.010,0.020,0.020,0.020,0.020,0.020);
        Spread=[decimal[]]@(0.0385,0.0330,0.0300,0.0305,0.0310,0.0312,0.0314,0.0316,0.0318,0.0320);
        Expense=[decimal[]]@(0.750,0.800,0.750,0.680,0.640,0.620,0.610,0.605,0.600,0.600);
        Provision=[decimal[]]@(0,0,0,0,0,0.0020,0.0020,0.0020,0.0020,0.0020);
        Fixed=[object[]]@([decimal]50,[decimal]75,[decimal]50,[decimal]30,[decimal]25,$null,$null,$null,$null,$null);
        Capex=[decimal[]]@(0.030,0.025,0.025,0.028,0.032,0.035,0.035,0.035,0.035,0.035);
        Synergy=[decimal[]]@(0,0,0,0,0,0,0,0,0,0); Restore=[decimal[]]@(30,40,25,10,0,0,0,0,0,0)}
)

function Get-DF([decimal]$rate,[int]$period) {
    [decimal]$factor = 1
    for ($j=1; $j -le $period; $j++) { $factor *= (1 + $rate) }
    return 1 / $factor
}
function Max-D([decimal]$a,[decimal]$b) { if ($a -gt $b) { return $a }; return $b }

function Recompute-Outcome {
    param($O,[bool]$UseNopatTerminal=$false,[bool]$PreFade=$false,[bool]$CorrectPreFadeTerminal=$false)
    [decimal]$ea=$earningAssets0; [decimal]$dep=$deposits0; [decimal]$debt=$debt0
    [decimal]$eq=$equity0; [decimal]$ic=$investedCapital0; [decimal]$otherAssets=$otherOperatingAssets0
    [decimal]$feeBase=$baseFees; [decimal]$pv=0; $rows=@(); [decimal]$maxBalanceError=0
    for ($i=0; $i -lt 10; $i++) {
        [int]$k=$i; if ($PreFade -and $i -ge 5) { $k=4 }
        [decimal]$openEa=$ea; [decimal]$endEa=$openEa*(1+$O.Asset[$k]); [decimal]$avgEa=($openEa+$endEa)/2
        [decimal]$avgLoans=$avgEa*$loanShare; [decimal]$interest=$debt*$debtRate
        [decimal]$nii=$avgEa*$O.Spread[$k]-$interest
        $feeBase *= (1+$O.Fee[$k]); [decimal]$fees=$feeBase+$O.Synergy[$k]-$durbin[$i]
        [decimal]$revenue=$nii+$fees; [decimal]$expense=$revenue*$O.Expense[$k]
        [decimal]$provision=0
        if ($null -ne $O.Fixed -and $null -ne $O.Fixed[$k]) { $provision=[decimal]$O.Fixed[$k] }
        else { $provision=$avgLoans*$O.Provision[$k] }
        [decimal]$pretax=$revenue-$expense-$provision; [decimal]$tax=0
        if ($pretax -gt 0) { $tax=$pretax*$taxRate }
        [decimal]$ni=$pretax-$tax; [decimal]$nopat=$ni+$interest*(1-$taxRate)
        [decimal]$da=Max-D $daPath[$i] ($revenue*0.025); [decimal]$capex=$revenue*$O.Capex[$k]
        [decimal]$wc=$revenue*$workingCapitalPct; [decimal]$other=($endEa-$openEa)*$ownerFundedAssetShare+$O.Restore[$k]
        [decimal]$netInv=$capex-$da+$wc+$other; [decimal]$borrow=$L*$netInv; [decimal]$ocf=$ni-$netInv+$borrow
        [decimal]$depositChange=($endEa-$openEa)-$other
        $dep += $depositChange; $debt += $borrow; $eq += $netInv-$borrow; $ic += $netInv; $ea=$endEa
        $otherAssets += $capex-$da+$wc
        [decimal]$assets=$ea+$otherAssets; [decimal]$liabEq=$dep+$otherLiabilities0+$debt+$eq
        [decimal]$balanceError=$assets-$liabEq; if ([math]::Abs([double]$balanceError) -gt [math]::Abs([double]$maxBalanceError)) { $maxBalanceError=$balanceError }
        $pv += $ocf*(Get-DF $r ($i+1))
        $rows += [pscustomobject]@{P=$i+1; Revenue=$revenue; NI=$ni; NOPAT=$nopat; DebtInterest=$interest; DandA=$da; Capex=$capex; WC=$wc; Other=$other; NetInv=$netInv; Borrow=$borrow; OCF=$ocf; EA=$ea; Deposits=$dep; Debt=$debt; Equity=$eq; IC=$ic; BalanceError=$balanceError}
    }
    $last=$rows[-1]; [decimal]$terminalEndEa=$last.EA*(1+$g); [decimal]$terminalAvgEa=($last.EA+$terminalEndEa)/2
    [decimal]$terminalAvgLoans=$terminalAvgEa*$loanShare; [decimal]$terminalSpread=$O.Spread[9]
    [decimal]$terminalExpensePct=$O.Expense[9]; [decimal]$terminalCapexPct=$O.Capex[9]; [decimal]$terminalProvisionRate=$O.Provision[9]
    if ($PreFade) { $terminalSpread=$O.Spread[4]; $terminalExpensePct=$O.Expense[4]; $terminalCapexPct=$O.Capex[4]; $terminalProvisionRate=$O.Provision[4] }
    [decimal]$terminalInterest=$last.Debt*$debtRate; [decimal]$terminalNii=$terminalAvgEa*$terminalSpread-$terminalInterest
    [decimal]$terminalSynergy=$O.Synergy[9]*(1+$g)
    if ($PreFade -and $CorrectPreFadeTerminal) { $terminalSynergy=$O.Synergy[4]*(1+$g) }
    [decimal]$terminalFees=$feeBase*(1+$g)+$terminalSynergy-$durbin[9]*(1+$g)
    [decimal]$terminalRevenue=$terminalNii+$terminalFees; [decimal]$terminalExpense=$terminalRevenue*$terminalExpensePct
    [decimal]$terminalProvision=$terminalAvgLoans*$terminalProvisionRate
    if ($PreFade -and $CorrectPreFadeTerminal -and $null -ne $O.Fixed -and $null -ne $O.Fixed[4]) { $terminalProvision=[decimal]$O.Fixed[4]*(1+$g) }
    [decimal]$terminalPretax=$terminalRevenue-$terminalExpense-$terminalProvision; [decimal]$terminalTax=0
    if ($terminalPretax -gt 0) { $terminalTax=$terminalPretax*$taxRate }
    [decimal]$terminalNi=$terminalPretax-$terminalTax; [decimal]$terminalNopat=$terminalNi+$terminalInterest*(1-$taxRate)
    [decimal]$terminalDa=$terminalRevenue*0.025; [decimal]$terminalCapex=$terminalRevenue*$terminalCapexPct
    [decimal]$terminalWc=$terminalRevenue*$workingCapitalPct; [decimal]$terminalAssetInv=($terminalEndEa-$last.EA)*$ownerFundedAssetShare
    [decimal]$baseNetInv=$terminalCapex-$terminalDa+$terminalWc+$terminalAssetInv
    [decimal]$earningsBase=$terminalNi; [decimal]$lastEarnings=$last.NI
    if ($UseNopatTerminal) { $earningsBase=$terminalNopat; $lastEarnings=$last.NOPAT }
    [decimal]$requiredGrowth=0; if ($earningsBase -gt 0) { $requiredGrowth=($g/$r)*$earningsBase }
    [decimal]$requiredIncremental=0; if (($earningsBase-$lastEarnings) -gt 0) { $requiredIncremental=($earningsBase-$lastEarnings)/$r }
    [decimal]$netInvTerminal=Max-D $baseNetInv (Max-D $requiredGrowth $requiredIncremental)
    [decimal]$terminalBorrow=$L*$netInvTerminal; [decimal]$terminalOcf=$terminalNi-$netInvTerminal+$terminalBorrow
    [decimal]$terminalValue=$terminalOcf/($r-$g); [decimal]$pvTerminal=$terminalValue*(Get-DF $r 10)
    [decimal]$equityValue=$pv+$pvTerminal+$excessAssets; [decimal]$perShare=$equityValue/$shares
    [decimal]$reinvRateNopat=0; if ($terminalNopat -ne 0) { $reinvRateNopat=$netInvTerminal/$terminalNopat }
    [decimal]$ronicNopat=0; if ($reinvRateNopat -ne 0) { $ronicNopat=$g/$reinvRateNopat }
    [decimal]$incrementalRonicNopat=0; if ($netInvTerminal -ne 0) { $incrementalRonicNopat=($terminalNopat-$last.NOPAT)/$netInvTerminal }
    return [pscustomobject]@{Id=$O.Id; Rows=$rows; PVExplicit=$pv; PVTerminal=$pvTerminal; EquityValue=$equityValue; PerShare=$perShare; TerminalNI=$terminalNi; TerminalNOPAT=$terminalNopat; TerminalNetInv=$netInvTerminal; TerminalOCF=$terminalOcf; RonicNopat=$ronicNopat; IncrementalRonicNopat=$incrementalRonicNopat; MaxBalanceError=$maxBalanceError}
}

$modeled=@(); $corrected=@(); $prefadeOld=@(); $prefadeNopatOnly=@(); $prefadeCorrected=@()
foreach ($o in $outcomes) {
    $modeled += Recompute-Outcome -O $o
    $corrected += Recompute-Outcome -O $o -UseNopatTerminal $true
    $prefadeOld += Recompute-Outcome -O $o -PreFade $true
    $prefadeNopatOnly += Recompute-Outcome -O $o -UseNopatTerminal $true -PreFade $true
    $prefadeCorrected += Recompute-Outcome -O $o -UseNopatTerminal $true -PreFade $true -CorrectPreFadeTerminal $true
}

# Unapplied sensitivity: remove the unquantified O1 fee synergy while retaining
# every other O1 driver and the corrected NOPAT terminal test.
$o1NoSynergy = [pscustomobject]@{
    Id=$outcomes[0].Id; Name=$outcomes[0].Name; P=$outcomes[0].P
    Asset=$outcomes[0].Asset; Fee=$outcomes[0].Fee; Spread=$outcomes[0].Spread
    Expense=$outcomes[0].Expense; Provision=$outcomes[0].Provision; Fixed=$outcomes[0].Fixed
    Capex=$outcomes[0].Capex; Synergy=[decimal[]]@(0,0,0,0,0,0,0,0,0,0); Restore=$outcomes[0].Restore
}
$o1NoSynergyResult = Recompute-Outcome -O $o1NoSynergy -UseNopatTerminal $true

# O5 is independently recomputed from its declared dividend.
[decimal]$fraction=30/[decimal]365
[decimal]$o5df=[decimal](1/[math]::Pow([double](1+$r),[double]$fraction))
[decimal]$o5=$o5df*0.36
[decimal]$probSum=0.01; foreach ($o in $outcomes) { $probSum += $o.P }
[decimal]$weightedModeled=$o5*0.01; [decimal]$weightedCorrected=$o5*0.01
foreach ($o in $outcomes) {
    $m=$modeled | Where-Object Id -eq $o.Id; $c=$corrected | Where-Object Id -eq $o.Id
    $weightedModeled += $m.PerShare*$o.P; $weightedCorrected += $c.PerShare*$o.P
}

'RATE / PROBABILITY CHECK'
[pscustomobject]@{Treasury=$treasury10Y; ERP=$impliedErp; r=$r; ProbabilitySum=$probSum} | Format-List
'TTM RECOMPUTATION'
$ttmInputs | Format-Table Line,FY,CYTD,PYTD,TTM -AutoSize
[pscustomobject]@{Revenue=$ttmRevenue; NetIncome=$ttmNetIncome; DandAAccretionProxy=$ttmProxy; NetCapex=$ttmCapex; WCInvestment=$ttmWcInvestment; NetBorrowing=$ttmNetBorrowing; OwnerCashBeforeDandA=$ttmOwnerCashBeforeDa; ProxyOwnerCash=$ttmProxyOwnerCash} | Format-List
'OPENING BALANCE CHECK'
[pscustomobject]@{EarningAssets=$earningAssets0; OtherOperatingAssets=$otherOperatingAssets0; Assets=$totalAssets0; Deposits=$deposits0; OtherLiabilities=$otherLiabilities0; Debt=$debt0; Equity=$equity0; LiabilitiesAndEquity=($deposits0+$otherLiabilities0+$debt0+$equity0); L=$L; OwnerFundedShare=$ownerFundedAssetShare; DepositFundedShare=$depositFundedShare} | Format-List
'INDEPENDENT VALUE RECOMPUTATION AND NOPAT CORRECTION'
$valueAudit = foreach ($o in $outcomes) {
    $m=$modeled | Where-Object Id -eq $o.Id; $c=$corrected | Where-Object Id -eq $o.Id
    [pscustomobject]@{Outcome=$o.Id; RecomputedModel=$m.PerShare; NOPATCorrected=$c.PerShare; Effect=($c.PerShare-$m.PerShare); TerminalNI=$c.TerminalNI; TerminalNOPAT=$c.TerminalNOPAT; OldTerminalInvestment=$m.TerminalNetInv; TerminalInvestment=$c.TerminalNetInv; OldTerminalOCF=$m.TerminalOCF; TerminalOCF=$c.TerminalOCF; NOPAT_RONIC=$c.RonicNopat; Incremental_NOPAT_RONIC=$c.IncrementalRonicNopat; MaxBalanceError=$c.MaxBalanceError}
}
$valueAudit | Format-Table -AutoSize
'VALUE AUDIT COMPACT'
foreach ($row in $valueAudit) {
    "{0}: model={1:N6}; corrected={2:N6}; effect={3:N6}; terminalNI={4:N6}; terminalNOPAT={5:N6}; oldInv={6:N6}; correctedInv={7:N6}; oldOCF={8:N6}; correctedOCF={9:N6}; NOPAT-RONIC={10:N6}; incremental-NOPAT-RONIC={11:N6}; balanceError={12:N12}" -f $row.Outcome,$row.RecomputedModel,$row.NOPATCorrected,$row.Effect,$row.TerminalNI,$row.TerminalNOPAT,$row.OldTerminalInvestment,$row.TerminalInvestment,$row.OldTerminalOCF,$row.TerminalOCF,$row.NOPAT_RONIC,$row.Incremental_NOPAT_RONIC,$row.MaxBalanceError
}
'PRE-FADE SENSITIVITY AUDIT'
$preFadeAudit = foreach ($o in $outcomes) {
    $old=$prefadeOld | Where-Object Id -eq $o.Id; $new=$prefadeCorrected | Where-Object Id -eq $o.Id
    $nopatOnly=$prefadeNopatOnly | Where-Object Id -eq $o.Id
    [pscustomobject]@{Outcome=$o.Id; ReportedLogic=$old.PerShare; NopatOnly=$nopatOnly.PerShare; CorrectedLogic=$new.PerShare; R1Effect=($nopatOnly.PerShare-$old.PerShare); R2Effect=($new.PerShare-$nopatOnly.PerShare); TotalEffect=($new.PerShare-$old.PerShare)}
}
$preFadeAudit | Format-Table -AutoSize
'PRE-FADE COMPACT'
foreach ($row in $preFadeAudit) { "{0}: old={1:N6}; NOPAT-only={2:N6}; corrected={3:N6}; R1effect={4:N6}; R2effect={5:N6}; total={6:N6}" -f $row.Outcome,$row.ReportedLogic,$row.NopatOnly,$row.CorrectedLogic,$row.R1Effect,$row.R2Effect,$row.TotalEffect }
[decimal]$preFadeWeightedEffect=0
foreach ($o in $outcomes) { $pf=$preFadeAudit | Where-Object Outcome -eq $o.Id; $preFadeWeightedEffect += $pf.TotalEffect*$o.P }
"Pre-fade probability-weighted sensitivity effect={0:N6}" -f $preFadeWeightedEffect
'WEIGHTED VALUES'
[pscustomobject]@{O5=$o5; WeightedRecomputed=$weightedModeled; WeightedNOPATCorrected=$weightedCorrected; WeightedEffect=($weightedCorrected-$weightedModeled)} | Format-List
'UNAPPLIED O1 SYNERGY SENSITIVITY'
$o1Corrected = $corrected | Where-Object Id -eq 'O1'
[pscustomobject]@{O1Corrected=$o1Corrected.PerShare; O1NoSynergy=$o1NoSynergyResult.PerShare; O1Effect=($o1NoSynergyResult.PerShare-$o1Corrected.PerShare); WeightedEffect=(($o1NoSynergyResult.PerShare-$o1Corrected.PerShare)*[decimal]0.28)} | Format-List
