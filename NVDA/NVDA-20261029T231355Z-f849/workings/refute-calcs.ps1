$ErrorActionPreference = 'Stop'

# USD millions except ratios and per-share values. All arithmetic is decimal.
$known = [decimal]100 / ([decimal]1 + [decimal]0.10)
Write-Output ("KNOWN_TEST`t100/1.10={0}" -f $known)

# Re-derived research baseline: FY2026 + H1 FY2027 - H1 FY2026.
$ttmRevenue = [decimal]215938 + [decimal]177837 - [decimal]90805
$ttmNetIncome = [decimal]120067 + [decimal]118010 - [decimal]45197
$ttmDa = [decimal]2843 + [decimal]2124 - [decimal]1280
$ttmCapex = [decimal]6042 + [decimal]4434 - [decimal]3122
$ttmWcInvestment = [decimal]15949 + [decimal]27164 - [decimal]2368
$ttmSbc = [decimal]6386 + [decimal]3954 - [decimal]3099
$ttmPretax = [decimal]229743
$ttmTax = [decimal]36863
$equityGainsPretax = [decimal]30552
$ttmEtr = $ttmTax / $ttmPretax
$equityGainsAfterTax = $equityGainsPretax * ([decimal]1 - $ttmEtr)
$normalizedNi = $ttmNetIncome - $equityGainsAfterTax
$ownerBeforeOther = $normalizedNi + $ttmDa - $ttmCapex - $ttmWcInvestment
$ownerAfterIdentified = $ownerBeforeOther - [decimal]17220
Write-Output ("BASELINE`tRevenue={0}`tNI={1}`tDA={2}`tCapex={3}`tWCInv={4}`tSBC={5}`tETR={6}`tEquityGainsAfterTax={7}`tNormalizedNI={8}`tOwnerBeforeOther={9}`tOwnerAfterIdentified={10}" -f $ttmRevenue,$ttmNetIncome,$ttmDa,$ttmCapex,$ttmWcInvestment,$ttmSbc,$ttmEtr,$equityGainsAfterTax,$normalizedNi,$ownerBeforeOther,$ownerAfterIdentified)

# Q2 FY2027 Note 9 effective rates and principal. This independently replaces
# the model's $1,170 annual judgment with the filing-derived annual cost.
$debtRows = @(
    @{P=[decimal]1000; R=[decimal]0.0331},
    @{P=[decimal]3500; R=[decimal]0.0439},
    @{P=[decimal]1250; R=[decimal]0.0164},
    @{P=[decimal]3500; R=[decimal]0.0445},
    @{P=[decimal]1500; R=[decimal]0.0293},
    @{P=[decimal]4000; R=[decimal]0.0460},
    @{P=[decimal]1250; R=[decimal]0.0209},
    @{P=[decimal]3500; R=[decimal]0.0482},
    @{P=[decimal]4000; R=[decimal]0.0501},
    @{P=[decimal]1000; R=[decimal]0.0354},
    @{P=[decimal]3000; R=[decimal]0.0561},
    @{P=[decimal]2000; R=[decimal]0.0354},
    @{P=[decimal]3500; R=[decimal]0.0566},
    @{P=[decimal]500; R=[decimal]0.0373}
)
$principal = [decimal]0
$filedInterest = [decimal]0
foreach ($d in $debtRows) {
    $principal = $principal + $d.P
    $filedInterest = $filedInterest + $d.P * $d.R
}
$weightedEffectiveRate = $filedInterest / $principal
Write-Output ("DEBT`tPrincipal={0}`tFiledEffectiveInterest={1}`tWeightedRate={2}`tModeledInterest=1170`tDifference={3}" -f $principal,$filedInterest,$weightedEffectiveRate,($filedInterest-[decimal]1170))

$r = [decimal]0.0918
$shares = [decimal]24242
$stressShares = [decimal]24285
$excess = [decimal]96892
$nonmarketable = [decimal]51157
$startNwc = [decimal]56024
$startPpe = [decimal]14285
$startGrowthAssets = [decimal]0
$fixedOperatingAssets = [decimal]52461
$minimumCash = [decimal]15000
$debt = [decimal]33366
$otherOperatingLiabilities = [decimal]15903
$startEquity = [decimal]88501

# Inputs transcribed from the model's driver/ratio assumptions, not its output schedule.
$outcomes = @(
    @{
        Id='O1'; Name='Platform Compounding'; P=[decimal]0.37; G=[decimal]0.03
        Revenue=@(610000,820000,990000,1120000,1240000,1330000,1410000,1470000,1525000,1600000)
        Gm=@(.72,.725,.72,.71,.70,.69,.68,.67,.665,.66)
        Opex=@(.09,.10,.11,.12,.13,.14,.15,.16,.17,.18)
        Charge=@(0,0,0,0,0,0,0,0,0,0)
        Tax=@(.17,.17,.175,.175,.18,.18,.18,.18,.18,.18)
        Capex=@(.035,.04,.04,.038,.036,.034,.032,.03,.029,.03)
        Da=@(.012,.014,.017,.02,.022,.023,.024,.024,.024,.024)
        Nwc=@(.18,.17,.16,.15,.145,.14,.135,.13,.125,.12)
        Other=@(.04,.04,.04,.04,.04,.038,.037,.036,.035,.038)
    },
    @{
        Id='O2'; Name='Workload Bifurcation'; P=[decimal]0.31; G=[decimal]0.025
        Revenue=@(570000,680000,760000,840000,925000,985000,1035000,1080000,1125000,1180000)
        Gm=@(.71,.69,.67,.65,.63,.62,.61,.60,.59,.58)
        Opex=@(.10,.12,.14,.16,.18,.19,.20,.215,.23,.24)
        Charge=@(0,0,0,0,0,0,0,0,0,0)
        Tax=@(.17,.175,.18,.18,.185,.185,.19,.19,.19,.19)
        Capex=@(.035,.04,.04,.038,.035,.032,.03,.028,.027,.026)
        Da=@(.012,.015,.018,.021,.022,.023,.023,.023,.023,.023)
        Nwc=@(.18,.17,.16,.15,.14,.13,.125,.12,.118,.115)
        Other=@(.04,.04,.038,.036,.034,.033,.032,.031,.03,.03)
    },
    @{
        Id='O3'; Name='Open Compute'; P=[decimal]0.16; G=[decimal]0.025
        Revenue=@(500000,520000,500000,510000,530000,550000,570000,590000,610000,630000)
        Gm=@(.69,.62,.55,.52,.50,.48,.47,.46,.47,.465)
        Opex=@(.11,.16,.20,.23,.25,.27,.28,.29,.295,.30)
        Charge=@(0,0,0,0,0,0,0,0,0,0)
        Tax=@(.17,.175,.18,.18,.185,.19,.19,.19,.19,.19)
        Capex=@(.032,.035,.03,.028,.026,.024,.023,.022,.021,.02)
        Da=@(.012,.015,.018,.02,.022,.023,.023,.023,.023,.023)
        Nwc=@(.18,.17,.16,.15,.14,.13,.12,.115,.11,.105)
        Other=@(.035,.035,.032,.03,.025,.027,.029,.031,.035,.0365)
    },
    @{
        Id='O4'; Name='Demand Retrenchment'; P=[decimal]0.15; G=[decimal]0.025
        Revenue=@(460000,350000,280000,300000,330000,350000,370000,390000,408000,424000)
        Gm=@(.68,.55,.42,.45,.48,.50,.51,.52,.525,.53)
        Opex=@(.14,.25,.35,.34,.34,.35,.36,.37,.375,.38)
        Charge=@(0,50000,57000,20000,10000,0,0,0,0,0)
        Tax=@(.17,.17,.15,.18,.19,.19,.19,.19,.19,.19)
        Capex=@(.03,.035,.025,.02,.022,.025,.028,.03,.031,.032)
        Da=@(.012,.016,.022,.028,.03,.03,.03,.03,.03,.03)
        Nwc=@(.18,.16,.13,.12,.12,.12,.12,.12,.12,.12)
        Other=@(.05,.12,.10,.04,.025,.025,.025,.025,.025,.025)
    }
)

function Invoke-OutcomeValuation {
    param($o, [decimal]$interest)
    $previousNwc = $startNwc
    $previousPpe = $startPpe
    $previousGrowthAssets = $startGrowthAssets
    $previousEquity = $startEquity
    $discountFactor = [decimal]1
    $pvExplicit = [decimal]0
    $netIncome = @()
    $nopat = @()
    $ownerCash = @()
    $nwc = @()
    $ppe = @()
    $growthAssets = @()
    $equity = @()
    $balanceCheck = @()

    for ($i=0; $i -lt 10; $i++) {
        $revenue = [decimal]$o.Revenue[$i]
        $ebit = $revenue * ([decimal]$o.Gm[$i] - [decimal]$o.Opex[$i]) - [decimal]$o.Charge[$i]
        $pretax = $ebit - $interest
        $ni = $pretax * ([decimal]1 - [decimal]$o.Tax[$i])
        $nopatNow = $ebit * ([decimal]1 - [decimal]$o.Tax[$i])
        $capexNow = $revenue * [decimal]$o.Capex[$i]
        $daNow = $revenue * [decimal]$o.Da[$i]
        $nwcNow = $revenue * [decimal]$o.Nwc[$i]
        $wcInvestment = $nwcNow - $previousNwc
        $otherNow = $revenue * [decimal]$o.Other[$i]
        $ownerNow = $ni + $daNow - $capexNow - $wcInvestment - $otherNow
        $discountFactor = $discountFactor * ([decimal]1 + $r)
        $pvExplicit = $pvExplicit + $ownerNow / $discountFactor

        $ocl = $revenue * [decimal]0.14
        $oca = $nwcNow + $ocl
        $ppeNow = $previousPpe + $capexNow - $daNow
        $growthNow = $previousGrowthAssets + $otherNow
        $assets = $minimumCash + $oca + $ppeNow + $fixedOperatingAssets + $growthNow
        $equityNow = $assets - $ocl - $otherOperatingLiabilities - $debt
        $equityRoll = $previousEquity + $ni - $ownerNow
        $check = $equityNow - $equityRoll

        $netIncome += $ni
        $nopat += $nopatNow
        $ownerCash += $ownerNow
        $nwc += $nwcNow
        $ppe += $ppeNow
        $growthAssets += $growthNow
        $equity += $equityNow
        $balanceCheck += $check
        $previousNwc = $nwcNow
        $previousPpe = $ppeNow
        $previousGrowthAssets = $growthNow
        $previousEquity = $equityNow
    }

    $rev11 = [decimal]$o.Revenue[9] * ([decimal]1 + [decimal]$o.G)
    $ebit11 = $rev11 * ([decimal]$o.Gm[9] - [decimal]$o.Opex[9])
    $ni11 = ($ebit11 - $interest) * ([decimal]1 - [decimal]$o.Tax[9])
    $nopat11 = $ebit11 * ([decimal]1 - [decimal]$o.Tax[9])
    $capex11 = $rev11 * [decimal]$o.Capex[9]
    $da11 = $rev11 * [decimal]$o.Da[9]
    $nwc11 = $rev11 * [decimal]$o.Nwc[9]
    $wc11 = $nwc11 - $nwc[9]
    $other11 = $rev11 * [decimal]$o.Other[9]
    $terminalReinvestment = $capex11 - $da11 + $wc11 + $other11
    $fcfe11 = $ni11 - $terminalReinvestment
    $terminalValue = $fcfe11 / ($r - [decimal]$o.G)
    $pvTerminal = $terminalValue / $discountFactor
    $equityValue = $pvExplicit + $pvTerminal + $excess
    $perShare = $equityValue / $shares

    # Required fade check: hold P5 operating and reinvestment ratios in P11.
    $ebit11PreFade = $rev11 * ([decimal]$o.Gm[4] - [decimal]$o.Opex[4])
    $ni11PreFade = ($ebit11PreFade - $interest) * ([decimal]1 - [decimal]$o.Tax[4])
    $capex11PreFade = $rev11 * [decimal]$o.Capex[4]
    $da11PreFade = $rev11 * [decimal]$o.Da[4]
    $nwc11PreFade = $rev11 * [decimal]$o.Nwc[4]
    $wc11PreFade = $nwc11PreFade - $nwc[9]
    $other11PreFade = $rev11 * [decimal]$o.Other[4]
    $fcfe11PreFade = $ni11PreFade + $da11PreFade - $capex11PreFade - $wc11PreFade - $other11PreFade
    $preFadePerShare = ($pvExplicit + ($fcfe11PreFade / ($r - [decimal]$o.G)) / $discountFactor + $excess) / $shares

    $ppe11 = $ppe[9] + $capex11 - $da11
    $growthAssets11 = $growthAssets[9] + $other11
    $ocl11 = $rev11 * [decimal]0.14
    $oca11 = $nwc11 + $ocl11
    $assets11 = $minimumCash + $oca11 + $ppe11 + $fixedOperatingAssets + $growthAssets11
    $equity11 = $assets11 - $ocl11 - $otherOperatingLiabilities - $debt
    $ic10 = $equity[9] + $debt - $minimumCash
    $ic11 = $equity11 + $debt - $minimumCash
    $reinvestmentRateNopat = $terminalReinvestment / $nopat11
    $impliedRonicNopat = [decimal]$o.G / $reinvestmentRateNopat
    $bsRonicNopat = ($nopat11 - $nopat[9]) / ($ic11 - $ic10)

    $maxCheck = [decimal]0
    foreach ($c in $balanceCheck) {
        $positive = $c
        if ($positive -lt 0) { $positive = -$positive }
        if ($positive -gt $maxCheck) { $maxCheck = $positive }
    }

    return @{
        PvExplicit=$pvExplicit; PvTerminal=$pvTerminal; Equity=$equityValue; PerShare=$perShare
        Fcfe11=$fcfe11; Ni11=$ni11; Nopat11=$nopat11; TerminalReinvestment=$terminalReinvestment
        ReinvestmentRateNopat=$reinvestmentRateNopat; ImpliedRonicNopat=$impliedRonicNopat
        BsRonicNopat=$bsRonicNopat; MaxBalanceCheck=$maxCheck; OwnerCash=$ownerCash
        PreFadePerShare=$preFadePerShare; TerminalShare=($pvTerminal/$equityValue)
    }
}

$probabilitySum = [decimal]0.01
$weightedModeled = [decimal]0
$weightedCorrected = [decimal]0
$weightedStress = [decimal]0
foreach ($o in $outcomes) {
    $modeled = Invoke-OutcomeValuation $o ([decimal]1170)
    $corrected = Invoke-OutcomeValuation $o $filedInterest
    $stressPerShare = ($corrected.Equity - $nonmarketable) / $stressShares
    $probabilitySum = $probabilitySum + [decimal]$o.P
    $weightedModeled = $weightedModeled + [decimal]$o.P * $modeled.PerShare
    $weightedCorrected = $weightedCorrected + [decimal]$o.P * $corrected.PerShare
    $weightedStress = $weightedStress + [decimal]$o.P * $stressPerShare
    Write-Output ("OUTCOME`t{0}`tModeled={1}`tCorrected={2}`tEffect={3}`tPVExplicit={4}`tPVTerminal={5}`tFCFE11={6}`tNOPAT11={7}`tTermReinvest={8}`tReinvestRateNOPAT={9}`tImpliedRONIC_NOPAT={10}`tBSRONIC_NOPAT={11}`tMaxBalanceCheck={12}`tPreFadePS={13}`tTerminalShare={14}`tStressPS={15}`tStressEffect={16}`tOwnerCashP3={17}" -f $o.Id,$modeled.PerShare,$corrected.PerShare,($corrected.PerShare-$modeled.PerShare),$corrected.PvExplicit,$corrected.PvTerminal,$corrected.Fcfe11,$corrected.Nopat11,$corrected.TerminalReinvestment,$corrected.ReinvestmentRateNopat,$corrected.ImpliedRonicNopat,$corrected.BsRonicNopat,$corrected.MaxBalanceCheck,$corrected.PreFadePerShare,$corrected.TerminalShare,$stressPerShare,($stressPerShare-$corrected.PerShare),$corrected.OwnerCash[2])
}
$o5RecoverableOperatingAssets = [decimal]179789 * [decimal]0.30
$o5SupplyCancellationClaim = [decimal]279000 * [decimal]0.10
$o5EventDeficit = $excess + $o5RecoverableOperatingAssets - [decimal]91288 - [decimal]105000 - $o5SupplyCancellationClaim
$o5Pv = $o5EventDeficit / ([decimal]1 + $r)
Write-Output ("OUTCOME`tO5`tEventDeficit={0}`tUnflooredPV={1}`tUnflooredPerShare={2}`tModeled=0`tCorrected=0`tEffect=0" -f $o5EventDeficit,$o5Pv,($o5Pv/$shares))
Write-Output ("TOTAL`tProbability={0}`tModeledWeighted={1}`tCorrectedWeighted={2}`tAppliedEffect={3}`tStressWeighted={4}`tStressEffect={5}" -f $probabilitySum,$weightedModeled,$weightedCorrected,($weightedCorrected-$weightedModeled),$weightedStress,($weightedStress-$weightedCorrected))

# P1 checks against the disclosed Q2 annualized run rate and annualized Q3 guide.
$q2AnnualizedRevenue = [decimal]96221 * [decimal]4
$q3GuideAnnualized = [decimal]108000 * [decimal]4
$q2AnnualizedCapex = ([decimal]4434 - [decimal]1757) * [decimal]4
$q2AnnualizedDa = ([decimal]2124 - [decimal]997) * [decimal]4
foreach ($o in $outcomes) {
    $p1Revenue = [decimal]$o.Revenue[0]
    $p1Capex = $p1Revenue * [decimal]$o.Capex[0]
    $p1Da = $p1Revenue * [decimal]$o.Da[0]
    Write-Output ("P1CHECK`t{0}`tRevenue={1}`tVsQ2RunRate={2}`tVsQ3GuideAnnualized={3}`tCapex={4}`tVsQ2Capex={5}`tDA={6}`tVsQ2DA={7}" -f $o.Id,$p1Revenue,($p1Revenue/$q2AnnualizedRevenue-[decimal]1),($p1Revenue/$q3GuideAnnualized-[decimal]1),$p1Capex,($p1Capex/$q2AnnualizedCapex-[decimal]1),$p1Da,($p1Da/$q2AnnualizedDa-[decimal]1))
}
