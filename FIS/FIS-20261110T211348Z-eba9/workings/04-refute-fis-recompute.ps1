# FIS refute-stage independent recomputation
# Monetary amounts are USD millions except per-share values.
# The inputs below are transcribed from the model report's stated drivers, not
# imported from, or calculated by, the model-stage script.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }
function DS([string]$x) { @($x.Split(',') | ForEach-Object { D $_ }) }
function F2([decimal]$x) { '{0:N2}' -f $x }
function F4([decimal]$x) { '{0:N4}' -f $x }

# Decimal arithmetic self-test.
$selfTest = (D '7.50') / (D '3.00')
if ($selfTest -ne (D '2.50')) { throw 'Decimal self-test failed.' }

# Independently re-derived TTM: FY2025 + 9M2026 - 9M2025.
$ttm = [ordered]@{
    Revenue       = (D '10677') + (D '10126') - (D '7865')
    NetIncome     = (D '382')   + (D '2954')  - (D '-128')
    DA            = (D '1883')  + (D '1969')  - (D '1415')
    Capex         = (D '1174')  + (D '1086')  - (D '806')
    WorkingCapital= (D '510')   + (D '821')   - (D '330')
    SBC           = (D '181')   + (D '146')   - (D '136')
    OperatingIncome=(D '1741')  + (D '1590')  - (D '1212')
    NetBorrowing  = (D '1080')  + (D '7677')  - (D '1004')
}
$ttmOwnerCash = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.WorkingCapital + $ttm.NetBorrowing

$shares = D '516.470244'
$excessAssets = D '140'
$openingDebt = D '20769'
$openingEquity = D '16228'
$openingIC = $openingDebt + $openingEquity - $excessAssets
$openingWC = D '1904'
$L = $openingDebt / $openingIC
$oldRate = (D '0.0488') + (D '0.0441')
$newRate = (D '0.0498') + (D '0.0441')
$periodEnds = @(1..10 | ForEach-Object { ([datetime]'2026-11-10').AddYears($_) })

$commonDA = DS '0.190,0.185,0.175,0.165,0.150,0.135,0.120,0.105,0.093,0.085'
$commonTax = DS '0.1225,0.130,0.140,0.150,0.160,0.170,0.180,0.180,0.180,0.180'
$commonInterest = DS '0.039,0.043,0.048,0.052,0.052,0.052,0.052,0.052,0.052,0.052'

function Outcome([string]$id,[string]$name,[string]$prob,[string]$bank,[string]$bankG,
    [string]$cm,[string]$cmG,[string]$corp,[string]$corpG,[string]$rec,[string]$recG,
    [string]$margin,[decimal[]]$da,[string]$capex,[string]$wc,[string]$other,
    [decimal[]]$tax,[decimal[]]$interest,[string]$costSyn,[string]$revSyn,
    [string]$g,[string]$termOther,[int]$salePeriod,[string]$saleMultiple,[string]$saleNet,
    [int]$restructure,[int]$cause,[bool]$addCash) {
    [pscustomobject]@{
        Id=$id; Name=$name; Probability=(D $prob)
        Bank=(D $bank); BankG=(DS $bankG); CM=(D $cm); CMG=(DS $cmG)
        Corp=(D $corp); CorpG=(DS $corpG); Rec=(D $rec); RecG=(DS $recG)
        Margin=(DS $margin); DA=$da; Capex=(DS $capex); WC=(DS $wc); Other=(DS $other)
        Tax=$tax; Interest=$interest; CostSyn=(DS $costSyn); RevSyn=(DS $revSyn)
        G=(D $g); TermOther=(D $termOther); SalePeriod=$salePeriod
        SaleMultiple=(D $saleMultiple); SaleNet=(D $saleNet); Restructure=$restructure
        Cause=$cause; AddCash=$addCash
    }
}

$outcomes = @(
    (Outcome 'O1' 'Platform compounding' '0.27' '10000' `
        '0,0.040,0.047,0.048,0.045,0.040,0.037,0.034,0.032,0.030' '3330' `
        '0,0.045,0.050,0.050,0.045,0.040,0.038,0.035,0.032,0.030' '270' `
        '0,-0.150,-0.100,-0.050,0,0,0,0,0,0' '10950' `
        '0,0.042,0.046,0.045,0.043,0.040,0.037,0.034,0.032,0.030' `
        '0.375,0.380,0.385,0.390,0.395,0.400,0.402,0.400,0.398,0.395' $commonDA `
        '0.105,0.105,0.103,0.101,0.098,0.095,0.093,0.091,0.090,0.090' `
        '0.040,0.035,0.030,0.025,0.020,0.015,0.012,0.009,0.007,0.006' `
        '0,50,100,200,200,150,84,50,0,0' $commonTax $commonInterest `
        '40,80,110,125,125,125,125,125,125,125' '10,25,38,45,45,45,45,45,45,45' `
        '0.030' '0.003' 0 '0' '0' 0 0 $true),
    (Outcome 'O2' 'Sticky plateau' '0.53' '9900' `
        '0,0.028,0.030,0.030,0.028,0.027,0.026,0.025,0.025,0.025' '3310' `
        '0,0.035,0.035,0.032,0.030,0.028,0.027,0.025,0.025,0.025' '270' `
        '0,-0.150,-0.100,-0.050,0,0,0,0,0,0' '10850' `
        '0,0.030,0.032,0.035,0.033,0.030,0.028,0.026,0.025,0.025' `
        '0.370,0.365,0.370,0.372,0.375,0.377,0.378,0.378,0.377,0.375' $commonDA `
        '0.105,0.105,0.103,0.101,0.100,0.098,0.096,0.094,0.092,0.090' `
        '0.040,0.035,0.030,0.026,0.022,0.018,0.015,0.012,0.009,0.007' `
        '0,25,50,75,50,0,0,0,0,0' $commonTax $commonInterest `
        '40,75,100,115,125,125,125,125,125,125' '8,18,28,35,40,40,40,40,40,40' `
        '0.025' '0.002' 0 '0' '0' 0 0 $true),
    (Outcome 'O3' 'Portfolio separation' '0.08' '9900' `
        '0,0.028,0.030,0.030,0.028,0.027,0.026,0.025,0.025,0.025' '3310' `
        '0,0.035,-1.000,0,0,0,0,0,0,0' '270' `
        '0,-0.150,-0.100,-0.050,0,0,0,0,0,0' '10850' `
        '0,0.030,-0.215,0.030,0.030,0.028,0.027,0.025,0.025,0.025' `
        '0.370,0.365,0.330,0.340,0.350,0.360,0.370,0.375,0.378,0.380' `
        (DS '0.190,0.185,0.170,0.160,0.150,0.140,0.125,0.110,0.095,0.085') `
        '0.105,0.105,0.105,0.103,0.101,0.099,0.097,0.095,0.093,0.092' `
        '0.040,0.035,0.030,0.025,0.020,0.016,0.013,0.010,0.008,0.006' `
        '0,50,0,0,0,0,0,0,0,0' $commonTax $commonInterest `
        '40,75,0,0,0,0,0,0,0,0' '8,18,0,0,0,0,0,0,0,0' `
        '0.025' '0.002' 2 '9.8' '0.90' 0 0 $true),
    (Outcome 'O4' 'Client erosion' '0.10' '9600' `
        '0,-0.010,-0.015,-0.020,-0.025,-0.020,-0.015,-0.010,-0.005,0.005' '3230' `
        '0,-0.010,-0.020,-0.025,-0.025,-0.020,-0.015,-0.010,-0.005,0.005' '270' `
        '0,-0.150,-0.100,-0.050,0,0,0,0,0,0' '10350' `
        '0,-0.010,-0.020,-0.025,-0.020,-0.015,-0.010,0,0.003,0.005' `
        '0.350,0.330,0.310,0.290,0.280,0.280,0.285,0.290,0.295,0.300' $commonDA `
        '0.110,0.110,0.108,0.105,0.103,0.101,0.099,0.097,0.095,0.093' `
        '0.045,0.040,0.035,0.030,0.025,0.020,0.015,0.010,0.005,0.003' `
        '300,300,250,200,150,100,50,0,0,0' $commonTax $commonInterest `
        '30,60,80,90,100,100,100,100,100,100' '5,10,12,15,15,15,15,15,15,15' `
        '0.005' '0' 0 '0' '0' 0 1 $true),
    (Outcome 'O5' 'Capital restructuring' '0.02' '9380' `
        '0,-1,0,0,0,0,0,0,0,0' '3150' '0,-1,0,0,0,0,0,0,0,0' '270' `
        '0,-1,0,0,0,0,0,0,0,0' '9800' '0,-1,0,0,0,0,0,0,0,0' `
        '0.330,0,0,0,0,0,0,0,0,0' (DS '0.190,0,0,0,0,0,0,0,0,0') `
        '0.110,0,0,0,0,0,0,0,0,0' '0.040,0,0,0,0,0,0,0,0,0' `
        '1950,0,0,0,0,0,0,0,0,0' (DS '0.1225,0,0,0,0,0,0,0,0,0') `
        (DS '0.045,0,0,0,0,0,0,0,0,0') '0,0,0,0,0,0,0,0,0,0' `
        '0,0,0,0,0,0,0,0,0,0' '0' '0' 0 '0' '0' 2 0 $false)
)

function Invoke-DCF {
    param([pscustomobject]$o,[decimal]$Rate,[bool]$NoNetBorrowing=$false,
          [bool]$HoldP5=$false,[bool]$HoldP5InTerminal=$false,
          [decimal]$SaleMultipleOverride=(D '-1'),
          [bool]$HoldP5WCOnly=$false,[bool]$HoldP5WCInTerminal=$false)
    $bank=$o.Bank; $cm=$o.CM; $corp=$o.Corp; $rec=$o.Rec
    $debt=$openingDebt; $ic=$openingIC; $wcBalance=$openingWC
    $factor=D '1'; $pv=D '0'; $rows=@(); $maxBalanceError=D '0'
    $finShare = if ($NoNetBorrowing) { D '0' } elseif ($o.Restructure -gt 0) { D '0' } else { $L }
    for ($i=0; $i -lt 10; $i++) {
        $p=$i+1
        $active = -not ($o.Restructure -gt 0 -and $p -ge $o.Restructure)
        if ($i -gt 0) {
            $bank *= (D '1')+$o.BankG[$i]; $cm *= (D '1')+$o.CMG[$i]
            $corp *= (D '1')+$o.CorpG[$i]; $rec *= (D '1')+$o.RecG[$i]
        }
        if (-not $active) { $bank=D '0'; $cm=D '0'; $corp=D '0'; $rec=D '0' }
        $j = if ($HoldP5 -and $i -gt 4) { 4 } else { $i }
        $jWC = if (($HoldP5 -or $HoldP5WCOnly) -and $i -gt 4) { 4 } else { $i }
        $rev=$bank+$cm+$corp
        $ebitda=$rev*$o.Margin[$j]; $da=$rev*$o.DA[$j]; $op=$ebitda-$da
        $interest=if ($active) { $debt*$o.Interest[$i] } else { D '0' }
        $pretax=$op-$interest; $tax=if ($pretax -gt 0) { $pretax*$o.Tax[$i] } else { D '0' }
        $ni=$pretax-$tax; $capex=$rev*$o.Capex[$j]; $wcInv=$rev*$o.WC[$jWC]
        $other=if ($active) { $o.Other[$i] } else { D '0' }
        $receipt=D '0'
        if ($active -and $o.SalePeriod -eq $p) {
            $multiple=if ($SaleMultipleOverride -ge 0) { $SaleMultipleOverride } else { $o.SaleMultiple }
            $receipt=$cm*(D '0.52')*$multiple*$o.SaleNet
        }
        $netInv=$capex-$da+$wcInv+$other-$receipt
        $nb=if ($active) { $finShare*$netInv } else { D '0' }
        $owner=if ($active) { $ni+$da-$capex-$wcInv-$other+$receipt+$nb } else { D '0' }
        $openingICForPeriod=$ic; $openingDebtForPeriod=$debt
        if ($active) { $wcBalance+=$wcInv; $ic+=$netInv; $debt+=$nb }
        else { $wcBalance=D '0'; $ic=D '0'; $debt=D '0' }
        $long=$ic-$wcBalance; $common=$ic-$debt
        $e1=(($wcBalance+$long)-$ic); if ($e1 -lt 0) { $e1=-$e1 }
        $e2=(($debt+$common)-$ic); if ($e2 -lt 0) { $e2=-$e2 }
        if ($e1 -gt $maxBalanceError) { $maxBalanceError=$e1 }
        if ($e2 -gt $maxBalanceError) { $maxBalanceError=$e2 }
        $nopat=$op*((D '1')-$o.Tax[$i])
        $factor*=((D '1')+$Rate); $pvRow=$owner/$factor; $pv+=$pvRow
        $rows += [pscustomobject]@{P=$p;End=$periodEnds[$i];Revenue=$rev;Recurring=$rec;
            RecGrowth=$o.RecG[$i];EBITDA=$ebitda;Margin=$o.Margin[$j];DA=$da;DARatio=$o.DA[$j];
            Op=$op;Interest=$interest;Tax=$tax;NI=$ni;Capex=$capex;CapexRatio=$o.Capex[$j];
            WCInv=$wcInv;WCRatio=$o.WC[$jWC];Other=$other;Receipt=$receipt;NetInv=$netInv;
            NB=$nb;Owner=$owner;OpeningDebt=$openingDebtForPeriod;Debt=$debt;OpeningIC=$openingICForPeriod;
            WC=$wcBalance;Long=$long;IC=$ic;Common=$common;NOPAT=$nopat;DF=$factor;PV=$pvRow;
            CostSyn=$o.CostSyn[$i];RevSyn=$o.RevSyn[$i]}
    }
    $term=$null; $pvTerminal=D '0'
    if ($o.Restructure -eq 0) {
        $last=$rows[9]; $termRev=$last.Revenue*((D '1')+$o.G)
        $termEbitda=$termRev*$last.Margin; $termDA=$termRev*$last.DARatio; $termOp=$termEbitda-$termDA
        $termInterest=$last.Debt*$o.Interest[9]; $termPretax=$termOp-$termInterest
        $termTax=if ($termPretax -gt 0) { $termPretax*$o.Tax[9] } else { D '0' }
        $termNI=$termPretax-$termTax; $termCapex=$termRev*$last.CapexRatio
        $termWC=if (($HoldP5 -and $HoldP5InTerminal) -or ($HoldP5WCOnly -and $HoldP5WCInTerminal)) { $termRev*$o.WC[4] } else { $last.WC*$o.G }
        $termOther=$termRev*$o.TermOther
        $termNetInv=$termCapex-$termDA+$termWC+$termOther; $termNB=$finShare*$termNetInv
        $termOwner=$termNI+$termDA-$termCapex-$termWC-$termOther+$termNB
        $termNOPAT=$termOp*((D '1')-$o.Tax[9])
        $reinv=if ($termNOPAT -ne 0) { $termNetInv/$termNOPAT } else { D '0' }
        $ronic=if ($reinv -ne 0) { $o.G/$reinv } else { D '0' }
        $bsRonic=if ($termNetInv -ne 0) { ($termNOPAT-$last.NOPAT)/$termNetInv } else { D '0' }
        $tv=$termOwner/($Rate-$o.G); $pvTerminal=$tv/$last.DF
        $term=[pscustomobject]@{Revenue=$termRev;NI=$termNI;DA=$termDA;Capex=$termCapex;
            WCInv=$termWC;Other=$termOther;NetInv=$termNetInv;NB=$termNB;Owner=$termOwner;
            NOPAT=$termNOPAT;ReinvestmentRate=$reinv;RONIC=$ronic;BSRONIC=$bsRonic}
    }
    $asset=if ($o.AddCash) { $excessAssets } else { D '0' }
    $unfloored=$pv+$pvTerminal+$asset; $equity=if ($unfloored -gt 0) { $unfloored } else { D '0' }
    [pscustomobject]@{Outcome=$o;Rows=$rows;Terminal=$term;ExplicitPV=$pv;TerminalPV=$pvTerminal;
        Unfloored=$unfloored;Value=$equity/$shares;MaxBalanceError=$maxBalanceError}
}

$probSum=D '0'; foreach ($o in $outcomes) { $probSum+=$o.Probability }
$old=@{}; $new=@{}; $noNBOld=@{}; $noNB=@{}; $oldP5=@{}; $strictP5=@{}; $strictP5New=@{}
$weightedOld=D '0'; $weightedNew=D '0'
foreach ($o in $outcomes) {
    $old[$o.Id]=Invoke-DCF $o $oldRate
    $new[$o.Id]=Invoke-DCF $o $newRate
    $noNBOld[$o.Id]=Invoke-DCF $o $oldRate $true
    $noNB[$o.Id]=Invoke-DCF $o $newRate $true
    if ($o.Restructure -eq 0) {
        $oldP5[$o.Id]=Invoke-DCF $o $oldRate $false $true $false
        $strictP5[$o.Id]=Invoke-DCF $o $oldRate $false $true $true
        $strictP5New[$o.Id]=Invoke-DCF $o $newRate $false $true $true
    }
    $weightedOld += $o.Probability*$old[$o.Id].Value
    $weightedNew += $o.Probability*$new[$o.Id].Value
}

Write-Output "Decimal self-test: 7.50 / 3.00 = $(F2 $selfTest)"
Write-Output "TTM and owner-cash bridge"
foreach ($k in $ttm.Keys) { Write-Output ("{0}: {1:N0}" -f $k,$ttm[$k]) }
Write-Output ("Owner cash: NI {0:N0} + DA {1:N0} - capex {2:N0} - WC {3:N0} + NB {4:N0} = {5:N0}" -f $ttm.NetIncome,$ttm.DA,$ttm.Capex,$ttm.WorkingCapital,$ttm.NetBorrowing,$ttmOwnerCash)
Write-Output ("Opening IC {0:N0}; L {1:P6}; probability sum {2:N12}" -f $openingIC,$L,$probSum)
Write-Output ("Rates: old {0:P2}; corrected {1:P2}" -f $oldRate,$newRate)
Write-Output '|ID|Old recomputation|Corrected-rate value|Rate effect|Full no-NB rerun|Max balance error|'
Write-Output '|---|---:|---:|---:|---:|---:|'
foreach ($o in $outcomes) {
    Write-Output ('|{0}|{1}|{2}|{3}|{4}|{5}|' -f $o.Id,(F2 $old[$o.Id].Value),(F2 $new[$o.Id].Value),(F2 ($new[$o.Id].Value-$old[$o.Id].Value)),(F2 $noNB[$o.Id].Value),(F4 $new[$o.Id].MaxBalanceError))
}
Write-Output ("Weighted old {0}; weighted corrected {1}; effect {2}" -f (F2 $weightedOld),(F2 $weightedNew),(F2 ($weightedNew-$weightedOld)))
Write-Output '|ID|Corrected explicit PV|Corrected terminal PV|Excess assets|Unfloored equity|Corrected per share|'
Write-Output '|---|---:|---:|---:|---:|---:|'
foreach ($o in $outcomes) {
    $asset=if ($o.AddCash) { $excessAssets } else { D '0' }
    Write-Output ('|{0}|{1:N0}|{2:N0}|{3:N0}|{4:N0}|{5}|' -f $o.Id,$new[$o.Id].ExplicitPV,$new[$o.Id].TerminalPV,$asset,$new[$o.Id].Unfloored,(F2 $new[$o.Id].Value))
}
Write-Output '|ID|Reported mechanical no-NB|Full no-NB rerun at old rate|Formula effect|'
Write-Output '|---|---:|---:|---:|'
$reportedNoNB=@{O1=(D '83.68');O2=(D '65.76');O3=(D '78.75');O4=(D '20.45');O5=(D '0')}
foreach ($o in $outcomes) {
    Write-Output ('|{0}|{1}|{2}|{3}|' -f $o.Id,(F2 $reportedNoNB[$o.Id]),(F2 $noNBOld[$o.Id].Value),(F2 ($noNBOld[$o.Id].Value-$reportedNoNB[$o.Id])))
}
Write-Output '|ID|Model-style P5 sensitivity|Strict P5-through-terminal at old rate|Formula effect|Strict sensitivity at corrected rate|'
Write-Output '|---|---:|---:|---:|---:|'
foreach ($o in $outcomes | Where-Object {$_.Restructure -eq 0}) {
    Write-Output ('|{0}|{1}|{2}|{3}|{4}|' -f $o.Id,(F2 $oldP5[$o.Id].Value),(F2 $strictP5[$o.Id].Value),(F2 ($strictP5[$o.Id].Value-$oldP5[$o.Id].Value)),(F2 $strictP5New[$o.Id].Value))
}

Write-Output '|ID|Corrected base|P5 WC-investment ratio held through terminal|Effect|'
Write-Output '|---|---:|---:|---:|'
$wcWeightedEffect=D '0'
foreach ($o in $outcomes | Where-Object {$_.Restructure -eq 0}) {
    $wcSensitivity=Invoke-DCF -o $o -Rate $newRate -HoldP5WCOnly $true -HoldP5WCInTerminal $true
    $wcEffect=$wcSensitivity.Value-$new[$o.Id].Value
    $wcWeightedEffect += $o.Probability*$wcEffect
    Write-Output ('|{0}|{1}|{2}|{3}|' -f $o.Id,(F2 $new[$o.Id].Value),(F2 $wcSensitivity.Value),(F2 $wcEffect))
}
Write-Output ("WC-only weighted effect: {0}" -f (F2 $wcWeightedEffect))

# O3 appraisal sensitivity using the official Global Payments transaction
# presentation's two disclosed 2025 multiples. These are not applied because
# neither transaction establishes Capital Markets' value.
$o3=$outcomes | Where-Object Id -eq 'O3'
$o3Low=Invoke-DCF $o3 $newRate $false $false $false (D '8.5')
$o3High=Invoke-DCF $o3 $newRate $false $false $false (D '12.3')
Write-Output ("O3 multiple sensitivity at corrected rate: 8.5x {0}; 9.8x {1}; 12.3x {2}; effects {3} to +{4}" -f (F2 $o3Low.Value),(F2 $new.O3.Value),(F2 $o3High.Value),(F2 ($o3Low.Value-$new.O3.Value)),(F2 ($o3High.Value-$new.O3.Value)))

# Partition checks from forecasted variables.
$o1=$new.O1; $o4=$new.O4; $o3m=$new.O3
$o1TwoStraight = ($o1.Rows[1].RecGrowth -ge (D '0.04') -and $o1.Rows[2].RecGrowth -ge (D '0.04')) -or ($o1.Rows[2].RecGrowth -ge (D '0.04') -and $o1.Rows[3].RecGrowth -ge (D '0.04'))
$o1Syn = $o1.Rows[3].CostSyn -ge (D '125') -and $o1.Rows[3].RevSyn -ge (D '45')
$o1Leverage = $o1.Rows[3].Debt/$o1.Rows[3].EBITDA
$o3Removed = $o3m.Rows[1].Revenue # placeholder not used
$o3RemovedShare = ($o3m.Rows[1].Receipt/($o3.SaleMultiple*$o3.SaleNet))/(D '0.52')/(D '13197')
$o4Three = $o4.Rows[2].Recurring -le $o4.Rows[0].Recurring
$o4Below = $o4.Rows[9].Recurring -lt ($o4.Rows | Measure-Object Recurring -Maximum).Maximum
Write-Output ("Partition: O1 synergy={0}, two-straight-growth={1}, P4 leverage={2:N2}x; O3 removed share={3:P2}; O4 three-period={4}, cause={5}, P10-below-peak={6}" -f $o1Syn,$o1TwoStraight,$o1Leverage,$o3RemovedShare,$o4Three,($o4.Outcome.Cause -eq 1),$o4Below)

Write-Output '|ID|Terminal reinvestment|NOPAT RONIC|Balance-sheet RONIC|'
Write-Output '|---|---:|---:|---:|'
foreach ($o in $outcomes | Where-Object {$_.Restructure -eq 0}) {
    $t=$new[$o.Id].Terminal
    Write-Output ('|{0}|{1:P2}|{2:P2}|{3:P2}|' -f $o.Id,$t.ReinvestmentRate,$t.RONIC,$t.BSRONIC)
}
Write-Output '|ID|Terminal revenue|NI|D&A|Capex|WC investment|Other reinvestment|Net borrowing|Owner cash|'
Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($o in $outcomes | Where-Object {$_.Restructure -eq 0}) {
    $t=$new[$o.Id].Terminal
    Write-Output ('|{0}|{1:N0}|{2:N0}|{3:N0}|{4:N0}|{5:N0}|{6:N0}|{7:N0}|{8:N0}|' -f $o.Id,$t.Revenue,$t.NI,$t.DA,$t.Capex,$t.WCInv,$t.Other,$t.NB,$t.Owner)
}
