$ErrorActionPreference = 'Stop'

# Independent refute-stage reconstruction. Money is USD millions.
# Inputs below are the driver assumptions stated in model.md/model_calc.ps1;
# no modeled annual cash-flow or valuation output is imported.
$rate = [decimal]0.0918
$shares = [decimal]12.330489
$p0Dtc = [decimal]471.742
$p0Commercial = [decimal]41.533
$p0Franchise = [decimal]4.476
$p0Stores = [decimal]379
$p0Nwc = [decimal]55
$p0Ppe = [decimal]81.5
$p0Other = [decimal]12.4
$inflation = [decimal]0.02
$coreThreshold = [decimal]1.120232

function A([string]$s) {
    $a = @()
    foreach ($v in ($s -split ',')) { $a += [decimal]$v }
    return $a
}

function DF([decimal]$r, [int]$n) {
    $f = [decimal]1
    if ($n -gt 0) { 1..$n | ForEach-Object { $f *= ([decimal]1 + $r) } }
    return $f
}

function Case(
    [string]$id, [decimal]$probability,
    [string]$stores, [string]$prodGrowth, [string]$commercialGrowth, [string]$franchiseGrowth,
    [string]$grossMargin, [string]$pretaxMargin, [string]$taxRate,
    [string]$daRate, [string]$capexRate, [string]$nwcRate, [string]$otherRate,
    [string]$dtcContribution, [string]$externalContribution, [string]$recurring,
    [decimal]$terminalGrowth, [int]$restructurePeriod
) {
    [pscustomobject]@{
        Id=$id; Probability=$probability; Stores=A $stores; ProdGrowth=A $prodGrowth;
        CommercialGrowth=A $commercialGrowth; FranchiseGrowth=A $franchiseGrowth;
        GrossMargin=A $grossMargin; PretaxMargin=A $pretaxMargin; TaxRate=A $taxRate;
        DaRate=A $daRate; CapexRate=A $capexRate; NwcRate=A $nwcRate; OtherRate=A $otherRate;
        DtcContribution=A $dtcContribution; ExternalContribution=A $externalContribution;
        Recurring=A $recurring; TerminalGrowth=$terminalGrowth; RestructurePeriod=$restructurePeriod
    }
}

$cases = @()
$cases += Case 'O1' 0.18 `
 '384,390,397,404,411,418,425,432,439,446' `
 '0.015,0.025,0.030,0.030,0.028,0.025,0.023,0.022,0.021,0.020' `
 '0.15,0.18,0.16,0.14,0.12,0.10,0.09,0.08,0.07,0.06' `
 '0.04,0.06,0.06,0.05,0.05,0.04,0.04,0.03,0.03,0.03' `
 '0.550,0.555,0.560,0.563,0.565,0.565,0.564,0.563,0.562,0.561' `
 '0.120,0.127,0.132,0.135,0.136,0.135,0.133,0.131,0.129,0.127' `
 '0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24' `
 '0.032,0.032,0.032,0.032,0.031,0.031,0.030,0.030,0.030,0.030' `
 '0.050,0.052,0.052,0.051,0.050,0.049,0.048,0.047,0.046,0.045' `
 '0.108,0.110,0.110,0.108,0.105,0.103,0.101,0.100,0.099,0.098' `
 '0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002' `
 '0.250,0.255,0.260,0.265,0.268,0.268,0.267,0.265,0.263,0.260' `
 '0.45,0.46,0.47,0.48,0.48,0.47,0.46,0.45,0.44,0.43' `
 '0,1,1,1,1,1,1,1,1,1' 0.02 0

$cases += Case 'O2' 0.12 `
 '379,376,372,368,364,360,356,352,348,344' `
 '-0.005,-0.005,-0.005,-0.005,-0.005,-0.005,-0.003,0,0.003,0.005' `
 '0.22,0.22,0.20,0.18,0.16,0.14,0.12,0.11,0.10,0.09' `
 '0.08,0.08,0.07,0.07,0.06,0.06,0.05,0.05,0.04,0.04' `
 '0.550,0.554,0.558,0.560,0.562,0.563,0.563,0.562,0.561,0.560' `
 '0.115,0.120,0.124,0.126,0.127,0.127,0.126,0.125,0.123,0.121' `
 '0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24' `
 '0.031,0.031,0.030,0.030,0.029,0.029,0.028,0.028,0.027,0.027' `
 '0.048,0.048,0.047,0.047,0.046,0.046,0.046,0.046,0.045,0.045' `
 '0.110,0.112,0.114,0.116,0.118,0.120,0.120,0.120,0.120,0.120' `
 '0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001' `
 '0.240,0.230,0.220,0.210,0.200,0.190,0.180,0.170,0.160,0.150' `
 '0.47,0.48,0.49,0.49,0.48,0.47,0.46,0.45,0.44,0.43' `
 '0,1,1,1,1,1,1,1,1,1' 0.02 0

$cases += Case 'O3' 0.40 `
 '381,384,388,392,396,400,404,408,412,416' `
 '0.005,0.015,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020' `
 '0.02,0.03,0.03,0.03,0.025,0.025,0.02,0.02,0.02,0.02' `
 '0,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02' `
 '0.548,0.550,0.552,0.553,0.554,0.555,0.555,0.555,0.555,0.555' `
 '0.112,0.115,0.117,0.118,0.119,0.119,0.118,0.117,0.116,0.115' `
 '0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24' `
 '0.032,0.032,0.032,0.031,0.031,0.031,0.030,0.030,0.030,0.030' `
 '0.048,0.048,0.047,0.047,0.046,0.046,0.045,0.045,0.044,0.044' `
 '0.106,0.106,0.106,0.105,0.105,0.104,0.104,0.103,0.103,0.102' `
 '0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001' `
 '0.250,0.250,0.252,0.253,0.254,0.255,0.255,0.254,0.253,0.252' `
 '0.45,0.45,0.44,0.44,0.43,0.43,0.42,0.42,0.41,0.41' `
 '0,0,0,0,0,0,0,0,0,0' 0.015 0

$cases += Case 'O4' 0.08 `
 '390,405,420,435,450,460,470,480,488,494' `
 '-0.005,0,0.005,0.005,0.005,0.010,0.015,0.020,0.020,0.020' `
 '0.05,0.05,0.05,0.05,0.04,0.04,0.03,0.03,0.03,0.03' `
 '0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03,0.03' `
 '0.545,0.543,0.540,0.537,0.535,0.532,0.530,0.530,0.531,0.532' `
 '0.100,0.095,0.090,0.085,0.080,0.075,0.075,0.076,0.077,0.078' `
 '0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24' `
 '0.033,0.035,0.037,0.039,0.040,0.040,0.040,0.040,0.040,0.040' `
 '0.065,0.070,0.075,0.080,0.080,0.078,0.075,0.072,0.069,0.066' `
 '0.120,0.130,0.140,0.150,0.155,0.160,0.160,0.160,0.158,0.155' `
 '0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004,0.004' `
 '0.240,0.235,0.230,0.225,0.220,0.215,0.210,0.208,0.205,0.202' `
 '0.44,0.43,0.42,0.41,0.40,0.39,0.38,0.37,0.36,0.35' `
 '0,0,0,0,0,0,0,0,0,0' 0.015 0

$cases += Case 'O5' 0.21 `
 '365,352,339,326,313,300,289,280,274,270' `
 '-0.02,-0.02,-0.015,-0.015,-0.01,-0.005,0,0.005,0.01,0.015' `
 '-0.08,-0.07,-0.06,-0.05,-0.04,-0.03,-0.02,-0.01,0,0.005' `
 '-0.08,-0.07,-0.06,-0.05,-0.04,-0.03,-0.02,-0.01,0,0.005' `
 '0.520,0.510,0.500,0.490,0.480,0.475,0.470,0.468,0.468,0.470' `
 '0.070,0.060,0.050,0.040,0.030,0.025,0.020,0.020,0.022,0.025' `
 '0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24' `
 '0.032,0.032,0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.025' `
 '0.035,0.033,0.031,0.029,0.027,0.026,0.025,0.025,0.025,0.025' `
 '0.100,0.095,0.090,0.085,0.080,0.075,0.070,0.065,0.062,0.060' `
 '0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002,0.002' `
 '0.220,0.200,0.180,0.160,0.145,0.135,0.125,0.120,0.120,0.120' `
 '0.35,0.32,0.30,0.28,0.25,0.22,0.20,0.18,0.17,0.16' `
 '0,0,0,0,0,0,0,0,0,0' 0.005 0

$cases += Case 'O6' 0.01 `
 '340,300,0,0,0,0,0,0,0,0' `
 '-0.08,-0.12,0,0,0,0,0,0,0,0' `
 '-0.30,-0.40,-1,0,0,0,0,0,0,0' `
 '-0.30,-0.40,-1,0,0,0,0,0,0,0' `
 '0.450,0.400,0,0,0,0,0,0,0,0' `
 '-0.100,-0.200,0,0,0,0,0,0,0,0' `
 '0,0,0,0,0,0,0,0,0,0' `
 '0.035,0.030,0,0,0,0,0,0,0,0' `
 '0.030,0.010,0,0,0,0,0,0,0,0' `
 '0.140,0.220,0,0,0,0,0,0,0,0' `
 '0.010,0.020,0,0,0,0,0,0,0,0' `
 '0.100,0.050,0,0,0,0,0,0,0,0' `
 '-0.10,-0.20,0,0,0,0,0,0,0,0' `
 '0,0,0,0,0,0,0,0,0,0' 0 2

function Rebuild($c) {
    $prod = $p0Dtc / $p0Stores
    $commercial = $p0Commercial
    $franchise = $p0Franchise
    $priorRevenue = $p0Dtc + $p0Commercial + $p0Franchise
    $priorNwc = $p0Nwc
    $ppe = $p0Ppe
    $otherAssets = $p0Other
    $inflationFactor = [decimal]1
    $pv = [decimal]0
    $rows = @()
    $maxError = [decimal]0

    for ($i=0; $i -lt 10; $i++) {
        $p = $i + 1
        if (($c.RestructurePeriod -gt 0) -and ($p -gt $c.RestructurePeriod)) { break }
        $prod *= ([decimal]1 + $c.ProdGrowth[$i])
        $dtc = $c.Stores[$i] * $prod
        $commercial *= ([decimal]1 + $c.CommercialGrowth[$i])
        $franchise *= ([decimal]1 + $c.FranchiseGrowth[$i])
        $revenue = $dtc + $commercial + $franchise
        $grossProfit = $revenue * $c.GrossMargin[$i]
        $pretax = $revenue * $c.PretaxMargin[$i]
        $sga = $grossProfit - $pretax
        $tax = [decimal]0
        if ($pretax -gt 0) { $tax = $pretax * $c.TaxRate[$i] }
        $nopat = $pretax - $tax
        $da = $revenue * $c.DaRate[$i]
        $capex = $revenue * $c.CapexRate[$i]
        $nwc = $revenue * $c.NwcRate[$i]
        $wcInvestment = $nwc - $priorNwc
        $otherReinvestment = $revenue * $c.OtherRate[$i]
        $ownerCash = $nopat + $da - $capex - $wcInvestment - $otherReinvestment
        $priorPpe = $ppe
        $priorOtherAssets = $otherAssets
        $ppe += $capex - ([decimal]0.95 * $da)
        $otherAssets += $otherReinvestment - ([decimal]0.05 * $da)
        $investedCapital = $nwc + $ppe + $otherAssets
        $pv += $ownerCash / (DF $rate $p)
        $inflationFactor *= ([decimal]1 + $inflation)
        $externalShare = ($commercial + $franchise) / $revenue
        $realDtcPerStore = ($dtc / $c.Stores[$i]) / $inflationFactor
        $e = (($externalShare -ge [decimal]0.12) -and ($c.Recurring[$i] -eq 1) -and ($c.ExternalContribution[$i] -gt 0))
        $core = (($realDtcPerStore -ge $coreThreshold) -and ($c.DtcContribution[$i] -ge [decimal]0.20))
        $rEvent = (($c.RestructurePeriod -gt 0) -and ($p -ge $c.RestructurePeriod))
        $growth = ($revenue / $priorRevenue) - [decimal]1

        $errors = @(
            ($revenue - $dtc - $commercial - $franchise),
            ($grossProfit - $sga - $pretax),
            ($ownerCash - ($nopat + $da - $capex - $wcInvestment - $otherReinvestment)),
            ($ppe - ($priorPpe + $capex - ([decimal]0.95 * $da))),
            ($otherAssets - ($priorOtherAssets + $otherReinvestment - ([decimal]0.05 * $da))),
            ($investedCapital - $nwc - $ppe - $otherAssets)
        )
        foreach ($err in $errors) { if ($err -lt 0) { $err = -$err }; if ($err -gt $maxError) { $maxError=$err } }

        $rows += [pscustomobject]@{
            P=$p; Revenue=$revenue; Growth=$growth; Pretax=$pretax; Nopat=$nopat; Da=$da; Capex=$capex;
            Nwc=$nwc; WcInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; OwnerCash=$ownerCash;
            Ppe=$ppe; OtherAssets=$otherAssets; InvestedCapital=$investedCapital; E=$e; C=$core; R=$rEvent
        }
        $priorRevenue = $revenue
        $priorNwc = $nwc
    }

    $kCash=[decimal]0; $kRevenue=[decimal]0
    foreach ($row in $rows) { if ($row.P -ge 6) { $kCash += $row.OwnerCash; $kRevenue += $row.Revenue } }
    $kMargin=[decimal]0; if ($kRevenue -ne 0) { $kMargin=$kCash/$kRevenue }

    $terminalValue=[decimal]0; $pvTerminal=[decimal]0; $terminalOwnerCash=[decimal]0
    $terminalNopat=[decimal]0; $terminalReinvestment=[decimal]0; $impliedReturn=[decimal]0
    $sameYearBalanceReturn=[decimal]0; $forwardBalanceReturn=[decimal]0
    if ($c.RestructurePeriod -eq 0) {
        $last=$rows[$rows.Count-1]
        $terminalRevenue=$last.Revenue*([decimal]1+$c.TerminalGrowth)
        $terminalPretax=$terminalRevenue*$c.PretaxMargin[9]
        $terminalNopat=$terminalPretax*([decimal]1-$c.TaxRate[9])
        $terminalDa=$terminalRevenue*$c.DaRate[9]
        $terminalCapex=$terminalRevenue*$c.CapexRate[9]
        $terminalNwc=$terminalRevenue*$c.NwcRate[9]
        $terminalWc=$terminalNwc-$last.Nwc
        $terminalOther=$terminalRevenue*$c.OtherRate[9]
        $terminalReinvestment=$terminalCapex-$terminalDa+$terminalWc+$terminalOther
        $terminalOwnerCash=$terminalNopat-$terminalReinvestment
        $reinvestmentRate=$terminalReinvestment/$terminalNopat
        $impliedReturn=$c.TerminalGrowth/$reinvestmentRate
        $terminalPpe=$last.Ppe+$terminalCapex-([decimal]0.95*$terminalDa)
        $terminalOtherAssets=$last.OtherAssets+$terminalOther-([decimal]0.05*$terminalDa)
        $terminalIc=$terminalNwc+$terminalPpe+$terminalOtherAssets
        # The P10->P11 invested-capital addition funds P11->P12 NOPAT growth.
        # The old model compared it with P10->P11 NOPAT growth, understating RONIC by 1/(1+g).
        $sameYearBalanceReturn=($terminalNopat-$last.Nopat)/($terminalIc-$last.InvestedCapital)
        $forwardBalanceReturn=($terminalNopat*$c.TerminalGrowth)/($terminalIc-$last.InvestedCapital)
        $terminalValue=$terminalOwnerCash/($rate-$c.TerminalGrowth)
        $pvTerminal=$terminalValue/(DF $rate 10)
    }
    $unfloored=$pv+$pvTerminal
    $perShare=$unfloored/$shares
    if ($perShare -lt 0) { $perShare=[decimal]0 }

    # Independent pre-fade check: retain P5 growth and P5 financial ratios through P10 and P11.
    $prefadePv=[decimal]0
    if ($c.RestructurePeriod -eq 0) {
        for($i=0;$i -lt 5;$i++){$prefadePv += $rows[$i].OwnerCash/(DF $rate ($i+1))}
        $p5=$rows[4]; $pfRevenue=$p5.Revenue; $pfNwc=$p5.Nwc; $pfOwnerCash=[decimal]0
        for($p=6;$p -le 10;$p++){
            $pfRevenue*=([decimal]1+$p5.Growth)
            $pfNopat=$pfRevenue*$c.PretaxMargin[4]*([decimal]1-$c.TaxRate[4])
            $pfDa=$pfRevenue*$c.DaRate[4]; $pfCapex=$pfRevenue*$c.CapexRate[4]
            $pfNewNwc=$pfRevenue*$c.NwcRate[4]; $pfWc=$pfNewNwc-$pfNwc; $pfOther=$pfRevenue*$c.OtherRate[4]
            $pfOwnerCash=$pfNopat+$pfDa-$pfCapex-$pfWc-$pfOther
            $prefadePv += $pfOwnerCash/(DF $rate $p); $pfNwc=$pfNewNwc
        }
        $pfRevenue*=([decimal]1+$p5.Growth)
        $pfNopat=$pfRevenue*$c.PretaxMargin[4]*([decimal]1-$c.TaxRate[4])
        $pfDa=$pfRevenue*$c.DaRate[4]; $pfCapex=$pfRevenue*$c.CapexRate[4]
        $pfNewNwc=$pfRevenue*$c.NwcRate[4]; $pfWc=$pfNewNwc-$pfNwc; $pfOther=$pfRevenue*$c.OtherRate[4]
        $pfOwnerCash=$pfNopat+$pfDa-$pfCapex-$pfWc-$pfOther
        $prefadePv += ($pfOwnerCash/($rate-$p5.Growth))/(DF $rate 10)
    } else { $prefadePv=$unfloored }
    $prefadePerShare=$prefadePv/$shares; if($prefadePerShare -lt 0){$prefadePerShare=0}

    [pscustomobject]@{
        Id=$c.Id; Probability=$c.Probability; Rows=$rows; PvExplicit=$pv; TerminalValue=$terminalValue;
        PvTerminal=$pvTerminal; Unfloored=$unfloored; UnflooredPerShare=$unfloored/$shares; PerShare=$perShare;
        KMargin=$kMargin; TerminalNopat=$terminalNopat; TerminalReinvestment=$terminalReinvestment;
        TerminalOwnerCash=$terminalOwnerCash; ImpliedReturn=$impliedReturn;
        SameYearBalanceReturn=$sameYearBalanceReturn; ForwardBalanceReturn=$forwardBalanceReturn;
        PrefadePerShare=$prefadePerShare; MaxIdentityError=$maxError
    }
}

"known-test=$([decimal]2+[decimal]2)"

# Shared TTM reconstruction from the annual and interim filings, USD thousands.
$ttmRevenue=[decimal]529832+[decimal]240561-[decimal]252642
$ttmNetIncome=[decimal]52203+[decimal]27059-[decimal]27686
$ttmDa=[decimal]14952+[decimal]8114-[decimal]7368
$ttmCapex=[decimal]25545+[decimal]15421-[decimal]6328
$fyWc=[decimal]5526; $cyWc=[decimal]8876; $pyWc=[decimal]3782
$ttmWc=$fyWc+$cyWc-$pyWc
$ttmOther=[decimal]272+[decimal]66-[decimal]0
$normalizedNetIncome=$ttmNetIncome-[decimal]5338
$ttmOwnerCash=$normalizedNetIncome+$ttmDa-$ttmCapex-$ttmWc-$ttmOther
$recomputedRate=([decimal]4.98/[decimal]100)+([decimal]4.20/[decimal]100)
"TTM|revenue=$ttmRevenue|netIncome=$ttmNetIncome|DA=$ttmDa|capex=$ttmCapex|WC=$ttmWc|other=$ttmOther|normalizedNI=$normalizedNetIncome|ownerCash=$ttmOwnerCash"
"rate=$recomputedRate"

$results=@()
foreach($c in $cases){$results += Rebuild $c}
$probabilitySum=[decimal]0; $scenario=[decimal]0
foreach($x in $results){
    $probabilitySum += $x.Probability
    $scenario += $x.Probability*$x.PerShare
    $last=$x.Rows[$x.Rows.Count-1]
    "$($x.Id)|value=$($x.PerShare)|unfloored=$($x.UnflooredPerShare)|PVexplicit=$($x.PvExplicit)|PVterminal=$($x.PvTerminal)|TV=$($x.TerminalValue)|K=$($x.KMargin)|E=$($last.E)|C=$($last.C)|R=$($last.R)|RONIC=$($x.ImpliedReturn)|oldSameYearBSRONIC=$($x.SameYearBalanceReturn)|forwardBSRONIC=$($x.ForwardBalanceReturn)|prefade=$($x.PrefadePerShare)|maxError=$($x.MaxIdentityError)"
}
"probability=$probabilitySum|scenario=$scenario"

# Applied correction: O1 has no demonstrated structural economic rent, so terminal RONIC cannot exceed r.
$o1=$results | Where-Object Id -eq 'O1'
$requiredO1Reinvestment=$o1.TerminalNopat*$cases[0].TerminalGrowth/$rate
$correctedO1OwnerCash=$o1.TerminalNopat-$requiredO1Reinvestment
$correctedO1Tv=$correctedO1OwnerCash/($rate-$cases[0].TerminalGrowth)
$correctedO1PvTerminal=$correctedO1Tv/(DF $rate 10)
$correctedO1Equity=$o1.PvExplicit+$correctedO1PvTerminal
$correctedO1PerShare=$correctedO1Equity/$shares
$correctedScenario=$scenario+$o1.Probability*($correctedO1PerShare-$o1.PerShare)
"correction|O1reinvestment=$requiredO1Reinvestment|O1ownerCash=$correctedO1OwnerCash|O1TV=$correctedO1Tv|O1PVterminal=$correctedO1PvTerminal|O1PS=$correctedO1PerShare|scenario=$correctedScenario"

# Unapplied joint sensitivity: valuation-date cash still equals the latest filed $13.601m,
# so owners supply $1.399m to reach the accepted $15m operating floor.
$cashShortfallPerShare=-([decimal]1.399/$shares)
$cashShortfallWeighted=$cashShortfallPerShare*([decimal]0.99)
"unappliedCashSensitivity|perOperatingShare=$cashShortfallPerShare|weighted=$cashShortfallWeighted"
