# Bloom Energy refute-stage independent audit
# Units: USD millions except per-share values. All calculation inputs are below.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Constants and latest balance sheet
[decimal]$Treasury10Y = 0.0491
[decimal]$ERP = 0.0441
[decimal]$r = $Treasury10Y + $ERP
[decimal]$g = 0.0300
[decimal]$ReportedDilutedShares = 324.289
[decimal]$IfConvertedNoteShares = 13.922
[decimal]$CorrectedFixedShares = $ReportedDilutedShares - $IfConvertedNoteShares
[decimal]$Cash = 2486.702
[decimal]$MinimumCash = 450.000
[decimal]$ExcessAssets = $Cash - $MinimumCash
[decimal]$OCA0 = 2720.200
[decimal]$OL0 = 2127.405
[decimal]$PPE0 = 539.726
[decimal]$OtherAssets0 = 824.955
[decimal]$Debt0 = 2476.449 + 4.619
[decimal]$Equity0 = 1932.877
[decimal]$NCI0 = 30.233
[decimal]$L = $Debt0 / ($Debt0 + $Equity0)

# FY2026 revenue bridge
[decimal]$FY26Guide = 4500.000
[decimal]$NineMonthTotal = 3052.256
[decimal]$Q3Total = 1235.837
[decimal]$Q4Residual = $FY26Guide - $NineMonthTotal
[decimal]$Q4Fraction = [decimal]37 / [decimal]92
[decimal]$FY27Fraction = [decimal]328 / [decimal]365
$NineMonth = [ordered]@{ Product=[decimal]2662.371; Installation=[decimal]161.764; Service=[decimal]198.459; Electricity=[decimal]29.662 }
$Q3 = [ordered]@{ Product=[decimal]1073.610; Installation=[decimal]84.855; Service=[decimal]67.557; Electricity=[decimal]9.815 }

# Tax inputs
[decimal]$Pretax9M26 = 524.255
[decimal]$FederalNOL0 = 2300.000 - (0.80 * $Pretax9M26)
[decimal]$StateNOL0 = 1500.000 - (0.80 * $Pretax9M26)
[decimal]$FederalRate = 0.2100
[decimal]$StateRate = 0.0350
[decimal]$OtherTaxRate = 0.0050
[decimal]$TerminalTaxRate = 0.2500
[decimal]$NCIShare = 0.0080

# TTM baseline inputs, independently recombined as FY2025 + 9M2026 - 9M2025.
$FY25 = [ordered]@{ Revenue=[decimal]2023.994; EBIT=[decimal]72.802; NetIncome=[decimal]-87.140; DA=[decimal]50.566; Capex=[decimal]56.759; SBC=[decimal]145.015; CFO=[decimal]113.949 }
$M926 = [ordered]@{ Revenue=[decimal]3052.256; EBIT=[decimal]479.876; NetIncome=[decimal]521.523; DA=[decimal]40.830; Capex=[decimal]231.310; SBC=[decimal]173.515; CFO=[decimal]272.895 }
$M925 = [ordered]@{ Revenue=[decimal]1246.311; EBIT=[decimal]-14.727; NetIncome=[decimal]-88.566; DA=[decimal]37.382; Capex=[decimal]33.805; SBC=[decimal]100.532; CFO=[decimal]-304.124 }
[decimal]$TTMWCInvestment = -68.314

# Liquidation inputs
[decimal]$RestrictedCash = 21.444
[decimal]$ReceivablesAndContractAssets = 634.743 + 792.833 + 65.813
[decimal]$Inventory = 927.670
[decimal]$TotalAssets = 6571.583
[decimal]$TotalLiabilities = 4608.473
[decimal]$OtherLiquidationAssets = $TotalAssets - $Cash - $RestrictedCash - $ReceivablesAndContractAssets - $Inventory - $PPE0

function Dec([object]$x) { [decimal]$x }
function MinDec([decimal]$a,[decimal]$b) { if($a -lt $b){$a}else{$b} }
function MaxDec([decimal]$a,[decimal]$b) { if($a -gt $b){$a}else{$b} }
function AbsDec([decimal]$a) { if($a -lt 0){-$a}else{$a} }
function Interpolate([decimal]$a,[decimal]$b,[int]$p) { $a + (($b-$a)*([decimal]($p-1)/[decimal]9)) }

# Known decimal check; discount factors below use repeated division, never [math]::Pow.
[decimal]$Known = [decimal]1 / [decimal]1.10
if ((AbsDec ($Known - [decimal]'0.9090909090909090909090909091')) -gt [decimal]'0.00000000000000000001') { throw 'Known-value check failed.' }

function Scenario {
    param($Id,$Name,[decimal]$Probability,$Growth,[decimal[]]$OM,
        [decimal]$PG1,[decimal]$PG10,[decimal]$IG1,[decimal]$IG10,[decimal]$SG1,[decimal]$SG10,[decimal]$EG1,[decimal]$EG10,
        [decimal[]]$Capex,[decimal[]]$DA,[decimal[]]$Other,[decimal[]]$OCA,[decimal[]]$OL,
        [decimal]$Refi,[decimal]$R,[bool]$Moat)
    [pscustomobject]@{Id=$Id;Name=$Name;Probability=$Probability;Growth=$Growth;OM=$OM;PG1=$PG1;PG10=$PG10;IG1=$IG1;IG10=$IG10;SG1=$SG1;SG10=$SG10;EG1=$EG1;EG10=$EG10;Capex=$Capex;DA=$DA;Other=$Other;OCA=$OCA;OL=$OL;Refi=$Refi;R=$R;Moat=$Moat}
}

$Scenarios = @(
    Scenario 'O1' 'Onsite Standard' 0.25 @{Product=@(.40,.30,.25,.20,.16,.13,.10,.08,.06,.045);Installation=@(.25,.22,.20,.17,.14,.11,.09,.07,.05,.04);Service=@(.30,.28,.25,.22,.18,.15,.12,.09,.06,.045);Electricity=@(0,0,.01,.01,.02,.02,.025,.03,.03,.03)} @(.16,.17,.18,.19,.20,.20,.195,.19,.185,.18) .36 .38 -.03 .03 .18 .25 .25 .25 @(.06,.055,.05,.045,.04,.038,.036,.035,.035,.035) @(.014,.016,.018,.02,.022,.024,.026,.028,.03,.032) @(.01,.01,.009,.008,.007,.006,.006,.005,.005,.005) @(.55,.53,.51,.49,.47,.46,.45,.45,.45,.45) @(.38,.37,.36,.35,.34,.33,.32,.31,.30,.30) .055 .16 $true
    Scenario 'O2' 'Competitive Supplier' 0.45 @{Product=@(.20,.15,.12,.10,.08,.07,.06,.05,.04,.035);Installation=@(.15,.12,.10,.08,.07,.06,.05,.045,.04,.035);Service=@(.18,.16,.14,.12,.10,.08,.07,.06,.05,.04);Electricity=@(-.05,-.03,-.02,0,.01,.02,.02,.025,.03,.03)} @(.14,.14,.135,.13,.125,.12,.12,.12,.12,.12) .34 .31 -.04 0 .17 .22 .25 .23 @(.045,.04,.035,.032,.03,.03,.03,.03,.03,.03) @(.014,.016,.018,.02,.022,.024,.025,.026,.027,.028) @(.0075,.007,.006,.005,.004,.003,.003,.003,.003,.003) @(.55,.52,.50,.48,.47,.46,.45,.45,.45,.45) @(.38,.36,.35,.34,.33,.32,.31,.31,.31,.31) .065 $r $false
    Scenario 'O3' 'Gas Retreat' 0.15 @{Product=@(-.20,-.15,-.10,-.05,0,.02,.03,.03,.03,.03);Installation=@(-.20,-.15,-.10,-.05,0,.02,.03,.03,.03,.03);Service=@(.08,.08,.07,.06,.06,.05,.05,.045,.04,.035);Electricity=@(-.10,-.05,0,.01,.02,.02,.02,.025,.03,.03)} @(.06,.03,.02,.03,.04,.05,.055,.06,.06,.06) .28 .26 -.08 -.02 .15 .20 .22 .22 @(.02,.018,.016,.015,.015,.015,.015,.015,.015,.015) @(.014,.016,.018,.019,.019,.018,.017,.016,.015,.015) @(.005,.004,.003,.002,.002,.002,.002,.002,.002,.002) @(.50,.48,.46,.44,.42,.41,.40,.40,.40,.40) @(.34,.33,.32,.30,.28,.27,.26,.26,.26,.26) .08 $r $false
    Scenario 'O4' 'Hydrogen Pivot' 0.05 @{Product=@(.10,.20,.30,.30,.25,.20,.15,.10,.06,.04);Installation=@(.05,.15,.20,.20,.18,.15,.12,.08,.05,.04);Service=@(.15,.15,.18,.20,.18,.15,.12,.09,.06,.045);Electricity=@(-.10,-.05,0,.01,.02,.02,.025,.03,.03,.03)} @(.10,.09,.08,.09,.10,.11,.12,.125,.13,.13) .30 .34 -.06 0 .16 .22 .22 .22 @(.05,.05,.055,.055,.05,.045,.04,.038,.035,.035) @(.014,.016,.018,.02,.022,.024,.026,.028,.03,.032) @(.015,.02,.025,.025,.02,.015,.01,.008,.006,.005) @(.56,.55,.54,.53,.52,.51,.50,.49,.48,.48) @(.38,.38,.37,.36,.35,.34,.33,.32,.32,.32) .07 $r $false
)

function Audit-Value {
    param($S,[decimal]$Rate=$r,[decimal]$BorrowShare=$L,[bool]$Hold=$false,[decimal]$Shares=$ReportedDilutedShares)
    $Seg=[ordered]@{}
    foreach($k in $NineMonth.Keys){
        [decimal]$q4=$Q4Residual*($Q3[$k]/$Q3Total)
        [decimal]$fy26=$NineMonth[$k]+$q4
        [decimal]$fy27=$fy26*(1+[decimal]$S.Growth[$k][0])
        $Seg[$k]=($q4*$Q4Fraction)+($fy27*$FY27Fraction)
    }
    [decimal]$fNOL=$FederalNOL0;[decimal]$sNOL=$StateNOL0;[decimal]$Debt=$Debt0
    [decimal]$Equity=$Equity0;[decimal]$PPE=$PPE0;[decimal]$OtherAssets=$OtherAssets0
    [decimal]$PriorOCA=$OCA0;[decimal]$PriorOL=$OL0;[decimal]$DF=1;[decimal]$PV10=0;[decimal]$MaxBalanceError=0
    [decimal]$P1Revenue=0;[decimal]$P1EBIT=0;[decimal]$P1OCF=0
    for($p=1;$p -le 10;$p++){
        if($p -gt 1){foreach($k in @($Seg.Keys)){$Seg[$k]=[decimal]$Seg[$k]*(1+[decimal]$S.Growth[$k][$p-1])}}
        [decimal]$Revenue=0;foreach($v in $Seg.Values){$Revenue+=[decimal]$v}
        $ix=$p-1;if($Hold -and $p -gt 3){$ix=2}
        [decimal]$EBIT=$Revenue*[decimal]$S.OM[$ix]
        [decimal]$DebtRate=.0125;if($p -eq 4){$DebtRate=.015};if($p -ge 5){$DebtRate=[decimal]$S.Refi}
        [decimal]$Pretax=$EBIT-($Debt*$DebtRate);[decimal]$Tax=0
        if($Pretax -gt 0){[decimal]$fu=MinDec $fNOL $Pretax;[decimal]$su=MinDec $sNOL $Pretax;$fNOL-=$fu;$sNOL-=$su;$Tax=(($Pretax-$fu)*$FederalRate)+(($Pretax-$su)*$StateRate)+($Pretax*$OtherTaxRate)}
        [decimal]$NI=$Pretax-$Tax;if($NI -gt 0){$NI*=(1-$NCIShare)}
        [decimal]$Capex=$Revenue*[decimal]$S.Capex[$ix];[decimal]$DA=$Revenue*[decimal]$S.DA[$ix]
        [decimal]$Other=$Revenue*[decimal]$S.Other[$p-1];[decimal]$OCA=$Revenue*[decimal]$S.OCA[$ix];[decimal]$OL=$Revenue*[decimal]$S.OL[$ix]
        [decimal]$WC=($OCA-$OL)-($PriorOCA-$PriorOL);[decimal]$NetInv=$Capex-$DA+$WC+$Other;[decimal]$Borrow=$BorrowShare*$NetInv
        [decimal]$OCF=$NI+$DA-$Capex-$WC-$Other+$Borrow
        if($p -eq 1){$P1Revenue=$Revenue;$P1EBIT=$EBIT;$P1OCF=$OCF}
        [decimal]$EndDebt=$Debt+$Borrow;[decimal]$EndEquity=$Equity+((1-$BorrowShare)*$NetInv);[decimal]$EndPPE=$PPE+$Capex-$DA;[decimal]$EndOther=$OtherAssets+$Other
        [decimal]$Balance=($Cash+$OCA+$EndPPE+$EndOther)-($OL+$EndDebt+$EndEquity+$NCI0)
        if((AbsDec $Balance)-gt$MaxBalanceError){$MaxBalanceError=AbsDec $Balance}
        $DF=$DF/(1+$Rate);$PV10+=$OCF*$DF
        $Debt=$EndDebt;$Equity=$EndEquity;$PPE=$EndPPE;$OtherAssets=$EndOther;$PriorOCA=$OCA;$PriorOL=$OL
    }
    [decimal]$Revenue10=0;foreach($v in $Seg.Values){$Revenue10+=[decimal]$v}
    [decimal]$Margin10=if($Hold){[decimal]$S.OM[2]}else{[decimal]$S.OM[9]}
    [decimal]$Revenue11=$Revenue10*(1+$g);[decimal]$EBIT11=$Revenue11*$Margin10;[decimal]$NOPAT11=$EBIT11*(1-$TerminalTaxRate)
    [decimal]$Pretax11=$EBIT11-($Debt*[decimal]$S.Refi);[decimal]$NI11=$Pretax11;if($NI11-gt0){$NI11*=(1-$TerminalTaxRate)*(1-$NCIShare)}
    [decimal]$R=if($S.Moat){[decimal]$S.R}else{$Rate};[decimal]$NetInv11=($g/$R)*$NOPAT11;[decimal]$Borrow11=$BorrowShare*$NetInv11
    [decimal]$OCF11=$NI11-$NetInv11+$Borrow11;[decimal]$TV=$OCF11/($Rate-$g);[decimal]$PVTV=$TV*$DF
    [decimal]$EquityValue=$PV10+$PVTV+$ExcessAssets;[decimal]$Floored=MaxDec $EquityValue 0
    [pscustomobject]@{Id=$S.Id;Name=$S.Name;Probability=$S.Probability;P1Revenue=$P1Revenue;P1EBIT=$P1EBIT;P1OCF=$P1OCF;PV10=$PV10;PVTV=$PVTV;Equity=$EquityValue;PerShare=$Floored/$Shares;Unfloored=$EquityValue/$Shares;OCF11=$OCF11;NOPAT11=$NOPAT11;NetInv11=$NetInv11;TV=$TV;BalanceError=$MaxBalanceError}
}

Write-Output ("KNOWN | 1/1.10={0:N10} | PASS" -f $Known)
Write-Output ("CONSTANTS | r={0:P2}; g={1:P2}; L={2:P4}; reported shares={3:N3}; note shares={4:N3}; corrected fixed shares={5:N3}" -f $r,$g,$L,$ReportedDilutedShares,$IfConvertedNoteShares,$CorrectedFixedShares)
Write-Output 'TTM RECOMBINATION'
foreach($k in $FY25.Keys){[decimal]$v=$FY25[$k]+$M926[$k]-$M925[$k];Write-Output ("{0} | {1:N3}" -f $k,$v)}
Write-Output ("Working capital investment | {0:N3}" -f $TTMWCInvestment)

$Base=@();$Corrected=@();$Sens=@();[decimal]$Psum=0;[decimal]$WeightedBefore=0;[decimal]$WeightedAfter=0
foreach($s in $Scenarios){
    $b=Audit-Value $s -Shares $ReportedDilutedShares;$c=Audit-Value $s -Shares $CorrectedFixedShares
    $mn=Audit-Value $s -Rate ($r-.01) -Shares $CorrectedFixedShares
    $pl=Audit-Value $s -Rate ($r+.01) -Shares $CorrectedFixedShares
    $nb=Audit-Value $s -BorrowShare 0 -Shares $CorrectedFixedShares
    $hd=Audit-Value $s -Hold $true -Shares $CorrectedFixedShares
    $Base+=$b;$Corrected+=$c;$Sens+=[pscustomobject]@{Id=$s.Id;Minus=$mn.PerShare;Plus=$pl.PerShare;NoBorrow=$nb.PerShare;Held=$hd.PerShare}
    $Psum+=$s.Probability;$WeightedBefore+=$s.Probability*$b.PerShare;$WeightedAfter+=$s.Probability*$c.PerShare
}
$Psum+=.10
[decimal]$Gross=$Cash+$RestrictedCash+(.70*$ReceivablesAndContractAssets)+(.40*$Inventory)+(.50*$PPE0)+(.20*$OtherLiquidationAssets)
[decimal]$Liq=$Gross-(.10*$Gross)-$TotalLiabilities;[decimal]$LiqFloor=MaxDec $Liq 0

Write-Output 'BASE RECOMPUTATION'
foreach($x in $Base){Write-Output ("{0} | P1 revenue={1:N3}; EBIT={2:N3}; OCF={3:N3} | PV10={4:N3} | PVTV={5:N3} | Equity={6:N3} | share={7:N4} | P11 NOPAT={8:N3}; net investment={9:N3}; OCF={10:N3}; TV={11:N3}; max balance error={12:N10}" -f $x.Id,$x.P1Revenue,$x.P1EBIT,$x.P1OCF,$x.PV10,$x.PVTV,$x.Equity,$x.PerShare,$x.NOPAT11,$x.NetInv11,$x.OCF11,$x.TV,$x.BalanceError)}
Write-Output ("O5 | unfloored equity={0:N3} | unfloored/share={1:N4} | floored/share={2:N4}" -f $Liq,($Liq/$ReportedDilutedShares),($LiqFloor/$ReportedDilutedShares))
Write-Output ("Probability sum={0:N2}" -f $Psum)
Write-Output 'CORRECTED VALUES AND SENSITIVITIES'
for($i=0;$i-lt$Corrected.Count;$i++){$x=$Corrected[$i];$q=$Sens[$i];Write-Output ("{0} | base={1:N4} | r-100={2:N4} | r+100={3:N4} | no borrowing={4:N4} | held={5:N4}" -f $x.Id,$x.PerShare,$q.Minus,$q.Plus,$q.NoBorrow,$q.Held)}
Write-Output ("WEIGHTED | before={0:N4} | after={1:N4} | change={2:+0.0000;-0.0000;0.0000}" -f $WeightedBefore,$WeightedAfter,($WeightedAfter-$WeightedBefore))
