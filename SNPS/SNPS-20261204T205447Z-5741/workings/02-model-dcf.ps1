param(
    [string]$Assumption = '',
    [decimal]$At,
    [switch]$Screen,
    [switch]$Export,
    [switch]$Initial
)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Get-DecimalSum($Items) {
    $total = [decimal]0
    foreach ($item in $Items) { $total += [decimal]$item }
    return $total
}

function Get-Ratios([string]$Values) {
    foreach ($value in $Values.Split(' ')) { [decimal]$value / 100 }
}

function Interpolate([decimal]$Start, [decimal]$End, [decimal]$Weight) {
    $Start + ($End - $Start) * $Weight
}

function Get-ProductForecast([string]$Id, $Options) {
    $products = $fiscal26Products.Clone()
    $fiscal = [System.Collections.Generic.List[decimal[]]]::new()
    for ($index = 0; $index -le $years[$Id]; $index++) {
        if ($index -eq 0) {
            $drivers = @(Get-Ratios $fiscal27Drivers)
        } elseif ($index -lt $years[$Id]) {
            $drivers = @(Get-Ratios $growthPaths[$Id][$index - 1])
            if ($Id -eq 'P' -and $index -lt $years.S) {
                $standalone = @(Get-Ratios $growthPaths.S[$index - 1])
                for ($driver = 0; $driver -lt $drivers.Count; $driver++) {
                    $drivers[$driver] = Interpolate $standalone[$driver] $drivers[$driver] $Options.Platform
                }
            } elseif ($Id -eq 'P') {
                # Later premium growth decays toward the mature economic rate.
                for ($driver = 0; $driver -lt $drivers.Count; $driver++) {
                    $reference = if ($driver -eq 1 -or $driver -eq 4 -or $driver -eq 6) {
                        [decimal]0.017
                    } elseif ($driver -eq 2 -or $driver -eq 7) {
                        $Options.TerminalGrowth
                    } else {
                        [decimal]0.013
                    }
                    $drivers[$driver] = Interpolate $reference $drivers[$driver] $Options.Platform
                }
            }
            # Scale expanding cohorts, preserving the discrete cyclical/loss shocks.
            if ($drivers[0] -gt 0) { $drivers[0] *= $Options.SeatGrowth }
        } else {
            $g = $Options.TerminalGrowth
            $drivers = $g, 0, $g, $g, 0, $g, 0, $g
        }
        $products[0] *= (1 + $drivers[0]) * (1 + $drivers[1])
        $products[1] *= 1 + $drivers[2]
        $products[2] *= (1 + $drivers[3]) * (1 + $drivers[4])
        $products[3] *= (1 + $drivers[5]) * (1 + $drivers[6])
        $products[4] *= 1 + $drivers[7]
        $fiscal.Add($products.Clone())
    }
    for ($index = 0; $index -lt $years[$Id]; $index++) {
        $periodEnd = $valuationDate.AddYears($index + 1)
        $fiscalEnd = [datetime]::new($periodEnd.Year, 10, 31)
        $stub = [decimal](($periodEnd - $fiscalEnd).Days) / [decimal](($fiscalEnd.AddYears(1) - $fiscalEnd).Days)
        $productRow = for ($component = 0; $component -lt 5; $component++) {
            Interpolate $fiscal[$index][$component] $fiscal[$index + 1][$component] $stub
        }
        [pscustomobject]@{
            End = $periodEnd.ToString('yyyy-MM-dd')
            Software = $productRow[0]; Hardware = $productRow[1]; Analysis = $productRow[2]
            License = $productRow[3]; Royalty = $productRow[4]
        }
    }
}

function Get-Opening($Options) {
    $stub = [decimal](($valuationDate - $bridge.FY27Cutoff.AddYears(-1)).Days) / 365
    $q4Cash = $bridge.Fiscal26CFO - $bridge.YtdCFO - ($bridge.Fiscal26Capex - $bridge.YtdCapex)
    $earlyCash = $stub * ($bridge.Fiscal27CFO - $bridge.Fiscal27Capex)
    $cash = $july.Cash + $q4Cash + $earlyCash - $bridge.ASR - $bridge.DebtPayments
    $reserve = $Options.Reserve + $Options.Trapped
    $excess = $cash - $reserve
    $julyInvested = $july.Equity + $july.Debt - ($july.Cash - $reserve)
    $l = $july.Debt / $julyInvested
    $debt = $july.GrossDebt - $bridge.DebtPayments
    $scale = $bridge.Fiscal26Revenue / $july.TtmRevenue
    $ar = $july.AR * $scale
    $inventory = $july.Inventory * $scale
    $prepaid = $july.Prepaid * $scale
    $payables = $july.Payables * $scale
    $deferred = $july.Deferred * $scale
    $nwc = $ar + $inventory + $prepaid - $payables - $deferred
    $capex = $bridge.Fiscal26Capex - $bridge.YtdCapex + $stub * $bridge.Fiscal27Capex
    $elapsed = [decimal](($valuationDate - [datetime]'2026-07-31').Days) / 365
    $ppe = $july.PPE + $capex - [decimal]0.20 * $elapsed
    $intangibles = $july.Intangibles - $bridge.AcquiredAmortQ4 - $stub * $bridge.AcquiredAmortFY27
    $other = $july.OtherAssets - $july.OtherLiabilities
    $operatingCapital = $reserve + $nwc + $ppe + $intangibles + $july.Goodwill + $other
    [pscustomobject]@{
        Liquidity = $cash; Excess = $excess; L = $l; JulyInvested = $julyInvested
        Q4Cash = $q4Cash; EarlyCash = $earlyCash; OperatingCash = $reserve
        Debt = $debt; AR = $ar; Inventory = $inventory; Prepaid = $prepaid
        Payables = $payables; Deferred = $deferred; WC = $nwc; PPE = $ppe
        Intangibles = $intangibles; Other = $other; IC = $operatingCapital
        Equity = $operatingCapital - $debt
    }
}

function Get-Recovery([decimal]$Rate) {
    $unfloored = $distress.Sale + $distress.Cash - $distress.Debt - $distress.Priority
    $factor = [decimal]1
    for ($year = 1; $year -le $distress.Year; $year++) { $factor *= 1 + $Rate }
    $unfloored / $factor / $shares
}

function Get-Case([string]$Id, $Options, [decimal]$Rate, [string]$Mode = 'Base') {
    $opening = Get-Opening $Options
    $l = $opening.L
    $newDebtShare = if ($Mode -eq 'NoDebt') { [decimal]0 } else { $l }
    $n = $years[$Id]
    $g = $Options.TerminalGrowth
    if ($Rate -le $g) { throw 'Discount rate must exceed terminal growth.' }
    [decimal]$newReturn = $moatReturns[$Id] + $Options.MoatReturnShift
    if ($newReturn -lt $Rate) { $newReturn = $Rate }
    $forecast = @(Get-ProductForecast $Id $Options)
    $debt = $opening.Debt
    $bookEquity = $opening.Equity
    $prevRevenue = $bridge.Fiscal26Revenue
    $prevWc = $opening.WC
    $operatingCash = $opening.OperatingCash
    $ppe = $opening.PPE
    $intangibles = $opening.Intangibles
    $other = $opening.Other
    $discount = [decimal]1
    $pvCash = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()
    $prefadeYear = if ($Id -eq 'P') { 10 } else { 5 }
    $prefade = $null

    for ($year = 1; $year -le $n; $year++) {
        $product = $forecast[$year - 1]
        $eda = $product.Software + $product.Hardware
        $sa = $product.Analysis
        $ip = $product.License + $product.Royalty
        $revenue = $eda + $sa + $ip
        $segmentSales = $eda, $sa, $ip
        # Cost scaling is largely delivered by year five. Remaining improvements
        # taper to the terminal mix. P's large late programs have a longer ramp.
        $maturity = if ($n -eq 20) {
            if ($year -le 5) { [decimal]($year - 1) * [decimal]0.175 }
            else { [decimal]0.70 + [decimal]($year - 5) * [decimal]0.02 }
        } else {
            if ($year -le 5) { [decimal]($year - 1) * [decimal]0.20 }
            else { [decimal]0.80 + [decimal]($year - 5) * [decimal]0.04 }
        }
        $costs = [decimal[]](0, 0, 0, 0)
        for ($segment = 0; $segment -lt 3; $segment++) {
            $start = @(Get-Ratios $startCost[$segment])
            $end = @(Get-Ratios $endCost[$Id][$segment])
            for ($cost = 0; $cost -lt 4; $cost++) {
                $costs[$cost] += $segmentSales[$segment] * (Interpolate $start[$cost] $end[$cost] $maturity)
            }
        }
        # Mix adjustment retains a greater direct cost when hardware exceeds its
        # P1 weight. Margin tests change cost amounts, with the adjustment assigned
        # to R&D and SG&A after the first period.
        $costs[0] += [decimal]0.30 * ($product.Hardware - [decimal]0.138 * $eda)
        $costs[1] -= $revenue * $Options.CostScale * $maturity * [decimal]0.60
        $costs[2] -= $revenue * $Options.CostScale * $maturity * [decimal]0.30
        $costs[3] -= $revenue * $Options.CostScale * $maturity * [decimal]0.10
        $cashShock = if ($year -le $cyclicalCost.Count) { $cyclicalCost[$year - 1] } else { [decimal]0 }
        if ($year -le $displacementCost[$Id].Count) { $cashShock += $displacementCost[$Id][$year - 1] }
        $transition = $revenue * $cashShock
        if ($year -eq 1) { $transition += $Options.RestructuringCash }
        $sbc = $revenue * (Interpolate ([decimal]0.087) ([decimal]$endSbc[$Id]) $maturity)
        $capexRatio = (Interpolate ([decimal]0.0448) ([decimal]$endCapex[$Id]) $maturity) + $Options.CapexShift * $maturity
        $daRatio = Interpolate ([decimal]0.0165) ([decimal]$endDa[$Id]) $maturity
        $startWc = @(Get-Ratios $nwcEarly)
        $endWc = @(Get-Ratios $nwcMature[$Id])
        $wcRatios = [decimal[]]@(for ($account = 0; $account -lt 5; $account++) {
            Interpolate $startWc[$account] $endWc[$account] $maturity
        })
        $wcRatios[0] += $Options.NwcShift * $maturity
        $margin = ($revenue - (Get-DecimalSum $costs) - $sbc - $transition) / $revenue - $daRatio
        if ($year -eq $prefadeYear) {
            $prefade = @{ Margin = $margin; Capex = $capexRatio; DA = $daRatio; WC = $wcRatios.Clone() }
        }
        if ($Mode -eq 'Frozen' -and $year -gt $prefadeYear) {
            $margin = $prefade.Margin
            $capexRatio = $prefade.Capex
            $daRatio = $prefade.DA
            $wcRatios = $prefade.WC
        }
        $capex = $revenue * $capexRatio
        $da = $revenue * $daRatio
        $economicEbit = $revenue * $margin
        $acquiredDa = if ($year -le $ppaSchedule.Count) { $ppaSchedule[$year - 1] } else { $ppaTail }
        if ($acquiredDa -gt $intangibles) { $acquiredDa = $intangibles }
        $bookEbit = $economicEbit - $acquiredDa
        # Blend to the steady coupon only as the existing fixed notes roll.
        $roll = if ($year -ge 9) { [decimal]1 } else { [decimal]($year - 1) / 8 }
        $loanRate = Interpolate ([decimal]0.0516) $Options.Interest $roll
        $interest = $debt * $loanRate
        $taxRate = Interpolate ($Options.CashTax - [decimal]0.008) $Options.CashTax $maturity
        $credit = if ($year -le $annualTaxCredits.Count) { $annualTaxCredits[$year - 1] } else { [decimal]0 }
        $tax = ($economicEbit - $interest - $acquiredDa * $Options.PpaTaxShare) * $taxRate - $credit
        if ($tax -lt 0) { $tax = [decimal]0 }
        $ni = $economicEbit - $interest - $tax
        $bookNi = $bookEbit - $interest - $tax
        $ar = $revenue * $wcRatios[0]
        $inventory = $revenue * $wcRatios[1]
        $prepaid = $revenue * $wcRatios[2]
        $payables = $revenue * $wcRatios[3]
        $deferred = $revenue * $wcRatios[4]
        $wc = $ar + $inventory + $prepaid - $payables - $deferred
        $wcInvestment = $wc - $prevWc
        $cashInvestment = [decimal]0.055 * ($revenue - $prevRevenue)
        $otherInvestment = [decimal]0.025 * ($revenue - $prevRevenue)
        $netInvestment = $capex - $da + $wcInvestment + $cashInvestment + $otherInvestment
        $netBorrowing = $newDebtShare * $netInvestment
        $ownerCash = $ni - $netInvestment + $netBorrowing
        $openingDebt = $debt
        $debt += $netBorrowing
        $operatingCash += $cashInvestment
        $ppe += $capex - $da
        $intangibles -= $acquiredDa
        $other += $otherInvestment
        $bookEquity += $bookNi - $ownerCash
        $assets = $operatingCash + $ar + $inventory + $prepaid + $ppe + $intangibles + $july.Goodwill + $other
        $ic = $assets - $payables - $deferred
        $balanceError = $ic - $debt - $bookEquity
        if ([Math]::Abs($balanceError) -gt [decimal]0.000000001) { throw "Balance check failed: $Id period $year" }
        $discount *= 1 + $Rate
        $present = $ownerCash / $discount
        $pvCash += $present
        $rows.Add([pscustomobject][ordered]@{
            ID = $Id; Year = $year; End = $product.End; Software = $product.Software
            Hardware = $product.Hardware; EDA = $eda; SA = $sa; IPLicense = $product.License
            Royalty = $product.Royalty; IP = $ip; Sales = $revenue
            Growth = $revenue / $prevRevenue - 1; Direct = $costs[0]; RD = $costs[1]
            Selling = $costs[2]; Admin = $costs[3]; SBC = $sbc; Transition = $transition
            DA = $da; AcquiredDA = $acquiredDa; EBIT = $economicEbit; Margin = $margin
            BookEBIT = $bookEbit; EBITDA = $economicEbit + $da; Interest = $interest
            CashTax = $tax; NI = $ni; BookNIcashTax = $bookNi; Capex = $capex
            WCInvestment = $wcInvestment; CashInvestment = $cashInvestment
            OtherInvestment = $otherInvestment; NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing; OwnerCash = $ownerCash; PV = $present
            OpCash = $operatingCash; AR = $ar; Inventory = $inventory; Prepaid = $prepaid
            PPE = $ppe; AcquiredIntangibles = $intangibles; Goodwill = $july.Goodwill
            OtherNetAssets = $other; Payables = $payables; Deferred = $deferred; WC = $wc
            OpenDebt = $openingDebt; Debt = $debt; Equity = $bookEquity; NetOpAssets = $ic
            BalanceError = $balanceError
        })
        $prevRevenue = $revenue
        $prevWc = $wc
    }
    $final = $rows[$rows.Count - 1]
    $terminalRevenue = $final.Sales * (1 + $g)
    $terminalEbit = $terminalRevenue * $final.Margin
    $terminalInterest = $debt * $Options.Interest
    $terminalNopat = $terminalEbit * (1 - $Options.CashTax)
    $terminalIncome = ($terminalEbit - $terminalInterest) * (1 - $Options.CashTax)
    $reinvestmentRate = $g / $newReturn
    $terminalNetInvestment = $reinvestmentRate * $terminalNopat
    $terminalBorrowing = $newDebtShare * $terminalNetInvestment
    $terminalOwner = $terminalIncome - $terminalNetInvestment + $terminalBorrowing
    $terminalValue = $terminalOwner / ($Rate - $g)
    $presentTerminalValue = $terminalValue / $discount
    $unfloored = ($pvCash + $presentTerminalValue + $opening.Excess) / $shares
    [pscustomobject]@{
        ID = $Id; Mode = $Mode; Rate = $Rate; Rows = $rows; Periods = $n
        Revenue5 = $rows[4].Sales; Revenue10 = $rows[9].Sales; EndingMargin = $final.Margin
        EndingGrowth = $final.Growth; EndingIC = $final.NetOpAssets; TerminalSales = $terminalRevenue
        TerminalMargin = $final.Margin; TerminalInterest = $terminalInterest
        TerminalNOPAT = $terminalNopat; TerminalNI = $terminalIncome
        R = $newReturn; ReinvestmentRate = $reinvestmentRate; TerminalNIvest = $terminalNetInvestment
        TerminalDebt = $terminalBorrowing; TerminalCash = $terminalOwner; TerminalValue = $terminalValue
        PVCash = $pvCash; PVTerminal = $presentTerminalValue; Excess = $opening.Excess
        Unfloored = $unfloored; Value = if ($unfloored -gt 0) { $unfloored } else { [decimal]0 }
    }
}

function Get-Portfolio($Options, [decimal]$Rate, [string]$Mode = 'Base') {
    $weighted = [decimal]0
    $cases = [ordered]@{}
    foreach ($id in $probability.Keys) {
        if ($id -eq 'D') {
            $residual = Get-Recovery $Rate
            $value = if ($residual -gt 0) { $residual } else { [decimal]0 }
            $row = [pscustomobject]@{ ID = $id; Unfloored = $residual; Value = $value }
        } else {
            $row = Get-Case $id $Options $Rate $Mode
        }
        $cases[$id] = $row
        $weighted += [decimal]$probability[$id] * $row.Value
    }
    [pscustomobject]@{ Weighted = $weighted; Cases = $cases }
}

$rate = $treasury + $erp
$testFactor = (1 + [decimal]0.1) * (1 + [decimal]0.1)
if ($testFactor -ne [decimal]1.21 -or [decimal]121 / $testFactor -ne [decimal]100) {
    throw 'Known decimal PV calculation failed.'
}
if ((Get-DecimalSum $probability.Values) -ne [decimal]1) { throw 'Probabilities do not sum to 1.' }
$options = @{}
foreach ($key in $assumptions.Keys) { $options[$key] = $assumptions[$key] }
if ($Initial -and $null -ne $initialOverrides) {
    foreach ($key in $initialOverrides.Keys) { $options[$key] = $initialOverrides[$key] }
}
if ($Assumption.Length -gt 0) {
    if (!$options.Contains($Assumption)) { throw "Unknown assumption: $Assumption" }
    $options[$Assumption] = $At
}
$opening = Get-Opening $options
$base = Get-Portfolio $options $rate
'Rate {0:P4}; July invested capital {1:N6}; L {2:P6}; Dec excess {3:N6}; Dec liquidity {4:N6}; opening debt {5:N6}' -f
    $rate, $opening.JulyInvested, $opening.L, $opening.Excess, $opening.Liquidity, $opening.Debt
$opening | Format-List | Out-String
'Weighted value = {0:N6}' -f $base.Weighted
$less = Get-Portfolio $options ($rate - [decimal]0.01)
$more = Get-Portfolio $options ($rate + [decimal]0.01)
$without = Get-Portfolio $options $rate 'NoDebt'
$frozen = Get-Portfolio $options $rate 'Frozen'
$summary = foreach ($id in $probability.Keys) {
    $case = $base.Cases[$id]
    [pscustomobject][ordered]@{
        ID = $id; Name = $names[$id]; Probability = [decimal]$probability[$id]
        Value = $case.Value; Unfloored = $case.Unfloored; P5 = $case.Revenue5; P10 = $case.Revenue10
        Margin = $case.EndingMargin; Growth = $case.EndingGrowth; R = $case.R
        Reinvestment = $case.ReinvestmentRate; PVCash = $case.PVCash; PVTerminal = $case.PVTerminal
        TNI = $case.TerminalNI; TNOPAT = $case.TerminalNOPAT; TInvest = $case.TerminalNIvest
        TBorrow = $case.TerminalDebt; TOwner = $case.TerminalCash; TVal = $case.TerminalValue
        Less = $less.Cases[$id].Value; More = $more.Cases[$id].Value
        Without = $without.Cases[$id].Value; Frozen = $frozen.Cases[$id].Value
    }
}
$summary | Format-Table ID,Probability,@{N='Value';E={'{0:F4}' -f $_.Value}},
    @{N='Unfloor';E={'{0:F4}' -f $_.Unfloored}},@{N='P5';E={'{0:F3}' -f $_.P5}},
    @{N='P10';E={'{0:F3}' -f $_.P10}},@{N='Less';E={'{0:F3}' -f $_.Less}},
    @{N='More';E={'{0:F3}' -f $_.More}},@{N='Without';E={'{0:F3}' -f $_.Without}},
    @{N='Frozen';E={'{0:F3}' -f $_.Frozen}} | Out-String
'Weighted sensitivity: {0:F4} | {1:F4} | {2:F4} | {3:F4}' -f $less.Weighted, $more.Weighted, $without.Weighted, $frozen.Weighted

if ($Screen) {
    $evidence = foreach ($key in $ranges.Keys) {
        $bounds = $ranges[$key]
        $left = $options.Clone()
        $right = $options.Clone()
        $left[$key] = $bounds[0]
        $right[$key] = $bounds[1]
        $leftValue = (Get-Portfolio $left $rate).Weighted
        $rightValue = (Get-Portfolio $right $rate).Weighted
        [pscustomobject][ordered]@{
            Assumption = $key; Low = $bounds[0]; High = $bounds[1]; Mid = $options[$key]
            LowValue = $leftValue; HighValue = $rightValue
            Spread = [Math]::Abs($rightValue - $leftValue)
        }
    }
    $evidence = $evidence | Sort-Object Spread -Descending
    $evidence | Format-Table | Out-String -Width 180
    if ($Export) { $evidence | Export-Csv (Join-Path $PSScriptRoot '02-model-evidence-screen.csv') -NoTypeInformation }
}
if ($Export) {
    $summary | Export-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv') -NoTypeInformation
    $base.Cases.Values | Where-Object { $_.ID -ne 'D' } | ForEach-Object { $_.Rows } |
        Export-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv') -NoTypeInformation
}
