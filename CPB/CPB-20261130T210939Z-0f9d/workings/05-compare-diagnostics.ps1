$ErrorActionPreference = 'Stop'
# USD millions except EPS and per-share values. Forecast inputs below are diagnostic only.
$consensus = @{
    Sales = @([decimal]9499,[decimal]9467,[decimal]9557)
    NI = @([decimal]'515.1',[decimal]'560.7',[decimal]'583.3')
    EPS = @([decimal]'1.675',[decimal]'1.813',[decimal]'1.884')
    Q1Sales = @([decimal]2559,[decimal]2544); Q2Sales = @([decimal]2499,[decimal]2489)
    Q1NI = @([decimal]'119.1',[decimal]'142.2'); Q2NI = @([decimal]'124.3',[decimal]'139.2')
    QuarterlySumSales = @([decimal]9451,[decimal]9431)
    QuarterlySumNI = @([decimal]'484.1',[decimal]'522.2')
}
$fiscalEnd = @([datetime]'2026-08-02',[datetime]'2027-08-01',[datetime]'2028-07-30')
$announcedQ1 = [datetime]'2026-11-02'
$valuationDate = [datetime]'2026-11-30'
# A separate one-time expected after-tax owner cash recovery, based on the smaller vendor channel.
[decimal]$lastFiledShares = 300
[decimal]$quotedQ4RefundPerShare = '.035'
[decimal]$vendorScenarioFraction = '.25'
[decimal]$receiptProbability = '.50'
[decimal]$financeChartsRate = '.07'
[decimal]$financeChartsExit = '9.78'
[decimal]$financeChartsGrowth = '.03'
[decimal]$financeChartsStartingFCF = '2.29'
[decimal]$slateRate = '.085'
[decimal]$slateMargin = '.122'
[decimal]$slateEarlyGrowth = '-.05'
[decimal]$slateLastGrowth = '.025'
[decimal]$slateCapital = '.27'
[decimal]$filedSales = 9744
[decimal]$slateShares = 300
[decimal]$recordedInterest = 110
[decimal]$estimateSellerPrincipal = 135
$refuteInputFile = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$refuteCode = Get-Content -Raw -Encoding UTF8 (Join-Path $PSScriptRoot '04-refute-rebuild.ps1')
$libraryEnd = $refuteCode.IndexOf('$prev = @{}')
if ($libraryEnd -lt 0) { throw 'Refute valuation functions were not found.' }
$refuteLibrary = $refuteCode.Substring(0,$libraryEnd).Replace("(Join-Path " + '$PSScriptRoot' + " '03-model-dcf.ps1')",'$refuteInputFile')
. ([scriptblock]::Create($refuteLibrary)) | Out-Null

function Discount([decimal]$rate,[int]$years) {
    [decimal]$result = 1
    for ($j=0; $j -lt $years; $j++) { $result *= (1+$rate) }
    $result
}
Assert-Close (121/(Discount ([decimal]'.1') 2)) 100 'Compare decimal discount check'
$open = Get-StartingInputs 5
$all = @{}
[decimal]$originalWeighted = 0
[decimal]$correctedWeighted = 0
$cashRecovery = $lastFiledShares*$quotedQ4RefundPerShare*$vendorScenarioFraction*$receiptProbability
$recoveryPerShare = $cashRecovery/(Discount $r 1)/$shares
foreach ($id in $probs.Keys) {
    $v = Revalue $id $r 5 $open $false $false
    $all[$id] = $v
    $originalWeighted += [decimal]$probs[$id]*$v.Value
    $updated = $v.Value
    if ($id -ne 'E') { $updated += $recoveryPerShare }
    $correctedWeighted += [decimal]$probs[$id]*$updated
    if ($id -ne 'E') {
        $lo = Revalue $id ($r-[decimal]'.01') 5 $open $false $false
        $hi = Revalue $id ($r+[decimal]'.01') 5 $open $false $false
        $nb = Revalue $id $r 5 $open $true $false
        $held = Revalue $id $r 5 $open $false $true
        Write-Output ('Value {0} {1:F8} -> {2:F8}; sensitivities {3:F6} / {4:F6} / {5:F6} / {6:F6}' -f
            $id,$v.Value,$updated,
            ($lo.Value+$cashRecovery/(Discount ($r-[decimal]'.01') 1)/$shares),
            ($hi.Value+$cashRecovery/(Discount ($r+[decimal]'.01') 1)/$shares),
            ($nb.Value+$recoveryPerShare),($held.Value+$recoveryPerShare))
    }
}
Assert-Close $originalWeighted ([decimal]'23.303634396') 'Refute probability-weighted value'
Assert-Close ($correctedWeighted-$originalWeighted) ((1-[decimal]$probs.E)*$recoveryPerShare) 'Weighted cash recovery'
Write-Output ('Weighted baseline {0:F9}; applied refund {1:F9}; revised {2:F9}; expected refund cash {3:F4}' -f
    $originalWeighted,($correctedWeighted-$originalWeighted),$correctedWeighted,$cashRecovery)

$elapsedQ2Days = @(
    ($valuationDate-$announcedQ1).Days,
    (($valuationDate.AddYears(1)-$fiscalEnd[1]).Days-91),
    (($valuationDate.AddYears(2)-$fiscalEnd[2]).Days-91))
function Rebase-Annual($annual,$q1Estimate,$q2Estimate) {
    $part = @(
        ($q1Estimate[0]+$q2Estimate[0]*[decimal]$elapsedQ2Days[0]/91),
        ($q1Estimate[1]+$q2Estimate[1]*[decimal]$elapsedQ2Days[1]/91),
        (($q1Estimate[1]+$q2Estimate[1]*[decimal]$elapsedQ2Days[2]/91)*$annual[2]/$annual[1])
    )
    Write-Output ($annual[0]-$part[0]+$part[1])
    Write-Output ($annual[1]-$part[1]+$part[2])
}
$rebasedSales = @(Rebase-Annual $consensus.Sales $consensus.Q1Sales $consensus.Q2Sales)
$rebasedNI = @(Rebase-Annual $consensus.NI $consensus.Q1NI $consensus.Q2NI)
function Rebase-WithProportionalQuarterlyReconciliation($annual,$q1,$q2,$quarterlySum) {
    $factors = @(($annual[0]/$quarterlySum[0]),($annual[1]/$quarterlySum[1]))
    $newQ1 = @(($q1[0]*$factors[0]),($q1[1]*$factors[1]))
    $newQ2 = @(($q2[0]*$factors[0]),($q2[1]*$factors[1]))
    Rebase-Annual $annual $newQ1 $newQ2
}
$reconciledSales = @(Rebase-WithProportionalQuarterlyReconciliation $consensus.Sales $consensus.Q1Sales $consensus.Q2Sales $consensus.QuarterlySumSales)
$reconciledNI = @(Rebase-WithProportionalQuarterlyReconciliation $consensus.NI $consensus.Q1NI $consensus.Q2NI $consensus.QuarterlySumNI)
$baseBOperations = Get-Operations $cases.B $open $false
for ($i=0; $i -lt 2; $i++) {
    [decimal]$weightedSales = 0
    [decimal]$weightedNI = 0
    foreach ($id in $probs.Keys) {
        if ($id -eq 'E') { continue }
        $weightedSales += [decimal]$probs[$id]*$all[$id].Rows[$i].Sales
        $weightedNI += [decimal]$probs[$id]*$all[$id].Rows[$i].NI
    }
    $b = $all.B.Rows[$i]
    $scale = ($rebasedSales[$i]-$b.Sales)*$b.NI/$b.Sales
    $gap = $rebasedNI[$i]-$b.NI
    $transitionAfterTax = $baseBOperations[$i].Transition*(1-$tax)
    $sellerAfterTax = [decimal]0
    if ($i -eq 0) { $sellerAfterTax = ($sellerCash-$augSeller)*(1-$tax) }
    Write-Output ('P{0} consensus {1:F4}/{2:F4}/{3:F6}; weighted {4:F4}/{5:F4}/{6:F6}; B {7:F4}/{8:F4}/{9:F6}' -f
        ($i+1),$rebasedSales[$i],$rebasedNI[$i],($rebasedNI[$i]/$shares),$weightedSales,$weightedNI,($weightedNI/$shares),$b.Sales,$b.NI,($b.NI/$shares))
    Write-Output ('P{0} NI gap {1:F4}; scale {2:F4}; basis plus margin {3:F4}; possible basis B transition {4:F4}; seller {5:F4}' -f
        ($i+1),$gap,$scale,($gap-$scale),$transitionAfterTax,$sellerAfterTax)
    Write-Output ('P{0} consensus with proportional quarterly reconciliation: sales {1:F4}, NI {2:F4}' -f ($i+1),$reconciledSales[$i],$reconciledNI[$i])
}
for ($j=0; $j -lt 3; $j++) {
    Write-Output ('FY{0} ratio of forecast NI to quoted EPS {1:F4}' -f (2027+$j),($consensus.NI[$j]/$consensus.EPS[$j]))
}

# Convention bridges start from Refute. They exclude the separate refund discovery.
# Each method keeps scenario weights and E recovery while showing one convention at a time.
$bookFinancingClaims = $debtAtValuation+$swap+$recordedInterest+$estimateSellerPrincipal
function Diagnostic([string]$method,[int]$step) {
    [decimal]$total = 0
    foreach ($id in $probs.Keys) {
        if ($id -eq 'E') { continue }
        $v = $all[$id]
        $row10 = $v.Rows[9]
        $discount = $r
        $denominator = $shares
        $yearTenRevenue = $row10.Sales
        $g = $v.G
        $exit = $v.Owner/($discount-$g)
        $enterpriseBasis = $method -in @('Morningstar','Slate')
        $extra = $open.Excess
        if ($enterpriseBasis) { $extra -= $bookFinancingClaims }
        if ($method -eq 'FinanceCharts') { $discount = $financeChartsRate; $exit = $v.Owner/($discount-$g) }
        if ($method -eq 'Slate' -and $step -ge 2) { $discount = $slateRate }
        if ($method -eq 'Slate' -and $step -ge 6) { $denominator = $slateShares }
        $pv = [decimal]0
        $priorSales = $filedSales
        for ($i=0; $i -lt 10; $i++) {
            $row = $v.Rows[$i]
            $sales = $row.Sales
            $investment = $row.Invest
            $y = $i+1
            if ($method -eq 'Slate' -and $step -ge 4) {
                $growth = $slateEarlyGrowth
                if ($y -gt 5) { $growth += ($slateLastGrowth-$slateEarlyGrowth)*($y-5)/5 }
                $sales = $priorSales*(1+$growth)
                $investment *= $sales/$row.Sales
            }
            if ($method -eq 'Slate' -and $step -ge 5) {
                $investment = $slateCapital*[math]::Max([decimal]0,($sales-$priorSales))
            }
            $cf = $row.CashFlow
            if ($enterpriseBasis) { $cf = $row.NI+$row.Interest*(1-$tax)-$investment-$row.Buy }
            if ($method -eq 'Slate' -and $step -ge 3) {
                $cf = $sales*$slateMargin-$investment-$row.Buy
            }
            if ($method -eq 'FinanceCharts' -and $step -ge 3) {
                $cf = $v.Rows[0].CashFlow*(Discount $financeChartsGrowth $i)
                if ($step -ge 4) { $cf = $financeChartsStartingFCF*$shares*(Discount $financeChartsGrowth $y) }
            }
            if ($method -eq 'FinanceCharts' -and $step -ge 2 -and $y -eq 10) { $exit = $cf*$financeChartsExit }
            $pv += $cf/(Discount $discount $y)
            $yearTenRevenue = $sales
            $priorSales = $sales
        }
        if ($enterpriseBasis) {
            $p11 = $v.NOPAT
            $i11 = $v.Invest
            if ($method -eq 'Slate' -and $step -ge 3) { $p11 = $yearTenRevenue*(1+$g)*$slateMargin }
            if ($method -eq 'Slate' -and $step -eq 4) { $i11 *= $yearTenRevenue/$row10.Sales }
            if ($method -eq 'Slate' -and $step -ge 5) { $i11 = $yearTenRevenue*$g*$slateCapital }
            $exit = ($p11-$i11)/($discount-$g)
            if ($method -eq 'Morningstar' -and $step -ge 2 -and $v.R -gt $r) {
                # Use a ten-year fade as an illustrative Stage II, with operating growth unchanged.
                $exit = [decimal]0
                for ($t=1; $t -le 10; $t++) {
                    $newReturn = $v.R+($r-$v.R)*($t-1)/10
                    $nopat = $v.NOPAT*(Discount $g ($t-1))
                    $exit += $nopat*(1-$g/$newReturn)/(Discount $discount $t)
                }
                $exit += $v.NOPAT*(Discount $g 10)*(1-$g/$r)/($discount-$g)/(Discount $discount 10)
            }
        }
        if ($method -eq 'FinanceCharts' -and $step -ge 5) { $extra = 0 }
        $perShare = ($pv+$exit/(Discount $discount 10)+$extra)/$denominator
        $total += [decimal]$probs[$id]*[math]::Max([decimal]0,$perShare)
    }
    if ($method -eq 'FinanceCharts' -and $step -ge 6) { $total /= (1-[decimal]$probs.E) }
    $total
}
foreach ($method in @('Morningstar','FinanceCharts','Slate')) {
    $prev = $originalWeighted
    $lastStep = 6
    if ($method -eq 'Morningstar') { $lastStep = 2 }
    for ($step=1; $step -le $lastStep; $step++) {
        $v = Diagnostic $method $step
        Write-Output ('Bridge {0} {1}: {2:F6} effect {3:F6}' -f $method,$step,$v,($v-$prev))
        $prev = $v
    }
}
