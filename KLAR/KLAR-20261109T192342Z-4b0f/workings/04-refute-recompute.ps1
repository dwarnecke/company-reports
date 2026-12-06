$ErrorActionPreference = 'Stop'

# KLAR Stage 04 independent recomputation. The Stage 03 file is loaded only to
# reuse its stated driver arrays and constants. No modeled schedule or value is
# consumed: Audit-Outcome rebuilds every operating line, balance roll, owner-
# cash bridge, discount factor and terminal value independently.
. .\03-model-dcf.ps1 | Out-Null

# Reported TTM inputs: FY2025 + H1 2026 - H1 2025, USD millions.
$Baseline = [ordered]@{
    Revenue = @(3509, 2054, 1524)
    CommonNI = @(-294, -1, -153)
    DA = @(125, 44, 77)
    Capex = @(30, 16, 14)
    OperatingWCInvestment = @(172, -12, -165)
    CreditAssetInvestment = @(3578, 74, 1485)
    OtherFinancialInvestment = @(0, 565, 0)
    NotesNetBorrowing = @(817, 141, 167)
    DepositNetBorrowing = @(2148, -604, 3155)
}

function D([object]$x) { return [decimal]$x }
function A([decimal]$x) { if ($x -lt 0) { return -$x }; return $x }
function Pct([decimal]$x,[int]$n=2) { return ($x*100).ToString("F$n",[Globalization.CultureInfo]::InvariantCulture)+'%' }
function Num([decimal]$x,[int]$n=4) { return $x.ToString("F$n",[Globalization.CultureInfo]::InvariantCulture) }

# Required decimal-arithmetic smoke test.
[decimal]$Smoke = (([decimal]100 + 20 - 10) / 2)
if ($Smoke -ne 55) { throw 'Decimal smoke test failed' }
Write-Output "SMOKE|((100+20-10)/2)|$Smoke"

foreach ($k in $Baseline.Keys) {
    [decimal]$fy = $Baseline[$k][0]
    [decimal]$cy = $Baseline[$k][1]
    [decimal]$py = $Baseline[$k][2]
    [decimal]$ttm = $fy + $cy - $py
    Write-Output "BASELINE|$k|FY25=$fy|H126=$cy|H125=$py|TTM=$ttm"
}

[decimal]$TTMCommonNI = -294 - 1 - (-153)
[decimal]$TTMDA = 125 + 44 - 77
[decimal]$TTMCapex = 30 + 16 - 14
[decimal]$TTMWC = 172 - 12 - (-165)
[decimal]$TTMCredit = 3578 + 74 - 1485
[decimal]$TTMOtherFin = 565
[decimal]$TTMNotes = 817 + 141 - 167
[decimal]$TTMDeposits = 2148 - 604 - 3155
[decimal]$TTMCombinedFunding = $TTMNotes + $TTMDeposits
[decimal]$TTMOwnerCash = $TTMCommonNI + $TTMDA - $TTMCapex - $TTMWC - $TTMCredit - $TTMOtherFin + $TTMCombinedFunding
Write-Output "BASELINE_BRIDGE|NI=$TTMCommonNI|DA=$TTMDA|capex=$TTMCapex|WC=$TTMWC|grossFinancialInvestment=$($TTMCredit+$TTMOtherFin)|combinedOperatingAndCorporateFunding=$TTMCombinedFunding|ownerCash=$TTMOwnerCash"

# Evidence-based portion of period 1. FY2026 midpoint less H1 actual and the
# Q3 guidance midpoint implies a Q4 midpoint; 52 of Q4's 92 days remain after
# the valuation date. The company provides no 2027 quarterly guidance.
[decimal]$FY26RevenueMidpoint=4120
[decimal]$H126Revenue=2054
[decimal]$Q3RevenueGuideMidpoint=(940+980)/2
[decimal]$Q4RevenueImpliedMidpoint=$FY26RevenueMidpoint-$H126Revenue-$Q3RevenueGuideMidpoint
[decimal]$PostValuationQ4Revenue=$Q4RevenueImpliedMidpoint*52/92
Write-Output "P1_GUIDANCE_BRIDGE|FY26mid=$FY26RevenueMidpoint|H1actual=$H126Revenue|Q3guideMid=$Q3RevenueGuideMidpoint|Q4impliedMid=$Q4RevenueImpliedMidpoint|Nov10_Dec31_prorata=$(Num $PostValuationQ4Revenue 3)|2027Guidance=none"

function Audit-Outcome {
    param($O,[decimal]$BorrowShare,[bool]$HoldP5=$false)

    [decimal]$active = $OpeningActiveUsers
    [decimal]$spend = $OpeningSpendPerUser
    [decimal]$priorNetFin = $OpeningNetFinancialAssets
    [decimal]$priorNWC = $OpeningNWC
    [decimal]$priorNetFixed = $OpeningNetFixed
    [decimal]$priorIC = $OpeningInvestedCapital
    [decimal]$debt = $OpeningDebt
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        [int]$t = $i + 1
        [int]$j = if ($HoldP5 -and $i -ge 5) { 4 } else { $i }
        if ($O.EventPeriod -gt 0 -and $t -gt $O.EventPeriod) {
            $rows += [pscustomobject]@{P=$t; Revenue=[decimal]0; GMV=[decimal]0; DirectShare=[decimal]0; EBIT=[decimal]0; CommonNI=[decimal]0; DA=[decimal]0; Capex=[decimal]0; WCInv=[decimal]0; OtherInv=[decimal]0; NetInv=[decimal]0; NetBorrow=[decimal]0; RawOCF=[decimal]0; Receipt=[decimal]0; Debt=$debt; IC=[decimal]0; CommonCapital=[decimal]0; BalanceResidual=[decimal]0; BridgeResidual=[decimal]0; OwnerMargin=[decimal]0; CET1=[decimal]$O.CET1Buffer[$i]; Issuance=[decimal]$O.Issuance[$i]; Retrench=[int]$O.RetrenchFlag[$i]; Capital=[int]$O.CapitalFlag[$i]; Days=[decimal]0; Liquidity=[decimal]0; Funded=[decimal]0; NWCRatio=[decimal]0; DARatio=[decimal]0; CapexRatio=[decimal]0; PreInterestMargin=[decimal]0; TaxRate=[decimal]0; DebtRate=[decimal]0}
            continue
        }

        $active *= (1 + [decimal]$O.ActiveGrowth[$i])
        $spend *= (1 + [decimal]$O.SpendGrowth[$i])
        [decimal]$gmv = $active * $spend
        [decimal]$coreRevenue = $gmv * ([decimal]$O.CoreTake[$j] + [decimal]$O.InterestTake[$j] + [decimal]$O.GainTake[$j])
        [decimal]$directRevenue = $active * [decimal]$O.DirectARPU[$i]
        [decimal]$revenue = $coreRevenue + $directRevenue
        [decimal]$tmd = $revenue * [decimal]$O.TMDMargin[$j]
        [decimal]$directShare = if ($tmd -ne 0) { $directRevenue * [decimal]$O.DirectMargin / $tmd } else { 0 }

        [decimal]$days = $O.ReceivableDays[$j]
        [decimal]$liqRatio = $O.LiquidityRatio[$j]
        [decimal]$funded = $O.FundedShare[$j]
        [decimal]$receivables = $gmv * $days / 365
        [decimal]$liquidityAssets = $revenue * $liqRatio
        [decimal]$netFin = ($receivables + $liquidityAssets) * (1 - $funded)
        [decimal]$nwcRatio = $O.NWCRatio[$j]
        [decimal]$nwc = $revenue * $nwcRatio
        [decimal]$daRatio = $O.DARatio[$j]
        [decimal]$capexRatio = $O.CapexRatio[$j]
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$netFixed = $priorNetFixed + $capex - $da
        [decimal]$ic = $netFin + $nwc + $netFixed + $Goodwill
        [decimal]$wcInv = $nwc - $priorNWC
        [decimal]$otherInv = $netFin - $priorNetFin
        [decimal]$netInv = $capex - $da + $wcInv + $otherInv
        [decimal]$balanceResidual = ($ic - $priorIC) - $netInv
        [decimal]$netBorrow = $BorrowShare * $netInv
        if ($debt + $netBorrow -lt 0) { $netBorrow = -$debt }
        [decimal]$interest = $debt * [decimal]$O.DebtRate[$j]
        [decimal]$ebit = $revenue * [decimal]$O.PreInterestMargin[$j]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * [decimal]$O.TaxRate[$j] } else { 0 }
        [decimal]$commonNI = $pretax - $tax - $revenue * [decimal]0.003
        [decimal]$rawOCF = $commonNI - ($netInv - $netBorrow)
        [decimal]$bridgeResidual = $rawOCF - ($commonNI + $da - $capex - $wcInv - $otherInv + $netBorrow)
        [decimal]$receipt = $rawOCF
        if ($O.EventPeriod -gt 0 -and $t -eq $O.EventPeriod) { $receipt = 0 }
        [decimal]$closeDebt = $debt + $netBorrow
        [decimal]$commonCapital = $ic - $closeDebt - $NCI
        [decimal]$ownerMargin = if ($revenue -ne 0) { $receipt / $revenue } else { 0 }
        $rows += [pscustomobject]@{P=$t; Revenue=$revenue; GMV=$gmv; DirectShare=$directShare; EBIT=$ebit; CommonNI=$commonNI; DA=$da; Capex=$capex; WCInv=$wcInv; OtherInv=$otherInv; NetInv=$netInv; NetBorrow=$netBorrow; RawOCF=$rawOCF; Receipt=$receipt; Debt=$closeDebt; IC=$ic; CommonCapital=$commonCapital; BalanceResidual=$balanceResidual; BridgeResidual=$bridgeResidual; OwnerMargin=$ownerMargin; CET1=[decimal]$O.CET1Buffer[$i]; Issuance=[decimal]$O.Issuance[$i]; Retrench=[int]$O.RetrenchFlag[$i]; Capital=[int]$O.CapitalFlag[$i]; Days=$days; Liquidity=$liqRatio; Funded=$funded; NWCRatio=$nwcRatio; DARatio=$daRatio; CapexRatio=$capexRatio; PreInterestMargin=[decimal]$O.PreInterestMargin[$j]; TaxRate=[decimal]$O.TaxRate[$j]; DebtRate=[decimal]$O.DebtRate[$j]}
        $priorNetFin=$netFin; $priorNWC=$nwc; $priorNetFixed=$netFixed; $priorIC=$ic; $debt=$closeDebt
    }

    [decimal]$terminalOCF=0; [decimal]$terminalCorrectedOCF=0; [decimal]$terminalNI=0
    [decimal]$terminalEBIT=0; [decimal]$terminalNOPAT=0; [decimal]$terminalNetInv=0
    [decimal]$terminalIC=0; [decimal]$ronc=0; [decimal]$incrementalRonc=0
    [decimal]$requiredNetInv=0
    if ($O.EventPeriod -eq 0) {
        $p10=$rows[9]; [decimal]$g=$O.TerminalGrowth
        [decimal]$tr=$p10.Revenue*(1+$g); [decimal]$tg=$p10.GMV*(1+$g)
        [decimal]$tnf=(($tg*$p10.Days/365)+($tr*$p10.Liquidity))*(1-$p10.Funded)
        [decimal]$tnwc=$tr*$p10.NWCRatio
        [decimal]$tda=$tr*$p10.DARatio; [decimal]$tcapex=$tr*$p10.CapexRatio
        [decimal]$p10NetFin=(($p10.GMV*$p10.Days/365)+($p10.Revenue*$p10.Liquidity))*(1-$p10.Funded)
        [decimal]$p10NWC=$p10.Revenue*$p10.NWCRatio
        [decimal]$p10NetFixed=$p10.IC-$p10NetFin-$p10NWC-$Goodwill
        [decimal]$tnetFixed=$p10NetFixed+$tcapex-$tda
        $terminalIC=$tnf+$tnwc+$tnetFixed+$Goodwill
        [decimal]$twc=$tnwc-$p10NWC; [decimal]$tother=$tnf-$p10NetFin
        $terminalNetInv=$tcapex-$tda+$twc+$tother
        [decimal]$tnb=$BorrowShare*$terminalNetInv
        [decimal]$tinterest=$p10.Debt*$p10.DebtRate
        $terminalEBIT=$tr*$p10.PreInterestMargin
        [decimal]$tpretax=$terminalEBIT-$tinterest
        [decimal]$ttax=if($tpretax -gt 0){$tpretax*$p10.TaxRate}else{0}
        $terminalNI=$tpretax-$ttax-$tr*[decimal]0.003
        $terminalOCF=$terminalNI-($terminalNetInv-$tnb)
        $terminalCorrectedOCF=$terminalOCF

        # Correct terminal return test: NOPAT and total (not equity) reinvestment.
        $terminalNOPAT=$terminalEBIT*(1-$p10.TaxRate)
        if ($terminalNOPAT -ne 0) {
            [decimal]$reinvestmentRate=$terminalNetInv/$terminalNOPAT
            if ($reinvestmentRate -ne 0) { $ronc=$g/$reinvestmentRate }
        }
        [decimal]$p10NOPAT=$p10.EBIT*(1-$p10.TaxRate)
        [decimal]$deltaIC=$terminalIC-$p10.IC
        if ($deltaIC -ne 0) { $incrementalRonc=($terminalNOPAT-$p10NOPAT)/$deltaIC }

        # No evidenced structural moat supports O1/O2's >r return after P10.
        # Preserve the explicit path, but require terminal reinvestment consistent
        # with RONC=r. Funding remains at the policy/model share.
        if ($O.Id -in @('O1','O2') -and $ronc -gt $Hurdle) {
            $requiredNetInv=$terminalNOPAT*$g/$Hurdle
            $terminalCorrectedOCF=$terminalNI-$requiredNetInv*(1-$BorrowShare)
        } else { $requiredNetInv=$terminalNetInv }
    }

    [decimal]$factor=1; [decimal]$explicitPV=0; [decimal]$maxBal=0; [decimal]$maxBridge=0
    foreach($x in $rows){
        $factor*=(1+$Hurdle); $explicitPV+=$x.Receipt/$factor
        if((A $x.BalanceResidual)-gt $maxBal){$maxBal=A $x.BalanceResidual}
        if((A $x.BridgeResidual)-gt $maxBridge){$maxBridge=A $x.BridgeResidual}
    }
    [decimal]$modelPV=$explicitPV; [decimal]$correctedPV=$explicitPV
    if($O.EventPeriod -eq 0){
        $modelPV += ($terminalOCF/($Hurdle-$O.TerminalGrowth))/$factor
        $correctedPV += ($terminalCorrectedOCF/($Hurdle-$O.TerminalGrowth))/$factor
    }
    [decimal]$modelUnfloored=$modelPV/$DilutedShares
    [decimal]$correctedUnfloored=$correctedPV/$DilutedShares
    [decimal]$modelPerShare=if($modelUnfloored -gt 0){$modelUnfloored}else{0}
    [decimal]$correctedPerShare=if($correctedUnfloored -gt 0){$correctedUnfloored}else{0}

    [int]$o1=0; [int]$o2=0
    if($O.EventPeriod -eq 0){
        [decimal]$avgDirect=($rows[8].DirectShare+$rows[9].DirectShare)/2
        [decimal]$avgOwner=($rows[7].OwnerMargin+$rows[8].OwnerMargin+$rows[9].OwnerMargin)/3
        if($avgDirect-ge .25 -and $avgOwner-ge .05 -and $rows[9].Issuance-le .10){$o1=1}
        if($o1-eq 0 -and $avgOwner-ge .04 -and $rows[8].CET1-ge 2 -and $rows[9].CET1-ge 2 -and $rows[9].Issuance-le .10){$o2=1}
    }
    return [pscustomobject]@{O=$O;Rows=$rows;ModelPerShare=$modelPerShare;ModelUnfloored=$modelUnfloored;CorrectedPerShare=$correctedPerShare;CorrectedUnfloored=$correctedUnfloored;TerminalOCF=$terminalOCF;CorrectedTerminalOCF=$terminalCorrectedOCF;TerminalNI=$terminalNI;TerminalEBIT=$terminalEBIT;TerminalNOPAT=$terminalNOPAT;TerminalNetInv=$terminalNetInv;RequiredNetInv=$requiredNetInv;RONC=$ronc;IncrementalRONC=$incrementalRonc;MaxBalanceResidual=$maxBal;MaxBridgeResidual=$maxBridge;O1Pass=$o1;O2Pass=$o2}
}

Write-Output "CONSTANTS|Treasury=$Treasury10Y|ERP=$ImpliedERP|r=$Hurdle|probability=$((($Outcomes|Measure-Object Probability -Sum).Sum))|shares=$DilutedShares|L=$L"
$Audit=@(); $ZeroBorrow=@(); [decimal]$weightedModel=0; [decimal]$weightedCorrected=0
foreach($o in $Outcomes){
    $a=Audit-Outcome $o $L; $z=Audit-Outcome $o 0; $h=Audit-Outcome $o $L $true
    $Audit += $a; $ZeroBorrow += $z
    $weightedModel += $o.Probability*$a.ModelPerShare
    $weightedCorrected += $o.Probability*$a.CorrectedPerShare
    Write-Output "VALUE|$($o.Id)|prob=$(Pct $o.Probability)|modelRecomputed=$(Num $a.ModelPerShare 6)|corrected=$(Num $a.CorrectedPerShare 6)|effect=$(Num ($a.CorrectedPerShare-$a.ModelPerShare) 6)|correctedZeroBorrow=$(Num $z.CorrectedPerShare 6)|unfloored=$(Num $a.CorrectedUnfloored 6)"
    Write-Output "FADE|$($o.Id)|holdP5Model=$(Num $h.ModelPerShare 6)|holdP5Corrected=$(Num $h.CorrectedPerShare 6)|baseModel=$(Num $a.ModelPerShare 6)|baseCorrected=$(Num $a.CorrectedPerShare 6)"
    Write-Output "TERMINAL_AUDIT|$($o.Id)|EBIT=$(Num $a.TerminalEBIT 3)|NOPAT=$(Num $a.TerminalNOPAT 3)|netInvestment=$(Num $a.TerminalNetInv 3)|requiredAtR=$(Num $a.RequiredNetInv 3)|NOPAT_RONC=$(Pct $a.RONC)|incrementalNOPAT_RONC=$(Pct $a.IncrementalRONC)|oldOCF=$(Num $a.TerminalOCF 3)|correctedOCF=$(Num $a.CorrectedTerminalOCF 3)"
    Write-Output "CHECK|$($o.Id)|maxBalanceResidual=$(Num $a.MaxBalanceResidual 9)|maxBridgeResidual=$(Num $a.MaxBridgeResidual 9)|O1Final=$($a.O1Pass)|O2Final=$($a.O2Pass)"
    foreach($x in $a.Rows){Write-Output "AUDITP|$($o.Id)|$($x.P)|revenue=$(Num $x.Revenue 3)|NI=$(Num $x.CommonNI 3)|OCF=$(Num $x.Receipt 3)|debt=$(Num $x.Debt 3)|IC=$(Num $x.IC 3)|commonCapital=$(Num $x.CommonCapital 3)|balanceResidual=$(Num $x.BalanceResidual 9)|bridgeResidual=$(Num $x.BridgeResidual 9)|capital=$($x.Capital)|retrench=$($x.Retrench)"}
}
Write-Output "WEIGHTED|modelRecomputed=$(Num $weightedModel 6)|corrected=$(Num $weightedCorrected 6)|effect=$(Num ($weightedCorrected-$weightedModel) 6)"
Write-Output "O5_CORRECTION|P3_preimpairmentCommonCapital=$(Num $Audit[4].Rows[2].CommonCapital 3)|resolutionImpairment=$(Num (-$Audit[4].Rows[2].CommonCapital) 3)|postimpairmentCommonCapital=0|valueEffect=0"

# Post-H1 Form 4 check. These are a dilution bound, not an applied count:
# actual ordinary shares delivered to three officers were 88,498; new options
# represent at most 4,665,461.5 ordinary equivalents before any treasury-stock
# exercise-price offset. The filing set does not establish the current issuer-
# wide diluted count.
[decimal]$PostH1OrdinaryDelivered = 541 + 65457 + 2621 + 19681 + 198
[decimal]$SykesNewOptions = 341917 + 1319155
[decimal]$FockNewOptions = 104145 + 126987 + 489932
[decimal]$CEOClassCOrdinaryEquiv = (1099917 + 2021470 + 1445264) / 2
[decimal]$PostH1OptionUpperBound = $SykesNewOptions + $FockNewOptions + $CEOClassCOrdinaryEquiv
[decimal]$weightedDilutionBound=0
Write-Output "SHARES_CHECK|JuneOutstanding=379160066|Q2Incremental=200155|modelProxy=$($DilutedShares*1000000)|postH1Delivered=$PostH1OrdinaryDelivered|newOptionOrdinaryEquivUpperBound=$PostH1OptionUpperBound"
for($i=0;$i-lt$Audit.Count;$i++){
    [decimal]$old=$Audit[$i].CorrectedPerShare
    [decimal]$bound=$old*$DilutedShares/($DilutedShares+$PostH1OptionUpperBound/1000000)
    [decimal]$effect=$bound-$old
    $weightedDilutionBound += $Outcomes[$i].Probability*$effect
    Write-Output "DILUTION_BOUND|$($Outcomes[$i].Id)|value=$(Num $old 6)|fullyConvertedBound=$(Num $bound 6)|effect=$(Num $effect 6)"
}
Write-Output "DILUTION_BOUND_WEIGHTED|effect=$(Num $weightedDilutionBound 6)"
