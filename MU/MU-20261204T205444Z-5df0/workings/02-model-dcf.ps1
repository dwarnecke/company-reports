param(
    [switch]$Initial,
    [switch]$Export,
    [switch]$Ranges
)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

if ((100d / (1.10d * 1.10d)) -ne 82.64462809917355371900826446d -or (0.1d + 0.2d) -ne 0.3d) {
    throw 'Decimal discount/precision check failed.'
}

function Get-OpeningCapital($settings) {
    $workingCapital = $financials.Receivables + $financials.Inventory + $financials.OtherCurrentAssets -
        ($financials.Payables - $financials.CapexPayables) - $financials.OtherCurrentLiabilities
    $netPpe = $financials.Ppe - $financials.CapexPayables
    $initialCapital = $financials.OperatingCash + $netPpe + $financials.OtherOperatingNet + $workingCapital
    $reconcile = $financials.Equity + $financials.Debt + $financials.Deposits -
        ($financials.Cash + $financials.PrivateInvestments - $financials.OperatingCash)
    if ($initialCapital -ne $reconcile) { throw 'Reported balance sheet did not reconcile.' }

    $stubInterest = $financials.Debt * $debtRate / 4d
    $stubEbit = $settings.OpeningStubSales * $settings.OpeningStubMargin - $stub.OperatingExpenses
    $stubNet = ($stubEbit - $stubInterest) * (1d - $stub.TaxRate)
    $stubDividends = $stub.DividendPerShare * $shareCount
    $cashSinceClose = $stubNet + $stub.DAndA - $stub.NetCapex -
        $settings.OpeningReceivableUse - $stub.PriorTaxPaid - $stubDividends - $stub.LicenseEquityPurchase
    $cash = $financials.Cash + $cashSinceClose
    $openingPpe = $netPpe + $stub.NetCapex - $stub.DAndA
    $construction = $financials.Construction + $stub.ConstructionAdd
    $openingWc = $workingCapital + $settings.OpeningReceivableUse
    $other = $financials.OtherOperatingNet + $stub.PriorTaxPaid
    $openingOperatingCapital = $openingPpe + $openingWc + $other + $settings.OperatingCash
    $debtShare = $financials.Debt / $initialCapital
    return @{
        LatestCapital = $initialCapital; DebtShare = $debtShare; StubEbit = $stubEbit; StubNet = $stubNet
        StubCashIncrease = $cashSinceClose; Cash = $cash; Excess = $cash - $settings.OperatingCash - $settings.ForeignCashReserve +
            $financials.PrivateInvestments * $financials.PrivateRecovery
        Ppe = $openingPpe; Construction = $construction; Wc = $openingWc; Other = $other
        OperatingCash = $settings.OperatingCash; Capital = $openingOperatingCapital
        Debt = $financials.Debt; Deposits = $financials.Deposits
        Equity = $openingOperatingCapital - $financials.Debt - $financials.Deposits
    }
}

function Get-ProductEconomics([string]$id, [int]$index, $settings) {
    $ten = [Math]::Min($index, 9)
    $industryDram = $dramMarket[$index]
    if ($id -eq 'C') { $industryDram = $dramMarketC[$index] }
    $industryNand = $nandMarket[$index]
    $price = $dramConvPrice[$index]
    $flashPrice = $nandBasePrice[$index]
    if ($index -eq 0) {
        $industryDram = 0d
        $industryNand = 0d
        $dramMoney = 0d
        $nandMoney = 0d
        foreach ($quarter in $firstPeriodQuarters) {
            $industryDram += $quarter.Dram
            $industryNand += $quarter.Nand
            $dramMoney += $quarter.Dram * $quarter.DramPrice
            $nandMoney += $quarter.Nand * $quarter.NandPrice
        }
        $price = $dramMoney / $industryDram
        $flashPrice = $nandMoney / $industryNand
    }
    if ($index -ge 4) {
        $marketRamp = [Math]::Min([decimal]1, ([decimal]$index - 3d) / 6d)
        $volumeMultiplier = 1d + ($settings.MatureVolume - 1d) * $marketRamp
        $industryDram *= $volumeMultiplier
        $industryNand *= $volumeMultiplier
    }
    $dram = $industryDram * $dramShare[$id][$ten]
    if ($index -ge 4) { $dram *= $settings.DramAttachShare }
    $nand = $industryNand * $caseNandShare[$id][$ten]
    $logicMix = $hbmVolumeMix[$index] * $caseHbmMix[$id][$ten]
    $enterpriseMix = $enterpriseNandMix[$index]

    # The industry starts with allocated demand. A shipment below allocation leaves fixed cost uncovered.
    $load = $fabLoad[$index]
    $footprint = 1d
    $qualification = 0d
    switch ($id) {
        'B' {
            if ($index -ge 2) { $footprint = 1.08d; $qualification = 0.025d }
        }
        'C' { if ($index -ge 2) { $load -= 0.04d; $footprint = 0.88d } }
        'D' { if ($index -ge 1) { $load -= 0.06d; $footprint = 0.90d } }
        'E' {
            if ($index -ge 2) {
                $load -= 0.09d
                $footprint = 0.93d
                $qualification = 0.08d
            }
        }
    }

    $price *= $caseDramPrice[$id][$ten]
    if ($index -le 2) { $price *= $settings.ContractPrice }
    if ($index -eq 3) { $price *= $settings.TroughPrice; $flashPrice *= $settings.TroughPrice }
    if ($index -ge 4) {
        $price *= $settings.PostDramPrice
        $flashPrice *= $settings.NandPrice
    }
    if ($index -eq 12 -or $index -eq 13) {
        $price *= 0.91d
        $flashPrice *= 0.93d
        $load -= 0.05d
    }

    # Allocation by purchased system GB for each stream. Base price multipliers reflect form factor and test.
    $conventional = $dram * (1d - $logicMix)
    $product = @(
        @{ Segment = 'Cloud'; Product = 'HBM'; Bits = $dram * $logicMix; Price = $price * $settings.HbmPremium;
           UnitCost = $dramCashUnit[$index] * 1.55d + $hbmPackagingCost[$index] + $qualification }
        @{ Segment = 'Cloud'; Product = 'Host DRAM'; Bits = $conventional * 0.35d; Price = $price * 1.09d;
           UnitCost = $dramCashUnit[$index] * 1.06d }
        @{ Segment = 'Core'; Product = 'Server DRAM'; Bits = $conventional * 0.24d; Price = $price * 1.05d;
           UnitCost = $dramCashUnit[$index] * 1.03d }
        @{ Segment = 'Mobile'; Product = 'Mobile/client DRAM'; Bits = $conventional * 0.29d; Price = $price * 0.89d;
           UnitCost = $dramCashUnit[$index] * 0.95d }
        @{ Segment = 'Auto'; Product = 'Embedded DRAM'; Bits = $conventional * 0.12d; Price = $price * 0.94d;
           UnitCost = $dramCashUnit[$index] * 1.04d }
        @{ Segment = 'Core'; Product = 'Enterprise NAND'; Bits = $nand * $enterpriseMix; Price = $flashPrice * 1.24d;
           UnitCost = $nandCashUnit[$index] * 1.20d }
        @{ Segment = 'Mobile'; Product = 'Client NAND'; Bits = $nand * (1d - $enterpriseMix) * 0.72d; Price = $flashPrice * 0.92d;
           UnitCost = $nandCashUnit[$index] * 0.95d }
        @{ Segment = 'Auto'; Product = 'Embedded NAND'; Bits = $nand * (1d - $enterpriseMix) * 0.28d; Price = $flashPrice * 0.98d;
           UnitCost = $nandCashUnit[$index] * 1.00d }
    )
    [decimal]$cashVariable = 0
    [decimal]$revenue = 0
    $sales = @{ Cloud = 0d; Core = 0d; Mobile = 0d; Auto = 0d }
    $unitMultiplier = $caseUnitCost[$id][$ten]
    if ($index -ge 2) { $unitMultiplier *= $settings.UnitYieldCost }
    foreach ($line in $product) {
        $line.Revenue = $line.Bits * $line.Price
        $line.VariableCost = $line.Bits * $line.UnitCost * $unitMultiplier
        $sales[$line.Segment] += $line.Revenue
        $revenue += $line.Revenue
        $cashVariable += $line.VariableCost
    }
    $fixed = $fixedFactory[$index] * $footprint * (1d + (0.95d - $load) * 1.8d)
    $sbc = 1.42d + 0.0015d * $revenue + 0.115d * [decimal]$index
    $research = $rdBase[$index] * $footprint
    $admin = $sgBase[$index] * $footprint
    $corporate = 0.23d + 0.0007d * $revenue
    if ($index -ge 2) {
        $fixed *= $settings.FixedCost
        $research *= $settings.FixedCost
        $admin *= $settings.FixedCost
    }
    $allOtherSales = 0.04d + 0.00005d * $revenue
    $revenue += $allOtherSales
    $corporate += $allOtherSales * 0.85d
    if ($index -lt 5) { $corporate += $netlistAnnualLicense }
    $revenueCheck = $sales.Cloud + $sales.Core + $sales.Mobile + $sales.Auto + $allOtherSales
    if ([Math]::Abs($revenueCheck - $revenue) -gt 0.000001d) { throw 'Segment sales did not reconcile.' }
    return @{
        Revenue = $revenue; Sales = $sales; Product = $product; AllOther = $allOtherSales
        Variable = $cashVariable; Fixed = $fixed; Rd = $research; Sg = $admin; Sbc = $sbc; Corporate = $corporate
        Load = $load; MarketDram = $industryDram; ShipDram = $dram; MarketNand = $industryNand; ShipNand = $nand
    }
}

function Get-FundingRate([string]$id, [int]$index) {
    if ($id -eq 'E' -and $index -ge 2 -and $index -le 6) { return 0.0725d }
    if ($id -eq 'D' -and $index -ge 2) { return 0.0625d }
    return $debtRate
}

function Invoke-Case([string]$id, [decimal]$rate, $settings, [string]$mode, $opening) {
    $data = $cases[$id]
    [decimal]$discount = 1
    if ($id -eq 'F') {
        $assets = $settings.RecoveryCash + $distress.Receivables * $distress.ReceivableRecovery +
            $distress.Inventory * $distress.InventoryRecovery + $distress.Ppe * $distress.PpeRecovery + $distress.OtherAssets
        $claims = $distress.Debt + $distress.Deposits + $distress.Trade + $distress.Tax + $distress.Administration
        for ($period = 1; $period -le $distress.Period; $period++) { $discount *= 1d + $rate }
        $unfloored = ($assets - $claims) / $discount
        return [pscustomobject]@{
            ID = $id; Probability = $data.Probability; PV = $unfloored; PVTerminal = 0d; Excess = 0d
            RawEquity = $unfloored; PerShare = [Math]::Max(0d, $unfloored) / $settings.ShareCount
            Assets = $assets; Claims = $claims; Rows = @()
        }
    }

    $leverage = $opening.DebtShare
    if ($mode -eq 'NoBorrowing') { $leverage = 0d }
    [decimal]$interestDebt = $opening.Debt
    [decimal]$deposits = $opening.Deposits
    [decimal]$cash = $opening.OperatingCash
    [decimal]$wc = $opening.Wc
    [decimal]$ppe = $opening.Ppe
    [decimal]$construction = $opening.Construction
    [decimal]$other = $opening.Other
    [decimal]$equity = $opening.Equity
    [decimal]$priorCapital = $opening.Capital
    [decimal]$pv = 0
    [decimal]$priorRevenue = 0
    [decimal]$lossCredit = 0
    $balanceTolerance = 0.00000001d
    $rows = [System.Collections.Generic.List[object]]::new()
    for ($index = 0; $index -lt $data.Term; $index++) {
        $period = $index + 1
        $operating = Get-ProductEconomics $id $index $settings
        $revenue = $operating.Revenue
        $capex = $netCapex[$id][$index]
        if ($period -eq 1) {
            $capex = 0d
            foreach ($quarter in $firstPeriodQuarters) { $capex += $quarter.Capex }
        }
        if ($period -gt $data.Prefade) { $capex *= $settings.MatureCapex }
        $constructionShare = 0.28d
        if ($period -le 3) { $constructionShare = 0.43d }
        $transfer = $construction * 0.43d
        $putInService = $transfer + $capex * (1d - $constructionShare)
        $da = ([Math]::Max(0d, $ppe - $construction) + 0.50d * $putInService) * 0.196d + 0.08d
        $manufacturing = $operating.Variable + $operating.Fixed
        $operatingCosts = $operating.Rd + $operating.Sg + $operating.Sbc + $operating.Corporate
        $ebit = $revenue - $manufacturing - $da - $operatingCosts

        $receivables = $revenue * $settings.ReceivableDays / 365d
        $inventoryDays = $settings.InventoryDays
        if ($period -eq 3 -or $period -eq 4) { $inventoryDays += 18d }
        $inventory = ($manufacturing + $da) * $inventoryDays / 365d
        $payables = $manufacturing * $settings.PayableDays / 365d
        $otherCurrent = -0.024d * $revenue
        $closingWc = $receivables + $inventory - $payables + $otherCurrent

        if ($mode -eq 'Prefade' -and $period -gt $data.Prefade) {
            $frozen = $rows[$data.Prefade - 1]
            $ebit = $revenue * $frozen.Margin
            $capex = $revenue * $frozen.Capex / $frozen.Revenue
            $da = $revenue * $frozen.DAndA / $frozen.Revenue
            $closingWc = $revenue * $frozen.Wc / $frozen.Revenue
        }

        $cashTarget = $opening.OperatingCash + 0.006d * [Math]::Max(0d, $revenue - 100d)
        $workingInvestment = $closingWc - $wc + $cashTarget - $cash
        $oldTax = 0d
        if ($period -le $priorTaxRunoff.Count) { $oldTax = $priorTaxRunoff[$index] * $settings.OldTaxPayments }
        $otherInvestment = $oldTax
        $netInvestment = $capex - $da + $workingInvestment + $otherInvestment
        $debtChange = $leverage * $netInvestment
        if ($debtChange -lt -$interestDebt) { $debtChange = -$interestDebt }
        $depositChange = 0d
        if ($period -le $depositRunoff.Count) { $depositChange = -$depositRunoff[$index] }
        $interest = $interestDebt * (Get-FundingRate $id $index)
        $pretax = $ebit - $interest
        $taxRate = $settings.LongTax
        if ($period -le 4) { $taxRate = $taxRates[$index] }
        $tax = [Math]::Max(0d, $pretax * $taxRate)
        if ($pretax -lt 0d) { $lossCredit += (-$pretax) * 0.04d }
        if ($period -le $taxCashBenefits.Count) { $tax -= [Math]::Min($tax, $taxCashBenefits[$index]) }
        $creditUsed = [Math]::Min($lossCredit, $tax * 0.12d)
        $tax -= $creditUsed
        $lossCredit -= $creditUsed
        $netIncome = $pretax - $tax
        $ocf = $netIncome - $netInvestment + $debtChange + $depositChange
        $discount *= 1d + $rate
        $annualPv = $ocf / $discount
        $pv += $annualPv

        $interestDebt += $debtChange
        $deposits += $depositChange
        $equity += $netIncome - $ocf
        $ppe += $capex - $da
        $construction += $capex * $constructionShare - $transfer
        $wc = $closingWc
        $cash = $cashTarget
        $other += $otherInvestment
        $capital = $ppe + $wc + $cash + $other
        if ([Math]::Abs($capital - $interestDebt - $deposits - $equity) -gt $balanceTolerance -or
            [Math]::Abs($capital - $priorCapital - $netInvestment) -gt $balanceTolerance) {
            throw ("Unbalanced capital at {0} / P{1}." -f $id, $period)
        }

        $growth = 0d
        if ($period -gt 1) { $growth = $revenue / $priorRevenue - 1d }
        $priorRevenue = $revenue
        $priorCapital = $capital
        $rows.Add([pscustomobject]@{
            ID = $id; Period = $period; Year = 2026 + $period; Revenue = $revenue; Growth = $growth
            Cloud = $operating.Sales.Cloud; Core = $operating.Sales.Core; Mobile = $operating.Sales.Mobile
            Auto = $operating.Sales.Auto; AllOther = $operating.AllOther; Products = $operating.Product
            MarketDram = $operating.MarketDram; ShipDram = $operating.ShipDram
            MarketNand = $operating.MarketNand; ShipNand = $operating.ShipNand
            Load = $operating.Load; Variable = $operating.Variable; Fixed = $operating.Fixed
            Rd = $operating.Rd; Sg = $operating.Sg; Sbc = $operating.Sbc; Corporate = $operating.Corporate
            Ebit = $ebit; Margin = $ebit / $revenue; Interest = $interest; Tax = $tax; NetIncome = $netIncome
            DAndA = $da; Capex = $capex; WCInvestment = $workingInvestment; OtherInvestment = $otherInvestment
            DebtChange = $debtChange; DepositChange = $depositChange; OwnerCash = $ocf; PV = $annualPv
            Ppe = $ppe; Construction = $construction; Wc = $wc; Cash = $cash; Other = $other
            Receivables = $receivables; Inventory = $inventory; Payables = $payables; OtherCurrent = $otherCurrent
            Capital = $capital; Debt = $interestDebt; Deposits = $deposits; Equity = $equity
        })
    }

    $ending = $rows[$rows.Count - 1]
    $terminalReturn = $rate
    if ($data.Return -gt 0d) {
        $terminalReturn = ($treasury + $erp) + ($data.Return - ($treasury + $erp)) * $settings.ReturnPremium
    }
    $growthRate = $settings.TerminalGrowth
    if ($growthRate -ge $rate) { throw 'Terminal growth must be below discount rate.' }
    $terminalSales = $ending.Revenue * (1d + $growthRate)
    $terminalEbit = $terminalSales * $ending.Margin
    $terminalInterest = $interestDebt * (Get-FundingRate $id 20)
    $terminalTax = [Math]::Max(0d, ($terminalEbit - $terminalInterest) * $settings.LongTax)
    $terminalNi = $terminalEbit - $terminalInterest - $terminalTax
    $nopat = $terminalEbit * (1d - $settings.LongTax)
    $reinvest = $growthRate / $terminalReturn * $nopat
    $terminalCash = $terminalNi - $reinvest + $leverage * $reinvest
    $terminal = $terminalCash / ($rate - $growthRate)
    $terminalPv = $terminal / $discount
    $raw = $pv + $terminalPv + $opening.Excess
    return [pscustomobject]@{
        ID = $id; Probability = $data.Probability; PV = $pv; PVTerminal = $terminalPv; Excess = $opening.Excess
        RawEquity = $raw; PerShare = [Math]::Max(0d, $raw) / $settings.ShareCount
        Rows = $rows; Return = $terminalReturn; ReinvestRate = $growthRate / $terminalReturn; Reinvest = $reinvest
        TerminalSales = $terminalSales; TerminalNopat = $nopat; TerminalInterest = $terminalInterest
        TerminalNet = $terminalNi; TerminalCash = $terminalCash; TerminalValue = $terminal
        P5Gap = $rows[4].Revenue / $data.P5Size - 1d; P10Gap = $rows[9].Revenue / $data.P10Size - 1d
    }
}

function Invoke-Valuation([decimal]$rate, $settings, [string]$mode) {
    $opening = Get-OpeningCapital $settings
    $result = [System.Collections.Generic.List[object]]::new()
    [decimal]$weighted = 0
    [decimal]$pTotal = 0
    foreach ($id in $cases.Keys) {
        $caseResult = Invoke-Case $id $rate $settings $mode $opening
        $weighted += $caseResult.Probability * $caseResult.PerShare
        $pTotal += $caseResult.Probability
        $result.Add($caseResult)
    }
    if ($pTotal -ne 1d) { throw 'Probabilities must sum to one.' }
    return @{ Cases = $result; Weighted = $weighted; Opening = $opening }
}

$settings = $calibration.Clone()
if (-not $Initial) {
    $overridesPath = Join-Path $PSScriptRoot '02-model-evidence-adjustments.ps1'
    if (Test-Path -LiteralPath $overridesPath) {
        $overrides = . $overridesPath
        foreach ($key in $overrides.Keys) { $settings[$key] = $overrides[$key] }
    }
}
$rate = $treasury + $erp
$result = Invoke-Valuation $rate $settings 'Base'
$lowDiscount = Invoke-Valuation ($rate - 0.01d) $settings 'Base'
$highDiscount = Invoke-Valuation ($rate + 0.01d) $settings 'Base'
$noBorrowing = Invoke-Valuation $rate $settings 'NoBorrowing'
$preFade = Invoke-Valuation $rate $settings 'Prefade'

'Known decimal and discount calculation passed.'
'Rate {0:P4}; g {1:P4}; shares {2:F9}; L {3:P5}; opening excess assets {4:F4}' -f $rate, $settings.TerminalGrowth, $settings.ShareCount, $result.Opening.DebtShare, $result.Opening.Excess
'Stub EBIT {0:F3}; stub normalized earnings {1:F3}; modeled increase in cash {2:F3}; gross liquid assets {3:F3}' -f $result.Opening.StubEbit, $result.Opening.StubNet, $result.Opening.StubCashIncrease, $result.Opening.Cash
'Opening PP&E {0:F3}; construction {1:F3}; WC {2:F3}; other net {3:F3}; invested capital {4:F3}; book operating equity {5:F3}' -f $result.Opening.Ppe, $result.Opening.Construction, $result.Opening.Wc, $result.Opening.Other, $result.Opening.Capital, $result.Opening.Equity
[decimal]$totalCapital = 0
[decimal]$totalNopat = 0
[decimal]$lastCapital = 0
foreach ($item in $history) {
    $cap = $item.Equity + $item.Debt + $item.Deposits - $item.Liquidity - $item.Private + $financials.OperatingCash
    $taxNormalized = 0.18d
    if ($item.Ebit -lt 0d) { $taxNormalized = 0d }
    $afterTax = $item.Ebit * (1d - $taxNormalized)
    if ($lastCapital -gt 0d) {
        $average = ($lastCapital + $cap) / 2d
        $totalNopat += $afterTax
        $totalCapital += $average
        'FY{0} average invested capital {1:F3}, normalized NOPAT {2:F3}, ROIC {3:P2}' -f $item.Fiscal, $average, $afterTax, ($afterTax / $average)
    }
    $lastCapital = $cap
}
'FY23-FY26 pooled normalized ROIC {0:P2}' -f ($totalNopat / $totalCapital)

$valuationRows = for ($i = 0; $i -lt $result.Cases.Count; $i++) {
    $valuation = $result.Cases[$i]
    [pscustomobject]@{
        ID = $valuation.ID; Probability = $valuation.Probability; PVYears = $valuation.PV; PVTerminal = $valuation.PVTerminal
        Excess = $valuation.Excess; Unfloored = $valuation.RawEquity; UnflooredPerShare = $valuation.RawEquity / $settings.ShareCount
        PerShare = $valuation.PerShare; Less100 = $lowDiscount.Cases[$i].PerShare; Plus100 = $highDiscount.Cases[$i].PerShare
        NoBorrowing = $noBorrowing.Cases[$i].PerShare; Prefade = $preFade.Cases[$i].PerShare
    }
}
$valuationRows | Format-Table -AutoSize | Out-String -Width 190
'Weighted base {0:F4}; -100bp {1:F4}; +100bp {2:F4}; no borrowing {3:F4}; pre-fade {4:F4}' -f $result.Weighted, $lowDiscount.Weighted, $highDiscount.Weighted, $noBorrowing.Weighted, $preFade.Weighted
foreach ($valuation in $result.Cases) {
    if ($valuation.ID -eq 'F') {
        'F distressed assets {0:F2}, claims {1:F2}' -f $valuation.Assets, $valuation.Claims
        continue
    }
    $p5 = $valuation.Rows[4]
    $p10 = $valuation.Rows[9]
    $last = $valuation.Rows[$valuation.Rows.Count - 1]
    if ([Math]::Abs($p5.Revenue / $cases[$valuation.ID].P5Size - 1d) -gt 0.25d -or
        [Math]::Abs($p10.Revenue / $cases[$valuation.ID].P10Size - 1d) -gt 0.25d) {
        throw ('Baseline revenue outside research size tolerance for ' + $valuation.ID)
    }
    '{0} P1 {1:F2}; peak P2 {2:F2}; trough P4 {3:F2} at {4:P1}; P5 {5:F2} ({6:P1}); P10 {7:F2} ({8:P1}); last P{9} {10:F2} growth {11:P2} margin {12:P2}; R {13:P2}; g/R {14:P2}; TNI {15:F2}; Tinv {16:F2}; TFCFE {17:F2}; TV {18:F2}' -f $valuation.ID, $valuation.Rows[0].Revenue, $valuation.Rows[1].Revenue, $valuation.Rows[3].Revenue, $valuation.Rows[3].Margin, $p5.Revenue, $valuation.P5Gap, $p10.Revenue, $valuation.P10Gap, $last.Period, $last.Revenue, $last.Growth, $last.Margin, $valuation.Return, $valuation.ReinvestRate, $valuation.TerminalNet, $valuation.Reinvest, $valuation.TerminalCash, $valuation.TerminalValue
}

[decimal]$firstDram = 0
[decimal]$firstNand = 0
foreach ($product in $result.Cases[0].Rows[0].Products) {
    if ($product.Product.EndsWith('NAND')) { $firstNand += $product.Revenue }
    else { $firstDram += $product.Revenue }
}
[decimal]$firstDramWeight = 0
[decimal]$firstNandWeight = 0
foreach ($quarter in $firstPeriodQuarters) {
    $firstDramWeight += $quarter.Dram * $quarter.DramPrice
    $firstNandWeight += $quarter.Nand * $quarter.NandPrice
}
foreach ($quarter in $firstPeriodQuarters) {
    $quarterSales = $firstDram * ($quarter.Dram * $quarter.DramPrice / $firstDramWeight) +
        $firstNand * ($quarter.Nand * $quarter.NandPrice / $firstNandWeight) +
        $result.Cases[0].Rows[0].AllOther / 4d
    'P1 {0}: revenue {1:F3}; net capex {2:F2}' -f $quarter.Name, $quarterSales, $quarter.Capex
}

if ($Ranges) {
    $rangeRows = foreach ($key in $assumptionRanges.Keys) {
        $test = $settings.Clone()
        $test[$key] = $assumptionRanges[$key][0]
        $low = (Invoke-Valuation $rate $test 'Base').Weighted
        $test[$key] = $assumptionRanges[$key][1]
        $high = (Invoke-Valuation $rate $test 'Base').Weighted
        [pscustomobject]@{
            Key = $key; Base = $settings[$key]; Low = $assumptionRanges[$key][0]; High = $assumptionRanges[$key][1]
            LowValue = $low; HighValue = $high; Spread = [Math]::Abs($high - $low)
        }
    }
    $rangeRows = $rangeRows | Sort-Object Spread -Descending
    $rangeRows | Format-Table -AutoSize | Out-String -Width 160
    if ($Export) { $rangeRows | Export-Csv (Join-Path $PSScriptRoot '02-model-ranges.csv') -NoTypeInformation }
}

if ($Export) {
    $valuationRows | Export-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv') -NoTypeInformation
    $annual = foreach ($valuation in $result.Cases) { $valuation.Rows }
    $annual | Select-Object -Property * -ExcludeProperty Products |
        Export-Csv (Join-Path $PSScriptRoot '02-model-annual.csv') -NoTypeInformation
    $products = foreach ($year in $annual) {
        foreach ($product in $year.Products) {
            [pscustomobject]@{
                ID = $year.ID; Period = $year.Period; Segment = $product.Segment; Product = $product.Product
                Exabytes = $product.Bits; Price = $product.Price; Revenue = $product.Revenue; VariableCost = $product.VariableCost
            }
        }
    }
    $products | Export-Csv (Join-Path $PSScriptRoot '02-model-products.csv') -NoTypeInformation
}
