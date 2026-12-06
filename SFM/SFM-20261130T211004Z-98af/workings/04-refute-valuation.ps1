$ErrorActionPreference = 'Stop'

# Cash amounts in USD millions. Filing inputs are transcribed independently.
$date = [datetime]'2026-11-30'
$treasury = [decimal]0.0493
$premium = [decimal]0.0441
$tax = [decimal]0.25
$reserveRate = [decimal]0.01
$sbc = [decimal]0.0033
$belowGrossDA = [decimal]0.95
$historicalStores = @(407,33,37,42) # Older fleet and FY2024-26 net cohorts.
$weights = [decimal[]]@(0.35,0.75,0.81,0.85,0.88,0.91,0.93,0.94,0.95)
$probability = [ordered]@{ A = [decimal]0.30; B = [decimal]0.45; C = [decimal]0.20; D = [decimal]0.05 }
$cases = @{
    A = @{ G = [decimal]0.030; Return = [decimal]0.140; Coupon = [decimal]0.0525 }
    B = @{ G = [decimal]0.025; Return = [decimal]0.115; Coupon = [decimal]0.0525 }
    C = @{ G = [decimal]0.020; Return = $null; Coupon = [decimal]0.0625 }
}
$fy25 = @{
    Sales = [decimal]8806.159; EBIT = [decimal]686.158; Gross = [decimal]3416.389
    NI = [decimal]523.670; DA = [decimal]157.722; Capex = [decimal]248.267
    SBC = [decimal]31.103; CFO = [decimal]715.998; Acquisitions = [decimal]0
    FinancedProperty = [decimal]69.839; LeaseAdditions = [decimal]332.427
    WC = [decimal[]]@(27.216,-83.766,36.672,11.198,25.246,-1.975)
}
$nine25 = @{
    Sales = [decimal]6657.468; EBIT = [decimal]563.086; Gross = [decimal]2600.014
    NI = [decimal]433.845; DA = [decimal]116.003; Capex = [decimal]176.081
    SBC = [decimal]22.045; CFO = [decimal]577.471; Acquisitions = [decimal]0
    FinancedProperty = [decimal]40.978; LeaseAdditions = [decimal]237.068
    WC = [decimal[]]@(24.688,-56.608,5.310,23.231,23.496,-8.397)
}
$nine26 = @{
    Sales = [decimal]6959.703; EBIT = [decimal]542.266; Gross = [decimal]2698.718
    NI = [decimal]406.340; DA = [decimal]137.671; Capex = [decimal]284.210
    SBC = [decimal]19.465; CFO = [decimal]555.127; Acquisitions = [decimal]0
    FinancedProperty = [decimal]48.209; LeaseAdditions = [decimal]332.012
    WC = [decimal[]]@(8.495,-13.339,25.836,4.819,-34.660,-30.516)
}
$q3Sales = [decimal]2304.720
$q3EBIT = [decimal]152.785
$quarter = @{
    Cash = [decimal]228.664; RestrictedCash = [decimal]2.595; PPE = [decimal]1246.011
    CurrentTradeAssets = [decimal[]]@(31.539,440.434,35.229)
    CurrentTradeClaims = [decimal[]]@(224.740,272.845,65.501)
    CapitalAccrual = [decimal]32.265
    OtherAssets = [decimal[]]@(381.750,208.215,23.781)
    OtherClaims = [decimal[]]@(44.656,86.430)
    OpLeaseAsset = [decimal]1863.438; OpLeaseDebt = [decimal[]]@(192.553,1909.922)
    FinanceDebt = [decimal[]]@(3.509,129.577); Equity = [decimal]1529.328
    BasicLatest = [decimal]92.232635; BasicAverage = [decimal]93.128; DilutedAverage = [decimal]93.666
    PostQuarterRepurchases = [decimal]30.000
}
$guidance = @{
    SalesGrowth = [decimal]0.043; EBIT = [decimal]605
    ExtraSales = [decimal]190; ExtraEBIT = [decimal]20; Q4GrossLoss = [decimal]0.009
    ExtraGrossRate = [decimal]0.38; Q4DA = [decimal]49; Q4Capex = [decimal]45
    Q4ClosureRate = [decimal]0.001
}
$originalFund = [decimal]5
$deposited = [decimal]1.34043120
$buybackExciseRate = [decimal]0.01
$modeledValue = @{ A = [decimal]107.170098; B = [decimal]70.688001; C = [decimal]40.434893; D = [decimal]0 }
# Natural Grocers FY2026 results, consolidated income statements and balance sheets.
$natural = @{
    EBIT = [decimal]62.929; Sales25 = [decimal]1330.836; Sales26 = [decimal]1355.228
    Equity25 = [decimal]212.395; Equity26 = [decimal]248.155
    Cash25 = [decimal]17.116; Cash26 = [decimal]32.076
    Finance25 = [decimal[]]@(4.061,45.660)
    Finance26 = [decimal[]]@(4.310,40.421,0.058,1.394)
}
$distress = @{
    Year = 4; ReceivablesRate = [decimal]0.80; InventoryRate = [decimal]0.55
    PPERate = [decimal]0.30; OtherProceeds = [decimal]40
    Revolver = [decimal]200; LeaseClaims = [decimal]90; SaleCosts = [decimal]45
}

function Sum-Decimal([decimal[]]$Values) {
    $total = [decimal]0
    foreach ($value in $Values) { $total += $value }
    return $total
}

function Discount([decimal]$Rate, [int]$Year) {
    $denominator = [decimal]1
    for ($i = 0; $i -lt $Year; $i++) { $denominator *= [decimal]1 + $Rate }
    return [decimal]1 / $denominator
}

if ([decimal]121 * (Discount ([decimal]0.10) 2) -ne [decimal]100) {
    if ([math]::Abs([decimal]121 * (Discount ([decimal]0.10) 2) - [decimal]100) -gt [decimal]0.0000001) {
        throw 'Known decimal calculation failed.'
    }
}

$rate = $treasury + $premium
$shares = $quarter.BasicLatest + $quarter.DilutedAverage - $quarter.BasicAverage
$debt0 = Sum-Decimal $quarter.FinanceDebt
$leaseNet = $quarter.OpLeaseAsset - (Sum-Decimal $quarter.OpLeaseDebt)
$netOther = (Sum-Decimal $quarter.OtherAssets) - (Sum-Decimal $quarter.OtherClaims) + $quarter.RestrictedCash - $quarter.CapitalAccrual
$wcSeptember = (Sum-Decimal $quarter.CurrentTradeAssets) - (Sum-Decimal $quarter.CurrentTradeClaims) - $quarter.RestrictedCash + $quarter.CapitalAccrual
$normal26 = $fy25.Sales * ([decimal]1 + $guidance.SalesGrowth)
$cash0 = $normal26 * $reserveRate
$icSeptember = $cash0 + $wcSeptember + $quarter.PPE + $leaseNet + $netOther
$L = $debt0 / $icSeptember
if ($icSeptember + $quarter.Cash - $cash0 - $debt0 -ne $quarter.Equity) {
    throw 'Opening capital does not tie to the filed balance sheet.'
}

$q4Sales = $normal26 - $nine26.Sales
$q4EBIT = $guidance.EBIT - $nine26.EBIT
$q4SalesWeight = $q4Sales / $normal26
$q4GrossRatio = ($fy25.Gross - $nine25.Gross) / ($fy25.Sales - $nine25.Sales) - $guidance.Q4GrossLoss
$q4Begin = [datetime]'2026-09-28'
$regularEndExclusive = $q4Begin.AddDays(91)
$cashCut = $date.AddDays(1)
$elapsedQ4 = [decimal]($cashCut - $q4Begin).Days
$remainingQ4 = [decimal]($regularEndExclusive - $cashCut).Days
$netQ4PriorWC = (Sum-Decimal $nine25.WC) - (Sum-Decimal $fy25.WC)
$naturalIC25 = $natural.Equity25 + (Sum-Decimal $natural.Finance25) - $natural.Cash25 + $reserveRate * $natural.Sales25
$naturalIC26 = $natural.Equity26 + (Sum-Decimal $natural.Finance26) - $natural.Cash26 + $reserveRate * $natural.Sales26
$naturalROIC = $natural.EBIT * ([decimal]1 - $tax) / (($naturalIC25 + $naturalIC26) / [decimal]2)
$beforeWC = $netQ4PriorWC * $elapsedQ4 / [decimal]91
$beforeDA = $guidance.Q4DA * $elapsedQ4 / [decimal]91
$beforeCapex = $guidance.Q4Capex * $elapsedQ4 / [decimal]98
$beforeIncome = ($q4EBIT * $elapsedQ4 / [decimal]91 - $debt0 * $cases.A.Coupon * $elapsedQ4 / [decimal]365) * ([decimal]1 - $tax)
$unrestricted = $quarter.Cash - $quarter.PostQuarterRepurchases + $beforeIncome + $beforeDA +
    $q4Sales * $elapsedQ4 / [decimal]91 * $sbc - $beforeCapex - $beforeWC
$ppe0 = $quarter.PPE + $beforeCapex - $beforeDA
$wc0 = $wcSeptember + $beforeWC
$ic0 = $ppe0 + $wc0 + $cash0 + $leaseNet + $netOther
$excessBefore = $unrestricted - $cash0 - $originalFund
$excise = $quarter.PostQuarterRepurchases * $buybackExciseRate
$decSales = $q4Sales * $remainingQ4 / [decimal]91 + $guidance.ExtraSales
$decEBIT = $q4EBIT * $remainingQ4 / [decimal]91 + $guidance.ExtraEBIT
$decDA = $guidance.Q4DA * ($remainingQ4 + [decimal]7) / [decimal]91
$decCapex = $guidance.Q4Capex * ($remainingQ4 + [decimal]7) / [decimal]98
$decGross = ($decSales - $guidance.ExtraSales) * $q4GrossRatio + $guidance.ExtraSales * $guidance.ExtraGrossRate
$decOther = $decSales * $guidance.Q4ClosureRate
$decSGA = $decGross - $decEBIT - $sbc * $decSales - $decDA * $belowGrossDA - $decOther

# Read forecast judgments from the published driver grid, never the model script or its schedules.
$report = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\03-model.md') -Encoding UTF8
$labels = [ordered]@{
    Open = 'Annual net openings'; Visits = 'Comparable transactions'; Basket = 'Comparable basket'
    Gross = 'Gross margin'; SGA = 'SG&A excluding SBC'; DA = 'D&A'
    Closure = 'Closure and other operating costs'; Capex = 'Cash capex'; WC = 'Closing core WC'
}
$ids = @('A','B','C')
foreach ($driver in $labels.Keys) {
    $line = @($report | Where-Object {
        $_.StartsWith("| $($labels[$driver]) |") -and $_.Split('|')[2].Split(',').Count -eq 10
    })
    if ($line.Count -ne 1) { throw "Cannot uniquely read driver $driver." }
    $cells = $line[0].Split('|')
    for ($i = 0; $i -lt $ids.Count; $i++) {
        $raw = $cells[$i + 2].Replace([char]0x2212, [char]'-').Split(',')
        if ($raw.Count -ne 10) { throw "Driver $driver has the wrong period count." }
        $cases[$ids[$i]][$driver] = [decimal[]]@($raw | ForEach-Object {
            [decimal]::Parse($_.Trim(), [Globalization.CultureInfo]::InvariantCulture)
        })
    }
}

function Fleet-Equivalent([decimal[]]$Cohorts, [decimal]$OpeningExposure) {
    $equivalent = $Cohorts[0]
    for ($i = 1; $i -lt $Cohorts.Count; $i++) {
        $age = $Cohorts.Count - $i - 1
        $factor = $weights[[math]::Min($age, $weights.Count - 1)]
        if ($age -eq 0) { $factor *= $OpeningExposure }
        $equivalent += $factor * $Cohorts[$i]
    }
    return $equivalent
}

function Fiscal-Close([int]$Year) {
    $dec31 = [datetime]::new($Year,12,31)
    $weekday = [int]$dec31.DayOfWeek
    if ($weekday -le 3) { return $dec31.AddDays(-$weekday) }
    return $dec31.AddDays(7 - $weekday)
}

function Build-Plans([hashtable]$Inputs, [bool]$Freeze) {
    $plans = @()
    $cohorts = [decimal[]]$historicalStores
    $previousCapacity = Fleet-Equivalent $cohorts ([decimal]1)
    $annualSales = $normal26
    for ($i = 0; $i -lt 10; $i++) {
        $year = 2027 + $i
        $costIndex = $i
        if ($Freeze -and $i -ge 5) { $costIndex = 4 }
        $cohorts += $Inputs.Open[$i]
        $capacity = Fleet-Equivalent $cohorts ([decimal]1)
        $compFactor = (([decimal]100 + $Inputs.Visits[$i]) * ([decimal]100 + $Inputs.Basket[$i])) / [decimal]10000
        $annualSales = ($annualSales / $previousCapacity) * $compFactor * $capacity
        $fiscalStart = (Fiscal-Close ($year - 1)).AddDays(1)
        $fiscalEndExclusive = (Fiscal-Close $year).AddDays(1)
        $prefixDays = [decimal]([datetime]::new($year,12,1) - $fiscalStart).Days
        $exposure = $prefixDays / [decimal]364
        $season = [decimal]1 - $q4SalesWeight * ([decimal]364 - $prefixDays) / [decimal]91
        $oldPartial = Fleet-Equivalent ([decimal[]]$historicalStores) $exposure
        $oldFull = Fleet-Equivalent ([decimal[]]$historicalStores) ([decimal]1)
        $currentPartial = Fleet-Equivalent $cohorts $exposure
        $prefix = $annualSales * $season * ($currentPartial / $capacity) / ($oldPartial / $oldFull)
        $extraDays = ($fiscalEndExclusive - $fiscalStart).Days - 364
        $extraSales = $annualSales * $q4SalesWeight * [decimal]$extraDays / [decimal]91
        $plans += [pscustomobject]@{
            Annual = $annualSales; Prefix = $prefix; Residual = $annualSales + $extraSales - $prefix
            FiscalStart = $fiscalStart; FiscalEndExclusive = $fiscalEndExclusive; ExtraDays = $extraDays
            Gross = $Inputs.Gross[$costIndex] / [decimal]100
            SGA = $Inputs.SGA[$costIndex] / [decimal]100
            DA = $Inputs.DA[$costIndex] / [decimal]100
            Closure = $Inputs.Closure[$costIndex] / [decimal]100
            Capex = $Inputs.Capex[$costIndex] / [decimal]100
            WC = $Inputs.WC[$costIndex] / [decimal]100
        }
        $previousCapacity = $capacity
    }
    return $plans
}

function Evaluate([string]$ID, [decimal]$DiscountRate, [decimal]$Funding, [decimal]$Excess,
                  [bool]$Aligned = $false, [bool]$Freeze = $false, [bool]$DiagnosticCapex = $false) {
    $inputs = $cases[$ID]
    $plans = Build-Plans $inputs $Freeze
    $g = $inputs.G
    $R = $inputs.Return
    if ($null -eq $R) { $R = $DiscountRate }
    $baseR = $inputs.Return
    if ($null -eq $baseR) { $baseR = $rate }
    $ppe = $ppe0
    $working = $wc0 + $cash0
    $debt = $debt0
    $equity = $ic0 - $debt0
    $rows = @()
    $present = [decimal]0
    $maxBalanceGap = [decimal]0
    for ($i = 0; $i -lt $plans.Count; $i++) {
        $plan = $plans[$i]
        $p = $i + 1
        $sales = $plan.Annual
        $gross = $sales * $plan.Gross
        $sga = $sales * $plan.SGA
        $da = $sales * $plan.DA
        $closure = $sales * $plan.Closure
        $capex = $sales * $plan.Capex
        if ($p -eq 1) {
            $sales = $decSales + $plan.Prefix
            $gross = $decGross + $plan.Prefix * $plan.Gross
            $sga = $decSGA + $plan.Prefix * $plan.SGA
            $da = $decDA + $plan.Prefix * $plan.DA
            $closure = $decOther + $plan.Prefix * $plan.Closure
            $capex = $decCapex + $plan.Prefix * $plan.Capex
        } elseif ($Aligned) {
            $prior = $plans[$i - 1]
            $sales = $prior.Residual + $plan.Prefix
            $gross = $prior.Residual * $prior.Gross + $plan.Prefix * $plan.Gross
            $sga = $prior.Residual * $prior.SGA + $plan.Prefix * $plan.SGA
            $da = $prior.Residual * $prior.DA + $plan.Prefix * $plan.DA
            $closure = $prior.Residual * $prior.Closure + $plan.Prefix * $plan.Closure
            $capex = $prior.Residual * $prior.Capex + $plan.Prefix * $plan.Capex
            $start = $date.AddYears($p - 1).AddDays(1)
            $endExclusive = $date.AddYears($p).AddDays(1)
            $matchedDays = ($prior.FiscalEndExclusive - $start).Days + ($endExclusive - $plan.FiscalStart).Days
            if ($prior.FiscalEndExclusive -ne $plan.FiscalStart -or $matchedDays -ne ($endExclusive - $start).Days) {
                throw "Unreconciled calendar coverage in period $p."
            }
        }

        $ebit = $gross - $sga - $da * $belowGrossDA - $sales * $sbc - $closure
        $wcRatio = $plan.WC + $reserveRate
        if ($p -eq 10 -and !$Freeze) {
            $steadyReinvestmentAtPeriod10Sales = ($g / $baseR) * $ebit * ([decimal]1 - $tax)
            $steadyWCAtPeriod10Sales = $sales * $wcRatio * $g / ([decimal]1 + $g)
            $capex = $da + $steadyReinvestmentAtPeriod10Sales - $steadyWCAtPeriod10Sales
        }
        $wcDriver = $plan.Annual
        if ($Aligned -and $p -gt 1) { $wcDriver = $sales }
        $newWorking = $wcDriver * $wcRatio
        $wcUse = $newWorking - $working
        $netInvestment = $capex - $da + $wcUse
        $borrowing = $Funding * $netInvestment
        if ($borrowing -lt -$debt) { $borrowing = -$debt }
        $interest = $debt * $inputs.Coupon
        $ni = ($ebit - $interest) * ([decimal]1 - $tax)
        $owner = $ni + $da - $capex - $wcUse + $borrowing
        $pv = $owner * (Discount $DiscountRate $p)
        $present += $pv
        $ppe += $capex - $da
        $working = $newWorking
        $debt += $borrowing
        $equity += $ni - $owner
        $capital = $ppe + $working + $leaseNet + $netOther
        $maxBalanceGap = [math]::Max($maxBalanceGap, [math]::Abs($capital - $debt - $equity))
        $rows += [pscustomobject]@{
            Sales = $sales; EBIT = $ebit; NI = $ni; DA = $da; Capex = $capex; WC = $wcUse
            Investment = $netInvestment; Borrowing = $borrowing; Owner = $owner; PV = $pv
            PPE = $ppe; Working = $working; IC = $capital; Debt = $debt; Equity = $equity
        }
    }
    if ($maxBalanceGap -gt [decimal]0.000001) { throw "Balance identity failed for $ID." }

    $p10 = $rows[-1]
    $nopat11 = $p10.EBIT * ([decimal]1 + $g) * ([decimal]1 - $tax)
    $investment11 = $nopat11 * $g / $R
    $wc11 = $p10.Sales * $g * ($plans[-1].WC + $reserveRate)
    $da11 = $p10.DA * ([decimal]1 + $g)
    if ($DiagnosticCapex) {
        $investment11 = ($p10.Capex - $p10.DA) * ([decimal]1 + $g) + $wc11
    }
    $capex11 = $da11 + $investment11 - $wc11
    if (!$Freeze -and $DiscountRate -eq $rate -and
        [math]::Abs($p10.Capex * ([decimal]1 + $g) - $capex11) -gt [decimal]0.000001) {
        throw "Terminal cash capex fails the continuity check for $ID."
    }
    $ni11 = $nopat11 - $p10.Debt * $inputs.Coupon * ([decimal]1 - $tax)
    $owner11 = $ni11 - $investment11 * ([decimal]1 - $Funding)
    $terminal = $owner11 / ($DiscountRate - $g)
    $pvTerminal = (Discount $DiscountRate 10) * $terminal
    $raw = ($present + $pvTerminal + $Excess) / $shares
    $steadyOpeningDebt = $Funding * $investment11 / $g
    $debtTimingGap = ($p10.Debt - $steadyOpeningDebt) * $inputs.Coupon * ([decimal]1 - $tax) *
        ([decimal]1 / ($DiscountRate - $g) - [decimal]1 / $DiscountRate)
    return [pscustomobject]@{
        Rows = $rows; Plans = $plans; Rate = $DiscountRate; Return = $R
        PV = $present; TerminalPV = $pvTerminal; Raw = $raw; Value = [math]::Max([decimal]0,$raw)
        Terminal = $terminal; NOPAT11 = $nopat11; Investment11 = $investment11
        Borrow11 = $Funding * $investment11; Owner11 = $owner11; Capex11 = $capex11
        TerminalGrowth = $p10.Sales / $rows[-2].Sales - [decimal]1
        BalanceError = $maxBalanceGap
        DebtDiagnostic = $debtTimingGap * (Discount $DiscountRate 10) / $shares
    }
}

if ((Sum-Decimal ([decimal[]]@($probability.Values))) -ne [decimal]1) { throw 'Odds fail to sum to one.' }
'Historical line | FY25 | 39W26 | 39W25 | TTM'
foreach ($name in @('Sales','EBIT','Gross','NI','DA','Capex','SBC','CFO','Acquisitions','FinancedProperty','LeaseAdditions')) {
    '{0} | {1:F3} | {2:F3} | {3:F3} | {4:F3}' -f $name,$fy25[$name],$nine26[$name],$nine25[$name],($fy25[$name]+$nine26[$name]-$nine25[$name])
}
'TTM core working-capital investment {0:F3}, incl. separately stated accrued tax {1:F3}' -f ((Sum-Decimal $nine25.WC)-(Sum-Decimal $nine26.WC)-(Sum-Decimal $fy25.WC)),((Sum-Decimal $nine25.WC)-(Sum-Decimal $nine26.WC)-(Sum-Decimal $fy25.WC)+[decimal]11.522)
'r {0:P4}; shares {1:F6}; L {2:P6}; 10-year factor {3:F9}' -f $rate,$shares,$L,(Discount $rate 10)
'Opening: Sep capital {0:F6}; valuation capital {1:F6}; unrestricted cash {2:F6}; WC {3:F6}; PP&E {4:F6}; minimum cash {5:F6}; prior excess {6:F6}; receipt and excise corrected excess {7:F6}' -f $icSeptember,$ic0,$unrestricted,$wc0,$ppe0,$cash0,$excessBefore,($excessBefore+$deposited-$excise)
'Guidance: regular Q4 sales {0:F6}; regular Q4 EBIT {1:F6}; regular Q4 EBIT margin {2:P4}; Q3 EBIT margin {3:P4}; FY2026 stub sales {4:F6}; stub EBIT {5:F6}; ordinary days {6}; extra days 7' -f $q4Sales,$q4EBIT,($q4EBIT/$q4Sales),($q3EBIT/$q3Sales),$decSales,$decEBIT,$remainingQ4
'Natural Grocers comparable rent-inclusive normalized after-tax return: {0:P4}; FY25 capital {1:F6}; FY26 capital {2:F6}' -f $naturalROIC,$naturalIC25,$naturalIC26
'Expected ordinary 2028 close {0:yyyy-MM-dd}; period 2 closes {1:yyyy-MM-dd}; 53-week close {2:yyyy-MM-dd}' -f (Fiscal-Close 2028),$date.AddYears(2),(Fiscal-Close 2032)

$totals = [ordered]@{ Original = [decimal]0; Receipt = [decimal]0; Excise = [decimal]0; Calendar = [decimal]0 }
foreach ($id in $ids) {
    $base = Evaluate $id $rate $L $excessBefore
    if ([math]::Abs($base.Value - $modeledValue[$id]) -gt [decimal]0.000001) {
        throw "Independent replication is outside display precision for $id."
    }
    $receipt = Evaluate $id $rate $L ($excessBefore + $deposited)
    $originalLow = Evaluate $id ($rate - [decimal]0.01) $L $excessBefore
    $originalHigh = Evaluate $id ($rate + [decimal]0.01) $L $excessBefore
    $originalZeroBorrow = Evaluate $id $rate ([decimal]0) $excessBefore
    $originalFreeze = Evaluate $id $rate $L $excessBefore $false $true
    $originalFreezeDiagnostic = Evaluate $id $rate $L $excessBefore $false $true $true
    $cashCorrected = $excessBefore + $deposited - $excise
    $exciseCase = Evaluate $id $rate $L $cashCorrected
    $final = Evaluate $id $rate $L $cashCorrected $true
    $low = Evaluate $id ($rate - [decimal]0.01) $L $cashCorrected $true
    $high = Evaluate $id ($rate + [decimal]0.01) $L $cashCorrected $true
    $noBorrow = Evaluate $id $rate ([decimal]0) $cashCorrected $true
    $freeze = Evaluate $id $rate $L $cashCorrected $true $true
    $freezeDiagnostic = Evaluate $id $rate $L $cashCorrected $true $true $true
    $totals.Original += $probability[$id] * $base.Value
    $totals.Receipt += $probability[$id] * $receipt.Value
    $totals.Excise += $probability[$id] * $exciseCase.Value
    $totals.Calendar += $probability[$id] * $final.Value
    ''
    '{0} changes: original {1:F9}; receipt {2:F9}; excise {3:F9}; calendar {4:F9}' -f $id,$base.Value,$receipt.Value,$exciseCase.Value,$final.Value
    'Calendar P2 bridge: prior residual {0:F6}; current prefix {1:F6}; old P2 {2:F6}; old P10 sales {3:F6}; new P10 sales {4:F6}' -f $final.Plans[0].Residual,$final.Plans[1].Prefix,$base.Rows[1].Sales,$base.Rows[-1].Sales,$final.Rows[-1].Sales
    'Original PV10 {0:F6}; TV {1:F6}; PVTV {2:F6}; NOPAT11 {3:F6}; investment11 {4:F6}; owner11 {5:F6}' -f $base.PV,$base.Terminal,$base.TerminalPV,$base.NOPAT11,$base.Investment11,$base.Owner11
    'Original sensitivities low {0:F6}; high {1:F6}; no borrow {2:F6}; freeze {3:F6}; strict capex freeze diagnostic {4:F6}' -f $originalLow.Value,$originalHigh.Value,$originalZeroBorrow.Value,$originalFreeze.Value,$originalFreezeDiagnostic.Value
    'Corrected PV10 {0:F6}; TV {1:F6}; PVTV {2:F6}; NOPAT11 {3:F6}; investment11 {4:F6}; borrow11 {5:F6}; owner11 {6:F6}' -f $final.PV,$final.Terminal,$final.TerminalPV,$final.NOPAT11,$final.Investment11,$final.Borrow11,$final.Owner11
    'Growth P10 {0:P4}; EBIT margin P10 {1:P4}; peak balance gap {2:G}; capex P10 {3:P4}; perpetuity debt recurrence diagnostic change/share {4:F6}' -f $final.TerminalGrowth,($final.Rows[-1].EBIT/$final.Rows[-1].Sales),$final.BalanceError,($final.Rows[-1].Capex/$final.Rows[-1].Sales),$final.DebtDiagnostic
    'Period | Sales | EBIT | Net income | D&A | Capex | WC use | Net borrowing | Owner CF | IC | Debt | Equity'
    for ($i = 0; $i -lt 10; $i++) {
        $row = $final.Rows[$i]
        '{0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2}' -f ($i+1),$row.Sales,$row.EBIT,$row.NI,$row.DA,$row.Capex,$row.WC,$row.Borrowing,$row.Owner,$row.IC,$row.Debt,$row.Equity
    }
    'Sensitivity low rate {0:F6}; high rate {1:F6}; no borrowing {2:F6}; frozen {3:F6}; strict capex freeze diagnostic {4:F6}' -f $low.Value,$high.Value,$noBorrow.Value,$freeze.Value,$freezeDiagnostic.Value
    'P1: FY27 portion sales {0:F6}; overall sales {1:F6}; EBIT {2:F6}; capex {3:F6}; owner {4:F6}; P10 incremental EBIT/revenue {5:P4}' -f $final.Plans[0].Prefix,$final.Rows[0].Sales,$final.Rows[0].EBIT,$final.Rows[0].Capex,$final.Rows[0].Owner,(($final.Rows[-1].EBIT-$final.Rows[-2].EBIT)/($final.Rows[-1].Sales-$final.Rows[-2].Sales))
}

$proceeds = $quarter.CurrentTradeAssets[0] * $distress.ReceivablesRate + $quarter.CurrentTradeAssets[1] *
    $distress.InventoryRate + $quarter.PPE * $distress.PPERate + $distress.OtherProceeds
$claims = (Sum-Decimal $quarter.CurrentTradeClaims) + $debt0 + $distress.Revolver + $distress.LeaseClaims + $distress.SaleCosts
$dRaw = ($proceeds - $claims) * (Discount $rate $distress.Year) / $shares
if ([math]::Max([decimal]0,$dRaw) -ne $modeledValue.D) { throw 'Distress value failed.' }
'D: proceeds {0:F6}; claims {1:F6}; P4 shortfall {2:F6}; unfloored/share {3:F6}; floored 0' -f $proceeds,$claims,($proceeds-$claims),$dRaw
'Weighted original {0:F9}; receipt {1:F9}; excise {2:F9}; calendar {3:F9}' -f $totals.Original,$totals.Receipt,$totals.Excise,$totals.Calendar
'Weighted signed effects: receipt {0:F9}; excise {1:F9}; calendar {2:F9}' -f ($totals.Receipt-$totals.Original),($totals.Excise-$totals.Receipt),($totals.Calendar-$totals.Excise)
