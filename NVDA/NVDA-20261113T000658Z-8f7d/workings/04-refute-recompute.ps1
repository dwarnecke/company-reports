Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# NVIDIA Stage 04 refutation: independent decimal recomputation.
# All monetary amounts are USD millions; shares are millions.

$Known = [decimal]7 / [decimal]2
if ($Known -ne [decimal]3.5) { throw 'Decimal arithmetic sanity test failed.' }

# Re-derived common inputs.
[decimal]$Treasury10Y = 0.0510
[decimal]$ImpliedERP = 0.0441
[decimal]$R = $Treasury10Y + $ImpliedERP
[decimal]$Shares = 24195
[decimal]$ExcessAssets = 52469
[decimal]$Debt = 33500

# Tested excess-assets objection. The $36.9bn disclosure is the short-term
# locked portion of current marketable equity; $4.957bn is separately the
# long-term locked portion reported in Other assets. The original bridge is
# therefore retained, not corrected.
[decimal]$MarketableEquity = 42783
[decimal]$CurrentLockedPublicEquity = 36900
[decimal]$LockedInOtherAssets = 4957
[decimal]$CorrectedUnrestrictedPublicEquity = $MarketableEquity - $CurrentLockedPublicEquity
[decimal]$ExcessAssetCorrection = 0
[decimal]$ExcessAssetPerShareEffect = $ExcessAssetCorrection / $Shares

# July 26, 2026 operating balance sheet, rebuilt from the filed balance sheet.
[decimal]$FiledNWC = 63059 + 31575 + 3409 - 15059 - 26960
[decimal]$MinimumCash = 10000
[decimal]$NetLongCapital = $MinimumCash + 14285 + 5390 + 21125 + 2998 + 12159 +
    (15746 - 4957 - 824) - 4985 - 10918
[decimal]$FiledIC = $FiledNWC + $NetLongCapital
[decimal]$L = $Debt / $FiledIC

# Unreported interval between the latest balance sheet and valuation date, using
# the model's own stated revenue and investment assumptions. This is not added to
# value; it is printed to expose the unresolved cash-location issue.
[decimal]$BridgeRevenue = 108000 + 117000 * ([decimal]18 / [decimal]98)
[decimal]$BridgeWC = $BridgeRevenue * [decimal]0.10
[decimal]$BridgeCapex = $BridgeRevenue * [decimal]0.03
[decimal]$BridgeDA = $BridgeRevenue * [decimal]0.012
[decimal]$BridgeOther = $BridgeRevenue * [decimal]0.03
[decimal]$OpeningNWC = $FiledNWC + $BridgeWC
[decimal]$OpeningLong = $NetLongCapital + $BridgeCapex - $BridgeDA
[decimal]$OpeningSupport = $BridgeOther
[decimal]$OpeningIC = $OpeningNWC + $OpeningLong + $OpeningSupport

# TTM baseline, independently bridged from the three filed periods.
$Baseline = [ordered]@{
    Revenue = @([decimal]215938,[decimal]177837,[decimal]90805)
    NetIncome = @([decimal]120067,[decimal]118010,[decimal]45197)
    DA = @([decimal]2843,[decimal]2124,[decimal]1280)
    Capex = @([decimal]6042,[decimal]4434,[decimal]3122)
    WCInvestment = @([decimal]15949,[decimal]27164,[decimal]2368)
}
Write-Output "KNOWN|7/2=$Known"
foreach ($key in $Baseline.Keys) {
    [decimal]$ttm = $Baseline[$key][0] + $Baseline[$key][1] - $Baseline[$key][2]
    Write-Output ("BASELINE|{0}|FY={1}|currentYTD={2}|priorYTD={3}|TTM={4}" -f
        $key,$Baseline[$key][0],$Baseline[$key][1],$Baseline[$key][2],$ttm)
}
[decimal]$ReportedOwnerCash = [decimal]192880 + [decimal]3687 - [decimal]7354 - [decimal]40745 -
    [decimal]15944 - [decimal]1156 + [decimal]24896
[decimal]$NormalizedOwnerCash = $ReportedOwnerCash - [decimal]30552*(1-[decimal]0.17) + [decimal]733*(1-[decimal]0.17)
Write-Output ("OWNER_CASH|reported={0}|normalized={1}|normalizedMargin={2}" -f $ReportedOwnerCash,$NormalizedOwnerCash,($NormalizedOwnerCash/[decimal]302970))

# Five filed fiscal-year operating NWC balances, defined consistently with the
# model: AR + inventory + current prepaids - AP - accrued current liabilities.
$NWCHistory = @(
    [pscustomobject]@{Year='FY2022'; Revenue=[decimal]26914; AR=[decimal]4650; Inventory=[decimal]2605; Prepaids=[decimal]366; AP=[decimal]1783; Accrued=[decimal]2552},
    [pscustomobject]@{Year='FY2023'; Revenue=[decimal]26974; AR=[decimal]3827; Inventory=[decimal]5159; Prepaids=[decimal]791; AP=[decimal]1193; Accrued=[decimal]4120},
    [pscustomobject]@{Year='FY2024'; Revenue=[decimal]60922; AR=[decimal]9999; Inventory=[decimal]5282; Prepaids=[decimal]3080; AP=[decimal]2699; Accrued=[decimal]6682},
    [pscustomobject]@{Year='FY2025'; Revenue=[decimal]130497; AR=[decimal]23065; Inventory=[decimal]10080; Prepaids=[decimal]3771; AP=[decimal]6310; Accrued=[decimal]11737},
    [pscustomobject]@{Year='FY2026'; Revenue=[decimal]215938; AR=[decimal]38466; Inventory=[decimal]21403; Prepaids=[decimal]3180; AP=[decimal]9812; Accrued=[decimal]21352}
)
[decimal]$NWCFloor = [decimal]1
foreach ($h in $NWCHistory) {
    [decimal]$nwc = $h.AR + $h.Inventory + $h.Prepaids - $h.AP - $h.Accrued
    [decimal]$ratio = $nwc / $h.Revenue
    if ($ratio -lt $NWCFloor) { $NWCFloor = $ratio }
    Write-Output ("NWC_HISTORY|{0}|balance={1}|revenue={2}|ratio={3}" -f $h.Year,$nwc,$h.Revenue,$ratio)
}
[decimal]$LatestNWCRatio = $FiledNWC / ([decimal]215938 + [decimal]177837 - [decimal]90805)
Write-Output ("NWC_FLOOR|fiveYearMinimum={0}|latestInterim={1}" -f $NWCFloor,$LatestNWCRatio)

$InterestRates = @(
    [decimal]0.0441022388059701492537313433,[decimal]0.046,[decimal]0.048,[decimal]0.050,
    [decimal]0.052,[decimal]0.054,[decimal]0.056,[decimal]0.058,[decimal]0.060,[decimal]0.060
)
[decimal]$TerminalInterestRate = 0.060
$Tax = @([decimal]0.17,[decimal]0.17,[decimal]0.175,[decimal]0.18,[decimal]0.185,[decimal]0.19,[decimal]0.195,[decimal]0.20,[decimal]0.20,[decimal]0.20)

$FiledNotes = @(
    @([decimal]1000,[decimal]0.0331),@([decimal]3500,[decimal]0.0439),@([decimal]1250,[decimal]0.0164),
    @([decimal]3500,[decimal]0.0445),@([decimal]1500,[decimal]0.0293),@([decimal]4000,[decimal]0.0460),
    @([decimal]1250,[decimal]0.0209),@([decimal]3500,[decimal]0.0482),@([decimal]4000,[decimal]0.0501),
    @([decimal]1000,[decimal]0.0354),@([decimal]3000,[decimal]0.0561),@([decimal]2000,[decimal]0.0354),
    @([decimal]3500,[decimal]0.0566),@([decimal]500,[decimal]0.0373)
)
[decimal]$NotePrincipalCheck=0; [decimal]$WeightedInterestNumerator=0
foreach($note in $FiledNotes){$NotePrincipalCheck += $note[0];$WeightedInterestNumerator += $note[0]*$note[1]}
[decimal]$FiledWeightedRate=$WeightedInterestNumerator/$NotePrincipalCheck
Write-Output ("DEBT_CHECK|principal={0}|weightedEffectiveRate={1}|modelRate={2}|difference={3}" -f $NotePrincipalCheck,$FiledWeightedRate,$InterestRates[0],($FiledWeightedRate-$InterestRates[0]))

# Period-one filing comparators.
[decimal]$RunRevenue=96221*4
[decimal]$RunOpMargin=(63734+222)/[decimal]96221
[decimal]$RunCapex=(4434-1757)*4
[decimal]$RunDA=(2124-997)*4
[decimal]$GuideRevenue=108000*4
[decimal]$GuideOpMargin=[decimal]0.74-[decimal]9200/[decimal]108000
Write-Output ("P1_COMPARATORS|runRevenue={0}|runOpMargin={1}|runCapex={2}|runDA={3}|runTax={4}|guideRevenue={5}|guideOpMargin={6}|guideTax={7}" -f
    $RunRevenue,$RunOpMargin,$RunCapex,$RunDA,[decimal]0.165,$GuideRevenue,$GuideOpMargin,[decimal]0.17)

function Scenario {
    param([string]$Id,[decimal]$P,[decimal]$CP1,[decimal]$GP1,[decimal[]]$P1Parts,
          [decimal[]]$CG,[decimal[]]$GG,[decimal[]]$GM,[decimal[]]$Opex,
          [decimal[]]$DA,[decimal[]]$Capex,[decimal[]]$NWC,[decimal[]]$Other,[decimal]$G)
    [pscustomobject]@{Id=$Id;P=$P;CP1=$CP1;GP1=$GP1;P1Parts=$P1Parts;CG=$CG;GG=$GG;
        GM=$GM;Opex=$Opex;DA=$DA;Capex=$Capex;NWC=$NWC;Other=$Other;G=$G}
}

[decimal]$RemQ4 = 117000 * ([decimal]80/[decimal]98)
$Scenarios = @(
    (Scenario 'O1' 0.28 590000 30000 @($RemQ4,150000,165000,180000,(620000-$RemQ4-150000-165000-180000)) `
        @(0.35,0.25,0.18,0.13,0.10,0.08,0.06,0.05,0.04) @(0.12,0.10,0.08,0.07,0.06,0.05,0.045,0.04,0.04) `
        @(0.725,0.73,0.73,0.725,0.72,0.71,0.70,0.69,0.68,0.67) @(0.115,0.12,0.13,0.145,0.15,0.15,0.15,0.15,0.145,0.135) `
        @(0.013,0.013,0.013,0.014,0.014,0.015,0.015,0.015,0.015,0.015) @(0.035,0.035,0.034,0.033,0.032,0.031,0.030,0.030,0.030,0.030) `
        @(0.18,0.17,0.15,0.13,0.11,0.10,0.09,0.08,0.07,0.07) @(0.04,0.04,0.04,0.04,0.045,0.045,0.05,0.05,0.05,0.05) 0.04),
    (Scenario 'O2' 0.35 522000 28000 @(90000,120000,145000,165000,30000) `
        @(0.18,0.12,0.08,0.06,0.05,0.045,0.04,0.035,0.035) @(0.06,0.05,0.04,0.04,0.035,0.035,0.035,0.035,0.035) `
        @(0.71,0.705,0.695,0.685,0.67,0.655,0.64,0.625,0.61,0.60) @(0.13,0.145,0.165,0.195,0.21,0.205,0.20,0.195,0.185,0.18) `
        @(0.013,0.013,0.014,0.014,0.015,0.015,0.015,0.016,0.016,0.016) @(0.032,0.032,0.031,0.030,0.030,0.029,0.029,0.028,0.028,0.028) `
        @(0.18,0.17,0.15,0.13,0.12,0.11,0.10,0.09,0.08,0.08) @(0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04) 0.035),
    (Scenario 'O3' 0.22 474000 26000 @(85000,110000,130000,150000,25000) `
        @(0.10,0.02,-0.05,-0.05,0.00,0.02,0.03,0.03,0.03) @(0.05,0.04,0.03,0.03,0.03,0.03,0.03,0.03,0.03) `
        @(0.64,0.61,0.58,0.55,0.53,0.51,0.50,0.49,0.485,0.48) @(0.14,0.17,0.20,0.22,0.24,0.24,0.24,0.23,0.225,0.22) `
        @(0.014,0.014,0.015,0.015,0.016,0.016,0.017,0.017,0.018,0.018) @(0.035,0.035,0.035,0.033,0.032,0.031,0.030,0.030,0.030,0.030) `
        @(0.18,0.17,0.15,0.13,0.12,0.11,0.10,0.09,0.08,0.08) @(0.03,0.03,0.035,0.04,0.05,0.05,0.055,0.06,0.06,0.06) 0.03),
    (Scenario 'O4' 0.10 407000 23000 @(75000,90000,110000,135000,20000) `
        @(-0.25,-0.20,-0.05,0.00,0.02,0.025,0.025,0.025,0.025) @(-0.10,-0.05,0.00,0.01,0.02,0.025,0.025,0.025,0.025) `
        @(0.52,0.40,0.32,0.34,0.38,0.41,0.43,0.44,0.45,0.45) @(0.22,0.35,0.42,0.39,0.38,0.36,0.33,0.29,0.27,0.27) `
        @(0.015,0.018,0.020,0.022,0.022,0.021,0.020,0.020,0.020,0.020) @(0.030,0.025,0.020,0.015,0.018,0.020,0.022,0.024,0.025,0.025) `
        @(0.16,0.12,0.10,0.09,0.09,0.09,0.08,0.08,0.08,0.08) @(0.05,0.08,0.08,0.06,0.06,0.06,0.06,0.06,0.06,0.06) 0.025),
    (Scenario 'O5' 0.05 430000 25000 @(80000,100000,120000,135000,20000) `
        @(0.00,-0.10,-0.08,-0.05,0.00,0.02,0.03,0.03,0.03) @(0.00,-0.05,-0.05,0.00,0.02,0.025,0.03,0.03,0.03) `
        @(0.60,0.55,0.50,0.48,0.50,0.52,0.53,0.54,0.55,0.55) @(0.22,0.25,0.28,0.30,0.28,0.27,0.26,0.25,0.25,0.25) `
        @(0.015,0.016,0.017,0.018,0.019,0.020,0.020,0.020,0.020,0.020) @(0.040,0.040,0.038,0.035,0.033,0.031,0.030,0.029,0.028,0.028) `
        @(0.18,0.16,0.14,0.13,0.12,0.11,0.10,0.09,0.08,0.08) @(0.04,0.05,0.06,0.07,0.07,0.07,0.07,0.07,0.07,0.07) 0.03)
)

function Dcf {
    param([object]$S,[bool]$ApplyNWCFloor=$false,[bool]$HoldYear5=$false)
    [decimal]$parts = 0
    foreach ($x in $S.P1Parts) { $parts += [decimal]$x }
    if ($parts -ne $S.CP1 + $S.GP1) { throw "$($S.Id) period-one components fail." }

    [decimal]$c=$S.CP1; [decimal]$gRev=$S.GP1
    [decimal]$openNWC=$OpeningNWC; [decimal]$openLong=$OpeningLong; [decimal]$openSupport=$OpeningSupport
    [decimal]$openIC=$OpeningIC; [decimal]$openDebt=$Debt; [decimal]$dfDenom=1; [decimal]$pv=0
    $Rows = [System.Collections.Generic.List[object]]::new()
    [decimal]$maxBalanceError=0
    for ($i=0; $i -lt 10; $i++) {
        if ($i -gt 0) { $c *= 1 + [decimal]$S.CG[$i-1]; $gRev *= 1 + [decimal]$S.GG[$i-1] }
        [int]$j = if ($HoldYear5 -and $i -ge 5) { 4 } else { $i }
        [decimal]$rev=$c+$gRev; [decimal]$gm=$S.GM[$j]; [decimal]$opx=$S.Opex[$j]
        [decimal]$daR=$S.DA[$j]; [decimal]$capR=$S.Capex[$j]; [decimal]$nwcR=$S.NWC[$j]; [decimal]$otherR=$S.Other[$j]
        if ($ApplyNWCFloor -and $nwcR -lt $NWCFloor) { $nwcR=$NWCFloor }
        [decimal]$ebit=$rev*($gm-$opx); [decimal]$interest=$openDebt*$InterestRates[$i]
        [decimal]$pretax=$ebit-$interest; [decimal]$taxAmt=if($pretax -gt 0){$pretax*$Tax[$j]}else{0}
        [decimal]$ni=$pretax-$taxAmt; [decimal]$da=$rev*$daR; [decimal]$cap=$rev*$capR
        [decimal]$endNWC=$rev*$nwcR; [decimal]$wcInv=$endNWC-$openNWC; [decimal]$other=$rev*$otherR
        [decimal]$netInv=$cap-$da+$wcInv+$other; [decimal]$borrow=$L*$netInv
        [decimal]$endDebt=$openDebt+$borrow
        if($endDebt -lt 0){$borrow=-$openDebt;$endDebt=0}
        [decimal]$owner=$ni+$da-$cap-$wcInv-$other+$borrow
        [decimal]$endLong=$openLong+$cap-$da; [decimal]$endSupport=$openSupport+$other
        [decimal]$endIC=$endNWC+$endLong+$endSupport; [decimal]$balanceError=$endIC-($openIC+$netInv)
        if ([math]::Abs($balanceError) -gt $maxBalanceError) { $maxBalanceError=[math]::Abs($balanceError) }
        $dfDenom *= 1+$R; [decimal]$pvOwner=$owner/$dfDenom; $pv += $pvOwner
        $Rows.Add([pscustomobject]@{Revenue=$rev;EBIT=$ebit;NOPAT=$ebit*(1-$Tax[$j]);NI=$ni;DA=$da;Capex=$cap;
            NWC=$endNWC;WCInv=$wcInv;Other=$other;NetInv=$netInv;Borrow=$borrow;Owner=$owner;IC=$endIC;Debt=$endDebt;PV=$pvOwner})
        $openNWC=$endNWC;$openLong=$endLong;$openSupport=$endSupport;$openIC=$endIC;$openDebt=$endDebt
    }
    $last=$Rows[9]; [decimal]$tg=$S.G; [decimal]$tRev=$last.Revenue*(1+$tg)
    [int]$tj=if($HoldYear5){4}else{9}; [decimal]$tnwcR=$S.NWC[$tj]
    if($ApplyNWCFloor -and $tnwcR -lt $NWCFloor){$tnwcR=$NWCFloor}
    [decimal]$tEBIT=$tRev*([decimal]$S.GM[$tj]-[decimal]$S.Opex[$tj]); [decimal]$tPretax=$tEBIT-$last.Debt*$TerminalInterestRate
    [decimal]$tTax=if($tPretax -gt 0){$tPretax*$Tax[$tj]}else{0}; [decimal]$tNI=$tPretax-$tTax
    [decimal]$tDA=$tRev*$S.DA[$tj]; [decimal]$tCap=$tRev*$S.Capex[$tj]; [decimal]$tNWC=$tRev*$tnwcR
    [decimal]$tWCInv=$tNWC-$last.NWC; [decimal]$tOther=$tRev*$S.Other[$tj]
    [decimal]$tNetInv=$tCap-$tDA+$tWCInv+$tOther; [decimal]$tBorrow=$L*$tNetInv
    [decimal]$tOwner=$tNI+$tDA-$tCap-$tWCInv-$tOther+$tBorrow
    [decimal]$tv=$tOwner/($R-$tg); [decimal]$pvTV=$tv/$dfDenom; [decimal]$value=($pv+$pvTV+$ExcessAssets)/$Shares
    [decimal]$tNOPAT=$tEBIT*(1-$Tax[$tj]); [decimal]$ronic=($tNOPAT-$last.NOPAT)/$tNetInv
    [pscustomobject]@{Value=$value;PVExplicit=$pv;PVTerminal=$pvTV;Rows=$Rows;TerminalOwner=$tOwner;TerminalNetInv=$tNetInv;
        TerminalNOPAT=$tNOPAT;RONIC=$ronic;MaxBalanceError=$maxBalanceError;P1Parts=$parts}
}

[decimal]$ProbabilitySum=0; [decimal]$WeightedBase=0; [decimal]$WeightedCorrected=0
$Modeled = @{O1=[decimal]354.7448;O2=[decimal]156.1521;O3=[decimal]56.4120;O4=[decimal]10.9243;O5=[decimal]37.9612}
foreach($s in $Scenarios){
    $base=Dcf $s; $corrected=Dcf $s $true; $prefade=Dcf $s $false $true; $correctedPrefade=Dcf $s $true $true
    $ProbabilitySum += $s.P; $WeightedBase += $s.P*$base.Value; $WeightedCorrected += $s.P*$corrected.Value
    Write-Output ("P1_CHECK|{0}|revenue={1}|opMargin={2}|capex={3}|DA={4}|tax={5}|vsGuide={6}|vsRun={7}" -f
        $s.Id,$base.Rows[0].Revenue,([decimal]$s.GM[0]-[decimal]$s.Opex[0]),$base.Rows[0].Capex,$base.Rows[0].DA,[decimal]$Tax[0],
        ($base.Rows[0].Revenue/$GuideRevenue-1),($base.Rows[0].Revenue/$RunRevenue-1))
    Write-Output ("RECOMPUTE|{0}|modeled={1}|independent={2}|difference={3}|wcFloorValue={4}|wcEffect={5}|excessEffect={6}|fullyCorrected={7}|preFade={8}|correctedPreFade={9}|maxBalanceError={10}|terminalRONIC={11}|correctedRONIC={12}" -f
        $s.Id,$Modeled[$s.Id],$base.Value,($base.Value-$Modeled[$s.Id]),$corrected.Value,($corrected.Value-$base.Value),$ExcessAssetPerShareEffect,($corrected.Value+$ExcessAssetPerShareEffect),$prefade.Value,$correctedPrefade.Value,$base.MaxBalanceError,$base.RONIC,$corrected.RONIC)
}
Write-Output ("TOTAL|r={0}|L={1}|filedNWC={2}|filedIC={3}|openingIC={4}|probability={5}|weightedBase={6}|weightedCorrected={7}|weightedWCEffect={8}" -f
    $R,$L,$FiledNWC,$FiledIC,$OpeningIC,$ProbabilitySum,$WeightedBase,$WeightedCorrected,($WeightedCorrected-$WeightedBase))
Write-Output ("EXCESS_TEST_REJECTED|marketableEquity={0}|currentLocked={1}|unrestrictedCurrent={2}|separateLockedOtherAssets={3}|assetCorrection={4}|perShareEffect={5}|fullyCorrectedWeighted={6}" -f
    $MarketableEquity,$CurrentLockedPublicEquity,$CorrectedUnrestrictedPublicEquity,$LockedInOtherAssets,$ExcessAssetCorrection,$ExcessAssetPerShareEffect,($WeightedCorrected+$ExcessAssetPerShareEffect))

# Illustrative, unresolved pre-valuation owner-cash estimate from the model's own
# bridge assumptions and Q3 guidance-derived operating margin. It is not applied.
[decimal]$BridgeOpMargin = [decimal]0.74 - [decimal]9200/[decimal]108000
[decimal]$BridgeDays = [decimal](98+18) # Q3 (98 days) plus elapsed Q4 days
[decimal]$BridgeInterest = $Debt*$InterestRates[0]*($BridgeDays/[decimal]365)
[decimal]$BridgePretax = $BridgeRevenue*$BridgeOpMargin-$BridgeInterest
[decimal]$BridgeNI = $BridgePretax*(1-[decimal]0.17)
[decimal]$BridgeNetInv = $BridgeCapex-$BridgeDA+$BridgeWC+$BridgeOther
[decimal]$BridgeBorrow = $L*$BridgeNetInv
[decimal]$BridgeOwnerCash = $BridgeNI+$BridgeDA-$BridgeCapex-$BridgeWC-$BridgeOther+$BridgeBorrow
Write-Output ("UNRESOLVED_BRIDGE_CASH|revenue={0}|NI={1}|netInvestment={2}|netBorrowing={3}|ownerCash={4}|perShareUpperEstimate={5}" -f
    $BridgeRevenue,$BridgeNI,$BridgeNetInv,$BridgeBorrow,$BridgeOwnerCash,($BridgeOwnerCash/$Shares))
