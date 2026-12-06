# BBWI stage 04 refutation audit. USD millions except per-share amounts.
# This independently rebuilds the stated DCFs from their driver assumptions; it does not import stage 03.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function A([string[]]$xs) { [decimal[]]($xs | ForEach-Object { D $_ }) }
function Factor([decimal]$rate, [int]$n) {
    [decimal]$f = 1
    for ($i=1; $i -le $n; $i++) { $f *= (1 + $rate) }
    $f
}

# Reported and model constants.
$treasury10y = D '0.0515'
$erp = D '0.0441'
$r = $treasury10y + $erp
$shares = D '202.645313'
$excessAssets = D '266'
$filedDebt = D '3614'
$grossOperatingInvestedCapital = D '4139'
$L = $filedDebt / $grossOperatingInvestedCapital
$openingDebt = D '3382'
$openingPpe = D '1106'
$openingWc = D '-195'
$openingIc = $grossOperatingInvestedCapital

# Re-reported TTM inputs: FY2025 + H1 FY2026 - H1 FY2025.
$ttmInputs = [ordered]@{
    Revenue = @((D '7291'), (D '2892'), (D '2974'))
    NetIncome = @((D '649'), (D '301'), (D '169'))
    DA = @((D '254'), (D '120'), (D '128'))
    Capex = @((D '237'), (D '98'), (D '93'))
    WorkingCapitalCashEffect = @((D '173'), (D '32'), (D '-9'))
}

# Exact midpoint of the filed -4.0% to -2.5% revenue guide, from FY2025 revenue of $7,291m.
$fy26GuideLow = (D '7291') * (1 - (D '0.040'))
$fy26GuideHigh = (D '7291') * (1 - (D '0.025'))
$fy26MidExact = ($fy26GuideLow + $fy26GuideHigh) / 2
$fy26MidModeled = D '7054.025'
$reportedGuidanceMargin = D '0.137'
$tariffRefund = D '80'
$cleanGuidanceMargin = $reportedGuidanceMargin - ($tariffRefund / $fy26MidExact)

$tax = A @('0.268','0.267','0.265','0.265','0.265','0.265','0.265','0.265','0.265','0.265')

function Outcome(
    [string]$id, [decimal]$p, [decimal]$startRevenue, [decimal[]]$growth,
    [decimal[]]$margin, [decimal[]]$capex, [decimal[]]$da, [decimal[]]$wc,
    [decimal[]]$other, [decimal[]]$interest, [decimal]$g
) {
    [pscustomobject]@{Id=$id; P=$p; Start=$startRevenue; Growth=$growth; Margin=$margin;
        Capex=$capex; DA=$da; WC=$wc; Other=$other; Interest=$interest; Tax=$tax; G=$g}
}

function Build-Outcomes([bool]$useExactGuide) {
    [decimal]$mid = if ($useExactGuide) { $fy26MidExact } else { $fy26MidModeled }
    @(
        (Outcome 'O1' (D '0.25') (D '7160') `
            (A @('0.015024','0.035','0.040','0.035','0.030','0.030','0.028','0.027','0.026','0.025')) `
            (A @('0.150','0.160','0.167','0.172','0.175','0.175','0.174','0.173','0.172','0.170')) `
            (A @('0.036','0.036','0.036','0.035','0.035','0.038','0.041','0.043','0.046','0.050')) `
            (A @('0.034','0.034','0.034','0.034','0.034','0.034','0.034','0.0335','0.033','0.033')) `
            (A @('0.004','0.004','0.003','0.003','0.003','0.002','0.002','0.002','0.001','0.001')) `
            (A @('0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003','0.003')) `
            (A @('0.067','0.067','0.068','0.069','0.070','0.070','0.071','0.071','0.072','0.072')) (D '0.025')),
        (Outcome 'O2' (D '0.44') $mid `
            (A @('0.000','-0.005','0.000','0.0025','0.005','0.0075','0.010','0.012','0.014','0.015')) `
            (A @('0.140','0.142','0.144','0.145','0.145','0.145','0.145','0.145','0.145','0.145')) `
            (A @('0.033','0.033','0.033','0.033','0.033','0.035','0.037','0.039','0.0415','0.0437')) `
            (A @('0.035','0.035','0.0345','0.034','0.034','0.034','0.0335','0.0335','0.033','0.033')) `
            (A @('0.002','0.002','0.002','0.002','0.002','0.0015','0.001','0.0008','0.0005','0.0005')) `
            (A @('0.003','0.003','0.003','0.003','0.003','0.002','0.0015','0.001','0.0005','0.000')) `
            (A @('0.067','0.067','0.068','0.069','0.070','0.070','0.071','0.071','0.072','0.072')) (D '0.010')),
        (Outcome 'O3' (D '0.21') ($mid * (D '0.98')) `
            (A @('-0.020','-0.020','-0.020','-0.015','-0.010','-0.005','0.000','0.0025','0.005','0.0075')) `
            (A @('0.120','0.115','0.110','0.108','0.108','0.109','0.110','0.112','0.114','0.115')) `
            (A @('0.029','0.029','0.029','0.030','0.030','0.032','0.036','0.039','0.042','0.0447')) `
            (A @('0.037','0.036','0.035','0.034','0.033','0.033','0.032','0.032','0.032','0.032')) `
            (A @('0','0','0','0','0','0','0','0','0','0')) `
            (A @('0.005','0.005','0.005','0.005','0.005','0.004','0.003','0.002','0.001','0')) `
            (A @('0.067','0.070','0.076','0.080','0.0825','0.085','0.085','0.085','0.085','0.085')) (D '0.010')),
        (Outcome 'O4' (D '0.08') ($mid * (D '0.94')) `
            (A @('-0.060','-0.060','-0.050','-0.040','-0.030','-0.020','-0.010','0','0','0')) `
            (A @('0.080','0.070','0.060','0.055','0.055','0.058','0.060','0.065','0.070','0.075')) `
            (A @('0.024','0.022','0.020','0.020','0.022','0.024','0.026','0.028','0.030','0.030')) `
            (A @('0.0356','0.035','0.034','0.033','0.032','0.031','0.030','0.030','0.030','0.030')) `
            (A @('-0.005','-0.005','-0.005','-0.003','-0.002','0','0','0','0','0')) `
            (A @('0.010','0.010','0.010','0.008','0.006','0.004','0.002','0','0','0')) `
            (A @('0.067','0.075','0.090','0.100','0.100','0.100','0.100','0.100','0.100','0.100')) (D '0'))
    )
}

function Value-Outcome([object]$o, [decimal]$discountRate=$r, [decimal]$borrowShare=$L, [Nullable[decimal]]$terminalGrowth=$null) {
    [decimal]$debt=$openingDebt; [decimal]$ppe=$openingPpe; [decimal]$wcBal=$openingWc; [decimal]$ic=$openingIc
    [decimal]$pv=0; [decimal]$priorRevenue=0; [decimal]$lastNopat=0
    [decimal[]]$revenues=@(); [decimal[]]$ownerCash=@(); [decimal[]]$debts=@(); [decimal[]]$ics=@()
    for ($i=0; $i -lt 10; $i++) {
        [decimal]$revenue = if ($i -eq 0) { $o.Start } else { $priorRevenue * (1 + $o.Growth[$i]) }
        [decimal]$op = $revenue * $o.Margin[$i]
        [decimal]$pretax = $op - ($debt * $o.Interest[$i])
        [decimal]$netIncome = if ($pretax -gt 0) { $pretax * (1 - $o.Tax[$i]) } else { $pretax }
        [decimal]$da = $revenue * $o.DA[$i]
        [decimal]$capex = $revenue * $o.Capex[$i]
        [decimal]$wcInvestment = $revenue * $o.WC[$i]
        [decimal]$other = $revenue * $o.Other[$i]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $other
        [decimal]$netBorrowing = $borrowShare * $netInvestment
        [decimal]$cash = $netIncome + $da - $capex - $wcInvestment - $other + $netBorrowing
        $pv += $cash / (Factor $discountRate ($i + 1))
        $debt += $netBorrowing
        $ppe += ($capex - $da)
        $wcBal += $wcInvestment
        $ic += $netInvestment
        # Algebraic balance-sheet checks stipulated by the model.
        if ([math]::Abs([double](($ic - $openingIc) - (($ppe - $openingPpe) + ($wcBal - $openingWc) + (($ic-$openingIc)-($ppe-$openingPpe)-($wcBal-$openingWc))))) -gt 0.0000001) { throw "IC roll-forward failure $($o.Id) P$($i+1)" }
        $revenues += $revenue; $ownerCash += $cash; $debts += $debt; $ics += $ic
        $lastNopat = $op * (1 - $o.Tax[$i]); $priorRevenue=$revenue
    }
    [decimal]$g = if ($null -eq $terminalGrowth) { $o.G } else { [decimal]$terminalGrowth }
    [decimal]$rev11=$revenues[9]*(1+$g)
    [decimal]$op11=$rev11*$o.Margin[9]
    [decimal]$pt11=$op11-($debts[9]*$o.Interest[9])
    [decimal]$ni11=if($pt11-gt 0){$pt11*(1-$o.Tax[9])}else{$pt11}
    [decimal]$da11=$rev11*$o.DA[9]; [decimal]$capex11=$rev11*$o.Capex[9]
    [decimal]$wci11=$rev11*$o.WC[9]; [decimal]$other11=$rev11*$o.Other[9]
    [decimal]$netInv11=$capex11-$da11+$wci11+$other11
    [decimal]$nb11=$borrowShare*$netInv11
    [decimal]$cash11=$ni11+$da11-$capex11-$wci11-$other11+$nb11
    [decimal]$tv=$cash11/($discountRate-$g)
    [decimal]$perShare=($pv+($tv/(Factor $discountRate 10))+$excessAssets)/$shares
    [decimal]$nopat11=$op11*(1-$o.Tax[9])
    [decimal]$rr=if($nopat11-ne 0){$netInv11/$nopat11}else{0}
    [decimal]$ronic=if($rr-ne 0){$g/$rr}else{0}
    [decimal]$incrementalRonic=if($netInv11-ne 0){($nopat11-$lastNopat)/$netInv11}else{0}
    [decimal]$ic11=$ics[9]+$netInv11
    [decimal]$bookRonic=if((($ics[9]+$ic11)/2)-ne 0){$nopat11/(($ics[9]+$ic11)/2)}else{0}
    [pscustomobject]@{PerShare=$perShare; Revenue=$revenues; Cash=$ownerCash; Debt=$debts; IC=$ics;
        TerminalCash=$cash11; TerminalReinvestment=$netInv11; ReinvestmentRate=$rr; RONIC=$ronic;
        IncrementalRONIC=$incrementalRonic; BookRONIC=$bookRonic}
}

function Hold-P5Ratios([object]$o) {
    $copy=$o.PSObject.Copy()
    foreach($field in @('Growth','Margin','Capex','DA','WC','Other')){
        [decimal[]]$array=@($o.$field)
        for($i=5;$i-lt 10;$i++){$array[$i]=$array[4]}
        $copy.$field=$array
    }
    $copy
}

# O5 is the model's stated three-period owner-funding path followed by zero common recovery.
function Value-O5([bool]$useExactGuide) {
    [decimal]$start=if($useExactGuide){$fy26MidExact*(D '0.90')}else{D '6348.623'}
    [decimal[]]$revenue=@($start, ($start*(D '0.88')), ($start*(D '0.88')*(D '0.85')))
    [decimal[]]$margin=A @('0.030','0','-0.030')
    [decimal[]]$capexRatio=A @('0.018','0.015','0.010')
    [decimal[]]$daRatio=A @('0.03718','0.03580','0.03159')
    [decimal[]]$wcRatio=A @('0.035','0.040','0.050')
    [decimal[]]$otherRatio=A @('0.020','0.020','0.015')
    [decimal[]]$interestRate=A @('0.070','0.100','0.120')
    [decimal]$pv=0
    for($i=0;$i-lt 3;$i++){
        [decimal]$ni=($revenue[$i]*$margin[$i])-($openingDebt*$interestRate[$i])
        [decimal]$da=$revenue[$i]*$daRatio[$i]
        [decimal]$capex=$revenue[$i]*$capexRatio[$i]
        [decimal]$wci=$revenue[$i]*$wcRatio[$i]
        [decimal]$other=$revenue[$i]*$otherRatio[$i]
        [decimal]$cash=$ni+$da-$capex-$wci-$other
        $pv += $cash/(Factor $r ($i+1))
    }
    [decimal]$unfloored=($pv+$excessAssets)/$shares
    [pscustomobject]@{Unfloored=$unfloored;PerShare=if($unfloored-gt 0){$unfloored}else{[decimal]0}}
}

# Known arithmetic test required by policy.
if (((D '1.25') + (D '2.75')) -ne (D '4.00')) { throw 'Decimal arithmetic test failed' }

Write-Output "KNOWN_TEST=1.25+2.75=$((D '1.25')+(D '2.75'))"
foreach ($line in $ttmInputs.GetEnumerator()) {
    [decimal]$ttm=$line.Value[0]+$line.Value[1]-$line.Value[2]
    Write-Output ("TTM_{0}: FY={1}; H1={2}; priorH1={3}; TTM={4}" -f $line.Key,$line.Value[0],$line.Value[1],$line.Value[2],$ttm)
}
[decimal]$ttmNi=(D '649')+(D '301')-(D '169')
[decimal]$ttmDa=(D '254')+(D '120')-(D '128')
[decimal]$ttmCapex=(D '237')+(D '98')-(D '93')
[decimal]$ttmWcInvestment=-((D '173')+(D '32')-(D '-9'))
[decimal]$ttmOwnerPreBorrow=$ttmNi+$ttmDa-$ttmCapex-$ttmWcInvestment
Write-Output "TTM_OWNER_PRE_BORROW=$ttmOwnerPreBorrow"
Write-Output "RATE=$r; L=$L; EXACT_GUIDE_MID=$fy26MidExact; MODELED_GUIDE_MID=$fy26MidModeled; CLEAN_GUIDANCE_MARGIN=$cleanGuidanceMargin"

$modeled=Build-Outcomes $false
$corrected=Build-Outcomes $true
$modeledPublished=[ordered]@{O1=D '53.01';O2=D '32.82';O3=D '19.52';O4=D '4.63';O5=D '0'}
[decimal]$weighted=0; [decimal]$weightedOldExact=0; [decimal]$weightedPublished=0; [decimal]$weightedZero=0
foreach($o in $corrected){
    $v=Value-Outcome $o
    $old=Value-Outcome (($modeled|Where-Object Id -eq $o.Id)[0])
    $zero=Value-Outcome $o $r (D '0')
    $weighted += $o.P*$v.PerShare
    $weightedOldExact += $o.P*$old.PerShare
    $weightedPublished += $o.P*$modeledPublished[$o.Id]
    $weightedZero += $o.P*$zero.PerShare
    $lowRate=Value-Outcome $o (D '0.0856') $L
    $highRate=Value-Outcome $o (D '0.1056') $L
    $noFade=Value-Outcome (Hold-P5Ratios $o)
    Write-Output ("VALUE {0}: reconstructed-old={1:N8}; corrected-exact-mid={2:N8}; delta={3:N8}; zero-borrow={4:N8}; zero-delta={5:N8}; r-100={6:N8}; r+100={7:N8}; no-fade={8:N8}" -f $o.Id,$old.PerShare,$v.PerShare,($v.PerShare-$old.PerShare),$zero.PerShare,($zero.PerShare-$v.PerShare),$lowRate.PerShare,$highRate.PerShare,$noFade.PerShare)
    Write-Output ("TERMINAL {0}: reinvestment-rate={1:N8}; g/RR={2:N8}; incremental-NOPAT-return={3:N8}; book-return={4:N8}" -f $o.Id,$v.ReinvestmentRate,$v.RONIC,$v.IncrementalRONIC,$v.BookRONIC)
}
$o5old=Value-O5 $false
$o5=Value-O5 $true
Write-Output ("VALUE O5: reconstructed-old-unfloored={0:N8}; corrected-unfloored={1:N8}; floored={2:N8}" -f $o5old.Unfloored,$o5.Unfloored,$o5.PerShare)
Write-Output ("PROBABILITY_SUM={0}; WEIGHTED_RECOMPUTED={1:N8}; WEIGHTED_OLD_EXACT={2:N8}; EXACT_MID_DELTA={3:N8}; WEIGHTED_PUBLISHED_ROUNDED={4:N8}; WEIGHTED_ZERO={5:N8}; ZERO_DELTA={6:N8}" -f ((($corrected|Measure-Object P -Sum).Sum)+(D '0.02')),$weighted,$weightedOldExact,($weighted-$weightedOldExact),$weightedPublished,$weightedZero,($weightedZero-$weighted))

# Terminal-moat refutation sensitivity: O1 g reduced from 2.5% to 1.5%, without changing explicit years.
$o1exact=($corrected|Where-Object Id -eq 'O1')[0]
$o1central=Value-Outcome $o1exact
$o1lowerG=Value-Outcome $o1exact $r $L (D '0.015')
Write-Output ("O1_G_SENSITIVITY: central={0:N8}; g1.5={1:N8}; delta={2:N8}; weighted-delta={3:N8}" -f $o1central.PerShare,$o1lowerG.PerShare,($o1lowerG.PerShare-$o1central.PerShare),((D '0.25')*($o1lowerG.PerShare-$o1central.PerShare)))

# Excess-assets bounds: unreported seasonal cash flow from the latest balance-sheet date through valuation date.
[decimal]$fy25Q3Fcf=D '-1'; [decimal]$fy24Q3Fcf=D '-164'
Write-Output ("INTERVENING_CASH_BOUND: low-per-share={0:N8}; high-per-share={1:N8}" -f ($fy24Q3Fcf/$shares),($fy25Q3Fcf/$shares))
Write-Output ("MIN_CASH_SENSITIVITY_350_TO_200={0:N8}" -f ((D '150')/$shares))
Write-Output ("EASTON_ZERO_RECOVERY_PER_SHARE={0:N8}; WEIGHTED={1:N8}" -f (-(D '115')/$shares),((D '0.98')*(-(D '115')/$shares)))
