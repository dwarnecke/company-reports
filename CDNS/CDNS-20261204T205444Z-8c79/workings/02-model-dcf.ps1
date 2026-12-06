param(
    [switch] $Full,
    [switch] $Rank,
    [switch] $Initial,
    [switch] $Export,
    [string] $Assumption,
    [decimal] $AssumptionValue
)

$ErrorActionPreference = 'Stop'
$valuationDate = [datetime]'2026-12-04'
$treasury10 = 0.0508d
$erp = 0.0462d
$r = $treasury10 + $erp
$shares = 275.909d
$baseSettings = @{
    Growth = 0.035d; CorePrice = 0.000d; ResearchCost = 0.000d
    TerminalReturn = 0.000d; OtherInvestment = 1.00d; CashTax = 0.260d
    SbcCost = 0.000d; HardwareCost = 1.00d; Receivables = 0.000d
    Capex = 0.000d; Refinance = 0.055d; ForeignReserve = 0.075d
    PaidAgent = 1.00d; ResidualAmortizationYears = 4d
    CoreSeats = 0d; IpDesignWins = 0d; SystemSeats = 0d; CommercialExpense = 0d; CycleDepth = 1d; DeferredCoverage = 0d
}
# Subsequent evidence can change the final setting, retaining the original run.
$finalChanges = @{ SbcCost = 0.003d }
$ranges = [ordered]@{
    Growth = @(0.0275d, 0.040d)
    CorePrice = @(-0.014d, 0.012d)
    ResearchCost = @(-0.020d, 0.025d)
    TerminalReturn = @(-0.030d, 0.040d)
    OtherInvestment = @(0.65d, 1.55d)
    CashTax = @(0.230d, 0.290d)
    SbcCost = @(-0.013d, 0.016d)
    HardwareCost = @(0.80d, 1.25d)
    Receivables = @(-0.025d, 0.030d)
    Capex = @(-0.008d, 0.009d)
    Refinance = @(0.0475d, 0.068d)
    ForeignReserve = @(0.000d, 0.220d)
    PaidAgent = @(0.45d, 1.50d)
    ResidualAmortizationYears = @(3d, 7d)
    CoreSeats = @(-0.006d, 0.005d)
    IpDesignWins = @(-0.020d, 0.018d)
    SystemSeats = @(-0.018d, 0.020d)
    CommercialExpense = @(-0.010d, 0.012d)
    CycleDepth = @(0.65d, 1.18d)
    DeferredCoverage = @(-0.035d, 0.025d)
}

# USD billions, Cadence FY26 Q3 10-Q and October CFO commentary.
$sep = @{
    Cash = 1.452020d; CarryingDebt = 2.633242d; Principal = 2.650d; Equity = 6.875251d
    Receivable = 1.171491d; Inventory = 0.448824d; Prepaids = 0.331922d
    Payable = 0.805365d; DeferredRevenue = 1.150533d
    Ppe = 0.603189d; Intangible = 1.792006d; Goodwill = 4.926955d
    Marketable = 0.091193d; Private = 0.145037d
    NineMonthSales = 4.691982d; NineMonthCfo = 1.414436d
}
$quarter = @{
    Sales = 1.710d; Margin = 0.305d; Interest = 0.0325d; Tax = 0.27d
    Capex = 0.065d; Dep = 0.036d; Amort = 0.078406d; Sbc = 0.1368d
    FullYearCfo = 2.0d; Buybacks = 0.400d
}
$minimumCashRatio = 0.047d
$minimumOpeningCash = 0.300d
$privateRealizable = 0.50d
$elapsedQuarter = 65d / 92d
$futureQuarter = 27d / 92d
$fourthQuarterShare = 0.267d
$calendar26 = $sep.NineMonthSales + $quarter.Sales
$startingCore = $calendar26 * 0.69d
$startingIp = $calendar26 * 0.15d
$startingSystem = $calendar26 * 0.16d
$hardwareShareOfCore = 0.18d
$royaltyShareOfIp = 0.13d
$serviceShareOfSystem = 0.15d
$newIntangibleUsefulLife = 8
$filedAmortization = @(0.294327d, 0.286974d, 0.261410d, 0.216778d, 0.194034d)
$filedAmortizationAfterFive = 0.460077d
$capitalizedShareOfOther = 0.60d
$depRate = 0.20d
$credits = @(0.028d, 0.022d, 0.012d)
# Shared cycle effects in P3 and P4, before scenario-specific seat/win inputs.
$cycle = @{
    Core = @(0d, 0d, 0.060d, 0.095d, 0d, 0d, 0d, 0d, 0d, 0d)
    Hardware = @(0d, 0d, 0.100d, 0.190d, 0d, 0d, 0d, 0d, 0d, 0d)
    Ip = @(0d, 0d, 0.060d, 0.105d, 0d, 0d, 0d, 0d, 0d, 0d)
    System = @(0d, 0d, 0.030d, 0.065d, 0d, 0d, 0d, 0d, 0d, 0d)
}
# Rates below are percentage points. Core adds new paid seats and expansions
# on prior software capacity before churn. Hardware is shipments, IP is new
# license design wins, and System adds paid capacity before churn.
$cases = [ordered]@{
    A = @{
        Name='Qualified Flow'; P=0.55d; Years=20; Fade=10; R=0.160d; RefSpread=0d
        Size5=10.5d; Size10=15.5d
        Core=@(14,15,15,15,17,13,12,11,10,9); Hardware=@(16,15,15,15,20,11,10,9,8,7)
        Ip=@(15,15,15,14,18,13,12,11,10,9); System=@(19,20,18,18,22,17,16,15,14,13)
        Renew=@(96,95); Price=@(2.8d,1.5d,2.5d,2.5d)
        RnD=@(27.0d,26.1d,25.9d); Sell=@(11.4d,10.8d,10.8d); Ga=@(4.7d,4.1d,4.1d)
        Sbc=@(8.7d,8.3d,8.0d); Capex=@(3.6d,3.6d,3.7d)
        Other=@(2.7d,3.3d,3.5d); CashCosts=@(3.5d,45.0d,7.0d,13.0d)
        CashCycle=@(0d,0d,0.7d,1.6d,0.4d); Wc=@(17.5d,45d,4.9d,12.0d,7.5d,0.45d)
        TerminalGrowth=3.8d
    }
    B = @{
        Name='Paid System Platform'; P=0.20d; Years=20; Fade=10; R=0.180d; RefSpread=0d
        Size5=13.0d; Size10=22.0d
        Core=@(16,18,19,20,24,21,18,16,14,13); Hardware=@(19,19,22,23,29,17,15,13,11,10)
        Ip=@(18,20,21,20,25,18,16,14,13,12); System=@(23,26,27,29,31,24,22,20,18,16)
        Renew=@(97,96); Price=@(3.0d,2d,3.1d,3d)
        RnD=@(27.9d,26.6d,25.5d); Sell=@(11.5d,10.9d,10.4d); Ga=@(4.7d,4.0d,3.8d)
        Sbc=@(9.0d,8.6d,8.1d); Capex=@(4.4d,4.9d,4.3d)
        Other=@(3.3d,4.5d,4.3d); CashCosts=@(5.2d,44.0d,7.5d,14.0d)
        CashCycle=@(0d,0d,0.8d,1.5d,0.4d); Wc=@(17.8d,47d,5.0d,12.1d,8.0d,0.48d)
        TerminalGrowth=4.0d
    }
    C = @{
        Name='Portable Toolchain'; P=0.10d; Years=10; Fade=6; R=0d; RefSpread=0.007d
        Size5=7.9d; Size10=10.5d
        Core=@(14,12,10,10,12,10,10,9,9,8); Hardware=@(15,12,9,9,14,9,8,7,6,5)
        Ip=@(15,13,10,10,14,11,10,9,8,8); System=@(19,17,16,16,19,16,15,14,13,12)
        Renew=@(94,94); Price=@(1.2d,0d,0.7d,1.4d)
        RnD=@(28.2d,29.0d,29.2d); Sell=@(11.5d,11.8d,11.6d); Ga=@(4.9d,4.8d,4.6d)
        Sbc=@(8.8d,8.5d,8.2d); Capex=@(3.5d,3.4d,3.4d)
        Other=@(2.4d,2.7d,2.7d); CashCosts=@(5d,48.0d,8.5d,14.0d)
        CashCycle=@(0d,0.4d,1.1d,2.2d,0.8d); Wc=@(18d,46d,5.0d,12.1d,7.2d,0.42d)
        TerminalGrowth=4.7d
    }
    D = @{
        Name='China Separation'; P=0.09d; Years=10; Fade=6; R=0.150d; RefSpread=0.005d
        Size5=9.2d; Size10=13.4d
        Core=@(14,16,15,15,17,14,12,11,10,9); Hardware=@(16,16,15,16,20,11,10,8,7,6)
        Ip=@(15,16,14,13,17,13,11,10,9,8); System=@(19,19,18,18,21,17,16,15,14,13)
        Renew=@(96,95); Price=@(2.5d,1.3d,2.0d,2.2d)
        RnD=@(28.0d,27.3d,27.0d); Sell=@(11.9d,11.2d,11.1d); Ga=@(5.0d,4.6d,4.6d)
        Sbc=@(8.8d,8.2d,8.0d); Capex=@(3.5d,3.6d,3.7d)
        Other=@(2.7d,3.1d,3.3d); CashCosts=@(4d,46.5d,7.5d,13.5d)
        CashCycle=@(0.8d,0.7d,0.9d,1.7d,0.5d); Wc=@(17.0d,45d,4.8d,11.8d,7.4d,0.43d)
        TerminalGrowth=5.1d
    }
    F = @{
        Name='Rival Standard'; P=0.05d; Years=10; Fade=6; R=0.130d; RefSpread=0.006d
        Size5=8.8d; Size10=12.2d
        Core=@(14,13,13,12,14,11,10,9,9,8); Hardware=@(15,14,13,12,17,10,9,8,7,5)
        Ip=@(16,13,12,12,16,11,11,10,9,8); System=@(19,18,17,17,20,17,15,14,13,12)
        Renew=@(96,95); Price=@(1.9d,0.8d,1.6d,2.0d)
        RnD=@(28.0d,28.2d,27.8d); Sell=@(11.8d,11.6d,11.5d); Ga=@(4.8d,4.6d,4.5d)
        Sbc=@(8.8d,8.4d,8.2d); Capex=@(3.6d,3.6d,3.6d)
        Other=@(2.7d,3.2d,3.3d); CashCosts=@(4.2d,47.0d,8.0d,13.5d)
        CashCycle=@(0d,0.3d,1.0d,1.9d,0.7d); Wc=@(17.7d,45d,4.9d,12.0d,7.1d,0.44d)
        TerminalGrowth=4.9d
    }
}
$distress = @{
    Name='Balance Sheet Failure'; P=0.01d; Year=3; Cash=0.60d; MonetizedNwc=0.92d
    Ppe=0.25d; OperatingIpAndContracts=2.75d; TradeAndCure=0.90d
    LegalAndAdministration=0.40d; IncrementalPriorityClaims=1.30d
}

function Move-Linearly([decimal] $From, [decimal] $To, [decimal] $Fraction) {
    $From + ($To - $From) * $Fraction
}
function Get-PhaseRate([decimal[]] $Rates, [int] $Year, [int] $Fade, [int] $Final) {
    if ($Year -le $Fade) {
        return (Move-Linearly $Rates[0] $Rates[1] (([decimal]$Year-1)/($Fade-1))) / 100d
    }
    (Move-Linearly $Rates[1] $Rates[2] (([decimal]$Year-$Fade)/($Final-$Fade))) / 100d
}
function Get-Wc($Balance) {
    $Balance.OpCash + $Balance.Receivable + $Balance.Inventory + $Balance.Prepaids - $Balance.Payable - $Balance.DeferredRevenue
}
function Get-TaxRate([int] $Year, [decimal] $CashTax) {
    switch ($Year) {
        1 { $CashTax + 0.010d }
        2 { $CashTax + 0.005d }
        default { $CashTax }
    }
}
function Get-DebtRate([int] $Year, [decimal] $Refinance, [decimal] $Spread) {
    $refinancedFraction = if ($Year -eq 1) { 0d } elseif ($Year -lt 4) { 0.25d } elseif ($Year -lt 9) { 0.62d } else { 1d }
    Move-Linearly 0.047d ($Refinance + $Spread) $refinancedFraction
}
function Get-LegacyFiscalAmortization([int] $Index, [int] $TailYears) {
    if ($Index -lt $filedAmortization.Count) { return $filedAmortization[$Index] }
    if ($Index -lt $filedAmortization.Count + $TailYears) { return $filedAmortizationAfterFive / $TailYears }
    0d
}

function Get-Opening($Settings) {
    $q4Oc = $quarter.FullYearCfo - $sep.NineMonthCfo
    $q4Ni = ($quarter.Sales * $quarter.Margin - $quarter.Interest) * (1d - $quarter.Tax)
    $q4Wc = $q4Ni + $quarter.Dep + $quarter.Amort + $quarter.Sbc - $q4Oc
    $stubWc = $q4Wc * $elapsedQuarter
    $reportedCashRoll = ($q4Oc - $quarter.Capex - $quarter.Buybacks) * $elapsedQuarter
    $estimatedCash = $sep.Cash + $reportedCashRoll
    $latestOperatingCapital = $sep.Equity + $sep.CarryingDebt - ($sep.Cash - $minimumOpeningCash) - $sep.Marketable - $sep.Private
    $open = @{
        OpCash = $minimumOpeningCash; Cash = $estimatedCash; Debt = $sep.Principal
        Excess = $estimatedCash - $minimumOpeningCash - $Settings.ForeignReserve + $sep.Marketable + $sep.Private * $privateRealizable
        L = $sep.Principal / $latestOperatingCapital; LatestIC = $latestOperatingCapital
        Receivable = $sep.Receivable + $stubWc * 0.60d; Inventory = $sep.Inventory + $stubWc * 0.40d
        Prepaids = $sep.Prepaids; Payable = $sep.Payable; DeferredRevenue = $sep.DeferredRevenue
        Ppe = $sep.Ppe + ($quarter.Capex - $quarter.Dep) * $elapsedQuarter
        Intangible = $sep.Intangible - $quarter.Amort * $elapsedQuarter
        Goodwill = $sep.Goodwill; StubWC = $stubWc; StubCash = $reportedCashRoll
        Q4OC = $q4Oc; Q4NI = $q4Ni
    }
    $sepWc = Get-Wc @{ OpCash = $minimumOpeningCash; Receivable=$sep.Receivable; Inventory=$sep.Inventory; Prepaids=$sep.Prepaids; Payable=$sep.Payable; DeferredRevenue=$sep.DeferredRevenue }
    $open.NetOther = $latestOperatingCapital - $sepWc - $sep.Ppe - $sep.Intangible - $sep.Goodwill
    $open.Nwc = Get-Wc $open
    $open.Invested = $open.Nwc + $open.Ppe + $open.Intangible + $open.Goodwill + $open.NetOther
    $open.Equity = $open.Invested - $open.Debt
    $open
}

function Get-Case([string] $Id, $Settings, [decimal] $Rate, [bool] $NoNewDebt, [bool] $Freeze) {
    $case = $cases[$Id]
    $open = Get-Opening $Settings
    $last = $open
    $lending = if ($NoNewDebt) { 0d } else { $open.L }
    $return = if ($case.R -eq 0) { $Rate } else { $case.R + $Settings.TerminalReturn }
    $steadyReturn = if ($case.R -eq 0) { $r } else { $case.R + $Settings.TerminalReturn }
    $g = $Settings.Growth
    if ($Rate -le $g -or $return -le $g) { throw 'Terminal spread must be positive.' }
    $software = $startingCore * (1d - $hardwareShareOfCore)
    $hardware = $startingCore * $hardwareShareOfCore
    $license = $startingIp * (1d - $royaltyShareOfIp)
    $royalties = $startingIp * $royaltyShareOfIp
    $system = $startingSystem * (1d - $serviceShareOfSystem)
    $services = $startingSystem * $serviceShareOfSystem
    $priorIpWins = 0.16d
    $existingIntangible = $open.Intangible
    $vintages = [System.Collections.Generic.List[decimal]]::new()
    $rows = [System.Collections.Generic.List[object]]::new()
    $discount = 1d
    $pv = 0d
    $fullCycleCost = 0d
    foreach ($cost in $case.CashCycle) { $fullCycleCost += $cost / 1000d }

    for ($year = 1; $year -le $case.Years; $year++) {
        $prevTotals = @($software, $hardware, $license, $royalties, $system, $services)
        $index = $year - 1
        $fadeWeight = if ($year -le $case.Fade) { 0d } else { ([decimal]$year - $case.Fade) / ($case.Years - $case.Fade) }
        $corePrice = $case.Price[0]/100d + $Settings.CorePrice
        $paidIncrement = if ($Id -eq 'B') { 0.032d * ($Settings.PaidAgent-1d) } else { 0d }
        $reachPenalty = if ($Id -eq 'B' -and $year -ge 3 -and $year -le 10) { $case.ReachPenalty } else { 0d }
        $finalSalesGrowth = $case.TerminalGrowth/100d + ($g - $baseSettings.Growth)
        $loss = if ($Id -eq 'D' -and $year -le 3) { @(0.062d,0.040d,0.026d)[$index] } else { 0d }
        $exposure = if ($Id -eq 'F' -and $year -ge 2 -and $year -le 7) { 0.018d } else { 0d }
        if ($year -le 10) {
            $softwareGrowth = ($case.Renew[0]/100d + $case.Core[$index]/100d + $Settings.CoreSeats - $cycle.Core[$index]*$Settings.CycleDepth - $loss - $exposure + $paidIncrement - $reachPenalty) * (1d + $corePrice) - 1d
            $hardwareGrowth = (1d + $case.Hardware[$index]/100d - $cycle.Hardware[$index]*$Settings.CycleDepth - $loss*1.3d - $reachPenalty*1.20d) * (1d + $case.Price[1]/100d) - 1d
            $ipWins = $case.Ip[$index]/100d + $Settings.IpDesignWins - $cycle.Ip[$index]*$Settings.CycleDepth - $loss*1.35d - $exposure - $reachPenalty*0.80d
            $licenseGrowth = (1d + $ipWins) * (1d + $case.Price[2]/100d) - 1d
            $royaltyGrowth = (1d + $priorIpWins * 0.68d - $loss*0.40d) * 1.008d - 1d
            $systemGrowth = ($case.Renew[1]/100d + $case.System[$index]/100d + $Settings.SystemSeats - $cycle.System[$index]*$Settings.CycleDepth - $loss*0.28d - $exposure*0.40d + $paidIncrement*0.5d - $reachPenalty) * (1d + $case.Price[3]/100d) - 1d
            $serviceGrowth = $systemGrowth * 0.73d
            $priorIpWins = $ipWins
        }
        if (($case.Years -eq 10 -and $year -gt $case.Fade) -or $year -gt 10) {
            if ($case.Years -eq 10) {
                $salesFade = $fadeWeight * $fadeWeight
                $growthFrom = @($softwareGrowth,$hardwareGrowth,$licenseGrowth,$royaltyGrowth,$systemGrowth,$serviceGrowth)
            } else {
                $salesFade = ([decimal]$year - 10d) / ($case.Years - 10)
                $growthFrom = $year10Growth
            }
            $softwareGrowth = Move-Linearly $growthFrom[0] $finalSalesGrowth $salesFade
            $hardwareGrowth = Move-Linearly $growthFrom[1] ($finalSalesGrowth - 0.006d) $salesFade
            $licenseGrowth = Move-Linearly $growthFrom[2] ($finalSalesGrowth + 0.003d) $salesFade
            $royaltyGrowth = Move-Linearly $growthFrom[3] $finalSalesGrowth $salesFade
            $systemGrowth = Move-Linearly $growthFrom[4] ($finalSalesGrowth + 0.006d) $salesFade
            $serviceGrowth = Move-Linearly $growthFrom[5] ($finalSalesGrowth - 0.002d) $salesFade
        }
        if ($year -eq 10) { $year10Growth = @($softwareGrowth,$hardwareGrowth,$licenseGrowth,$royaltyGrowth,$systemGrowth,$serviceGrowth) }
        $software *= 1d + $softwareGrowth
        $hardware *= 1d + $hardwareGrowth
        $license *= 1d + $licenseGrowth
        $royalties *= 1d + $royaltyGrowth
        $system *= 1d + $systemGrowth
        $services *= 1d + $serviceGrowth
        if ($year -eq 1) {
            $total27 = $software + $hardware + $license + $royalties + $system + $services
            $trim = 1d - $fourthQuarterShare * $futureQuarter
            $stub = $quarter.Sales * $futureQuarter / $calendar26
            $software = $software * $trim + $prevTotals[0] * $stub
            $hardware = $hardware * $trim + $prevTotals[1] * $stub
            $license = $license * $trim + $prevTotals[2] * $stub
            $royalties = $royalties * $trim + $prevTotals[3] * $stub
            $system = $system * $trim + $prevTotals[4] * $stub
            $services = $services * $trim + $prevTotals[5] * $stub
        }
        $core = $software + $hardware
        $ip = $license + $royalties
        $sda = $system + $services
        $sales = $core + $ip + $sda
        $cycleCost = if ($year -le 5) { $case.CashCycle[$index]/100d*$Settings.CycleDepth } else { $fullCycleCost*$fadeWeight*$Settings.CycleDepth }
        $direct = ($software*$case.CashCosts[0] + $hardware*$case.CashCosts[1]*$Settings.HardwareCost + $ip*$case.CashCosts[2] + $system*$case.CashCosts[3] + $services*0.45d*100d) / 100d
        $research = $sales * ((Get-PhaseRate $case.RnD $year $case.Fade $case.Years) + $Settings.ResearchCost + $cycleCost*0.60d)
        $selling = $sales * ((Get-PhaseRate $case.Sell $year $case.Fade $case.Years) + $Settings.CommercialExpense + $cycleCost*0.25d)
        $admin = $sales * ((Get-PhaseRate $case.Ga $year $case.Fade $case.Years) + $cycleCost*0.15d)
        $sbc = $sales * ((Get-PhaseRate $case.Sbc $year $case.Fade $case.Years) + $Settings.SbcCost)
        $integration = $sales * (Move-Linearly 0.009d 0.004d ([decimal]($year-1)/($case.Years-1)))
        $capex = $sales * ((Get-PhaseRate $case.Capex $year $case.Fade $case.Years) + $Settings.Capex)
        $dep = $depRate * ($last.Ppe + $capex/2d)
        $priorDecemberAmort = if ($year -eq 1) { $quarter.Amort * $futureQuarter } else { (Get-LegacyFiscalAmortization ($index-1) $Settings.ResidualAmortizationYears) * 27d/365d }
        $currentFiscalAmort = Get-LegacyFiscalAmortization $index $Settings.ResidualAmortizationYears
        $legacyAmort = [math]::Min($existingIntangible, $priorDecemberAmort + $currentFiscalAmort*338d/365d)
        $amort = $legacyAmort
        foreach ($vintage in $vintages) { $amort += $vintage/$newIntangibleUsefulLife }

        $next = @{
            OpCash = $sales * $minimumCashRatio
            Receivable = $sales * ($case.Wc[0]/100d + $Settings.Receivables + $cycleCost*0.15d)
            Inventory = $hardware * ($case.Wc[1]/100d + $cycleCost*2d)
            Prepaids = $sales * $case.Wc[2]/100d
            Payable = ($sales * $case.Wc[3] + $hardware*$case.Wc[4]) / 100d
            DeferredRevenue = ($software + $system + $services) * ($case.Wc[5] * 0.57d + $Settings.DeferredCoverage)
        }
        if ($year -eq 1) {
            $stubWeight = $quarter.Sales * $futureQuarter/$sales
            $forwardCost = $direct + $research + $selling + $admin + $sbc + $integration + $dep + $amort
            $forwardCostWithStub = $forwardCost*(1d-$stubWeight) + $quarter.Sales*$futureQuarter*(1d-$quarter.Margin)
            # Allocate the Q4-versus-forward cost difference across the six
            # non-D&A cost groups, preserving modeled capital lives.
            $operatingCost = $forwardCost - $dep - $amort
            $stubCostScale = ($forwardCostWithStub - $dep - $amort) / $operatingCost
            $direct *= $stubCostScale
            $research *= $stubCostScale
            $selling *= $stubCostScale
            $admin *= $stubCostScale
            $sbc *= $stubCostScale
            $integration *= $stubCostScale
            # Partial convergence avoids assuming September collection
            # timing fully normalizes by the first dated year-end.
            foreach ($key in @('Receivable','Inventory','Prepaids','Payable','DeferredRevenue')) {
                $next[$key] = Move-Linearly ($open[$key]*$sales/$calendar26) $next[$key] 0.65d
            }
        }
        if ($Freeze -and $year -gt $case.Fade) {
            $prior = $rows[$case.Fade - 1]
            $scale = $sales/$prior.Sales
            $direct = $prior.Direct*$scale
            $research = $prior.RnD*$scale
            $selling = $prior.Sell*$scale
            $admin = $prior.Ga*$scale
            $sbc = $prior.Sbc*$scale
            $integration = $prior.Integration*$scale
            $capex = $prior.Capex*$scale
            $dep = $prior.Dep*$scale
            $amort = [math]::Min($last.Intangible, $prior.Amort*$scale)
            foreach ($key in @('OpCash','Receivable','Inventory','Prepaids','Payable','DeferredRevenue')) { $next[$key] = $prior.$key*$scale }
        }
        $da = $dep + $amort
        $next.Nwc = Get-Wc $next
        $wc = $next.Nwc - $last.Nwc
        $ebit = $sales - $direct - $research - $selling - $admin - $sbc - $integration - $da
        $taxRate = Get-TaxRate $year $Settings.CashTax
        $interest = $last.Debt * (Get-DebtRate $year $Settings.Refinance $case.RefSpread)
        $pretax = $ebit - $interest
        $credit = if ($year -le $credits.Count) { $credits[$index] } else { 0d }
        $tax = [math]::Max(0d, $pretax * $taxRate - $credit)
        $ni = $pretax - $tax
        $other = $sales * (Get-PhaseRate $case.Other $year $case.Fade $case.Years) * $Settings.OtherInvestment
        if ($year -gt $case.Years-3) {
            $step = ([decimal]$year-($case.Years-3))/3d
            $steadyNetInvestment = ($g / $steadyReturn) * $ebit * (1d - $taxRate)
            $steadyWc = $next.Nwc * $g/(1d+$g)
            $steadyOther = [math]::Max(0d, $steadyNetInvestment - $capex + $da - $steadyWc)
            $other = Move-Linearly $other $steadyOther $step
        }
        $investment = $capex - $da + $wc + $other
        $borrow = $lending * $investment
        $owner = $ni - $investment + $borrow
        $next.Ppe = $last.Ppe + $capex - $dep
        $next.Intangible = $last.Intangible + $other*$capitalizedShareOfOther - $amort
        $next.Goodwill = $last.Goodwill + $other*(1d-$capitalizedShareOfOther)
        $next.NetOther = $open.NetOther
        $next.Invested = $next.Nwc + $next.Ppe + $next.Intangible + $next.Goodwill + $next.NetOther
        $next.Debt = $last.Debt + $borrow
        $next.Equity = $last.Equity + $ni - $owner
        if ([math]::Abs($next.Invested-$next.Debt-$next.Equity) -gt 0.000000001d) { throw "Unbalanced $Id year $year." }
        if ($next.Intangible -lt 0d -or $next.Ppe -lt 0d) { throw "Negative capital in $Id year $year." }
        $discount *= 1d+$Rate
        $cashPv = $owner/$discount
        $pv += $cashPv
        $rows.Add([pscustomobject]@{
            Case=$Id; Year=$year; Date=$valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            Core=$core; Software=$software; Hardware=$hardware; Ip=$ip; License=$license; Royalty=$royalties
            Sda=$sda; SdaSoftware=$system; Services=$services; Sales=$sales; Ebit=$ebit; Margin=$ebit/$sales
            Direct=$direct; RnD=$research; Sell=$selling; Ga=$admin; Sbc=$sbc; Integration=$integration
            Interest=$interest; Tax=$tax; NetIncome=$ni; Dep=$dep; Amort=$amort; Da=$da; Capex=$capex
            Wc=$wc; Other=$other; Investment=$investment; Borrow=$borrow; Owner=$owner; Pv=$cashPv
            OpCash=$next.OpCash; Receivable=$next.Receivable; Inventory=$next.Inventory; Prepaids=$next.Prepaids
            Payable=$next.Payable; DeferredRevenue=$next.DeferredRevenue; Nwc=$next.Nwc; Ppe=$next.Ppe
            Intangible=$next.Intangible; Goodwill=$next.Goodwill; NetOther=$next.NetOther; Invested=$next.Invested
            Debt=$next.Debt; Equity=$next.Equity
        })
        $existingIntangible -= $legacyAmort
        $vintages.Add($other*$capitalizedShareOfOther)
        if ($vintages.Count -gt $newIntangibleUsefulLife) { $vintages.RemoveAt(0) }
        $last = $next
    }
    $lastYear = $rows[-1]
    $terminalEbit = $lastYear.Ebit * (1d+$g)
    $terminalInterest = $last.Debt * (Get-DebtRate ($case.Years+1) $Settings.Refinance $case.RefSpread)
    $terminalNopat = $terminalEbit * (1d-$Settings.CashTax)
    $terminalNi = ($terminalEbit-$terminalInterest)*(1d-$Settings.CashTax)
    $terminalInvestment = $g/$return*$terminalNopat
    $terminalDepreciation = $lastYear.Da*(1d+$g)
    $terminalCapex = $lastYear.Capex*(1d+$g)
    $terminalWc = $lastYear.Nwc*$g
    $terminalOther = $terminalInvestment - $terminalCapex + $terminalDepreciation - $terminalWc
    $terminalBorrow = $lending*$terminalInvestment
    $terminalOwner = $terminalNi - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalOwner / ($Rate-$g)
    $terminalPv = $terminalValue / $discount
    $raw = ($pv+$terminalPv+$open.Excess)*1000d/$shares
    [pscustomobject]@{
        Id=$Id; Name=$case.Name; P=$case.P; Rows=$rows.ToArray(); Open=$open; PeriodOneFiscal27=$total27; R=$return; Reinvest=$g/$return
        TerminalEbit=$terminalEbit; TerminalInterest=$terminalInterest; TerminalNopat=$terminalNopat
        TerminalNI=$terminalNi; TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrow
        TerminalDa=$terminalDepreciation; TerminalCapex=$terminalCapex; TerminalWc=$terminalWc; TerminalOther=$terminalOther
        TerminalSales=$lastYear.Sales*(1d+$g); TerminalOwner=$terminalOwner; TerminalValue=$terminalValue
        ExplicitPv=$pv; TerminalPv=$terminalPv; Raw=$raw; Value=[math]::Max(0d,$raw)
    }
}

function Get-Distress([decimal] $Rate) {
    $proceeds = $distress.Cash + $distress.MonetizedNwc + $distress.Ppe + $distress.OperatingIpAndContracts
    $claims = $sep.Principal + $distress.TradeAndCure + $distress.LegalAndAdministration + $distress.IncrementalPriorityClaims
    $discount = 1d
    for ($year=1; $year -le $distress.Year; $year++) { $discount *= 1d+$Rate }
    $raw = ($proceeds-$claims)/$discount*1000d/$shares
    [pscustomobject]@{ Id='E'; Name=$distress.Name; P=$distress.P; Raw=$raw; Value=[math]::Max(0d,$raw); Proceeds=$proceeds; Claims=$claims }
}
function Get-Weighted($Settings, [decimal] $Rate, [bool] $NoNewDebt, [bool] $Freeze) {
    $weighted = 0d
    foreach ($caseId in $cases.Keys) {
        $result = Get-Case $caseId $Settings $Rate $NoNewDebt $Freeze
        $weighted += $result.P * $result.Value
    }
    $distressed = Get-Distress $Rate
    $weighted + $distressed.P*$distressed.Value
}

if ((110d/(1d+0.10d)) -ne 100d -or (121d/((1d+0.10d)*(1d+0.10d))) -ne 100d -or (Get-Wc @{OpCash=1d; Receivable=2d; Inventory=3d; Prepaids=1d; Payable=3d; DeferredRevenue=1d}) -ne 3d) {
    throw 'Known decimal calculation failed.'
}
$probabilitySum = $distress.P
foreach ($case in $cases.Values) { $probabilitySum += $case.P }
if ($probabilitySum -ne 1d) { throw 'Probabilities must sum to one.' }
# Independent B build exceeded the research size tolerance. Solve for the
# reach of new paid programs once at baseline and retain it in perturbations.
$cases.B.ReachPenalty = 0d
$unconstrainedB = (Get-Case 'B' $baseSettings $r $false $false).Rows[9].Sales
$lowPenalty = 0d
$highPenalty = 0.15d
for ($check=0; $check -lt 25; $check++) {
    $cases.B.ReachPenalty = ($lowPenalty+$highPenalty)/2d
    $testB = Get-Case 'B' $baseSettings $r $false $false
    if ($testB.Rows[9].Sales -gt $cases.B.Size10) { $lowPenalty = $cases.B.ReachPenalty }
    else { $highPenalty = $cases.B.ReachPenalty }
}
'B SIZE CHECK: unconstrained P10={0:N3}; calibrated P10={1:N3}; paid reach adjustment={2:P3}' -f $unconstrainedB,$testB.Rows[9].Sales,$cases.B.ReachPenalty
$settings = $baseSettings.Clone()
if (-not $Initial) { foreach ($key in $finalChanges.Keys) { $settings[$key]=$finalChanges[$key] } }
if ($Assumption) {
    if (-not $settings.ContainsKey($Assumption)) { throw "Unknown assumption $Assumption." }
    $settings[$Assumption] = $AssumptionValue
}
$opening = Get-Opening $settings
'OPEN r={0:P2}; L={1:P5}; IC={2:N6}; cash={3:N6}; excess={4:N6}; stubCFO={5:N6}; stubWC={6:N6}; openingWC={7:N6}; PPE={8:N6}; intang={9:N6}; netOther={10:N6}; equity={11:N6}' -f $r,$opening.L,$opening.LatestIC,$opening.Cash,$opening.Excess,$opening.Q4OC,$opening.StubWC,$opening.Nwc,$opening.Ppe,$opening.Intangible,$opening.NetOther,$opening.Equity
if ($Rank) {
    $ranking = foreach ($key in $ranges.Keys) {
        $lo = $settings.Clone()
        $hi = $settings.Clone()
        $lo[$key] = $ranges[$key][0]
        $hi[$key] = $ranges[$key][1]
        $lowVal = Get-Weighted $lo $r $false $false
        $highVal = Get-Weighted $hi $r $false $false
        [pscustomobject]@{ Setting=$key; Low=$lo[$key]; High=$hi[$key]; ValueLow=$lowVal; ValueHigh=$highVal; Span=[math]::Abs($highVal-$lowVal) }
    }
    $ranking | Sort-Object Span -Descending | ForEach-Object { 'RANGE {0} {1} {2} {3:N2} {4:N2} {5:N2}' -f $_.Setting,$_.Low,$_.High,$_.ValueLow,$_.ValueHigh,$_.Span }
} else {
    $combinedRows = [System.Collections.Generic.List[object]]::new()
    $summaryRows = [System.Collections.Generic.List[object]]::new()
    $weighted = 0d
    foreach ($id in $cases.Keys) {
        $z = Get-Case $id $settings $r $false $false
        $minus = Get-Case $id $settings ($r-0.01d) $false $false
        $plus = Get-Case $id $settings ($r+0.01d) $false $false
        $noDebt = Get-Case $id $settings $r $true $false
        $noFade = Get-Case $id $settings $r $false $true
        $freezeReference = $z.Rows[$cases[$id].Fade-1]
        $freezeEnd = $noFade.Rows[-1]
        foreach ($ratio in @('Margin','Da','Capex','Nwc')) {
            $reference = if ($ratio -eq 'Margin') { $freezeReference.Margin } else { $freezeReference.$ratio/$freezeReference.Sales }
            $endRatio = if ($ratio -eq 'Margin') { $freezeEnd.Margin } else { $freezeEnd.$ratio/$freezeEnd.Sales }
            if ([math]::Abs($reference-$endRatio) -gt 0.000000001d) { throw "Pre-fade ratio $ratio did not hold for $id." }
        }
        $weighted += $z.P*$z.Value
        $p5 = $z.Rows[4]
        $p10 = $z.Rows[9]
        $end = $z.Rows[-1]
        $pPrior = $z.Rows[-2]
        'CASE {0}: P={1}; raw/share={2:N2}; explicitPV={3:N3}; terminalPV={4:N3}; FY27={5:N3}; P5={6:N3}; P10={7:N3}; final growth={8:P2}; R={9:P2}; NOPAT reinvested={10:P2}' -f $id,$z.P,$z.Raw,$z.ExplicitPv,$z.TerminalPv,$z.PeriodOneFiscal27,$p5.Sales,$p10.Sales,($end.Sales/$pPrior.Sales-1d),$z.R,$z.Reinvest
        'TERMINAL {0}: sales={1:N3}; EBIT={2:N3}; interest={3:N3}; NOPAT={4:N3}; NI={5:N3}; investment={6:N3}; borrow={7:N3}; owner={8:N3}; TV={9:N3}' -f $id,$z.TerminalSales,$z.TerminalEbit,$z.TerminalInterest,$z.TerminalNopat,$z.TerminalNI,$z.TerminalInvestment,$z.TerminalBorrow,$z.TerminalOwner,$z.TerminalValue
        'TERMINAL INVESTMENT {0}: D&A={1:N3}; capex={2:N3}; WC={3:N3}; other={4:N3}' -f $id,$z.TerminalDa,$z.TerminalCapex,$z.TerminalWc,$z.TerminalOther
        'SENS {0}: {1:N2} {2:N2} {3:N2} {4:N2}' -f $id,$minus.Value,$plus.Value,$noDebt.Value,$noFade.Value
        $summaryRows.Add([pscustomobject]@{Id=$id;Name=$z.Name;Probability=$z.P;Raw=$z.Raw;Value=$z.Value;ExplicitPv=$z.ExplicitPv;TerminalPv=$z.TerminalPv;R=$z.R;Reinvest=$z.Reinvest;Minus100=$minus.Value;Plus100=$plus.Value;NoNewDebt=$noDebt.Value;NoFade=$noFade.Value})
        foreach ($record in $z.Rows) {
            $combinedRows.Add($record)
            if ($Full) {
                '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:P1} | {6:N2} | {7:N2}/{8:N2}/{9:N2}/{10:N2} | {11:N2} | {12:N2} | {13:N2}/{14:N2}/{15:N2}/{16:N2} |' -f $record.Year,$record.Core,$record.Ip,$record.Sda,$record.Sales,$record.Margin,$record.NetIncome,$record.Da,$record.Capex,$record.Wc,$record.Other,$record.Borrow,$record.Owner,$record.Nwc,$record.Invested,$record.Debt,$record.Equity
            }
        }
    }
    $e = Get-Distress $r
    $weighted += $e.P*$e.Value
    $summaryRows.Add([pscustomobject]@{Id='E';Name=$e.Name;Probability=$e.P;Raw=$e.Raw;Value=$e.Value;ExplicitPv=0;TerminalPv=0;R=0;Reinvest=0;Minus100=0;Plus100=0;NoNewDebt=0;NoFade=0})
    'CASE E: proceeds={0:N3}; claims={1:N3}; raw/share={2:N2}; floor={3:N2}' -f $e.Proceeds,$e.Claims,$e.Raw,$e.Value
    'WEIGHTED: {0:N4}' -f $weighted
    foreach ($column in @('Minus100','Plus100','NoNewDebt','NoFade')) {
        $weightedSensitivity = 0d
        foreach ($summary in $summaryRows) { $weightedSensitivity += $summary.Probability*$summary.$column }
        'WEIGHTED {0}: {1:N4}' -f $column,$weightedSensitivity
    }
    if ($Export) {
        $combinedRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv') -NoTypeInformation
        $summaryRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv') -NoTypeInformation
    }
}
