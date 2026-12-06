param(
    [ValidateSet('All','Annual','History')]
    [string]$Mode = 'All'
)
$ErrorActionPreference = 'Stop'

# Aurora FY2025 Form 10-K and Q3 2026 Form 10-Q. USD millions.
# Sales, cost of sales, R&D, SG&A, net income, D&A, capex, SBC,
# operating asset change, operating accrual change, CFO, derivative mark, other income.
$filings = [ordered]@{
    FY2023 = @(0,0,716,119,-796,21,15,160,1,22,-598,-20,59)
    FY2024 = @(0,0,676,110,-748,21,34,144,-22,-3,-611,-24,62)
    FY2025 = @(3,17,745,142,-816,30,31,188,-9,67,-581,29,56)
    YTD2025 = @(2,11,551,103,-610,17,23,140,-6,46,-435,12,41)
    YTD2026 = @(6,21,609,143,-727,18,92,160,-2,2,-554,-4,44)
}
$septemberCash = [decimal]141
$septemberInvestments = [decimal]893
$septemberPpe = [decimal]189
$septemberTechnology = [decimal]617
$rou = [decimal]81
$otherAssets = [decimal]86
$restrictedCash = [decimal]17
$otherOperatingLiabilities = [decimal]108
$operatingLeases = [decimal]80
$fundedDebt = [decimal]0
$reportedBookEquity = [decimal]1796
$sponsorDerivative = [decimal]23
$octoberClassA = [decimal]1730.329427
$octoberClassB = [decimal]290.118430
$restrictedShareUnits = [decimal]109
$options = [decimal]77
$optionStrike = [decimal]2.26
$researchShareReference = [decimal]4.16
$dilutedShares = [decimal]2164.616126
$treasury = [decimal]0.0493
$erp = [decimal]0.0462
$caseAnchors = @{
    A = [decimal]'6.447060063574257751262294978'
    B = [decimal]'-0.580898559104621228937793208'
    C = [decimal]'-0.526059758287138450900865521'
}
$originalMarketMiles2024 = [decimal]192.520
$fhwaGrowth = [decimal]0.013
$marketYears = 12
$steer2035Miles = [decimal]226
$steerMidAdoption = [decimal]0.08
$weighBRevenueMiles10 = [decimal]7.175
$refuteBGrossMilesPerTruck10 = [decimal]225
$atmGrossCeiling = [decimal]1000

# Model's bridge, conventions and forecast inputs. P1 is December 2026 and
# eleven months of the 2027 operating driver rates. P2 to P10 are full years.
$q4CashUse = [decimal]250
$q4Capex = [decimal]58
$q4PhysicalDa = [decimal]6
$operatingCash = [decimal]100
$decemberSales = [decimal]1.5
$decemberFee = [decimal]2
$decemberCost = [decimal]2.4
$federal = [decimal]0.21
$stateNetOfFederal = [decimal]0.04
$openingNol = [decimal]2688 / 2 + [decimal]850
$openingCredits = [decimal]248 / 2
$nolLimit = [decimal]0.80
$creditTaxFraction = [decimal]0.25
$creditThreshold = [decimal]0.025
$arDays = [decimal]30
$payableDays = [decimal]28
$workingAssetBase = [decimal]25
$workingAssetShare = [decimal]0.015
$physicalDaToResearch = [decimal]0.25
$physicalDaToAdmin = [decimal]0.10
$technologyExpiryYear = 9
$technologyFinalYearWeight = [decimal]7 / 12
$treasuryShock = [decimal]0.01
$distressWeight = [decimal]0.25
$distressCashAndProceeds = @(45,5,45,30)
$distressClaims = @(60,65,55)
$distressYear = 2

$cases = [ordered]@{
    A = @{
        Weight = [decimal]0.20; G = [decimal]0.035; R = [decimal]0.15; Anchor = 8; Impairment = 0
        SizeWeigh = @(3655,12431.25)
        FreightTrucks = @(320,480,500,475,400,300,200,150,125,100)
        FreightMiles = @(160,169,177,183,187,189,193,195,197,200)
        FreightPrice = @(2,2.02,2.04,2.05,2.07,2.08,2.10,2.11,2.12,2.13)
        FreightCost = @(2.18,1.75,1.61,1.60,1.60,1.62,1.64,1.66,1.68,1.70)
        LicenseTrucks = @(200,1250,4200,9200,17500,26500,36000,45000,51500,54200)
        LicenseMilesModel = @(180,186,194,203,210,215,220,222,224,225)
        LicenseMilesP10 = 215
        LicensePrice = @(0.85,0.85,0.86,0.87,0.88,0.88,0.87,0.86,0.85,0.84)
        LicenseCost = @(0.53,0.46,0.395,0.36,0.333,0.31,0.29,0.297,0.304,0.31)
        Network = @(34,42,56,82,100,125,160,175,190,205)
        CashResearch = @(660,690,745,805,880,970,1090,1240,1470,1560)
        ResearchSbc = @(170,178,190,200,215,238,265,295,320,342)
        CashAdmin = @(150,166,190,225,285,360,470,607,739,810)
        AdminSbc = @(47,52,58,65,77,90,110,132,150,165)
        Capex = @(190,185,135,126,135,153,170,188,204,213)
        PhysicalRate = @(0.14,0.14,0.14,0.14,0.14,0.14,0.14,0.14,0.14,0.14)
    }
    B = @{
        Weight = [decimal]0.40; G = [decimal]0.0325; R = $null; Anchor = 8; Impairment = 0
        SizeWeigh = @(1200,5022.50)
        FreightTrucks = @(285,440,470,455,420,370,310,265,230,200)
        FreightMiles = @(149,159,165,172,177,182,185,188,190,191)
        FreightPrice = @(2,2,2.01,2.02,2.03,2.04,2.05,2.06,2.07,2.08)
        FreightCost = @(2.22,1.88,1.75,1.67,1.66,1.66,1.68,1.69,1.73,1.75)
        LicenseTrucks = @(120,600,1280,2500,5100,8400,12800,17500,21600,23000)
        LicenseMilesModel = @(152,163,174,183,191,195,199,201,203,204)
        LicenseMilesP10 = 192
        LicensePrice = @(0.82,0.81,0.79,0.77,0.75,0.73,0.71,0.69,0.68,0.67)
        LicenseCost = @(0.64,0.56,0.50,0.448,0.415,0.384,0.355,0.343,0.336,0.332)
        Network = @(31,39,48,54,67,69,77,88,101,109)
        CashResearch = @(650,645,570,485,402,365,387,425,470,490)
        ResearchSbc = @(170,165,145,116,90,80,80,86,91,96)
        CashAdmin = @(145,143,135,131,131,143,168,198,232,257)
        AdminSbc = @(46,45,39,34,30,28,32,38,44,49)
        Capex = @(160,140,102,80,78,83,93,111,123,130)
        PhysicalRate = @(0.14,0.14,0.14,0.14,0.14,0.14,0.14,0.14,0.14,0.14)
    }
    C = @{
        Weight = [decimal]0.15; G = [decimal]0.0275; R = $null; Anchor = 9; Impairment = 500
        SizeWeigh = @(380,800)
        FreightTrucks = @(215,355,530,730,900,1140,1400,1600,1745,1805)
        FreightMiles = @(143,151,166,173,180,182,184,186,187,188)
        FreightPrice = @(2,2.01,2.02,2.04,2.06,2.09,2.12,2.14,2.15,2.16)
        FreightCost = @(2.31,1.98,1.77,1.66,1.60,1.55,1.50,1.48,1.48,1.48)
        LicenseTrucks = @(0) * 10; LicenseMilesModel = @(0) * 10; LicenseMilesP10 = 0
        LicensePrice = @(0) * 10; LicenseCost = @(0) * 10
        Network = @(28,31,31,27,25,25,26,27,28,28)
        CashResearch = @(540,275,121,69,51,44,43,42,41,41)
        ResearchSbc = @(152,96,51,23,13,10,9,8,8,8)
        CashAdmin = @(121,84,54,40,33,33,33,34,35,36)
        AdminSbc = @(42,28,17,10,8,7,7,7,7,7)
        Capex = @(135,72,58,65,73,80,85,89,92,95)
        PhysicalRate = @(0.14,0.16,0.18,0.185,0.185,0.185,0.185,0.185,0.185,0.185)
    }
}

function Get-CompoundFactor {
    param([decimal]$Rate, [int]$Term)
    $factor = [decimal]1
    for ($period = 1; $period -le $Term; $period++) { $factor *= 1 + $Rate }
    $factor
}
if ([math]::Round([decimal]100 / (Get-CompoundFactor 0.10 2), 6) -ne [decimal]82.644628) {
    throw 'Known decimal discount check failed.'
}

$ttm = foreach ($i in 0..12) {
    [decimal]$filings.FY2025[$i] + [decimal]$filings.YTD2026[$i] - [decimal]$filings.YTD2025[$i]
}
$filings.TTM = $ttm
$history = foreach ($key in $filings.Keys) {
    $sales, $cost, $research, $admin, $net, $da, $capex, $sbc, $assets, $liabilities, $cfo, $derivative, $other = [decimal[]]$filings[$key]
    $ebit = $sales - $cost - $research - $admin
    if ($net -ne $ebit + $derivative + $other) { throw "Income reconciliation failed for $key." }
    $wcInvestment = -($assets + $liabilities)
    [pscustomobject]@{
        Period = $key; Sales = $sales; Cost = $cost; Research = $research; Admin = $admin
        EBIT = $ebit; NI = $net; DA = $da; Capex = $capex; SBC = $sbc; WCInvestment = $wcInvestment
        CFO = $cfo; CFOLessCapex = $cfo - $capex
        OperatingOwnerCashProxy = $ebit + $da - $capex - $wcInvestment
    }
}
if ($Mode -eq 'History') { $history; return }

$rate = $treasury + $erp
$liquid = $septemberCash + $septemberInvestments - $q4CashUse * 2 / 3
$excess = $liquid - $operatingCash
$openingPpe = $septemberPpe + ($q4Capex - $q4PhysicalDa) * 2 / 3
$openingWorkingAssets = $otherAssets - $restrictedCash
$openingWc = $openingWorkingAssets - $otherOperatingLiabilities
$staticOperatingAssets = $operatingCash + $restrictedCash + $rou
$septemberCapital = $staticOperatingAssets + $septemberPpe + $septemberTechnology + $openingWc - $operatingLeases
$debtShare = $fundedDebt / $septemberCapital
if ($septemberCapital -ne ($reportedBookEquity + $sponsorDerivative - $septemberCash - $septemberInvestments + $operatingCash)) {
    throw 'September balance sheet reconciliation failed.'
}
$impliedShares = $octoberClassA + $octoberClassB + $restrictedShareUnits +
    $options * (1 - $optionStrike / $researchShareReference)
if ([math]::Round($impliedShares, 6) -ne $dilutedShares) { throw 'Research share estimate failed to reconcile.' }

function Get-OperatingRows {
    param($Inputs, [bool]$UseReinforce, [bool]$CostOnOperatingMiles, [bool]$ExactCredit, [switch]$HoldRatios, [decimal]$L = 0)
    $market = foreach ($i in 0..9) {
        $fraction = [decimal]1
        if ($i -eq 0) { $fraction = [decimal]11 / 12 }
        $freightMiles = [decimal]$Inputs.FreightTrucks[$i] * [decimal]$Inputs.FreightMiles[$i] * $fraction / 1000
        $originalMiles = [decimal]$Inputs.LicenseMilesModel[$i]
        $paidMiles = $originalMiles
        if ($UseReinforce -and $i -ge 2) {
            $weight = [math]::Min([decimal]1, [decimal]($i - 1) / 6)
            $paidMiles += ([decimal]$Inputs.LicenseMilesP10 - [decimal]$Inputs.LicenseMilesModel[9]) * $weight
        }
        $billable = [decimal]$Inputs.LicenseTrucks[$i] * $paidMiles * $fraction / 1000
        $costEquivalent = $billable
        if ($CostOnOperatingMiles) {
            # The original equivalent-mile unit cost calibrates the total
            # spend at the operating activity that Reinforce left in place.
            $costEquivalent = [decimal]$Inputs.LicenseTrucks[$i] * $originalMiles * $fraction / 1000
        }
        $freight = $freightMiles * [decimal]$Inputs.FreightPrice[$i]
        $licenseCost = $costEquivalent * [decimal]$Inputs.LicenseCost[$i]
        $cashCost = $freightMiles * [decimal]$Inputs.FreightCost[$i] + $licenseCost + [decimal]$Inputs.Network[$i]
        if ($i -eq 0) {
            $freight += $decemberSales
            $cashCost += $decemberSales / $decemberFee * $decemberCost
        }
        $license = $billable * [decimal]$Inputs.LicensePrice[$i]
        [pscustomobject]@{ Freight = $freight; License = $license; Sales = $freight + $license; DirectCash = $cashCost; LicenseCost = $licenseCost; LicenseMiles = $billable }
    }

    $amortizableRevenue = [decimal]0
    for ($i = 0; $i -lt $technologyExpiryYear; $i++) {
        $timing = [decimal]1
        if ($i -eq ($technologyExpiryYear - 1)) { $timing = $technologyFinalYearWeight }
        $amortizableRevenue += $market[$i].Sales * $timing
    }
    $technology = $septemberTechnology
    $netPpe = $openingPpe
    $netWc = $openingWc
    $taxNol = $openingNol
    $taxCredits = $openingCredits
    $debt = $fundedDebt
    $equity = $staticOperatingAssets + $netPpe + $technology + $netWc - $operatingLeases - $debt
    $priorSales = [decimal]0
    $anchor = $null

    for ($i = 0; $i -lt 10; $i++) {
        $year = $i + 1
        $sales = $market[$i].Sales
        $capex = [decimal]$Inputs.Capex[$i]
        $physicalDep = ($netPpe + $capex / 2) * [decimal]$Inputs.PhysicalRate[$i]
        $bookAmortization = [decimal]0
        if ($year -lt $technologyExpiryYear) {
            $bookAmortization = ($septemberTechnology - [decimal]$Inputs.Impairment) * $sales / $amortizableRevenue
        }
        if ($year -eq $technologyExpiryYear) { $bookAmortization = $technology }
        $impairment = [decimal]0
        if ($year -eq 2) { $impairment = [decimal]$Inputs.Impairment }
        $sbc = [decimal]$Inputs.ResearchSbc[$i] + [decimal]$Inputs.AdminSbc[$i]
        $cashResearch = [decimal]$Inputs.CashResearch[$i]
        $cashAdmin = [decimal]$Inputs.CashAdmin[$i]
        $workingAssets = $workingAssetBase + $sales * ($arDays / 365 + $workingAssetShare)
        $workingLiabilities = ($market[$i].DirectCash + $cashResearch + $cashAdmin) * $payableDays / 365
        if ($HoldRatios -and $year -gt $Inputs.Anchor) {
            $scale = $sales / $anchor.Sales
            $capex = $anchor.Capex * $scale
            $physicalDep = $anchor.DA * $scale - $bookAmortization
            $workingAssets = $anchor.WorkingAssets * $scale
            $workingLiabilities = $anchor.WorkingLiabilities * $scale
        }
        $research = $cashResearch + [decimal]$Inputs.ResearchSbc[$i] + $physicalDep * $physicalDaToResearch
        $admin = $cashAdmin + [decimal]$Inputs.AdminSbc[$i] + $physicalDep * $physicalDaToAdmin
        $costOfSales = $market[$i].DirectCash + $bookAmortization + $physicalDep * (1 - $physicalDaToResearch - $physicalDaToAdmin)
        if ($HoldRatios -and $year -gt $Inputs.Anchor) { $costOfSales = $sales * (1 - $anchor.Margin) - $research - $admin }
        $gross = $sales - $costOfSales
        $ebit = $gross - $research - $admin
        if ($debt -ne 0) { throw 'Funded debt requires an opening interest rate.' }
        $taxableIncome = $ebit + $bookAmortization
        $tax = [decimal]0
        $nolUsed = [decimal]0
        $creditsUsed = [decimal]0
        if ($taxableIncome -gt 0) {
            $nolUsed = [math]::Min($taxNol, $taxableIncome * $nolLimit)
            $regularTax = ($taxableIncome - $nolUsed) * $federal
            $threshold = [decimal]0
            if ($ExactCredit) { $threshold = $creditThreshold }
            $creditLimit = $regularTax - [math]::Max([decimal]0, $regularTax - $threshold) * $creditTaxFraction
            $creditsUsed = [math]::Min($taxCredits, $creditLimit)
            $taxNol -= $nolUsed
            $taxCredits -= $creditsUsed
            $tax = $regularTax - $creditsUsed + $taxableIncome * $stateNetOfFederal
        } else {
            $taxNol -= $taxableIncome
        }
        $normalizedNi = $ebit - $tax
        $ni = $normalizedNi - $impairment
        $da = $physicalDep + $bookAmortization
        $newWc = $workingAssets - $workingLiabilities
        $wcInvestment = $newWc - $netWc
        $netInvestment = $capex - $da + $wcInvestment
        $borrowing = $L * $netInvestment
        $flow = $normalizedNi + $da - $capex - $wcInvestment + $borrowing
        $equity += $ni - $flow
        $debt += $borrowing
        $technology -= $bookAmortization + $impairment
        $netPpe += $capex - $physicalDep
        $netWc = $newWc
        $assets = $staticOperatingAssets + $workingAssets + $netPpe + $technology
        $liabilities = $operatingLeases + $workingLiabilities + $debt
        $gap = $assets - $liabilities - $equity
        if ([math]::Abs($gap) -gt [decimal]0.0000001 -or $netPpe -lt 0 -or $technology -lt 0) {
            throw "Operating balance check failed in P$year."
        }
        $growth = [decimal]0
        if ($priorSales -gt 0) { $growth = $sales / $priorSales - 1 }
        $row = [pscustomobject]@{
            Period = $year; Freight = $market[$i].Freight; License = $market[$i].License; Sales = $sales; Growth = $growth
            DirectCash = $market[$i].DirectCash; LicenseCost = $market[$i].LicenseCost; LicenseMiles = $market[$i].LicenseMiles
            Gross = $gross; Research = $research; Admin = $admin; SBC = $sbc; EBIT = $ebit; Margin = $ebit / $sales
            Tax = $tax; NI = $ni; NormalizedNI = $normalizedNi; DA = $da; AcquisitionDA = $bookAmortization
            Capex = $capex; WCInvestment = $wcInvestment; NetInvestment = $netInvestment; Borrowing = $borrowing
            Flow = $flow; PV = $flow / (Get-CompoundFactor $rate $year); Technology = $technology; PPE = $netPpe
            WorkingAssets = $workingAssets; WorkingLiabilities = $workingLiabilities; Assets = $assets
            Liabilities = $liabilities; Equity = $equity; BalanceGap = $gap
            NOL = $taxNol; Credits = $taxCredits; NOLUsed = $nolUsed; CreditsUsed = $creditsUsed
        }
        if ($year -eq $Inputs.Anchor) { $anchor = $row }
        $priorSales = $sales
        $row
    }
}

function Get-EquityValue {
    param($Rows, $Inputs, [decimal]$Discount, [decimal]$L)
    $rNew = $Discount
    if ($null -ne $Inputs.R) { $rNew = [decimal]$Inputs.R }
    $g = [decimal]$Inputs.G
    if ($Discount -le $g -or $rNew -le $g) { throw 'Invalid terminal spread.' }
    $last = $Rows[9]
    $p11Sales = $last.Sales * (1 + $g)
    $p11Nopat = $last.EBIT * (1 + $g) * (1 - $federal - $stateNetOfFederal)
    $terminalInvestment = $g / $rNew * $p11Nopat
    $p11Flow = $p11Nopat - (1 - $L) * $terminalInvestment
    $terminal = $p11Flow / ($Discount - $g)
    $terminalPv = $terminal / (Get-CompoundFactor $Discount 10)
    $earlyPv = [decimal]0
    $contributed = [decimal]0
    foreach ($row in $Rows) {
        $earlyPv += $row.Flow / (Get-CompoundFactor $Discount $row.Period)
        $contributed += [math]::Max([decimal]0, -$row.Flow)
    }
    $rawEquity = $earlyPv + $terminalPv + $excess
    [pscustomobject]@{
        Discount = $Discount; R = $rNew; ReinvestmentRate = $g / $rNew
        Sales11 = $p11Sales; Nopat11 = $p11Nopat; Reinvestment11 = $terminalInvestment; Flow11 = $p11Flow
        Terminal = $terminal; TerminalPV = $terminalPv; PeriodPV = $earlyPv; Equity = $rawEquity
        RawPerShare = $rawEquity / $dilutedShares; PerShare = [math]::Max([decimal]0, $rawEquity / $dilutedShares)
        Contributions = $contributed
    }
}

$sumProbability = $distressWeight
$results = foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $sumProbability += $case.Weight
    $preReinforce = @(Get-OperatingRows $case $false $false $false -L $debtShare)
    $rebuild = @(Get-OperatingRows $case $true $false $false -L $debtShare)
    $costFix = @(Get-OperatingRows $case $true $true $false -L $debtShare)
    $corrected = @(Get-OperatingRows $case $true $true $true -L $debtShare)
    $noBorrow = @(Get-OperatingRows $case $true $true $true -L 0)
    $held = @(Get-OperatingRows $case $true $true $true -HoldRatios -L $debtShare)
    $oldValue = Get-EquityValue $rebuild $case $rate $debtShare
    $newValue = Get-EquityValue $corrected $case $rate $debtShare
    if ([math]::Abs($oldValue.RawPerShare - $caseAnchors[$id]) -gt [decimal]0.000000000001) {
        throw "Independent reproduction failed for $id."
    }
    [pscustomobject]@{
        Id = $id; Weight = $case.Weight; Prior = Get-EquityValue $preReinforce $case $rate $debtShare
        Rebuilt = $oldValue; MilesFix = Get-EquityValue $costFix $case $rate $debtShare
        Final = $newValue
        Low = Get-EquityValue $corrected $case ($rate - $treasuryShock) $debtShare
        High = Get-EquityValue $corrected $case ($rate + $treasuryShock) $debtShare
        NoBorrow = Get-EquityValue $noBorrow $case $rate 0; Held = Get-EquityValue $held $case $rate $debtShare
        Sales5Gap = $corrected[4].Sales / [decimal]$case.SizeWeigh[0] - 1
        Sales10Gap = $corrected[9].Sales / [decimal]$case.SizeWeigh[1] - 1
        FundingBeyondExcessAndATM = [math]::Max([decimal]0,$newValue.Contributions - $excess - $atmGrossCeiling)
        FinalRows = $corrected; ReinforceRows = $rebuild; HeldRows = $held
    }
}
if ($sumProbability -ne 1) { throw 'Probabilities must sum to one.' }

$recoverable = [decimal]0
foreach ($proceed in $distressCashAndProceeds) { $recoverable += [decimal]$proceed }
foreach ($claim in $distressClaims) { $recoverable -= [decimal]$claim }
$dRaw = $recoverable / (Get-CompoundFactor $rate $distressYear) / $dilutedShares
if ([math]::Round($dRaw, 6) -ne [decimal]'-0.021172') { throw 'Independent reproduction of D failed.' }
$dFloored = [math]::Max([decimal]0, $dRaw)
$weights = [ordered]@{ Model = $distressWeight * $dFloored; Reinforce = $distressWeight * $dFloored; MilesFix = $distressWeight * $dFloored; Final = $distressWeight * $dFloored }
foreach ($result in $results) {
    $weights.Model += $result.Weight * $result.Prior.PerShare
    $weights.Reinforce += $result.Weight * $result.Rebuilt.PerShare
    $weights.MilesFix += $result.Weight * $result.MilesFix.PerShare
    $weights.Final += $result.Weight * $result.Final.PerShare
}
if ([math]::Abs($weights.Reinforce - [decimal]'1.2894120127148515502524589956') -gt [decimal]0.000000000001) {
    throw 'Independent reproduction of Reinforce failed.'
}
if ($Mode -eq 'Annual') {
    foreach ($result in $results) {
        foreach ($row in $result.FinalRows) { $row | Select-Object @{Name='Id';Expression={$result.Id}},* }
    }
    return
}
$results
$midIndustryMiles = $steer2035Miles * $steerMidAdoption
$refuteBOperatingMiles = [decimal]$cases.B.LicenseTrucks[9] * $refuteBGrossMilesPerTruck10 / 1000000
[pscustomobject]@{
    Id = 'Total'; Rates = @($treasury,$erp,$rate); Probability = $sumProbability
    Excess = $excess; DebtShare = $debtShare; ShareCount = $dilutedShares
    DRecovery = $recoverable; DRaw = $dRaw; DValue = $dFloored
    Model = $weights.Model; Reinforce = $weights.Reinforce; MilesFix = $weights.MilesFix; Final = $weights.Final
    MilesEffect = $weights.MilesFix - $weights.Reinforce; CreditEffect = $weights.Final - $weights.MilesFix
    MarketMiles2036 = $originalMarketMiles2024 * (Get-CompoundFactor $fhwaGrowth $marketYears)
    MidIndustryMiles2035 = $midIndustryMiles
    WeighBShareOfMidIndustry = $weighBRevenueMiles10 / $midIndustryMiles
    RefuteBShareOfMidIndustry = $refuteBOperatingMiles / $midIndustryMiles
}
