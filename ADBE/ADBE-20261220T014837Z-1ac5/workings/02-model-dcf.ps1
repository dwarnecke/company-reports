$ErrorActionPreference = 'Stop'
# USD billions, millions of diluted shares, percentage points in scenario tables.
$valuationDate = [datetime]'2026-12-19'
$treasury = [decimal]0.0498
$erp = [decimal]0.0462
$g = 0.035
$shares = 385.0
$initialInterest = 0.260
$unavailableCash = 0.0
$cashChangeToValuation = 0.0
$extraWeek = 0.520
$forecastYears = 10
$taxStart = 0.205
$taxMature = 0.22
$creditUse = @(0.045,0.030,0.015,0.010,0,0,0,0,0,0)
$growthCapitalRamp = @(0,0,0.05,0.10,0.20,0.35,0.50,0.65,0.82,1.00)
$fy27Start = [datetime]'2026-11-28'
$fy28Start = [datetime]'2027-12-04'
$fy27Q1Days = 98
$fy28Q1Days = 91
$extraWeekDays = 7
$historicalGroups = @(11.89, 7.49, 6.39, 0.872)
$groups = @('Creative','Productivity','CXO','Other')
$q1Share = @(0.250,0.248,0.242,0.268)
$receivableWeights = @(0.65,0.70,1.85,1.30)
$billingWeights = @(0.95,0.80,1.45,0.40)
$commissionWeights = @(0.65,0.80,1.85,0.25)
$contractSpendRate = 0.0115
$openingPpeDepRate = 0.128
$openingIntangAmortRate = 0.21
$openingCommissionAmortRate = 0.35
$growthAssetAmortRate = 0.12
$statements = @{
    TotalCash=4.726; ShortInvestments=1.221; MinimumCash=1.100; AR=2.381
    CurrentPrepaids=1.657; CurrentCommission=0.300; AP=0.518; Accrued=3.098
    DeferredRevenue=7.452; CurrentTax=0.053; LongTax=0.597; DeferredTaxAsset=1.839
    PPE=1.862; AcquiredIntangibles=0.954; Goodwill=14.273; LeaseAsset=0.337; LeaseDebt=0.451
    OtherAssets=1.751; LongCommission=0.550; OtherLiabilities=0.579
    Debt=6.092; TotalEquity=12.161
}
$noteMaturities = @(0,1.350,0.800,0.750,2.000,0,0,0,0.750,0.500,0)
$notePar = 6.150
# FY27 changes are regular-calendar volume, price/mix, paid consumption (percentage points).
# Acquired comparable revenue contributes separately to FY27 CXO.
# Later inputs in V, P and U are each growth contributions at P2, P5, P8 and P10.
# Cost columns C,P,X,O,RD,SM,GA,SBC,capex,prepayment factor,AR factor use P1,P3,P5,P10.
$cases = [ordered]@{
    A = @{
        Name='Workflow Renewal'; Prob=[decimal]0.45; Size=@(37,51); R=0.19; Rate=0.0575; Acquired=0.160
        FYV=@(-1.5,4.5,4.8,-6); FYP=@(-0.6,1.0,0.9,0); FYU=@(0.3,1.0,0.8,0)
        V=@(@(1.5,4.4,3.3,2.7),@(6.0,5.9,4.8,3.4),@(7.1,6.7,4.8,3.2),@(-6,-4,-2,1.5))
        P=@(@(0.7,1.5,1.5,1.4),@(1.8,1.6,1.3,1.1),@(1.7,1.6,1.3,1.1),@(0,0,0,0))
        U=@(@(0.3,1.1,1.0,0.7),@(1.2,1.5,1.2,0.9),@(1.4,1.7,1.4,0.9),@(0,0,0,0))
        Cost=@(@(8.0,8.8,8.7,8.2),@(5.9,6.4,6.3,6.0),@(19.7,20.4,20.1,19.4),@(61,61,60,59),@(15.5,15.9,15.4,14.5),@(23.8,24.0,23.2,22.0),@(5.0,4.9,4.7,4.5),@(8.55,8.5,8.2,7.7),@(0.95,1.0,1.05,1.0),@(99,98,98,98),@(101,103,104,104))
        Shock=@(0,0,0,0,0,0,0,0,0,0)
    }
    B = @{
        Name='Agentic Expansion'; Prob=[decimal]0.20; Size=@(45,73); R=0.25; Rate=0.0560; Acquired=0.160
        FYV=@(-0.5,5.8,5.5,-5); FYP=@(0.0,1.2,1.1,0); FYU=@(1.4,1.7,1.8,0)
        V=@(@(4.1,7.0,5.7,3.0),@(6.4,7.0,5.9,3.2),@(8.9,9.4,7.0,3.1),@(-5,-3,0,2.5))
        P=@(@(1.2,1.9,1.7,1.2),@(1.7,1.9,1.7,1.2),@(1.9,2.2,1.9,1.3),@(0,0,0,0))
        U=@(@(3.3,4.9,3.6,1.2),@(2.7,3.9,2.9,1.0),@(3.0,5.2,4.0,1.0),@(0,0,0,0))
        Cost=@(@(8.9,12.1,12.3,10.5),@(6.5,8.1,8.6,7.6),@(20.2,22.8,23.2,20.8),@(61,62,61,59),@(15.9,17.0,16.4,15.0),@(23.7,23.5,22.7,22.0),@(5.0,4.85,4.6,4.4),@(8.6,8.5,8.2,7.9),@(1.1,1.45,1.55,1.25),@(98,94,91,93),@(102,106,110,109))
        Shock=@(0,0,0,0,0,0,0,0,0,0)
    }
    C = @{
        Name='Creative Substitution'; Prob=[decimal]0.20; Size=@(29,36); R=0.135; Rate=0.0650; Acquired=0.160
        FYV=@(-4.7,4.1,4.7,-8); FYP=@(-0.9,1.0,0.8,0); FYU=@(0.2,0.9,0.6,0)
        V=@(@(-7.5,-3.5,0.7,2.1),@(5.5,5.2,3.9,3.1),@(6.6,5.5,4.4,3.1),@(-9,-7,-4,0))
        P=@(@(-1.6,-0.7,0.4,0.7),@(1.3,1.3,1.1,0.9),@(1.2,1.1,1.1,1.0),@(0,0,0,0))
        U=@(@(0.1,0.2,0.3,0.3),@(1.1,1.3,1.0,0.8),@(1.2,1.2,1.0,0.9),@(0,0,0,0))
        Cost=@(@(8.7,12.8,12.3,10.6),@(6.1,7.0,7.1,7.0),@(19.9,21.3,21.3,20.5),@(63,65,65,62),@(15.7,17.4,16.8,15.7),@(24.3,27.4,26.5,25.0),@(5.1,6.2,5.9,5.3),@(8.65,9.3,9.1,8.6),@(0.92,0.88,0.9,1.0),@(97,88,86,89),@(103,109,111,108))
        Shock=@(0,0,0,0,0,0,0,0,0,0)
    }
    D = @{
        Name='Suite Consolidation'; Prob=[decimal]0.10; Size=@(31,38); R=0.16; Rate=0.0625; Acquired=0.160
        FYV=@(-1.5,3.5,2.2,-6); FYP=@(-0.55,0.75,0.5,0); FYU=@(0.3,0.65,0.3,0)
        V=@(@(1.9,4.3,3.4,2.8),@(3.1,2.9,3.2,2.6),@(-2.6,-2.6,0.4,1.6),@(-7,-5,-1,1))
        P=@(@(0.9,1.3,1.4,1.2),@(0.2,0.35,0.6,0.7),@(-1.6,-1.3,0.3,0.6),@(0,0,0,0))
        U=@(@(0.4,0.9,0.8,0.7),@(0.3,0.4,0.6,0.7),@(0.35,0.45,0.55,0.6),@(0,0,0,0))
        Cost=@(@(8.1,9.1,9.0,8.4),@(6.1,8.4,8.5,7.7),@(20.5,29.5,29,26.6),@(62,64,64,61),@(15.5,16.0,15.7,15.0),@(24.2,26.8,26.0,26.0),@(5.1,5.8,5.6,5.2),@(8.65,9.0,8.9,8.6),@(0.95,0.97,0.98,1.0),@(97,88,85,86),@(103,113,114,110))
        Shock=@(0,0,0,0,0,0,0,0,0,0)
    }
    E = @{
        Name='Rights Constraint'; Prob=[decimal]0.04; Size=@(33,44); R=0.17; Rate=0.0640; Acquired=0.160
        FYV=@(-1.6,4.4,4.5,-6); FYP=@(-0.6,0.9,0.8,0); FYU=@(0.15,0.75,0.4,0)
        V=@(@(-2.7,3.2,3.3,2.6),@(4.7,5.3,4.6,3.5),@(3.6,5.4,5.2,3.4),@(-7,-5,-2,1))
        P=@(@(-0.8,0.8,1.0,1.0),@(0.8,1.1,1.1,1.0),@(0.4,1.0,1.0,0.9),@(0,0,0,0))
        U=@(@(-0.8,0.5,0.9,0.8),@(0.2,0.8,1.0,0.7),@(-0.7,0.8,1.2,0.8),@(0,0,0,0))
        Cost=@(@(8.4,13.5,12.2,10.1),@(6.1,7.9,7.5,6.6),@(20.1,23.7,22.4,21.1),@(61,62,61,59),@(15.6,17.5,16.4,15.8),@(23.9,24.6,24.1,23.2),@(5.0,5.4,5.1,4.8),@(8.6,8.9,8.5,8.1),@(0.97,1.14,1.10,1.03),@(98,92,93,96),@(102,107,106,105))
        Shock=@(0,0.36,0.55,0.25,0.12,0,0,0,0,0)
    }
}
$recovery = @{ Name='Forced Restructuring'; Prob=[decimal]0.01; Period=5; TransferableCash=0.50; EBITDA=1.40; Multiple=6.0; Debt=6.15; ContractAndOtherClaims=4.70; ProcessCosts=0.65 }

function Sum($values) {
    ($values | Measure-Object -Sum).Sum
}
function Dot($a,$b) {
    $value = 0.0
    for ($i=0; $i -lt $a.Count; $i++) { $value += $a[$i] * $b[$i] }
    $value
}
function Interpolate($period,$points,$values) {
    for ($i=1; $i -lt $points.Count; $i++) {
        if ($period -le $points[$i]) {
            $weight = ($period - $points[$i-1]) / ($points[$i] - $points[$i-1])
            return $values[$i-1] + $weight * ($values[$i] - $values[$i-1])
        }
    }
    $values[-1]
}
function RevenueDrivers($case,$p) {
    for ($i=0; $i -lt $groups.Count; $i++) {
        $values = foreach ($driver in @('V','P','U')) {
            Interpolate $p @(2,5,8,10) $case[$driver][$i]
        }
        (Sum $values) / 100
    }
}
function Get-Revenue($case) {
    $fy27Normal = @(
        for ($i=0; $i -lt $groups.Count; $i++) {
            $historicalGroups[$i] * (1 + ($case.FYV[$i]+$case.FYP[$i]+$case.FYU[$i])/100)
        }
    )
    $fy27Normal[2] += $case.Acquired
    $y2Drivers = @(RevenueDrivers $case 2)
    $fy27WithExtra = @()
    $q127 = @()
    $q128 = @()
    $startStub = @()
    $endStub = @()
    for ($i=0; $i -lt $groups.Count; $i++) {
        $extra = $extraWeek * $fy27Normal[$i] / (Sum $fy27Normal)
        $fy27WithExtra += $fy27Normal[$i] + $extra
        $q127 += ($fy27Normal[$i]*$q1Share[$i] + $extra)
        $q128 += $fy27Normal[$i] * (1+$y2Drivers[$i]) * $q1Share[$i]
        $normalQ127 = $q127[$i] - $extra
        $startStub += $normalQ127 * ($valuationDate.AddDays(1)-$fy27Start).Days / ($fy27Q1Days-$extraWeekDays)
        $endStub += $q128[$i] * ($valuationDate.AddYears(1).AddDays(1)-$fy28Start).Days / $fy28Q1Days
    }
    $year = @(
        for ($i=0; $i -lt $groups.Count; $i++) { $fy27WithExtra[$i]-$startStub[$i]+$endStub[$i] }
    )
    [pscustomobject]@{ Period=1; Revenue=$year; FY27=Sum $fy27WithExtra; Q127=Sum $q127; Q128=Sum $q128; Excluded=Sum $startStub; Added=Sum $endStub }
    $year = $fy27Normal
    for ($p=2; $p -le $forecastYears; $p++) {
        $drivers = @(RevenueDrivers $case $p)
        $year = @(
            for ($i=0; $i -lt $groups.Count; $i++) { $year[$i] * (1 + $drivers[$i]) }
        )
        [pscustomobject]@{ Period=$p; Revenue=$year }
    }
}
function Get-Capital($balance) {
    $balance.OpCash + $balance.AR + $balance.Prepaids - $balance.AP - $balance.Accrued - $balance.Deferred +
        $balance.PPE + $balance.Intangibles + $balance.Commission + $balance.GrowthAsset + $balance.FixedNet + $balance.TaxNet
}
function Get-WC($balance) {
    $balance.OpCash + $balance.AR + $balance.Prepaids - $balance.AP - $balance.Accrued - $balance.Deferred + $balance.TaxNet
}

$discountRate = $treasury + $erp
$excess = $statements.TotalCash + $statements.ShortInvestments + $cashChangeToValuation - $statements.MinimumCash - $unavailableCash
$opening = @{
    OpCash=$statements.MinimumCash; AR=$statements.AR; Prepaids=$statements.CurrentPrepaids-$statements.CurrentCommission
    AP=$statements.AP; Accrued=$statements.Accrued; Deferred=$statements.DeferredRevenue
    PPE=$statements.PPE; Intangibles=$statements.AcquiredIntangibles; Commission=$statements.CurrentCommission+$statements.LongCommission
    GrowthAsset=0; TaxNet=$statements.DeferredTaxAsset-$statements.CurrentTax-$statements.LongTax
    FixedNet=$statements.Goodwill+$statements.LeaseAsset-$statements.LeaseDebt+$statements.OtherAssets-$statements.LongCommission-$statements.OtherLiabilities
    Debt=$statements.Debt; Equity=$statements.TotalEquity-($statements.TotalCash+$statements.ShortInvestments-$statements.MinimumCash)
}
$capital0 = Get-Capital $opening
$leverage = $opening.Debt / $capital0
$initialLegacyRate = $initialInterest / $opening.Debt
$baseRevenue = Sum $historicalGroups
if ([math]::Abs($capital0 - $opening.Debt - $opening.Equity) -gt 1e-8) { throw 'Opening operating balance sheet does not tie.' }

function Get-Forecast($case,[double]$r,[bool]$noBorrow,$baseForecast,$peak) {
    $open = $opening
    $previousRevenue = $baseRevenue
    $legacy = $opening.Debt
    $fundingShare = $leverage
    if ($noBorrow) { $fundingShare = 0 }
    $rows = foreach ($sales in @(Get-Revenue $case)) {
        $p = $sales.Period
        $groupSales = $sales.Revenue
        $rev = Sum $groupSales
        $ratios = @($case.Cost | ForEach-Object { (Interpolate $p @(1,3,5,10) $_)/100 })
        $groupDirect = @(
            for ($i=0; $i -lt 4; $i++) { $groupSales[$i]*$ratios[$i] }
        )
        $grossCost = Sum $groupDirect
        $rd = $rev*$ratios[4]; $sm = $rev*$ratios[5]; $ga = $rev*$ratios[6]; $sbc = $rev*$ratios[7]
        $shock = $case.Shock[$p-1]
        $ebit = $rev-$grossCost-$rd-$sm-$ga-$sbc-$shock
        $capex = $rev*$ratios[8]
        $dep = $open.PPE*$openingPpeDepRate
        $intAmort = $open.Intangibles*$openingIntangAmortRate
        $commAmort = $open.Commission*$openingCommissionAmortRate
        $growthAmort = $open.GrowthAsset*$growthAssetAmortRate
        $newComm = $contractSpendRate * $baseRevenue * (Dot $groupSales $commissionWeights) / (Dot $historicalGroups $commissionWeights)
        $close = @{
            OpCash=$opening.OpCash*$rev/$baseRevenue
            AR=$opening.AR*(Dot $groupSales $receivableWeights)/(Dot $historicalGroups $receivableWeights)*$ratios[10]
            Prepaids=$opening.Prepaids*$rev/$baseRevenue
            AP=$opening.AP*$rev/$baseRevenue; Accrued=$opening.Accrued*$rev/$baseRevenue
            Deferred=$opening.Deferred*(Dot $groupSales $billingWeights)/(Dot $historicalGroups $billingWeights)*$ratios[9]
            FixedNet=$open.FixedNet; TaxNet=$open.TaxNet-$creditUse[$p-1]
        }
        if ($null -ne $peak -and $p -gt $peak.Period) {
            $scale = $rev/$peak.Revenue
            $ebit = $peak.EBIT*$scale
            $capex = $peak.Capex*$scale
            $dep = $peak.Dep*$scale
            $intAmort = [math]::Min($open.Intangibles,$peak.IntAmort*$scale)
            $commAmort = $peak.CommAmort*$scale
            # Keep the total D&A ratio exact if separately identified intangibles run out.
            $growthAmort = $peak.DA*$scale-$dep-$intAmort-$commAmort
            foreach ($line in @('OpCash','AR','Prepaids','AP','Accrued','Deferred')) { $close[$line] = $peak.Balance[$line]*$scale }
        }
        $da = $dep+$intAmort+$commAmort+$growthAmort
        $wc = (Get-WC $close)-(Get-WC $open)
        $tax = Interpolate $p @(1,5,10) @($taxStart,0.215,$taxMature)
        $nopat = $ebit*(1-$tax)
        $regular = $capex-$da+$wc+$newComm
        $growthSpend = [math]::Max(0.0,($g*$nopat/$case.R-$regular)*$growthCapitalRamp[$p-1])
        if ($null -ne $baseForecast) { $growthSpend = $baseForecast.Rows[$p-1].GrowthSpend }
        $other = $newComm + $growthSpend
        $investment = $capex-$da+$wc+$other
        $borrow = $leverage*$investment
        if ($noBorrow) { $borrow = [math]::Min(0.0,$borrow) }
        $borrow = [math]::Max(-$open.Debt,$borrow)
        $interest = $legacy*$initialLegacyRate + ($open.Debt-$legacy)*$case.Rate
        $pretax = $ebit-$interest
        $taxExpense = $pretax*$tax
        $ni = $pretax-$taxExpense
        $owner = $ni-$investment+$borrow
        $close.PPE = $open.PPE+$capex-$dep
        $close.Intangibles = $open.Intangibles-$intAmort
        $close.Commission = $open.Commission+$newComm-$commAmort
        $close.GrowthAsset = $open.GrowthAsset+$growthSpend-$growthAmort
        $close.Debt = $open.Debt+$borrow
        $close.Equity = $open.Equity+$ni-$owner
        $workingAssets = $close.OpCash+$close.AR+$close.Prepaids
        $workingLiabs = $close.AP+$close.Accrued+$close.Deferred
        $capital = Get-Capital $close
        $tie = $capital-$close.Debt-$close.Equity
        if ([math]::Abs($tie) -gt 1e-8) { throw "Balance failed in $($case.Name), period $p." }
        if ([math]::Abs(($capital-(Get-Capital $open))-$investment) -gt 1e-8) { throw 'Net investment does not roll.' }
        $legacy = [math]::Min($close.Debt,[math]::Max(0.0,$legacy-$opening.Debt*$noteMaturities[$p]/$notePar))
        $margin = $ebit/$rev
        [pscustomobject]@{
            Period=$p; Date=$valuationDate.AddYears($p).ToString('yyyy-MM-dd'); Revenue=$rev; Growth=$rev/$previousRevenue-1
            Creative=$groupSales[0]; Productivity=$groupSales[1]; CXO=$groupSales[2]; OtherRevenue=$groupSales[3]
            DirectC=$groupDirect[0]; DirectP=$groupDirect[1]; DirectX=$groupDirect[2]; DirectO=$groupDirect[3]
            GrossCost=$grossCost; RD=$rd; SM=$sm; GA=$ga; SBC=$sbc; Rights=$shock; EBIT=$ebit; Margin=$margin
            InitialDebt=$open.Debt; Interest=$interest; TaxRate=$tax; Tax=$taxExpense; CashTax=$taxExpense-$creditUse[$p-1]
            Earn=$ni; Capex=$capex; DA=$da; Dep=$dep; IntAmort=$intAmort; CommAmort=$commAmort; GrowthAmort=$growthAmort
            WC=$wc; OtherInvestment=$other; NewCommission=$newComm; GrowthSpend=$growthSpend; NetInvestment=$investment
            Borrow=$borrow; Owner=$owner; PV=$owner/[math]::Pow(1+$r,$p); Capital=$capital
            WorkAssets=$workingAssets; WorkLiabs=$workingLiabs; Balance=$close; Debt=$close.Debt; Equity=$close.Equity; Tie=$tie
            FY27=$sales.FY27; Q127=$sales.Q127; Q128=$sales.Q128; Excluded=$sales.Excluded; Added=$sales.Added; LegacyClose=$legacy
        }
        $open=$close
        $previousRevenue=$rev
    }
    $last = $rows[-1]
    $terminalRevenue = $last.Revenue*(1+$g)
    $terminalEBIT = $terminalRevenue*$last.Margin
    $terminalTax = $last.TaxRate
    $terminalNOPAT = $terminalEBIT*(1-$terminalTax)
    $terminalInvestment = $g/$case.R*$terminalNOPAT
    $terminalBorrow = $fundingShare*$terminalInvestment
    $terminalInterest = $last.LegacyClose*$initialLegacyRate + ($last.Debt-$last.LegacyClose)*$case.Rate
    $terminalEarn = ($terminalEBIT-$terminalInterest)*(1-$terminalTax)
    $terminalOwner = $terminalEarn-$terminalInvestment+$terminalBorrow
    $terminalValue = $terminalOwner/($r-$g)
    $terminalPV = $terminalValue/[math]::Pow(1+$r,$forecastYears)
    $cashFlowPV = Sum $rows.PV
    $equity = $cashFlowPV+$terminalPV+$excess
    $terminalCapex = $last.Capex*(1+$g)
    $terminalDA = $last.DA*(1+$g)
    $steadyWorkingCapital = (Get-WC $last.Balance) - $last.Balance.TaxNet
    $terminalWC = $steadyWorkingCapital*$g
    $terminalOther = $terminalInvestment-$terminalCapex+$terminalDA-$terminalWC
    [pscustomobject]@{
        Rows=$rows; CashFlowPV=$cashFlowPV; TerminalPV=$terminalPV; TerminalValue=$terminalValue; Equity=$equity; Value=1000*$equity/$shares
        TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEBIT; TerminalInterest=$terminalInterest; TerminalNOPAT=$terminalNOPAT
        TerminalEarn=$terminalEarn; TerminalCapex=$terminalCapex; TerminalDA=$terminalDA; TerminalWC=$terminalWC; TerminalOther=$terminalOther
        TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrow; TerminalOwner=$terminalOwner; Reinvest=$g/$case.R
    }
}

$results = [ordered]@{}
$base = [ordered]@{}
$weighted = 0.0
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $run = Get-Forecast $case $discountRate $false $null $null
    $base[$id] = $run
    $peak = $run.Rows | Sort-Object @{Expression='Margin';Descending=$true},'Period' | Select-Object -First 1
    $low = Get-Forecast $case ($discountRate-[decimal]0.01) $false $null $null
    $high = Get-Forecast $case ($discountRate+[decimal]0.01) $false $null $null
    $unborrowed = Get-Forecast $case $discountRate $true $run $null
    $frozen = Get-Forecast $case $discountRate $false $run $peak
    $results[$id] = [pscustomobject]@{ ID=$id; Name=$case.Name; Prob=$case.Prob; Base=$run.Value; LowerR=$low.Value; HigherR=$high.Value; NoBorrow=$unborrowed.Value; Peak=$frozen.Value; PeakPeriod=$peak.Period }
    $weighted += [double]$case.Prob*$run.Value
    for ($i=0; $i -lt $case.Size.Count; $i++) {
        $period = @(5,10)[$i]
        if ([math]::Abs($run.Rows[$period-1].Revenue/$case.Size[$i]-1) -gt 0.25) { throw 'Forecast size comparison exceeds 25 percent.' }
    }
    if ([math]::Abs($run.Rows[-1].Growth-$g) -gt 0.02) { throw 'Terminal growth has not converged.' }
}
$rawRecovery = $recovery.TransferableCash+$recovery.EBITDA*$recovery.Multiple-$recovery.Debt-$recovery.ContractAndOtherClaims-$recovery.ProcessCosts
$recoveryUnfloored = 1000*$rawRecovery/[math]::Pow(1+$discountRate,$recovery.Period)/$shares
$recoveryBase = [math]::Max(0.0,$recoveryUnfloored)
$results.F = [pscustomobject]@{ID='F';Name=$recovery.Name;Prob=$recovery.Prob;Base=$recoveryBase;LowerR=0;HigherR=0;NoBorrow=0;Peak=0;PeakPeriod='n/a'}
$weighted += [double]$recovery.Prob*$recoveryBase
if ((Sum $results.Values.Prob) -ne 1) { throw 'Probabilities do not sum to one.' }

'r={0:F4}; Treasury={1:F4}; ERP={2:F4}; opening invested capital={3:F3}; debt share={4:G12}; shares={5:F0}; excess={6:F3}; g={7:F4}' -f $discountRate,$treasury,$erp,$capital0,$leverage,$shares,$excess,$g
foreach ($id in $base.Keys) {
    $run = $base[$id]
    $first = $run.Rows[0]
    $last = $run.Rows[-1]
    '{0}: FY27 = {1:F3}; Q1FY27 = {2:F3}; Q1FY28 = {3:F3}; subtract stub {4:F3}; add stub {5:F3}; P5 revenue {6:F3}; P10 revenue {7:F3}' -f $id,$first.FY27,$first.Q127,$first.Q128,$first.Excluded,$first.Added,$run.Rows[4].Revenue,$last.Revenue
    '  Terminal sales {0:F3}; EBIT {1:F3}; NOPAT {2:F3}; interest {3:F3}; NI {4:F3}; capex {5:F3}; D&A {6:F3}; WC {7:F3}; other {8:F3}; net investment {9:F3}; net borrow {10:F3}; owner CF {11:F3}; terminal value {12:F3}; cash flow PV {13:F3}; terminal PV {14:F3}; equity PV {15:F3}' -f $run.TerminalRevenue,$run.TerminalEBIT,$run.TerminalNOPAT,$run.TerminalInterest,$run.TerminalEarn,$run.TerminalCapex,$run.TerminalDA,$run.TerminalWC,$run.TerminalOther,$run.TerminalInvestment,$run.TerminalBorrow,$run.TerminalOwner,$run.TerminalValue,$run.CashFlowPV,$run.TerminalPV,$run.Equity
}
$results.Values | Format-Table -Property * -AutoSize | Out-String -Width 200 | Write-Output
'F: raw residual at event {0:F3}; unfloored PV/share {1:F2}; floored PV/share {2:F2}' -f $rawRecovery,$recoveryUnfloored,$recoveryBase
'Weighted model value per share {0:F2}' -f $weighted

# Persist detailed inputs/outputs and compact Markdown schedules for later parts.
$allRows = foreach ($id in $base.Keys) {
    foreach ($row in $base[$id].Rows) {
        $flat = [ordered]@{ID=$id}
        foreach ($item in $row.PSObject.Properties) {
            if ($item.Name -ne 'Balance') { $flat[$item.Name] = $item.Value }
        }
        foreach ($component in $row.Balance.Keys) { $flat['BS_'+$component] = $row.Balance[$component] }
        [pscustomobject]$flat
    }
}
$allRows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-schedules.csv')
$results.Values | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-values.csv')

$markdown = foreach ($id in $base.Keys) {
    $run = $base[$id]
    '### ' + $id + ' · ' + $cases[$id].Name
    ''
    '| P | Creativity | Productivity | CXO | Other sales | Revenue | Growth % | Direct cost | R&D | S&M | G&A | SBC | Rights | EBIT | Margin % |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($z in $run.Rows) {
        '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F1} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} | {12:F2} | {13:F2} | {14:F1} |' -f $z.Period,$z.Creative,$z.Productivity,$z.CXO,$z.OtherRevenue,$z.Revenue,(100*$z.Growth),$z.GrossCost,$z.RD,$z.SM,$z.GA,$z.SBC,$z.Rights,$z.EBIT,(100*$z.Margin)
    }
    ''
    '| P | Interest | Tax | Net income | Capex | D&A | WC investment | Other reinvestment | Net investment | Net borrowing | Owner cash | PV |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($z in $run.Rows) {
        '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} |' -f $z.Period,$z.Interest,$z.Tax,$z.Earn,$z.Capex,$z.DA,$z.WC,$z.OtherInvestment,$z.NetInvestment,$z.Borrow,$z.Owner,$z.PV
    }
    ''
    '| P | Operating WC assets | Operating WC liabilities | PP&E | Intangibles and commissions | Growth assets | Tax net | Fixed net | Invested capital | Debt | Operating equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($z in $run.Rows) {
        '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} |' -f $z.Period,$z.WorkAssets,$z.WorkLiabs,$z.Balance.PPE,($z.Balance.Intangibles+$z.Balance.Commission),$z.Balance.GrowthAsset,$z.Balance.TaxNet,$z.Balance.FixedNet,$z.Capital,$z.Debt,$z.Equity
    }
    ''
}
$markdown | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-schedules.md')
