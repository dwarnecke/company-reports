$ErrorActionPreference = 'Stop'

# All monetary values are USD millions. All calculations use [decimal].
$r = [decimal]0.0919
$shares = [decimal]824
$excessAssets = [decimal]14763
$interest = [decimal]1825
$startApps = [decimal]27880
$startData = [decimal]14022
$startServices = [decimal]2036
$startRevenue = $startApps + $startData + $startServices
$startOpCash = [decimal]5000
$startNwc = [decimal]-12827
$startLongAssets = [decimal]67766
$startIc = $startOpCash + $startNwc + $startLongAssets
$dates = @('2027-10-27','2028-10-27','2029-10-27','2030-10-27','2031-10-27','2032-10-27','2033-10-27','2034-10-27','2035-10-27','2036-10-27')

function DArray([string]$csv) {
    $out = @()
    foreach ($x in ($csv -split ',')) { $out += [decimal]$x }
    return $out
}

$scenarios = @(
    [ordered]@{
        Id='O1'; Name='Agentic Platform'; Prob=[decimal]0.28; TerminalG=[decimal]0.05; WcCoeff=[decimal]0.45; DefaultAt=0
        AppP=(DArray '0.030,0.030,0.030,0.025,0.025,0.020,0.020,0.020,0.020,0.020')
        AppV=(DArray '0.040,0.040,0.035,0.035,0.030,0.035,0.035,0.035,0.035,0.035')
        DataP=(DArray '0.030,0.030,0.025,0.025,0.020,0.020,0.020,0.020,0.020,0.020')
        DataV=(DArray '0.165,0.145,0.132,0.112,0.098,0.088,0.083,0.078,0.073,0.068')
        SvcP=(DArray '0.010,0.010,0.010,0.010,0.015,0.015,0.015,0.015,0.020,0.020')
        SvcV=(DArray '0,0,0,0,0,0,0,0,0,0')
        GrossM=(DArray '0.765,0.765,0.768,0.770,0.773,0.775,0.778,0.780,0.780,0.780')
        OpM=(DArray '0.208,0.215,0.222,0.230,0.238,0.245,0.250,0.255,0.258,0.260')
        Tax=(DArray '0.223,0.220,0.220,0.220,0.220,0.220,0.220,0.220,0.220,0.220')
        DAPct=(DArray '0.082,0.075,0.068,0.060,0.053,0.047,0.041,0.035,0.030,0.026')
        CapexPct=(DArray '0.017,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018')
        SBCPct=(DArray '0.090,0.088,0.085,0.082,0.080,0.078,0.076,0.074,0.072,0.070')
        AcqAdjG=(DArray '0.109,0.105,0.098,0.091,0.084,0.080,0.077,0.075,0.073,0.071')
        AgentShare=(DArray '0.120,0.150,0.180,0.200,0.220,0.240,0.260,0.280,0.300,0.320')
        Attrition=(DArray '0.080,0.080,0.080,0.080,0.080,0.080,0.080,0.085,0.085,0.090')
    },
    [ordered]@{
        Id='O2'; Name='Installed Compounder'; Prob=[decimal]0.44; TerminalG=[decimal]0.03; WcCoeff=[decimal]0.45; DefaultAt=0
        AppP=(DArray '0.020,0.020,0.020,0.020,0.020,0.018,0.018,0.017,0.016,0.015')
        AppV=(DArray '0.040,0.038,0.035,0.030,0.025,0.022,0.020,0.018,0.016,0.015')
        DataP=(DArray '0.020,0.020,0.020,0.020,0.020,0.018,0.018,0.017,0.016,0.015')
        DataV=(DArray '0.070,0.060,0.055,0.050,0.045,0.040,0.035,0.030,0.028,0.025')
        SvcP=(DArray '0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010')
        SvcV=(DArray '-0.010,-0.010,-0.005,0,0,0,0,0,0,0')
        GrossM=(DArray '0.765,0.767,0.770,0.772,0.774,0.776,0.778,0.780,0.780,0.780')
        OpM=(DArray '0.205,0.210,0.215,0.220,0.225,0.230,0.235,0.240,0.243,0.245')
        Tax=(DArray '0.223,0.220,0.220,0.220,0.220,0.220,0.220,0.220,0.220,0.220')
        DAPct=(DArray '0.082,0.074,0.066,0.058,0.050,0.043,0.037,0.032,0.027,0.022')
        CapexPct=(DArray '0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015')
        SBCPct=(DArray '0.090,0.088,0.085,0.082,0.080,0.078,0.076,0.074,0.072,0.070')
        AcqAdjG=(DArray '0.070,0.065,0.060,0.055,0.050,0.046,0.042,0.039,0.036,0.033')
        AgentShare=(DArray '0.100,0.120,0.140,0.150,0.160,0.170,0.180,0.185,0.190,0.195')
        Attrition=(DArray '0.080,0.080,0.080,0.085,0.085,0.090,0.090,0.090,0.095,0.095')
    },
    [ordered]@{
        Id='O3'; Name='Acquisition Treadmill'; Prob=[decimal]0.16; TerminalG=[decimal]0.025; WcCoeff=[decimal]0.50; DefaultAt=0
        AppP=(DArray '0.020,0.020,0.020,0.020,0.018,0.018,0.016,0.015,0.015,0.015')
        AppV=(DArray '0.035,0.035,0.030,0.030,0.028,0.025,0.024,0.022,0.020,0.018')
        DataP=(DArray '0.020,0.020,0.020,0.020,0.018,0.018,0.016,0.015,0.015,0.015')
        DataV=(DArray '0.120,0.110,0.100,0.090,0.080,0.070,0.060,0.050,0.045,0.040')
        SvcP=(DArray '0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010')
        SvcV=(DArray '0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.010')
        GrossM=(DArray '0.750,0.755,0.760,0.762,0.765,0.767,0.770,0.770,0.770,0.770')
        OpM=(DArray '0.190,0.195,0.200,0.205,0.210,0.215,0.220,0.222,0.224,0.225')
        Tax=(DArray '0.223,0.220,0.220,0.220,0.220,0.220,0.220,0.220,0.220,0.220')
        DAPct=(DArray '0.090,0.090,0.088,0.085,0.082,0.080,0.078,0.075,0.072,0.070')
        CapexPct=(DArray '0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015')
        SBCPct=(DArray '0.095,0.095,0.093,0.092,0.090,0.090,0.088,0.087,0.086,0.085')
        AcqAdjG=(DArray '0.030,0.030,0.035,0.035,0.040,0.040,0.040,0.040,0.045,0.050')
        AgentShare=(DArray '0.110,0.130,0.150,0.170,0.180,0.190,0.195,0.200,0.205,0.210')
        Attrition=(DArray '0.085,0.085,0.090,0.090,0.090,0.095,0.095,0.095,0.100,0.100')
    },
    [ordered]@{
        Id='O4'; Name='Workflow Displacement'; Prob=[decimal]0.11; TerminalG=[decimal]0; WcCoeff=[decimal]0.30; DefaultAt=0
        AppP=(DArray '0.010,0.010,0.005,0.005,0,0,0,0,0,0')
        AppV=(DArray '0.010,0,-0.005,-0.015,-0.020,-0.020,-0.020,-0.020,-0.020,-0.020')
        DataP=(DArray '0.010,0.010,0.010,0.005,0.005,0,0,0,0,0')
        DataV=(DArray '0.050,0.040,0.030,0.020,0.015,0.010,0,-0.005,-0.010,-0.015')
        SvcP=(DArray '0,0,0,0,0,0,0,0,0,0')
        SvcV=(DArray '-0.020,-0.020,-0.020,-0.020,-0.020,-0.020,-0.020,-0.020,-0.020,-0.020')
        GrossM=(DArray '0.750,0.745,0.738,0.730,0.720,0.710,0.700,0.690,0.680,0.680')
        OpM=(DArray '0.180,0.180,0.175,0.170,0.165,0.155,0.145,0.135,0.120,0.105')
        Tax=(DArray '0.223,0.220,0.220,0.220,0.220,0.220,0.220,0.220,0.220,0.220')
        DAPct=(DArray '0.082,0.074,0.066,0.058,0.050,0.045,0.040,0.036,0.033,0.030')
        CapexPct=(DArray '0.012,0.012,0.012,0.011,0.011,0.011,0.010,0.010,0.010,0.010')
        SBCPct=(DArray '0.090,0.090,0.090,0.090,0.088,0.086,0.084,0.082,0.080,0.080')
        AcqAdjG=(DArray '0.032,0.019,0.009,-0.002,-0.009,-0.012,-0.015,-0.018,-0.019,-0.020')
        AgentShare=(DArray '0.100,0.115,0.125,0.130,0.135,0.135,0.130,0.125,0.120,0.115')
        Attrition=(DArray '0.090,0.095,0.100,0.105,0.110,0.115,0.120,0.125,0.130,0.140')
    },
    [ordered]@{
        Id='O5'; Name='Solvency Break'; Prob=[decimal]0.01; TerminalG=[decimal]0; WcCoeff=[decimal]0.30; DefaultAt=4
        AppP=(DArray '0.005,0,0,0,0,0,0,0,0,0')
        AppV=(DArray '0,-0.040,-0.080,-0.100,-0.100,-0.100,-0.100,-0.100,-0.100,-0.100')
        DataP=(DArray '0.005,0,0,0,0,0,0,0,0,0')
        DataV=(DArray '0.040,0,-0.050,-0.100,-0.100,-0.100,-0.100,-0.100,-0.100,-0.100')
        SvcP=(DArray '0,0,0,0,0,0,0,0,0,0')
        SvcV=(DArray '-0.050,-0.080,-0.100,-0.100,-0.100,-0.100,-0.100,-0.100,-0.100,-0.100')
        GrossM=(DArray '0.740,0.710,0.670,0.600,0.550,0.500,0.450,0.400,0.350,0.300')
        OpM=(DArray '0.150,0.100,0.040,-0.050,-0.100,-0.150,-0.200,-0.250,-0.300,-0.350')
        Tax=(DArray '0.223,0.220,0.100,0,0,0,0,0,0,0')
        DAPct=(DArray '0.080,0.070,0.060,0.050,0.040,0.030,0.020,0.010,0,0')
        CapexPct=(DArray '0.010,0.008,0.005,0,0,0,0,0,0,0')
        SBCPct=(DArray '0.090,0.085,0.080,0.050,0,0,0,0,0,0')
        AcqAdjG=(DArray '0.015,-0.025,-0.070,-0.100,-0.100,-0.100,-0.100,-0.100,-0.100,-0.100')
        AgentShare=(DArray '0.095,0.100,0.095,0.080,0.050,0,0,0,0,0')
        Attrition=(DArray '0.100,0.120,0.160,0.250,0.300,0.350,0.400,0.450,0.500,0.550')
    }
)

function Discount-Factor([decimal]$rate,[int]$n) {
    $f = [decimal]1
    for ($j=1; $j -le $n; $j++) { $f = $f * ([decimal]1 + $rate) }
    return $f
}

function Build-Scenario($s,[switch]$PreFade) {
    $rows = @()
    $apps = $startApps
    $data = $startData
    $svc = $startServices
    $priorRev = $startRevenue
    $nwc = $startNwc
    $longAssets = $startLongAssets
    $funding = [decimal]0
    for ($i=0; $i -lt 10; $i++) {
        $src = $i
        if ($PreFade -and $i -ge 5) { $src = 4 }
        $appG = (([decimal]1 + $s.AppP[$src]) * ([decimal]1 + $s.AppV[$src])) - [decimal]1
        $dataG = (([decimal]1 + $s.DataP[$src]) * ([decimal]1 + $s.DataV[$src])) - [decimal]1
        $svcG = (([decimal]1 + $s.SvcP[$src]) * ([decimal]1 + $s.SvcV[$src])) - [decimal]1
        $apps = $apps * ([decimal]1 + $appG)
        $data = $data * ([decimal]1 + $dataG)
        $svc = $svc * ([decimal]1 + $svcG)
        $rev = $apps + $data + $svc
        $growth = ($rev / $priorRev) - [decimal]1
        $gm = $s.GrossM[$src]
        $opm = $s.OpM[$src]
        $tax = $s.Tax[$src]
        $daPct = $s.DAPct[$src]
        $capexPct = $s.CapexPct[$src]
        $sbcPct = $s.SBCPct[$src]
        $grossProfit = $rev * $gm
        $opIncome = $rev * $opm
        $opEx = $grossProfit - $opIncome
        $pretax = $opIncome - $interest
        if ($pretax -gt 0) { $taxExpense = $pretax * $tax } else { $taxExpense = [decimal]0 }
        $netIncome = $pretax - $taxExpense
        $da = $rev * $daPct
        $capex = $rev * $capexPct
        $wc = ($rev - $priorRev) * $s.WcCoeff
        $otherReinvest = [decimal]0
        if ($i -eq 0) { $otherReinvest = [decimal]5660 }
        if ($s.Id -eq 'O3' -and $i -ge 1) { $otherReinvest = $rev * [decimal]0.05 }
        $ownerCash = $netIncome + $da - $capex - $wc - $otherReinvest
        $defaulted = 0
        if ($s.DefaultAt -gt 0 -and ($i+1) -ge $s.DefaultAt) { $defaulted = 1 }
        $valuedOwnerCash = $ownerCash
        if ($defaulted -eq 1) { $valuedOwnerCash = [decimal]0 }
        $nwc = $nwc + $wc
        $longAssets = $longAssets + $capex + $otherReinvest - $da
        $ic = $startOpCash + $nwc + $longAssets
        if ($valuedOwnerCash -lt 0) { $funding = $funding * ([decimal]1+$r) - $valuedOwnerCash }
        else { $funding = $funding * ([decimal]1+$r) }
        $rows += [ordered]@{
            T=($i+1); Date=$dates[$i]; Apps=$apps; Data=$data; Services=$svc; Revenue=$rev; Growth=$growth
            AppPrice=$s.AppP[$src]; AppVolume=$s.AppV[$src]; DataPrice=$s.DataP[$src]; DataVolume=$s.DataV[$src]
            GrossMargin=$gm; GrossProfit=$grossProfit; OpEx=$opEx; OpMargin=$opm; OpIncome=$opIncome
            Interest=$interest; TaxRate=$tax; Tax=$taxExpense; NetIncome=$netIncome; SBC=($rev*$sbcPct)
            DA=$da; Capex=$capex; WC=$wc; OtherReinvest=$otherReinvest; OwnerCash=$ownerCash; ValuedOwnerCash=$valuedOwnerCash
            OwnerCashMargin=($ownerCash/$rev); NWC=$nwc; LongAssets=$longAssets; IC=$ic; Debt=([decimal]39500); Funding=$funding
            AcqAdjGrowth=$s.AcqAdjG[$i]; AgentShare=$s.AgentShare[$i]; Attrition=$s.Attrition[$i]; Default=$defaulted
        }
        $priorRev = $rev
    }
    return $rows
}

function Value-Scenario($s,$rows,[decimal]$rate) {
    $pvFlows = [decimal]0
    foreach ($row in $rows) {
        $df = Discount-Factor $rate $row.T
        $pvFlows += $row.ValuedOwnerCash / $df
    }
    $tv = [decimal]0
    $pvTv = [decimal]0
    $termOwnerCash = [decimal]0
    $termRev = [decimal]0
    $netReinvest = [decimal]0
    $reinvestRate = [decimal]0
    $ronicCash = [decimal]0
    $ronicBs = [decimal]0
    if ($s.DefaultAt -eq 0) {
        $last = $rows[9]
        $termRev = $last.Revenue * ([decimal]1 + $s.TerminalG)
        $termOpIncome = $termRev * $last.OpMargin
        $termPretax = $termOpIncome - $interest
        if ($termPretax -gt 0) { $termTax = $termPretax * $last.TaxRate } else { $termTax = [decimal]0 }
        $termNi = $termPretax - $termTax
        $termDaPct = $last.DA / $last.Revenue
        $termCapexPct = $last.Capex / $last.Revenue
        $termDa = $termRev * $termDaPct
        $termCapex = $termRev * $termCapexPct
        $termWc = ($termRev - $last.Revenue) * $s.WcCoeff
        $termOther = [decimal]0
        if ($s.Id -eq 'O3') { $termOther = $termRev * [decimal]0.05 }
        $termOwnerCash = $termNi + $termDa - $termCapex - $termWc - $termOther
        $netReinvest = $termCapex - $termDa + $termWc + $termOther
        if ($termNi -ne 0) { $reinvestRate = $netReinvest / $termNi }
        if ($reinvestRate -gt 0) { $ronicCash = $s.TerminalG / $reinvestRate }
        $termNopat = $termOpIncome * ([decimal]1 - $last.TaxRate)
        $lastNopat = $last.OpIncome * ([decimal]1 - $last.TaxRate)
        if ($netReinvest -ne 0) { $ronicBs = ($termNopat - $lastNopat) / $netReinvest }
        $tv = $termOwnerCash / ($rate - $s.TerminalG)
        $pvTv = $tv / (Discount-Factor $rate 10)
    }
    $unfloored = $pvFlows + $pvTv + $excessAssets
    $equity = $unfloored
    if ($equity -lt 0) { $equity = [decimal]0 }
    return [ordered]@{
        PVFlows=$pvFlows; TerminalRevenue=$termRev; TerminalOwnerCash=$termOwnerCash; TerminalValue=$tv; PVTV=$pvTv
        ExcessAssets=$excessAssets; UnflooredEquity=$unfloored; Equity=$equity; PerShare=($equity/$shares)
        NetReinvestment=$netReinvest; ReinvestmentRate=$reinvestRate; RONICCash=$ronicCash; RONICBS=$ronicBs
    }
}

function F1([decimal]$x) { return ('{0:N1}' -f $x) }
function P1([decimal]$x) { return ('{0:P1}' -f $x) }
function F2([decimal]$x) { return ('{0:N2}' -f $x) }

$results = @()
foreach ($s in $scenarios) {
    $rows = Build-Scenario $s
    $v = Value-Scenario $s $rows $r
    $vDown = Value-Scenario $s $rows ($r-[decimal]0.01)
    $vUp = Value-Scenario $s $rows ($r+[decimal]0.01)
    $preRows = Build-Scenario $s -PreFade
    $preV = Value-Scenario $s $preRows $r
    $results += [ordered]@{ Scenario=$s; Rows=$rows; Val=$v; RateDown=$vDown; RateUp=$vUp; PreFade=$preV }
}

'KNOWN TEST: ' + ([decimal]1.2 + [decimal]3.4).ToString('0.0')
'BASELINE REVENUE: ' + (F1 $startRevenue)
'START INVESTED CAPITAL: ' + (F1 $startIc)
'PROBABILITY SUM: ' + (($scenarios | ForEach-Object { $_.Prob } | Measure-Object -Sum).Sum.ToString('0.000000000'))
''
foreach ($res in $results) {
    $s=$res.Scenario; $rows=$res.Rows; $v=$res.Val
    '## ' + $s.Id + ' ' + $s.Name
    '| P/end | Apps | Data/headless | Services | Revenue | Growth | Op margin | Net income | D&A | Capex | WC inv. | Other reinv. | Owner cash | OC margin |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($z in $rows) {
        '| P'+$z.T+' '+$z.Date+' | '+(F1 $z.Apps)+' | '+(F1 $z.Data)+' | '+(F1 $z.Services)+' | '+(F1 $z.Revenue)+' | '+(P1 $z.Growth)+' | '+(P1 $z.OpMargin)+' | '+(F1 $z.NetIncome)+' | '+(F1 $z.DA)+' | '+(F1 $z.Capex)+' | '+(F1 $z.WC)+' | '+(F1 $z.OtherReinvest)+' | '+(F1 $z.OwnerCash)+' | '+(P1 $z.OwnerCashMargin)+' |'
    }
    ''
    '| P/end | Gross profit | OpEx | Operating income | Interest | Tax | SBC memo | Op. cash | Net operating WC | Net long assets | Invested capital | Debt | Owner funding |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($z in $rows) {
        '| P'+$z.T+' '+$z.Date+' | '+(F1 $z.GrossProfit)+' | '+(F1 $z.OpEx)+' | '+(F1 $z.OpIncome)+' | '+(F1 $z.Interest)+' | '+(F1 $z.Tax)+' | '+(F1 $z.SBC)+' | '+(F1 $startOpCash)+' | '+(F1 $z.NWC)+' | '+(F1 $z.LongAssets)+' | '+(F1 $z.IC)+' | '+(F1 $z.Debt)+' | '+(F1 $z.Funding)+' |'
    }
    ''
    '| P/end | Acq.-adj. growth | Agentic/data share | Attrition | O1 share pass | O1 growth pass | O1 retention pass | O3 5yr M&A/weak-organic pass | O4 displacement pass | O5 default pass | Assigned-ID pass |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    $acqWindow=@()
    foreach ($z in $rows) { $acqWindow += ($z.OtherReinvest/$z.Revenue) }
    for ($i=0;$i -lt 10;$i++) {
        $z=$rows[$i]
        $o1s=0; if ($z.AgentShare -ge [decimal]0.20) {$o1s=1}
        $o1g=0; if ($z.AcqAdjGrowth -ge [decimal]0.07) {$o1g=1}
        $o1r=0; if ($z.Attrition -le [decimal]0.10) {$o1r=1}
        $o3=0
        if ($i -eq 9) {
            $sumAcq=[decimal]0
            for($j=0;$j -lt 5;$j++){ $sumAcq += $acqWindow[$j] }
            $avgAcq=$sumAcq/[decimal]5
            $sumOrg=[decimal]0
            for($j=5;$j -lt 10;$j++){ $sumOrg += $rows[$j].AcqAdjGrowth }
            $avgOrg=$sumOrg/[decimal]5
            if ($avgAcq -ge [decimal]0.05 -and $avgOrg -le [decimal]0.05) {$o3=1}
        }
        $o4=0
        if ($i -eq 9 -and $rows[7].AcqAdjGrowth -lt 0 -and $rows[8].AcqAdjGrowth -lt 0 -and $rows[9].AcqAdjGrowth -lt 0 -and $z.Attrition -gt [decimal]0.12) {$o4=1}
        $o5=$z.Default
        $assigned=0
        if ($s.Id -eq 'O1' -and $i -ge 7 -and $o1s -eq 1 -and $o1g -eq 1 -and $o1r -eq 1) {$assigned=1}
        if ($s.Id -eq 'O2' -and $i -eq 9 -and $o5 -eq 0 -and $o3 -eq 0 -and $o4 -eq 0) {$assigned=1}
        if ($s.Id -eq 'O3' -and $o3 -eq 1) {$assigned=1}
        if ($s.Id -eq 'O4' -and $o4 -eq 1) {$assigned=1}
        if ($s.Id -eq 'O5' -and $o5 -eq 1) {$assigned=1}
        '| P'+$z.T+' '+$z.Date+' | '+(P1 $z.AcqAdjGrowth)+' | '+(P1 $z.AgentShare)+' | '+(P1 $z.Attrition)+' | '+$o1s+' | '+$o1g+' | '+$o1r+' | '+$o3+' | '+$o4+' | '+$o5+' | '+$assigned+' |'
    }
    ''
    'VALUATION: PV flows '+(F1 $v.PVFlows)+'; terminal revenue '+(F1 $v.TerminalRevenue)+'; terminal owner cash '+(F1 $v.TerminalOwnerCash)+'; TV '+(F1 $v.TerminalValue)+'; PV(TV) '+(F1 $v.PVTV)+'; excess assets '+(F1 $v.ExcessAssets)+'; unfloored equity '+(F1 $v.UnflooredEquity)+'; per share $'+(F2 $v.PerShare)+'.'
    'SENSITIVITY: r=8.19% $'+(F2 $res.RateDown.PerShare)+'; r=9.19% $'+(F2 $v.PerShare)+'; r=10.19% $'+(F2 $res.RateUp.PerShare)+'; P5 ratios held through P10 $'+(F2 $res.PreFade.PerShare)+'.'
    'TERMINAL: net reinvestment '+(F1 $v.NetReinvestment)+'; reinvestment rate '+(P1 $v.ReinvestmentRate)+'; g/reinvestment '+(P1 $v.RONICCash)+'; balance-sheet incremental return '+(P1 $v.RONICBS)+'.'
    ''
}

$weighted=[decimal]0
foreach($res in $results){$weighted += $res.Scenario.Prob*$res.Val.PerShare}
'WEIGHTED VALUE PER SHARE: $'+(F2 $weighted)
'SUMMARY'
foreach($res in $results){$s=$res.Scenario;$v=$res.Val;'| '+$s.Id+' | '+$s.Name+' | '+(P1 $s.Prob)+' | $'+(F2 $v.PerShare)+' |'}
