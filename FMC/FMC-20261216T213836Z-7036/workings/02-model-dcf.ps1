param([switch]$Export)

$ErrorActionPreference = 'Stop'

# USD millions, except per-share values, price indices and decimal rates.
$inputs = @{
    Treasury = 0.0490d
    Premium = 0.0462d
    Growth = 0.025d
    Shares = 156d
    CashSep = 735.8d
    ForeignCashSep = 486.1d
    DomesticMinimum = 275d
    DebtSep = 4177.7d
    EquitySep = 9.5d
    PpeSep = 491.9d
    IntangiblesSep = 1995.9d
    HeldForSale = 282.6d
    CoreWcSep = (1723.1d + 1326.5d + 472.6d - 723.9d - 67.8d - 811.9d - 51.6d)
    Q4OrganicCoreWcRelease = 100d
    Q4Fcf = 38.9d
    OctoberDividend = 12.6d
    Q4CompleteDays = 77d
    Q4TotalDays = 92d
    Q4ContinuingSales = 1090d
    Q4AdjustedEbitda = 220d
    Q4Da = 43d
    Q4Capex = 20d
    Q4Restructuring = 64.9d
    IndiaCash = 150d
    StineCash = 105d
    StineLeaseCash = 8d
    AdvanceCorteva = 200d
    Tax = 0.25d
    TaxCredits = 95d
    FinancingCost = 0.074d
    OpeningCoupon = 0.069d
    TerminalCycleCost = 0.012d
    DebtSweep = 0.55d
    LegacyCostChange = 0d
    ProtectedCostChange = 0d
    GrowthCostChange = 0d
    CorePriceChange = 0d
    LaunchDemand = 1d
    WorkingCapitalDays = 0d
    CapitalSpend = 1d
    LegacyCash = 1d
    CostSavings = 120d
    PartnerPriceChange = 0d
    DeficitLiquidity = 200d
    DistressEbitda = 400d
    DistressMultiple = 6.5d
    DistressCash = 350d
    DistressClaims = 500d
    EnvironmentAnnual = 36d
    OtherLongTermReinvestment = 0.009d
    CycleDepth = 1d
}
$reference = @{ Legacy=2550d; Existing=550d; Partner=325d; Launch=100d }
$probabilities = [ordered]@{ A=0.45d; B=0.25d; C=0.15d; D=0.15d }
$guidanceStub = @{ Legacy=790d; Existing=205d; Partner=90d; Launch=5d }
# Cohort quantities represent acres served times applications per acre, indexed to the revenue reference pools.
# Shipments are adjusted by timing factors for a renewed industry downturn after period 5.
$channelCycle = @(1d,1d,1d,1d,1d,0.975d,0.940d,0.985d,1d,1d)
$legacyPrice = @(0.95d,0.94d,0.93d,0.925d,0.92d,0.90d,0.88d,0.885d,0.90d,0.916d)
$partnerPrice = @(0.87d,0.84d,0.83d,0.83d,0.83d,0.81d,0.79d,0.81d,0.83d,0.84d)
$existingPrice = @(0.99d,1d,1.01d,1.02d,1.03d,1.01d,0.99d,1d,1.015d,1.025d)
$launchPrice = @(1.04d,1.04d,1.03d,1.02d,1d,0.99d,0.98d,0.98d,0.98d,0.98d)
$legacyUnitCost = @(0.501d,0.508d,0.521d,0.532d,0.538d,0.548d,0.552d,0.549d,0.548d,0.550d)
$existingUnitCost = @(0.43d,0.431d,0.437d,0.442d,0.448d,0.451d,0.454d,0.454d,0.455d,0.457d)
$launchUnitCost = @(0.48d,0.467d,0.45d,0.441d,0.432d,0.436d,0.441d,0.445d,0.449d,0.456d)
$partnerUnitCost = @(0.69d,0.695d,0.697d,0.700d,0.702d,0.695d,0.685d,0.692d,0.699d,0.705d)
$costPlanCapture = @(0.50d,0.85d,1d,1d,0.98d,0.94d,0.90d,0.88d,0.86d,0.85d)
$daRatio = @(0.044d,0.039d,0.035d,0.031d,0.029d,0.027d,0.026d,0.025d,0.025d,0.025d)
$capexRatio = @(0.023d,0.027d,0.030d,0.031d,0.032d,0.032d,0.028d,0.033d,0.033d,0.034d)
$sgFixed = @(357d,347d,350d,355d,360d,367d,374d,382d,390d,397d)
$manufacturingFixed = @(300d,300d,301d,306d,312d,321d,328d,330d,332d,336d)
$restructuringCash = @(105d,55d,25d,10d,5d,5d,8d,5d,3d,0d)
$legacyRunoff = @(74d,72d,68d,62d,58d,53d,48d,44d,40d,36d)
$advanceMix = @(0d,0d,0.10d,0.20d,0.28d,0.22d,0.12d,0.08d,0d,0d)
$turns = @{
    A=@{
        Legacy=@(1.05d,1.10d,1.12d,1.14d,1.17d,1.14d,1.10d,1.15d,1.18d,1.20d)
        Existing=@(1.20d,1.29d,1.35d,1.42d,1.48d,1.51d,1.50d,1.63d,1.77d,1.81d)
        Launch=@(0.17d,0.40d,0.90d,1.80d,2.75d,3.20d,3.40d,4.20d,4.90d,5.15d)
        Partner=@(1.03d,1.01d,1.01d,1.00d,1.00d,0.97d,0.95d,0.98d,1.00d,1.01d)
        Rnd=0.069d; Sg=0.074d; CostShift=0d; Scale=1d; FixedShift=0d; InterestShift=0d; CapexShift=0d
        Dso=@(160d,151d,145d,142d,140d,142d,148d,143d,140d,140d)
        Dio=@(220d,217d,214d,210d,209d,215d,223d,216d,212d,210d)
        Dpo=@(108d,109d,110d,112d,115d,111d,107d,111d,114d,115d)
        OtherWc=@(-0.144d,-0.128d,-0.11d,-0.103d,-0.10d,-0.096d,-0.091d,-0.096d,-0.10d,-0.104d)
        Cure=@(175d,225d,400d,100d,0d,0d,0d,0d,0d,0d)
        DebtFloor=1850d; NewFunding=0d; TerminalLoan=1d
    }
    B=@{
        Legacy=@(1.06d,1.11d,1.13d,1.15d,1.18d,1.15d,1.11d,1.16d,1.19d,1.21d)
        Existing=@(1.22d,1.38d,1.50d,1.61d,1.73d,1.77d,1.77d,1.91d,1.99d,2.03d)
        Launch=@(0.25d,0.85d,2.6d,6.4d,12.0d,13.7d,14.7d,17.1d,19.0d,19.8d)
        Partner=@(1.03d,1.02d,1.03d,1.02d,1.02d,0.99d,0.96d,0.99d,1.02d,1.03d)
        Rnd=0.080d; Sg=0.078d; CostShift=-0.003d; Scale=1d; FixedShift=20d; InterestShift=-0.004d; CapexShift=0.005d
        Dso=@(160d,153d,149d,147d,146d,149d,152d,148d,145d,144d)
        Dio=@(224d,223d,221d,218d,215d,222d,229d,223d,219d,215d)
        Dpo=@(108d,109d,111d,113d,115d,112d,108d,112d,115d,116d)
        OtherWc=@(-0.142d,-0.128d,-0.113d,-0.105d,-0.101d,-0.097d,-0.091d,-0.096d,-0.10d,-0.104d)
        Cure=@(175d,205d,265d,50d,0d,0d,0d,0d,0d,0d)
        DebtFloor=1800d; NewFunding=0.25d; TerminalLoan=1d
    }
    C=@{
        Legacy=@(0.94d,0.85d,0.78d,0.73d,0.71d,0.68d,0.65d,0.69d,0.705d,0.72d)
        Existing=@(1.05d,1.06d,1.08d,1.10d,1.11d,1.09d,1.07d,1.13d,1.18d,1.19d)
        Launch=@(0.10d,0.16d,0.23d,0.28d,0.40d,0.44d,0.45d,0.62d,0.75d,0.80d)
        Partner=@(0.95d,0.88d,0.83d,0.80d,0.78d,0.75d,0.72d,0.75d,0.79d,0.80d)
        Rnd=0.061d; Sg=0.073d; CostShift=0.008d; Scale=0.85d; FixedShift=-39d; InterestShift=0.009d; CapexShift=-0.002d
        Dso=@(158d,147d,139d,132d,126d,130d,136d,130d,126d,125d)
        Dio=@(218d,211d,205d,202d,198d,205d,212d,204d,199d,198d)
        Dpo=@(102d,103d,105d,108d,109d,105d,102d,106d,108d,109d)
        OtherWc=@(-0.136d,-0.119d,-0.105d,-0.095d,-0.086d,-0.080d,-0.075d,-0.081d,-0.087d,-0.093d)
        Cure=@(425d,800d,700d,350d,100d,0d,0d,0d,0d,0d)
        DebtFloor=1050d; NewFunding=0d; TerminalLoan=1d
    }
}

# Bounds are independently anchored in the initial assumption memo.
$ranges = [ordered]@{
    LegacyCostChange = @(-0.035d, 0.035d)
    ProtectedCostChange = @(-0.035d, 0.04d)
    GrowthCostChange = @(-0.045d, 0.06d)
    CorePriceChange = @(-0.09d, 0.065d)
    LaunchDemand = @(0.60d, 1.35d)
    WorkingCapitalDays = @(-28d, 32d)
    CapitalSpend = @(0.76d, 1.28d)
    LegacyCash = @(0.73d, 1.40d)
    CostSavings = @(70d, 165d)
    FinancingCost = @(0.061d, 0.091d)
    Tax = @(0.215d, 0.29d)
    TaxCredits = @(35d, 160d)
    Growth = @(0.0175d, 0.033d)
    IndiaCash = @(112d, 185d)
    StineCash = @(55d, 114d)
    StineLeaseCash = @(5d, 13d)
    DebtSweep = @(0.35d, 0.75d)
    PartnerPriceChange = @(-0.11d, 0.05d)
    OtherLongTermReinvestment = @(0.004d, 0.015d)
    CycleDepth = @(0.80d, 1.24d)
    TerminalCycleCost = @(0.005d, 0.019d)
    OpeningCoupon = @(0.064d, 0.074d)
    Q4Fcf = @(-61.1d, 138.9d)
    DomesticMinimum = @(230d, 345d)
    EnvironmentAnnual = @(30d, 48d)
    DistressEbitda = @(300d, 580d)
    DistressMultiple = @(5d, 8d)
    DistressCash = @(200d, 600d)
    DistressClaims = @(350d, 750d)
}
function Get-OperatingYears($u, $scenario) {
    $partial = ($u.Q4TotalDays - $u.Q4CompleteDays) / $u.Q4TotalDays
    $weight = ($u.Q4TotalDays - $u.Q4CompleteDays) / 365d
    for ($i = 0; $i -lt 10; $i++) {
        $cycle = 1d - ((1d - $channelCycle[$i]) * $u.CycleDepth)
        $ramp = [decimal]($i + 1) / 10d
        $legacyP = $legacyPrice[$i] * (1d + $u.CorePriceChange * $ramp)
        $partnerP = $partnerPrice[$i] * (1d + $u.PartnerPriceChange * $ramp)
        $legacyUnits = $reference.Legacy * $scenario.Legacy[$i] * $cycle
        $existingUnits = $reference.Existing * $scenario.Existing[$i] * $cycle
        $partnerUnits = $reference.Partner * $scenario.Partner[$i] * $cycle
        $launchUnits = $reference.Launch * $scenario.Launch[$i] * $cycle * $u.LaunchDemand
        $legacy = $legacyUnits * $legacyP
        $existing = $existingUnits * $existingPrice[$i]
        $partner = $partnerUnits * $partnerP
        $launch = $launchUnits * $launchPrice[$i]
        $revenue = $legacy + $existing + $partner + $launch
        $variableCost = $legacyUnits * ($legacyUnitCost[$i] + $u.LegacyCostChange * $ramp + $scenario.CostShift)
        $variableCost += $existingUnits * ($existingUnitCost[$i] + $u.ProtectedCostChange * $ramp)
        $variableCost += $partnerUnits * $partnerUnitCost[$i]
        $variableCost += $launchUnits * ($launchUnitCost[$i] + $u.GrowthCostChange * $ramp)
        $scaleTransition = [decimal][math]::Max(0d,0.8d - 0.25d * $i)
        $scale = $scenario.Scale + (1d - $scenario.Scale) * $scaleTransition
        $cycleCostBlend = [decimal][math]::Max(0d,($i - 7d) / 2d)
        $factory = $manufacturingFixed[$i] * $scale + $scenario.FixedShift - $u.CostSavings * $costPlanCapture[$i] + $u.StineLeaseCash
        $factory += $revenue * $u.TerminalCycleCost * $cycleCostBlend
        $cogs = $variableCost + $factory
        $sga = $sgFixed[$i] * $scale + $scenario.Sg * $revenue
        $rnd = $scenario.Rnd * $revenue
        $sbc = 24d * (0.8d + 0.2d * $revenue / 3500d) * (1d + 0.025d * $i)
        $environment = $u.EnvironmentAnnual * (1d + 0.015d * $i)
        $da = $daRatio[$i] * $revenue
        $capexShift = $scenario.CapexShift
        if ($scenario.Scale -lt 0.9d) { $capexShift -= 0.008d * $cycleCostBlend }
        $capex = ($capexRatio[$i] + $capexShift) * $revenue * $u.CapitalSpend
        $ebit = $revenue - $cogs - $sga - $rnd - $sbc - $environment
        # D&A is embedded in factory and overhead. The stub uses the quarterly run-rate evidence.
        if ($i -eq 0) {
            $legacy = $legacy * (1d - $weight) + $guidanceStub.Legacy * $partial
            $existing = $existing * (1d - $weight) + $guidanceStub.Existing * $partial
            $partner = $partner * (1d - $weight) + $guidanceStub.Partner * $partial
            $launch = $launch * (1d - $weight) + $guidanceStub.Launch * $partial
            $revenue = $legacy + $existing + $partner + $launch
            $sga = $sga * (1d - $weight) + 170d * $partial
            $rnd = $rnd * (1d - $weight) + 64d * $partial
            $sbc = $sbc * (1d - $weight) + 6d * $partial
            $environment = $environment * (1d - $weight) + 10d * $partial
            $ebit = $ebit * (1d - $weight) + ($u.Q4AdjustedEbitda - $u.Q4Da - 10d) * $partial
            $cogs = $revenue - $sga - $rnd - $sbc - $environment - $ebit
            $da = $da * (1d - $weight) + $u.Q4Da * $partial
            $capex = $capex * (1d - $weight) + $u.Q4Capex * $partial
        }
        $receivable = $revenue * ($scenario.Dso[$i] + $u.WorkingCapitalDays * $ramp) / 365d
        $inventory = $cogs * $scenario.Dio[$i] / 365d
        $payable = $cogs * $scenario.Dpo[$i] / 365d
        $otherWc = $revenue * $scenario.OtherWc[$i]
        [pscustomobject]@{
            Year=$i+1; Legacy=$legacy; Existing=$existing; Partner=$partner; Launch=$launch; Revenue=$revenue
            Cogs=$cogs; Variable=$variableCost; Factory=$factory; Sga=$sga; Rd=$rnd; Sbc=$sbc
            Env=$environment; Ebit=$ebit; Margin=$ebit/$revenue; Ebitda=$ebit+$da; Da=$da; Capex=$capex
            Ar=$receivable; Inv=$inventory; Ap=$payable; OtherWc=$otherWc; Wc=$receivable+$inventory-$payable+$otherWc
        }
    }
}
function Get-Value($u, [string]$id, [decimal]$rateDelta=0d, [string]$version='Base') {
    $rate = $u.Treasury + $u.Premium + $rateDelta
    $growth = $u.Growth
    $debtShare = $u.DebtSep / ($u.DebtSep + $u.EquitySep)
    $reportedCashChange = $u.Q4Fcf * $u.Q4CompleteDays / $u.Q4TotalDays - $u.OctoberDividend
    $openCash = $u.CashSep + $reportedCashChange
    $excess = [decimal][math]::Max(0d, $openCash - $u.ForeignCashSep - $u.DomesticMinimum)
    $reserve = $openCash - $excess
    if ($id -eq 'D') {
        $recoveryAssets = $u.DistressEbitda * $u.DistressMultiple + $u.DistressCash + $u.IndiaCash + $u.StineCash
        $surplus = $recoveryAssets - $u.DebtSep - $u.DistressClaims
        $factor = (1d + $rate) * (1d + $rate)
        $raw = $surplus / $factor / $u.Shares
        return [pscustomobject]@{ ID=$id; Raw=$raw; Value=[decimal][math]::Max(0d,$raw); RecoverableAssets=$recoveryAssets; Claims=$u.DebtSep+$u.DistressClaims; Rows=@() }
    }
    $scenario = $turns[$id]
    $forecast = @(Get-OperatingYears $u $scenario)
    $debt = $u.DebtSep
    $capital = $u.PpeSep + $u.IntangiblesSep
    $held = $u.HeldForSale
    $wc = $u.CoreWcSep - $u.Q4OrganicCoreWcRelease * $u.Q4CompleteDays / $u.Q4TotalDays
    $baseOtherNet = $u.DebtSep + $u.EquitySep - $u.CashSep - $u.CoreWcSep - $capital - $held
    $otherNet = $baseOtherNet
    $advance = $u.AdvanceCorteva
    $creditRemaining = $u.TaxCredits
    $discount = 1d
    $pv = 0d
    $yearRows = @()
    $annualRate = $u.FinancingCost + $scenario.InterestShift
    $priorRevenue = 3434.8d
    $minorityNet = 3d
    for ($i=0; $i -lt 10; $i++) {
        $y = $forecast[$i]
        $pre = $forecast[4]
        if ($version -eq 'NoFade' -and $i -ge 5) {
            $y.Ebit = $y.Revenue * $pre.Ebit / $pre.Revenue
            $y.Margin = $y.Ebit / $y.Revenue
            $y.Da = $y.Revenue * $pre.Da / $pre.Revenue
            $y.Capex = $y.Revenue * $pre.Capex / $pre.Revenue
            $y.Wc = $y.Revenue * $pre.Wc / $pre.Revenue
        }
        $interest = $debt * $annualRate
        if ($i -eq 0) { $interest = $debt * $u.OpeningCoupon }
        $taxable = $y.Ebit - $interest
        $grossTax = [decimal][math]::Max(0d,$taxable) * $u.Tax
        # No immediate loss benefit. Credits are cash amounts and cease by the end of 2034.
        $taxCredit = 0d
        if ($i -le 7) {
            $taxCredit = [decimal][math]::Min($creditRemaining, $grossTax * 0.45d)
        }
        $creditRemaining -= $taxCredit
        $tax = $grossTax - $taxCredit
        $ni = $taxable - $tax - $minorityNet
        $wcChange = $y.Wc - $wc
        $growthOutlay = $u.OtherLongTermReinvestment * $y.Revenue
        if ($id -eq 'C' -and $i -ge 8) { $growthOutlay *= 1d - ($i - 7d) / 3d }
        $transition = $restructuringCash[$i] * $scenario.Scale
        $legacyClaims = $legacyRunoff[$i] * $u.LegacyCash
        $deliveryRecognition = $advanceMix[$i] * $u.AdvanceCorteva
        $proceeds = 0d
        if ($i -eq 0) {
            $proceeds = $u.IndiaCash+$u.StineCash
            $transition = $transition * (350d/365d) + $u.Q4Restructuring * (($u.Q4TotalDays-$u.Q4CompleteDays)/$u.Q4TotalDays)
        }
        if ($id -eq 'C') {
            $slowAdvanceMix = @(0d,0d,0d,0.05d,0.10d,0.15d,0.20d,0.20d,0.15d,0.15d)
            $deliveryRecognition = $slowAdvanceMix[$i] * $u.AdvanceCorteva
        }
        $otherInvestment = $growthOutlay + $transition + $legacyClaims + $deliveryRecognition - $proceeds
        $netInvestment = $y.Capex - $y.Da + $wcChange + $otherInvestment
        $priorCapital = $capital
        $capital += $y.Capex - $y.Da + $growthOutlay
        $debtBefore = $debt
        $preDebtFlow = $ni - $netInvestment
        $cashSweep = $u.DebtSweep * [decimal][math]::Max(0d,$preDebtFlow - $proceeds)
        $repay = [decimal][math]::Min([decimal][math]::Max(0d,$debt - $scenario.DebtFloor), $proceeds + [decimal][math]::Max($scenario.Cure[$i],$cashSweep))
        $borrow = 0d
        if ($version -ne 'NoBorrow' -and $i -ge 2 -and $i -le 5) {
            $eligible = [decimal][math]::Max(0d,$y.Capex - $y.Da + $wcChange + $growthOutlay)
            $borrow = [decimal][math]::Min(75d,$scenario.NewFunding * $eligible)
        }
        $netBorrow = $borrow - $repay
        $debt += $netBorrow
        $ownerFlow = $ni - $netInvestment + $netBorrow
        $discount *= 1d + $rate
        $periodPv = $ownerFlow / $discount
        $pv += $periodPv
        $disposed = 0d
        if ($i -eq 0) {
            $disposed = $held
            $held = 0d
        }
        $advance -= $deliveryRecognition
        # Retained net positions grow with the contractual advance settlement and legacy reserve cash payments.
        # Noncapitalized restructuring is an expense in the modeled book roll, kept below normalized earnings.
        $otherNet += $legacyClaims + $deliveryRecognition
        $assetsNet = $reserve + $y.Wc + $capital + $otherNet + $held
        $equity = $assetsNet - $debt
        $gainOnSale = $proceeds - $disposed
        $bookIncome = $ni - $transition + $gainOnSale
        $openEquity = $reserve + $wc + $priorCapital + ($otherNet - $legacyClaims - $deliveryRecognition) + $held + $disposed - $debtBefore
        $balanceCheck = $equity - ($openEquity + $bookIncome - $ownerFlow)
        if ([math]::Abs($balanceCheck) -gt 0.00001d) { throw "Balance sheet rollback failed for $id P$($i+1): $balanceCheck" }
        $yearRows += [pscustomobject]@{
            ID=$id; Period=$i+1; Legacy=$y.Legacy; Existing=$y.Existing; Partner=$y.Partner; Launch=$y.Launch; Revenue=$y.Revenue
            Growth=$y.Revenue/$priorRevenue-1d; Cogs=$y.Cogs; Sga=$y.Sga; Rd=$y.Rd; Sbc=$y.Sbc; Environmental=$y.Env
            Ebit=$y.Ebit; Margin=$y.Margin; Ebitda=$y.Ebit+$y.Da; Interest=$interest; Tax=$tax; Credit=$taxCredit
            NI=$ni; DA=$y.Da; Capex=$y.Capex; WCInvestment=$wcChange; OtherInvestment=$otherInvestment
            NetBorrowing=$netBorrow; OwnerCF=$ownerFlow; Pv=$periodPv
            Ar=$y.Ar; Inventory=$y.Inv; Payables=$y.Ap; OtherCore=$y.OtherWc; WC=$y.Wc; Capital=$capital
            OtherNet=$otherNet; Held=$held; Cash=$reserve; NetAssets=$assetsNet; Debt=$debt; Equity=$equity
            DebtOpening=$debtBefore; LoanDraw=$borrow; PrincipalRepay=$repay; Claims=$legacyClaims; Restructure=$transition
            AdvanceConsumed=$deliveryRecognition; DeferredAdvance=$advance; SaleProceeds=$proceeds; GrowthOutlay=$growthOutlay
        }
        $wc = $y.Wc
        $priorRevenue = $y.Revenue
    }
    $last = $yearRows[-1]
    $terminalRevenue = $last.Revenue * (1d + $growth)
    $terminalEbit = $terminalRevenue * $last.Margin
    $terminalNopat = $terminalEbit * (1d - $u.Tax)
    $terminalInterest = $debt * $annualRate
    $terminalTax = [decimal][math]::Max(0d, $terminalEbit - $terminalInterest) * $u.Tax
    $terminalNi = $terminalEbit - $terminalInterest - $terminalTax - $minorityNet * (1d+$growth)
    $terminalInvestment = $growth / $rate * $terminalNopat
    $terminalBorrow = $debtShare * $terminalInvestment
    if ($version -eq 'NoBorrow') { $terminalBorrow = 0d }
    $terminalOther = $terminalInvestment - ($last.Capex - $last.Da)*(1d+$growth) - $last.WC*$growth
    $terminalCashFlow = $terminalNi - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalCashFlow / ($rate - $growth)
    $pvt = $terminalValue / $discount
    $rawValue = ($pv + $pvt + $excess) / $u.Shares
    [pscustomobject]@{
        ID=$id; Value=[decimal][math]::Max(0d,$rawValue); Raw=$rawValue; Rows=$yearRows
        PvExplicit=$pv; PvTerminal=$pvt; TerminalValue=$terminalValue; R=$rate; Growth=$growth
        TerminalSales=$terminalRevenue; TerminalEbit=$terminalEbit; TerminalNopat=$terminalNopat
        TerminalInterest=$terminalInterest; TerminalTax=$terminalTax; TerminalNi=$terminalNi; TerminalInvestment=$terminalInvestment
        TerminalBorrow=$terminalBorrow; TerminalCashFlow=$terminalCashFlow; TerminalCapex=$last.Capex*(1d+$growth)
        TerminalDa=$last.Da*(1d+$growth); TerminalWcInvestment=$last.WC*$growth; TerminalOther=$terminalOther
        TerminalReinvestPct=$growth/$rate; Excess=$excess; DebtShare=$debtShare; OpeningCash=$openCash
        OpeningWc=($u.CoreWcSep-$u.Q4OrganicCoreWcRelease*$u.Q4CompleteDays/$u.Q4TotalDays)
        OpeningOther=$baseOtherNet
    }
}
function Get-Weighted($outcomes) {
    $total=0d
    foreach ($outcome in $outcomes) { $total += $probabilities[$outcome.ID] * $outcome.Value }
    return $total
}
if ([decimal]::Round(100d/(1.1d*1.1d),6) -ne 82.644628d) { throw 'Discount test failed' }
$ids = @('A','B','C','D')
$base = @(foreach ($id in $ids) { Get-Value $inputs $id })
$weighted = Get-Weighted $base
$sensitivity = foreach ($id in $ids) {
    [pscustomobject]@{
        ID=$id
        LowRate=(Get-Value $inputs $id (-0.01d)).Value
        HighRate=(Get-Value $inputs $id (0.01d)).Value
        NoBorrow=(Get-Value $inputs $id (0d) 'NoBorrow').Value
        NoFade=(Get-Value $inputs $id (0d) 'NoFade').Value
    }
}
$evidence = foreach ($entry in $ranges.GetEnumerator()) {
    $lo = $inputs.Clone()
    $hi = $inputs.Clone()
    $lo[$entry.Key] = $entry.Value[0]
    $hi[$entry.Key] = $entry.Value[1]
    $lowValue = Get-Weighted @(foreach ($id in $ids) { Get-Value $lo $id })
    $highValue = Get-Weighted @(foreach ($id in $ids) { Get-Value $hi $id })
    [pscustomobject]@{
        Input=$entry.Key; Base=$inputs[$entry.Key]; Lower=$entry.Value[0]; Upper=$entry.Value[1]
        AtLower=$lowValue; AtUpper=$highValue; Span=[decimal][math]::Abs($highValue-$lowValue)
    }
}
'Weighted equity value per share: {0:N4}' -f $weighted
$base | Select-Object ID,Value,Raw,PvExplicit,PvTerminal,TerminalNi,TerminalInvestment,TerminalBorrow,TerminalCashFlow | Format-Table
foreach ($outcome in $base) {
    if ($outcome.ID -eq 'D') { continue }
    'Outcome {0}' -f $outcome.ID
    $outcome.Rows | Select-Object Period,@{N='Revenue';E={[decimal]::Round($_.Revenue)}},@{N='Margin';E={'{0:P1}' -f $_.Margin}},@{N='EBITDA';E={[decimal]::Round($_.Ebitda)}},@{N='OwnerCF';E={[decimal]::Round($_.OwnerCF)}},@{N='Debt';E={[decimal]::Round($_.Debt)}} | Format-Table
}
$sensitivity | Format-Table
$evidence | Sort-Object Span -Descending | Format-Table
if ($Export) {
    $dir = $PSScriptRoot
    $base | Select-Object * -ExcludeProperty Rows | Export-Csv (Join-Path $dir '02-model-values.csv') -NoTypeInformation
    $base.Rows | Export-Csv (Join-Path $dir '02-model-schedules.csv') -NoTypeInformation
    $sensitivity | Export-Csv (Join-Path $dir '02-model-sensitivities.csv') -NoTypeInformation
    $evidence | Sort-Object Span -Descending | Export-Csv (Join-Path $dir '02-model-evidence.csv') -NoTypeInformation
}




