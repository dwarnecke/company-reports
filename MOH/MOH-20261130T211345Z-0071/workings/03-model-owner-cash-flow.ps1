$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# USD millions, except percentage inputs, shares (millions), and per-share outputs.
# Treasury Daily Par Yield Curve (2026-11-30) and Damodaran home page (2026-11-01).
$valuationDate = [datetime]'2026-11-30'
$treasuryYield = 0.0493d
$equityPremium = 0.0441d
$discountRate = $treasuryYield + $equityPremium
$shares = 52.5d
$probabilities = [ordered]@{ A = 0.55d; B = 0.25d; C = 0.15d; D = 0.05d }

# September 2026 10-Q, p. 4 and pp. 30-34. Current finance lease uses FY2025 proxy.
$base = @{
    Cash = 4479d; Investments = 4100d; Restricted = 345d; ParentCash = 608d; ParentMinimum = 300d
    Receivables = 3359d; Prepaid = 576d; Claims = 4988d; Government = 1141d; Accrued = 1183d; Deferred = 82d
    Fixed = 324d; GoodwillIntangibles = 2073d; TaxAsset = 267d; OtherAssets = 129d; OtherLiabilities = 153d
    Notes = 3771d; LongFinanceLease = 179d; CurrentFinanceLease = 25d; Equity = 4155d
}
$excess = $base.ParentCash - $base.ParentMinimum
$openingDebt = $base.Notes + $base.LongFinanceLease + $base.CurrentFinanceLease
$invested = $base.Equity + $openingDebt - $excess
$leverage = $openingDebt / $invested
$taxRate = 0.255d
$passthroughRate = 0.047d
$investmentYield = [decimal[]]@(0.044d, 0.043d, 0.042d, 0.041d, 0.04d, 0.04d, 0.04d, 0.04d, 0.04d, 0.04d)
$otherServiceCostRate = 0.89d
$decemberMcrUplift = [decimal[]]@(0.004d, 0.008d, 0.045d)
$beginPremium = [decimal[]]@(33025d, 6323d, 2646d, 6d)
$startPremium = 42000d
# Q4 2026 allocation of $11,127m from guidance less the filed 9M amount.
$q4Premium = [decimal[]]@(8850d, 1625d, 652d, 0d)
$q4Mcr = [decimal[]]@(0.937d, 0.947d, 0.961d, 1d)
$q4Admin = 645d
$q4Sbc = 30d
$q4ServiceRevenue = 23d
$q4TangibleDa = 30d
$q4IntangibleDa = 7d
$q4Capex = 28d
$q4Yield = 0.045d
$q4DebtCost = 0.0535d
$service27 = 92d
$serviceGrowth = 0.025d
$ongoingSbcShare = 0.0024d
# Current lease portion for September 2025 also uses the FY2025 note proxy.
$sep25Invested = 4191d + 3664d + 188d + 25d
# FY2026 Q3 release, reconciliation, and the actual 9M adjusted and GAAP results.
$q4CompanyGaap = 122d - 112d
$q4CompanyAdjusted = 270d - 243d
# Management identified $1bn traditional MAPD runoff. Florida/Cali/program adjustments are judgments.
$legacyMedicaid26 = $beginPremium[0] - 1000d
$duals26 = $beginPremium[1] - 1000d
$calendarIntangibleDa = [decimal[]]@(28d, 24d, 22d, 20d, 17d, 15d, 13d, 11d, 10d, 9d)
$preFadePeriod = 5
$distressTime = 3
$distressAssets = 15652d
$distressLiabilities = 11497d
$distressGoodwillIntangibles = 2073d
$distressTaxAssets = 267d
$distressCollectionHaircut = 0.35d
$distressOtherAssetsAtRisk = 3359d + 576d + 324d + 129d
$distressEstateCosts = 350d
$distressClaimsCapitalLeakage = 350d

# Calendar FY2027-36 drivers. Rate and member figures are independent changes.
# The FY2027 Medicaid program adjustment excludes the separately modeled Florida premium.
$scenarios = [ordered]@{
    A = @{
        Name = 'Rate Realignment'; Growth = 0.030d; Florida27 = 3850d
        MdRate = [decimal[]]@(6d,5d,4.8d,4.4d,4d,3.8d,3.6d,3.4d,3.3d,3.2d)
        MdVolume = [decimal[]]@(-3d,-1.5d,-0.5d,0d,0.2d,0.25d,0.2d,0d,-0.1d,-0.15d)
        MdScope = [decimal[]]@(1150d,600d,1200d,250d,0d,0d,0d,0d,0d,0d)
        McRate = [decimal[]]@(4.5d,4.5d,4d,3.8d,3.6d,3.4d,3.2d,3.1d,3d,3d)
        McVolume = [decimal[]]@(4.5d,4d,3d,2.5d,2d,1.8d,1.5d,1d,0.7d,0.5d)
        ExRate = [decimal[]]@(15d,5d,4.5d,4d,3.8d,3.5d,3.4d,3.3d,3.2d,3.1d)
        ExVolume = [decimal[]]@(-45d,3d,3d,2d,1.5d,1d,0.5d,0.2d,0d,0d)
        MdMcr = [decimal[]]@(92.6d,91.8d,91.0d,90.8d,90.8d,90.9d,91.0d,91.05d,91.1d,91.15d)
        McMcr = [decimal[]]@(91.7d,91.0d,90.4d,90.2d,90.2d,90.3d,90.4d,90.5d,90.55d,90.6d)
        ExMcr = [decimal[]]@(90.8d,89.0d,88.0d,87.8d,87.8d,88.2d,88.5d,88.5d,88.6d,88.6d)
        Admin = [decimal[]]@(6.65d,6.60d,6.55d,6.54d,6.52d,6.53d,6.55d,6.56d,6.57d,6.58d)
        Capex = [decimal[]]@(0.26d,0.27d,0.28d,0.28d,0.28d,0.275d,0.27d,0.27d,0.27d,0.27d)
        TangibleDa = [decimal[]]@(0.265d,0.265d,0.26d,0.26d,0.26d,0.258d,0.255d,0.255d,0.255d,0.255d)
        Liquidity = [decimal[]]@(20.60d,20.65d,20.60d,20.55d,20.50d,20.45d,20.40d,20.35d,20.30d,20.30d)
        ClaimFloat = [decimal[]]@(11.90d,11.95d,11.95d,11.95d,11.95d,11.95d,11.95d,11.95d,11.95d,11.95d)
        DebtCost = [decimal[]]@(5.35d,5.35d,5.72d,5.74d,6.20d,6.35d,6.75d,6.75d,6.75d,6.75d)
    }
    B = @{
        Name = 'Funding Reset'; Growth = 0.025d; Florida27 = 3750d
        MdRate = [decimal[]]@(5.5d,4.6d,4.4d,4.0d,3.7d,3.5d,3.4d,3.3d,3.2d,3.1d)
        MdVolume = [decimal[]]@(-4.7d,-3.2d,-2.8d,-1.8d,-1.2d,-0.8d,-0.65d,-0.6d,-0.6d,-0.6d)
        MdScope = [decimal[]]@(650d,350d,-550d,-450d,-200d,0d,0d,0d,0d,0d)
        McRate = [decimal[]]@(4.2d,4.2d,3.8d,3.7d,3.5d,3.3d,3.1d,3d,2.9d,2.8d)
        McVolume = [decimal[]]@(3.5d,3d,2.5d,2d,1.5d,1d,0.7d,0.5d,0.3d,0.2d)
        ExRate = [decimal[]]@(15d,5d,4.5d,4d,3.6d,3.5d,3.2d,3.1d,3.0d,2.9d)
        ExVolume = [decimal[]]@(-49d,-1d,0d,0d,0d,0d,-0.25d,-0.25d,-0.25d,-0.25d)
        MdMcr = [decimal[]]@(92.9d,92.95d,93.0d,93.0d,92.9d,92.9d,92.85d,92.8d,92.8d,92.8d)
        McMcr = [decimal[]]@(91.9d,91.7d,91.6d,91.5d,91.4d,91.4d,91.4d,91.4d,91.4d,91.4d)
        ExMcr = [decimal[]]@(92.0d,91.2d,90.5d,90.2d,90.2d,90.2d,90.2d,90.2d,90.2d,90.2d)
        Admin = [decimal[]]@(6.69d,6.68d,6.69d,6.70d,6.68d,6.66d,6.64d,6.63d,6.63d,6.63d)
        Capex = [decimal[]]@(0.25d,0.25d,0.24d,0.24d,0.24d,0.24d,0.24d,0.24d,0.24d,0.24d)
        TangibleDa = [decimal[]]@(0.26d,0.26d,0.255d,0.25d,0.245d,0.24d,0.237d,0.235d,0.235d,0.235d)
        Liquidity = [decimal[]]@(20.85d,21.00d,21.10d,21.15d,21.10d,21.00d,20.95d,20.90d,20.85d,20.85d)
        ClaimFloat = [decimal[]]@(11.90d,11.95d,12.00d,12.05d,12.05d,12.05d,12.05d,12.05d,12.05d,12.05d)
        DebtCost = [decimal[]]@(5.35d,5.35d,5.88d,5.90d,6.36d,6.62d,7.25d,7.25d,7.25d,7.25d)
    }
    C = @{
        Name = 'Contract Displacement'; Growth = 0.025d; Florida27 = 3850d
        MdRate = [decimal[]]@(5.8d,4.9d,4.7d,4.2d,4d,3.7d,3.5d,3.3d,3.2d,3.15d)
        MdVolume = [decimal[]]@(-3d,-1.5d,-0.75d,0d,0d,0d,-0.25d,-0.35d,-0.5d,-0.55d)
        MdScope = [decimal[]]@(1050d,-3900d,-500d,250d,200d,0d,0d,0d,0d,0d)
        McRate = [decimal[]]@(4.5d,4.2d,4.0d,3.8d,3.6d,3.4d,3.2d,3.0d,3.0d,2.9d)
        McVolume = [decimal[]]@(4.5d,-9d,-3d,2.0d,1.4d,1.0d,0.6d,0.4d,0.3d,0.2d)
        ExRate = [decimal[]]@(15d,5d,4.5d,4d,3.6d,3.5d,3.2d,3.1d,3.0d,2.9d)
        ExVolume = [decimal[]]@(-45d,1d,1d,1d,0.5d,0.3d,0d,0d,0d,0d)
        MdMcr = [decimal[]]@(92.65d,92.3d,92.2d,92.1d,92.1d,92.12d,92.15d,92.17d,92.18d,92.2d)
        McMcr = [decimal[]]@(91.7d,92.0d,91.8d,91.4d,91.25d,91.2d,91.2d,91.2d,91.2d,91.2d)
        ExMcr = [decimal[]]@(91.0d,90.0d,89.6d,89.2d,89d,89d,89d,89d,89d,89d)
        Admin = [decimal[]]@(6.67d,7.14d,7.02d,6.92d,6.82d,6.77d,6.75d,6.75d,6.75d,6.75d)
        Capex = [decimal[]]@(0.26d,0.25d,0.25d,0.25d,0.25d,0.25d,0.25d,0.25d,0.25d,0.25d)
        TangibleDa = [decimal[]]@(0.265d,0.27d,0.27d,0.265d,0.26d,0.255d,0.25d,0.25d,0.25d,0.25d)
        Liquidity = [decimal[]]@(20.65d,21.15d,21.30d,21.20d,21.05d,20.95d,20.90d,20.90d,20.90d,20.90d)
        ClaimFloat = [decimal[]]@(11.9d,12.15d,12.05d,11.95d,11.9d,11.9d,11.9d,11.9d,11.9d,11.9d)
        DebtCost = [decimal[]]@(5.35d,5.35d,6.00d,6.05d,6.55d,6.85d,7.50d,7.50d,7.50d,7.50d)
    }
}
# Year-end historic equity, notes and total finance leases. Same $300m parent floor.
$historical = @(
    @{ Year = 2022; Equity = 2964d; Notes = 2176d; Leases = 237d; Parent = 375d; Ebit = 1173d; TaxPaid = 0d; Pretax = 1063d }
    @{ Year = 2023; Equity = 4215d; Notes = 2180d; Leases = 226d; Parent = 742d; Ebit = 1573d; TaxPaid = 405d; Pretax = 1464d }
    @{ Year = 2024; Equity = 4496d; Notes = 2923d; Leases = 218d; Parent = 445d; Ebit = 1707d; TaxPaid = 379d; Pretax = 1589d }
    @{ Year = 2025; Equity = 4069d; Notes = 3766d; Leases = 209d; Parent = 223d; Ebit = 781d; TaxPaid = 275d; Pretax = 589d }
    @{ Year = 2026; Equity = 4155d; Notes = 3771d; Leases = 204d; Parent = 608d; Ebit = 172d; TaxPaid = 0d; Pretax = -41d }
)

function Sum-Decimal($Values) {
    $total = 0d
    foreach ($value in $Values) { $total += [decimal]$value }
    return $total
}
function Present-Value([decimal]$cash, [decimal]$rate, [int]$years) {
    $factor = 1d
    for ($i = 0; $i -lt $years; $i++) { $factor *= (1d + $rate) }
    return $cash / $factor
}
function Tax([decimal]$pretax) { return [math]::Max(0d, $pretax * $taxRate) }
function Annual-Growth([decimal]$value, [decimal]$ratePct, [decimal]$volumePct) {
    return $value * (1d + $ratePct / 100d) * (1d + $volumePct / 100d)
}
function Show-Money($number) {
    return ([decimal]$number).ToString('0.0', [cultureinfo]::InvariantCulture)
}
function Show-Pct($number) { return (Show-Money (100d * $number)) + '%' }
if ((Present-Value 121d 0.10d 2) -ne 100d -or (Annual-Growth 100d 10d 0d) -ne 110d) {
    throw 'Known decimal check failed.'
}
if ((Sum-Decimal $probabilities.Values) -ne 1d) { throw 'Probability check failed.' }

$originalLiquid = $base.Cash + $base.Investments + $base.Restricted - $excess
$q4Medical = 0d
for ($i = 0; $i -lt 3; $i++) { $q4Medical += $q4Premium[$i] * $q4Mcr[$i] }
$q4DAndA = $q4TangibleDa + $q4IntangibleDa
$q4InvestmentIncome = $originalLiquid * $q4Yield / 4d
$q4Ebit = (Sum-Decimal $q4Premium) - $q4Medical + $q4InvestmentIncome + $q4ServiceRevenue * (1d - $otherServiceCostRate) - $q4Admin - $q4DAndA
$q4Pretax = $q4Ebit - $openingDebt * $q4DebtCost / 4d
$q4Ni = $q4Pretax - (Tax $q4Pretax)
$bridgeCash = ($q4Ni + $q4DAndA - $q4Capex) * 2d / 3d
$bridgeTangible = ($q4Capex - $q4TangibleDa) * 2d / 3d
$bridgeIntangible = -$q4IntangibleDa * 2d / 3d
$openingEquity = $base.Equity - $excess + $q4Ni * 2d / 3d
$openingLiquid = $originalLiquid + $bridgeCash
$openingFixed = $base.Fixed + $bridgeTangible
$openingIntangible = $base.GoodwillIntangibles + $bridgeIntangible
$openingOpAccrued = $base.Accrued - $base.CurrentFinanceLease
$openingOpLiquidityWc = $openingLiquid + $base.Receivables + $base.Prepaid - $base.Claims - $base.Government - $openingOpAccrued - $base.Deferred
$otherNetOp = $base.TaxAsset + $base.OtherAssets - $base.OtherLiabilities
if ([math]::Abs($openingOpLiquidityWc + $openingFixed + $openingIntangible + $otherNetOp - $openingDebt - $openingEquity) -gt 0.000001d) { throw 'Opening balance sheet fails.' }

function Forecast-Operating($scenario) {
    $calendar = @()
    $oldMedicaid = $beginPremium[0]
    $oldMedicare = $beginPremium[1]
    $oldMarket = $beginPremium[2]
    for ($i = 0; $i -lt 10; $i++) {
        if ($i -eq 0) {
            $md = (Annual-Growth $legacyMedicaid26 $scenario.MdRate[$i] $scenario.MdVolume[$i]) + $scenario.MdScope[$i] + $scenario.Florida27
            $mc = Annual-Growth $duals26 $scenario.McRate[$i] $scenario.McVolume[$i]
        } else {
            $md = (Annual-Growth $oldMedicaid $scenario.MdRate[$i] $scenario.MdVolume[$i]) + $scenario.MdScope[$i]
            $mc = Annual-Growth $oldMedicare $scenario.McRate[$i] $scenario.McVolume[$i]
        }
        $market = Annual-Growth $oldMarket $scenario.ExRate[$i] $scenario.ExVolume[$i]
        $premium = $md + $mc + $market
        $prior = [decimal[]]@($md,$mc,$market)
        $ratios = [decimal[]]@(($scenario.MdMcr[$i] / 100d), ($scenario.McMcr[$i] / 100d), ($scenario.ExMcr[$i] / 100d))
        $medical = 0d
        $decemberClaims = 0d
        for ($s = 0; $s -lt 3; $s++) {
            $medical += $prior[$s] * $ratios[$s]
            $decemberClaims += $prior[$s] * ($ratios[$s] + $decemberMcrUplift[$s]) / 12d
        }
        $service = $service27
        if ($i -gt 0) { $service = $calendar[-1].Service * (1d + $serviceGrowth) }
        $calendar += [pscustomobject]@{
            Fiscal = 2027 + $i; Medicaid = $md; Medicare = $mc; Marketplace = $market; Premium = $premium
            Claims = $medical; DecClaims = $decemberClaims
            Service = $service; Admin = $premium * $scenario.Admin[$i] / 100d
            Sbc = $premium * $ongoingSbcShare; TangibleDa = $premium * $scenario.TangibleDa[$i] / 100d
            IntangibleDa = $calendarIntangibleDa[$i]; Capex = $premium * $scenario.Capex[$i] / 100d
        }
        $oldMedicaid = $md; $oldMedicare = $mc; $oldMarket = $market
    }
    return $calendar
}

function Value-Outcome($scenario, [decimal]$rate, [bool]$noBorrow, [bool]$holdRatios) {
    $calendar = @(Forecast-Operating $scenario)
    $prior = [pscustomobject]@{
        Medicaid = $q4Premium[0] * 4d; Medicare = $q4Premium[1] * 4d; Marketplace = $q4Premium[2] * 4d
        DecClaims = $q4Medical / 3d; Service = $q4ServiceRevenue * 4d; Admin = $q4Admin * 4d; Sbc = $q4Sbc * 4d
        TangibleDa = $q4TangibleDa * 4d; IntangibleDa = $q4IntangibleDa * 4d; Capex = $q4Capex * 4d
    }
    $fixed = $openingFixed; $intangibles = $openingIntangible; $equity = $openingEquity
    $liquid = $openingLiquid; $debt = $openingDebt; $oldWc = $openingOpLiquidityWc
    $factor = 1d; $pv = 0d; $rows = @(); $previousPremium = $startPremium
    $maxBalanceError = 0d
    $loanShare = $leverage
    if ($noBorrow) { $loanShare = 0d }
    for ($i = 0; $i -lt 10; $i++) {
        $step = $i + 1
        $year = $calendar[$i]
        $medicaid = ($prior.Medicaid + 11d * $year.Medicaid) / 12d
        $medicare = ($prior.Medicare + 11d * $year.Medicare) / 12d
        $market = ($prior.Marketplace + 11d * $year.Marketplace) / 12d
        $premium = $medicaid + $medicare + $market
        $service = ($prior.Service + 11d * $year.Service) / 12d
        $claims = $prior.DecClaims + $year.Claims - $year.DecClaims
        $admin = ($prior.Admin + 11d * $year.Admin) / 12d
        $sbc = ($prior.Sbc + 11d * $year.Sbc) / 12d
        $tangibleDa = ($prior.TangibleDa + 11d * $year.TangibleDa) / 12d
        $intangibleDa = ($prior.IntangibleDa + 11d * $year.IntangibleDa) / 12d
        $capex = ($prior.Capex + 11d * $year.Capex) / 12d
        $liquidityRatio = $scenario.Liquidity[$i] / 100d
        $claimFloatRatio = $scenario.ClaimFloat[$i] / 100d
        $target = $null
        if ($holdRatios -and $step -gt $preFadePeriod) {
            $target = $rows[$preFadePeriod - 1]
            $capex = $premium * $target.Capex / $target.Premium
            $tangibleDa = $premium * $target.TangibleDa / $target.Premium
            $intangibleDa = $premium * $target.IntangibleDa / $target.Premium
            $liquidityRatio = $target.Liquid / $target.Premium
            $claimFloatRatio = $target.ClaimsPayable / $target.Premium
            $claims = $premium * $target.Claims / $target.Premium
        }
        $da = $tangibleDa + $intangibleDa
        $investmentIncome = $liquid * $investmentYield[$i]
        $premiumTax = $premium * $passthroughRate
        $revenue = $premium + $premiumTax + $investmentIncome + $service
        if ($null -ne $target) {
            $admin = $premium - $claims + $investmentIncome + $service * (1d - $otherServiceCostRate) - $da - $target.Margin * $revenue
        }
        $ebit = $premium - $claims + $investmentIncome + $service * (1d - $otherServiceCostRate) - $admin - $da
        $interest = $debt * $scenario.DebtCost[$i] / 100d
        $tax = Tax ($ebit - $interest)
        $ni = $ebit - $interest - $tax

        $liquid = $premium * $liquidityRatio
        $receivables = $premium * $base.Receivables / $startPremium
        $prepaid = $premium * $base.Prepaid / $startPremium
        $claimPayable = $premium * $claimFloatRatio
        $gov = $premium * $base.Government / $startPremium
        $accrued = $premium * $openingOpAccrued / $startPremium
        $deferred = $premium * $base.Deferred / $startPremium
        $wc = $liquid + $receivables + $prepaid - $claimPayable - $gov - $accrued - $deferred
        $wcInvestment = $wc - $oldWc
        $netInvestment = $capex - $da + $wcInvestment
        $borrowing = $loanShare * $netInvestment
        $debt += $borrowing
        $owner = $ni - $netInvestment + $borrowing
        # SBC is a cash-equivalent owner expense in the model equity roll.
        $fixed += $capex - $tangibleDa
        $intangibles -= $intangibleDa
        $equity += $ni - $owner
        $assets = $liquid + $receivables + $prepaid + $fixed + $intangibles + $base.TaxAsset + $base.OtherAssets
        $opLiabilities = $claimPayable + $gov + $accrued + $deferred + $base.OtherLiabilities
        $balanceError = $assets - $opLiabilities - $debt - $equity
        $maxBalanceError = [math]::Max($maxBalanceError, [math]::Abs($balanceError))
        if ($maxBalanceError -gt 0.000001d -or $fixed -lt 0d -or $debt -lt 0d) {
            throw "Invalid balance sheet for $($scenario.Name) period $step."
        }
        $factor *= (1d + $rate)
        $periodPv = $owner / $factor
        $pv += $periodPv
        $rows += [pscustomobject]@{
            Period = $step; Date = $valuationDate.AddYears($step).ToString('yyyy-MM-dd')
            Medicaid = $medicaid; Medicare = $medicare; Marketplace = $market; Premium = $premium
            Growth = $premium / $previousPremium - 1d; Revenue = $revenue; Claims = $claims
            Service = $service; InvestmentIncome = $investmentIncome; PremiumTax = $premiumTax; Admin = $admin; Sbc = $sbc
            DAndA = $da; IntangibleDa = $intangibleDa; TangibleDa = $tangibleDa; OperatingIncome = $ebit; Margin = $ebit / $revenue
            Interest = $interest; Tax = $tax; NetIncome = $ni; Capex = $capex; WcInvestment = $wcInvestment
            NetInvestment = $netInvestment; Borrowing = $borrowing; OwnerCash = $owner; PV = $periodPv
            Liquid = $liquid; Receivables = $receivables; Prepaid = $prepaid; Fixed = $fixed
            GoodwillIntangibles = $intangibles; TotalAssets = $assets; ClaimsPayable = $claimPayable
            Government = $gov; Accrued = $accrued; Deferred = $deferred; OperatingLiabilities = $opLiabilities
            Debt = $debt; Equity = $equity; Wc = $wc
            InterestCoverageProxy = ($ebit + $da + $sbc) / $interest
        }
        $oldWc = $wc; $prior = $year; $previousPremium = $premium
    }
    $last = $rows[-1]
    $g = $scenario.Growth
    # No structural moat. R follows r in discount-rate sensitivities.
    $rNew = $rate
    $terminalEbit = $last.OperatingIncome * (1d + $g)
    $terminalInterest = $last.Debt * $scenario.DebtCost[-1] / 100d
    $terminalNi = $terminalEbit - $terminalInterest - (Tax ($terminalEbit - $terminalInterest))
    $terminalNopat = $terminalEbit * (1d - $taxRate)
    $terminalInvestment = $g / $rNew * $terminalNopat
    $scaledYearTenInvestment = $last.Wc * $g + ($last.Capex - $last.DAndA) * (1d + $g)
    $terminalBorrowing = $loanShare * $terminalInvestment
    $terminalOwnerCash = $terminalNi - $terminalInvestment + $terminalBorrowing
    $terminal = $terminalOwnerCash / ($rate - $g)
    $terminalPv = $terminal / $factor
    $raw = ($pv + $terminalPv + $excess) / $shares
    return [pscustomobject]@{
        Rows = $rows; Calendar = $calendar; PeriodPv = $pv; G = $g; R = $rNew
        ReinvestRate = $g / $rNew; TerminalEbit = $terminalEbit; TerminalNopat = $terminalNopat; TerminalInterest = $terminalInterest
        TerminalNi = $terminalNi; TerminalInvestment = $terminalInvestment; ScaledYearTenInvestment = $scaledYearTenInvestment
        TerminalBorrowing = $terminalBorrowing
        TerminalOwner = $terminalOwnerCash; Terminal = $terminal; TerminalPv = $terminalPv
        Equity = $pv + $terminalPv + $excess; Raw = $raw; PerShare = [math]::Max(0d, $raw); MaxBalanceError = $maxBalanceError
    }
}

"Constants r=$discountRate Treasury=$treasuryYield ERP=$equityPremium L=$leverage invested=$invested shares=$shares excess=$excess"
"Q4 2026 claims=$(Show-Money $q4Medical) investment income=$(Show-Money $q4InvestmentIncome) EBIT=$(Show-Money $q4Ebit) NI=$(Show-Money $q4Ni) | Oct-Nov estimated cash=$(Show-Money $bridgeCash)"
"Company-implied Q4 GAAP / adjusted NI: $q4CompanyGaap / $q4CompanyAdjusted"
"Opening op liquid=$(Show-Money $openingLiquid) PPE=$(Show-Money $openingFixed) GW and I=$(Show-Money $openingIntangible) op NWC incl liquidity=$(Show-Money $openingOpLiquidityWc) debt=$openingDebt eq=$(Show-Money $openingEquity)"
"Historical ROIC | average invested capital | EBIT after modeled excess interest | NOPAT | ROIC | cash tax / PBT"
$priorCapital = $null
foreach ($history in $historical) {
    $historyExcess = [math]::Max(0d, $history.Parent - $base.ParentMinimum)
    $capital = $history.Equity + $history.Notes + $history.Leases - $historyExcess
    if ($null -ne $priorCapital) {
        $averageCapital = ($priorCapital + $capital) / 2d
        if ($history.Year -eq 2026) { $averageCapital = ($sep25Invested + $capital) / 2d }
        $cleanEbit = $history.Ebit - 0.045d * $historyExcess
        $nopat = $cleanEbit * (1d - $taxRate)
        $cashTaxRate = '-'
        if ($history.TaxPaid -gt 0d) { $cashTaxRate = Show-Pct ($history.TaxPaid / $history.Pretax) }
        "$($history.Year) | $(Show-Money $averageCapital) | $(Show-Money $cleanEbit) | $(Show-Money $nopat) | $(Show-Pct ($nopat / $averageCapital)) | $cashTaxRate"
        if ($history.Year -eq 2026) {
            "TTM ROIC before impairment only: $(Show-Pct (($cleanEbit + 93d) * (1d - $taxRate) / $averageCapital))"
        }
    }
    $priorCapital = $capital
}

$weighted = 0d
foreach ($item in $scenarios.GetEnumerator()) {
    $s = $item.Value
    $v = Value-Outcome $s $discountRate $false $false
    $weighted += $v.PerShare * $probabilities[$item.Key]
    ""
    "Outcome $($item.Key) $($s.Name)"
    "P | Year | Md | Mc | Market | Premium | Rev | Claims | Admin | D&A | EBIT | EBIT margin | Interest | Tax | NI | Capex | WC inv | Net inv | Borrow | Owner CF | PV"
    foreach ($row in $v.Rows) {
        $fields = @($row.Medicaid,$row.Medicare,$row.Marketplace,$row.Premium,$row.Revenue,$row.Claims,$row.Admin,$row.DAndA,$row.OperatingIncome)
        $fields = ($fields | ForEach-Object { Show-Money $_ }) -join ' | '
        $cash = @($row.Interest,$row.Tax,$row.NetIncome,$row.Capex,$row.WcInvestment,$row.NetInvestment,$row.Borrowing,$row.OwnerCash,$row.PV)
        $cash = ($cash | ForEach-Object { Show-Money $_ }) -join ' | '
        "$($row.Period) | $($row.Date) | $fields | $(Show-Pct $row.Margin) | $cash"
    }
    "P | InvInc | Svc rev | Prem tax | SBC | Intangible DA | Operating liquid | Receivables and prepaid | PPE | G&I | Total assets | Claims payable | Other operating liabilities | Total op liab | Financing debt | Equity | Op WC | Coverage proxy"
    foreach ($row in $v.Rows) {
        $line = @($row.InvestmentIncome,$row.Service,$row.PremiumTax,$row.Sbc,$row.IntangibleDa,$row.Liquid,($row.Receivables+$row.Prepaid),
            $row.Fixed,$row.GoodwillIntangibles,$row.TotalAssets,$row.ClaimsPayable,($row.OperatingLiabilities-$row.ClaimsPayable),
            $row.OperatingLiabilities,$row.Debt,$row.Equity,$row.Wc,$row.InterestCoverageProxy)
        "$($row.Period) | " + (($line | ForEach-Object { Show-Money $_ }) -join ' | ')
    }
    $head = $v.Calendar[0]
    $headEbit = $head.Premium - $head.Claims + $openingLiquid * $investmentYield[0] + $head.Service * (1d - $otherServiceCostRate) - $head.Admin - $head.TangibleDa - $head.IntangibleDa
    $headPretax = $headEbit - $openingDebt * $s.DebtCost[0] / 100d
    "Calendar FY27 premium=$(Show-Money $head.Premium) EBIT=$(Show-Money $headEbit) NI=$(Show-Money ($headPretax - (Tax $headPretax)))"
    "g=$($v.G) R=$($v.R) g/R=$($v.ReinvestRate) P10 premium growth=$($v.Rows[-1].Growth) max BS error=$($v.MaxBalanceError)"
    $credit = $v.Rows | Measure-Object -Property InterestCoverageProxy -Minimum
    "P10 op margin=$($v.Rows[-1].Margin) minimum coverage=$($credit.Minimum) scaled P10 terminal net investment=$(Show-Money $v.ScaledYearTenInvestment)"
    $term = @($v.TerminalEbit,$v.TerminalNopat,$v.TerminalInterest,$v.TerminalNi,$v.TerminalInvestment,$v.TerminalBorrowing,$v.TerminalOwner,$v.Terminal,$v.TerminalPv,$v.PeriodPv,$v.Equity)
    "P11 EBIT | NOPAT | interest | NI | net inv | borrow | owner CF | TV | PV of TV | PV of explicit | equity"
    ($term | ForEach-Object { Show-Money $_ }) -join ' | '
    "Unfloored=$($v.Raw.ToString('F4')) Floored=$($v.PerShare.ToString('F4'))"
    $values = @(
        (Value-Outcome $s ($discountRate - 0.01d) $false $false).PerShare
        (Value-Outcome $s ($discountRate + 0.01d) $false $false).PerShare
        (Value-Outcome $s $discountRate $true $false).PerShare
        (Value-Outcome $s $discountRate $false $true).PerShare
    )
    "Sensitivity -100/+100/no borrowing/hold ratios: " + (($values | ForEach-Object { $_.ToString('F4') }) -join ' | ')
}
$distressResidual = $distressAssets - $distressGoodwillIntangibles - $distressTaxAssets - $distressOtherAssetsAtRisk * $distressCollectionHaircut - $distressClaimsCapitalLeakage - $distressEstateCosts - $distressLiabilities
$distressUnfloored = (Present-Value $distressResidual $discountRate $distressTime) / $shares
$distressFloored = [math]::Max(0d, $distressUnfloored)
$weighted += $distressFloored * $probabilities.D
"Distress residual at event=$(Show-Money $distressResidual) unfloored per share=$($distressUnfloored.ToString('F4')) floored=$($distressFloored.ToString('F4'))"
"Probability-weighted value per share=$($weighted.ToString('F4'))"
