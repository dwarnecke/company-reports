# TSLA refute-stage independent audit and corrected valuation
# Units: USD millions except per-share amounts and operating drivers.
# This script does not import or call the model-stage script.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Required decimal-arithmetic check.
[decimal]$known = 1
1..2 | ForEach-Object { $known *= [decimal]1.10 }
if ([decimal]100 * $known -ne [decimal]121) { throw 'Decimal arithmetic test failed.' }

function Decimals([string]$Text) {
    return @($Text.Split(',') | ForEach-Object { [decimal]$_.Trim() })
}

function Discount-Factor([decimal]$Rate, [int]$Period) {
    [decimal]$factor = 1
    1..$Period | ForEach-Object { $factor *= ([decimal]1 + $Rate) }
    return $factor
}

# Rate, capital structure and valuation inputs independently transcribed from
# the sources and the research/model documents.
[decimal]$treasury = [decimal]0.0498
[decimal]$erp = [decimal]0.0441
[decimal]$r = $treasury + $erp
[decimal]$g = [decimal]0.0300
[decimal]$shares = [decimal]3541
[decimal]$excessAssets = [decimal]39043
[decimal]$totalAssets = [decimal]157517
[decimal]$totalLiabilities = [decimal]67628
[decimal]$financialDebt = [decimal]5968
[decimal]$investedCapital = ($totalAssets - $excessAssets) - ($totalLiabilities - $financialDebt)
[decimal]$L = $financialDebt / $investedCapital
[decimal]$openingPPE = [decimal](4047 + 4453 + 50591 + 6555)
[decimal]$openingNWC = [decimal](4636 + 14092 + 6227 - 17239 - 17205 - 4661)
[decimal]$otherCapital = $investedCapital - $openingPPE - $openingNWC
[decimal]$wcRate = [decimal]0.02
[decimal]$nciRate = [decimal]0.0005

# Operating-funding cost estimate: current principal times the midpoint of the
# filed contractual coupon ranges, plus finance leases at Tesla's latest filed
# 4.7% weighted-average discount rate. These costs sit below GAAP operating
# income but must remain in operating margin when their balances are classified
# as operating funding under the analytical policy.
[decimal]$autoABS = [decimal]2665
[decimal]$energyABS = [decimal]651
[decimal]$financeLeases = [decimal]256
[decimal]$autoABSMidRate = ([decimal]0.0303 + [decimal]0.0582) / [decimal]2
[decimal]$energyABSMidRate = ([decimal]0.0508 + [decimal]0.0635) / [decimal]2
[decimal]$financeLeaseRate = [decimal]0.047
[decimal]$autoABSCost = $autoABS*$autoABSMidRate
[decimal]$energyABSCost = $energyABS*$energyABSMidRate
[decimal]$financeLeaseCost = $financeLeases*$financeLeaseRate
[decimal]$operatingFundingCost = $autoABSCost+$energyABSCost+$financeLeaseCost

# TTM baseline: FY2025 + 9M26 - 9M25. Working-capital entries are cash-flow
# effects; investment is the negative of the summed cash effect.
$fy = [ordered]@{Revenue=[decimal]94827;NI=[decimal]3794;DA=[decimal]6148;Capex=[decimal]8527;SBC=[decimal]2825;AR=[decimal]-261;Inv=[decimal]-630;Lease=[decimal]-25;Other=[decimal]-3181;AP=[decimal]4376;Deferred=[decimal]363;Issued=[decimal]5586;Repaid=[decimal]5546}
$cy = [ordered]@{Revenue=[decimal]78669;NI=[decimal]2378;DA=[decimal]5061;Capex=[decimal]13014;SBC=[decimal]3346;AR=[decimal]-188;Inv=[decimal]-1976;Lease=[decimal]300;Other=[decimal]-2846;AP=[decimal]7332;Deferred=[decimal]1746;Issued=[decimal]5834;Repaid=[decimal]4954}
$py = [ordered]@{Revenue=[decimal]69926;NI=[decimal]2954;DA=[decimal]4505;Capex=[decimal]6134;SBC=[decimal]1871;AR=[decimal]-306;Inv=[decimal]-416;Lease=[decimal]54;Other=[decimal]-2280;AP=[decimal]2979;Deferred=[decimal]825;Issued=[decimal]4232;Repaid=[decimal]4798}
function WC-Cash($x) { [decimal]($x.AR+$x.Inv+$x.Lease+$x.Other+$x.AP+$x.Deferred) }
[decimal]$fyWCInv = -(WC-Cash ([pscustomobject]$fy))
[decimal]$cyWCInv = -(WC-Cash ([pscustomobject]$cy))
[decimal]$pyWCInv = -(WC-Cash ([pscustomobject]$py))
$baseline = @(
    [pscustomobject]@{Line='Revenue';FY=$fy.Revenue;CY=$cy.Revenue;PY=$py.Revenue;TTM=[decimal]($fy.Revenue+$cy.Revenue-$py.Revenue)},
    [pscustomobject]@{Line='Common net income';FY=$fy.NI;CY=$cy.NI;PY=$py.NI;TTM=[decimal]($fy.NI+$cy.NI-$py.NI)},
    [pscustomobject]@{Line='D&A and impairment';FY=$fy.DA;CY=$cy.DA;PY=$py.DA;TTM=[decimal]($fy.DA+$cy.DA-$py.DA)},
    [pscustomobject]@{Line='Capex';FY=$fy.Capex;CY=$cy.Capex;PY=$py.Capex;TTM=[decimal]($fy.Capex+$cy.Capex-$py.Capex)},
    [pscustomobject]@{Line='Working-capital investment';FY=$fyWCInv;CY=$cyWCInv;PY=$pyWCInv;TTM=[decimal]($fyWCInv+$cyWCInv-$pyWCInv)},
    [pscustomobject]@{Line='SBC expense';FY=$fy.SBC;CY=$cy.SBC;PY=$py.SBC;TTM=[decimal]($fy.SBC+$cy.SBC-$py.SBC)},
    [pscustomobject]@{Line='Net borrowing';FY=[decimal]($fy.Issued-$fy.Repaid);CY=[decimal]($cy.Issued-$cy.Repaid);PY=[decimal]($py.Issued-$py.Repaid);TTM=[decimal](($fy.Issued-$fy.Repaid)+($cy.Issued-$cy.Repaid)-($py.Issued-$py.Repaid))}
)
[decimal]$ttmOwnerCash = $baseline[1].TTM + $baseline[2].TTM - $baseline[3].TTM - $baseline[4].TTM + $baseline[6].TTM

function New-Outcome {
    param(
        [string]$ID,[string]$Name,[decimal]$Probability,
        [string]$Deliveries,[string]$AutoRPV,[string]$Services,[string]$EnergyGWh,[string]$EnergyRPGWh,
        [string]$AutonomyMiles,[string]$AutonomyPrice,[string]$RobotUnits,[string]$RobotASP,
        [string]$Margins,[string]$DA,[string]$Capex,[decimal]$SettledMinimum
    )
    [pscustomobject]@{
        ID=$ID;Name=$Name;Probability=$Probability;Deliveries=Decimals $Deliveries;AutoRPV=Decimals $AutoRPV
        Services=Decimals $Services;EnergyGWh=Decimals $EnergyGWh;EnergyRPGWh=Decimals $EnergyRPGWh
        AutonomyMiles=Decimals $AutonomyMiles;AutonomyPrice=Decimals $AutonomyPrice
        RobotUnits=Decimals $RobotUnits;RobotASP=Decimals $RobotASP;Margins=Decimals $Margins
        DA=Decimals $DA;Capex=Decimals $Capex;SettledMinimum=$SettledMinimum
    }
}

$O1 = New-Outcome 'O1' 'SpaceX combination' 0.15 `
 '1.80,1.85,1.90,1.95,2.00,2.10,2.20,2.30,2.40,2.50' '42.8,42.5,42.2,42.0,41.8,41.5,41.2,40.8,40.4,40.0' `
 '17500,19000,20500,22200,24000,26000,28000,30000,32000,34000' '62,80,100,120,145,170,195,220,245,270' '235,230,225,220,212,205,198,191,185,180' `
 '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' `
 '0.025,0.040,0.055,0.070,0.085,0.095,0.100,0.100,0.095,0.090' '0.070,0.075,0.075,0.070,0.065,0.060,0.055,0.052,0.050,0.050' '0.180,0.150,0.125,0.100,0.085,0.075,0.070,0.068,0.070,0.071' 0
$O2 = New-Outcome 'O2' 'Autonomy network' 0.23 `
 '1.85,2.00,2.20,2.40,2.55,2.65,2.75,2.85,2.95,3.00' '43.0,42.8,42.5,42.2,41.8,41.4,41.0,40.5,40.0,39.5' `
 '18500,21000,24000,27000,30000,33000,36000,39000,42000,44000' '60,72,85,100,118,136,155,175,195,210' '235,230,225,220,213,207,201,195,190,185' `
 '0.4,2,6,15,30,50,75,100,125,136' '0.85,0.82,0.80,0.78,0.76,0.74,0.73,0.72,0.71,0.70' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' `
 '0.025,0.050,0.090,0.130,0.170,0.200,0.210,0.200,0.185,0.170' '0.070,0.080,0.085,0.080,0.070,0.060,0.052,0.048,0.047,0.047' '0.180,0.160,0.140,0.120,0.105,0.090,0.080,0.075,0.080,0.087' 0.125
$O3 = New-Outcome 'O3' 'Robot labor' 0.05 `
 '1.82,1.95,2.10,2.25,2.40,2.55,2.70,2.80,2.90,3.00' '42.8,42.5,42.2,41.9,41.6,41.3,41.0,40.7,40.3,40.0' `
 '18000,20000,22000,24500,27000,30000,33000,36000,39000,42000' '60,72,85,100,118,138,158,178,198,218' '235,230,225,220,214,208,202,196,190,185' `
 '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' '10,75,250,600,1200,2000,3000,4000,5000,5500' '30,29,28,27,26,25,24,23,22,21' `
 '0.020,0.030,0.055,0.090,0.130,0.160,0.170,0.160,0.145,0.130' '0.070,0.080,0.080,0.075,0.070,0.060,0.052,0.049,0.048,0.048' '0.180,0.160,0.140,0.120,0.105,0.090,0.080,0.075,0.078,0.079' 0.080
$O4 = New-Outcome 'O4' 'Vehicle revival' 0.17 `
 '2.00,2.30,2.70,3.10,3.50,3.90,4.30,4.60,4.90,5.10' '43.0,42.5,42.0,41.5,41.0,40.6,40.2,39.8,39.4,39.0' `
 '17800,19500,21500,24000,27000,30000,33500,37000,40500,43500' '58,68,80,92,105,120,135,150,165,178' '235,230,225,220,214,208,202,196,190,185' `
 '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' `
 '0.035,0.050,0.065,0.080,0.095,0.105,0.105,0.100,0.092,0.085' '0.070,0.075,0.075,0.070,0.065,0.060,0.055,0.050,0.048,0.048' '0.150,0.130,0.110,0.095,0.080,0.070,0.065,0.064,0.066,0.068' 0.050
$O5 = New-Outcome 'O5' 'Energy engine' 0.25 `
 '1.80,1.85,1.90,1.95,2.00,2.10,2.20,2.30,2.40,2.50' '42.8,42.5,42.2,42.0,41.8,41.5,41.2,40.8,40.4,40.0' `
 '17500,19000,20500,22200,24000,26000,28000,30000,32000,34000' '62,80,100,120,145,170,195,220,245,270' '235,230,225,220,212,205,198,191,185,180' `
 '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' `
 '0.025,0.040,0.055,0.070,0.085,0.095,0.100,0.100,0.095,0.090' '0.070,0.075,0.075,0.070,0.065,0.060,0.055,0.052,0.050,0.050' '0.180,0.150,0.125,0.100,0.085,0.075,0.070,0.068,0.070,0.071' 0.051
$O6 = New-Outcome 'O6' 'Commodity squeeze' 0.12 `
 '1.60,1.45,1.40,1.45,1.55,1.65,1.75,1.85,1.95,2.03' '40.0,38.5,37.5,37.0,36.8,36.7,36.5,36.3,36.2,36.0' `
 '16000,15500,15500,16000,16800,17800,19000,20200,21500,22500' '55,58,62,68,75,82,90,98,106,113' '225,215,205,198,192,188,184,180,177,175' `
 '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' `
 '-0.030,-0.020,-0.010,0.000,0.010,0.020,0.0275,0.0325,0.0325,0.030' '0.070,0.075,0.075,0.070,0.065,0.060,0.055,0.050,0.045,0.043' '0.160,0.120,0.090,0.075,0.065,0.060,0.055,0.052,0.050,0.050' 0
$paths = @($O1,$O2,$O3,$O4,$O5,$O6)

function Revenue-For($Path,[int]$i) {
    [decimal]$auto = $Path.Deliveries[$i]*$Path.AutoRPV[$i]*[decimal]1000
    [decimal]$energy = $Path.EnergyGWh[$i]*$Path.EnergyRPGWh[$i]
    [decimal]$autonomy = $Path.AutonomyMiles[$i]*$Path.AutonomyPrice[$i]*[decimal]1000
    [decimal]$robots = $Path.RobotUnits[$i]*$Path.RobotASP[$i]
    return $auto+$Path.Services[$i]+$energy+$autonomy+$robots
}

function Run-DCF {
    param($Path,[bool]$IncludeOperatingFundingCost,[bool]$EnforceOutcomeMargin,[decimal]$DiscountRate=$r)
    [decimal]$priorRevenue=103570
    [decimal]$debt=$financialDebt
    [decimal]$ppe=$openingPPE
    [decimal]$nwc=$openingNWC
    [decimal]$pv=0
    $rows=@()

    # The financing path is independent of earnings, so solve the effective
    # operating margin required by each settled-year owner-cash floor before
    # the DCF loop. The backward pass prevents the terminal margin from rising.
    [decimal[]]$settledEffectiveMargins=@(0,0,0,0,0,0,0,0,0,0)
    if($EnforceOutcomeMargin -and $Path.SettledMinimum -gt 0) {
        [decimal]$testPriorRevenue=103570
        [decimal]$testDebt=$financialDebt
        for($j=0;$j -lt 10;$j++) {
            [decimal]$testRevenue=Revenue-For $Path $j
            [decimal]$testDA=$testRevenue*$Path.DA[$j]
            [decimal]$testCapex=$testRevenue*$Path.Capex[$j]
            [decimal]$testWC=($testRevenue-$testPriorRevenue)*$wcRate
            [decimal]$testInvestment=$testCapex-$testDA+$testWC
            [decimal]$testBorrow=$L*$testInvestment
            [decimal]$testRate=if($j -eq 0){0.021}elseif($j -eq 1){0.045}else{0.050}
            [decimal]$testInterest=$testDebt*$testRate
            if($j -ge 7) {
                [decimal]$testNCI=$testRevenue*$nciRate
                [decimal]$targetOCF=$testRevenue*$Path.SettledMinimum
                [decimal]$requiredNI=$targetOCF-$testDA+$testCapex+$testWC-$testBorrow
                [decimal]$requiredPretax=($requiredNI+$testNCI)/[decimal]0.75
                [decimal]$requiredEffectiveMargin=($requiredPretax+$testInterest)/$testRevenue
                [decimal]$baseEffectiveMargin=$Path.Margins[$j]
                if($IncludeOperatingFundingCost){$baseEffectiveMargin-=$operatingFundingCost/$testRevenue}
                $settledEffectiveMargins[$j]=if($baseEffectiveMargin -gt $requiredEffectiveMargin){$baseEffectiveMargin}else{$requiredEffectiveMargin}
            }
            $testDebt+=$testBorrow
            $testPriorRevenue=$testRevenue
        }
        for($j=8;$j -ge 7;$j--) {
            if($settledEffectiveMargins[$j] -lt $settledEffectiveMargins[$j+1]) {
                $settledEffectiveMargins[$j]=$settledEffectiveMargins[$j+1]
            }
        }
    }

    for($i=0;$i -lt 10;$i++) {
        [decimal]$revenue=Revenue-For $Path $i
        [decimal]$rate=if($i -eq 0){0.021}elseif($i -eq 1){0.045}else{0.050}
        [decimal]$interest=$debt*$rate
        [decimal]$da=$revenue*$Path.DA[$i]
        [decimal]$capex=$revenue*$Path.Capex[$i]
        [decimal]$wc=($revenue-$priorRevenue)*$wcRate
        [decimal]$investment=$capex-$da+$wc
        [decimal]$borrow=$L*$investment
        [decimal]$fundingCost=if($IncludeOperatingFundingCost){$operatingFundingCost}else{0}
        [decimal]$margin=$Path.Margins[$i]
        [decimal]$nci=$revenue*$nciRate

        # Raise only the margin required by the outcome floor, after operating-
        # funding cost and subject to the non-rising settled fade above.
        if($EnforceOutcomeMargin -and $Path.SettledMinimum -gt 0 -and $i -ge 7) {
            $margin=$settledEffectiveMargins[$i]+$fundingCost/$revenue
        }

        [decimal]$effectiveOI=$revenue*$margin-$fundingCost
        [decimal]$pretax=$effectiveOI-$interest
        [decimal]$tax=if($pretax -gt 0){$pretax*[decimal]0.25}else{0}
        if($pretax -le 0){$nci=0}
        [decimal]$ni=$pretax-$tax-$nci
        [decimal]$ocf=$ni+$da-$capex-$wc+$borrow
        [decimal]$periodPV=$ocf/(Discount-Factor $DiscountRate ($i+1))
        $pv+=$periodPV
        $ppe+=$capex-$da
        $nwc+=$wc
        [decimal]$ic=$ppe+$nwc+$otherCapital
        $debt+=$borrow
        [decimal]$equity=$ic-$debt
        [decimal]$bsError=$ic-($debt+$equity)
        $rows += [pscustomobject]@{Period=$i+1;Revenue=$revenue;Margin=$margin;EffectiveMargin=$effectiveOI/$revenue;EffectiveOI=$effectiveOI;Interest=$interest;Tax=$tax;NI=$ni;DA=$da;Capex=$capex;WC=$wc;Investment=$investment;Borrow=$borrow;OCF=$ocf;OwnerMargin=$ocf/$revenue;IC=$ic;Debt=$debt;Equity=$equity;BSError=$bsError;PV=$periodPV}
        $priorRevenue=$revenue
    }
    $last=$rows[-1]
    [decimal]$terminalRevenue=$last.Revenue*([decimal]1+$g)
    # Hold the period-10 effective operating margin in the terminal year; the
    # fixed operating-funding cost is already included in that margin.
    [decimal]$terminalEffectiveOI=$terminalRevenue*$last.EffectiveMargin
    [decimal]$terminalNOPAT=$terminalEffectiveOI*([decimal]1-[decimal]0.25)
    [decimal]$terminalReinvestmentRate=$g/$r
    [decimal]$terminalInvestment=$terminalNOPAT*$terminalReinvestmentRate
    [decimal]$terminalWC=($terminalRevenue-$last.Revenue)*$wcRate
    [decimal]$terminalDA=$terminalRevenue*$Path.DA[9]
    [decimal]$terminalCapex=$terminalDA+$terminalInvestment-$terminalWC
    [decimal]$terminalBorrow=$L*$terminalInvestment
    [decimal]$terminalInterest=$last.Debt*[decimal]0.05
    [decimal]$terminalPretax=$terminalEffectiveOI-$terminalInterest
    [decimal]$terminalTax=if($terminalPretax -gt 0){$terminalPretax*[decimal]0.25}else{0}
    [decimal]$terminalNCI=if($terminalPretax -gt 0){$terminalRevenue*$nciRate}else{0}
    [decimal]$terminalNI=$terminalPretax-$terminalTax-$terminalNCI
    [decimal]$terminalOCF=$terminalNI+$terminalDA-$terminalCapex-$terminalWC+$terminalBorrow
    [decimal]$tv=$terminalOCF/($DiscountRate-$g)
    [decimal]$pvTerminal=$tv/(Discount-Factor $DiscountRate 10)
    [decimal]$equityValue=$pv+$pvTerminal+$excessAssets
    [decimal]$perShare=$equityValue/$shares
    [decimal]$nextNOPAT=$terminalNOPAT*([decimal]1+$g)
    [decimal]$bsRONIC=($nextNOPAT-$terminalNOPAT)/$terminalInvestment
    [pscustomobject]@{ID=$Path.ID;Rows=$rows;PVExplicit=$pv;TerminalRevenue=$terminalRevenue;TerminalMargin=$terminalEffectiveOI/$terminalRevenue;TerminalNOPAT=$terminalNOPAT;TerminalInvestment=$terminalInvestment;TerminalReinvestmentRate=$terminalReinvestmentRate;TerminalRONIC=$g/$terminalReinvestmentRate;BSRONIC=$bsRONIC;TerminalDA=$terminalDA;TerminalCapex=$terminalCapex;TerminalWC=$terminalWC;TerminalOCF=$terminalOCF;TV=$tv;PVTerminal=$pvTerminal;EquityValue=$equityValue;PerShare=$perShare}
}

function Run-O7([bool]$IncludeOperatingFundingCost) {
    [decimal[]]$rev=Decimals '85000,70000,50000'
    [decimal[]]$margins=Decimals '-0.08,-0.15,-0.20'
    [decimal[]]$da=Decimals '6000,5000,3500'
    [decimal[]]$capex=Decimals '25000,15000,8000'
    [decimal[]]$wc=Decimals '-371,-300,-400'
    [decimal[]]$borrow=Decimals '-3000,-2000,-968'
    [decimal]$debt=$financialDebt
    [decimal]$pv=0
    for($i=0;$i -lt 3;$i++) {
        [decimal]$fundingCost=if($IncludeOperatingFundingCost){$operatingFundingCost}else{0}
        [decimal]$oi=$rev[$i]*$margins[$i]-$fundingCost
        [decimal]$interest=$debt*[decimal]0.05
        [decimal]$ni=$oi-$interest
        [decimal]$ocf=$ni+$da[$i]-$capex[$i]-$wc[$i]+$borrow[$i]
        $pv+=$ocf/(Discount-Factor $r ($i+1))
        $debt+=$borrow[$i]
    }
    [decimal]$unfloored=($pv+$excessAssets)/$shares
    [pscustomobject]@{PVExplicit=$pv;Unfloored=$unfloored;PerShare=if($unfloored -lt 0){[decimal]0}else{$unfloored}}
}

$audit=@()
foreach($p in $paths) {
    $modeled=Run-DCF $p $false $false
    $cost=Run-DCF $p $true $false
    $final=Run-DCF $p $true $true
    $audit += [pscustomobject]@{ID=$p.ID;Name=$p.Name;Probability=$p.Probability;Modeled=$modeled;CostCorrected=$cost;Final=$final;R2Effect=$cost.PerShare-$modeled.PerShare;R1Effect=$final.PerShare-$cost.PerShare}
}
$o7Modeled=Run-O7 $false
$o7Final=Run-O7 $true

[decimal]$probabilitySum=($paths|ForEach-Object{$_.Probability}|Measure-Object -Sum).Sum+[decimal]0.03
if([math]::Abs([double]($probabilitySum-[decimal]1)) -gt 0.000000001){throw "Probability total $probabilitySum"}
[decimal]$weightedModeled=0
[decimal]$weightedCost=0
[decimal]$weightedFinal=0
foreach($a in $audit){
    $weightedModeled+=$a.Probability*$a.Modeled.PerShare
    $weightedCost+=$a.Probability*$a.CostCorrected.PerShare
    $weightedFinal+=$a.Probability*$a.Final.PerShare
}
$weightedModeled+=[decimal]0.03*$o7Modeled.PerShare
$weightedCost+=[decimal]0.03*$o7Final.PerShare
$weightedFinal+=[decimal]0.03*$o7Final.PerShare

# Independent pre-fade values reproduced by a separate compact schedule using
# period-5 revenue growth and period-5 accounting ratios for periods 6-10.
function PreFade-Value($Path) {
    $base=Run-DCF $Path $false $false
    [decimal]$heldGrowth=$base.Rows[4].Revenue/$base.Rows[3].Revenue-[decimal]1
    [decimal]$priorRevenue=103570
    [decimal]$revenue=0
    [decimal]$debt=$financialDebt
    [decimal]$pv=0
    for($i=0;$i -lt 10;$i++) {
        $revenue=if($i -lt 5){$base.Rows[$i].Revenue}else{$priorRevenue*([decimal]1+$heldGrowth)}
        [decimal]$margin=if($i -lt 5){$Path.Margins[$i]}else{$Path.Margins[4]}
        [decimal]$daRatio=if($i -lt 5){$Path.DA[$i]}else{$Path.DA[4]}
        [decimal]$cxRatio=if($i -lt 5){$Path.Capex[$i]}else{$Path.Capex[4]}
        [decimal]$interestRate=if($i -eq 0){0.021}elseif($i -eq 1){0.045}else{0.05}
        [decimal]$interest=$debt*$interestRate
        [decimal]$pretax=$revenue*$margin-$interest
        [decimal]$tax=if($pretax -gt 0){$pretax*0.25}else{0}
        [decimal]$nci=if($pretax -gt 0){$revenue*$nciRate}else{0}
        [decimal]$da=$revenue*$daRatio
        [decimal]$capex=$revenue*$cxRatio
        [decimal]$wc=($revenue-$priorRevenue)*$wcRate
        [decimal]$investment=$capex-$da+$wc
        [decimal]$borrow=$L*$investment
        [decimal]$ocf=$pretax-$tax-$nci+$da-$capex-$wc+$borrow
        $pv+=$ocf/(Discount-Factor $r ($i+1))
        $debt+=$borrow
        $priorRevenue=$revenue
    }
    [decimal]$terminalRevenue=$revenue*([decimal]1+$g)
    [decimal]$terminalPretax=$terminalRevenue*$Path.Margins[4]-$debt*[decimal]0.05
    [decimal]$terminalTax=if($terminalPretax -gt 0){$terminalPretax*[decimal]0.25}else{0}
    [decimal]$terminalNCI=if($terminalPretax -gt 0){$terminalRevenue*$nciRate}else{0}
    [decimal]$terminalDA=$terminalRevenue*$Path.DA[4]
    [decimal]$terminalCapex=$terminalRevenue*$Path.Capex[4]
    [decimal]$terminalWC=($terminalRevenue-$revenue)*$wcRate
    [decimal]$terminalInvestment=$terminalCapex-$terminalDA+$terminalWC
    [decimal]$terminalBorrow=$L*$terminalInvestment
    [decimal]$terminalOCF=$terminalPretax-$terminalTax-$terminalNCI+$terminalDA-$terminalCapex-$terminalWC+$terminalBorrow
    [decimal]$tv=$terminalOCF/($r-$g)
    return ($pv+$tv/(Discount-Factor $r 10)+$excessAssets)/$shares
}

Write-Output ('TEST 100*1.10*1.10={0:N2}' -f ([decimal]100*$known))
Write-Output ('RATE Treasury={0:P4} ERP={1:P4} r={2:P4}' -f $treasury,$erp,$r)
Write-Output ('CAPITAL assets={0:N0} liabilities={1:N0} excess={2:N0} financialDebt={3:N0} IC={4:N0} L={5:P6} PPE={6:N0} NWC={7:N0} other={8:N0}' -f $totalAssets,$totalLiabilities,$excessAssets,$financialDebt,$investedCapital,$L,$openingPPE,$openingNWC,$otherCapital)
Write-Output ('OPERATING_FUNDING_COST autoABS={0:N3} energyABS={1:N3} financeLeases={2:N3} total={3:N3}' -f $autoABSCost,$energyABSCost,$financeLeaseCost,$operatingFundingCost)
Write-Output 'TTM_BASELINE'
$baseline|Format-Table -AutoSize|Out-String -Width 180|Write-Output
Write-Output ('TTM_OWNER_CASH={0:N3}' -f $ttmOwnerCash)
Write-Output 'AUDIT_VALUES'
foreach($a in $audit) {
    $preFade=PreFade-Value ($paths|Where-Object ID -eq $a.ID)
    $pathForSensitivity=$paths|Where-Object ID -eq $a.ID
    $lowRate=Run-DCF $pathForSensitivity $false $false ($r-[decimal]0.01)
    $highRate=Run-DCF $pathForSensitivity $false $false ($r+[decimal]0.01)
    [decimal]$maxBSError=($a.Modeled.Rows|ForEach-Object{[math]::Abs([double]$_.BSError)}|Measure-Object -Maximum).Maximum
    Write-Output ('{0} modeled={1:N6} cost={2:N6} final={3:N6} R2={4:N6} R1={5:N6} explicitPV={6:N3} pvTerminal={7:N3} preFade={8:N6} lowRate={9:N6} highRate={10:N6} maxBSError={11:N9}' -f $a.ID,$a.Modeled.PerShare,$a.CostCorrected.PerShare,$a.Final.PerShare,$a.R2Effect,$a.R1Effect,$a.Modeled.PVExplicit,$a.Modeled.PVTerminal,$preFade,$lowRate.PerShare,$highRate.PerShare,$maxBSError)
    Write-Output ('  modeledOwnerMarginsY8Y9Y10={0:P4},{1:P4},{2:P4}; final={3:P4},{4:P4},{5:P4}; finalEffectiveOpMargins={6:P4},{7:P4},{8:P4}' -f $a.Modeled.Rows[7].OwnerMargin,$a.Modeled.Rows[8].OwnerMargin,$a.Modeled.Rows[9].OwnerMargin,$a.Final.Rows[7].OwnerMargin,$a.Final.Rows[8].OwnerMargin,$a.Final.Rows[9].OwnerMargin,$a.Final.Rows[7].EffectiveMargin,$a.Final.Rows[8].EffectiveMargin,$a.Final.Rows[9].EffectiveMargin)
    Write-Output ('  finalTerminal rev={0:N3} margin={1:P4} DA={2:N3} capex={3:N3} WC={4:N3} investment={5:N3} OCF={6:N3} RONIC={7:P6} BSRONIC={8:P6}' -f $a.Final.TerminalRevenue,$a.Final.TerminalMargin,$a.Final.TerminalDA,$a.Final.TerminalCapex,$a.Final.TerminalWC,$a.Final.TerminalInvestment,$a.Final.TerminalOCF,$a.Final.TerminalRONIC,$a.Final.BSRONIC)
}
Write-Output ('O7 modeled={0:N6} modeledUnfloored={1:N6} final={2:N6} finalUnfloored={3:N6} effectUnfloored={4:N6}' -f $o7Modeled.PerShare,$o7Modeled.Unfloored,$o7Final.PerShare,$o7Final.Unfloored,($o7Final.Unfloored-$o7Modeled.Unfloored))
Write-Output ('TOTAL probability={0:N12} weightedModeled={1:N6} weightedCost={2:N6} weightedFinal={3:N6} R2weighted={4:N6} R1weighted={5:N6}' -f $probabilitySum,$weightedModeled,$weightedCost,$weightedFinal,($weightedCost-$weightedModeled),($weightedFinal-$weightedCost))
Write-Output 'CORRECTED_SCHEDULES'
foreach($a in $audit) {
    foreach($row in $a.Final.Rows) {
        Write-Output ('{0} P{1} rev={2:N1} opMargin={3:P4} effectiveOI={4:N1} interest={5:N1} tax={6:N1} NI={7:N1} DA={8:N1} capex={9:N1} WC={10:N1} NB={11:N1} OCF={12:N1} ownerMargin={13:P4} IC={14:N1} debt={15:N1}' -f $a.ID,$row.Period,$row.Revenue,$row.EffectiveMargin,$row.EffectiveOI,$row.Interest,$row.Tax,$row.NI,$row.DA,$row.Capex,$row.WC,$row.Borrow,$row.OCF,$row.OwnerMargin,$row.IC,$row.Debt)
    }
}
