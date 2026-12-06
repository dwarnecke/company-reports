# USD millions except per-share values. Vendor inputs are used only in diagnostics.
$ErrorActionPreference = 'Stop'
$swsForecast = @{
    Revenue = [decimal[]](6030,5853,6249)
    NetIncome = [decimal[]](1080,1110,1883)
    PublishedEPS = [decimal[]](8.34,7.83,11.49)
}
[decimal]$filedNineMonthRevenue = 4725.141
[decimal]$filedNineMonthCommon = 970.747
[decimal]$swsRate = 0.0778
[decimal]$swsTerminalGrowth = 0.0391
[decimal]$swsFairValue = 259.36
[decimal]$swsEquity = 30600
[decimal]$filedBasicShares = 118.009849
[decimal]$morningstarRate = 0.10
[decimal]$morningstarTerminalMultiple = 11.5
[decimal]$morningstarFairValue = 190
[decimal]$refuteWeightedValue = 95.76602563681258953370060980

. (Join-Path $PSScriptRoot '04-refute-dcf.ps1') | Out-Null

$latestCases = @{}
foreach ($id in $paths.Keys) {
    $latestCases[$id] = Value-Case $id $discount 4 $false $false
}

function Compare-Period([string]$metric,[decimal]$reportedNineMonth,[int]$period) {
    $years = $swsForecast[$metric]
    if ($period -eq 1) {
        $quarterFour = $years[0] - $reportedNineMonth
        return $quarterFour / 3 + $years[1] * [decimal]11/12
    }
    $years[1] / 12 + $years[2] * [decimal]11/12
}

Check (Compare-Period Revenue $filedNineMonthRevenue 1) ([decimal]5800.203) 'Known December and FY27 blend'
Check (Compare-Period NetIncome $filedNineMonthCommon 2) ([decimal]1818.5833333333333333333333333) 'Known FY27 and FY28 blend'

'CONSENSUS AND MODEL (NET INCOME AND SALES, USD MILLIONS)'
$comparison = foreach ($p in 1..2) {
    $incumbent = $latestCases.A.Rows[$p-1]
    $outsiderSales = Compare-Period Revenue $filedNineMonthRevenue $p
    $outsiderNet = Compare-Period NetIncome $filedNineMonthCommon $p
    [decimal]$weightedSales = 0
    [decimal]$weightedNet = 0
    foreach ($id in $paths.Keys) {
        $modeled = $latestCases[$id].Rows[$p-1]
        $weightedSales += $modeled.Revenue*$paths[$id].P
        $weightedNet += $modeled.Common*$paths[$id].P
    }
    $gap = $outsiderNet-$incumbent.Common
    $scale = ($outsiderSales-$incumbent.Revenue)*$incumbent.Common/$incumbent.Revenue
    [pscustomobject]@{ Period=$p
        OutsideSales=$outsiderSales; OutsideNet=$outsiderNet; OutsideEPS=$outsiderNet/$shares
        ModeledSalesKnownMass=$weightedSales; ModeledNetKnownMass=$weightedNet; ModeledEPSKnownMass=$weightedNet/$shares
        ASales=$incumbent.Revenue; ANet=$incumbent.Common; AEPS=$incumbent.Common/$shares
        NetGap=$gap; Scale=$scale; UnallocatedBasisAndMargin=$gap-$scale }
}
$comparison | ConvertTo-Csv -NoTypeInformation
'Published earnings / EPS implied counts (millions; numerator and EPS panels can differ)'
foreach ($i in 0..2) { "$($i+2026): $($swsForecast.NetIncome[$i]/$swsForecast.PublishedEPS[$i])" }
"SWS rounded value per basic unit implies $($swsEquity/$swsFairValue) million units"

function Operating-Cash($annualRow,$case) {
    $pretax = $annualRow.EBIT
    $floor = $c.TaxMin*$annualRow.Revenue/$c.TaxSalesRef
    [decimal]$decemberTax = 0
    if ($annualRow.P -eq 1) {
        $pretax -= $quarterEBIT/3
        $floor -= $c.TaxMin*$quarterSales/(3*$c.TaxSalesRef)
        $decemberTax = $q.Tax/3
    }
    $unleveredTax = $floor + (Positive ($pretax*$case.Tax-$floor)) + $decemberTax
    $annualRow.FCFE + $annualRow.Interest - ($unleveredTax-$annualRow.Tax) - $annualRow.NewDebt
}

function Value-Conventions([decimal]$rate,[bool]$firmCash,[string]$terminal,[decimal]$gOverride,[decimal]$divisor,[bool]$addSurplus) {
    [decimal]$weighted = 0
    foreach ($id in $paths.Keys) {
        $case = $paths[$id]
        $baseline = $latestCases[$id]
        $originalGrowth = $case.G
        if ($gOverride -gt 0) { $case.G = $gOverride }
        try {
            $newRateCase = Value-Case $id $rate 4 $false $false
        } finally {
            $case.G = $originalGrowth
        }
        $growth = $newRateCase.G
        $explicitPresentValue = $newRateCase.AnnualPV
        $capitalStructureAdjustment = $newRateCase.CouponPV
        if ($firmCash) {
            $explicitPresentValue = 0
            foreach ($periodRow in $baseline.Rows) {
                $explicitPresentValue += (Operating-Cash $periodRow $case) / (Product-Factor $rate $periodRow.P)
            }
            # Period-one preferred cash is left in the operating cash series as a
            # preferred claim adjustment. Existing debt is deducted once here.
            $capitalStructureAdjustment = -$septDebt
        }
        $terminalInvestment = $growth*$newRateCase.NOPAT11/$baseline.R
        $last = $baseline.Rows[9]
        if ($terminal -eq 'Multiple') {
            $midcycleEbitda = $last.EBIT + $last.DA + $last.Closure + $last.Affiliate/(1-$c.AffiliateTax) - $last.NCI
            $atTen = $morningstarTerminalMultiple*$midcycleEbitda
        } elseif ($terminal -eq 'LastOwnerCash') {
            # Normalize out remaining coupon savings before perpetuating cash.
            $finiteDebtBenefit = (Coupon-Saving ($c.Funding+$case.Spread) 10) * (1-$case.Tax)
            $atTen = ($last.FCFE-$finiteDebtBenefit)*(1+$growth)/($rate-$growth)
        } elseif ($firmCash) {
            $atTen = ($newRateCase.NOPAT11-$terminalInvestment)/($rate-$growth)
        } else {
            $terminalIncome = $newRateCase.FCFE11 + $newRateCase.NetInvestment11 - $newRateCase.Debt11
            $atTen = ($terminalIncome-$terminalInvestment*(1-$netDebtShare))/($rate-$growth)
        }
        $siteAdjustment = $newRateCase.FinitePV-$newRateCase.EmbeddedPV
        $pv = $explicitPresentValue + $atTen/(Product-Factor $rate 10) + $siteAdjustment + $capitalStructureAdjustment
        if ($addSurplus) { $pv += $baseline.Surplus }
        $weighted += $case.P * (Positive ($pv/$divisor))
    }
    # The documented G common recovery is zero after its floor throughout.
    $weighted
}

function Show-Bridge([string]$method,[System.Collections.IDictionary]$steps) {
    [decimal]$previous = $refuteWeightedValue
    foreach ($step in $steps.GetEnumerator()) {
        $value = $step.Value
        [pscustomobject]@{ Method=$method; Step=$step.Key; After=$value; Increment=$value-$previous }
        $previous = $value
    }
}

$baseCheck = Value-Conventions $discount $false Formula 0 $shares $true
Check $baseCheck $refuteWeightedValue 'Rebuilt Refute valuation before bridge'
"Refute weighted=$baseCheck"

$morningstar = [ordered]@{
    'Enterprise cash and deduct debt' = Value-Conventions $discount $true Formula 0 $shares $true
    'Approximate 10 percent WACC' = Value-Conventions $morningstarRate $true Formula 0 $shares $true
    '11.5 times modeled midcycle EBITDA' = Value-Conventions $morningstarRate $true Multiple 0 $shares $true
}
$sws = [ordered]@{
    '7.78 percent cost of equity' = Value-Conventions $swsRate $false Formula 0 $shares $true
    '3.91 percent terminal growth' = Value-Conventions $swsRate $false Formula $swsTerminalGrowth $shares $true
    'Grow normalized period-10 owner cash' = Value-Conventions $swsRate $false LastOwnerCash $swsTerminalGrowth $shares $true
    'No separate excess-assets addition' = Value-Conventions $swsRate $false LastOwnerCash $swsTerminalGrowth $shares $false
    'Basic shares' = Value-Conventions $swsRate $false LastOwnerCash $swsTerminalGrowth $filedBasicShares $false
}
'METHOD BRIDGES (USD PER SHARE)'
@(Show-Bridge Morningstar $morningstar; Show-Bridge SimplyWallSt $sws) | ConvertTo-Csv -NoTypeInformation
"Morningstar unallocated difference=$($morningstarFairValue - $morningstar['11.5 times modeled midcycle EBITDA'])"
"Simply Wall St unallocated difference=$($swsFairValue - $sws['Basic shares'])"
