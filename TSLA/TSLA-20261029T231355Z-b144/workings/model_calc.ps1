$ErrorActionPreference = 'Stop'

# All monetary values are USD millions unless stated. All arithmetic is decimal.
$discountRate = [decimal]0.0918
$g = [decimal]0.0180
$shares = [decimal]3952.757946
$stubOwnerCash = ([decimal]-1331 * [decimal]29) / [decimal]365
$netNonOperating = [decimal]24503 + $stubOwnerCash
$openingInvestedCapital = [decimal]65138
$dates = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')

function DecArray([string]$s) {
    $out = @()
    foreach ($v in ($s -split ',')) { $out += [decimal]$v }
    return $out
}

function MakeScenario(
    [string]$id, [string]$name, [decimal]$prob,
    [string]$deliveries, [string]$asp,
    [string]$energyGwh, [string]$energyPrice,
    [string]$services,
    [string]$fsdSubs, [string]$fsdArpu,
    [string]$mobilityFleet, [string]$mobilityRevPerVehicle,
    [string]$botsCumulative, [string]$botPrice, [string]$botService,
    [string]$grossMargin, [string]$netMargin, [string]$taxRate,
    [string]$daPct, [string]$capexPct, [string]$wcPct, [string]$otherPct,
    [string]$sbcPct, [string]$energyGrossMargin,
    [string]$unaffiliatedEnergyShare, [string]$plantClosures,
    [string]$restructuringFlag, [string]$combinationFlag
) {
    return @{
        Id=$id; Name=$name; Probability=$prob;
        Deliveries=(DecArray $deliveries); Asp=(DecArray $asp);
        EnergyGwh=(DecArray $energyGwh); EnergyPrice=(DecArray $energyPrice);
        Services=(DecArray $services);
        FsdSubs=(DecArray $fsdSubs); FsdArpu=(DecArray $fsdArpu);
        MobilityFleet=(DecArray $mobilityFleet); MobilityRevPerVehicle=(DecArray $mobilityRevPerVehicle);
        BotsCumulative=(DecArray $botsCumulative); BotPrice=(DecArray $botPrice); BotService=(DecArray $botService);
        GrossMargin=(DecArray $grossMargin); NetMargin=(DecArray $netMargin); TaxRate=(DecArray $taxRate);
        DaPct=(DecArray $daPct); CapexPct=(DecArray $capexPct); WcPct=(DecArray $wcPct); OtherPct=(DecArray $otherPct);
        SbcPct=(DecArray $sbcPct); EnergyGrossMargin=(DecArray $energyGrossMargin);
        UnaffiliatedEnergyShare=(DecArray $unaffiliatedEnergyShare); PlantClosures=(DecArray $plantClosures);
        RestructuringFlag=(DecArray $restructuringFlag); CombinationFlag=(DecArray $combinationFlag)
    }
}

function CalculateScenario($s) {
    $rows = @()
    $ic = $openingInvestedCapital
    $priorBots = [decimal]0
    $factor = [decimal]1
    $pvFlows = [decimal]0
    for ($i=0; $i -lt 10; $i++) {
        $auto = $s.Deliveries[$i] * $s.Asp[$i] * [decimal]1000
        $energy = $s.EnergyGwh[$i] * $s.EnergyPrice[$i]
        $fsd = $s.FsdSubs[$i] * $s.FsdArpu[$i]
        $mobility = $s.MobilityFleet[$i] * $s.MobilityRevPerVehicle[$i] * [decimal]1000
        $annualBots = $s.BotsCumulative[$i] - $priorBots
        if ($annualBots -lt 0) { $annualBots = [decimal]0 }
        $robotics = ($annualBots * $s.BotPrice[$i] * [decimal]1000) + ($s.BotsCumulative[$i] * $s.BotService[$i] * [decimal]1000)
        $revenue = $auto + $energy + $s.Services[$i] + $fsd + $mobility + $robotics
        $grossProfit = $revenue * $s.GrossMargin[$i]
        $netIncome = $revenue * $s.NetMargin[$i]
        $nci = $revenue * [decimal]0.0005
        $tax = [decimal]0
        if ($netIncome -gt 0) { $tax = (($netIncome + $nci) / ([decimal]1 - $s.TaxRate[$i])) * $s.TaxRate[$i] }
        $pretax = $netIncome + $nci + $tax
        $interest = [decimal]348
        $operatingIncome = $pretax + $interest
        $opex = $grossProfit - $operatingIncome
        $da = $revenue * $s.DaPct[$i]
        $capex = $revenue * $s.CapexPct[$i]
        $wc = $revenue * $s.WcPct[$i]
        $other = $revenue * $s.OtherPct[$i]
        $sbc = $revenue * $s.SbcPct[$i]
        $ownerCash = $netIncome + $da - $capex - $wc - $other
        $reinvestment = $capex - $da + $wc + $other
        $ic = $ic + $reinvestment
        $factor = $factor * ([decimal]1 + $discountRate)
        $discountFactor = [decimal]1 / $factor
        $pvOwnerCash = $ownerCash * $discountFactor
        $pvFlows += $pvOwnerCash
        $energyGrossProfit = $energy * $s.EnergyGrossMargin[$i]
        $energyGrossProfitShare = [decimal]0
        if ($grossProfit -ne 0) { $energyGrossProfitShare = $energyGrossProfit / $grossProfit }
        $rows += ,@(
            [decimal]($i+1), $dates[$i], $s.Deliveries[$i], $s.Asp[$i], $auto,
            $s.EnergyGwh[$i], $s.EnergyPrice[$i], $energy, $s.Services[$i],
            $s.FsdSubs[$i], $s.FsdArpu[$i], $fsd,
            $s.MobilityFleet[$i], $s.MobilityRevPerVehicle[$i], $mobility,
            $s.BotsCumulative[$i], $annualBots, $robotics,
            $revenue, $grossProfit, $opex, $operatingIncome, $interest, $pretax, $tax, $nci, $netIncome,
            $sbc, $da, $capex, $wc, $other, $ownerCash, $reinvestment, $ic,
            $discountFactor, $pvOwnerCash, $energyGrossProfitShare,
            $s.UnaffiliatedEnergyShare[$i], $s.PlantClosures[$i], $s.RestructuringFlag[$i], $s.CombinationFlag[$i]
        )
        $priorBots = $s.BotsCumulative[$i]
    }
    $row10 = $rows[9]
    $row8 = $rows[7]
    $terminalOwnerCash = $row10[32] * ([decimal]1 + $g)
    $terminalValue = $terminalOwnerCash / ($discountRate - $g)
    $pvTerminal = $terminalValue * $row10[35]
    $equity = $pvFlows + $pvTerminal + $netNonOperating
    $perShare = $equity / $shares
    $preFadeMargin = [decimal]0
    if ($row8[18] -ne 0) { $preFadeMargin = $row8[32] / $row8[18] }
    $preFadeTerminalOwnerCash = $row10[18] * $preFadeMargin * ([decimal]1 + $g)
    $preFadeTerminalValue = $preFadeTerminalOwnerCash / ($discountRate - $g)
    $preFadeEquity = $pvFlows + ($preFadeTerminalValue * $row10[35]) + $netNonOperating
    $reinvestmentRate = [decimal]0
    $impliedRonic = [decimal]0
    if ($row10[26] -ne 0) { $reinvestmentRate = $row10[33] / $row10[26] }
    if ($reinvestmentRate -ne 0) { $impliedRonic = $g / $reinvestmentRate }
    return @{ Scenario=$s; Rows=$rows; PvFlows=$pvFlows; TerminalValue=$terminalValue; PvTerminal=$pvTerminal;
        Equity=$equity; PerShare=$perShare; PreFadeEquity=$preFadeEquity; PreFadePerShare=($preFadeEquity/$shares);
        ReinvestmentRate=$reinvestmentRate; ImpliedRonic=$impliedRonic }
}

function ValueAtRate($calc,[decimal]$rate,[bool]$zeroTerminal) {
    $factor=[decimal]1; $pv=[decimal]0
    foreach ($row in $calc.Rows) {
        $factor=$factor*([decimal]1+$rate)
        $pv += $row[32]/$factor
    }
    if (-not $zeroTerminal) {
        $tv=($calc.Rows[9][32]*([decimal]1+$g))/($rate-$g)
        $pv += $tv/$factor
    }
    return ($pv+$netNonOperating)/$shares
}

$M = MakeScenario 'M' 'Mobility Network' 0.21 `
 '1.90,2.10,2.35,2.60,2.80,3.00,3.15,3.25,3.32,3.36' '42,41.5,41,40.5,40,39.5,39.2,39,38.8,38.7' `
 '60,80,100,120,140,160,175,190,202,210' '210,200,190,180,175,170,165,160,157,155' `
 '17500,19000,21000,23000,25000,27500,30000,32500,35000,37500' `
 '2.2,3.0,4.2,5.5,7.0,8.5,10.0,11.0,12.0,13.0' '700,730,760,790,820,850,870,880,890,900' `
 '0.02,0.08,0.25,0.60,1.00,1.35,1.60,1.80,1.95,2.03' '15,20,25,30,35,40,43,45,46,46.5' `
 '0,0,0.01,0.03,0.08,0.15,0.25,0.40,0.60,0.80' '40,38,36,34,32,30,28,27,26,25.5' '0,0,0,0.5,0.8,1.0,1.2,1.5,1.8,2.0' `
 '0.20,0.21,0.23,0.25,0.27,0.29,0.31,0.32,0.33,0.34' '0.035,0.045,0.065,0.090,0.115,0.135,0.150,0.160,0.160,0.160' '0.18,0.19,0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20' `
 '0.068,0.068,0.069,0.070,0.070,0.070,0.070,0.070,0.070,0.070' '0.210,0.180,0.150,0.120,0.100,0.090,0.085,0.082,0.081,0.080' '0.005,0.005,0.005,0.004,0.003,0.002,0.001,0,0,0' '0.005,0.010,0.015,0.020,0.025,0.030,0.030,0.030,0.030,0.030' `
 '0.045,0.043,0.041,0.039,0.037,0.035,0.033,0.032,0.031,0.030' '0.30,0.30,0.30,0.30,0.30,0.30,0.30,0.30,0.30,0.30' `
 '0.93,0.93,0.93,0.93,0.93,0.93,0.93,0.93,0.93,0.93' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0'

$S = MakeScenario 'S' 'Driver Software' 0.10 `
 '1.90,2.05,2.20,2.35,2.50,2.60,2.68,2.74,2.79,2.84' '42,41.8,41.5,41.2,41,40.8,40.6,40.4,40.2,40' `
 '60,78,95,112,128,143,157,170,182,193' '210,200,192,185,178,172,168,164,160,157' `
 '17500,19000,20500,22000,24000,26000,28000,30000,32000,32500' `
 '2.2,3.2,4.5,6.0,7.5,9.0,10.2,11.0,11.7,12.4' '700,750,800,850,900,950,1000,1020,1040,1060' `
 '0.01,0.02,0.04,0.06,0.08,0.10,0.12,0.15,0.18,0.22' '15,18,20,22,24,26,28,30,32,34' `
 '0,0.005,0.015,0.035,0.07,0.12,0.20,0.30,0.45,0.65' '40,38,36,34,32,30,28,27,26,25' '0,0,0,0.5,0.8,1.0,1.2,1.5,1.8,2.0' `
 '0.20,0.21,0.22,0.23,0.24,0.25,0.26,0.265,0.27,0.275' '0.035,0.045,0.055,0.065,0.075,0.085,0.095,0.100,0.100,0.100' '0.18,0.19,0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20' `
 '0.068,0.067,0.066,0.065,0.064,0.063,0.062,0.061,0.060,0.060' '0.192,0.160,0.130,0.110,0.095,0.085,0.078,0.074,0.072,0.070' '0.005,0.006,0.007,0.008,0.009,0.010,0.010,0.010,0.010,0.010' '0,0,0,0,0,0,0,0,0,0' `
 '0.045,0.043,0.041,0.039,0.037,0.035,0.033,0.032,0.031,0.030' '0.30,0.30,0.30,0.30,0.30,0.30,0.30,0.30,0.30,0.30' `
 '0.93,0.93,0.93,0.93,0.93,0.93,0.93,0.93,0.93,0.93' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0'

$B = MakeScenario 'B' 'Robotics Platform' 0.06 `
 '1.85,1.95,2.05,2.15,2.25,2.35,2.42,2.48,2.54,2.60' '42,41.8,41.5,41.2,41,40.7,40.4,40.1,39.8,39.5' `
 '60,78,96,114,132,150,166,180,192,202' '210,202,194,186,179,173,168,164,160,157' `
 '17500,19000,20500,22000,24000,26000,28000,30000,32000,34000' `
 '2.1,2.7,3.3,4.0,4.7,5.3,5.8,6.3,6.8,7.3' '700,720,740,760,780,800,820,830,840,850' `
 '0.01,0.02,0.04,0.06,0.08,0.10,0.12,0.15,0.18,0.20' '15,18,20,22,24,26,28,30,32,34' `
 '0,0.01,0.05,0.15,0.35,0.65,0.90,1.10,1.70,2.30' '45,42,40,38,36,34,32,30,29,28' '0,0,0.5,0.8,1.0,1.2,1.5,2.0,3.0,3.0' `
 '0.195,0.20,0.21,0.23,0.25,0.27,0.29,0.30,0.31,0.32' '0.028,0.035,0.045,0.060,0.080,0.100,0.115,0.125,0.130,0.130' '0.18,0.19,0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20' `
 '0.068,0.068,0.069,0.070,0.070,0.070,0.070,0.070,0.070,0.070' '0.222,0.190,0.160,0.140,0.120,0.110,0.105,0.102,0.101,0.100' '0.005,0.006,0.007,0.008,0.009,0.010,0.010,0.010,0.010,0.010' '0.010,0.012,0.014,0.016,0.018,0.020,0.020,0.020,0.020,0.020' `
 '0.047,0.045,0.043,0.041,0.039,0.037,0.035,0.034,0.033,0.032' '0.30,0.30,0.30,0.30,0.30,0.30,0.30,0.30,0.30,0.30' `
 '0.93,0.93,0.93,0.93,0.93,0.93,0.93,0.93,0.93,0.93' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0'

$E = MakeScenario 'E' 'Energy Infrastructure' 0.18 `
 '1.85,1.95,2.05,2.15,2.25,2.32,2.37,2.41,2.44,2.47' '42,41.8,41.5,41.2,41,40.7,40.4,40.1,39.8,39.5' `
 '65,90,120,155,195,240,290,360,410,430' '210,200,190,180,172,165,160,156,152,150' `
 '17500,19000,20500,22000,23500,25000,27000,29000,31000,33000' `
 '2.1,2.5,3.0,3.5,4.0,4.5,4.8,5.1,5.3,5.5' '700,720,740,760,780,790,800,800,800,800' `
 '0.01,0.02,0.03,0.05,0.07,0.09,0.11,0.13,0.15,0.17' '15,18,20,22,24,26,28,30,32,34' `
 '0,0.005,0.015,0.03,0.05,0.08,0.12,0.18,0.25,0.35' '40,38,36,34,32,30,28,27,26,25' '0,0,0,0.5,0.8,1.0,1.2,1.5,1.8,2.0' `
 '0.21,0.22,0.23,0.24,0.25,0.26,0.27,0.275,0.28,0.28' '0.038,0.045,0.055,0.065,0.075,0.085,0.095,0.100,0.100,0.100' '0.18,0.19,0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20' `
 '0.068,0.067,0.066,0.065,0.064,0.063,0.062,0.061,0.060,0.060' '0.180,0.150,0.125,0.110,0.095,0.085,0.078,0.074,0.072,0.070' '0.010,0.012,0.014,0.016,0.018,0.020,0.020,0.020,0.020,0.020' '0,0,0,0,0,0,0,0,0,0' `
 '0.045,0.043,0.041,0.039,0.037,0.035,0.033,0.032,0.031,0.030' '0.31,0.31,0.32,0.33,0.34,0.35,0.36,0.37,0.37,0.37' `
 '0.93,0.93,0.93,0.93,0.93,0.93,0.93,0.93,0.93,0.93' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0'

$P = MakeScenario 'P' 'Industrial Portfolio' 0.31 `
 '1.85,1.95,2.05,2.15,2.25,2.32,2.38,2.43,2.48,2.53' '42,41.5,41,40.5,40,39.8,39.6,39.4,39.2,39' `
 '60,75,90,105,120,135,150,165,180,195' '210,200,190,180,175,170,165,160,158,155' `
 '17500,19000,20500,22000,23500,25000,26500,28000,29500,29900' `
 '2.0,2.5,3.0,3.5,4.0,4.5,5.0,5.5,6.0,6.5' '700,700,700,700,700,700,700,700,700,700' `
 '0.01,0.02,0.03,0.05,0.07,0.09,0.11,0.14,0.17,0.20' '15,18,20,22,24,26,28,30,32,34' `
 '0,0.005,0.015,0.03,0.05,0.08,0.12,0.18,0.25,0.35' '40,38,36,34,32,30,28,27,26,25' '0,0,0,0.5,0.8,1.0,1.2,1.5,1.8,2.0' `
 '0.195,0.20,0.205,0.21,0.215,0.22,0.22,0.22,0.22,0.22' '0.035,0.040,0.045,0.050,0.055,0.058,0.060,0.060,0.060,0.060' '0.18,0.19,0.20,0.20,0.20,0.20,0.20,0.20,0.20,0.20' `
 '0.068,0.067,0.066,0.065,0.064,0.063,0.062,0.061,0.060,0.060' '0.165,0.140,0.120,0.105,0.092,0.083,0.078,0.074,0.072,0.070' '0.005,0.006,0.007,0.008,0.009,0.010,0.010,0.010,0.010,0.010' '0,0,0,0,0,0,0,0,0,0' `
 '0.045,0.043,0.041,0.039,0.037,0.035,0.033,0.032,0.031,0.030' '0.30,0.30,0.30,0.30,0.30,0.30,0.30,0.30,0.30,0.30' `
 '0.93,0.93,0.93,0.93,0.93,0.93,0.93,0.93,0.93,0.93' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0'

$D = MakeScenario 'D' 'Operating Erosion' 0.08 `
 '1.65,1.50,1.35,1.20,1.05,0.92,0.82,0.75,0.70,0.65' '40,39.5,39,38.5,38,37.8,37.6,37.4,37.2,37' `
 '60,64,68,72,76,80,83,86,88,90' '210,200,192,185,178,172,168,164,160,155' `
 '17500,18000,18500,19000,19500,19800,20000,20000,19800,19500' `
 '2.0,2.1,2.2,2.3,2.4,2.5,2.6,2.7,2.8,3.0' '700,700,700,700,700,700,700,700,700,700' `
 '0.01,0.015,0.02,0.025,0.03,0.035,0.04,0.045,0.05,0.055' '15,18,20,22,24,26,28,30,32,34' `
 '0,0,0.005,0.01,0.02,0.03,0.04,0.055,0.07,0.09' '40,38,36,34,32,30,28,27,26,25' '0,0,0,0.5,0.8,1.0,1.2,1.5,1.8,2.0' `
 '0.18,0.17,0.16,0.15,0.14,0.13,0.125,0.12,0.12,0.12' '0.015,0,-0.010,-0.020,-0.025,-0.030,-0.030,-0.030,-0.030,-0.030' '0.18,0.18,0.18,0.18,0.18,0.18,0.18,0.18,0.18,0.18' `
 '0.065,0.066,0.067,0.068,0.069,0.070,0.070,0.070,0.070,0.070' '0.155,0.130,0.110,0.090,0.075,0.065,0.062,0.061,0.060,0.060' '-0.010,-0.010,-0.010,-0.010,-0.010,-0.010,-0.010,-0.010,-0.010,-0.010' '0,0,0,0,0,0,0,0,0,0' `
 '0.045,0.043,0.041,0.039,0.037,0.035,0.033,0.032,0.031,0.030' '0.30,0.28,0.26,0.24,0.22,0.21,0.20,0.19,0.18,0.18' `
 '0.93,0.93,0.93,0.93,0.93,0.93,0.93,0.93,0.93,0.93' '0,0,0,0,1,1,2,2,2,2' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0'

$R = MakeScenario 'R' 'Financial Restructuring' 0.01 `
 '1.50,1.20,0.90,0.50,0,0,0,0,0,0' '40,38,36,34,0,0,0,0,0,0' `
 '55,50,40,25,0,0,0,0,0,0' '200,185,170,150,0,0,0,0,0,0' `
 '16500,15000,12000,8000,0,0,0,0,0,0' `
 '1.8,1.6,1.3,0.8,0,0,0,0,0,0' '650,600,550,500,0,0,0,0,0,0' `
 '0.01,0.01,0.01,0.005,0,0,0,0,0,0' '10,10,10,10,0,0,0,0,0,0' `
 '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' `
 '0.17,0.14,0.10,0.05,0,0,0,0,0,0' '-0.040,-0.080,-0.120,-0.180,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' `
 '0.065,0.065,0.060,0.050,0,0,0,0,0,0' '0.190,0.200,0.190,0.150,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' '0,0,0,0,0,0,0,0,0,0' `
 '0.050,0.045,0.040,0.030,0,0,0,0,0,0' '0.28,0.25,0.20,0.15,0,0,0,0,0,0' `
 '0.93,0.93,0.93,0.93,0,0,0,0,0,0' '0,0,1,2,2,2,2,2,2,2' '0,0,0,1,1,1,1,1,1,1' '0,0,0,0,0,0,0,0,0,0'

$calcs = @()
foreach ($scenario in @($R,$M,$S,$B,$E,$D,$P)) { $calcs += ,(CalculateScenario $scenario) }

foreach ($calc in $calcs) {
    $id=$calc.Scenario.Id
    "SCENARIO $id $($calc.Scenario.Name) probability=$($calc.Scenario.Probability)"
    'P|Date|Deliv_m|AutoRev|EnergyGWh|EnergyRev|Services|FSDSubs_m|FSDRev|MobFleet_m|MobRev|BotsCum_m|RobotRev|Revenue|GrossProfit|OpIncome|Tax|NetIncome|SBC|D&A|Capex|WCInv|OtherReinv|OwnerCash|EndIC|DF|PVOwnerCash|EnergyGPShare|UnaffilEnergy|Closures|Rflag|Cflag'
    foreach ($row in $calc.Rows) {
        "{0}|{1}|{2:N3}|{3:N0}|{4:N1}|{5:N0}|{6:N0}|{7:N2}|{8:N0}|{9:N2}|{10:N0}|{11:N2}|{12:N0}|{13:N0}|{14:N0}|{15:N0}|{16:N0}|{17:N0}|{18:N0}|{19:N0}|{20:N0}|{21:N0}|{22:N0}|{23:N0}|{24:N0}|{25:N6}|{26:N0}|{27:P1}|{28:P0}|{29:N0}|{30:N0}|{31:N0}" -f $row[0],$row[1],$row[2],$row[4],$row[5],$row[7],$row[8],$row[9],$row[11],$row[12],$row[14],$row[15],$row[17],$row[18],$row[19],$row[21],$row[24],$row[26],$row[27],$row[28],$row[29],$row[30],$row[31],$row[32],$row[34],$row[35],$row[36],$row[37],$row[38],$row[39],$row[40],$row[41]
    }
    $terminalZero = ($id -eq 'R' -or $id -eq 'D')
    if ($terminalZero) {
        $equityZero = $calc.PvFlows + $netNonOperating
        $perShareZero = $equityZero/$shares
        "VALUATION PVflows=$($calc.PvFlows) TV=0 PVTV=0 NetNonOp=$netNonOperating EquityUnfloored=$equityZero PerShareUnfloored=$perShareZero PerShareFloored=$([decimal]0 + $(if ($perShareZero -lt 0) {0} else {$perShareZero})) RateLow=$(ValueAtRate $calc 0.0818 $true) RateHigh=$(ValueAtRate $calc 0.1018 $true)"
    } else {
        "VALUATION PVflows=$($calc.PvFlows) TV=$($calc.TerminalValue) PVTV=$($calc.PvTerminal) NetNonOp=$netNonOperating Equity=$($calc.Equity) PerShare=$($calc.PerShare) PreFadePerShare=$($calc.PreFadePerShare) ReinvestRate=$($calc.ReinvestmentRate) RONIC=$($calc.ImpliedRonic) RateLow=$(ValueAtRate $calc 0.0818 $false) RateHigh=$(ValueAtRate $calc 0.1018 $false)"
    }
}

# C is a P2 combination at no premium/discount: P1 owner cash plus a P2 fair-value consideration that reproduces P standalone value.
$pCalc = $calcs | Where-Object { $_.Scenario.Id -eq 'P' }
$p1Pv = $pCalc.Rows[0][36]
$df2 = [decimal]1
$df2 = $df2 * ([decimal]1+$discountRate)
$df2 = $df2 * ([decimal]1+$discountRate)
$cConsiderationP2 = ($pCalc.Equity - $p1Pv) * $df2
"SCENARIO C SpaceX Combination probability=0.05"
"P1OwnerCash=$($pCalc.Rows[0][32]) P1PV=$p1Pv P2Consideration=$cConsiderationP2 Equity=$($pCalc.Equity) PerShare=$($pCalc.PerShare) CombinationFlagP1=0 CombinationFlagP2=1"

# Probability-weighted scenario value uses the floor for R and D if needed.
$values=@{}
foreach ($calc in $calcs) {
    $id=$calc.Scenario.Id
    if ($id -eq 'R' -or $id -eq 'D') {
        $v=($calc.PvFlows+$netNonOperating)/$shares
        if ($v -lt 0) {$v=[decimal]0}
        $values[$id]=$v
    } else {$values[$id]=$calc.PerShare}
}
$values['C']=$pCalc.PerShare
$weighted=([decimal]0.01*$values['R'])+([decimal]0.05*$values['C'])+([decimal]0.21*$values['M'])+([decimal]0.10*$values['S'])+([decimal]0.06*$values['B'])+([decimal]0.18*$values['E'])+([decimal]0.08*$values['D'])+([decimal]0.31*$values['P'])
"VALUES R=$($values['R']) C=$($values['C']) M=$($values['M']) S=$($values['S']) B=$($values['B']) E=$($values['E']) D=$($values['D']) P=$($values['P']) WEIGHTED=$weighted PROBSUM=$([decimal]0.01+[decimal]0.05+[decimal]0.21+[decimal]0.10+[decimal]0.06+[decimal]0.18+[decimal]0.08+[decimal]0.31)"
