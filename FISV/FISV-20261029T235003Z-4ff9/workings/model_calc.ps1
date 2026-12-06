$ErrorActionPreference = 'Stop'

# Units are USD millions except per-share values and ratios.
$R = [decimal]0.0918
$Shares = [decimal]532.866721
$Debt = [decimal]27839
$Interest = [decimal]1514
$OtherExpense = [decimal]60
$OpeningIC = [decimal]52793
$OpeningEquity = [decimal]26904
$BaseMerchant = [decimal]10105
$BaseFinancial = [decimal]9352
$BaseCorporate = [decimal]1409
$BaseRevenue = [decimal]20866

function D([string]$s) { return [decimal]$s }
function A([string]$s) {
    $parts = $s -split ','
    $result = @()
    foreach ($part in $parts) { $result += (D $part.Trim()) }
    return ,$result
}

$Outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Platform flywheel'; Probability=(D '0.14'); G=(D '0.022'); Event=0
        MV=(A '0.065,0.080,0.090,0.085,0.075,0.065,0.060,0.060,0.058,0.042')
        MY=(A '0.010,0.010,0.010,0.010,0.008,0.008,0.006,0.005,0.005,0.003')
        FA=(A '0.030,0.040,0.050,0.050,0.045,0.040,0.040,0.055,0.055,0.035')
        FP=(A '0.010,0.010,0.010,0.010,0.008,0.008,0.006,0.008,0.008,0.003')
        CG=(A '0.010,0.012,0.015,0.015,0.015,0.012,0.012,0.012,0.010,0.010')
        OM=(A '0.250,0.280,0.310,0.330,0.345,0.355,0.360,0.365,0.360,0.325')
        DA=(A '0.155,0.145,0.135,0.125,0.115,0.105,0.098,0.092,0.088,0.085')
        Capex=(A '0.090,0.090,0.088,0.085,0.082,0.080,0.078,0.078,0.078,0.085')
        WC=(A '0.024,0.023,0.022,0.021,0.020,0.018,0.016,0.013,0.012,0.015')
        Oth=(A '0.025,0.025,0.023,0.022,0.020,0.018,0.015,0.010,0.010,0.035')
        SBC=(A '0.018,0.018,0.017,0.017,0.016,0.016,0.015,0.015,0.015,0.015')
        Tax=(A '0.190,0.195,0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200')
        DFlag=(A '0,0,0,0,0,0,0,0,0,0'); AFlag=(A '0,0,1,1,1,1,1,1,1,1'); RFlag=(A '0,1,1,1,1,1,1,1,1,1'); EFlag=(A '0,0,0,0,0,0,0,0,0,0')
    },
    [pscustomobject]@{
        Id='O2'; Name='Operational repair'; Probability=(D '0.40'); G=(D '0.020'); Event=0
        MV=(A '0.045,0.050,0.050,0.045,0.040,0.035,0.032,0.030,0.028,0.025')
        MY=(A '0.005,0.006,0.006,0.006,0.005,0.005,0.005,0.004,0.004,0.003')
        FA=(A '0.020,0.025,0.030,0.030,0.028,0.025,0.025,0.025,0.023,0.020')
        FP=(A '0.005,0.006,0.006,0.006,0.005,0.005,0.005,0.004,0.004,0.003')
        CG=(A '0.010,0.010,0.010,0.010,0.010,0.010,0.010,0.008,0.008,0.008')
        OM=(A '0.240,0.260,0.280,0.295,0.305,0.310,0.312,0.330,0.325,0.290')
        DA=(A '0.157,0.148,0.138,0.128,0.118,0.108,0.100,0.094,0.089,0.085')
        Capex=(A '0.088,0.087,0.085,0.083,0.081,0.080,0.080,0.080,0.080,0.082')
        WC=(A '0.024,0.023,0.022,0.021,0.020,0.018,0.016,0.013,0.012,0.015')
        Oth=(A '0.025,0.024,0.022,0.020,0.018,0.015,0.012,0.010,0.010,0.040')
        SBC=(A '0.018,0.018,0.017,0.017,0.016,0.016,0.015,0.015,0.015,0.015')
        Tax=(A '0.190,0.195,0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200')
        DFlag=(A '0,0,0,0,0,0,0,0,0,0'); AFlag=(A '0,0,0,0,0,0,0,0,0,0'); RFlag=(A '0,1,1,1,1,1,1,1,1,1'); EFlag=(A '0,0,0,0,0,0,0,0,0,0')
    },
    [pscustomobject]@{
        Id='O3'; Name='Cash harvest'; Probability=(D '0.28'); G=(D '0.015'); Event=0
        MV=(A '0.015,0.015,0.012,0.010,0.010,0.010,0.008,0.008,0.006,0.005')
        MY=(A '0,0,0,0,0,0,0,0,0,0')
        FA=(A '0,0.005,0.008,0.010,0.010,0.010,0.008,0.008,0.005,0.005')
        FP=(A '0,0,0,0,0,0,0,0,0,0')
        CG=(A '0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005')
        OM=(A '0.225,0.230,0.235,0.240,0.245,0.248,0.250,0.248,0.245,0.235')
        DA=(A '0.158,0.150,0.142,0.134,0.126,0.118,0.110,0.102,0.092,0.080')
        Capex=(A '0.080,0.078,0.075,0.072,0.070,0.068,0.065,0.065,0.065,0.065')
        WC=(A '0.015,0.014,0.013,0.012,0.010,0.009,0.008,0.007,0.006,0.005')
        Oth=(A '0.025,0.023,0.021,0.019,0.017,0.016,0.015,0.015,0.015,0.040')
        SBC=(A '0.018,0.018,0.017,0.017,0.016,0.016,0.015,0.015,0.015,0.015')
        Tax=(A '0.190,0.195,0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200')
        DFlag=(A '0,0,0,0,0,0,0,0,0,0'); AFlag=(A '0,0,0,0,0,0,0,0,0,0'); RFlag=(A '0,0,0,0,0,0,0,0,0,0'); EFlag=(A '0,0,0,0,0,0,0,0,0,0')
    },
    [pscustomobject]@{
        Id='O4'; Name='Franchise erosion'; Probability=(D '0.15'); G=(D '0'); Event=0
        MV=(A '-0.020,-0.025,-0.025,-0.020,-0.018,-0.015,-0.012,-0.010,-0.008,-0.005')
        MY=(A '-0.005,-0.005,-0.005,-0.005,-0.005,-0.005,-0.005,-0.005,-0.005,-0.005')
        FA=(A '-0.030,-0.035,-0.030,-0.025,-0.020,-0.020,-0.018,-0.015,-0.012,-0.010')
        FP=(A '-0.005,-0.005,-0.005,-0.005,-0.005,-0.005,-0.005,-0.005,-0.005,-0.005')
        CG=(A '0,0,0,0,0,0,0,0,0,0')
        OM=(A '0.195,0.180,0.165,0.150,0.140,0.130,0.120,0.115,0.110,0.105')
        DA=(A '0.160,0.155,0.150,0.145,0.140,0.135,0.125,0.115,0.105,0.100')
        Capex=(A '0.090,0.095,0.095,0.090,0.085,0.080,0.075,0.070,0.065,0.065')
        WC=(A '0.005,0.002,0,-0.002,-0.003,-0.004,-0.005,-0.005,-0.005,-0.005')
        Oth=(A '0.025,0.025,0.024,0.022,0.020,0.018,0.016,0.015,0.020,0.040')
        SBC=(A '0.018,0.018,0.017,0.017,0.016,0.016,0.015,0.015,0.014,0.014')
        Tax=(A '0.190,0.195,0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200')
        DFlag=(A '0,0,0,0,0,0,0,0,0,0'); AFlag=(A '0,0,0,0,0,0,0,0,0,0'); RFlag=(A '0,0,0,0,0,0,0,0,0,0'); EFlag=(A '0,1,1,1,1,1,1,1,1,1')
    },
    [pscustomobject]@{
        Id='O5'; Name='Capital distress'; Probability=(D '0.03'); G=(D '0'); Event=4
        MV=(A '-0.030,-0.050,-0.080,-0.120,0,0,0,0,0,0')
        MY=(A '-0.005,-0.010,-0.015,-0.020,0,0,0,0,0,0')
        FA=(A '-0.040,-0.060,-0.100,-0.150,0,0,0,0,0,0')
        FP=(A '-0.005,-0.010,-0.015,-0.020,0,0,0,0,0,0')
        CG=(A '0,0,0,0,0,0,0,0,0,0')
        OM=(A '0.185,0.140,0.060,-0.050,0,0,0,0,0,0')
        DA=(A '0.158,0.153,0.150,0.150,0,0,0,0,0,0')
        Capex=(A '0.095,0.100,0.120,0.140,0,0,0,0,0,0')
        WC=(A '0.010,0.020,0.030,0.050,0,0,0,0,0,0')
        Oth=(A '0.040,0.060,0.100,0.150,0,0,0,0,0,0')
        SBC=(A '0.018,0.018,0.017,0.015,0,0,0,0,0,0')
        Tax=(A '0.190,0.195,0,0,0,0,0,0,0,0')
        DFlag=(A '0,0,0,1,1,1,1,1,1,1'); AFlag=(A '0,0,0,0,0,0,0,0,0,0'); RFlag=(A '0,0,0,0,0,0,0,0,0,0'); EFlag=(A '0,1,1,1,1,1,1,1,1,1')
    }
)

function Calculate-Outcome($o, [decimal]$rate) {
    $merchant = $BaseMerchant
    $financial = $BaseFinancial
    $corporate = $BaseCorporate
    $previousRevenue = $BaseRevenue
    $ic = $OpeningIC
    $equity = $OpeningEquity
    $factor = [decimal]1
    $rows = @()
    $sumPV = [decimal]0
    for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        if (($o.Event -gt 0) -and ($period -gt $o.Event)) {
            $merchant=[decimal]0; $financial=[decimal]0; $corporate=[decimal]0; $revenue=[decimal]0
            $growth=[decimal]-1; $ebit=[decimal]0; $preTax=[decimal]0; $tax=[decimal]0; $ni=[decimal]0
            $da=[decimal]0; $capex=[decimal]0; $wc=[decimal]0; $otherReinv=[decimal]0; $sbc=[decimal]0; $ownerCash=[decimal]0
            $reinvest=[decimal]0; $ocm=[decimal]0; $debtEbitda=[decimal]0
        } else {
            $merchant = $merchant * ((D '1') + $o.MV[$i]) * ((D '1') + $o.MY[$i])
            $financial = $financial * ((D '1') + $o.FA[$i]) * ((D '1') + $o.FP[$i])
            $corporate = $corporate * ((D '1') + $o.CG[$i])
            $revenue = $merchant + $financial + $corporate
            $growth = ($revenue / $previousRevenue) - (D '1')
            $ebit = $revenue * $o.OM[$i]
            $preTax = $ebit - $Interest - $OtherExpense
            if ($preTax -gt 0) { $tax = $preTax * $o.Tax[$i] } else { $tax = [decimal]0 }
            $nci = if ($preTax -gt 0) { D '10' } else { [decimal]0 }
            $ni = $preTax - $tax - $nci
            $da = $revenue * $o.DA[$i]
            $capex = $revenue * $o.Capex[$i]
            $wc = $revenue * $o.WC[$i]
            $otherReinv = $revenue * $o.Oth[$i]
            $sbc = $revenue * $o.SBC[$i]
            $ownerCash = $ni + $da - $capex - $wc - $otherReinv
            $reinvest = $capex - $da + $wc + $otherReinv
            $ocm = $ownerCash / $revenue
            $denominator = $ebit + $da
            if ($denominator -ne 0) { $debtEbitda = $Debt / $denominator } else { $debtEbitda = [decimal]0 }
            $ic += $reinvest
            $equity += $reinvest
        }
        $factor = $factor * ((D '1') + $rate)
        $pv = $ownerCash / $factor
        $sumPV += $pv
        if ($revenue -eq 0) { $interestShown = [decimal]0 } else { $interestShown = $Interest }
        $endDate = [datetime]'2027-10-28'
        $endDate = $endDate.AddYears($i).ToString('yyyy-MM-dd')
        $rows += [pscustomobject]@{
            P=$period; End=$endDate; Merchant=$merchant; Financial=$financial; Corporate=$corporate; Revenue=$revenue; Growth=$growth
            OM=$o.OM[$i]; EBIT=$ebit; Interest=$interestShown; TaxRate=$o.Tax[$i]; Tax=$tax; NI=$ni
            DA=$da; Capex=$capex; WC=$wc; Other=$otherReinv; SBC=$sbc; OCF=$ownerCash; OCM=$ocm; Reinvest=$reinvest
            IC=$ic; Equity=$equity; DebtEBITDA=$debtEbitda; PV=$pv; Factor=$factor
        }
        $previousRevenue = $revenue
    }
    $terminal = [decimal]0
    $pvTerminal = [decimal]0
    if ($o.Event -eq 0) {
        $terminal = $rows[9].OCF * ((D '1') + $o.G) / ($rate - $o.G)
        $pvTerminal = $terminal / $rows[9].Factor
    }
    $unfloored = $sumPV + $pvTerminal
    if ($unfloored -gt 0) { $floored = $unfloored } else { $floored = [decimal]0 }
    return [pscustomobject]@{Rows=$rows; PVFlows=$sumPV; Terminal=$terminal; PVTerminal=$pvTerminal; Unfloored=$unfloored; Value=$floored}
}

function Prefade-Value($o, $baseCalc, [decimal]$rate) {
    if ($o.Event -gt 0) { return $baseCalc.Value }
    $row = $baseCalc.Rows[9]
    $i = 8
    $ebit = $row.Revenue * $o.OM[$i]
    $pretax = $ebit - $Interest - $OtherExpense
    $tax = if ($pretax -gt 0) { $pretax * $o.Tax[$i] } else { [decimal]0 }
    $ni = $pretax - $tax - (D '10')
    $ocf = $ni + ($row.Revenue*$o.DA[$i]) - ($row.Revenue*$o.Capex[$i]) - ($row.Revenue*$o.WC[$i]) - ($row.Revenue*$o.Oth[$i])
    $tv = $ocf * ((D '1') + $o.G) / ($rate - $o.G)
    return $baseCalc.PVFlows + ($tv / $baseCalc.Rows[9].Factor)
}

function F0([decimal]$x) { return ('{0:N0}' -f $x) }
function F1([decimal]$x) { return ('{0:N1}' -f $x) }
function F2([decimal]$x) { return ('{0:N2}' -f $x) }
function P1([decimal]$x) { return ('{0:N1}%' -f ($x * 100)) }

Write-Output ('KNOWN_TEST|2+3|' + ((D '2')+(D '3')))
$Results = @{}
$weighted = [decimal]0
foreach ($o in $Outcomes) {
    $calc = Calculate-Outcome $o $R
    $Results[$o.Id] = $calc
    $weighted += $o.Probability * ($calc.Value / $Shares)
    Write-Output ('OUTCOME|' + $o.Id + '|' + $o.Name + '|prob=' + $o.Probability)
    Write-Output 'INCOME|P|End|Merchant|Financial|Corporate|Revenue|Growth|OM|EBIT|Tax|CommonNI'
    foreach ($x in $calc.Rows) {
        Write-Output ('INCOME|' + $x.P + '|' + $x.End + '|' + (F0 $x.Merchant) + '|' + (F0 $x.Financial) + '|' + (F0 $x.Corporate) + '|' + (F0 $x.Revenue) + '|' + (P1 $x.Growth) + '|' + (P1 $x.OM) + '|' + (F0 $x.EBIT) + '|' + (F0 $x.Tax) + '|' + (F0 $x.NI))
    }
    Write-Output 'CASH|P|D&A|Capex|WC investment|Other reinvestment|SBC expensed|Owner cash|OC margin|Invested capital|Book equity|Owner funding|Debt/EBITDA|PV owner cash'
    foreach ($x in $calc.Rows) {
        if ($x.OCF -lt 0) { $ownerFunding = -$x.OCF } else { $ownerFunding = [decimal]0 }
        Write-Output ('CASH|' + $x.P + '|' + (F0 $x.DA) + '|' + (F0 $x.Capex) + '|' + (F0 $x.WC) + '|' + (F0 $x.Other) + '|' + (F0 $x.SBC) + '|' + (F0 $x.OCF) + '|' + (P1 $x.OCM) + '|' + (F0 $x.IC) + '|' + (F0 $x.Equity) + '|' + (F0 $ownerFunding) + '|' + (F2 $x.DebtEBITDA) + 'x|' + (F0 $x.PV))
    }

    Write-Output 'TEST|P|D|A|R|E|G|M trailing aggregate|O5 pass|O1 pass|O4 pass|O2 pass'
    for ($i=0; $i -lt 10; $i++) {
        $start = if ($i -ge 2) {$i-2} else {0}
        $sumCash=[decimal]0; $sumRev=[decimal]0; $gCount6=0; $gCount2=0
        for ($j=$start; $j -le $i; $j++) {
            $sumCash += $calc.Rows[$j].OCF; $sumRev += $calc.Rows[$j].Revenue
            if ($calc.Rows[$j].Growth -ge (D '0.06')) {$gCount6++}
            if ($calc.Rows[$j].Growth -gt (D '0.02')) {$gCount2++}
        }
        $mAgg = if ($sumRev -ne 0) {$sumCash/$sumRev} else {[decimal]0}
        $distress = if ($o.DFlag[$i] -eq 1) {1} else {0}
        $o1pass = if (($distress -eq 0) -and ($o.AFlag[$i] -eq 1) -and ($gCount6 -ge 2) -and ($mAgg -ge (D '0.22'))) {1} else {0}
        $erosionEconomic = $false
        if (($i -eq 9) -and ($calc.Rows[9].Revenue -le $calc.Rows[4].Revenue)) {$erosionEconomic=$true}
        if ($mAgg -lt (D '0.15')) {$erosionEconomic=$true}
        $o4pass = if (($distress -eq 0) -and ($o1pass -eq 0) -and ($o.EFlag[$i] -eq 1) -and $erosionEconomic) {1} else {0}
        $o2pass = if (($distress -eq 0) -and ($o1pass -eq 0) -and ($o4pass -eq 0) -and ($o.RFlag[$i] -eq 1) -and ($gCount2 -ge 2) -and ($mAgg -ge (D '0.18'))) {1} else {0}
        Write-Output ('TEST|' + ($i+1) + '|' + $o.DFlag[$i] + '|' + $o.AFlag[$i] + '|' + $o.RFlag[$i] + '|' + $o.EFlag[$i] + '|' + (P1 $calc.Rows[$i].Growth) + '|' + (P1 $mAgg) + '|' + $distress + '|' + $o1pass + '|' + $o4pass + '|' + $o2pass)
    }

    $low = Calculate-Outcome $o (D '0.0818')
    $high = Calculate-Outcome $o (D '0.1018')
    $prefade = Prefade-Value $o $calc $R
    $t = $calc.Rows[9]
    if ($o.Event -eq 0) {
        $nopat = $t.EBIT * ((D '1')-$o.Tax[9])
        $reinvestRate = if ($nopat -ne 0) {$t.Reinvest/$nopat} else {[decimal]0}
        $ronic = if ($reinvestRate -ne 0) {$o.G/$reinvestRate} else {[decimal]0}
        $bookRoic = if ($t.IC -ne 0) {$nopat/$t.IC} else {[decimal]0}
    } else {
        $nopat=[decimal]0; $reinvestRate=[decimal]0; $ronic=[decimal]0; $bookRoic=[decimal]0
    }
    Write-Output ('VALUE|PVflows=' + (F1 $calc.PVFlows) + '|TV=' + (F1 $calc.Terminal) + '|PVTV=' + (F1 $calc.PVTerminal) + '|unfloored=' + (F2 ($calc.Unfloored/$Shares)) + '|value=' + (F2 ($calc.Value/$Shares)) + '|r-100=' + (F2 ($low.Value/$Shares)) + '|r+100=' + (F2 ($high.Value/$Shares)) + '|prefade=' + (F2 ($prefade/$Shares)))
    Write-Output ('TERMINAL|Revenue=' + (F1 $t.Revenue) + '|Growth=' + (P1 $t.Growth) + '|OM=' + (P1 $t.OM) + '|D&A=' + (F1 $t.DA) + '|Capex=' + (F1 $t.Capex) + '|WC=' + (F1 $t.WC) + '|Other=' + (F1 $t.Other) + '|Reinvestment=' + (F1 $t.Reinvest) + '|NOPAT=' + (F1 $nopat) + '|ReinvestRate=' + (P1 $reinvestRate) + '|g=' + (P1 $o.G) + '|RONIC=' + (P1 $ronic) + '|IC=' + (F1 $t.IC) + '|BookROIC=' + (P1 $bookRoic) + '|OCF=' + (F1 $t.OCF))
}
Write-Output ('WEIGHTED|per-share|' + (F2 $weighted))
Write-Output ('PROB_SUM|' + (($Outcomes | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum))
