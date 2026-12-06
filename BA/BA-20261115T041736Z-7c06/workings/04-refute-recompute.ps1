$ErrorActionPreference = 'Stop'

# Independent refutation of the Boeing DCF. USD millions except shares and per-share values.
# Raw inputs are restated here rather than imported from 03-model-dcf.ps1.
[decimal]$Treasury10Y = 0.0515
[decimal]$ImpliedERP = 0.0441
[decimal]$R = $Treasury10Y + $ImpliedERP
[decimal]$Shares = 830.549940
[decimal]$ExcessAssets = 10671
[decimal]$Debt0 = 45920
[decimal]$Equity0 = 6562
[decimal]$IC0 = $Debt0 + $Equity0 - $ExcessAssets
[decimal]$L = $Debt0 / $IC0
[decimal]$Fixed0 = 16685
[decimal]$NWC0 = -1361
[decimal]$OtherCapital0 = $IC0 - $Fixed0 - $NWC0
[decimal]$StubFraction = 45 / 365
[decimal]$BDS0 = 30434
[decimal]$BGS0 = 21497

# Known decimal check required by the analytical policy.
[decimal]$testFactor = 1
1..2 | ForEach-Object { $testFactor *= 1.10 }
[decimal]$testPV = 100 / $testFactor
if ([math]::Abs([double]($testPV - [decimal]82.64462809917355371900826446)) -gt 0.000000001) {
    throw 'Decimal arithmetic self-test failed.'
}

function D([string]$Csv) {
    return [decimal[]]@($Csv.Split(',') | ForEach-Object { [decimal]$_.Trim() })
}

function New-O {
    param(
        [string]$Id, [string]$Name, [decimal]$P, [decimal]$G,
        [string]$Units, [string]$UnitRevenue, [string]$BDSGrowth, [string]$BGSGrowth,
        [string]$BCAMargin, [string]$BDSMargin, [string]$BGSMargin, [string]$CorpMargin,
        [string]$DAPct, [string]$Capex, [string]$WC, [string]$OtherPct,
        [string]$InterestRate, [string]$TaxRate, [string]$FinancingShare = '',
        [bool]$Reset = $false
    )
    return [pscustomobject]@{
        Id=$Id; Name=$Name; P=$P; G=$G; Units=(D $Units); UnitRevenue=(D $UnitRevenue)
        BDSGrowth=(D $BDSGrowth); BGSGrowth=(D $BGSGrowth); BCAMargin=(D $BCAMargin)
        BDSMargin=(D $BDSMargin); BGSMargin=(D $BGSMargin); CorpMargin=(D $CorpMargin)
        DAPct=(D $DAPct); Capex=(D $Capex); WC=(D $WC); OtherPct=(D $OtherPct)
        InterestRate=(D $InterestRate); TaxRate=(D $TaxRate)
        FinancingShare=$(if ($FinancingShare) { D $FinancingShare } else { $null })
        Reset=$Reset
    }
}

$Os = @(
    (New-O 'O1' 'Integrated recovery' 0.33 0.030 `
        '680,770,850,880,900,915,930,940,950,960' '68,69,70,71,72,73,74,75,76,77' `
        '0.08,0.08,0.07,0.06,0.05,0.04,0.035,0.03,0.03,0.03' '0.06,0.06,0.05,0.05,0.04,0.04,0.035,0.03,0.03,0.03' `
        '-0.02,0.01,0.05,0.08,0.09,0.095,0.095,0.093,0.091,0.090' '0.04,0.055,0.07,0.08,0.085,0.085,0.085,0.085,0.085,0.085' `
        '0.18,0.18,0.178,0.175,0.175,0.173,0.170,0.168,0.165,0.165' '-0.019,-0.018,-0.017,-0.016,-0.015,-0.015,-0.015,-0.015,-0.015,-0.015' `
        '0.0235,0.0225,0.0215,0.0205,0.020,0.020,0.020,0.020,0.020,0.020' '5000,4100,4000,4200,4300,4400,4500,4600,4700,4800' `
        '3000,500,-2500,-2000,-1000,-500,-300,-200,-150,-100' '0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003,0.003' `
        '0.050,0.050,0.049,0.049,0.048,0.048,0.048,0.048,0.048,0.048' '0,0,0,0.05,0.10,0.15,0.18,0.21,0.21,0.21'),
    (New-O 'O2' 'Defense drag' 0.22 0.0275 `
        '670,750,830,860,880,895,905,915,925,935' '68,69,70,71,72,73,74,75,76,77' `
        '0.08,0.08,0.07,0.06,0.05,0.04,0.035,0.03,0.03,0.0275' '0.06,0.06,0.05,0.05,0.04,0.04,0.035,0.03,0.03,0.0275' `
        '-0.02,0.01,0.05,0.08,0.085,0.09,0.09,0.088,0.085,0.083' '0.02,0.01,0.02,0.03,0.03,0.035,0.04,0.04,0.045,0.045' `
        '0.18,0.18,0.178,0.175,0.175,0.173,0.170,0.168,0.165,0.165' '-0.019,-0.018,-0.017,-0.016,-0.015,-0.015,-0.015,-0.015,-0.015,-0.015' `
        '0.0235,0.0225,0.0215,0.021,0.021,0.021,0.021,0.021,0.021,0.021' '5000,4100,4000,4200,4300,4400,4500,4600,4700,4800' `
        '3000,1000,-1500,-1000,-500,-250,-150,-100,-75,-50' '0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004' `
        '0.051,0.051,0.051,0.050,0.050,0.050,0.050,0.050,0.050,0.050' '0,0,0,0.05,0.10,0.15,0.18,0.21,0.21,0.21'),
    (New-O 'O3' 'Bottleneck plateau' 0.30 0.020 `
        '620,640,660,675,690,700,710,720,730,740' '67.5,68,68.5,69,69.5,70,70.5,71,71.5,72' `
        '0.05,0.05,0.04,0.04,0.035,0.03,0.03,0.025,0.025,0.020' '0.04,0.04,0.035,0.03,0.03,0.025,0.025,0.02,0.02,0.020' `
        '-0.04,-0.02,0,0.01,0.02,0.025,0.03,0.035,0.04,0.045' '0.03,0.04,0.05,0.055,0.06,0.06,0.065,0.065,0.065,0.065' `
        '0.175,0.17,0.168,0.165,0.163,0.162,0.160,0.160,0.160,0.160' '-0.019,-0.019,-0.019,-0.0185,-0.0185,-0.018,-0.018,-0.018,-0.018,-0.018' `
        '0.024,0.024,0.024,0.024,0.023,0.023,0.023,0.023,0.023,0.023' '5000,4200,4200,4300,4400,4500,4600,4700,4800,4900' `
        '2000,1500,1000,750,500,400,300,250,200,150' '0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004' `
        '0.052,0.053,0.054,0.055,0.056,0.057,0.058,0.058,0.058,0.058' '0,0,0,0,0.05,0.10,0.15,0.18,0.21,0.21'),
    (New-O 'O4' 'Quality relapse' 0.11 0.015 `
        '620,450,520,590,650,680,700,715,725,735' '67.5,66,66.5,67,68,69,70,71,72,73' `
        '0.04,0.03,0.03,0.03,0.03,0.025,0.025,0.02,0.02,0.015' '0.03,-0.02,0.01,0.03,0.03,0.025,0.025,0.02,0.02,0.015' `
        '-0.04,-0.12,-0.08,-0.03,0,0.02,0.03,0.035,0.04,0.04' '0.03,0.03,0.04,0.05,0.055,0.06,0.06,0.06,0.06,0.06' `
        '0.175,0.17,0.165,0.165,0.163,0.162,0.160,0.160,0.160,0.160' '-0.020,-0.024,-0.023,-0.022,-0.021,-0.020,-0.020,-0.020,-0.020,-0.020' `
        '0.024,0.026,0.027,0.026,0.025,0.025,0.025,0.025,0.025,0.025' '4500,4200,4000,4100,4200,4300,4400,4500,4600,4700' `
        '2000,5000,3000,1000,0,-500,-500,-250,0,100' '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005' `
        '0.053,0.057,0.062,0.064,0.065,0.065,0.064,0.063,0.062,0.062' '0,0,0,0,0,0.05,0.10,0.15,0.18,0.21'),
    (New-O 'O5' 'Capital reset' 0.04 0 `
        '600,420,350' '66.5,65,64' '0.02,-0.05,-0.10' '0,-0.05,-0.10' `
        '-0.05,-0.12,-0.15' '0.01,-0.02,-0.05' '0.17,0.15,0.13' '-0.022,-0.028,-0.035' `
        '0.025,0.027,0.027' '3500,2500,1500' '2500,4000,3000' '0.01,0.01,0.01' `
        '0.060,0.085,0.110' '0,0,0' '1.0,0.9,0.0' $true)
)

function Factor([decimal]$Rate, [int]$N) {
    [decimal]$f = 1
    1..$N | ForEach-Object { $f *= (1 + $Rate) }
    return $f
}

function Calculate {
    param(
        [object]$O,
        [bool]$SubtractPreferredDividend,
        [bool]$StableTerminal,
        [bool]$PreFadeTerminal = $false,
        [bool]$ZeroBorrowing = $false
    )
    [int]$n = $O.Units.Count
    [decimal]$stubRevenue = $O.Units[0]*$O.UnitRevenue[0] + $BDS0*(1+$O.BDSGrowth[0]) + $BGS0*(1+$O.BGSGrowth[0])
    [decimal]$stubDA = $stubRevenue*$O.DAPct[0]
    [decimal]$stubOther = $stubRevenue*$O.OtherPct[0]
    [decimal]$stubNI = ($O.Capex[0]-$stubDA+$O.WC[0]+$stubOther)*$StubFraction
    [decimal]$stubShare = if ($O.FinancingShare) { $O.FinancingShare[0] } else { $L }
    [decimal]$debt = $Debt0 + $(if ($ZeroBorrowing) { 0 } else { $stubShare*$stubNI })
    [decimal]$ic = $IC0 + $stubNI
    [decimal]$fixed = $Fixed0 + ($O.Capex[0]-$stubDA)*$StubFraction
    [decimal]$nwc = $NWC0 + $O.WC[0]*$StubFraction
    [decimal]$otherCapital = $OtherCapital0 + $stubOther*$StubFraction
    [decimal]$bds = $BDS0
    [decimal]$bgs = $BGS0
    [decimal]$pvExplicit = 0
    [decimal]$maxBridgeError = 0
    [decimal]$maxBSError = 0
    $rows = @()
    for ($i=0; $i -lt $n; $i++) {
        [decimal]$bca = $O.Units[$i]*$O.UnitRevenue[$i]
        $bds *= (1+$O.BDSGrowth[$i])
        $bgs *= (1+$O.BGSGrowth[$i])
        [decimal]$revenue = $bca+$bds+$bgs
        [decimal]$ebit = $bca*$O.BCAMargin[$i]+$bds*$O.BDSMargin[$i]+$bgs*$O.BGSMargin[$i]+$revenue*$O.CorpMargin[$i]
        [decimal]$interest = $debt*$O.InterestRate[$i]
        [decimal]$pretax = $ebit-$interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax*$O.TaxRate[$i] } else { 0 }
        [decimal]$pref = if ($SubtractPreferredDividend -and $i -eq 0) { 318 } else { 0 }
        [decimal]$ni = $pretax-$tax-$pref
        [decimal]$da = $revenue*$O.DAPct[$i]
        [decimal]$other = $revenue*$O.OtherPct[$i]
        [decimal]$netInvest = $O.Capex[$i]-$da+$O.WC[$i]+$other
        [decimal]$financingShare = if ($O.FinancingShare) { $O.FinancingShare[$i] } else { $L }
        [decimal]$borrow = if ($ZeroBorrowing) { 0 } else { $financingShare*$netInvest }
        [decimal]$ownerCash = $ni+$da-$O.Capex[$i]-$O.WC[$i]-$other+$borrow
        [decimal]$bridgeAlternate = $ni-$netInvest+$borrow
        [decimal]$bridgeError = [math]::Abs([double]($ownerCash-$bridgeAlternate))
        if ($bridgeError -gt $maxBridgeError) { $maxBridgeError = [decimal]$bridgeError }
        $debt += $borrow
        $ic += $netInvest
        $fixed += $O.Capex[$i]-$da
        $nwc += $O.WC[$i]
        $otherCapital += $other
        [decimal]$bsError = [math]::Abs([double]($ic-$fixed-$nwc-$otherCapital))
        if ($bsError -gt $maxBSError) { $maxBSError = [decimal]$bsError }
        $pvExplicit += $ownerCash/(Factor $R ($i+1))
        $rows += [pscustomobject]@{Revenue=$revenue; EBIT=$ebit; DA=$da; Capex=$O.Capex[$i]; WC=$O.WC[$i]; Other=$other; NI=$ni; NetInvest=$netInvest; Borrow=$borrow; OwnerCash=$ownerCash; Debt=$debt; IC=$ic; NWC=$nwc}
    }
    [decimal]$pvTerminal = 0
    [decimal]$terminalValue = 0
    $terminal = $null
    if (-not $O.Reset) {
        $last = $rows[-1]
        [int]$idx = if ($PreFadeTerminal) { 4 } else { $n-1 }
        $basis = $rows[$idx]
        [decimal]$terminalRevenue = $last.Revenue*(1+$O.G)
        [decimal]$ebitMargin = $basis.EBIT/$basis.Revenue
        [decimal]$daPct = $basis.DA/$basis.Revenue
        [decimal]$capexPct = $basis.Capex/$basis.Revenue
        [decimal]$otherPct = $basis.Other/$basis.Revenue
        [decimal]$nwcRatio = $basis.NWC/$basis.Revenue
        [decimal]$ebit = $terminalRevenue*$ebitMargin
        [decimal]$interest = $last.Debt*$O.InterestRate[-1]
        [decimal]$pretax = $ebit-$interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax*0.21 } else { 0 }
        [decimal]$ni = $pretax-$tax
        [decimal]$da = $terminalRevenue*$daPct
        [decimal]$wc = $nwcRatio*($terminalRevenue-$last.Revenue)
        [decimal]$other = $terminalRevenue*$otherPct
        [decimal]$capex
        [decimal]$netInvest
        if ($StableTerminal -and -not $PreFadeTerminal) {
            # A perpetual steady state requires invested capital to grow at g.
            $netInvest = $O.G*$last.IC
            $capex = $netInvest+$da-$wc-$other
        } else {
            $capex = $terminalRevenue*$capexPct
            $netInvest = $capex-$da+$wc+$other
        }
        [decimal]$borrow = if ($ZeroBorrowing) { 0 } else { $L*$netInvest }
        [decimal]$ownerCash = $ni-$netInvest+$borrow
        [decimal]$nopat = $ebit*(1-0.21)
        [decimal]$reinvestmentRate = $netInvest/$nopat
        [decimal]$ronc = $O.G/$reinvestmentRate
        [decimal]$bsReturn = $nopat/$last.IC
        $terminalValue = $ownerCash/($R-$O.G)
        $pvTerminal = $terminalValue/(Factor $R $n)
        $terminal = [pscustomobject]@{Revenue=$terminalRevenue; DA=$da; Capex=$capex; WC=$wc; Other=$other; NetInvest=$netInvest; Borrow=$borrow; OwnerCash=$ownerCash; NOPAT=$nopat; ReinvestmentRate=$reinvestmentRate; RONC=$ronc; BSReturn=$bsReturn; IC=$last.IC; Debt=$last.Debt}
    }
    [decimal]$unfloored = $ExcessAssets+$pvExplicit+$pvTerminal
    [decimal]$value = if ($unfloored -gt 0) { $unfloored/$Shares } else { 0 }
    return [pscustomobject]@{Value=$value; Unfloored=$unfloored; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; TerminalValue=$terminalValue; Rows=$rows; Terminal=$terminal; BridgeError=$maxBridgeError; BSError=$maxBSError}
}

# Independently rederive the research baseline from filed FY and nine-month inputs.
$TTM = [ordered]@{}
$TTM.Revenue = [decimal]89463 + 70965 - 65515
$TTM.CommonNI = [decimal]1890 + (-823) - (-6244)
$TTM.DA = [decimal]1953 + 1753 - 1417
$TTM.Capex = [decimal]2942 + 3040 - 1986
$TTM.WCInvestment = [decimal]776 + 42 - 2356
$TTM.SBC = [decimal]426 + 361 - 343
$TTM.OtherReinvestment = [decimal]1624
$TTM.NetBorrowing = [decimal]-11242
$TTM.OwnerCash = $TTM.CommonNI+$TTM.DA-$TTM.Capex-$TTM.WCInvestment-$TTM.OtherReinvestment+$TTM.NetBorrowing

Write-Output ('SELF_TEST={0}; R={1}; PROBABILITY_SUM={2}; IC0={3}; L={4}' -f $testPV,$R,(($Os | Measure-Object P -Sum).Sum),$IC0,$L)
Write-Output ('TTM revenue={0}; common_ni={1}; da={2}; capex={3}; wc_investment={4}; sbc={5}; other_reinvestment={6}; net_borrowing={7}; owner_cash={8}' -f $TTM.Revenue,$TTM.CommonNI,$TTM.DA,$TTM.Capex,$TTM.WCInvestment,$TTM.SBC,$TTM.OtherReinvestment,$TTM.NetBorrowing,$TTM.OwnerCash)
Write-Output '|ID|Modeled|Preferred fixed|Terminal fixed too|R1 effect|R2 effect|Combined effect|Unfloored corrected|Max bridge error|Max BS error|'
Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
[decimal]$weightedModeled=0
[decimal]$weightedPref=0
[decimal]$weightedCorrected=0
$Results=@()
foreach ($o in $Os) {
    $modeled=Calculate $o $true $false
    $pref=Calculate $o $false $false
    $corrected=Calculate $o $false $true
    $prefade=if($o.Reset){$null}else{Calculate $o $true $false $true}
    $zeroBorrow=Calculate $o $false $true $false $true
    $weightedModeled += $o.P*$modeled.Value
    $weightedPref += $o.P*$pref.Value
    $weightedCorrected += $o.P*$corrected.Value
    $Results += [pscustomobject]@{O=$o;Modeled=$modeled;Pref=$pref;Corrected=$corrected;PreFade=$prefade;ZeroBorrow=$zeroBorrow}
    Write-Output ('|{0}|{1:N6}|{2:N6}|{3:N6}|{4:N6}|{5:N6}|{6:N6}|{7:N3}|{8}|{9}|' -f $o.Id,$modeled.Value,$pref.Value,$corrected.Value,($pref.Value-$modeled.Value),($corrected.Value-$pref.Value),($corrected.Value-$modeled.Value),$corrected.Unfloored,$corrected.BridgeError,$corrected.BSError)
}
Write-Output ('WEIGHTED modeled={0:N8}; preferred_fixed={1:N8}; corrected={2:N8}; R1_effect={3:N8}; R2_effect={4:N8}; total_effect={5:N8}' -f $weightedModeled,$weightedPref,$weightedCorrected,($weightedPref-$weightedModeled),($weightedCorrected-$weightedPref),($weightedCorrected-$weightedModeled))
Write-Output '|ID|Corrected value|Corrected zero-borrowing value|No-new-borrowing effect|'
Write-Output '|---|---:|---:|---:|'
[decimal]$weightedZeroBorrow=0
foreach($r0 in $Results){
    $weightedZeroBorrow += $r0.O.P*$r0.ZeroBorrow.Value
    Write-Output ('|{0}|{1:N6}|{2:N6}|{3:N6}|' -f $r0.O.Id,$r0.Corrected.Value,$r0.ZeroBorrow.Value,($r0.ZeroBorrow.Value-$r0.Corrected.Value))
}
Write-Output ('ZERO_BORROW weighted_value={0:N8}; weighted_effect={1:N8}' -f $weightedZeroBorrow,($weightedZeroBorrow-$weightedCorrected))
Write-Output '|ID|Old terminal net invest|Required g x IC|Old/required difference|Corrected terminal capex|Corrected terminal borrowing|Corrected terminal RONC|Corrected BS return|Modeled pre-fade value|'
Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach($r0 in $Results | Where-Object {-not $_.O.Reset}){
    $old=$r0.Pref.Terminal
    $new=$r0.Corrected.Terminal
    Write-Output ('|{0}|{1:N3}|{2:N3}|{3:N3}|{4:N3}|{5:N3}|{6:P4}|{7:P4}|{8:N6}|' -f $r0.O.Id,$old.NetInvest,$new.NetInvest,($old.NetInvest-$new.NetInvest),$new.Capex,$new.Borrow,$new.RONC,$new.BSReturn,$r0.PreFade.Value)
}

# Period-one run-rate checks from Q3 2026, with the HRL gain removed from EBIT.
[decimal]$runRevenue=24188*4
[decimal]$runEBIT=(354-252)*4
[decimal]$runDA=(1753-1169)*4
[decimal]$runCapex=1032*4
Write-Output '|ID|P1 revenue|Revenue vs run rate|P1 EBIT margin|P1 D&A|D&A vs run rate|P1 capex|Capex vs run rate|Capex vs $5bn target|'
Write-Output '|---|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach($r0 in $Results){
    $p1=$r0.Corrected.Rows[0]
    Write-Output ('|{0}|{1:N3}|{2:P3}|{3:P3}|{4:N3}|{5:P3}|{6:N3}|{7:P3}|{8:P3}|' -f $r0.O.Id,$p1.Revenue,($p1.Revenue/$runRevenue-1),($p1.EBIT/$p1.Revenue),$p1.DA,($p1.DA/$runDA-1),$p1.Capex,($p1.Capex/$runCapex-1),($p1.Capex/5000-1))
}

[decimal]$oneBillionPerShare=1000/$Shares
[decimal]$oneBillionWeighted=$oneBillionPerShare*(1-($Os|Where-Object Id -eq 'O5').P)
Write-Output ('EXCESS_ASSET_SENSITIVITY per_operating_outcome={0:N8}; probability_weighted_if_O5_floor_holds={1:N8}' -f $oneBillionPerShare,$oneBillionWeighted)

Write-Output '|ID|Period-10 BCA operating income|Period-10 BGS operating income|BCA plus BGS / consolidated EBIT|'
Write-Output '|---|---:|---:|---:|'
foreach($o in $Os | Where-Object {$_.Id -in @('O1','O2')}){
    [decimal]$bgs=$BGS0
    for($i=0;$i -lt $o.BGSGrowth.Count;$i++){ $bgs *= (1+$o.BGSGrowth[$i]) }
    [decimal]$bca=$o.Units[-1]*$o.UnitRevenue[-1]
    [decimal]$bcaOI=$bca*$o.BCAMargin[-1]
    [decimal]$bgsOI=$bgs*$o.BGSMargin[-1]
    $result=$Results | Where-Object {$_.O.Id -eq $o.Id}
    [decimal]$ebit=$result.Corrected.Rows[-1].EBIT
    Write-Output ('|{0}|{1:N3}|{2:N3}|{3:P3}|' -f $o.Id,$bcaOI,$bgsOI,(($bcaOI+$bgsOI)/$ebit))
}
Write-Output '|ID|Probability|Corrected value|Weighted contribution|'
Write-Output '|---|---:|---:|---:|'
foreach($r0 in $Results){
    Write-Output ('|{0}|{1:P2}|{2:N6}|{3:N6}|' -f $r0.O.Id,$r0.O.P,$r0.Corrected.Value,($r0.O.P*$r0.Corrected.Value))
}
$o4Result=$Results | Where-Object {$_.O.Id -eq 'O4'}
Write-Output ('O4_NO_BORROW_WEIGHTED_BOUND={0:N8}' -f ($o4Result.O.P*($o4Result.ZeroBorrow.Value-$o4Result.Corrected.Value)))
Write-Output '|ID|Corrected explicit PV|Corrected terminal value at T10|Corrected terminal PV|Excess assets|Corrected unfloored equity|'
Write-Output '|---|---:|---:|---:|---:|---:|'
foreach($r0 in $Results){
    Write-Output ('|{0}|{1:N3}|{2:N3}|{3:N3}|{4:N3}|{5:N3}|' -f $r0.O.Id,$r0.Corrected.PVExplicit,$r0.Corrected.TerminalValue,$r0.Corrected.PVTerminal,$ExcessAssets,$r0.Corrected.Unfloored)
}
