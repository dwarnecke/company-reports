$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Independent transcription of filings and the dated research, weigh and model documents.
# Units are USD millions, except shares in millions, and percentage inputs where noted.
$date = [datetime]'2026-11-30'
$r = 0.0493d + 0.0441d
$shareCount = 71.7d
$probability = [ordered]@{ W1=0.60d; W2=0.20d; W3=0.10d; W4=0.08d; W5=0.02d }
$reportedValue = [ordered]@{ W1=395.3995d; W2=471.1934d; W3=218.1902d; W4=318.9608d; W5=0d }

# MSCI FY2025 10-K and September 2026 10-Q. Columns: FY25, 9M26, 9M25.
$history = @'
Line|FY25|Nine26|Nine25
Revenue|3134.459|2609.8|2311.9
EBIT|1713.567|1446.5|1249.9
Pretax|1494.256|1234.4|1105.4
Income|1202.305|1099|917.6
BookTax|291.951|135.4|187.8
CashTax|222.268|242.7|156.2
IntangibleAmortization|169.480|130.9|128.6
PropertyDepreciation|23.405|18.6|15.9
CashFlowSBC|111.343|100.6|85.8
PropertyCapex|39.319|27.2|26.9
SoftwareCapex|90.542|96.7|66.7
CashFromOperations|1588.446|1113.7|1087.3
AcquisitionCash|0|174.7|0
SellerCash|12.145|10.9|12.1
AR|-164.236|126.8|79.3
Prepaid|-7.591|-12.1|-1
AP|0.559|-9.5|1.1
PayComp|20.612|-23.5|-28.5
OtherAccrued|61.599|-14|27.3
DeferredSales|96.426|-200.4|-162.3
'@ | ConvertFrom-Csv -Delimiter '|'

# Index subscriptions, linked-asset fees, one-off index, Analytics, Climate, Private Assets.
$annualSales = [decimal[]]@(957.897, 770.670, 58.241, 714.397, 353.915, 279.339)
$ytdSales26 = [decimal[]]@(786.7, 704.2, 49, 570.4, 277.5, 222)
$ytdSales25 = [decimal[]]@(711.5, 559, 37.2, 532.1, 263.6, 208.5)
$q3Sales26 = [decimal[]]@(269.5, 246.6, 16.5, 191, 93.7, 74.7)
$q4Sales26 = [decimal[]]@(276, 244, 21, 197, 95, 77)
$q3CostMix = [decimal[]]@(152.2, 90.2, 47.6, 47.2)
$sbcMix = [decimal[]]@(0.34, 0.30, 0.19, 0.17)
$q4Sbc = 35d
$q4Rate = 0.1875d
$guidance = @{ Cost=1555d; Da=200d; Expense=289.5d; Capex=165d; Cfo=1680d }
$nineMonths = @{ Cost=1163.3d; Da=149.5d; Expense=214.9d; Capex=123.9d; Cfo=1113.7d }

# September 30 balance sheet components and Note 7. Interest and lender capacity in USD millions.
$cashSep = 261d
$reserve = 250d + 3.6d
$openingCurrentAssets = 860.1d + 87d
$sellerCurrent = 18.8d
$sellerLong = 19.9d
$openingCurrentLiab = 5.9d + 217.7d + 256.7d + 1036.7d - 24.4d - $sellerCurrent
$openingLongAssets = 99.1d + 3047.8d + 899.1d
$taxLeaseOtherAssets = 90.8d + 151.4d + 45.6d + 53.4d
$otherOpLiab = 57.9d + 24.4d + 149.2d + 29.7d + 141d - $sellerLong
$bookDebt = 6716.9d
$principal = 6760d
$revolverDrawn = 810d
$revolverCommitment = 1600d
$revolverCoupon = 0.053d
$commitmentRate = 0.002d  # Pricing level 3; credit agreement sections 1.01 and 2.09(a).
$covenant = 4.25d
$feeAmortization = 7.5d
$currentFinancingFeeAsset = 1.2d
$noncurrentFinancingFeeAsset = 3.5d
$historicalFeeAssets = [decimal[]]@(4.0, 5.6)
# FactSet FY2026 10-K: current and long-term debt, equity, cash and financial investments.
$factSetOperatingIncome = 699.957d
$factSetPretaxIncome = 649.716d
$factSetTax = 116.235d
$factSetCapital25 = 1368.260d + 2186.413d - 337.651d - 17.445d
$factSetCapital26 = 499.436d + 870.586d + 2001.866d - 233.339d - 31.993d
$fixedNotes = @'
Maturity|Amount|Coupon
2029-11-15|1000|0.04
2030-09-01|900|0.03625
2031-02-15|1000|0.03875
2031-11-01|600|0.03625
2033-08-15|700|0.03250
2035-09-01|1250|0.05250
2036-03-15|500|0.05150
'@ | ConvertFrom-Csv -Delimiter '|'

# Corrected financing treatment. FY2025 cash paid, gross notes issued and new commitment.
$cashFeesFY25 = 20.082d
$newNotePrincipalFY25 = 1250d + 500d
$commitmentRolloverYears = 5
$replacementNoteYears = 10
$cashFeeRate = $cashFeesFY25 / ($newNotePrincipalFY25 + $revolverCommitment)

# Driver knots are percentages except direct cost factor, debt yield, perpetual growth
# and return on capital. Each line supplies P1, P4 and P10.
$data = @'
Line|W1|W2|W3|W4
Sub|10.5,7.5,3.8|11.3,9.5,4.5|8.3,3.4,2.4|10.5,7.5,3.8
Vol|9.5,7.5,4.3|10,8.5,5|7.5,2.5,3.2|9.5,7.5,4.3
Price|-3.4,-1.8,-0.9|-3,-1.4,-0.6|-4.2,-4.8,-1.2|-3.4,-1.8,-0.9
OtherSales|1,2.5,3|4.5,5.5,3.5|0,-2,2|1,2.5,3
Analytics|7.3,6.5,3.5|9,11.5,5.2|6.4,5.2,3.1|3.8,-2.5,1.8
Climate|4.5,4.5,3|5.5,7.9,4.3|3.5,2.9,1.9|1.8,-1.8,2
Private|8,7.3,4|11,15.5,6|7,6,3.5|5.7,-1.2,2.9
Direct|1,0.99,0.98|1.015,1.035,0.99|1.025,1.16,1.20|1.025,1.10,1.08
Selling|8.9,8.7,8.3|9.1,9.3,8.5|9.2,10.1,10.6|9.1,9.6,9.1
RD|4.7,4.6,4.4|5.1,5.6,4.7|4.8,5.2,4.9|4.8,5.3,4.5
GA|4.6,4.5,4.3|4.6,4.5,4.1|4.8,5.4,5.4|4.7,4.9,4.7
SBC|3.9,3.9,3.7|3.9,4,3.8|4,4.2,4.3|3.9,4.1,4
Capex|4.7,4.65,4.35|5.05,5.4,5|4.8,5,4.6|4.8,5.1,4.5
DA|5.55,5.1,4.3|5.6,5.2,4.7|5.6,5.5,4.7|5.6,5.4,4.4
NWC|-16.6,-17,-17|-16.8,-18,-18.5|-16,-13.5,-12.5|-16.2,-14.4,-14
OtherInvest|1,1.2,0.9|2.1,2.7,1.8|0.9,0.8,0.6|1,1,0.7
Taxes|19.5,20,20.5|19.5,20,20.5|20,20.5,21|20,20.5,21
'@ | ConvertFrom-Csv -Delimiter '|'
$terminalGrowth = @{ W1=0.03d; W2=0.035d; W3=0.02d; W4=0.0275d }
$refinancingCoupon = @{ W1=0.058d; W2=0.0565d; W3=0.0675d; W4=0.063d }
$annualTaxAttr = @{ W1=5d; W2=5d; W3=3d; W4=3d }
$moatR = 0.24d
$runControls = @(
    @{ Name='Reproduced'; Timing=$false; Fees=$false; Assets=$false; Commitment=$false; Delta=0d; NoNetBorrow=$false; HoldRatios=$false },
    @{ Name='R1'; Timing=$true; Fees=$false; Assets=$false; Commitment=$false; Delta=0d; NoNetBorrow=$false; HoldRatios=$false },
    @{ Name='R2'; Timing=$true; Fees=$true; Assets=$false; Commitment=$false; Delta=0d; NoNetBorrow=$false; HoldRatios=$false },
    @{ Name='R3'; Timing=$true; Fees=$true; Assets=$true; Commitment=$false; Delta=0d; NoNetBorrow=$false; HoldRatios=$false },
    @{ Name='Corrected'; Timing=$true; Fees=$true; Assets=$true; Commitment=$true; Delta=0d; NoNetBorrow=$false; HoldRatios=$false },
    @{ Name='RateMinus'; Timing=$true; Fees=$true; Assets=$true; Commitment=$true; Delta=-0.01d; NoNetBorrow=$false; HoldRatios=$false },
    @{ Name='RatePlus'; Timing=$true; Fees=$true; Assets=$true; Commitment=$true; Delta=0.01d; NoNetBorrow=$false; HoldRatios=$false },
    @{ Name='NoBorrowing'; Timing=$true; Fees=$true; Assets=$true; Commitment=$true; Delta=0d; NoNetBorrow=$true; HoldRatios=$false },
    @{ Name='HeldRatios'; Timing=$true; Fees=$true; Assets=$true; Commitment=$true; Delta=0d; NoNetBorrow=$false; HoldRatios=$true }
)

function Get-Total([decimal[]]$values) {
    $total = 0d
    foreach ($v in $values) { $total += $v }
    return $total
}
function Get-CheckPv([decimal]$cash, [decimal]$rate, [int]$period) {
    for ($j = 0; $j -lt $period; $j++) { $cash /= 1d + $rate }
    return $cash
}
function Get-AuditDirect([decimal[]]$x) {
    return 0.09d * ($x[0] + $x[1] + $x[2]) + 0.22d * $x[3] + 0.25d * $x[4] + 0.30d * $x[5]
}

if ((Get-CheckPv 121d 0.10d 2) -ne 100d -or (Get-Total $probability.Values) -ne 1d -or $r -ne 0.0934d) {
    throw 'Rate, weights or simple decimal validation failed.'
}

$ttm = @{}
foreach ($line in $history) { $ttm[$line.Line] = [decimal]$line.FY25 + [decimal]$line.Nine26 - [decimal]$line.Nine25 }
$ttmDa = $ttm.IntangibleAmortization + $ttm.PropertyDepreciation
$ttmCapex = $ttm.PropertyCapex + $ttm.SoftwareCapex
$ttmNwc = -($ttm.AR + $ttm.Prepaid + $ttm.AP + $ttm.PayComp + $ttm.OtherAccrued + $ttm.DeferredSales)
$q4Total = Get-Total $q4Sales26
$stub = @{}
foreach ($key in $guidance.Keys) { $stub[$key] = $guidance[$key] - $nineMonths[$key] }
$q4PreTax = $q4Total - $stub.Cost - $stub.Expense
$q4NormalIncome = $q4PreTax * (1d - $q4Rate)
$q4WcChange = $q4NormalIncome + $stub.Da + $q4Sbc - $stub.Cfo
$bridgeCash = $cashSep + 2d * ($stub.Cfo - $stub.Capex)/3d - (627.2d-552.3d) - 2.05d*71.5d
$excess = [math]::Max(0d, $bridgeCash - $reserve)
$workingAssetRatio = $openingCurrentAssets / $ttm.Revenue
$septOpCapital = $reserve + $openingCurrentAssets - $openingCurrentLiab +
    $openingLongAssets + $taxLeaseOtherAssets - $otherOpLiab
$fundingRatio = $bookDebt / $septOpCapital
$startingWc = $openingCurrentAssets - $openingCurrentLiab + $q4WcChange * 2d/3d
$startingFixed = $openingLongAssets + ($stub.Capex - $stub.Da) * 2d/3d
$startingEquity = $reserve + $startingWc + $startingFixed + $taxLeaseOtherAssets -
    $otherOpLiab - $principal - $sellerCurrent - $sellerLong
$q4FunctionCash = [decimal[]]::new(4)
for ($i=0; $i -lt 4; $i++) {
    $q4FunctionCash[$i] = $q3CostMix[$i] * ($stub.Cost - $stub.Da)/(Get-Total $q3CostMix) - $q4Sbc*$sbcMix[$i]
}
$directScale = $q4FunctionCash[0] / (Get-AuditDirect $q4Sales26)

function Get-OperatingProjection([string]$id) {
    $rows = [Collections.Generic.List[object]]::new()
    $sales = [decimal[]]::new(6)
    for ($p=1; $p -le 10; $p++) {
        $a = if ($p -le 4) { 0 } else { 1 }
        $right = if ($p -le 4) { ($p-1)/3d } else { ($p-4)/6d }
        $d = @{}
        foreach ($item in $data) {
            $k = [decimal[]]($item.$id.Split(','))
            $d[$item.Line] = ((1d-$right)*$k[$a] + $right*$k[$a+1]) / 100d
        }
        if ($id -eq 'W3' -and $p -eq 9) { $d.Sub = -0.04d; $d.Vol = -0.10d }
        $revFactors = [decimal[]]@((1d+$d.Sub), ((1d+$d.Vol)*(1d+$d.Price)),
            (1d+$d.OtherSales), (1d+$d.Analytics), (1d+$d.Climate), (1d+$d.Private))
        $fiscal27 = [decimal[]]::new(6)
        for ($j=0; $j -lt $sales.Count; $j++) {
            if ($p -eq 1) {
                $fiscal27[$j] = ($ytdSales26[$j] + $q4Sales26[$j]) * $revFactors[$j]
                $priorDecemberShare = (1d - $ytdSales25[$j]/$annualSales[$j])/3d
                $sales[$j] = $fiscal27[$j] * (1d-$priorDecemberShare) + $q4Sales26[$j]/3d
            } else {
                $sales[$j] *= $revFactors[$j]
            }
        }
        $revenue = Get-Total $sales
        $development = $revenue * $d.RD
        $selling = $revenue * $d.Selling
        $overhead = $revenue * $d.GA
        $sbc = $revenue * $d.SBC
        $direct = (Get-AuditDirect $sales)*$directScale*100d*$d.Direct
        $capex = $revenue * $d.Capex
        $da = $revenue * $d.DA
        $equipmentPlusData = $revenue * $d.OtherInvest
        $tax = $d.Taxes
        if ($p -eq 1) {
            $dec = $q4Total / 3d
            $months27 = $revenue - $dec
            $direct = $q4FunctionCash[0]/3d + (Get-AuditDirect $fiscal27) * $directScale*100d*$d.Direct *
                $months27/(Get-Total $fiscal27)
            $selling = $q4FunctionCash[1]/3d + $months27*$d.Selling
            $development = $q4FunctionCash[2]/3d + $months27*$d.RD
            $overhead = $q4FunctionCash[3]/3d + $months27*$d.GA
            $sbc = $q4Sbc/3d + $months27*$d.SBC
            $capex = $stub.Capex/3d + $months27*$d.Capex
            $da = $stub.Da/3d + $months27*$d.DA
            $equipmentPlusData = $months27*$d.OtherInvest
            $tax = ($dec*$q4Rate+$months27*$tax)/$revenue
        }
        $inc = $revenue - ($direct + $selling + $development + $overhead + $sbc + $da)
        $wc = $revenue*$d.NWC
        if ($p -ge 8) {
            $g = $terminalGrowth[$id]
            $economicR = if ($id -eq 'W3') { $r } else { $moatR }
            $steadyOther = $da-$capex - $wc*$g/(1d+$g) + $inc*(1d-$tax)*$g/$economicR
            $step = ($p-7)/3d
            $equipmentPlusData = (1d-$step)*$equipmentPlusData + $step*$steadyOther
        }
        $rows.Add([pscustomobject]@{
            Revenue=$revenue; EBIT=$inc; DA=$da; Capex=$capex; WC=$wc; Other=$equipmentPlusData
            Rate=$tax; SBC=$sbc; Direct=$direct; Sales=$selling; RD=$development; GA=$overhead
            Volume=($sales[0]+$sales[1]+$sales[2])
        })
    }
    return $rows
}

function Get-RevolverDraw([decimal]$debt) {
    return [math]::Max(0d, $debt-($principal-$revolverDrawn))
}

function Get-AuditFinancing([string]$id, [decimal]$balance, [int]$p, [bool]$timeReset) {
    $start = $date.AddYears($p-1)
    $end = $date.AddYears($p)
    $replacement = if ($p -eq 1) { $revolverCoupon } else { $refinancingCoupon[$id] }
    $cashInterest = $replacement * $balance
    $refinanced = 0d
    foreach ($note in $fixedNotes) {
        $maturity = [datetime]$note.Maturity
        $amount = [decimal]$note.Amount
        if ($maturity -gt $start) {
            $shareFixed = 1d
            if ($maturity -le $end) {
                $refinanced += $amount
                if ($timeReset) {
                    $shareFixed = [decimal]($maturity-$start).Days / [decimal]($end-$start).Days
                }
            }
            $cashInterest += ([decimal]$note.Coupon - $replacement) * $amount * $shareFixed
        }
    }
    return [pscustomobject]@{ Interest=$cashInterest; GrossRefinanced=$refinanced }
}

function Measure-CashFlow([string]$id, [object[]]$op, [hashtable]$control) {
    $rate = $r + $control.Delta
    $debt = $principal
    $equity = $startingEquity
    $seller = $sellerCurrent+$sellerLong
    $productive = $startingFixed
    $otherAssets = $taxLeaseOtherAssets
    $wc = $startingWc
    $workingAssetsShare = $workingAssetRatio
    $loanShare = $fundingRatio
    if ($control.Fees) {
        # Interest in the guidance-derived stub includes the noncash amortization.
        $throughNovemberFeeAddBack = $feeAmortization/4d*2d/3d
        $wc += $throughNovemberFeeAddBack
        $equity += $throughNovemberFeeAddBack
    }
    if ($control.Assets) {
        $wc -= $currentFinancingFeeAsset
        $otherAssets -= $noncurrentFinancingFeeAsset
        $equity -= $currentFinancingFeeAsset+$noncurrentFinancingFeeAsset
        $workingAssetsShare = ($openingCurrentAssets-$currentFinancingFeeAsset)/$ttm.Revenue
        $loanShare = $bookDebt/($septOpCapital-$currentFinancingFeeAsset-$noncurrentFinancingFeeAsset)
    }
    $pv = 0d
    $timeRows = [Collections.Generic.List[object]]::new()
    $balanceResidual = 0d
    for ($i=0; $i -lt 10; $i++) {
        $p = $i+1
        $row = $op[$i]
        $ebit = $row.EBIT
        $da = $row.DA
        $capex = $row.Capex
        $endWc = $row.WC
        if ($control.HoldRatios -and $p -gt 4) {
            $ratio = $row.Revenue/$op[3].Revenue
            $ebit = $op[3].EBIT*$ratio
            $da = $op[3].DA*$ratio
            $capex = $op[3].Capex*$ratio
            $endWc = $op[3].WC*$ratio
        }
        $finance = Get-AuditFinancing $id $debt $p $control.Timing
        $commitment = 0d
        if ($control.Commitment) {
            $commitment = [math]::Max(0d, $revolverCommitment-(Get-RevolverDraw $debt))*$commitmentRate
        }
        $cashFee = 0d
        if ($control.Fees) {
            $renewedCommitment = if ($p -eq 4 -or $p -eq 9) { $revolverCommitment } else { 0d }
            $cashFee = ($finance.GrossRefinanced + $renewedCommitment) * $cashFeeRate
        }
        $normalInterest = if ($control.Fees) { $finance.Interest+$commitment } else { $finance.Interest+$commitment+$feeAmortization }
        $credit = if ($p -le 5) { $annualTaxAttr[$id] } else { 0d }
        $tax = ($ebit-$finance.Interest-$commitment-$feeAmortization)*$row.Rate-$credit
        $earnings = $ebit-$normalInterest-$tax
        $investment = $capex+$row.Other-$da+$endWc-$wc
        $sellerPayment = if ($p -eq 1) { $sellerCurrent } elseif ($p -eq 2) { $sellerLong } else { 0d }
        $bankMovement = 0d
        if (!$control.NoNetBorrow) {
            $fundingCeiling = [math]::Min(($principal+$revolverCommitment-$revolverDrawn), ($covenant*($ebit+$da)))
            $bankMovement = [math]::Min(($loanShare*$investment), ($fundingCeiling-$debt))
        }
        $fundingCash = $bankMovement - $sellerPayment - $cashFee
        $owner = $earnings - $investment + $fundingCash
        $pv += Get-CheckPv $owner $rate $p
        $equity += $earnings-$credit-$owner-$cashFee
        $debt += $bankMovement
        $seller -= $sellerPayment
        $productive += $capex+$row.Other-$da
        $otherAssets -= $credit
        $wc = $endWc
        $grossCurrentAssets = $workingAssetsShare*$row.Revenue
        $assets = $reserve + $productive + $otherAssets + $grossCurrentAssets
        $claims = $grossCurrentAssets-$wc + $otherOpLiab + $debt+$seller+$equity
        $balanceResidual = [math]::Max($balanceResidual, [math]::Abs($assets-$claims))
        $timeRows.Add([pscustomobject]@{
            P=$p; Revenue=$row.Revenue; EBIT=$ebit; DA=$da; Margin=$ebit/$row.Revenue
            Interest=$normalInterest; Tax=$tax; NI=$earnings; Fees=$cashFee; Commitment=$commitment; Owner=$owner;
            Investment=$investment; Debt=$debt; Assets=$assets; Claims=$claims; WorkingCapital=$endWc;
            Capex=$capex; Other=$row.Other; Borrowing=$fundingCash
        })
    }
    if ($balanceResidual -gt 0.0000000001d) { throw "Balance sheet mismatch in $id $($control.Name)." }
    $last = $timeRows[9]
    $g = $terminalGrowth[$id]
    $afterTaxFactor = 1d-$op[9].Rate
    $roc = if ($id -eq 'W3') { $rate } else { $moatR }
    $p11Ebit = $last.EBIT*(1d+$g)
    $nopat = $p11Ebit*$afterTaxFactor
    $terminalInvestment = $nopat*$g/$roc
    $borrow11 = 0d
    if (!$control.NoNetBorrow) {
        $borrow11 = [math]::Min(($loanShare*$terminalInvestment), ($g*[math]::Min($debt, $covenant*($last.EBIT+$last.DA))))
    }
    $p11Coupon = $refinancingCoupon[$id]*$debt
    $p11CashFee = 0d
    if ($control.Fees) {
        $draw = Get-RevolverDraw $debt
        if ($control.Commitment) {
            $p11Coupon += [math]::Max(0d, $revolverCommitment-$draw)*$commitmentRate
        }
        $annualRefinance = ($debt-$draw)/$replacementNoteYears + $revolverCommitment/$commitmentRolloverYears
        $p11CashFee = $cashFeeRate*($annualRefinance+$borrow11)
        $p11Ni = ($p11Ebit-$p11Coupon)*$afterTaxFactor + $feeAmortization*$op[9].Rate
    } else {
        $p11Ni = ($p11Ebit-$p11Coupon-$feeAmortization)*$afterTaxFactor
    }
    $p11Owner = $p11Ni-$terminalInvestment+$borrow11-$p11CashFee
    $terminal = $p11Owner/($rate-$g)
    $terminalPv = Get-CheckPv $terminal $rate 10
    return [pscustomobject]@{
        Id=$id; Run=$control.Name; Price=($pv+$terminalPv+$excess)/$shareCount;
        PvExplicit=$pv; PvTerminal=$terminalPv; Terminal=$terminal; P11Owner=$p11Owner;
        P11Inv=$terminalInvestment; P11Nopat=$nopat; P11NI=$p11Ni; P11Fees=$p11CashFee;
        P11Borrow=$borrow11; MaxBalanceResidual=$balanceResidual; Rows=$timeRows;
        RawBorrowLeverage=$loanShare*$nopat*(1d+$g)/($roc*($p11Ebit+$last.DA*(1d+$g)))
    }
}

function Get-RecoveryValue([decimal]$rate, [bool]$retireSellers) {
    $indexRevenue = 0d
    for ($i=0; $i -lt 3; $i++) { $indexRevenue += $annualSales[$i]+$ytdSales26[$i]-$ytdSales25[$i] }
    $recoveryCash = (0.60d*$indexRevenue+0.75d*($ttm.Revenue-$indexRevenue))*0.26d*(1d-0.21d)
    $claims = if ($retireSellers) { $principal } else { $principal+$sellerCurrent+$sellerLong }
    return (Get-CheckPv ($recoveryCash/$rate-175d-$claims) $rate 4)/$shareCount
}

'Row|TTM'
foreach ($line in $history) { '{0}|{1:F3}' -f $line.Line,$ttm[$line.Line] }
'DA|{0:F3}' -f $ttmDa
'OrganicCapex|{0:F3}' -f $ttmCapex
'OperatingNWCInvestment|{0:F3}' -f $ttmNwc
'Weight={0:F4}; r={1:P4}; September IC={2:F3}; L={3:P6}; opening excess={4:F4}; Q4 revenue={5:F3}; Q4 NWC={6:F3}' -f
    (Get-Total $probability.Values),$r,$septOpCapital,$fundingRatio,$excess,$q4Total,$q4WcChange
'FY26 normalized tax under Q4 forecast={0:P4}; sourced Q3 revenue={1:F1}' -f
    ((135.4d+88d+$q4PreTax*$q4Rate)/(1234.4d+$q4PreTax)),(Get-Total $q3Sales26)
'FY2025 incremental EBIT margin={0:P4}; 9M26 incremental EBIT margin={1:P4}; cash issuance rate={2:P6}' -f
    ((1713.567d-1528.518d)/(3134.459d-2856.128d)),((1446.5d-1249.9d)/(2609.8d-2311.9d)),$cashFeeRate
'Corrected September IC={0:F3}; corrected L={1:P6}; Q4 annualized fee addback={2:F3}; launch-period commitment fee={3:F3}' -f
    ($septOpCapital-$currentFinancingFeeAsset-$noncurrentFinancingFeeAsset),
    ($bookDebt/($septOpCapital-$currentFinancingFeeAsset-$noncurrentFinancingFeeAsset)),
    ($feeAmortization/4d), (($revolverCommitment-$revolverDrawn)*$commitmentRate)
$historicCapital24 = 5445.439d-6385.436d+4510.816d+28.647d-(409.351d-253.497d)-$historicalFeeAssets[0]
$historicCapital25 = 5702.459d-8356.999d+6202.286d+14.6d-(515.332d-253.667d)-$historicalFeeAssets[1]
$fy25TaxAdjust = (291.951d-38.124d)/1494.256d
'Historical IC net of fee assets={0:F3}/{1:F3}; corrected historical MSCI ROIC={2:P4}; FactSet ROIC proxy={3:P4}' -f
    $historicCapital24,$historicCapital25,(1713.567d*(1d-$fy25TaxAdjust)/(($historicCapital24+$historicCapital25)/2d)),
    ($factSetOperatingIncome*(1d-$factSetTax/$factSetPretaxIncome)/(($factSetCapital25+$factSetCapital26)/2d))
'Q4 Revenue sequential={0:P3}, year-over-year={1:P3}; new q4 inferred WC change={2:F3}' -f
    ($q4Total/(Get-Total $q3Sales26)-1d),($q4Total/(3134.459d-2311.9d)-1d),($q4WcChange+$feeAmortization/4d)

$outcomeAudit = @{}
foreach ($id in $terminalGrowth.Keys | Sort-Object) {
    $op = @(Get-OperatingProjection $id)
    $byRun = @{}
    foreach ($control in $runControls) {
        $byRun[$control.Name] = Measure-CashFlow $id $op $control
    }
    $outcomeAudit[$id] = $byRun
    if ([math]::Abs($byRun.Reproduced.Price - $reportedValue[$id]) -gt 0.005d) {
        throw "Independent rebuild failed to reproduce $id."
    }
    $p1 = $byRun.Reproduced.Rows[0]; $p4 = $byRun.Reproduced.Rows[3]; $p10 = $byRun.Reproduced.Rows[9]
    '{0} P1 revenue={1:F4}; NI={2:F4}; CFO to owner={3:F4}; P4 margin={4:P4}; P10 margin={5:P4}; incremental EBIT early={6:P4}; late={7:P4}' -f
        $id,$p1.Revenue,$p1.NI,$p1.Owner,$p4.Margin,$p10.Margin,
        (($p4.EBIT-$p1.EBIT)/($p4.Revenue-$p1.Revenue)),(($p10.EBIT-$p4.EBIT)/($p10.Revenue-$p4.Revenue))
    'Run|Price|Explicit PV|Terminal PV|P11 investment|P11 NOPAT|P11 equity cash|P11 fees|Balance residual'
    foreach ($control in $runControls) {
        $v = $byRun[$control.Name]
        '{0}|{1:F6}|{2:F4}|{3:F4}|{4:F4}|{5:F4}|{6:F4}|{7:F4}|{8:E3}' -f
            $v.Run,$v.Price,$v.PvExplicit,$v.PvTerminal,$v.P11Inv,$v.P11Nopat,$v.P11Owner,$v.P11Fees,$v.MaxBalanceResidual
    }
    'Uncapped terminal eventual gross leverage {0:F4}x; corrected P11 net borrow {1:F4}' -f
        $byRun.Corrected.RawBorrowLeverage,$byRun.Corrected.P11Borrow
    'Corrected period|Revenue|EBIT|Interest|Financing fees|Commitment fees|Tax|NI|Owner cash flow|Assets|Liabilities and equity'
    foreach ($v in $byRun.Corrected.Rows) {
        '{0}|{1:F4}|{2:F4}|{3:F4}|{4:F4}|{5:F4}|{6:F4}|{7:F4}|{8:F4}|{9:F4}|{10:F4}' -f
            $v.P,$v.Revenue,$v.EBIT,$v.Interest,$v.Fees,$v.Commitment,$v.Tax,$v.NI,$v.Owner,$v.Assets,$v.Claims
    }
}

$originalRecovery = Get-RecoveryValue $r $false
$amendedRecovery = Get-RecoveryValue $r $true
'W5 unfloored original={0:F4}; corrected={1:F4}; at minus/plus 100bp={2:F4}/{3:F4}' -f
    $originalRecovery,$amendedRecovery,(Get-RecoveryValue ($r-0.01d) $true),(Get-RecoveryValue ($r+0.01d) $true)
$expected = @{}
foreach ($control in $runControls) {
    $expected[$control.Name] = 0d
    foreach ($id in $outcomeAudit.Keys) {
        $expected[$control.Name] += $probability[$id] * [math]::Max(0d,$outcomeAudit[$id][$control.Name].Price)
    }
    '{0} weighted: {1:F6}' -f $control.Name,$expected[$control.Name]
}
'R1 weighted effect={0:F6}; R2 weighted effect={1:F6}; R3 weighted effect={2:F6}; R4 weighted effect={3:F6}' -f
    ($expected.R1-$expected.Reproduced),($expected.R2-$expected.R1),
    ($expected.R3-$expected.R2),($expected.Corrected-$expected.R3)
