$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Reddit, Inc. (RDDT) refute-stage independent recomputation.
# USD millions except per-share amounts. Percentages are decimals.
# This script does not dot-source or consume the model-stage output.

[decimal]$Treasury10Y = 0.0498
[decimal]$Erp = 0.0441
[decimal]$R = $Treasury10Y + $Erp
[decimal]$Shares = 206.270303
[decimal]$ExcessAssets = 2533.432
[decimal]$OpeningNwc = 470.801
[decimal]$OpeningLongAssets = 77.475
[decimal]$BaseRevenue = 3088.880
[decimal]$BaseAd = 2923.014
[decimal]$Q1 = 663.411
[decimal]$Q2 = 804.905
[decimal]$Q3 = 894.957
[decimal]$Q4Guide = 1015.000
[decimal]$Elapsed = [decimal]41 / [decimal]92
[decimal]$OpeningRevenueAtValuation = $BaseRevenue + $Elapsed * ($Q4Guide - [decimal]725.607)
[decimal]$ModelOpeningNwc = $OpeningRevenueAtValuation * ($OpeningNwc / $BaseRevenue)
[decimal]$ModelOpeningLong = $OpeningLongAssets + $Elapsed * ([decimal]1.229 - [decimal]4.260)

# Estimated owner cash earned between the 9/30/26 balance-sheet date and the
# 11/10/26 valuation date. Q3 working-capital investment is the negative sum of
# the five filed cash-flow effects. The Q3 owner-cash margin is applied to the
# Q4 revenue-guidance midpoint and 41/92 elapsed fraction. Financing cash flows
# after 9/30 are not disclosed, so this is an estimate, not a sourced cash balance.
[decimal]$Q3WcInvestment = -1 * (([decimal]-80.007)+[decimal]10.186+([decimal]-0.998)+[decimal]18.927+([decimal]-2.046))
[decimal]$Q3OwnerCash = [decimal]283.264 + [decimal]4.260 - [decimal]1.229 - $Q3WcInvestment
[decimal]$StubOwnerCash = $Q4Guide * ($Q3OwnerCash/[decimal]894.957) * $Elapsed

function D([string]$Csv) {
    @($Csv.Split(',') | ForEach-Object { [decimal]::Parse($_.Trim(), [Globalization.CultureInfo]::InvariantCulture) })
}
function P([string]$Csv) {
    @(D $Csv | ForEach-Object { $_ / [decimal]100 })
}
function Sum-D([decimal[]]$Values) {
    [decimal]$s = 0
    foreach ($v in $Values) { $s += $v }
    $s
}
function PV-Factor([int]$Period, [decimal]$Rate = $R) {
    [decimal]$f = 1
    for ($i=1; $i -le $Period; $i++) { $f *= (1 + $Rate) }
    $f
}
function N([decimal]$Value, [int]$Digits=3) {
    $Value.ToString("N$Digits", [Globalization.CultureInfo]::InvariantCulture)
}
function Min-D([decimal]$A, [decimal]$B) { if($A -lt $B){$A}else{$B} }
function Max-D([decimal]$A, [decimal]$B) { if($A -gt $B){$A}else{$B} }
function Abs-D([decimal]$A) { if($A -lt 0){-$A}else{$A} }

# Re-derive the TTM baseline directly from the filed FY and YTD inputs.
$BaselineInputs = [ordered]@{
    Revenue = D '2202.506,2363.273,1476.899'
    NetIncome = D '529.721,740.093,278.118'
    DA = D '15.948,12.728,11.797'
    Capex = D '6.706,3.453,3.542'
    WorkingCapitalInvestment = D '176.805,110.111,106.682'
    Sbc = D '343.180,300.594,258.002'
    OperatingIncome = D '441.984,676.214,210.156'
}
$Ttm = [ordered]@{}
foreach ($k in $BaselineInputs.Keys) {
    $a = $BaselineInputs[$k]
    $Ttm[$k] = $a[0] + $a[1] - $a[2]
}
[decimal]$TtmOwnerCash = $Ttm.NetIncome + $Ttm.DA - $Ttm.Capex - $Ttm.WorkingCapitalInvestment

$Specs = [ordered]@{
    O1 = @{
        Name='Data Tollgate'; Probability=[decimal]0.08; G=[decimal]0.035; Terminal=$true
        Q=P '40,35,30,28'; P1Data=[decimal]250; P1Consumer=[decimal]70; P1Volume=[decimal]0.18
        Volume=P '15,14,12,10,8,6,4,3,2'; Price=P '8,7,6,5,4,3,2,1.5,1.5'
        DataGrowth=P '80,75,60,40,25,18,12,8,6'; ConsumerGrowth=P '15,15,12,10,8,6,5,4,3'
        Op=P '30,33,36,39,42,44,45,46,46.5,47'; Tax=P '21,23,24,25,25,25,25,25,25,25'
        DA=P '0.50,0.46,0.43,0.40,0.38,0.36,0.35,0.35,0.35,0.35'; Capex=P '0.22,0.25,0.28,0.30,0.32,0.34,0.36,0.38,0.40,0.42'; Nwc=P '14.8,14.4,14.0,13.6,13.2,12.9,12.6,12.4,12.2,12.0'
        TermDA=[decimal]0.0035; TermCapex=[decimal]0.0055
    }
    O2 = @{
        Name='Direct Habit'; Probability=[decimal]0.28; G=[decimal]0.030; Terminal=$true
        Q=P '35,30,26,24'; P1Data=[decimal]80; P1Consumer=[decimal]80; P1Volume=[decimal]0.16
        Volume=P '12,11,9,7,6,5,4,3,2'; Price=P '8,7,6,5,4,3,2,1.5,1.5'
        DataGrowth=P '0,-10,-5,0,0,0,0,0,0'; ConsumerGrowth=P '25,20,15,12,10,8,6,5,4'
        Op=P '29,31,33,35,37,39,40,41,41.5,42'; Tax=P '21,23,24,25,25,25,25,25,25,25'
        DA=P '0.50,0.46,0.43,0.40,0.38,0.36,0.35,0.35,0.35,0.35'; Capex=P '0.22,0.24,0.26,0.28,0.30,0.32,0.34,0.35,0.37,0.38'; Nwc=P '14.8,14.5,14.2,13.9,13.6,13.3,13.0,12.8,12.6,12.5'
        TermDA=[decimal]0.0035; TermCapex=[decimal]0.0050
    }
    O3 = @{
        Name='Profitable Core'; Probability=[decimal]0.42; G=[decimal]0.025; Terminal=$true
        Q=P '28,23,20,18'; P1Data=[decimal]100; P1Consumer=[decimal]70; P1Volume=[decimal]0.10
        Volume=P '5,4,3,2,2,1,1,0,0'; Price=P '7,6,5,4,4,3,3,2.5,2.5'
        DataGrowth=P '0,-5,0,0,0,0,0,0,0'; ConsumerGrowth=P '10,8,6,5,4,3,3,2,2'
        Op=P '28,29,30,31,32,32,32.5,33,33,33'; Tax=P '21,23,24,25,25,25,25,25,25,25'
        DA=P '0.50,0.46,0.43,0.40,0.38,0.36,0.35,0.35,0.35,0.35'; Capex=P '0.22,0.24,0.26,0.28,0.29,0.30,0.31,0.32,0.34,0.35'; Nwc=P '14.8,14.6,14.4,14.2,14.0,13.8,13.6,13.4,13.2,13.0'
        TermDA=[decimal]0.0035; TermCapex=[decimal]0.0045
    }
    O4 = @{
        Name='Distribution Trap'; Probability=[decimal]0.15; G=[decimal]0.010; Terminal=$true
        Q=P '8,6,5,4'; P1Data=[decimal]80; P1Consumer=[decimal]60; P1Volume=[decimal]-0.03
        Volume=P '-3,-2,-1,-1,0,0,0,0,0'; Price=P '7,6,5,4,3,2,1.5,1,1'
        DataGrowth=P '-10,-10,-5,0,0,0,0,0,0'; ConsumerGrowth=P '2,2,1,1,1,1,1,1,1'
        Op=P '24,22,20,18,17,16,16,16,16,16'; Tax=P '21,23,24,25,25,25,25,25,25,25'
        DA=P '0.45,0.42,0.38,0.34,0.30,0.28,0.26,0.25,0.25,0.25'; Capex=P '0.18,0.18,0.19,0.20,0.21,0.22,0.23,0.24,0.25,0.25'; Nwc=P '15.2,15.3,15.4,15.5,15.6,15.7,15.8,15.9,16.0,16.0'
        TermDA=[decimal]0.0025; TermCapex=[decimal]0.0030
    }
    O5 = @{
        Name='Platform Erosion'; Probability=[decimal]0.06; G=[decimal]0; Terminal=$true
        Q=P '-10,-10,-10,-10'; P1Data=[decimal]50; P1Consumer=[decimal]50; P1Volume=[decimal]-0.15
        Volume=P '-12,-10,-8,-6,-4,-3,-2,-1,0'; Price=P '3,2,1,0,0,0,0,0,0'
        DataGrowth=P '-20,-20,-15,-10,-10,-5,0,0,0'; ConsumerGrowth=P '-10,-10,-8,-5,-5,-3,0,0,0'
        Op=P '15,5,-3,-8,-5,-2,0,2,4,5'; Tax=P '21,21,0,0,0,0,0,21,23,25'
        DA=P '0.40,0.35,0.30,0.25,0.20,0.18,0.16,0.15,0.15,0.15'; Capex=P '0.15,0.15,0.15,0.12,0.10,0.10,0.10,0.12,0.14,0.15'; Nwc=P '16,17,18,18,18,18,18,18,18,18'
        TermDA=[decimal]0.0015; TermCapex=[decimal]0.0015
    }
    O6 = @{
        Name='Corporate Failure'; Probability=[decimal]0.01; G=[decimal]0; Terminal=$false
        Q=P '-25,-35,-45,-55'; P1Data=[decimal]20; P1Consumer=[decimal]20; P1Volume=[decimal]-0.30
        FailureRevenue=D '2279.1875239130434782608695652,1400,700,200,0,0,0,0,0,0'
        Op=P '-25,-75,-180,-600,0,0,0,0,0,0'; Tax=P '0,0,0,0,0,0,0,0,0,0'
        DA=P '0.40,0.30,0.20,0.10,0,0,0,0,0,0'; Capex=P '0.10,0.05,0,0,0,0,0,0,0,0'; Nwc=P '18,22,25,30,0,0,0,0,0,0'
        TermDA=[decimal]0; TermCapex=[decimal]0
    }
}

function Get-P1([hashtable]$S) {
    [decimal]$stubNow = ([decimal]51/[decimal]92) * $Q4Guide
    [decimal]$nextQ1 = $Q1 * (1 + $S.Q[0])
    [decimal]$nextQ2 = $Q2 * (1 + $S.Q[1])
    [decimal]$nextQ3 = $Q3 * (1 + $S.Q[2])
    [decimal]$stubNext = ([decimal]41/[decimal]92) * $Q4Guide * (1 + $S.Q[3])
    [pscustomobject]@{ Parts=@($stubNow,$nextQ1,$nextQ2,$nextQ3,$stubNext); Total=$stubNow+$nextQ1+$nextQ2+$nextQ3+$stubNext }
}

function Get-AuditModel([string]$Id, [hashtable]$S, [bool]$CorrectTax, [bool]$CorrectCapexFade) {
    [decimal[]]$Revenue=@(); [decimal[]]$Ad=@(); [decimal[]]$Data=@(); [decimal[]]$Consumer=@()
    $p1 = Get-P1 $S
    [decimal]$p1Revenue = $(if ($Id -eq 'O6') { $S.FailureRevenue[0] } else { $p1.Total })
    $Revenue += $p1Revenue; $Data += $S.P1Data; $Consumer += $S.P1Consumer; $Ad += $p1Revenue-$S.P1Data-$S.P1Consumer
    for ($i=1; $i -lt 10; $i++) {
        if ($Id -eq 'O6') {
            [decimal]$v=$S.FailureRevenue[$i]; $Revenue+=$v; $Data+=$(if($v -gt 0){$v*[decimal]0.02}else{0}); $Consumer+=$(if($v -gt 0){$v*[decimal]0.02}else{0}); $Ad+=$(if($v -gt 0){$v*[decimal]0.96}else{0})
        } else {
            [decimal]$a=$Ad[$i-1]*(1+$S.Volume[$i-1])*(1+$S.Price[$i-1])
            [decimal]$d=$Data[$i-1]*(1+$S.DataGrowth[$i-1])
            [decimal]$c=$Consumer[$i-1]*(1+$S.ConsumerGrowth[$i-1])
            $Ad+=$a; $Data+=$d; $Consumer+=$c; $Revenue+=($a+$d+$c)
        }
    }

    # Conservative tax-attribute estimate: start with the filed $1.7bn 12/31/25 federal NOL,
    # subtract all 9M26 pretax income and the 41/92 valuation-date stub of the Q4 adjusted-
    # EBITDA guidance midpoint. This ignores tax-deductible SBC and the $199m R&D credits.
    [decimal]$Nol = [decimal]1700 - [decimal]751.612 - (([decimal]41/[decimal]92)*[decimal]495)
    [decimal[]]$OpIncome=@(); [decimal[]]$Tax=@(); [decimal[]]$TaxShield=@(); [decimal[]]$NI=@(); [decimal[]]$DA=@(); [decimal[]]$Capex=@(); [decimal[]]$Nwc=@(); [decimal[]]$WcInv=@(); [decimal[]]$OwnerCash=@(); [decimal[]]$Long=@(); [decimal[]]$IC=@()
    [decimal]$priorNwc=$ModelOpeningNwc; [decimal]$priorLong=$ModelOpeningLong
    for($i=0;$i -lt 10;$i++) {
        [decimal]$op=$Revenue[$i]*$S.Op[$i]; $OpIncome+=$op
        [decimal]$baseTax=$(if($op -gt 0){$op*$S.Tax[$i]}else{0})
        [decimal]$shield=0
        if($CorrectTax -and $op -gt 0 -and $Nol -gt 0) {
            [decimal]$deduction=Min-D $Nol ([decimal]0.8*$op)
            $shield=[decimal]0.21*$deduction
            $Nol-=$deduction
        }
        $TaxShield+=$shield; $Tax+=(Max-D 0 ($baseTax-$shield)); $NI+=($op-$Tax[$i])
        $DA+=($Revenue[$i]*$S.DA[$i])
        [decimal]$capRate=$S.Capex[$i]
        if($CorrectCapexFade -and $S.Terminal -and $i -eq 9){$capRate=$S.TermCapex}
        $Capex+=($Revenue[$i]*$capRate)
        if($Id -eq 'O6' -and $i -ge 4){$Nwc+=$priorNwc}else{$Nwc+=($Revenue[$i]*$S.Nwc[$i])}
        $WcInv+=($Nwc[$i]-$priorNwc)
        $OwnerCash+=($NI[$i]+$DA[$i]-$Capex[$i]-$WcInv[$i])
        if($Id -eq 'O6' -and $i -ge 4){$Long+=$priorLong}else{$Long+=($priorLong+$Capex[$i]-$DA[$i])}
        $IC+=($Nwc[$i]+$Long[$i])
        $priorNwc=$Nwc[$i]; $priorLong=$Long[$i]
    }
    [decimal]$rollError=0; [decimal]$startIC=$ModelOpeningNwc+$ModelOpeningLong
    for($i=0;$i -lt 10;$i++){
        [decimal]$expected=$startIC+$Capex[$i]-$DA[$i]+$WcInv[$i]
        [decimal]$err=Abs-D ($IC[$i]-$expected); if($err -gt $rollError){$rollError=$err}; $startIC=$IC[$i]
    }
    [decimal]$pv=0
    for($i=0;$i -lt 10;$i++){$pv+=$OwnerCash[$i]/(PV-Factor ($i+1))}
    [decimal]$termRevenue=0; [decimal]$termNopat=0; [decimal]$termNetInvestment=0; [decimal]$termReinvestmentRate=0; [decimal]$termImpliedReturn=0; [decimal]$termBsReturn=0
    [decimal]$termCash=0; [decimal]$tv=0; [decimal]$pvTv=0; [decimal]$termShieldPv=0
    if($S.Terminal){
        [decimal]$tr=$Revenue[9]*(1+$S.G); $termRevenue=$tr; [decimal]$top=$tr*$S.Op[9]
        [decimal]$ttax=$(if($top -gt 0){$top*$S.Tax[9]}else{0})
        [decimal]$tda=$tr*$S.TermDA; [decimal]$tcap=$tr*$S.TermCapex; [decimal]$tnwc=$tr*$S.Nwc[9]; [decimal]$twc=$tnwc-$Nwc[9]
        $termNopat=$top-$ttax; $termNetInvestment=$tcap-$tda+$twc; $termCash=$termNopat-$termNetInvestment
        if($termNopat -ne 0){$termReinvestmentRate=$termNetInvestment/$termNopat}
        if($termReinvestmentRate -ne 0){$termImpliedReturn=$S.G/$termReinvestmentRate}
        if($termNetInvestment -ne 0){$termBsReturn=($termNopat-$NI[9])/$termNetInvestment}
        $tv=$termCash/($R-$S.G); $pvTv=$tv/(PV-Factor 10)
        # A residual NOL is finite, so add its P11 shield separately rather than capitalizing it.
        if($CorrectTax -and $Nol -gt 0 -and $top -gt 0){
            [decimal]$td=Min-D $Nol ([decimal]0.8*$top); $termShieldPv=([decimal]0.21*$td)/(PV-Factor 11)
        }
    }
    [decimal]$unfloored=$pv+$pvTv+$termShieldPv+$ExcessAssets; [decimal]$equity=Max-D 0 $unfloored; [decimal]$perShare=$equity/$Shares
    [pscustomobject]@{Id=$Id;Name=$S.Name;Probability=$S.Probability;Revenue=$Revenue;P1Parts=$p1.Parts;OpIncome=$OpIncome;Tax=$Tax;TaxShield=$TaxShield;NI=$NI;DA=$DA;Capex=$Capex;Nwc=$Nwc;WcInv=$WcInv;OwnerCash=$OwnerCash;Long=$Long;IC=$IC;RollError=$rollError;TermRevenue=$termRevenue;TermNopat=$termNopat;TermNetInvestment=$termNetInvestment;TermReinvestmentRate=$termReinvestmentRate;TermImpliedReturn=$termImpliedReturn;TermBsReturn=$termBsReturn;PVFlows=$pv;TV=$tv;PVTV=$pvTv;FiniteTerminalShieldPV=$termShieldPv;Unfloored=$unfloored;PerShare=$perShare;RemainingNol=$Nol}
}

# Correct pre-fade sensitivity: hold every P5 ratio, including D&A and capex, through
# P10 and into the terminal year. The original sensitivity instead switched terminal
# D&A/capex to normalized terminal ratios.
function Get-PreFade([object]$Base, [hashtable]$S) {
    if(-not $S.Terminal){return [decimal]0}
    [decimal[]]$cash=@($Base.OwnerCash[0..4]); [decimal]$rev=$Base.Revenue[4]; [decimal]$nwc=$Base.Nwc[4]
    [decimal]$growth=$Base.Revenue[4]/$Base.Revenue[3]-1
    for($i=5;$i -lt 10;$i++){
        $rev*=1+$growth; [decimal]$op=$rev*$S.Op[4]; [decimal]$tax=$(if($op -gt 0){$op*$S.Tax[4]}else{0}); [decimal]$da=$rev*$S.DA[4]; [decimal]$cap=$rev*$S.Capex[4]; [decimal]$newNwc=$rev*$S.Nwc[4]
        $cash+=($op-$tax+$da-$cap-($newNwc-$nwc)); $nwc=$newNwc
    }
    [decimal]$tr=$rev*(1+$S.G); [decimal]$top=$tr*$S.Op[4]; [decimal]$ttax=$(if($top -gt 0){$top*$S.Tax[4]}else{0}); [decimal]$tda=$tr*$S.DA[4]; [decimal]$tcap=$tr*$S.Capex[4]; [decimal]$tnwc=$tr*$S.Nwc[4]
    [decimal]$tc=$top-$ttax+$tda-$tcap-($tnwc-$nwc); [decimal]$pv=0
    for($i=0;$i -lt 10;$i++){$pv+=$cash[$i]/(PV-Factor ($i+1))}
    (($pv+($tc/($R-$S.G))/(PV-Factor 10)+$ExcessAssets)/$Shares)
}

$Original=[ordered]@{}; $TaxOnly=[ordered]@{}; $CapexOnly=[ordered]@{}; $Corrected=[ordered]@{}
foreach($id in $Specs.Keys){
    $Original[$id]=Get-AuditModel $id $Specs[$id] $false $false
    $TaxOnly[$id]=Get-AuditModel $id $Specs[$id] $true $false
    $CapexOnly[$id]=Get-AuditModel $id $Specs[$id] $false $true
    $Corrected[$id]=Get-AuditModel $id $Specs[$id] $true $true
}

[decimal]$prob=0; [decimal]$weightedOriginal=0; [decimal]$weightedStub=0; [decimal]$weightedTax=0; [decimal]$weightedCapex=0; [decimal]$weightedCorrected=0
foreach($id in $Specs.Keys){
    $prob+=$Specs[$id].Probability
    $weightedOriginal+=$Specs[$id].Probability*$Original[$id].PerShare
    [decimal]$stubEquity=Max-D 0 ($Original[$id].Unfloored+$StubOwnerCash)
    $weightedStub+=$Specs[$id].Probability*($stubEquity/$Shares)
    $weightedTax+=$Specs[$id].Probability*$TaxOnly[$id].PerShare
    $weightedCapex+=$Specs[$id].Probability*$CapexOnly[$id].PerShare
    [decimal]$finalEquity=Max-D 0 ($Corrected[$id].Unfloored+$StubOwnerCash)
    $weightedCorrected+=$Specs[$id].Probability*($finalEquity/$Shares)
}

Write-Output ('KNOWN CHECK: 100 / 1.10 = {0}' -f ([decimal]100/[decimal]1.10))
Write-Output ('RATE: {0} + {1} = {2}' -f $Treasury10Y,$Erp,$R)
Write-Output ('TTM: revenue={0}; NI={1}; DA={2}; capex={3}; WC={4}; owner cash={5}' -f (N $Ttm.Revenue),(N $Ttm.NetIncome),(N $Ttm.DA),(N $Ttm.Capex),(N $Ttm.WorkingCapitalInvestment),(N $TtmOwnerCash))
Write-Output ('VALUATION-DATE NOL ESTIMATE: 1700 - 751.612 - (41/92 * 495) = {0}' -f (N ([decimal]1700-[decimal]751.612-(([decimal]41/[decimal]92)*[decimal]495))))
Write-Output ('VALUATION-DATE STUB CASH ESTIMATE: Q3 WC={0}; Q3 owner cash={1}; Q3 margin={2}; stub={3}' -f (N $Q3WcInvestment),(N $Q3OwnerCash),(N ($Q3OwnerCash/[decimal]894.957) 6),(N $StubOwnerCash))
Write-Output ('PROBABILITY SUM: {0}' -f $prob)
Write-Output '|Outcome|Modeled/recomputed|Stub-cash effect|Tax-only effect|Capex-fade effect|Corrected|Total change|PV flows original|PV TV original|Max IC roll error|Tax shield by period|Remaining NOL|'
Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|---:|'
foreach($id in $Specs.Keys){
    $o=$Original[$id];$t=$TaxOnly[$id];$k=$CapexOnly[$id];$c=$Corrected[$id]
    [decimal]$stubPs=(Max-D 0 ($o.Unfloored+$StubOwnerCash))/$Shares
    [decimal]$finalPs=(Max-D 0 ($c.Unfloored+$StubOwnerCash))/$Shares
    Write-Output ('|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|' -f $id,(N $o.PerShare 4),(N ($stubPs-$o.PerShare) 4),(N ($t.PerShare-$o.PerShare) 4),(N ($k.PerShare-$o.PerShare) 4),(N $finalPs 4),(N ($finalPs-$o.PerShare) 4),(N $o.PVFlows),(N $o.PVTV),(N $o.RollError 9),(($c.TaxShield|ForEach-Object{N $_ 3}) -join ','),(N $c.RemainingNol))
}
Write-Output ('WEIGHTED: original={0}; stub-only effect={1}; tax-only effect={2}; capex-only effect={3}; corrected={4}; total change={5}' -f (N $weightedOriginal 6),(N ($weightedStub-$weightedOriginal) 6),(N ($weightedTax-$weightedOriginal) 6),(N ($weightedCapex-$weightedOriginal) 6),(N $weightedCorrected 6),(N ($weightedCorrected-$weightedOriginal) 6))
Write-Output '|Outcome|Corrected pre-fade sensitivity|'
Write-Output '|---|---:|'
foreach($id in $Specs.Keys){Write-Output ('|{0}|{1}|' -f $id,(N (Get-PreFade $Original[$id] $Specs[$id]) 2))}
Write-Output '|Outcome|Terminal revenue|Terminal NOPAT|Net investment|Reinvestment rate|g / reinvestment|Balance-sheet incremental NOPAT return|'
Write-Output '|---|---:|---:|---:|---:|---:|---:|'
foreach($id in $Specs.Keys){$o=$Original[$id];Write-Output ('|{0}|{1}|{2}|{3}|{4}|{5}|{6}|' -f $id,(N $o.TermRevenue),(N $o.TermNopat),(N $o.TermNetInvestment),(N ($o.TermReinvestmentRate*100) 2),(N ($o.TermImpliedReturn*100) 2),(N ($o.TermBsReturn*100) 2))}

# Coverage counterexample for the original partition: no formal event; no network decline;
# no data/direct/distribution affirmative test; revenue grows; owner cash is negative at
# every endpoint. The original O5 cash test fails solely because P10 revenue exceeds P1,
# so the residual assigns an owner-cash-negative future to O3 despite O3's definition.
[decimal[]]$CounterRevenue=D '100,102,104,106,108,110,112,114,116,118'
[decimal[]]$CounterCash=D '-1,-1,-1,-1,-1,-1,-1,-1,-1,-1'
[bool]$CounterO5Original=($CounterCash[7] -le 0 -and $CounterCash[8] -le 0 -and $CounterCash[9] -le 0 -and $CounterRevenue[9] -lt $CounterRevenue[0])
[bool]$CounterO5Corrected=($CounterCash[7] -le 0 -and $CounterCash[8] -le 0 -and $CounterCash[9] -le 0 -and ($CounterRevenue[9] -lt $CounterRevenue[0] -or $CounterCash[9] -le 0))
Write-Output ('PARTITION COUNTEREXAMPLE: original O5={0}; original residual=O3; corrected O5={1}' -f ([int]$CounterO5Original),([int]$CounterO5Corrected))
