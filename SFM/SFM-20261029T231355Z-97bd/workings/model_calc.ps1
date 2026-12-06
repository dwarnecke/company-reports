$ErrorActionPreference = 'Stop'

# Reproducibility test and common inputs, $ millions except per-share data.
$known = [decimal]2 + [decimal]3
"Known decimal test: 2 + 3 = $known"

$r = [decimal]0.0918
$shares = [decimal]92.770635
$excessCash = [decimal]78.664
$financeObligations = [decimal]133.086
$baseRevenue = [decimal]9108.394
$baseNwc = [decimal]-55.884
$baseOperatingCash = [decimal]150
$cashRatio = $baseOperatingCash / $baseRevenue
$basePpe = [decimal]1246.011
$baseRou = [decimal]1863.438
$rouRatio = $baseRou / $baseRevenue
$baseLeaseLiability = [decimal]2102.475
$leaseLiabilityRatio = $baseLeaseLiability / $baseRevenue
$fixedOperatingAssets = [decimal]613.746 # goodwill + intangible assets + other operating assets
$taxRate = [decimal]0.25
$interestRatio = [decimal]0.0003

$dates = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')

function DecArray([string]$s) {
    $a = @()
    $s.Split(',') | ForEach-Object { $a += [decimal]$_.Trim() }
    return $a
}

function New-Config(
    [string]$id,[string]$name,[decimal]$prob,[decimal]$g,
    [string]$tx,[string]$ticket,[string]$store,[string]$factor,
    [string]$gross,[string]$ebit,[string]$da,[string]$capex,[string]$nwc,
    [string]$sbc,[string]$closure,[string]$brand,[string]$ecom,[string]$identified
) {
    return @{
        Id=$id; Name=$name; Probability=$prob; G=$g;
        Tx=(DecArray $tx); Ticket=(DecArray $ticket); Store=(DecArray $store); Factor=(DecArray $factor);
        Gross=(DecArray $gross); Ebit=(DecArray $ebit); Da=(DecArray $da); Capex=(DecArray $capex); Nwc=(DecArray $nwc);
        Sbc=(DecArray $sbc); Closure=(DecArray $closure);
        Brand=(DecArray $brand); Ecom=(DecArray $ecom); Identified=(DecArray $identified)
    }
}

$configs = @()
$configs += New-Config 'O1' 'Health Flywheel' ([decimal]0.14) ([decimal]0.02) `
 '-0.010,0.005,0.015,0.020,0.020,0.018,0.015,0.012,0.008,0.003' `
 '0.018,0.015,0.015,0.016,0.016,0.016,0.017,0.017,0.017,0.017' `
 '0.080,0.085,0.090,0.090,0.085,0.070,0.055,0.040,0.025,0.015' `
 '0.68,0.68,0.69,0.69,0.70,0.70,0.70,0.70,0.70,0.70' `
 '0.370,0.374,0.380,0.385,0.389,0.390,0.388,0.382,0.373,0.360' `
 '0.054,0.060,0.070,0.080,0.085,0.088,0.085,0.078,0.065,0.048' `
 '0.0200,0.0205,0.0210,0.0210,0.0205,0.0200,0.0195,0.0190,0.0185,0.0180' `
 '0.0400,0.0380,0.0350,0.0320,0.0290,0.0280,0.0270,0.0260,0.0260,0.0265' `
 '-0.0060,-0.0062,-0.0064,-0.0065,-0.0065,-0.0065,-0.0065,-0.0065,-0.0065,-0.0065' `
 '0.0032,0.0032,0.0032,0.0031,0.0031,0.0031,0.0030,0.0030,0.0030,0.0030' `
 '0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005' `
 '27,28.5,30,31,32,33,34,35,35.5,36' `
 '17.5,18.5,20,21,22,23,24,25,25.5,26' `
 '58,61,65,68,70,72,74,75,76,77'

$configs += New-Config 'O2' 'Value Repair' ([decimal]0.39) ([decimal]0.02) `
 '-0.018,-0.005,0.003,0.008,0.010,0.008,0.006,0.004,0.003,0.002' `
 '0.017,0.015,0.016,0.016,0.017,0.017,0.017,0.018,0.018,0.018' `
 '0.075,0.080,0.080,0.075,0.070,0.060,0.050,0.040,0.030,0.015' `
 '0.66,0.67,0.68,0.68,0.69,0.69,0.70,0.70,0.70,0.70' `
 '0.368,0.365,0.370,0.373,0.374,0.372,0.369,0.365,0.360,0.356' `
 '0.052,0.054,0.058,0.061,0.062,0.060,0.056,0.052,0.048,0.045' `
 '0.0200,0.0205,0.0210,0.0210,0.0205,0.0200,0.0195,0.0190,0.0185,0.0180' `
 '0.0380,0.0360,0.0340,0.0320,0.0300,0.0290,0.0280,0.0270,0.0265,0.0260' `
 '-0.0055,-0.0058,-0.0060,-0.0060,-0.0060,-0.0060,-0.0060,-0.0060,-0.0060,-0.0060' `
 '0.0032,0.0032,0.0032,0.0031,0.0031,0.0031,0.0030,0.0030,0.0030,0.0030' `
 '0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005,0.0005' `
 '27,28,29,29.5,30,30.5,31,31.5,32,32.5' `
 '17.5,18.5,19,19.5,20,20.5,21,21.5,22,22.5' `
 '58,60,62,64,65,66,67,68,69,70'

$configs += New-Config 'O3' 'Expansion Mask' ([decimal]0.31) ([decimal]0.02) `
 '-0.025,-0.020,-0.015,-0.012,-0.010,-0.008,-0.006,-0.005,-0.003,-0.002' `
 '0.018,0.018,0.018,0.018,0.019,0.019,0.020,0.020,0.020,0.020' `
 '0.080,0.080,0.070,0.070,0.065,0.060,0.050,0.040,0.030,0.010' `
 '0.65,0.65,0.66,0.66,0.67,0.68,0.69,0.70,0.70,0.70' `
 '0.374,0.370,0.368,0.367,0.367,0.366,0.365,0.363,0.360,0.356' `
 '0.047,0.046,0.045,0.045,0.046,0.046,0.045,0.044,0.0425,0.041' `
 '0.0200,0.0205,0.0210,0.0215,0.0215,0.0210,0.0205,0.0200,0.0190,0.0180' `
 '0.0390,0.0380,0.0360,0.0350,0.0330,0.0310,0.0290,0.0275,0.0265,0.0255' `
 '-0.0045,-0.0040,-0.0035,-0.0030,-0.0025,-0.0020,-0.0015,-0.0010,-0.0005,0.0000' `
 '0.0032,0.0032,0.0032,0.0031,0.0031,0.0031,0.0030,0.0030,0.0030,0.0030' `
 '0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010,0.0010' `
 '27,27.5,28,28.5,29,29.5,30,30.5,31,31.5' `
 '17.5,18,18.5,19,19.5,20,20.5,21,21.5,22' `
 '57,58,59,60,61,62,63,64,65,66'

$configs += New-Config 'O4' 'Solvent Impairment' ([decimal]0.15) ([decimal]0.01) `
 '-0.035,-0.030,-0.025,-0.020,-0.015,-0.010,-0.008,-0.006,-0.005,-0.005' `
 '0.015,0.015,0.015,0.015,0.015,0.015,0.017,0.018,0.018,0.015' `
 '0.050,0.030,0.010,0.000,-0.010,-0.020,-0.020,-0.010,0.000,0.005' `
 '0.62,0.62,0.63,0.64,0.65,0.70,0.75,0.75,0.70,0.65' `
 '0.365,0.355,0.345,0.338,0.334,0.333,0.334,0.336,0.338,0.340' `
 '0.035,0.028,0.020,0.015,0.012,0.013,0.015,0.018,0.021,0.023' `
 '0.0200,0.0200,0.0200,0.0195,0.0190,0.0185,0.0180,0.0180,0.0180,0.0180' `
 '0.0300,0.0250,0.0200,0.0150,0.0130,0.0140,0.0160,0.0180,0.0195,0.0205' `
 '-0.0020,-0.0010,0.0000,0.0010,0.0020,0.0030,0.0040,0.0050,0.0050,0.0050' `
 '0.0032,0.0031,0.0030,0.0029,0.0028,0.0028,0.0028,0.0028,0.0028,0.0028' `
 '0.0020,0.0030,0.0040,0.0050,0.0060,0.0060,0.0050,0.0040,0.0030,0.0020' `
 '26,26,26,25.5,25,25,25,25,25,25' `
 '17,17,17,17,17,17,17,17,17,17' `
 '56,56,55,54,53,52,52,52,52,52'

function Copy-With-Prefade([hashtable]$cfg) {
    $copy = @{}
    foreach ($key in $cfg.Keys) {
        if ($cfg[$key] -is [array]) { $copy[$key] = @($cfg[$key]) } else { $copy[$key] = $cfg[$key] }
    }
    foreach ($key in @('Gross','Ebit','Da','Capex','Nwc','Sbc','Closure')) {
        for ($i=5; $i -lt 10; $i++) { $copy[$key][$i] = $copy[$key][4] }
    }
    return $copy
}

function Build-Model([hashtable]$cfg,[decimal]$rate) {
    $rows = @()
    $prevRevenue = $baseRevenue
    $prevNwc = $baseNwc
    $prevCash = $baseOperatingCash
    $prevPpe = $basePpe
    $discount = [decimal]1
    $pvFlows = [decimal]0
    for ($i=0; $i -lt 10; $i++) {
        $comp = (([decimal]1 + $cfg.Tx[$i]) * ([decimal]1 + $cfg.Ticket[$i])) - [decimal]1
        $newStoreEffect = $cfg.Store[$i] * $cfg.Factor[$i]
        $growth = $comp + $newStoreEffect
        $revenue = $prevRevenue * ([decimal]1 + $growth)
        $grossProfit = $revenue * $cfg.Gross[$i]
        $cogs = $revenue - $grossProfit
        $da = $revenue * $cfg.Da[$i]
        $closure = $revenue * $cfg.Closure[$i]
        $ebit = $revenue * $cfg.Ebit[$i]
        $sga = $grossProfit - $da - $closure - $ebit
        $interest = $revenue * $interestRatio
        $pretax = $ebit - $interest
        if ($pretax -gt 0) { $tax = $pretax * $taxRate } else { $tax = [decimal]0 }
        $netIncome = $pretax - $tax
        $sbc = $revenue * $cfg.Sbc[$i]
        $capex = $revenue * $cfg.Capex[$i]
        $nwc = $revenue * $cfg.Nwc[$i]
        $wcInvestment = $nwc - $prevNwc
        $operatingCash = $revenue * $cashRatio
        $otherReinvestment = $operatingCash - $prevCash
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment
        $ppe = $prevPpe + $capex - $da
        $rou = $revenue * $rouRatio
        $leaseLiability = $revenue * $leaseLiabilityRatio
        $investedCapital = $operatingCash + $nwc + $ppe + $rou + $fixedOperatingAssets
        $commonOperatingCapital = $investedCapital - $leaseLiability - $financeObligations
        $discount = $discount * ([decimal]1 + $rate)
        $pv = $ownerCash / $discount
        $pvFlows += $pv
        $rows += @{
            Period=$i+1; Date=$dates[$i]; Revenue=$revenue; Growth=$growth; Comp=$comp;
            Tx=$cfg.Tx[$i]; Ticket=$cfg.Ticket[$i]; Store=$cfg.Store[$i]; NewStoreEffect=$newStoreEffect;
            GrossMargin=$cfg.Gross[$i]; GrossProfit=$grossProfit; Cogs=$cogs; Sga=$sga; Da=$da;
            Closure=$closure; Ebit=$ebit; EbitMargin=$cfg.Ebit[$i]; Interest=$interest; Pretax=$pretax;
            Tax=$tax; TaxRate=($(if($pretax -ne 0){$tax/$pretax}else{[decimal]0})); NetIncome=$netIncome;
            Sbc=$sbc; Capex=$capex; Nwc=$nwc; WcInvestment=$wcInvestment; OperatingCash=$operatingCash;
            OtherReinvestment=$otherReinvestment; OwnerCash=$ownerCash; OwnerCashMargin=$ownerCash/$revenue;
            Ppe=$ppe; Rou=$rou; LeaseLiability=$leaseLiability; InvestedCapital=$investedCapital;
            CommonOperatingCapital=$commonOperatingCapital; Pv=$pv; Discount=$discount;
            Brand=$cfg.Brand[$i]; Ecom=$cfg.Ecom[$i]; Identified=$cfg.Identified[$i]
        }
        $prevRevenue=$revenue; $prevNwc=$nwc; $prevCash=$operatingCash; $prevPpe=$ppe
    }
    $last = $rows[9]
    $g = $cfg.G
    $rev11 = $last.Revenue * ([decimal]1 + $g)
    $ebit11 = $rev11 * $cfg.Ebit[9]
    $interest11 = $rev11 * $interestRatio
    $pretax11 = $ebit11 - $interest11
    if ($pretax11 -gt 0) { $tax11 = $pretax11 * $taxRate } else { $tax11 = [decimal]0 }
    $ni11 = $pretax11 - $tax11
    $da11 = $rev11 * $cfg.Da[9]
    $capex11 = $rev11 * $cfg.Capex[9]
    $nwc11 = $rev11 * $cfg.Nwc[9]
    $wci11 = $nwc11 - $last.Nwc
    $cash11 = $rev11 * $cashRatio
    $other11 = $cash11 - $last.OperatingCash
    $owner11 = $ni11 + $da11 - $capex11 - $wci11 - $other11
    $nopat10 = $last.Ebit * ([decimal]1 - $taxRate)
    $nopat11 = $ebit11 * ([decimal]1 - $taxRate)
    $reinvestment11 = $capex11 - $da11 + $wci11 + $other11
    $rr = $reinvestment11 / $nopat11
    $impliedRonic = $g / $rr
    $ppe11 = $last.Ppe + $capex11 - $da11
    $rou11 = $rev11 * $rouRatio
    $ic11 = $cash11 + $nwc11 + $ppe11 + $rou11 + $fixedOperatingAssets
    $deltaIc = $ic11 - $last.InvestedCapital
    $deltaNopat = $nopat11 - $nopat10
    $bsRonic = $deltaNopat / $deltaIc
    $terminal = $owner11 / ($rate - $g)
    $pvTerminal = $terminal / $last.Discount
    $unfloored = $pvFlows + $pvTerminal + $excessCash - $financeObligations
    $equity = $(if($unfloored -gt 0){$unfloored}else{[decimal]0})
    $perShare = $equity / $shares
    return @{
        Rows=$rows; PvFlows=$pvFlows; Owner11=$owner11; Terminal=$terminal; PvTerminal=$pvTerminal;
        Unfloored=$unfloored; Equity=$equity; PerShare=$perShare; Reinvestment11=$reinvestment11;
        ReinvestmentRate=$rr; ImpliedRonic=$impliedRonic; BsRonic=$bsRonic; Nopat11=$nopat11;
        Ic10=$last.InvestedCapital; Ic11=$ic11; DeltaIc=$deltaIc; Rev11=$rev11; Ebit11=$ebit11;
        Ni11=$ni11; Da11=$da11; Capex11=$capex11; Wci11=$wci11; Other11=$other11
    }
}

function F2([decimal]$x) { return ('{0:N2}' -f $x) }
function P1([decimal]$x) { return ('{0:N1}%' -f ($x*[decimal]100)) }
function P2([decimal]$x) { return ('{0:N2}%' -f ($x*[decimal]100)) }

$results = @{}
foreach ($cfg in $configs) {
    $m = Build-Model $cfg $r
    $low = Build-Model $cfg ([decimal]0.0818)
    $high = Build-Model $cfg ([decimal]0.1018)
    $prefade = Build-Model (Copy-With-Prefade $cfg) $r
    $results[$cfg.Id] = @{Cfg=$cfg; Model=$m; Low=$low; High=$high; Prefade=$prefade}

    ""
    "=== $($cfg.Id) $($cfg.Name) ==="
    "Income and owner-cash schedule ($ millions)"
    "P|End|Revenue|Growth|Tx|Ticket|Stores|Gross%|SG&A|D&A|Closure|EBIT|Interest|Tax|Net income|SBC|Capex|WC inv.|Other reinv.|Owner cash|OCF%|PV"
    foreach ($row in $m.Rows) {
        "$($row.Period)|$($row.Date)|$(F2 $row.Revenue)|$(P2 $row.Growth)|$(P1 $row.Tx)|$(P1 $row.Ticket)|$(P1 $row.Store)|$(P1 $row.GrossMargin)|$(F2 $row.Sga)|$(F2 $row.Da)|$(F2 $row.Closure)|$(F2 $row.Ebit)|$(F2 $row.Interest)|$(F2 $row.Tax)|$(F2 $row.NetIncome)|$(F2 $row.Sbc)|$(F2 $row.Capex)|$(F2 $row.WcInvestment)|$(F2 $row.OtherReinvestment)|$(F2 $row.OwnerCash)|$(P2 $row.OwnerCashMargin)|$(F2 $row.Pv)"
    }
    "Operating balance-sheet schedule ($ millions)"
    "P|Op.cash|NWC|Net PP&E|ROU asset|Lease liability|Finance obligations|Invested capital|Common operating capital"
    foreach ($row in $m.Rows) {
        "$($row.Period)|$(F2 $row.OperatingCash)|$(F2 $row.Nwc)|$(F2 $row.Ppe)|$(F2 $row.Rou)|$(F2 $row.LeaseLiability)|$(F2 $financeObligations)|$(F2 $row.InvestedCapital)|$(F2 $row.CommonOperatingCapital)"
    }
    "Terminal year 11: revenue=$(F2 $m.Rev11); EBIT=$(F2 $m.Ebit11); NI=$(F2 $m.Ni11); D&A=$(F2 $m.Da11); capex=$(F2 $m.Capex11); WC investment=$(F2 $m.Wci11); operating-cash reinvestment=$(F2 $m.Other11); owner cash=$(F2 $m.Owner11)"
    "Terminal reinvestment=$(F2 $m.Reinvestment11); reinvestment rate=$(P2 $m.ReinvestmentRate); g/reinvestment=$(P2 $m.ImpliedRonic); balance-sheet incremental return=$(P2 $m.BsRonic); r=$(P2 $r)"
    "PV explicit=$(F2 $m.PvFlows); PV terminal=$(F2 $m.PvTerminal); excess cash=$(F2 $excessCash); finance obligations=$(F2 $financeObligations); unfloored equity=$(F2 $m.Unfloored); per share=$(F2 $m.PerShare)"
    "Rate sensitivity per share: 8.18%=$(F2 $low.PerShare); 9.18%=$(F2 $m.PerShare); 10.18%=$(F2 $high.PerShare); pre-fade P5 ratios=$(F2 $prefade.PerShare)"
}

# O5: restructuring at the end of P3, zero common recovery. Loss tax benefits are not assumed.
$o5Revenue = @([decimal]8770,[decimal]7696,[decimal]5695)
$o5EbitMargin = @([decimal]0.02,[decimal]-0.02,[decimal]-0.08)
$o5DaRatio = @([decimal]0.02,[decimal]0.021,[decimal]0.022)
$o5CapexRatio = @([decimal]0.03,[decimal]0.015,[decimal]0.005)
$o5Wci = @([decimal]50,[decimal]80,[decimal]120)
$o5Other = @([decimal]0,[decimal]-20,[decimal]-60)
$o5Rows=@(); $o5Discount=[decimal]1; $o5Pv=[decimal]0
for($i=0;$i -lt 3;$i++){
    $rev=$o5Revenue[$i]; $ebit=$rev*$o5EbitMargin[$i]; $interest=$rev*[decimal]0.0003; $pretax=$ebit-$interest
    if($pretax -gt 0){$tax=$pretax*$taxRate}else{$tax=[decimal]0}
    $ni=$pretax-$tax; $da=$rev*$o5DaRatio[$i]; $capex=$rev*$o5CapexRatio[$i]
    $ocf=$ni+$da-$capex-$o5Wci[$i]-$o5Other[$i]
    $o5Discount=$o5Discount*([decimal]1+$r); $pv=$ocf/$o5Discount; $o5Pv+=$pv
    $o5Rows += @{Period=$i+1;Date=$dates[$i];Revenue=$rev;Ebit=$ebit;Interest=$interest;Tax=$tax;NetIncome=$ni;Da=$da;Capex=$capex;Wci=$o5Wci[$i];Other=$o5Other[$i];OwnerCash=$ocf;Pv=$pv}
}
$o5Recovery=[decimal]0
$o5Unfloored=$o5Pv+$o5Recovery+$excessCash-$financeObligations
$o5Equity=$(if($o5Unfloored -gt 0){$o5Unfloored}else{[decimal]0})
$o5PerShare=$o5Equity/$shares
""
"=== O5 Capital Failure ==="
"P|End|Revenue|EBIT|Interest|Tax|Net income|D&A|Capex|WC inv.|Other reinv.|Owner cash|PV"
foreach($row in $o5Rows){"$($row.Period)|$($row.Date)|$(F2 $row.Revenue)|$(F2 $row.Ebit)|$(F2 $row.Interest)|$(F2 $row.Tax)|$(F2 $row.NetIncome)|$(F2 $row.Da)|$(F2 $row.Capex)|$(F2 $row.Wci)|$(F2 $row.Other)|$(F2 $row.OwnerCash)|$(F2 $row.Pv)"}
"Default/restructuring at end P3; common recovery=$(F2 $o5Recovery); PV pre-event owner funding=$(F2 $o5Pv); unfloored equity=$(F2 $o5Unfloored); floored per share=$(F2 $o5PerShare)"

# Guidance and annualized Q3 comparators for P1 audit.
$fy26Revenue52 = [decimal]8806.159 * ([decimal]1 + [decimal]0.043)
$fy26Revenue53 = $fy26Revenue52 + [decimal]190
$q4RevenueImplied = $fy26Revenue53 - [decimal]6959.703
$q4EbitImplied = ([decimal]605 + [decimal]20) - [decimal]542.266
$q4EbitMargin = $q4EbitImplied / $q4RevenueImplied
$q3RevenueAnnual = [decimal]2304.720 * [decimal]4
$q3EbitMargin = [decimal]152.785 / [decimal]2304.720
$q3CapexAnnual = ([decimal]284.210 - [decimal]189.907) * [decimal]4
$q3DaAnnual = ([decimal]137.671 - [decimal]89.951) * [decimal]4
$q3TaxRate = [decimal]37.945 / [decimal]151.366
""
"=== P1 COMPARATORS ==="
"FY26 52-week guided revenue=$(F2 $fy26Revenue52); 53-week including extra week=$(F2 $fy26Revenue53); implied full Q4 revenue=$(F2 $q4RevenueImplied)"
"FY26 guided EBIT incl extra week=625.00; implied Q4 EBIT=$(F2 $q4EbitImplied); implied Q4 margin=$(P2 $q4EbitMargin); FY26 capex guide net landlord=310.00; tax guide=25.00%"
"Q3 annualized revenue=$(F2 $q3RevenueAnnual); EBIT margin=$(P2 $q3EbitMargin); gross capex=$(F2 $q3CapexAnnual); D&A=$(F2 $q3DaAnnual); tax=$(P2 $q3TaxRate)"
foreach($cfg in $configs){
    $m=$results[$cfg.Id].Model; $row=$m.Rows[0]
    "$($cfg.Id) P1: revenue=$(F2 $row.Revenue); EBIT margin=$(P2 $row.EbitMargin); capex=$(F2 $row.Capex); D&A=$(F2 $row.Da); tax=$(P2 $row.TaxRate)"
}

$weighted = [decimal]0
foreach($cfg in $configs){$weighted += $cfg.Probability*$results[$cfg.Id].Model.PerShare}
$weighted += [decimal]0.01*$o5PerShare
"Probability sum=$([decimal]0.14+[decimal]0.39+[decimal]0.31+[decimal]0.15+[decimal]0.01)"
"Probability-weighted scenario value per share=$(F2 $weighted)"
