# Independent refute-stage model. Only the input declarations below were transcribed from 03-model-dcf.ps1.
# The valuation, accounting roll-forward and terminal derivation are independently implemented.
# FMC model as of 2026-11-30. All money values are USD millions except per-share amounts.
# References and locations are in the Model report. Ratios expressed as percentage points
# in scenario arrays are divided by 100 when used. Array elements are periods 2 through 10.
param([switch] $VerifyPublished)

$treasury = [decimal] 0.0493
$erp = [decimal] 0.0441
$valuationDate = [datetime] '2026-11-30'
$shares = [decimal] 156.0
$rateShock = [decimal] 0.01

# FMC September 2026 10-Q balance sheet, Notes 3, 8, 9, 11 and October dividend.
$opening = @{
    Assets = [decimal] 7909.8; Debt = [decimal] 4177.7; Common = [decimal] -19.4
    Nci = [decimal] 28.9; Cash = [decimal] 735.8; ForeignCash = [decimal] 486.1
    DomesticOperatingCash = [decimal] 150; OctoberDividend = [decimal] 12.6
    DebtIssuanceCosts = [decimal] 43.7; SeniorDebtDiscount = [decimal] 1.3
    IndustrialBondDiscount = [decimal] .1
    TradeAssets = [decimal[]] @(1723.1, 1326.5)
    TradeLiabilities = [decimal[]] @(723.9, 67.8, 811.9, 51.6)
    ProductiveAssets = [decimal] 2487.8; IndiaNetAssets = [decimal] 282.6
    Environmental = [decimal] 679.1; Restructuring = [decimal] 152.2
    Corteva = [decimal] 200; OtherInvestments = [decimal] 21
    OperatingLeaseLiability = [decimal] 118.6; PostretirementLiability = [decimal] 19.8
}
# Adjusted Q4 guidance midpoint and model timing assumptions.
$fourthQuarter = @{
    Revenue = [decimal] 1090; AdjustedEbitda = [decimal] 220
    NewActiveSales = [decimal] 75; Da = [decimal] 42; Sga = [decimal] 185
    Research = [decimal] 65; AnnualCapexGuidanceMid = [decimal] 50
    YtdCapex = [decimal] 29.7; DecShare = [decimal] .40
    NextYearQ4RevenueShare = [decimal] .31; NextYearDa = [decimal] 158
}
$common = @{
    SaleProceeds = [decimal] 300; DelawareBasis = [decimal] 40
    TotalRevolver = [decimal] 2000; UnusedRevolver = [decimal] 1661.4
    EnvironmentalCash = [decimal[]] @(85,80,75,72,70,68,65,60,55,49.1)
    NciRate = [decimal] .0006; SbcRate = [decimal] .007
    DebtRepaymentShare = [decimal] .55; IncrementalLeverageLimit = [decimal] 3.75
    PreFadePeriod = 5; SalePeriod = 2
    ArystaPrice = [decimal] 4200; ArystaEbitda = [decimal] 424
    SaleMultiple = [decimal] 8
}
$probabilities = [ordered] @{ A = [decimal] .25; B = [decimal] .45; C = [decimal] .05; D = [decimal] .25 }
$scenarios = [ordered] @{
    A = @{
        Name = 'Protected Renewal'; LongGrowth = [decimal] .020
        Fiscal27Legacy = [decimal] 3100; Fiscal27New = [decimal] 440
        Fiscal27Gross = [decimal] .390; Fiscal27Sga = [decimal] .159
        Fiscal27Research = [decimal] .075; Fiscal27Capex = [decimal] 95; EarlyCashSweep = [decimal] 1
        LegacyGrowth = [decimal[]] @(1.8,1.8,2,2,2,2,1.8,1.6,1.5)
        NewGrowth = [decimal[]] @(29,24,18,15,12,9,7,5.5,4.5)
        Gross = [decimal[]] @(40.6,41.6,42.2,42.4,42.1,41.7,41.3,40.9,40.5)
        Sga = [decimal[]] @(15.6,15.5,15.3,15.2,15.2,15.2,15.3,15.4,15.4)
        Research = [decimal[]] @(7.4,7.3,7.2,7.1,7.1,7.1,7.1,7.1,7.1)
        Capex = [decimal[]] @(2.8,2.9,3,3,3.05,3.1,3.1,3.15,3.2)
        Da = [decimal[]] @(4.1,3.9,3.7,3.55,3.4,3.25,3.1,3.0,2.9)
        Wc = [decimal[]] @(37.5,36.8,36,35.8,35.5,35.2,34.9,34.6,34.3,34)
        Tax = [decimal[]] @(13,14,15,16,17,18,19,20,20,20)
        Coupon = [decimal[]] @(6.85,7.10,7.25,7.15,7.10,7,6.9,6.8,6.75,6.75)
        Software = [decimal[]] @(10,11,12,13,14,15,15,16,16,17)
        Restructuring = [decimal[]] @(110,75,25,0,0,0,0,0,0,0)
        CortevaUse = [decimal[]] @(0,15,35,40,40,35,35,0,0,0)
        CreditLimit = [decimal[]] @(0,0,0,0,0,25,25,25,25,25)
    }
    B = @{
        Name = 'Competitive Reset'; LongGrowth = [decimal] .0175
        Fiscal27Legacy = [decimal] 3050; Fiscal27New = [decimal] 320
        Fiscal27Gross = [decimal] .378; Fiscal27Sga = [decimal] .162
        Fiscal27Research = [decimal] .075; Fiscal27Capex = [decimal] 85; EarlyCashSweep = [decimal] .85
        LegacyGrowth = [decimal[]] @(-.5,.6,1,1.3,1.5,1.5,1.4,1.3,1.2)
        NewGrowth = [decimal[]] @(16,15,12,9,7.5,6,5,4.3,3.8)
        Gross = [decimal[]] @(38.2,38.7,39.0,39.2,39.1,38.9,38.7,38.4,38.2)
        Sga = [decimal[]] @(16.1,16,15.9,15.8,15.8,15.85,15.9,15.9,15.9)
        Research = [decimal[]] @(7.3,7.2,7.1,7,7,7,7,7,7)
        Capex = [decimal[]] @(2.55,2.65,2.7,2.7,2.75,2.8,2.8,2.85,2.9)
        Da = [decimal[]] @(4.35,4.15,3.95,3.75,3.5,3.3,3.1,2.9,2.75)
        Wc = [decimal[]] @(39,38.5,38.2,38,37.9,37.8,37.7,37.6,37.5,37.5)
        Tax = [decimal[]] @(13,14,15,16,17,18,19,20,21,21)
        Coupon = [decimal[]] @(6.85,7.45,8.15,8.25,8.25,8.15,8.1,8,7.9,7.9)
        Software = [decimal[]] @(9,9,10,10,10,11,11,11,12,12)
        Restructuring = [decimal[]] @(115,85,30,0,0,0,0,0,0,0)
        CortevaUse = [decimal[]] @(0,0,0,30,30,35,35,35,35,0)
        CreditLimit = [decimal[]] @(0,0,0,0,0,0,0,0,0,0)
    }
    C = @{
        Name = 'Strategic Sale'; LongGrowth = [decimal] .020
        Fiscal27Legacy = [decimal] 3070; Fiscal27New = [decimal] 365
        Fiscal27Gross = [decimal] .384; Fiscal27Sga = [decimal] .161
        Fiscal27Research = [decimal] .075; Fiscal27Capex = [decimal] 90; EarlyCashSweep = [decimal] .75
        LegacyGrowth = [decimal[]] @(1,1.5,1.8,2,1.8,1.8,1.7,1.6,1.5)
        NewGrowth = [decimal[]] @(22,18,15,13,10,8,6,5,4)
        Gross = [decimal[]] @(39.0,40.3,41.3,41.7,41.5,41.2,40.9,40.6,40.3)
        Sga = [decimal[]] @(16,15.2,14.9,14.7,14.8,14.9,15,15.1,15.1)
        Research = [decimal[]] @(7.4,7.3,7.2,7.1,7.1,7.1,7.1,7.1,7.1)
        Capex = [decimal[]] @(2.7,2.9,3,3,3.05,3.1,3.1,3.15,3.15)
        Da = [decimal[]] @(4.25,4,3.8,3.6,3.4,3.2,3.1,3,2.9)
        Wc = [decimal[]] @(38.6,38,37,36.4,36,35.7,35.4,35.2,35.1,35)
        Tax = [decimal[]] @(13,14,16,17,18,19,20,20,20.5,20.5)
        Coupon = [decimal[]] @(6.85,7.35,6.75,6.75,6.7,6.65,6.6,6.6,6.6,6.6)
        Software = [decimal[]] @(10,11,14,14,14,15,15,15,16,16)
        Restructuring = [decimal[]] @(110,80,40,10,0,0,0,0,0,0)
        CortevaUse = [decimal[]] @(0,10,30,40,40,40,40,0,0,0)
        CreditLimit = [decimal[]] @(0,0,0,0,0,40,40,40,40,40)
    }
}
$distress = @{
    EventPeriod = 2; SustainableEbitda = [decimal] 420; EnterpriseMultiple = [decimal] 6
    IndiaNetProceeds = [decimal] 175; DelawareNetProceeds = [decimal] 90
    DipAndAdministration = [decimal] 90; SecuredNotes = [decimal] 1200
    Revolver = [decimal] 150; CortevaClaim = [decimal] 200
    EstateEnvironmentalClaim = [decimal] 420; Hybrid = [decimal] 750
}


# Reported history. Order in each array: fiscal 2025, nine months 2026, nine months 2025.
# FMC audited 2025 Form 10-K and September 2026 Form 10-Q, statements and MD&A.
$reported = [ordered] @{
    Revenue = [decimal[]] @(3467.4,1731.6,2384.1)
    Gross = [decimal[]] @(1283,187.1,851.9)
    OperatingIncome = [decimal[]] @(-1628.3,-1312.9,-211.7)
    ConsolidatedNetIncome = [decimal[]] @(-2237.4,-2532.8,-516.4)
    CommonNetIncome = [decimal[]] @(-2238.9,-2534.8,-518.1)
    Da = [decimal[]] @(173.6,124,130.5)
    Capex = [decimal[]] @(96.3,29.7,70.3)
    Sbc = [decimal[]] @(24,18,17.9)
    Receivables = [decimal[]] @(228.4,193.4,-311.6)
    Guarantees = [decimal[]] @(-39.8,5.8,-42.8)
    Advances = [decimal[]] @(-1.8,-452.6,-453.8)
    Rebates = [decimal[]] @(-58.9,93.8,342.5)
    Inventories = [decimal[]] @(-156.3,-194.3,-146.6)
    Payables = [decimal[]] @(20.1,-60.7,-28.2)
    Acquisitions = [decimal[]] @(2.5,.6,2.1)
    Rnd = [decimal[]] @(266.1,183.6,198.4)
    ContinuingCfo = [decimal[]] @(-6.2,-231.3,-663.3)
    DiscontinuedCfo = [decimal[]] @(-74,-54.2,-53.7)
    FmcFcf = [decimal[]] @(-165.3,-288.9,-788.5)
    RestructuringCash = [decimal[]] @(112.4,115.1,81)
    NetInterest = [decimal[]] @(239.6,209.7,175.2)
    AdjustedEbitda = [decimal[]] @(842.7,-333.9,562.3)
    ExIndiaRevenue = [decimal[]] @(3889.3,1709.7,2803.2)
}
# Historical operating comparables from FY2025 Form 10-K MD&A.
$historicalRevenue = [decimal[]] @(4486.8,4246.1,3889.3)
$historicalEbitda = [decimal[]] @(978,902.6,842.7)
$historicalDa = [decimal[]] @(184.3,176.3,173.6)
$historicalRoic = @{
    Fy25Numerator = [decimal] 580.4; Fy25Capital = [decimal] 6999.6
    TtmNumerator = [decimal] -199.3; TtmCapital = [decimal] 6237.2
}
$quarterDa = [decimal] 40.9
# 2025 Form 10-K Note 10, Pocatello Annual Tribal Waste Permit Fee.
$pocatelloReserve = [decimal] 28.3
$pocatelloAnnualFee = [decimal] 1.5
$pocatelloUndiscountedFiled = [decimal] 75
$pocatelloPayments = [int] ($pocatelloUndiscountedFiled / $pocatelloAnnualFee)
$modelPublished = [ordered] @{ A = [decimal] 28.01; B = [decimal] 13.13; C = [decimal] 11.39; D = [decimal] 0 }
$modelPublishedSensitivities = @{
    A = [decimal[]] @(34.40,23.28,22.30,31.76)
    B = [decimal[]] @(16.03,10.98,9.93,14.96)
    C = [decimal[]] @(11.59,11.19,11.39,11.39)
}
$commercialResetRevenue = [decimal] 639
$commercialResetEbitda = [decimal] 671.6
$latestQuarterReportedRevenue = [decimal] 105.9
$latestQuarterReportedEbitda = [decimal] -558.6
# Gross balance sheet, grouped independently from the listed filing lines.
$septemberAssets = [decimal[]] @(735.8,1723.1,1326.5,472.6,319.4,21,491.9,1995.9,388.6,435)
$septemberLiabilitiesAndCapital = [decimal[]] @(222.8,723.9,67.8,735.4,811.9,51.6,3.3,105,36.8,
    3954.9,16.5,566,44.1,560.3,-19.4,28.9)

function Add-Amounts([decimal[]] $Amounts) {
    [decimal] $sum = 0
    foreach ($amount in $Amounts) { $sum = $sum + $amount }
    $sum
}

function Assert-Near([decimal] $Left, [decimal] $Right, [string] $Name, [decimal] $Tolerance = .000000001) {
    if ([math]::Abs($Left - $Right) -gt $Tolerance) {
        throw "$Name failed ($Left versus $Right)."
    }
}

function Get-Trailing([decimal[]] $Triple) { $Triple[1] - $Triple[2] + $Triple[0] }

function Get-Factor([decimal] $Rate, [int] $Term) {
    [decimal] $discount = 1 / (1 + $Rate)
    [decimal] $factor = 1
    for ($i = 0; $i -lt $Term; $i++) { $factor *= $discount }
    $factor
}

Assert-Near (Get-Factor .25 2) .64 'Known discount for 25% and two periods'
Assert-Near (Get-Trailing @([decimal] 11,[decimal] 8,[decimal] 5)) 14 'Known trailing period'
Assert-Near (Add-Amounts $septemberAssets) 7909.8 'Filed September assets'
Assert-Near (Add-Amounts $septemberLiabilitiesAndCapital) 7909.8 'Filed September liabilities and equity'
Assert-Near (Add-Amounts @($probabilities.Values)) 1 'Weigh probabilities'

$rate = $treasury + $erp
$operatingCash = $opening.DomesticOperatingCash + $opening.ForeignCash
$excessCash = $opening.Cash - $opening.OctoberDividend - $operatingCash
$financingShare = $opening.Debt / ($opening.Debt + $opening.Common + $opening.Nci)
$debtFaceAdjustment = $opening.DebtIssuanceCosts + $opening.SeniorDebtDiscount + $opening.IndustrialBondDiscount
$openingDebtFace = $opening.Debt + $debtFaceAdjustment
$tradeOpening = (Add-Amounts $opening.TradeAssets) - (Add-Amounts $opening.TradeLiabilities)
# Prepaid, leases, pension, tax and other gross items, minus operating liabilities, plus
# the environmental, restructuring and deferred-revenue amounts separately tracked.
$netOther = (Add-Amounts @(472.6,21,388.6,435)) - (Add-Amounts @(735.4,3.3,105,16.5,566,44.1,560.3)) +
    $opening.Environmental + $opening.Restructuring + $opening.Corteva
Assert-Near $netOther 317.9 'Other operating net assets'
$factor26 = $fourthQuarter.DecShare
$factor27 = 1 - $factor26 * $fourthQuarter.NextYearQ4RevenueShare
$stubCosts = @{
    Gross = $fourthQuarter.AdjustedEbitda - $fourthQuarter.Da + $fourthQuarter.Sga + $fourthQuarter.Research
    Sga = $fourthQuarter.Sga
    Rnd = $fourthQuarter.Research
}

function Rebuild-Operating([string] $Id, [decimal] $Rate, [switch] $Freeze, [switch] $NoBorrow, [switch] $CorrectPermit, [switch] $UseDebtFaceAtExit) {
    $s = $scenarios[$Id]
    $fy27 = $s.Fiscal27Legacy + $s.Fiscal27New
    $core = ($fourthQuarter.Revenue - $fourthQuarter.NewActiveSales) * $factor26 + $s.Fiscal27Legacy * $factor27
    $new = $fourthQuarter.NewActiveSales * $factor26 + $s.Fiscal27New * $factor27
    [decimal] $debt = $opening.Debt
    [decimal] $trade = $tradeOpening
    [decimal] $longAssets = $opening.ProductiveAssets
    [decimal] $env = $opening.Environmental
    [decimal] $projects = $opening.Restructuring
    [decimal] $advance = $opening.Corteva
    [decimal] $retained = $opening.Common - $opening.OctoberDividend - $excessCash
    [decimal] $priorRevenue = 0
    $rows = for ($i = 0; $i -lt 10; $i++) {
        $p = $i + 1
        $ratioPeriod = $i
        if ($Freeze -and $p -gt $common.PreFadePeriod) { $ratioPeriod = $common.PreFadePeriod - 1 }
        if ($i -gt 0) {
            $core += $core * $s.LegacyGrowth[$i-1] / 100
            $new += $new * $s.NewGrowth[$i-1] / 100
        }
        $rev = $core + $new
        if ($i -eq 0) {
            $gross = $factor26 * $stubCosts.Gross + $factor27 * $fy27 * $s.Fiscal27Gross
            $sga = $factor26 * $stubCosts.Sga + $factor27 * $fy27 * $s.Fiscal27Sga
            $rnd = $factor26 * $stubCosts.Rnd + $factor27 * $fy27 * $s.Fiscal27Research
            $capex = ($fourthQuarter.AnnualCapexGuidanceMid - $fourthQuarter.YtdCapex) * $factor26 + $s.Fiscal27Capex * $factor27
            $da = $fourthQuarter.Da * $factor26 + $fourthQuarter.NextYearDa * $factor27
        } else {
            $j = $ratioPeriod - 1
            $gross = $rev * $s.Gross[$j] / 100
            $sga = $rev * $s.Sga[$j] / 100
            $rnd = $rev * $s.Research[$j] / 100
            $capex = $rev * $s.Capex[$j] / 100
            $da = $rev * $s.Da[$j] / 100
        }
        $nextTrade = $rev * $s.Wc[$ratioPeriod] / 100
        $sbc = $rev * $common.SbcRate
        $ebit = $gross - ($sga - $sbc) - $sbc - $rnd
        $pretax = $ebit - $debt * $s.Coupon[$i] / 100
        $tax = [math]::Max([decimal]0, $pretax * $s.Tax[$i] / 100)
        $income = $pretax - $tax - $rev * $common.NciRate
        $envReserveRunoff = $common.EnvironmentalCash[$i]
        $feeCash = [decimal]0
        if ($CorrectPermit) {
            $envReserveRunoff *= 1 - $pocatelloReserve / $opening.Environmental
            $feeCash = $pocatelloAnnualFee
        }
        $legacySpend = $envReserveRunoff + $feeCash + $s.Restructuring[$i] + $s.CortevaUse[$i]
        $cashUses = $capex + ($nextTrade - $trade) + $s.Software[$i] + $legacySpend - $da
        $afterInvestment = $income - $cashUses
        $sweep = $common.DebtRepaymentShare
        if (($Id -eq 'C' -and $p -le $common.SalePeriod) -or ($Id -ne 'C' -and $p -le 3)) {
            $sweep = $s.EarlyCashSweep
        }
        [decimal] $grossDraw = 0
        if (!$NoBorrow) {
            $headroom = [math]::Max([decimal]0, $common.IncrementalLeverageLimit * ($ebit + $da) - $debt)
            $grossDraw = [math]::Min([decimal]$s.CreditLimit[$i],
                [math]::Min($headroom, [math]::Max([decimal]0, $financingShare * $cashUses)))
        }
        [decimal] $disposal = 0
        [decimal] $disposalBook = 0
        [decimal] $siteBook = 0
        if ($p -eq 1) {
            $disposal = $common.SaleProceeds
            $siteBook = $common.DelawareBasis
            $disposalBook = $opening.IndiaNetAssets + $siteBook
        }
        $borrow = $grossDraw - $sweep * [math]::Max([decimal]0,$afterInvestment) - $disposal
        $owner = $afterInvestment + $borrow + $disposal
        $projectPaidFromReserve = [math]::Min($projects, $s.Restructuring[$i])
        $projects -= $projectPaidFromReserve
        $retained += $income - $owner + $disposal - $disposalBook - ($s.Restructuring[$i] - $projectPaidFromReserve) - $feeCash
        $env -= $envReserveRunoff
        $advance -= $s.CortevaUse[$i]
        $longAssets += $capex + $s.Software[$i] - $da - $siteBook
        $debt += $borrow
        $assets = $operatingCash + $nextTrade + $longAssets + $netOther - $env - $projects - $advance
        $capital = $debt + $retained + $opening.Nci
        Assert-Near $assets $capital "$Id period $p balance"
        $trade = $nextTrade
        $growth = $null
        if ($p -gt 1) { $growth = ($rev - $priorRevenue) / $priorRevenue }
        $priorRevenue = $rev
        [pscustomobject] @{
            P = $p; End = $valuationDate.AddYears($p).ToString('yyyy-MM-dd')
            Revenue = $rev; Growth = $growth; Ebit = $ebit; Margin = $ebit / $rev
            Gross = $gross; Sga = $sga; Rnd = $rnd; Da = $da; Capex = $capex; Ebitda = $ebit + $da
            Debt = $debt; Assets = $assets; Capital = $capital; Difference = $assets - $capital; Owner = $owner
            Interest = $ebit - $pretax; CashUses = $cashUses
            Env = $env; Projects = $projects; Advance = $advance; NetIncome = $income
            TradeWc = $trade; Discounted = $owner * (Get-Factor $Rate $p)
        }
    }

    $limit = 10
    if ($Id -eq 'C') { $limit = $common.SalePeriod }
    $pvFlows = Add-Amounts @(foreach ($row in $rows[0..($limit-1)]) { $row.Discounted })
    $last = $rows[9]
    $g = $s.LongGrowth
    $taxFraction = $s.Tax[9] / 100
    $coupon = $s.Coupon[9] / 100
    $k = $coupon * (1 - $taxFraction)
    $nextEbit = $last.Ebit * (1 + $g)
    $nopat = $nextEbit * (1 - $taxFraction)
    $invest = $g / $Rate * $nopat
    $p11Common = $nopat - $last.Debt * $k - $last.Revenue * (1 + $g) * $common.NciRate
    $p11Draw = [decimal]0
    if (!$NoBorrow) { $p11Draw = $financingShare * $invest }
    $p11Cash = $p11Common - $invest + $p11Draw
    $originalTv = $p11Cash / ($Rate - $g)
    # The terminal debt roll produces a growing part and a level part of after-tax interest.
    $interestAdjustment = $k * ($g * $last.Debt - $p11Draw) / ($Rate * ($Rate - $g))
    $exactTv = $originalTv + $interestAdjustment

    # Check the closed form by summing the actual debt/interest path for 600 terminal periods.
    [decimal] $sumTerminal = 0
    [decimal] $futureDebt = $last.Debt
    [decimal] $trajectory = 1
    [decimal] $dfStep = 1 / (1 + $Rate)
    [decimal] $factor = $dfStep
    $beforeInterest = $p11Cash + $k * $last.Debt
    for ($j = 1; $j -le 600; $j++) {
        $sumTerminal += ($beforeInterest * $trajectory - $k * $futureDebt) * $factor
        $futureDebt += $p11Draw * $trajectory
        $trajectory *= 1 + $g
        $factor *= $dfStep
    }
    Assert-Near $exactTv $sumTerminal "$Id terminal series" .0000001
    $permitTailPv = [decimal]0
    if ($CorrectPermit) {
        Assert-Near $last.Env $pocatelloReserve "$Id continuing Pocatello reserve"
        $permitTailPv = $pocatelloAnnualFee * (1 - (Get-Factor $Rate ($pocatelloPayments - 10))) / $Rate
        $exactTv -= $permitTailPv
    }

    $p2Equity = [decimal]0
    if ($Id -eq 'C') {
        $seller = $rows[$limit-1]
        $exitDebt = $seller.Debt
        if ($UseDebtFaceAtExit) { $exitDebt = $openingDebtFace + ($seller.Debt - $opening.Debt) }
        $p2Equity = $rows[$limit].Ebitda * $common.SaleMultiple -
            ($exitDebt + $seller.Env + $seller.Projects + $seller.Advance + $opening.Nci)
        $pvOld = $p2Equity * (Get-Factor $Rate $limit)
        $pvNew = $pvOld
    } else {
        $pvOld = $originalTv * (Get-Factor $Rate 10)
        $pvNew = $exactTv * (Get-Factor $Rate 10)
    }
    $originalRaw = ($pvOld + $pvFlows + $excessCash) / $shares
    $correctedRaw = ($pvNew + $pvFlows + $excessCash) / $shares
    [pscustomobject] @{
        Id = $Id; OldRaw = $originalRaw; CorrectedRaw = $correctedRaw
        Old = [math]::Max([decimal]0,$originalRaw); Corrected = [math]::Max([decimal]0,$correctedRaw)
        P11Nopat = $nopat; P11Invest = $invest; P11DebtDraw = $p11Draw; P11Owner = $p11Cash; PermitTailPv = $permitTailPv; TerminalDebtAtGrowth = $p11Draw / $g; TerminalLeverageAtGrowth = $p11Draw / ($g * $last.Ebitda)
        OldTv = $originalTv; Adjustment = $interestAdjustment; ExactTv = $exactTv
        PvFlows = $pvFlows; PvOld = $pvOld; PvNew = $pvNew; P2Equity = $p2Equity; Rows = $rows
        IncrementalMargin1to5 = ($rows[4].Ebit - $rows[0].Ebit) / ($rows[4].Revenue - $rows[0].Revenue)
        IncrementalMargin5to10 = ($last.Ebit - $rows[4].Ebit) / ($last.Revenue - $rows[4].Revenue)
        MatureIncrementalRoi = $nopat * $g / $invest
        P1Fiscal27Ebitda = $fy27 * ($s.Fiscal27Gross - $s.Fiscal27Sga - $s.Fiscal27Research) + $fourthQuarter.NextYearDa
    }
}

$ttm = [ordered] @{}
foreach ($name in $reported.Keys) { $ttm[$name] = Get-Trailing $reported[$name] }
$ttm['TradeWcInvestment'] = -(Add-Amounts @($ttm.Receivables,$ttm.Guarantees,$ttm.Advances,$ttm.Rebates,$ttm.Inventories,$ttm.Payables))
$ttm['CfoLessCapex'] = $ttm.ContinuingCfo - $ttm.Capex
$ttm['ExIndiaRevenueExReset'] = $ttm.ExIndiaRevenue + $commercialResetRevenue
$ttm['AdjustedEbitdaExReset'] = $ttm.AdjustedEbitda + $commercialResetEbitda
$ttm['Q3RevenueExReset'] = $latestQuarterReportedRevenue + $commercialResetRevenue
$ttm['Q3EbitdaExReset'] = $latestQuarterReportedEbitda + $commercialResetEbitda
[pscustomobject] $ttm | Format-List | Out-String
[pscustomobject] @{
    NormalizedQ3OperatingMargin = ($ttm.Q3EbitdaExReset - $quarterDa) / $ttm.Q3RevenueExReset
    GuidanceQ4OperatingMargin = ($fourthQuarter.AdjustedEbitda - $fourthQuarter.Da) / $fourthQuarter.Revenue
    NormalizedTtmOperatingMargin = ($ttm.AdjustedEbitdaExReset - $ttm.Da) / $ttm.ExIndiaRevenueExReset
    Fy23NormalizedMargin = ($historicalEbitda[0] - $historicalDa[0]) / $historicalRevenue[0]
    Fy24NormalizedMargin = ($historicalEbitda[1] - $historicalDa[1]) / $historicalRevenue[1]
    Fy25NormalizedMargin = ($historicalEbitda[2] - $historicalDa[2]) / $historicalRevenue[2]
    Fy25AdjustedRoic = $historicalRoic.Fy25Numerator / $historicalRoic.Fy25Capital
    TtmAdjustedRoic = $historicalRoic.TtmNumerator / $historicalRoic.TtmCapital
} | Format-List | Out-String

$results = [ordered] @{}
foreach ($id in $scenarios.Keys) {
    $baseline = Rebuild-Operating $id $rate
    $originalSensitivities = @(
        (Rebuild-Operating $id ($rate - $rateShock)).Old
        (Rebuild-Operating $id ($rate + $rateShock)).Old
        (Rebuild-Operating $id $rate -NoBorrow).Old
        (Rebuild-Operating $id $rate -Freeze).Old
    )
    if ($VerifyPublished) {
        for ($i = 0; $i -lt $originalSensitivities.Count; $i++) {
            Assert-Near ([math]::Round($originalSensitivities[$i], 2)) $modelPublishedSensitivities[$id][$i] "$id published sensitivity $i"
        }
    }
    $afterPermit = Rebuild-Operating $id $rate -CorrectPermit
    $full = Rebuild-Operating $id $rate -CorrectPermit -UseDebtFaceAtExit
    $lowerRate = Rebuild-Operating $id ($rate - $rateShock) -CorrectPermit -UseDebtFaceAtExit
    $higherRate = Rebuild-Operating $id ($rate + $rateShock) -CorrectPermit -UseDebtFaceAtExit
    $noBorrowing = Rebuild-Operating $id $rate -NoBorrow -CorrectPermit -UseDebtFaceAtExit
    $frozen = Rebuild-Operating $id $rate -Freeze -CorrectPermit -UseDebtFaceAtExit
    Assert-Near $baseline.MatureIncrementalRoi $rate "$id terminal incremental return"
    $results[$id] = [pscustomobject] @{
        Id = $id; Original = $baseline.Old; AfterR1 = $baseline.Corrected; AfterR2 = $afterPermit.Corrected
        Corrected = $full.Corrected; PermitTailPv = $full.PermitTailPv; P2EquityFinal = $full.P2Equity
        PvFlowsFinal = $full.PvFlows; TerminalOrSalePvFinal = $full.PvNew
        R1PerShare = $baseline.Corrected - $baseline.Old
        R2PerShare = $afterPermit.Corrected - $baseline.Corrected
        R3PerShare = $full.Corrected - $afterPermit.Corrected
        AdjustmentP10 = $baseline.Adjustment; OldTv = $baseline.OldTv; CorrectedTv = $baseline.ExactTv
        P11Nopat = $baseline.P11Nopat; P11Invest = $baseline.P11Invest; P11DebtDraw = $baseline.P11DebtDraw
        P11Owner = $baseline.P11Owner; TerminalDebtAtGrowth = $baseline.TerminalDebtAtGrowth; TerminalLeverageAtGrowth = $baseline.TerminalLeverageAtGrowth; PvFlows = $baseline.PvFlows; PvAfterP10OrAtSale = $baseline.PvNew
        P2Equity = $baseline.P2Equity; P10DebtFinal = $full.Rows[9].Debt
        P10Growth = $full.Rows[9].Growth; P10EconomicMargin = $full.Rows[9].Margin
        P1OwnerFinal = $full.Rows[0].Owner; P11OwnerFinal = $full.P11Owner
        P10TerminalFinal = $full.ExactTv
        P1Fiscal27Ebitda = $baseline.P1Fiscal27Ebitda; P1Ebitda = $baseline.Rows[0].Ebitda
        IncrementalMargin1to5 = $baseline.IncrementalMargin1to5
        IncrementalMargin5to10 = $baseline.IncrementalMargin5to10
        Down100 = $lowerRate.Corrected; Up100 = $higherRate.Corrected
        NoNewBorrowing = $noBorrowing.Corrected; Freeze = $frozen.Corrected
        OriginalDown100 = $originalSensitivities[0]; OriginalUp100 = $originalSensitivities[1]
        OriginalNoNewBorrowing = $originalSensitivities[2]; OriginalFreeze = $originalSensitivities[3]
    }
    "### $id operating reconciliation"
    $displayFields = @('Revenue','Ebit','NetIncome','Owner','Debt','Assets','Capital','Difference')
    $balanceSummary = foreach ($row in $full.Rows) {
        $formatted = [ordered] @{ P = $row.P; End = $row.End }
        foreach ($field in $displayFields[1..($displayFields.Count - 1)]) {
            $formatted[$field] = [math]::Round($row.$field, 3)
        }
        [pscustomobject] $formatted
    }
    $balanceSummary |
        Format-Table -AutoSize | Out-String -Width 205
    $frozen.Rows[9] | Select-Object Margin,Capex,Da,TradeWc,Revenue,Debt |
        Format-List | Out-String
    $results[$id] | Format-List | Out-String
}

$proceeds = $distress.SustainableEbitda * $distress.EnterpriseMultiple +
    $distress.IndiaNetProceeds + $distress.DelawareNetProceeds + $excessCash
$originalAllClaims = $opening.Debt + $opening.Nci + $distress.DipAndAdministration +
    $distress.CortevaClaim + $distress.EstateEnvironmentalClaim
$allClaims = $originalAllClaims + $debtFaceAdjustment
$distressDiscountPerShare = (Get-Factor $rate $distress.EventPeriod) / $shares
$distressOldRaw = ($proceeds - $originalAllClaims) * $distressDiscountPerShare
$distressRaw = ($proceeds - $allClaims) * $distressDiscountPerShare
$distressFloor = [math]::Max([decimal]0, $distressRaw)
$originalDistressFloor = [math]::Max([decimal]0, $distressOldRaw)
$results['D'] = [pscustomobject] @{
    Original = $originalDistressFloor; AfterR1 = $originalDistressFloor; AfterR2 = $originalDistressFloor; Corrected = $distressFloor
}
[decimal] $weightedOld = 0
[decimal] $weightedNew = 0
[decimal] $weightedR1 = 0
[decimal] $weightedR2 = 0
foreach ($id in $probabilities.Keys) {
    if ($VerifyPublished) {
        Assert-Near ([math]::Round($results[$id].Original, 2)) $modelPublished[$id] "$id published model"
    }
    $weightedOld += $probabilities[$id] * $results[$id].Original
    $weightedR1 += $probabilities[$id] * $results[$id].AfterR1
    $weightedR2 += $probabilities[$id] * $results[$id].AfterR2
    $weightedNew += $probabilities[$id] * $results[$id].Corrected
}
[pscustomobject] @{
    Rate = $rate; FinancingShare = $financingShare; ExcessAssets = $excessCash
    Period2Discount = (Get-Factor $rate 2); Period10Discount = (Get-Factor $rate 10)
    OpeningDebtFace = $openingDebtFace; OriginalClaimsD = $originalAllClaims; AllClaimsD = $allClaims
    ResidualAtEventD = $proceeds - $allClaims; OldRawPerShareD = $distressOldRaw; RawPerShareD = $distressRaw
    OriginalWeighted = $weightedOld; CorrectedWeighted = $weightedNew
    WeightedAfterR1 = $weightedR1; WeightedAfterR2 = $weightedR2
    R1Effect = $weightedR1 - $weightedOld; R2Effect = $weightedR2 - $weightedR1
    R3Effect = $weightedNew - $weightedR2; WeightedEffect = $weightedNew - $weightedOld
} | Format-List | Out-String
