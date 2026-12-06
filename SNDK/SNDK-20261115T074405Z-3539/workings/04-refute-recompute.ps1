$ErrorActionPreference = 'Stop'

# SNDK stage 04 independent refutation. Monetary amounts are USD millions;
# per-share amounts use 151 million pre-split diluted shares.
# No function or output from the stage-03 model is imported.

function D([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }
function A([string]$x) { @($x.Split(',') | ForEach-Object { D $_.Trim() }) }
function N([decimal]$x) { '{0:F6}' -f $x }
function AbsD([decimal]$x) { if ($x -lt (D '0')) { -$x } else { $x } }

# Known-value tests.
$knownFactor = D '1'
1..3 | ForEach-Object { $knownFactor *= (D '1.10') }
if ((D '100')/(D '4') -ne (D '25')) { throw 'Decimal division failed' }
if ($knownFactor -ne (D '1.331')) { throw 'Repeated decimal multiplication failed' }

# Common valuation inputs.
$treasury = D '0.0515'
$erp = D '0.0441'
$r = $treasury + $erp
$g = D '0.0200'
$shares = D '151'
$excessAssets = (D '2109') + (D '2289')
$openingIC = (D '18134') - $excessAssets
$openingPPE = D '705'
$q2Remain = (D '47')/(D '91')
$stubModeled = (D '44')/(D '91')
$stubCorrected = (D '45')/(D '91')
$runDC = D '19208'
$runEdge = D '23328'
$runConsumer = D '1588'
$q2GuidedOpMargin = ((D '12400')*(D '0.849')-(D '711'))/(D '12400')

# Revolver: $1.5bn undrawn, 0.175% annual commitment fee, expiring 2031-09-09.
$annualCommitmentFee = (D '1500')*(D '0.00175')
$partialFeeDays = [decimal](((Get-Date '2031-09-09')-(Get-Date '2030-11-15')).Days)
$partialCommitmentFee = $annualCommitmentFee*$partialFeeDays/(D '365')
$feePath = A '2.625,2.625,2.625,2.625,0,0,0,0,0,0'
$feePath[4] = $partialCommitmentFee

# Filed TTM inputs: FY2026 + Q1 FY2027 - Q1 FY2026.
$baseline = [ordered]@{
    Revenue       = A '20248,11031,2308'
    NetIncome     = A '11433,8101,112'
    DA            = A '149,43,36'
    Capex         = A '177,54,50'
    WCCashFlow    = A '-212,-1347,250'
    SBC           = A '232,91,53'
}
Write-Output 'BASELINE|line|FY26|Q1FY27|Q1FY26|TTM'
foreach ($key in $baseline.Keys) {
    $v = $baseline[$key]
    $ttm = $v[0]+$v[1]-$v[2]
    if ($key -eq 'WCCashFlow') { $ttm = -$ttm }
    Write-Output ("BASELINE|{0}|{1}|{2}|{3}|{4}" -f $key,$v[0],$v[1],$v[2],$ttm)
}
$ttmNormalizedOwnerCash = (D '19422')-(D '1321')+(D '156')-(D '181')-(D '1809')-(D '433')
$ttmNBMReceipts = (D '2476')+(D '465')-(D '0')
$ttmCoreOwnerCash = $ttmNormalizedOwnerCash-$ttmNBMReceipts
Write-Output ("BASELINE_CHECK|normalized_as_modeled={0}|TTM_NBM_receipts={1}|excluding_NBM_receipts={2}" -f $ttmNormalizedOwnerCash,$ttmNBMReceipts,$ttmCoreOwnerCash)

# All outcome inputs are transcribed from the stage-03 stated assumption tables.
$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='HBF Platform'; P=D '0.10'; Components=A '12400,11780,12369,13235,13900'
        VDC=A '0.12,0.20,0.25,0.25,0.15,0.10,0.08,0.06,0.04,0.035'; PDC=A '0,0,0.03,0.05,0.02,0,-0.01,-0.01,-0.01,-0.01'
        VE=A '0.17,0.15,0.15,0.12,0.08,0.06,0.05,0.04,0.03,0.03'; PE=A '-0.03,0.01,0.01,0.01,0,-0.01,-0.01,-0.01,-0.01,-0.01'
        VC=A '-0.05,0.05,0.03,0.02,0.02,0.02,0.02,0.02,0.02,0.02'; PC=A '-0.10,0,-0.01,-0.01,-0.01,-0.01,-0.01,-0.01,-0.01,-0.01'
        GM=A '0.825,0.82,0.81,0.80,0.76,0.70,0.63,0.60,0.42,0.35'; Opex=A '0.06,0.05,0.05,0.05,0.055,0.06,0.065,0.07,0.075,0.08'
        Tax=A '0.143,0.15,0.16,0.17,0.18,0.19,0.20,0.21,0.21,0.21'; DA=A '0.008,0.01,0.01,0.01,0.012,0.015,0.018,0.02,0.022,0.023'
        Capex=A '0.006,0.015,0.015,0.015,0.018,0.02,0.022,0.025,0.028,0.03'; WC=A '0.05,0.03,0.03,0.03,0.025,0.02,0.015,0.012,0.008,0.006'; Other=A '0.11,0.135,0.135,0.135,0.12,0.10,0.08,0.05,0.05,0.045'
    },
    [pscustomobject]@{
        ID='O2'; Name='Contracted Reset'; P=D '0.40'; Components=A '12400,11780,12369,13150,13700'
        VDC=A '0.10,0.20,0.18,0.18,0.10,0.08,0.06,0.05,0.04,0.035'; PDC=A '0,0,0,0,-0.01,-0.01,-0.01,-0.01,-0.01,-0.01'
        VE=A '0.16,0.15,0.15,0.15,0.08,0.06,0.05,0.04,0.03,0.03'; PE=A '-0.03,0,0,0,-0.01,-0.01,-0.01,-0.01,-0.01,-0.01'
        VC=A '-0.05,0.05,0.03,0.03,0.02,0.02,0.02,0.02,0.02,0.02'; PC=A '-0.10,0,0,0,-0.01,-0.01,-0.01,-0.01,-0.01,-0.01'
        GM=A '0.82,0.79,0.79,0.79,0.74,0.68,0.60,0.55,0.40,0.33'; Opex=A '0.063,0.06,0.06,0.06,0.06,0.065,0.07,0.075,0.08,0.08'
        Tax=A '0.143,0.15,0.16,0.17,0.18,0.19,0.20,0.21,0.21,0.21'; DA=A '0.008,0.01,0.01,0.01,0.012,0.015,0.018,0.02,0.022,0.023'
        Capex=A '0.006,0.01,0.01,0.01,0.015,0.02,0.024,0.027,0.03,0.032'; WC=A '0.05,0.03,0.03,0.03,0.025,0.02,0.015,0.012,0.008,0.006'; Other=A '0.10,0.115,0.115,0.115,0.10,0.08,0.07,0.055,0.045,0.04'
    },
    [pscustomobject]@{
        ID='O3'; Name='Capacity Rebalance'; P=D '0.35'; Components=A '12400,11160,10826,10718,10700'
        VDC=A '0.08,0.12,0.15,0.15,0.10,0.08,0.06,0.05,0.04,0.035'; PDC=A '-0.10,-0.04,-0.05,-0.05,-0.06,-0.05,-0.04,-0.03,-0.02,-0.015'
        VE=A '0.05,0.10,0.12,0.12,0.08,0.06,0.05,0.04,0.03,0.03'; PE=A '-0.10,-0.04,-0.05,-0.05,-0.06,-0.05,-0.04,-0.03,-0.02,-0.015'
        VC=A '-0.10,0.05,0.05,0.05,0.03,0.03,0.025,0.025,0.02,0.02'; PC=A '-0.15,-0.05,-0.05,-0.05,-0.05,-0.04,-0.03,-0.02,-0.015,-0.01'
        GM=A '0.62,0.565,0.565,0.565,0.50,0.43,0.36,0.30,0.27,0.25'; Opex=A '0.07,0.07,0.07,0.07,0.075,0.075,0.075,0.08,0.08,0.08'
        Tax=A '0.15,0.192,0.192,0.192,0.20,0.21,0.21,0.21,0.21,0.21'; DA=A '0.01,0.015,0.015,0.015,0.018,0.02,0.023,0.025,0.026,0.026'
        Capex=A '0.007,0.02,0.02,0.02,0.022,0.025,0.028,0.03,0.032,0.033'; WC=A '0.03,0.03,0.03,0.03,0.02,0.015,0.01,0.008,0.007,0.006'; Other=A '0.08,0.115,0.115,0.115,0.09,0.07,0.055,0.04,0.035,0.03'
    },
    [pscustomobject]@{
        ID='O4'; Name='Contract Unwind'; P=D '0.10'; Components=A '12400,8000,6500,6000,5600'
        VDC=A '-0.10,-0.05,0.15,0.15,0.10,0.08,0.06,0.05,0.04,0.035'; PDC=A '-0.20,-0.10,0.05,0.03,0,-0.01,-0.01,-0.01,-0.01,-0.01'
        VE=A '-0.15,-0.05,0.15,0.15,0.10,0.08,0.06,0.05,0.04,0.03'; PE=A '-0.20,-0.10,0.05,0.03,0,-0.01,-0.01,-0.01,-0.01,-0.01'
        VC=A '-0.15,-0.05,0.10,0.10,0.06,0.05,0.04,0.03,0.025,0.02'; PC=A '-0.15,-0.05,0.02,0.02,0,-0.01,-0.01,-0.01,-0.01,-0.01'
        GM=A '0.18,0.05,0.12,0.20,0.25,0.27,0.25,0.23,0.20,0.18'; Opex=A '0.09,0.07,0.07,0.07,0.07,0.07,0.075,0.075,0.08,0.08'
        Tax=A '0.10,0,0.05,0.10,0.15,0.18,0.20,0.21,0.21,0.21'; DA=A '0.015,0.02,0.02,0.02,0.022,0.023,0.025,0.026,0.027,0.028'
        Capex=A '0.015,0.02,0.02,0.02,0.023,0.025,0.028,0.03,0.032,0.033'; WC=A '-0.04,-0.04,0,0.005,0.008,0.008,0.007,0.006,0.005,0.004'; Other=A '0.045,0.045,0.05,0.05,0.05,0.045,0.04,0.035,0.03,0.025'
    },
    [pscustomobject]@{
        ID='O5'; Name='Execution Fracture'; P=D '0.05'; Components=A '12400,10000,8500,7500,7500'
        VDC=A '-0.15,-0.05,0.10,0.12,0.10,0.08,0.06,0.04,0.03,0.03'; PDC=A '-0.10,-0.05,0.03,0.03,0.01,0,-0.01,-0.01,-0.01,-0.01'
        VE=A '-0.20,-0.05,0.10,0.12,0.10,0.08,0.06,0.04,0.03,0.03'; PE=A '-0.05,-0.05,0.03,0.03,0.01,0,-0.01,-0.01,-0.01,-0.01'
        VC=A '-0.15,-0.05,0.08,0.10,0.08,0.06,0.05,0.04,0.03,0.02'; PC=A '-0.10,-0.05,0.02,0.02,0,0,-0.01,-0.01,-0.01,-0.01'
        GM=A '0.25,0.133,0.20,0.28,0.32,0.34,0.32,0.28,0.24,0.22'; Opex=A '0.10,0.075,0.075,0.075,0.075,0.075,0.075,0.08,0.08,0.08'
        Tax=A '0.15,0.14,0.15,0.18,0.19,0.20,0.21,0.21,0.21,0.21'; DA=A '0.015,0.02,0.02,0.02,0.022,0.023,0.025,0.026,0.027,0.028'
        Capex=A '0.02,0.02,0.022,0.024,0.025,0.027,0.03,0.032,0.034,0.035'; WC=A '-0.02,-0.02,0.005,0.01,0.01,0.01,0.008,0.007,0.006,0.005'; Other=A '0.045,0.045,0.055,0.06,0.06,0.055,0.05,0.045,0.04,0.035'
    }
)

function Build([object]$o,[decimal]$lastStub,[bool]$chargeFee,[decimal]$openingNWC) {
    $p1 = $o.Components[0]*$q2Remain + $o.Components[1]+$o.Components[2]+$o.Components[3]+$o.Components[4]*$lastStub
    $rawDC = $runDC*((D '1')+$o.VDC[0])*((D '1')+$o.PDC[0])
    $rawE = $runEdge*((D '1')+$o.VE[0])*((D '1')+$o.PE[0])
    $rawC = $runConsumer*((D '1')+$o.VC[0])*((D '1')+$o.PC[0])
    $cal = $p1/($rawDC+$rawE+$rawC)
    $dc=$rawDC*$cal; $edge=$rawE*$cal; $consumer=$rawC*$cal
    $nwc=$openingNWC; $ppe=$openingPPE; $otherCapital=$openingIC-$openingNWC-$openingPPE
    $rows=@(); $df=D '1'; $pv=D '0'; $maxRollDiff=D '0'
    for($i=0;$i -lt 10;$i++) {
        if($i -gt 0) {
            $dc *= ((D '1')+$o.VDC[$i])*((D '1')+$o.PDC[$i])
            $edge *= ((D '1')+$o.VE[$i])*((D '1')+$o.PE[$i])
            $consumer *= ((D '1')+$o.VC[$i])*((D '1')+$o.PC[$i])
        }
        $rev=$dc+$edge+$consumer
        $op=$rev*($o.GM[$i]-$o.Opex[$i])
        $fee=if($chargeFee){$feePath[$i]}else{D '0'}
        $pretax=$op-$fee
        $tax=$pretax*$o.Tax[$i]
        $ni=$pretax-$tax
        $da=$rev*$o.DA[$i]; $capex=$rev*$o.Capex[$i]; $wc=$rev*$o.WC[$i]; $other=$rev*$o.Other[$i]
        $netInv=$capex-$da+$wc+$other
        $ocf=$ni+$da-$capex-$wc-$other
        $priorIC=$nwc+$ppe+$otherCapital
        $nwc+=$wc; $ppe+=$capex-$da; $otherCapital+=$other
        $ic=$nwc+$ppe+$otherCapital
        $rollDiff=AbsD (($priorIC+$netInv)-$ic)
        if($rollDiff -gt $maxRollDiff){$maxRollDiff=$rollDiff}
        $df*=(D '1')+$r; $pvRow=$ocf/$df; $pv+=$pvRow
        $endDate=(Get-Date '2026-11-15').AddYears($i+1).ToString('yyyy-MM-dd')
        $rows += [pscustomobject]@{T=$i+1;EndDate=$endDate;Revenue=$rev;Op=$op;Fee=$fee;Tax=$tax;NI=$ni;DA=$da;Capex=$capex;WC=$wc;Other=$other;NetInv=$netInv;OCF=$ocf;NWC=$nwc;PPE=$ppe;OtherCapital=$otherCapital;IC=$ic;DF=$df;PV=$pvRow}
    }
    $last=$rows[9]
    $termRev=$last.Revenue*((D '1')+$g)
    $termOp=$termRev*($o.GM[9]-$o.Opex[9])
    $termNOPAT=$termOp*((D '1')-$o.Tax[9])
    $termDA=$termRev*$o.DA[9]; $termCapex=$termRev*$o.Capex[9]
    $termNWC=$last.NWC*((D '1')+$g); $termWC=$termNWC-$last.NWC; $termOther=$termRev*$o.Other[9]
    $termNetInv=$termCapex-$termDA+$termWC+$termOther
    $termOCF=$termNOPAT+$termDA-$termCapex-$termWC-$termOther
    $tv=$termOCF/($r-$g); $pvTV=$tv/$last.DF; $equity=$pv+$pvTV+$excessAssets
    $pre=7
    $pfNOPAT=$termRev*($o.GM[$pre]-$o.Opex[$pre])*((D '1')-$o.Tax[$pre])
    $pfOCF=$pfNOPAT+$termRev*$o.DA[$pre]-$termRev*$o.Capex[$pre]-$termRev*$o.WC[$pre]-$termRev*$o.Other[$pre]
    $pfEquity=$pv+($pfOCF/($r-$g))/$last.DF+$excessAssets
    $q2StubRevenue=$o.Components[0]*$q2Remain
    $postStubRevenue=$rows[0].Revenue-$q2StubRevenue
    $postStubOpMargin=($rows[0].Op-$q2StubRevenue*$q2GuidedOpMargin)/$postStubRevenue
    $termIC=$last.IC+$termNetInv
    return [pscustomobject]@{ID=$o.ID;Name=$o.Name;P=$o.P;Rows=$rows;Value=$equity/$shares;PVExplicit=$pv;PVTV=$pvTV;TV=$tv;TerminalRevenue=$termRev;TerminalNOPAT=$termNOPAT;TerminalDA=$termDA;TerminalCapex=$termCapex;TerminalNWC=$termNWC;TerminalWC=$termWC;TerminalOther=$termOther;TerminalNetInv=$termNetInv;TerminalOCF=$termOCF;TerminalIC=$termIC;RONC=$g/($termNetInv/$termNOPAT);BSRONC=($termNOPAT-$last.NI)/$termNetInv;ROIC=$termNOPAT/(($last.IC+$termIC)/(D '2'));PreFade=$pfEquity/$shares;MaxRollDiff=$maxRollDiff;PostStubMargin=$postStubOpMargin}
}

function ValueAtRate([object]$x,[decimal]$rate) {
    $factor=D '1'; $pv=D '0'
    foreach($row in $x.Rows){$factor*=((D '1')+$rate);$pv+=$row.OCF/$factor}
    return ($pv+($x.TerminalOCF/($rate-$g))/$factor+$excessAssets)/$shares
}

$variants=[ordered]@{
    Modeled=@{Stub=$stubModeled;Fee=$false;NWC=D '6585'}
    R1Timing=@{Stub=$stubCorrected;Fee=$false;NWC=D '6585'}
    R2Fee=@{Stub=$stubCorrected;Fee=$true;NWC=D '6585'}
    R3DepositClass=@{Stub=$stubCorrected;Fee=$true;NWC=D '6515'}
}
$all=[ordered]@{}
foreach($v in $variants.Keys){$all[$v]=@($outcomes|ForEach-Object{Build $_ $variants[$v].Stub $variants[$v].Fee $variants[$v].NWC})}

Write-Output ("CONSTANTS|r={0}|g={1}|shares={2}|excess={3}|IC={4}|modeled_stub={5}|correct_stub={6}|annual_fee={7}|partial_days={8}|partial_fee={9}" -f $r,$g,$shares,$excessAssets,$openingIC,$stubModeled,$stubCorrected,$annualCommitmentFee,$partialFeeDays,$partialCommitmentFee)
foreach($v in $all.Keys){
    $weighted=D '0'
    foreach($x in $all[$v]){$weighted+=$x.P*$x.Value;Write-Output ("VALUE|{0}|{1}|{2}|PV_explicit={3}|PV_TV={4}|TV={5}" -f $v,$x.ID,(N $x.Value),(N $x.PVExplicit),(N $x.PVTV),(N $x.TV))}
    Write-Output ("WEIGHTED|{0}|{1}" -f $v,(N $weighted))
}

$sequence=@('Modeled','R1Timing','R2Fee','R3DepositClass')
for($j=1;$j -lt $sequence.Count;$j++){
    $before=$all[$sequence[$j-1]]; $after=$all[$sequence[$j]]; $weightedDelta=D '0'
    for($i=0;$i -lt $after.Count;$i++){$delta=$after[$i].Value-$before[$i].Value;$weightedDelta+=$after[$i].P*$delta;Write-Output ("DELTA|{0}|{1}|{2}" -f $sequence[$j],$after[$i].ID,(N $delta))}
    Write-Output ("DELTA_WEIGHTED|{0}|{1}" -f $sequence[$j],(N $weightedDelta))
}

$final=$all['R3DepositClass']; $prob=D '0'
foreach($x in $final){
    $prob+=$x.P; $p1=$x.Rows[0]
    Write-Output ("P1|{0}|revenue={1}|op_margin={2}|capex={3}|DA={4}|tax_rate={5}|post_guided_stub_op_margin={6}" -f $x.ID,(N $p1.Revenue),(N ($p1.Op/$p1.Revenue)),(N $p1.Capex),(N $p1.DA),(N ($p1.Tax/($p1.Op-$p1.Fee))),(N $x.PostStubMargin))
    foreach($row in $x.Rows){Write-Output ("SCHEDULE|{0}|{1}|{2}|revenue={3}|op_margin={4}|fee={5}|tax={6}|NI={7}|DA={8}|capex={9}|WC={10}|other={11}|owner_cash={12}|DF={13}|PV={14}|IC={15}" -f $x.ID,$row.T,$row.EndDate,(N $row.Revenue),(N ($row.Op/$row.Revenue)),(N $row.Fee),(N $row.Tax),(N $row.NI),(N $row.DA),(N $row.Capex),(N $row.WC),(N $row.Other),(N $row.OCF),(N $row.DF),(N $row.PV),(N $row.IC))}
    Write-Output ("TERMINAL|{0}|revenue={1}|NOPAT={2}|DA={3}|capex={4}|NWC={5}|WC={6}|other={7}|net_investment={8}|owner_cash={9}|IC={10}|RONC={11}|BS_RONC={12}|ROIC={13}|pre_fade_value={14}|BS_max_roll_diff={15}" -f $x.ID,(N $x.TerminalRevenue),(N $x.TerminalNOPAT),(N $x.TerminalDA),(N $x.TerminalCapex),(N $x.TerminalNWC),(N $x.TerminalWC),(N $x.TerminalOther),(N $x.TerminalNetInv),(N $x.TerminalOCF),(N $x.TerminalIC),(N $x.RONC),(N $x.BSRONC),(N $x.ROIC),(N $x.PreFade),(N $x.MaxRollDiff))
    Write-Output ("RATE_SENSITIVITY|{0}|r_minus_100bp={1}|r={2}|r_plus_100bp={3}" -f $x.ID,(N (ValueAtRate $x ($r-(D '0.01')))),(N $x.Value),(N (ValueAtRate $x ($r+(D '0.01')))))
}
Write-Output ("PROBABILITY_SUM|{0}" -f (N $prob))
