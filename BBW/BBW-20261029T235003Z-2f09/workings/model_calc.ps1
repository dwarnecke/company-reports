$ErrorActionPreference = 'Stop'

# All monetary values are USD millions. Calculations use [decimal] throughout.
$R = [decimal]0.0918
$Shares = [decimal]12.330489
$P0Dtc = [decimal]471.742
$P0Com = [decimal]41.533
$P0Fran = [decimal]4.476
$P0Count = [decimal]379
$P0Prod = $P0Dtc / $P0Count
$P0Nwc = [decimal]55.000
$P0Ppe = [decimal]81.500
$P0Other = [decimal]12.400
$P0Cash = [decimal]15.000
$Inflation = [decimal]0.02
$CThreshold = [decimal]1.120232

function DArray([string]$values) {
    $parts = $values -split ','
    $out = @()
    foreach ($part in $parts) { $out += [decimal]$part }
    return $out
}

function Discount([decimal]$amount, [decimal]$rate, [int]$period) {
    $factor = [decimal]1
    if ($period -gt 0) {
        1..$period | ForEach-Object { $factor = $factor * ([decimal]1 + $rate) }
    }
    return $amount / $factor
}

function Make-Outcome(
    [string]$Id, [string]$Name, [decimal]$Probability,
    [decimal[]]$Counts, [decimal[]]$ProdGrowth, [decimal[]]$ComGrowth, [decimal[]]$FranGrowth,
    [decimal[]]$GrossMargin, [decimal[]]$PretaxMargin, [decimal[]]$TaxRate,
    [decimal[]]$DaRate, [decimal[]]$CapexRate, [decimal[]]$NwcRate, [decimal[]]$OtherReinvRate,
    [decimal[]]$DtcContribution, [decimal[]]$ExternalContribution, [int[]]$Recurring,
    [decimal]$TerminalGrowth, [int]$RestructurePeriod
) {
    $rows = @()
    $prevCount = $P0Count
    $prod = $P0Prod
    $com = $P0Com
    $fran = $P0Fran
    $prevNwc = $P0Nwc
    $ppe = $P0Ppe
    $prevOther = $P0Other
    $discountFactor = [decimal]1
    $pvFlows = [decimal]0
    $cumOwner = [decimal]0
    $inflationFactor = [decimal]1
    $prevRevenue = $P0Dtc + $P0Com + $P0Fran

    for ($i=0; $i -lt 10; $i++) {
        $period = $i + 1
        if (($RestructurePeriod -gt 0) -and ($period -gt $RestructurePeriod)) { break }
        $inflationFactor = $inflationFactor * ([decimal]1 + $Inflation)
        $prod = $prod * ([decimal]1 + $ProdGrowth[$i])
        $dtc = $Counts[$i] * $prod
        $com = $com * ([decimal]1 + $ComGrowth[$i])
        $fran = $fran * ([decimal]1 + $FranGrowth[$i])
        $revenue = $dtc + $com + $fran
        $external = $com + $fran
        if ($revenue -ne 0) { $externalShare = $external / $revenue } else { $externalShare = [decimal]0 }
        $grossProfit = $revenue * $GrossMargin[$i]
        $pretax = $revenue * $PretaxMargin[$i]
        if ($pretax -gt 0) { $tax = $pretax * $TaxRate[$i] } else { $tax = [decimal]0 }
        $netIncome = $pretax - $tax
        $da = $revenue * $DaRate[$i]
        $capex = $revenue * $CapexRate[$i]
        $nwc = $revenue * $NwcRate[$i]
        $wcInvestment = $nwc - $prevNwc
        $otherReinvestment = $revenue * $OtherReinvRate[$i]
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment
        $ppe = $ppe + $capex - ([decimal]0.95 * $da)
        $otherAssets = $prevOther + $otherReinvestment - ([decimal]0.05 * $da)
        $investedCapital = $nwc + $ppe + $otherAssets
        $cumOwner += $ownerCash
        $pv = Discount $ownerCash $R $period
        $pvFlows += $pv
        if ($Counts[$i] -ne 0) { $realDtcPerEnding = ($dtc / $Counts[$i]) / $inflationFactor } else { $realDtcPerEnding = [decimal]0 }
        $ePass = 0
        if (($externalShare -ge [decimal]0.12) -and ($Recurring[$i] -eq 1) -and ($ExternalContribution[$i] -gt 0)) { $ePass = 1 }
        $cPass = 0
        if (($realDtcPerEnding -ge $CThreshold) -and ($DtcContribution[$i] -ge [decimal]0.20)) { $cPass = 1 }
        $rPass = 0
        if (($RestructurePeriod -gt 0) -and ($period -ge $RestructurePeriod)) { $rPass = 1 }
        if ($prevRevenue -ne 0) { $growth = $revenue / $prevRevenue - [decimal]1 } else { $growth = [decimal]0 }
        $rows += [pscustomobject]@{
            Period=$period; EndDate=("{0}-10-29" -f (2026+$period)); Count=$Counts[$i]; Prod=$prod;
            Dtc=$dtc; Commercial=$com; Franchise=$fran; Revenue=$revenue; Growth=$growth;
            GrossMargin=$GrossMargin[$i]; GrossProfit=$grossProfit; Sga=($grossProfit-$pretax); PretaxMargin=$PretaxMargin[$i]; Pretax=$pretax;
            TaxRate=$TaxRate[$i]; Tax=$tax; NetIncome=$netIncome; Sbc=($revenue * $(if ($RestructurePeriod -gt 0) {[decimal]0.002} else {[decimal]0.0055})); Da=$da; Capex=$capex;
            Nwc=$nwc; WcInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; OwnerCash=$ownerCash;
            Ppe=$ppe; OtherAssets=$otherAssets; InvestedCapital=$investedCapital; Cash=$P0Cash; Debt=[decimal]0;
            OwnerDistribution=$ownerCash; CumOwner=$cumOwner; Pv=$pv; ExternalShare=$externalShare;
            DtcContribution=$DtcContribution[$i]; ExternalContribution=$ExternalContribution[$i];
            Recurring=$Recurring[$i]; RealDtcPerEnding=$realDtcPerEnding; EPass=$ePass; CPass=$cPass; RPass=$rPass
        }
        $prevNwc = $nwc
        $prevOther = $otherAssets
        $prevRevenue = $revenue
        $prevCount = $Counts[$i]
    }

    $sumKCash = [decimal]0
    $sumKRevenue = [decimal]0
    foreach ($kRow in $rows) {
        if ($kRow.Period -ge 6) { $sumKCash += $kRow.OwnerCash; $sumKRevenue += $kRow.Revenue }
    }
    if ($sumKRevenue -ne 0) { $kMargin = $sumKCash / $sumKRevenue } else { $kMargin = [decimal]0 }
    $kPass = 0
    if ($kMargin -ge [decimal]0.04) { $kPass = 1 }

    $terminalValue = [decimal]0
    $terminalPv = [decimal]0
    $terminalRevenue = [decimal]0
    $terminalNi = [decimal]0
    $terminalDa = [decimal]0
    $terminalCapex = [decimal]0
    $terminalWcInvestment = [decimal]0
    $terminalOther = [decimal]0
    $terminalReinvestment = [decimal]0
    $terminalOwnerCash = [decimal]0
    $reinvestmentRate = [decimal]0
    $impliedRonic = [decimal]0
    $bsRonic = [decimal]0
    $unflooredEquity = $pvFlows
    if ($RestructurePeriod -eq 0) {
        $last = $rows[9]
        $terminalRevenue = $last.Revenue * ([decimal]1 + $TerminalGrowth)
        $terminalPretax = $terminalRevenue * $last.PretaxMargin
        $terminalTax = $terminalPretax * $last.TaxRate
        $terminalNi = $terminalPretax - $terminalTax
        $terminalDa = $terminalRevenue * $DaRate[9]
        $terminalCapex = $terminalRevenue * $CapexRate[9]
        $terminalNwc = $terminalRevenue * $NwcRate[9]
        $terminalWcInvestment = $terminalNwc - $last.Nwc
        $terminalOther = $terminalRevenue * $OtherReinvRate[9]
        $terminalReinvestment = $terminalCapex - $terminalDa + $terminalWcInvestment + $terminalOther
        $terminalOwnerCash = $terminalNi - $terminalReinvestment
        if ($terminalNi -ne 0) { $reinvestmentRate = $terminalReinvestment / $terminalNi }
        if ($reinvestmentRate -ne 0) { $impliedRonic = $TerminalGrowth / $reinvestmentRate }
        $terminalPpe = $last.Ppe + $terminalCapex - ([decimal]0.95 * $terminalDa)
        $terminalOtherAssets = $last.OtherAssets + $terminalOther - ([decimal]0.05 * $terminalDa)
        $terminalIc = $terminalNwc + $terminalPpe + $terminalOtherAssets
        $deltaIc = $terminalIc - $last.InvestedCapital
        if ($deltaIc -ne 0) { $bsRonic = ($terminalNi - $last.NetIncome) / $deltaIc }
        $terminalValue = $terminalOwnerCash / ($R - $TerminalGrowth)
        $terminalPv = Discount $terminalValue $R 10
        $unflooredEquity = $pvFlows + $terminalPv
    }

    $unflooredPerShare = $unflooredEquity / $Shares
    $perShare = $unflooredPerShare
    if ($perShare -lt 0) { $perShare = [decimal]0 }

    # Rate sensitivities.
    $rateValues = @()
    foreach ($rate in @([decimal]0.0818,[decimal]0.0918,[decimal]0.1018)) {
        $value = [decimal]0
        foreach ($row in $rows) { $value += Discount $row.OwnerCash $rate $row.Period }
        if ($RestructurePeriod -eq 0) {
            $tv = $terminalOwnerCash / ($rate - $TerminalGrowth)
            $value += Discount $tv $rate 10
        }
        $ps = $value / $Shares
        if ($ps -lt 0) { $ps = [decimal]0 }
        $rateValues += $ps
    }

    # P5-ratio/pre-fade sensitivity: main P1-P5; hold P5 growth and ratios thereafter and in perpetuity.
    $prefadePv = [decimal]0
    for ($i=0; $i -lt 5; $i++) { $prefadePv += Discount $rows[$i].OwnerCash $R ($i+1) }
    if ($RestructurePeriod -eq 0) {
        $p5 = $rows[4]
        $pfGrowth = $p5.Growth
        $pfRevenue = $p5.Revenue
        $pfNwc = $p5.Nwc
        $pfOwnerCash = [decimal]0
        for ($period=6; $period -le 10; $period++) {
            $pfRevenue = $pfRevenue * ([decimal]1 + $pfGrowth)
            $pfNi = $pfRevenue * $p5.PretaxMargin * ([decimal]1 - $p5.TaxRate)
            $pfDa = $pfRevenue * $DaRate[4]
            $pfCapex = $pfRevenue * $CapexRate[4]
            $pfNewNwc = $pfRevenue * $NwcRate[4]
            $pfWc = $pfNewNwc - $pfNwc
            $pfOther = $pfRevenue * $OtherReinvRate[4]
            $pfOwnerCash = $pfNi + $pfDa - $pfCapex - $pfWc - $pfOther
            $prefadePv += Discount $pfOwnerCash $R $period
            $pfNwc = $pfNewNwc
        }
        $pfNextRevenue = $pfRevenue * ([decimal]1 + $pfGrowth)
        $pfNextNi = $pfNextRevenue * $p5.PretaxMargin * ([decimal]1 - $p5.TaxRate)
        $pfNextDa = $pfNextRevenue * $DaRate[4]
        $pfNextCapex = $pfNextRevenue * $CapexRate[4]
        $pfNextNwc = $pfNextRevenue * $NwcRate[4]
        $pfNextWc = $pfNextNwc - $pfNwc
        $pfNextOther = $pfNextRevenue * $OtherReinvRate[4]
        $pfNextOc = $pfNextNi + $pfNextDa - $pfNextCapex - $pfNextWc - $pfNextOther
        $pfTv = $pfNextOc / ($R - $pfGrowth)
        $prefadePv += Discount $pfTv $R 10
    } else {
        $prefadePv = $unflooredEquity
    }
    $prefadePerShare = $prefadePv / $Shares
    if ($prefadePerShare -lt 0) { $prefadePerShare = [decimal]0 }

    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; Rows=$rows; TerminalGrowth=$TerminalGrowth;
        KMargin=$kMargin; KPass=$kPass; TerminalRevenue=$terminalRevenue; TerminalNi=$terminalNi;
        TerminalDa=$terminalDa; TerminalCapex=$terminalCapex; TerminalWcInvestment=$terminalWcInvestment;
        TerminalOther=$terminalOther; TerminalReinvestment=$terminalReinvestment; TerminalOwnerCash=$terminalOwnerCash;
        ReinvestmentRate=$reinvestmentRate; ImpliedRonic=$impliedRonic; BsRonic=$bsRonic;
        PvFlows=$pvFlows; TerminalValue=$terminalValue; TerminalPv=$terminalPv; UnflooredEquity=$unflooredEquity;
        UnflooredPerShare=$unflooredPerShare; PerShare=$perShare; RateValues=$rateValues;
        PrefadePerShare=$prefadePerShare; RestructurePeriod=$RestructurePeriod
    }
}

$outcomes = @()

$outcomes += Make-Outcome 'O1' 'Brand flywheel' ([decimal]0.18) `
 (DArray '384,390,397,404,411,418,425,432,439,446') `
 (DArray '0.015,0.025,0.030,0.030,0.028,0.025,0.023,0.022,0.021,0.020') `
 (DArray '0.15,0.18,0.16,0.14,0.12,0.10,0.09,0.08,0.07,0.06') `
 (DArray '0.04,0.06,0.06,0.05,0.05,0.04,0.04,0.03,0.03,0.03') `
 (DArray '0.550,0.555,0.560,0.563,0.565,0.565,0.564,0.563,0.562,0.561') `
 (DArray '0.120,0.127,0.132,0.135,0.136,0.135,0.133,0.131,0.129,0.127') `
 (DArray '0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24') `
 (DArray '0.032,0.032,0.032,0.032,0.031,0.031,0.030,0.030,0.030,0.030') `
 (DArray '0.050,0.052,0.052,0.051,0.050,0.049,0.048,0.047,0.046,0.045') `
 (DArray '0.108,0.110,0.110,0.108,0.105,0.103,0.101,0.100,0.099,0.098') `
 (DArray '0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002') `
 (DArray '0.250,0.255,0.260,0.265,0.268,0.268,0.267,0.265,0.263,0.260') `
 (DArray '0.45,0.46,0.47,0.48,0.48,0.47,0.46,0.45,0.44,0.43') `
 @(0,1,1,1,1,1,1,1,1,1) ([decimal]0.02) 0

$outcomes += Make-Outcome 'O2' 'Channel migration' ([decimal]0.12) `
 (DArray '379,376,372,368,364,360,356,352,348,344') `
 (DArray '-0.005,-0.005,-0.005,-0.005,-0.005,-0.005,-0.003,0.000,0.003,0.005') `
 (DArray '0.22,0.22,0.20,0.18,0.16,0.14,0.12,0.11,0.10,0.09') `
 (DArray '0.08,0.08,0.07,0.07,0.06,0.06,0.05,0.05,0.04,0.04') `
 (DArray '0.550,0.554,0.558,0.560,0.562,0.563,0.563,0.562,0.561,0.560') `
 (DArray '0.115,0.120,0.124,0.126,0.127,0.127,0.126,0.125,0.123,0.121') `
 (DArray '0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24') `
 (DArray '0.031,0.031,0.030,0.030,0.029,0.029,0.028,0.028,0.027,0.027') `
 (DArray '0.048,0.048,0.047,0.047,0.046,0.046,0.046,0.046,0.045,0.045') `
 (DArray '0.110,0.112,0.114,0.116,0.118,0.120,0.120,0.120,0.120,0.120') `
 (DArray '0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001') `
 (DArray '0.240,0.230,0.220,0.210,0.200,0.190,0.180,0.170,0.160,0.150') `
 (DArray '0.47,0.48,0.49,0.49,0.48,0.47,0.46,0.45,0.44,0.43') `
 @(0,1,1,1,1,1,1,1,1,1) ([decimal]0.02) 0

$outcomes += Make-Outcome 'O3' 'Core endurance' ([decimal]0.40) `
 (DArray '381,384,388,392,396,400,404,408,412,416') `
 (DArray '0.005,0.015,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020') `
 (DArray '0.02,0.03,0.03,0.03,0.025,0.025,0.02,0.02,0.02,0.02') `
 (DArray '0.00,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02') `
 (DArray '0.548,0.550,0.552,0.553,0.554,0.555,0.555,0.555,0.555,0.555') `
 (DArray '0.112,0.115,0.117,0.118,0.119,0.119,0.118,0.117,0.116,0.115') `
 (DArray '0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24') `
 (DArray '0.032,0.032,0.032,0.031,0.031,0.031,0.030,0.030,0.030,0.030') `
 (DArray '0.048,0.048,0.047,0.047,0.046,0.046,0.045,0.045,0.044,0.044') `
 (DArray '0.106,0.106,0.106,0.105,0.105,0.104,0.104,0.103,0.103,0.102') `
 (DArray '0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001') `
 (DArray '0.250,0.250,0.252,0.253,0.254,0.255,0.255,0.254,0.253,0.252') `
 (DArray '0.45,0.45,0.44,0.44,0.43,0.43,0.42,0.42,0.41,0.41') `
 @(0,0,0,0,0,0,0,0,0,0) ([decimal]0.015) 0

$outcomes += Make-Outcome 'O4' 'Expansion overreach' ([decimal]0.08) `
 (DArray '390,405,420,435,450,460,470,480,488,494') `
 (DArray '-0.005,0.000,0.005,0.005,0.005,0.010,0.015,0.020,0.020,0.020') `
 (DArray '0.05,0.05,0.05,0.05,0.04,0.04,0.03,0.03,0.03,0.03') `
 (DArray '0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03') `
 (DArray '0.545,0.543,0.540,0.537,0.535,0.532,0.530,0.530,0.531,0.532') `
 (DArray '0.100,0.095,0.090,0.085,0.080,0.075,0.075,0.076,0.077,0.078') `
 (DArray '0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24') `
 (DArray '0.033,0.035,0.037,0.039,0.040,0.040,0.040,0.040,0.040,0.040') `
 (DArray '0.065,0.070,0.075,0.080,0.080,0.078,0.075,0.072,0.069,0.066') `
 (DArray '0.120,0.130,0.140,0.150,0.155,0.160,0.160,0.160,0.158,0.155') `
 (DArray '0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004') `
 (DArray '0.240,0.235,0.230,0.225,0.220,0.215,0.210,0.208,0.205,0.202') `
 (DArray '0.44,0.43,0.42,0.41,0.40,0.39,0.38,0.37,0.36,0.35') `
 @(0,0,0,0,0,0,0,0,0,0) ([decimal]0.015) 0

$outcomes += Make-Outcome 'O5' 'Relevance fade' ([decimal]0.21) `
 (DArray '365,352,339,326,313,300,289,280,274,270') `
 (DArray '-0.02,-0.02,-0.015,-0.015,-0.01,-0.005,0.00,0.005,0.01,0.015') `
 (DArray '-0.08,-0.07,-0.06,-0.05,-0.04,-0.03,-0.02,-0.01,0.00,0.005') `
 (DArray '-0.08,-0.07,-0.06,-0.05,-0.04,-0.03,-0.02,-0.01,0.00,0.005') `
 (DArray '0.520,0.510,0.500,0.490,0.480,0.475,0.470,0.468,0.468,0.470') `
 (DArray '0.070,0.060,0.050,0.040,0.030,0.025,0.020,0.020,0.022,0.025') `
 (DArray '0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24') `
 (DArray '0.032,0.032,0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.025') `
 (DArray '0.035,0.033,0.031,0.029,0.027,0.026,0.025,0.025,0.025,0.025') `
 (DArray '0.100,0.095,0.090,0.085,0.080,0.075,0.070,0.065,0.062,0.060') `
 (DArray '0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002') `
 (DArray '0.220,0.200,0.180,0.160,0.145,0.135,0.125,0.120,0.120,0.120') `
 (DArray '0.35,0.32,0.30,0.28,0.25,0.22,0.20,0.18,0.17,0.16') `
 @(0,0,0,0,0,0,0,0,0,0) ([decimal]0.005) 0

$outcomes += Make-Outcome 'O6' 'Capital crisis' ([decimal]0.01) `
 (DArray '340,300,0,0,0,0,0,0,0,0') `
 (DArray '-0.08,-0.12,0,0,0,0,0,0,0,0') `
 (DArray '-0.30,-0.40,-1,0,0,0,0,0,0,0') `
 (DArray '-0.30,-0.40,-1,0,0,0,0,0,0,0') `
 (DArray '0.450,0.400,0,0,0,0,0,0,0,0') `
 (DArray '-0.100,-0.200,0,0,0,0,0,0,0,0') `
 (DArray '0,0,0,0,0,0,0,0,0,0') `
 (DArray '0.035,0.030,0,0,0,0,0,0,0,0') `
 (DArray '0.030,0.010,0,0,0,0,0,0,0,0') `
 (DArray '0.140,0.220,0,0,0,0,0,0,0,0') `
 (DArray '0.010,0.020,0,0,0,0,0,0,0,0') `
 (DArray '0.100,0.050,0,0,0,0,0,0,0,0') `
 (DArray '-0.10,-0.20,0,0,0,0,0,0,0,0') `
 @(0,0,0,0,0,0,0,0,0,0) ([decimal]0) 2

function F1([decimal]$x) { return ('{0:N1}' -f $x) }
function F2([decimal]$x) { return ('{0:N2}' -f $x) }
function P1([decimal]$x) { return ('{0:N1}%' -f ($x*[decimal]100)) }

foreach ($o in $outcomes) {
    "### $($o.Id) $($o.Name)"
    '| P | End | Stores | DTC prod. | DTC rev. | Commercial | Franchise | Revenue | Growth |'
    '|---:|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $o.Rows) {
        if (($o.RestructurePeriod -gt 0) -and ($row.Period -gt $o.RestructurePeriod)) { continue }
        "| $($row.Period) | $($row.EndDate) | $(F1 $row.Count) | $(F2 $row.Prod) | $(F1 $row.Dtc) | $(F1 $row.Commercial) | $(F1 $row.Franchise) | $(F1 $row.Revenue) | $(P1 $row.Growth) |"
    }
    ''
    '| P | Gross profit | SG&A incl. SBC | SBC in SG&A | Net interest | Pretax | Tax | NI common | D&A | Capex | WC inv. | Other reinv. | Owner cash |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $o.Rows) {
        if (($o.RestructurePeriod -gt 0) -and ($row.Period -gt $o.RestructurePeriod)) { continue }
        "| $($row.Period) | $(F1 $row.GrossProfit) | $(F1 $row.Sga) | $(F1 $row.Sbc) | 0.0 | $(F1 $row.Pretax) | $(F1 $row.Tax) | $(F1 $row.NetIncome) | $(F1 $row.Da) | $(F1 $row.Capex) | $(F1 $row.WcInvestment) | $(F1 $row.OtherReinvestment) | $(F1 $row.OwnerCash) |"
    }
    ''
    '| P | Operating NWC | Net PPE | Other op. assets | Invested capital | Operating cash | Debt | Owner distribution/(funding) | Cumulative owner flow |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $o.Rows) {
        if (($o.RestructurePeriod -gt 0) -and ($row.Period -gt $o.RestructurePeriod)) { continue }
        "| $($row.Period) | $(F1 $row.Nwc) | $(F1 $row.Ppe) | $(F1 $row.OtherAssets) | $(F1 $row.InvestedCapital) | $(F1 $row.Cash) | $(F1 $row.Debt) | $(F1 $row.OwnerDistribution) | $(F1 $row.CumOwner) |"
    }
    ''
    '| P | External share | Replenishment/recurrence | External contribution | E pass | Real DTC/end store | DTC contribution | C pass | R pass |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $o.Rows) {
        if (($o.RestructurePeriod -gt 0) -and ($row.Period -gt $o.RestructurePeriod)) { continue }
        "| $($row.Period) | $(P1 $row.ExternalShare) | $($row.Recurring) | $(P1 $row.ExternalContribution) | $($row.EPass) | $(F2 $row.RealDtcPerEnding) | $(P1 $row.DtcContribution) | $($row.CPass) | $($row.RPass) |"
    }
    ''
    "K: P6-P10 owner-cash margin=$(P1 $o.KMargin); pass=$($o.KPass)."
    "Terminal: g=$(P1 $o.TerminalGrowth); revenue=$(F1 $o.TerminalRevenue); NI=$(F1 $o.TerminalNi); D&A=$(F1 $o.TerminalDa); capex=$(F1 $o.TerminalCapex); WC investment=$(F1 $o.TerminalWcInvestment); other reinvestment=$(F1 $o.TerminalOther); total reinvestment=$(F1 $o.TerminalReinvestment); owner cash=$(F1 $o.TerminalOwnerCash); reinvestment rate=$(P1 $o.ReinvestmentRate); g/reinvestment=$(P1 $o.ImpliedRonic); balance-sheet incremental return=$(P1 $o.BsRonic)."
    "Value: PV explicit=$(F1 $o.PvFlows); terminal value at P10=$(F1 $o.TerminalValue); PV terminal=$(F1 $o.TerminalPv); unfloored equity=$(F1 $o.UnflooredEquity); unfloored/share=$(F2 $o.UnflooredPerShare); reported/share=$(F2 $o.PerShare); rate sensitivity 8.18%/9.18%/10.18%=$(F2 $o.RateValues[0])/$(F2 $o.RateValues[1])/$(F2 $o.RateValues[2]); P5-ratios-held sensitivity=$(F2 $o.PrefadePerShare)."
    ''
}

$scenario = [decimal]0
foreach ($o in $outcomes) { $scenario += $o.Probability * $o.PerShare }
"Scenario value=$(F2 $scenario)"
"Probability sum=$(F2 (($outcomes | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum))"
