# Alibaba Group Holding Limited (BABA) compare-stage diagnostics
# Units: RMB millions except ratios and per-ADS amounts. Consensus fiscal-year
# data are date-rebased to the model's November 9 twelve-month periods.

$ErrorActionPreference = 'Stop'

function CMPD([string]$s) { [decimal]::Parse($s,[Globalization.CultureInfo]::InvariantCulture) }

$compareKnown = (CMPD '7.5') * (CMPD '0.04')
if ($compareKnown -ne (CMPD '0.3')) { throw 'Decimal sanity test failed' }

# Import the final refute-stage schedules and constants; suppress its report.
$null = . "$PSScriptRoot\04-refute-recompute.ps1"
$final = $global:BabaRefuteFinal
$shares = CMPD '2515205947.875'
$sharesMillions = $shares / (CMPD '1000000')
$fx = CMPD '6.6760'
$r = CMPD '0.0929'
$tax = CMPD '0.23'

# MarketScreener November 6, 2026 snapshot, fiscal years ending March 31.
# Interest Paid is presented as a negative amount on the provider's projected
# income statement. Values are outside consensus, not model inputs.
$consensusFY = @(
    [pscustomobject]@{ FY=2027; Revenue=CMPD '1120468'; EBIT=CMPD '92518'; InterestPaid=CMPD '-9451'; EBT=CMPD '117980'; NetIncome=CMPD '86544' },
    [pscustomobject]@{ FY=2028; Revenue=CMPD '1262702'; EBIT=CMPD '143082'; InterestPaid=CMPD '-9771'; EBT=CMPD '163967'; NetIncome=CMPD '129855' },
    [pscustomobject]@{ FY=2029; Revenue=CMPD '1444791'; EBIT=CMPD '195744'; InterestPaid=CMPD '-10167'; EBT=CMPD '215583'; NetIncome=CMPD '176013' }
)

# Exact calendar-day weights. P1 is Nov. 10, 2026-Nov. 9, 2027; P2 is
# Nov. 10, 2027-Nov. 9, 2028. The latter contains leap day.
$p1FY27Days = ([datetime]'2027-04-01' - [datetime]'2026-11-10').Days
$p1FY28Days = ([datetime]'2027-11-10' - [datetime]'2027-04-01').Days
$p2FY28Days = ([datetime]'2028-04-01' - [datetime]'2027-11-10').Days
$p2FY29Days = ([datetime]'2028-11-10' - [datetime]'2028-04-01').Days
if (($p1FY27Days + $p1FY28Days) -ne 365) { throw 'P1 day count failed' }
if (($p2FY28Days + $p2FY29Days) -ne 366) { throw 'P2 day count failed' }

function Rebase([decimal]$a, [decimal]$b, [decimal]$daysA, [decimal]$daysB) {
    (($a * $daysA) + ($b * $daysB)) / ($daysA + $daysB)
}

$fy27 = $consensusFY[0]; $fy28 = $consensusFY[1]; $fy29 = $consensusFY[2]
$consensus = @(
    [pscustomobject]@{
        Period='P1'; EndDate='2027-11-09'
        Revenue=Rebase $fy27.Revenue $fy28.Revenue $p1FY27Days $p1FY28Days
        NetIncome=Rebase $fy27.NetIncome $fy28.NetIncome $p1FY27Days $p1FY28Days
        EBIT=Rebase $fy27.EBIT $fy28.EBIT $p1FY27Days $p1FY28Days
        EBT=Rebase $fy27.EBT $fy28.EBT $p1FY27Days $p1FY28Days
        InterestPaid=Rebase $fy27.InterestPaid $fy28.InterestPaid $p1FY27Days $p1FY28Days
    },
    [pscustomobject]@{
        Period='P2'; EndDate='2028-11-09'
        Revenue=Rebase $fy28.Revenue $fy29.Revenue $p2FY28Days $p2FY29Days
        NetIncome=Rebase $fy28.NetIncome $fy29.NetIncome $p2FY28Days $p2FY29Days
        EBIT=Rebase $fy28.EBIT $fy29.EBIT $p2FY28Days $p2FY29Days
        EBT=Rebase $fy28.EBT $fy29.EBT $p2FY28Days $p2FY29Days
        InterestPaid=Rebase $fy28.InterestPaid $fy29.InterestPaid $p2FY28Days $p2FY29Days
    }
)

# Model series: claim failure has zero operating receipts on its representative
# path, so its 2% probability contributes zero revenue and net income here.
$model = @()
foreach ($periodIndex in 0,1) {
    $weightedRevenue = CMPD '0'; $weightedNI = CMPD '0'
    foreach ($x in $final.Results) {
        $weightedRevenue += $x.Probability * $x.Schedule[$periodIndex].Revenue
        $weightedNI += $x.Probability * $x.Schedule[$periodIndex].CommonNI
    }
    $o2 = $final.Results | Where-Object ID -eq 'O2'
    $model += [pscustomobject]@{
        Period=('P' + ($periodIndex + 1)); EndDate=if($periodIndex -eq 0){'2027-11-09'}else{'2028-11-09'}
        WeightedRevenue=$weightedRevenue; WeightedNI=$weightedNI
        O2Revenue=$o2.Schedule[$periodIndex].Revenue; O2NI=$o2.Schedule[$periodIndex].CommonNI
    }
}

# Net-income gap decomposition. The outside provider's projected net
# non-operating income is EBT - EBIT. To isolate the investment/equity-income
# basis that the model excludes while retaining debt interest on both sides,
# add back the provider's negative Interest Paid line and apply the model's 23%
# tax rate. This is an estimate, not a sourced consensus subtotal.
$gaps = @()
for ($i=0; $i -lt 2; $i++) {
    $c = $consensus[$i]; $m = $model[$i]
    $gap = $c.NetIncome - $m.O2NI
    $basisPretax = $c.EBT - $c.EBIT - $c.InterestPaid
    $basis = $basisPretax * ((CMPD '1') - $tax)
    $o2Margin = $m.O2NI / $m.O2Revenue
    $scale = ($c.Revenue - $m.O2Revenue) * $o2Margin
    $margin = $gap - $basis - $scale
    if ([math]::Abs([double](($basis + $scale + $margin) - $gap)) -gt 0.000001) { throw "Gap decomposition failed for $($c.Period)" }
    $gaps += [pscustomobject]@{Period=$c.Period; Gap=$gap; BasisPretax=$basisPretax; Basis=$basis; Scale=$scale; Margin=$margin; O2Margin=$o2Margin}
}

$terminalG = @{O1=CMPD '0.035'; O2=CMPD '0.030'; O3=CMPD '0.025'; O4=CMPD '0.020'}
$nciRatio = @{O1=CMPD '0.0025'; O2=CMPD '0.0025'; O3=CMPD '0.0025'; O4=CMPD '0.0015'}

function Decimal-Factor([decimal]$rate, [int]$periods) {
    $f = CMPD '1'
    1..$periods | ForEach-Object { $f *= (CMPD '1') + $rate }
    $f
}

function PerADS([decimal]$equityRmbMillions, [decimal]$shareCount) {
    (($equityRmbMillions * (CMPD '1000000')) / $shareCount) / $fx
}

# Change only the discount convention. Forecast cash, terminal cash, g,
# excess assets and share count remain fixed.
function Value-At-Rate([object]$x, [decimal]$rate) {
    $pv = CMPD '0'; $factor = CMPD '1'
    foreach ($row in $x.Schedule) {
        $factor *= (CMPD '1') + $rate
        $pv += $row.OwnerCash / $factor
    }
    $g = $terminalG[$x.ID]
    $pvTerminal = ($x.TerminalCash / ($rate - $g)) / $factor
    PerADS ($pv + $pvTerminal + $final.ValuationExcess) $shares
}

# Change only terminal growth. P1-P10 cash, r, P10 ratios, leverage, excess
# assets and shares stay fixed. O1/O2 retain the refute-stage rule that
# unsupported terminal RONIC may not exceed r.
function Value-At-TerminalGrowth([object]$x, [decimal]$g) {
    $last = $x.Schedule[-1]
    $terminalRevenue = $last.Revenue * ((CMPD '1') + $g)
    $terminalEBIT = $terminalRevenue * ($last.EBIT / $last.Revenue)
    $terminalInterest = $last.Debt * (CMPD '0.04')
    $terminalPretax = $terminalEBIT - $terminalInterest
    $terminalTax = if($terminalPretax -gt 0){$terminalPretax * $tax}else{CMPD '0'}
    $terminalNCI = if($terminalPretax -gt 0){$terminalRevenue * $nciRatio[$x.ID]}else{CMPD '0'}
    $terminalNI = $terminalPretax - $terminalTax - $terminalNCI
    $terminalDA = $terminalRevenue * ($last.DA / $last.Revenue)
    $terminalCapex = $terminalRevenue * ($last.Capex / $last.Revenue)
    $terminalNWC = $terminalRevenue * ($last.NWC / $last.Revenue)
    $terminalWC = $terminalNWC - $last.NWC
    $terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC
    $terminalNOPAT = $terminalEBIT * ((CMPD '1') - $tax)
    if ($x.ID -in @('O1','O2')) {
        $required = $terminalNOPAT * $g / $r
        if ($required -gt $terminalNetInvestment) { $terminalNetInvestment = $required }
    }
    $terminalBorrowing = $final.L * $terminalNetInvestment
    $terminalCash = $terminalNI - $terminalNetInvestment + $terminalBorrowing
    $factor = Decimal-Factor $r 10
    $pvTerminal = ($terminalCash / ($r - $g)) / $factor
    PerADS ($x.PVExplicit + $pvTerminal + $final.ValuationExcess) $shares
}

# Verify the alternate-growth function reproduces every corrected base value.
foreach ($x in $final.Results) {
    $check = Value-At-TerminalGrowth $x $terminalG[$x.ID]
    if ([math]::Abs([double]($check - $x.Value)) -gt 0.000001) { throw "Terminal-growth reproduction failed for $($x.ID): $check vs $($x.Value)" }
}

function Weighted-At-Rate([decimal]$rate) {
    $v = CMPD '0'
    foreach ($x in $final.Results) { $v += $x.Probability * (Value-At-Rate $x $rate) }
    $v
}

function Weighted-At-Growth([decimal]$growth) {
    $v = CMPD '0'
    foreach ($x in $final.Results) { $v += $x.Probability * (Value-At-TerminalGrowth $x $growth) }
    $v
}

$bridges = @(
    [pscustomobject]@{Method='Mingyang/Fund PDF DCF'; Convention='Discount rate 9.29% to 11.50%'; Value=Weighted-At-Rate (CMPD '0.115')},
    [pscustomobject]@{Method='Mingyang/Fund PDF DCF'; Convention='Terminal growth outcome-specific to 3.50%'; Value=Weighted-At-Growth (CMPD '0.035')},
    [pscustomobject]@{Method='Mingyang/Fund PDF DCF'; Convention='Explicit horizon 10 years to 10 years'; Value=$final.Weighted},
    [pscustomobject]@{Method='Mingyang/Fund PDF DCF'; Convention='Diluted ADS 2.515206bn to stated ~2.400bn'; Value=$final.Weighted * ($shares / (CMPD '2400000000'))},
    [pscustomobject]@{Method='GuruFocus earnings DCF'; Convention='Discount rate 9.29% to 11.00%'; Value=Weighted-At-Rate (CMPD '0.11')},
    [pscustomobject]@{Method='GuruFocus earnings DCF'; Convention='Terminal growth outcome-specific to 4.00%'; Value=Weighted-At-Growth (CMPD '0.04')}
)

"Known test: 7.5 * 0.04 = $compareKnown"
"Date weights: P1 FY27/FY28 $p1FY27Days/$p1FY28Days; P2 FY28/FY29 $p2FY28Days/$p2FY29Days"
"Shares: $shares; FX: $fx; corrected weighted value: $($final.Weighted)"

"`nConsensus and model (RMB millions; EPS RMB/ADS and USD/ADS)"
for ($i=0; $i -lt 2; $i++) {
    $c=$consensus[$i]; $m=$model[$i]
    '{0} Consensus revenue {1:N3}; NI {2:N3}; EPS RMB {3:N6}; EPS USD {4:N6}' -f $c.Period,$c.Revenue,$c.NetIncome,($c.NetIncome/$sharesMillions),(($c.NetIncome/$sharesMillions)/$fx)
    '{0} Weighted model revenue {1:N3}; NI {2:N3}; EPS RMB {3:N6}; EPS USD {4:N6}' -f $c.Period,$m.WeightedRevenue,$m.WeightedNI,($m.WeightedNI/$sharesMillions),(($m.WeightedNI/$sharesMillions)/$fx)
    '{0} O2 revenue {1:N3}; NI {2:N3}; EPS RMB {3:N6}; EPS USD {4:N6}' -f $c.Period,$m.O2Revenue,$m.O2NI,($m.O2NI/$sharesMillions),(($m.O2NI/$sharesMillions)/$fx)
}

"`nGap decomposition: consensus NI minus O2 NI"
foreach ($g in $gaps) {
    '{0} gap {1:N3}; basis pre-tax {2:N3}; basis after-tax {3:N3}; scale {4:N3}; margin {5:N3}; O2 net margin {6:P6}' -f $g.Period,$g.Gap,$g.BasisPretax,$g.Basis,$g.Scale,$g.Margin,$g.O2Margin
}

"`nMethod bridges"
foreach ($b in $bridges) {
    '{0} | {1} | value {2:N6} | effect {3:+0.000000;-0.000000;0.000000}' -f $b.Method,$b.Convention,$b.Value,($b.Value-$final.Weighted)
}

"`nPer-outcome share-count diagnostic (2.400bn ADS minus corrected)"
foreach ($x in $final.Results) {
    $alt=$x.Value*($shares/(CMPD '2400000000'))
    '{0} {1:+0.000000;-0.000000;0.000000}' -f $x.ID,($alt-$x.Value)
}

$global:BabaCompareConsensus=$consensus
$global:BabaCompareModel=$model
$global:BabaCompareGaps=$gaps
$global:BabaCompareBridges=$bridges

'All compare diagnostics passed.'
