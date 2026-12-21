param([string] $Assumption = '', [decimal] $TestValue = 0, [switch] $WriteSchedules)
$ErrorActionPreference = 'Stop'

# USD billions except rates, payment indices and the share count in billions.
$treasury = [decimal] 0.0498
$erp = [decimal] 0.0462
$shares = [decimal] 0.533147720
$excessInvestments = [decimal] 1.231
$excessCash = [decimal] 0
$openingDebt = [decimal] 27.063 - [decimal] 0.641
$openingEquity = [decimal] 21.084
$openingWorkingCapital = [decimal] 1.654
$openingAdvances = [decimal] 0.713
$openingProductiveAssets = [decimal] 12.831
$openingGoodwill = [decimal] 30.953
$openingOtherNet = [decimal] 0.124
$minorityIncomeRate = [decimal] 0.0004
$stub = [decimal] 12 / 92
$taxShields = [decimal[]] (.10, .10, .08, .06, .04, .02, 0, 0, 0, 0)
$legacyAmort = [decimal[]] (1.12, .96, .78, .61, .43, .27, .15, .08, .03, 0)
$sectorTrend = [decimal] .04
$defaultProbability = [decimal] .02
$recoveryCash = [decimal] .193
$recoveryOther = [decimal] .85
$distressedRevenue = [decimal] 20
$distressedEbitMargin = [decimal] .1625
$distressedCashTax = [decimal] .24
$distressedMaintenanceNet = [decimal] .52
$distressedYearCash = $distressedRevenue * $distressedEbitMargin * (1 - $distressedCashTax) - $distressedMaintenanceNet
$resolutionCosts = [decimal] .65
$incrementalPriorityClaims = [decimal] 1.00
$defaultYear = 3

# Business-line amounts filed for 9M26 plus estimated Q4. Small Business is
# divided between Clover and remaining SMB. Clover hardware is a residual estimate.
# These fields are Clover processing, software, hardware, other SMB, Enterprise,
# wholesale Processing, Digital Payments, Issuing, Banking and Corporate.
$nineMonths = [decimal[]] (1.83, .52, .18, 2.552, 1.657, .763, 2.854, 2.393, 1.741, 1.025)
$q4 = [decimal[]] (.69, .25, .08, .78, .61, .25, 1.03, .82, .59, .36)
# Q4 stub expense ratios: personnel, direct goods/channel/credit, other/cloud,
# corporate allocations, and assigned segment depreciation and amortization.
$q4MerchantCost = [decimal[]] (.142, .360, .074, .077, .050)
$q4FinancialCost = [decimal[]] (.225, .080, .050, .181, .060)
$q4CorporateCash = [decimal] .021
$q4CorporateDA = [decimal] .041
$q4AcquiredDA = [decimal] .311
$localFundingRatio = [decimal] .641 / [decimal] .713
$localFundingRates = [decimal[]] (.16548, .15, .14, .13, .12, .12, .12, .12, .12, .12)

# Growth inputs are percentage-point anchors in years 1, 2, 3, 5, 7 and 10.
# Financing costs and balance ratios are percentage points. Cycle shocks are
# applied separately to annual activity levels so recovery does not compound twice.
$years = [int[]] (1, 2, 3, 5, 7, 10)
$profiles = [ordered]@{
 A = @{
    Name = 'Incumbent Repair'; Probability = .45; Moat = $true; Size = @(25,31)
    GPV = @(12,11,10,8,6,4.5); CloverYield = @(-1,-1,-1.3,-1,-.7,-.5)
    Seats = @(9,9,8,7,5,3.5); Attach = @(7,6,5,4,3,1.5)
    SMB = @(-3,-2,-1,1,1.5,2); Enterprise = @(6,6,5.5,5,4.5,4); EnterpriseYield = @(-1,-1,-1,-.5,-.5,-.5)
    Wholesale = @(-4,-2,0,2,3,3); WholesaleYield = @(-1,-1,-1,-1,-.5,-.5)
    Digital = @(5,6,5.5,5,4.5,3.5); DigitalFee = @(-1,-1,-1,-.5,-.5,-.5)
    Issuer = @(4,4.5,4.5,4,3.8,3.4); IssuerFee = @(0,0,0,0,0,0)
    Bank = @(-1,0,1,2,2,1.7); BankPrice = @(2,2,2,2,1.8,1.4); Licenses = @(1,3,4,4,3,3)
    MPeople = @(14.3,14.2,14.0,13.6,13.2,13.5); MDirect = @(36.2,36.1,36.1,35.2,34.6,35.1)
    MOther = @(7.4,7.1,7.0,6.7,6.5,6.6); MAlloc = @(7.8,7.7,7.7,7.5,7.3,7.4); MDA = @(5,5.1,5.2,5.2,5.1,5.2)
    FPeople = @(22.7,22.2,21.9,21.1,20.7,21.2); FDirect = @(8,8.1,8.2,8.1,8,8.1)
    FOther = @(5.2,5.0,5.0,4.7,4.6,4.7); FAlloc = @(18.8,18.4,18.2,17.1,16.4,17); FDA = @(6,6.1,6.2,6.1,6,6.1)
    Corp = @(2.05,1.60,1.35,1.0,.85,1.05); CorpDA = @(4.1,4,3.9,3.7,3.5,3.5)
    Capex = @(11,11.4,10.9,11.5,12.1,12.6); WC = @(8.2,8.3,8.5,8.4,8.5,8.4); Advances = @(6.5,6.1,5.8,5.6,5.5,5.5); Rate = @(4.9,5.05,5.15,5.15,5.05,5.05)
 }
 B = @{
    Name = 'Software Distribution'; Probability = .20; Moat = $true; Size = @(29,40)
    GPV = @(14,16,15,13,10,5.8); CloverYield = @(0,.5,.5,.5,.2,0)
    Seats = @(12,14,13,11,8,4.5); Attach = @(9,10,10,8,6,3)
    SMB = @(-3,-2,0,1.5,2,2); Enterprise = @(7,9,9,8,7,5); EnterpriseYield = @(0,0,0,0,0,-.5)
    Wholesale = @(-4,0,2,4,4,3); WholesaleYield = @(-1,-1,-.5,-.5,-.5,-.5)
    Digital = @(5,7,6.5,6,5.5,4); DigitalFee = @(-.5,0,0,0,0,-.5)
    Issuer = @(4,5,5,5,4.5,3.6); IssuerFee = @(0,0,0,0,0,0)
    Bank = @(-1,.5,1.5,2.5,2.5,1.8); BankPrice = @(2,2,2,2,2,1.5); Licenses = @(1,4,5,5,4,3)
    MPeople = @(14.5,14.6,14.4,13.5,12.8,13.1); MDirect = @(36,35.9,35.3,33.7,32.5,33.3)
    MOther = @(7.5,7.4,7.3,6.8,6.6,6.7); MAlloc = @(7.8,7.8,7.7,7.5,7.2,7.4); MDA = @(5.1,5.3,5.5,5.6,5.5,5.4)
    FPeople = @(22.6,22.0,21.5,20.7,20.1,20.6); FDirect = @(8,8.1,8.1,8,8,8.1)
    FOther = @(5.2,5.0,4.9,4.7,4.5,4.6); FAlloc = @(18.8,18.2,17.8,16.7,16.0,16.6); FDA = @(6,6.2,6.3,6.3,6.1,6.1)
    Corp = @(2.1,1.65,1.35,.85,.7,.9); CorpDA = @(4.1,4.1,4,3.8,3.5,3.5)
    Capex = @(11.7,12.4,12.1,12.8,13,13.4); WC = @(8.3,8.7,9.0,8.9,9,8.8); Advances = @(6.5,6.3,6.0,5.8,5.8,5.8); Rate = @(4.9,5,5.1,5.1,5,5)
 }
 C = @{
    Name = 'Core Portability'; Probability = .15; Moat = $false; Size = @(21.5,25)
    GPV = @(11,10,9,8,6,4.3); CloverYield = @(-1,-1.2,-1.5,-1,-.7,-.5)
    Seats = @(8,8,7,6,5,3.5); Attach = @(6,5,5,4,3,1.5)
    SMB = @(-3,-2,-1,1,1.5,2); Enterprise = @(6,6,5,5,4.5,4); EnterpriseYield = @(-1,-1,-1,-.5,-.5,-.5)
    Wholesale = @(-4,-2,0,2,3,3); WholesaleYield = @(-1,-1,-1,-1,-.5,-.5)
    Digital = @(4,-1,-5,-1.5,1,3.0); DigitalFee = @(-1,-4,-5,-3,-1.25,-.5)
    Issuer = @(4,-3,-5,-1,1.5,3.1); IssuerFee = @(0,-2,-2.5,-1,-.2,0)
    Bank = @(-4,-10,-13,-8,-2,0); BankPrice = @(-1,-5,-5,-3,-1,1); Licenses = @(-8,-16,-15,-8,1,3)
    MPeople = @(14.3,14.3,14.1,13.8,13.4,13.7); MDirect = @(36.2,36.2,36.2,35.4,34.8,35.3)
    MOther = @(7.4,7.2,7.1,6.9,6.7,6.8); MAlloc = @(7.8,7.8,7.8,7.6,7.5,7.5); MDA = @(5,5.1,5.2,5.2,5.1,5.1)
    FPeople = @(23,25,27.2,26.4,24.9,24.5); FDirect = @(8,8,8.2,8.4,8.4,8.3)
    FOther = @(5.3,5.7,6.0,5.8,5.5,5.4); FAlloc = @(19.0,19.6,20.2,19.4,18.0,17.8); FDA = @(6.1,6.5,7.0,7.0,6.7,6.5)
    Corp = @(2.2,2.35,2.5,2.0,1.4,1.4); CorpDA = @(4.1,4.2,4.3,4.2,3.9,3.8)
    Capex = @(11.3,12.0,11.8,12.2,12.5,13.4); WC = @(8.4,8.8,9.3,9.1,8.9,8.6); Advances = @(6.4,6.0,5.6,5.4,5.4,5.4); Rate = @(5,5.3,5.6,5.7,5.55,5.5)
 }
 D = @{
    Name = 'Channel Defection'; Probability = .10; Moat = $true; Size = @(22,25.5)
    GPV = @(8,5,3,6,5,4); CloverYield = @(-2,-3,-3,-1.5,-1,-.7)
    Seats = @(7,5,4,5,4.5,3.4); Attach = @(5,4,3,3,2,.9)
    SMB = @(-7,-9,-8,-3,0,1); Enterprise = @(4,3,3,5,4.5,4); EnterpriseYield = @(-2,-3,-3,-1,-1,-.8)
    Wholesale = @(-9,-15,-12,-4,0,2); WholesaleYield = @(-2,-3,-3,-1.5,-1,-.7)
    Digital = @(5,5,5,4.7,4.2,3.5); DigitalFee = @(-1,-1,-1,-.5,-.5,-.5)
    Issuer = @(4,4,4,3.8,3.6,3.4); IssuerFee = @(0,0,0,0,0,0)
    Bank = @(-1,0,.5,1.5,1.8,1.6); BankPrice = @(2,2,1.8,1.8,1.6,1.4); Licenses = @(1,2,3,3,3,3)
    MPeople = @(14.6,15.5,16.4,15.6,14.9,14.9); MDirect = @(36.8,38.0,38.5,37.7,36.4,36.6)
    MOther = @(7.5,7.9,8.1,7.8,7.2,7.3); MAlloc = @(7.9,8.2,8.6,8.2,7.9,7.9); MDA = @(5.1,5.4,5.7,5.6,5.3,5.3)
    FPeople = @(22.7,22.3,22.0,21.2,20.9,21.3); FDirect = @(8,8.1,8.2,8.1,8.1,8.2)
    FOther = @(5.2,5.1,5.1,4.8,4.7,4.8); FAlloc = @(18.8,18.5,18.3,17.2,16.6,17.1); FDA = @(6,6.1,6.2,6.1,6,6.1)
    Corp = @(2.15,2.00,1.90,1.4,1.1,1.25); CorpDA = @(4.1,4.1,4,3.8,3.6,3.6)
    Capex = @(11.3,11.8,11.3,11.7,12.2,12.8); WC = @(8.3,8.5,8.9,8.5,8.4,8.4); Advances = @(6.3,5.8,5.3,5.0,4.9,4.9); Rate = @(5,5.2,5.5,5.6,5.45,5.4)
 }
 E = @{
    Name = 'Rail Repricing'; Probability = .08; Moat = $true; Size = @(22,26)
    GPV = @(13,13,12,11,8,4.9); CloverYield = @(-3,-5,-8,-6,-4,-2.5)
    Seats = @(9,9,8,7,5,3.5); Attach = @(6,6,5,4,3,1.5)
    SMB = @(-4,-5,-5,-2,-1,0); Enterprise = @(7,7,7,6,5,4); EnterpriseYield = @(-3,-4,-6,-5,-3,-1.5)
    Wholesale = @(-4,-2,0,2,3,3); WholesaleYield = @(-3,-4,-5,-4,-3,-1.5)
    Digital = @(6,7,7,6,5,3.8); DigitalFee = @(-3,-5,-6,-5,-3,-1)
    Issuer = @(4,3,3,3,3,3.3); IssuerFee = @(-1,-2,-3,-2,-1,-.5)
    Bank = @(-1,0,1,2,2,1.7); BankPrice = @(2,2,2,2,1.8,1.4); Licenses = @(1,3,4,4,3,3)
    MPeople = @(14.5,15,15.5,15.1,14.8,14.8); MDirect = @(36.5,37.1,37.6,36.8,35.9,35.9)
    MOther = @(7.5,7.7,7.8,7.5,7.2,7.1); MAlloc = @(7.9,8.0,8.3,8.1,7.8,7.8); MDA = @(5.1,5.3,5.6,5.7,5.6,5.4)
    FPeople = @(22.8,23,23.4,22.8,22.3,22.2); FDirect = @(8,8.1,8.4,8.3,8.1,8.0)
    FOther = @(5.3,5.4,5.5,5.3,5,4.9); FAlloc = @(18.9,19.0,19.3,18.5,17.7,17.7); FDA = @(6,6.2,6.5,6.5,6.4,6.3)
    Corp = @(2.2,2.0,1.85,1.55,1.35,1.35); CorpDA = @(4.1,4.1,4.1,3.9,3.7,3.6)
    Capex = @(11.5,12.1,11.8,12.2,12.5,12.9); WC = @(8.4,8.7,9,8.8,8.7,8.6); Advances = @(6.2,5.5,4.9,4.3,4.1,4.0); Rate = @(5,5.2,5.4,5.5,5.35,5.3)
 }
}

# Shared, independently testable estimates. Values are in percentage points
# unless specified as USD billions or as a fraction of the operating cycle.
$assumptions = [ordered]@{
 Growth = 2.75; Return = 13; Tax = 24; InterestShift = .20; Excess = 1.231
 RetainedSavings = .45; CoreFeeShift = 0; CloverYieldShift = 0; CloverAttachShift = 0
 CapitalShift = 0; WorkingCapitalShift = 0; CycleDepth = .10; AdvanceShift = 0
 CoreVolumeShift = 0; MerchantVolumeShift = 0; TaxShieldTotal = .40; LocalRateShift = 0
 MerchantCostShift = 0; FinancialCostShift = 0
}
# Low/high values are independently anchored in research; tested one at a time.
$ranges = [ordered]@{
 Growth = @(2.0,3.4); Return = @(10.5,16.0); Tax = @(21.5,27.0); InterestShift = @(-.45,.85); Excess = @(.70,1.40)
 RetainedSavings = @(.10,.80); CoreFeeShift = @(-1.75,1.0); CloverYieldShift = @(-2.5,1.0); CloverAttachShift = @(-3,3.5)
 CapitalShift = @(-1.35,1.25); WorkingCapitalShift = @(-1.75,1.5); CycleDepth = @(.05,.13); AdvanceShift = @(-2.0,2.5)
 CoreVolumeShift = @(-1.5,1.25); MerchantVolumeShift = @(-1.5,1.5); TaxShieldTotal = @(.16,.59); LocalRateShift = @(-4,6)
 MerchantCostShift = @(-1.0,1.75); FinancialCostShift = @(-.75,1.5)
}
if ($Assumption) {
    if (-not $assumptions.Contains($Assumption)) { throw "Unknown assumption $Assumption" }
    $assumptions[$Assumption] = $TestValue
}

function Profile($Anchors, [int] $Year) {
    for ($i = 1; $i -lt $years.Count; $i++) {
        if ($Year -le $years[$i]) {
            $from = [decimal] $Anchors[$i - 1]
            $to = [decimal] $Anchors[$i]
            return ($from + ($to - $from) * ($Year - $years[$i - 1]) / ($years[$i] - $years[$i - 1])) / 100
        }
    }
    throw "Year outside forecast: $Year"
}

function Add-Values($Values) {
    $sum = [decimal] 0
    foreach ($value in $Values) { $sum += [decimal] $value }
    return $sum
}

function Value-Outcome($Case, $Inputs, [decimal] $Rate, [switch] $NoBorrow, [switch] $HoldRatios) {
    $g = [decimal] $Inputs.Growth / 100
    $rNew = $Rate
    if ($Case.Moat) { $rNew = [decimal] $Inputs.Return / 100 }
    $tax = [decimal] $Inputs.Tax / 100
    $bookCapital = $openingDebt + $openingEquity - $excessInvestments - $excessCash
    $debtShare = $openingDebt / $bookCapital
    if ($NoBorrow) { $debtShare = 0 }
    $debt = $openingDebt
    $equity = $openingEquity - $excessInvestments - $excessCash
    $working = $openingWorkingCapital
    $advance = $openingAdvances
    $productive = $openingProductiveAssets
    $fixedOther = $openingGoodwill + $openingOtherNet
    $rows = New-Object 'System.Collections.Generic.List[object]'
    $underlying = [decimal[]] @(for ($i = 0; $i -lt 10; $i++) { $nineMonths[$i] + $q4[$i] })
    $bankLicenses = $underlying[8] * [decimal] .10
    $bankRecurring = $underlying[8] - $bankLicenses
    $discount = [decimal] 1
    $discountStep = [decimal] 1 / (1 + $Rate)
    $pv = [decimal] 0
    $previousRevenue = Add-Values $underlying
    $q4M = Add-Values $q4[0..5]
    $q4F = Add-Values $q4[6..8]
    $q4Total = Add-Values $q4
    $inputSavings = [decimal] $Inputs.RetainedSavings - [decimal] .45
    $savingsRamp = [decimal[]] (.20,.55,.80,.95,1,1,1,.98,.96,.94)
    $growthFade = [decimal[]] (.70,.90,1,1,1,1,1,.85,.65,.45)
    $sectorFactor = 1 + $sectorTrend
    $depth = [decimal] $Inputs.CycleDepth
    $troughShock = (1 - $depth) / $sectorFactor - 1
    $recoveryShock = (1 - $depth * [decimal] .30) / ($sectorFactor * $sectorFactor) - 1
    $cycle = [decimal[]] (0, 0, $troughShock, $recoveryShock, 0, 0, 0, 0, 0, 0)

    for ($year = 1; $year -le 10; $year++) {
        $previousUnderlying = $underlying.Clone()
        $c = $cycle[$year - 1]
        $drivers = @{}
        foreach ($key in @('GPV','CloverYield','Seats','Attach','SMB','Enterprise','EnterpriseYield','Wholesale','WholesaleYield','Digital','DigitalFee','Issuer','IssuerFee','Bank','BankPrice','Licenses')) {
            $drivers[$key] = Profile $Case[$key] $year
        }
        $fade = $growthFade[$year - 1] / 100
        $drivers.GPV += [decimal] $Inputs.MerchantVolumeShift * $fade
        $drivers.Enterprise += [decimal] $Inputs.MerchantVolumeShift * $fade
        $drivers.CloverYield += [decimal] $Inputs.CloverYieldShift * $fade
        $drivers.Attach += [decimal] $Inputs.CloverAttachShift * $fade
        $drivers.Bank += [decimal] $Inputs.CoreVolumeShift * $fade
        $drivers.BankPrice += [decimal] $Inputs.CoreFeeShift * $fade
        $underlying[0] *= (1 + $drivers.GPV) * (1 + $drivers.CloverYield)
        $underlying[1] *= (1 + $drivers.Seats) * (1 + $drivers.Attach)
        $underlying[2] *= (1 + $drivers.Seats)
        $underlying[3] *= 1 + $drivers.SMB
        $underlying[4] *= (1 + $drivers.Enterprise) * (1 + $drivers.EnterpriseYield)
        $underlying[5] *= (1 + $drivers.Wholesale) * (1 + $drivers.WholesaleYield)
        $underlying[6] *= (1 + $drivers.Digital) * (1 + $drivers.DigitalFee)
        $underlying[7] *= (1 + $drivers.Issuer) * (1 + $drivers.IssuerFee)
        $bankRecurring *= (1 + $drivers.Bank) * (1 + $drivers.BankPrice)
        $bankLicenses *= 1 + $drivers.Licenses
        $underlying[8] = $bankRecurring + $bankLicenses
        $underlying[9] *= [decimal] 1.025

        $exposures = [decimal[]] (1,.15,1.1,1,1,1,.45,.35,.12,.1)
        $revenueLines = [decimal[]] @(for ($i = 0; $i -lt 10; $i++) {
            $revenueLine = $underlying[$i] * (1 + $c * $exposures[$i])
            if ($year -eq 1) { $revenueLine += $stub * ($q4[$i] - $q4[$i] * $underlying[$i] / $previousUnderlying[$i]) }
            $revenueLine
        })
        $merchant = Add-Values $revenueLines[0..5]
        $financial = Add-Values $revenueLines[6..8]
        $corporate = $revenueLines[9]
        $revenue = $merchant + $financial + $corporate
        $ratioYear = $year
        if ($HoldRatios -and $year -gt 7) { $ratioYear = 7 }
        $mc = [decimal[]] @(foreach ($key in @('MPeople','MDirect','MOther','MAlloc','MDA')) { Profile $Case[$key] $ratioYear })
        $fc = [decimal[]] @(foreach ($key in @('FPeople','FDirect','FOther','FAlloc','FDA')) { Profile $Case[$key] $ratioYear })
        # Trough losses and fixed-cost pressure; ratios normalize during recovery.
        $mc[0] -= $c * [decimal] .10
        $mc[1] -= $c * [decimal] .06
        $mc[3] -= $c * [decimal] .04
        $fc[0] -= $c * [decimal] .07
        $fc[3] -= $c * [decimal] .05
        $mc[1] += [decimal] $Inputs.MerchantCostShift * $savingsRamp[$ratioYear - 1] / 100
        $fc[0] += [decimal] $Inputs.FinancialCostShift * $savingsRamp[$ratioYear - 1] / 100
        $mcost = [decimal[]] @(for ($i = 0; $i -lt 5; $i++) {
            if ($year -eq 1) { ($merchant - $q4M * $stub) * $mc[$i] + $q4M * $stub * $q4MerchantCost[$i] }
            else { $merchant * $mc[$i] }
        })
        $fcost = [decimal[]] @(for ($i = 0; $i -lt 5; $i++) {
            if ($year -eq 1) { ($financial - $q4F * $stub) * $fc[$i] + $q4F * $stub * $q4FinancialCost[$i] }
            else { $financial * $fc[$i] }
        })
        $localFunding = $advance * $localFundingRatio * ($localFundingRates[$ratioYear - 1] + [decimal] $Inputs.LocalRateShift / 100)
        if ($HoldRatios -and $year -gt 7) { $localFunding = $merchant * $rows[6].LocalFunding / $rows[6].Merchant }
        $mIncome = $merchant - (Add-Values $mcost) - $localFunding
        $fIncome = $financial - (Add-Values $fcost)
        $corpCash = $revenue * (Profile $Case.Corp $ratioYear) - $inputSavings * $savingsRamp[$ratioYear - 1] * $revenue / [decimal] 23.5
        $corpDA = $revenue * (Profile $Case.CorpDA $ratioYear)
        $acquired = $legacyAmort[$year - 1]
        if ($year -eq 1) {
            $corpCash += $q4Total * $stub * ($q4CorporateCash - (Profile $Case.Corp 1))
            $corpDA += $q4Total * $stub * ($q4CorporateDA - (Profile $Case.CorpDA 1))
            $acquired += $stub * ($q4AcquiredDA - $legacyAmort[0] * $q4Total / $revenue)
        }
        if ($HoldRatios -and $year -gt 7) { $acquired = $revenue * $rows[6].AcquiredDA / $rows[6].Revenue }
        $da = $mcost[4] + $fcost[4] + $corpDA + $acquired
        $ebit = $mIncome + $fIncome - $corpCash - $corpDA - $acquired
        if ($HoldRatios -and $year -gt 7) {
            $heldDa = $revenue * $rows[6].DA / $rows[6].Revenue
            $heldEbit = $revenue * $rows[6].Margin
            $corpDA += $heldDa - $da
            $corpCash += $ebit - $heldEbit - ($heldDa - $da)
            $da = $heldDa
            $ebit = $heldEbit
        }
        $sbc = $revenue * [decimal] .0195
        $interest = $debt * ((Profile $Case.Rate $year) + [decimal] $Inputs.InterestShift / 100)
        $shield = $taxShields[$year - 1] * [decimal] $Inputs.TaxShieldTotal / [decimal] .40
        $cashTax = ($ebit - $interest) * $tax - $shield
        $netIncome = $ebit - $interest - $cashTax - $minorityIncomeRate * $revenue
        $capex = $revenue * ((Profile $Case.Capex $ratioYear) + [decimal] $Inputs.CapitalShift / 100)
        $endingWorking = $revenue * ((Profile $Case.WC $ratioYear) + [decimal] $Inputs.WorkingCapitalShift / 100)
        $endingAdvance = $merchant * ((Profile $Case.Advances $year) + [decimal] $Inputs.AdvanceShift / 100)
        $workingInvestment = $endingWorking - $working
        $otherInvestment = $endingAdvance - $advance
        $netInvestment = $capex - $da + $workingInvestment + $otherInvestment
        $netBorrow = $debtShare * $netInvestment
        $owner = $netIncome - $netInvestment + $netBorrow
        $openingDebtRow = $debt
        $productive += $capex - $da
        $working = $endingWorking
        $advance = $endingAdvance
        $debt += $netBorrow
        $equity += $netIncome - $owner
        $ic = $productive + $working + $advance + $fixedOther
        if ($ic - $debt - $equity -gt [decimal] .00000001 -or $ic - $debt - $equity -lt [decimal] -.00000001) { throw 'Balance sheet fails' }
        $discount *= $discountStep
        $pv += $owner * $discount
        $rows.Add([pscustomobject]@{
            Year=$year; CloverProc=$revenueLines[0]; CloverSoft=$revenueLines[1]; CloverHW=$revenueLines[2]; OtherSMB=$revenueLines[3]; Enterprise=$revenueLines[4]; Wholesale=$revenueLines[5]; Merchant=$merchant
            Digital=$revenueLines[6]; Issuer=$revenueLines[7]; Banking=$revenueLines[8]; Financial=$financial; Corporate=$corporate; Revenue=$revenue; Growth=$revenue/$previousRevenue-1
            MPeople=$mcost[0]; MDirect=$mcost[1]; MOther=$mcost[2]; MAllocated=$mcost[3]; MDA=$mcost[4]; LocalFunding=$localFunding; MerchantEBIT=$mIncome
            FPeople=$fcost[0]; FDirect=$fcost[1]; FOther=$fcost[2]; FAllocated=$fcost[3]; FDA=$fcost[4]; FinancialEBIT=$fIncome
            CorpCash=$corpCash; CorpDA=$corpDA; AcquiredDA=$acquired; EBIT=$ebit; Margin=$ebit/$revenue; SBCIncluded=$sbc; OpeningDebt=$openingDebtRow; Interest=$interest; Tax=$cashTax
            NI=$netIncome; DA=$da; Capex=$capex; WCInvestment=$workingInvestment; OtherInvestment=$otherInvestment; NetInvestment=$netInvestment; Borrow=$netBorrow; Owner=$owner
            WC=$working; Advances=$advance; Assets=$productive; FixedOther=$fixedOther; IC=$ic; Debt=$debt; Equity=$equity; Discount=$discount; PV=$owner*$discount
        })
        $previousRevenue = $revenue
    }
    $last = $rows[9]
    $terminalRevenue = $last.Revenue * (1 + $g)
    $terminalEbit = $last.EBIT * (1 + $g)
    $terminalInterest = $debt * ((Profile $Case.Rate 10) + [decimal] $Inputs.InterestShift / 100)
    $terminalNopat = $terminalEbit * (1 - $tax)
    $terminalNI = ($terminalEbit - $terminalInterest) * (1 - $tax) - $minorityIncomeRate * $terminalRevenue
    $terminalInvestment = $g / $rNew * $terminalNopat
    $terminalBorrow = $debtShare * $terminalInvestment
    $terminalOwner = $terminalNI - $terminalInvestment + $terminalBorrow
    $terminal = $terminalOwner / ($Rate - $g)
    $terminalDa = $last.DA * (1 + $g)
    $terminalWc = $last.WC * $g
    $terminalOther = $last.Advances * $g
    $terminalCapex = $terminalInvestment + $terminalDa - $terminalWc - $terminalOther
    $unfloored = ($pv + $terminal * $discount + [decimal] $Inputs.Excess) / $shares
    [pscustomobject]@{
        Rows=$rows; R=$rNew; L=$debtShare; G=$g; PvFlows=$pv; TerminalPV=$terminal*$discount; TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEbit; TerminalNopat=$terminalNopat
        TerminalInterest=$terminalInterest; TerminalNI=$terminalNI; TerminalInvestment=$terminalInvestment; TerminalBorrow=$terminalBorrow; TerminalOwner=$terminalOwner
        TerminalDA=$terminalDa; TerminalWC=$terminalWc; TerminalOther=$terminalOther; TerminalCapex=$terminalCapex; ReinvestRate=$g/$rNew
        Unfloored=$unfloored; Value=[decimal] [math]::Max([decimal] 0,$unfloored)
    }
}

function Value-Default([decimal] $Rate) {
    # Distressed sale proceeds at resolution, buyer's operating FCF capitalized
    # at the prescribed rate with zero growth. Matched settlement stays paired.
    $proceeds = $distressedYearCash / $Rate + $recoveryOther + $recoveryCash
    $residual = $proceeds - $openingDebt - $resolutionCosts - $incrementalPriorityClaims
    $factor = [decimal] 1
    $discountStep = [decimal] 1 / (1 + $Rate)
    for ($i=0;$i -lt $defaultYear;$i++) { $factor *= $discountStep }
    $unfloored = $residual * $factor / $shares
    [pscustomobject]@{Proceeds=$proceeds; Residual=$residual; Unfloored=$unfloored; Value=[decimal] [math]::Max([decimal] 0,$unfloored)}
}

function Weighted-Value($Inputs, [decimal] $Rate) {
    $weighted = $defaultProbability * (Value-Default $Rate).Value
    foreach ($case in $profiles.Values) { $weighted += [decimal] $case.Probability * (Value-Outcome $case $Inputs $Rate).Value }
    return $weighted
}

$r = $treasury + $erp
if ([decimal] 121 / [decimal] 1.10 / [decimal] 1.10 -ne [decimal] 100) { throw 'Discounting check failed' }
if ((Add-Values @($profiles.Values.Probability)) + $defaultProbability -ne 1) { throw 'Probabilities do not sum to 1' }
if ($r -ne [decimal] .0960) { throw 'Rate check failed' }
if ($Assumption) { '{0}={1}: weighted {2:N4}' -f $Assumption,$TestValue,(Weighted-Value $assumptions $r); return }

$summaries = foreach ($caseId in $profiles.Keys) {
    $case = $profiles[$caseId]
    $base = Value-Outcome $case $assumptions $r
    if ($WriteSchedules) {
        $base.Rows | Export-Csv -LiteralPath "$PSScriptRoot/02-model-$caseId.csv" -NoTypeInformation
        $base | Select-Object -Property * -ExcludeProperty Rows | Export-Csv -LiteralPath "$PSScriptRoot/02-model-$caseId-terminal.csv" -NoTypeInformation
    }
    [pscustomobject]@{ID=$caseId; Probability=$case.Probability; Value=$base.Value; Unfloored=$base.Unfloored; P5=$base.Rows[4].Revenue; P10=$base.Rows[9].Revenue; P10Growth=$base.Rows[9].Growth; P10Margin=$base.Rows[9].Margin
        P10Investment=$base.Rows[9].NetInvestment; TermInvestment=$base.TerminalInvestment; L=$base.L; Lower=(Value-Outcome $case $assumptions ($r-.01)).Value; Higher=(Value-Outcome $case $assumptions ($r+.01)).Value
        NoBorrow=(Value-Outcome $case $assumptions $r -NoBorrow).Value; Hold=(Value-Outcome $case $assumptions $r -HoldRatios).Value}
}
$summaries | ForEach-Object { '{0} p={1} value={2:N4} unfloored={3:N4} P5={4:N2} P10={5:N2} P10Growth={6:P2} P10Margin={7:P2} P10Inv={8:N2} TerminalInv={9:N2} L={10:P4}' -f $_.ID,$_.Probability,$_.Value,$_.Unfloored,$_.P5,$_.P10,$_.P10Growth,$_.P10Margin,$_.P10Investment,$_.TermInvestment,$_.L }
$summaries | ForEach-Object { '{0} r-100={1:N4} r+100={2:N4} NoBorrow={3:N4} Hold={4:N4}' -f $_.ID,$_.Lower,$_.Higher,$_.NoBorrow,$_.Hold }
$failure = Value-Default $r
$failure | Format-List
'Weighted value = {0:N4}' -f (Weighted-Value $assumptions $r)

$tests = foreach ($name in $ranges.Keys) {
    $low = [ordered]@{}; $high = [ordered]@{}
    foreach ($inputName in $assumptions.Keys) { $low[$inputName] = $assumptions[$inputName]; $high[$inputName] = $assumptions[$inputName] }
    $low[$name] = $ranges[$name][0]; $high[$name] = $ranges[$name][1]
    $lowValue = Weighted-Value $low $r; $highValue = Weighted-Value $high $r
    [pscustomobject]@{Assumption=$name; Kept=$assumptions[$name]; Low=$low[$name]; High=$high[$name]; LowValue=$lowValue; HighValue=$highValue; Spread=[math]::Abs([decimal] ($highValue-$lowValue))}
}
$tests = $tests | Sort-Object Spread -Descending
$tests | ForEach-Object { '{0}: {1} to {2}, ${3:N2} to ${4:N2}, spread ${5:N2}' -f $_.Assumption,$_.Low,$_.High,$_.LowValue,$_.HighValue,$_.Spread }
if ($WriteSchedules) { $tests | Export-Csv -LiteralPath "$PSScriptRoot/02-model-assumption-tests.csv" -NoTypeInformation }
