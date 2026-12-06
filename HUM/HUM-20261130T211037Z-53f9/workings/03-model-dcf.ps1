param([ValidateSet('All', 'Summary', 'Json')][string]$Output = 'All')

$ErrorActionPreference = 'Stop'

# Dollar inputs are USD millions, except PMPM, dividend per share, and output per share.
# Dates are as of the valuation date. Rate curves below are percentages, converted to decimals.
$valuationDate = [datetime]'2026-11-30'
$treasury = [decimal]'0.0493'
$erp = [decimal]'0.0441'
$shares = [decimal]'121.83725'
$basicShares = [decimal]'120.10325'
$taxRate = [decimal]'0.25'
$annualNci = [decimal]12
$shareCompensationRatio = [decimal]'0.0015'
$sbcIncludedInAdminCurves = [decimal]'0.0015'
$reported = @{
    Assets = 57285; Cash = 6935; CurrentInvestments = 18174; LongInvestments = 606
    Receivables = 2865; OtherCurrent = 11635; PPE = 2070; Goodwill = 10547
    EquityMethod = 621; OtherLongAssets = 3832; Claims = 13127; Accounts = 9390
    Overdraft = 316; Unearned = 270; Notes = 12504; OtherLongLiabilities = 2790
    Common = 18825; Noncontrolling = 63; SwapLiability = 555; FhlbAdvance = 100
    BridgeCash = 2000; BridgeReceivable = 700; BridgeDue = 2700; SecuritiesLendingCollateral = 818
}
$gentiva = @{ Gross = 900; BookTaxBasis = 450; ClosingAndTiming = [decimal]'12.5' }
$tender = @{ Principal = [decimal]'1566.482'; Cash = [decimal]'1499.99392731'; Revolver = [decimal]'1499.99392731' }
$dividendPerShare = [decimal]'0.885'
$oldJVGuarantee = [decimal]1200
$newJVChargePerShare = [decimal]'2.14'
$q4GuidanceFullYearCfo = [decimal]2700
$operatingDays = [decimal]33
$rateSensitivity = [decimal]'0.01'
$capacityRampStart = 8
$operatingLiquidYield = @(4.40, 4.35, 4.30, 4.25, 4.20, 4.20)
$yearAnchors = @(1, 2, 3, 5, 7, 10)

# Sep 2026 filing, nine-month segment schedule and earnings statistical supplement.
# Insurance product order: individual MA, group MA, standalone PDP, state/other, specialty/supplement.
# CenterWell gross order: pharmacy, primary care, home. The external Q4 split is a judgment.
$nineMonths = [ordered]@{
    IMA = 85746; Group = 8555; PDP = 8626; State = 10474; Other = 1843; Fees = 702
    Pharmacy = 11076; Primary = 6076; Home = 2895; ExtPharmacy = 1243; ExtPrimary = 2575; ExtHome = 1062
    Benefits = 105371; Admin = 8541; InsDA = 418; CenterEBIT = 998; CorporateCost = 269
    Investment = 844; NetDA = 569; Capex = 390; CFO = 5383; Revenue = 121670; EBIT = 3189
}
# Sourced nine-month PMPM for Medicare products. Q4 revenue, PMPM and expenses are model judgments.
$ninePmpm = @{ IMA = 1485; Group = 1305; PDP = 244 }
$fourth = [ordered]@{
    IMA = 29000; Group = 2780; PDP = 3000; State = 3660; Other = 650; Fees = 290
    Pharmacy = 4240; Primary = 2190; Home = 915; ExtPharmacy = 600; ExtPrimary = 1010; ExtHome = 400
    Investment = 285; MedicalRatio = [decimal]'0.9565'; AdminRatio = [decimal]'0.0890'
    InsDA = 133; CenterMargin = [decimal]'0.055'; CorporateCost = 110
    NetDA = 198; Capex = 245; OtherInvestment = 80; Interest = 216; EquityMethodIncome = -24
}
$fourthPmpm = @{ IMA = 1485; Group = 1290; PDP = 249 }
$fiscal26StateAverage = [decimal]'1.62'

# Anchor values correspond to periods 1, 2, 3, 5, 7 and 10. Intervening years are linear.
# Growth, cost, investment and funding curves are stated in percentage points.
$cases = [ordered]@{
    A = @{
        Name = 'Underwriting Repair'; Probability = [decimal]'0.55'; G = [decimal]'0.035'; RSpread = [decimal]'0.010'; PreFade = 3
        IMAV = @(2,2.5,2,1.5,1.1,0.7); IMAP = @(3,5,3.3,3,2.9,2.75)
        GroupV = @(1,1,1,1,0.7,0.5); PDPV = @(2,1,0,0.5,0.4,0.2); GroupPDPP = @(2.9,3.4,3,2.9,2.8,2.7)
        StateV = @(4,3,2,2,1.5,1); StateP = @(3,3,3,3,2.8,2.7); OtherGrowth = @(3,3.5,3.5,3.3,3.2,3.1)
        RxV = @(8,7,6,4.5,3,1.7); ClinicV = @(11,11,9,6,4,2.6); HomeV = @(4,4,3.5,3,2.2,1.6)
        ExtP = @(2.5,2.7,2.7,2.5,2.3,2.2); InternalP = @(3,3.5,3,2.8,2.5,2.5)
        Benefits = @(91.15,90.55,90.60,90.65,90.73,90.78); Admin = @(7.46,7.35,7.28,7.26,7.24,7.22)
        CenterMargin = @(5.4,5.75,6,6.1,6.15,6.1); Corp = @(0.23,0.22,0.21,0.20,0.19,0.19)
        WC = @(10.15,10.1,10,9.8,9.7,9.6); Capex = @(0.40,0.43,0.43,0.42,0.41,0.41)
        DA = @(0.46,0.45,0.44,0.43,0.42,0.41); OtherCap = @(0.22,0.22,0.20,0.175,0.16,0.15)
        DebtRate = @(6.2,6.15,6.1,6.05,6.0,6.0); JV = @(-50,-40,-30,-20,-10,0)
    }
    B = @{
        Name = 'Integrated Advantage'; Probability = [decimal]'0.20'; G = [decimal]'0.038'; RSpread = [decimal]'0.020'; PreFade = 7
        IMAV = @(2.7,3.1,3,2.7,2,1.1); IMAP = @(3,5.1,3.55,3.2,3,2.8)
        GroupV = @(1.6,2.2,2,1.6,1.4,0.9); PDPV = @(2,1,1,1,0.8,0.5); GroupPDPP = @(2.9,3.4,3.1,3,2.9,2.8)
        StateV = @(5,4,4,3,2.3,1.3); StateP = @(3,3.2,3.1,3,2.8,2.7); OtherGrowth = @(3.5,4,4,3.7,3.4,3.3)
        RxV = @(10,10,9,7.5,5,2.4); ClinicV = @(16,15,13,10,7,3.2); HomeV = @(5,5,4.5,4,3,2)
        ExtP = @(2.6,2.7,2.7,2.6,2.5,2.3); InternalP = @(4,4.5,4.8,4.35,3.3,3)
        Benefits = @(91.06,90.30,90.1,89.95,89.9,90.0); Admin = @(7.42,7.32,7.24,7.15,7.1,7.12)
        CenterMargin = @(5.55,6.05,6.45,7.1,7.6,7.5); Corp = @(0.25,0.24,0.23,0.22,0.21,0.21)
        WC = @(10.3,10.4,10.3,10.15,9.95,9.8); Capex = @(0.50,0.52,0.53,0.51,0.49,0.47)
        DA = @(0.48,0.48,0.48,0.49,0.49,0.48); OtherCap = @(0.48,0.45,0.42,0.36,0.31,0.27)
        DebtRate = @(6.15,6.10,6.05,6.0,5.95,5.9); JV = @(-50,-35,-20,20,65,130)
    }
    C = @{
        Name = 'Network Erosion'; Probability = [decimal]'0.15'; G = [decimal]'0.020'; RSpread = [decimal]0; PreFade = 5
        IMAV = @(-1.5,-3,-3.5,-1.5,0,0); IMAP = @(2.75,3.75,2.50,2.3,2.1,2.15)
        GroupV = @(-0.5,-1,-1,0,0.25,0.25); PDPV = @(0,-0.5,-1,-0.2,0.3,0.35); GroupPDPP = @(2.7,3,2.7,2.5,2.3,2.25)
        StateV = @(3,2.5,2,1.25,1,0.85); StateP = @(2.8,3,2.8,2.7,2.6,2.5); OtherGrowth = @(2.6,2.7,2.3,2.2,2.2,2.2)
        RxV = @(4,2,1,0,0.6,0.9); ClinicV = @(5,2,-2,-1,1,1.5); HomeV = @(2,1,0,0.5,0.7,1)
        ExtP = @(2.5,2.5,2.2,2.1,2,2); InternalP = @(1.5,1,0.5,1.5,2,2.4)
        Benefits = @(91.8,91.35,92.12,92.15,92.05,91.95); Admin = @(7.72,7.75,7.81,7.82,7.72,7.60)
        CenterMargin = @(5.05,4.75,4.25,4,4.25,4.5); Corp = @(0.28,0.30,0.34,0.33,0.27,0.24)
        WC = @(10.5,10.7,11,10.9,10.65,10.2); Capex = @(0.36,0.33,0.31,0.32,0.35,0.36)
        DA = @(0.46,0.45,0.43,0.40,0.38,0.37); OtherCap = @(0.16,0.08,0.05,0.05,0.08,0.10)
        DebtRate = @(6.75,6.90,7.1,7.15,7,6.9); JV = @(-55,-65,-80,-75,-60,-40)
    }
    D = @{
        Name = 'Payment Reset'; Probability = [decimal]'0.08'; G = [decimal]'0.025'; RSpread = [decimal]'0.005'; PreFade = 5
        IMAV = @(1.75,2,-0.6,-0.5,0.35,0.5); IMAP = @(3,4.8,-1,1.15,2.1,2)
        GroupV = @(1,1,0.5,0.4,0.5,0.5); PDPV = @(1,1,0,0.25,0.5,0.45); GroupPDPP = @(2.9,3.2,0.7,1.4,2,2.1)
        StateV = @(4,3,2,1.7,1.35,1); StateP = @(3,3,2.5,2.65,2.7,2.5); OtherGrowth = @(3,3.3,2,2.3,2.5,2.5)
        RxV = @(7,6,3,1,1.4,1.4); ClinicV = @(10,8,2,1.5,2,2); HomeV = @(4,3,2,1,1.5,1.5)
        ExtP = @(2.5,2.6,1,1.5,2,2); InternalP = @(2.5,3,0,1.25,2,2.25)
        Benefits = @(91.2,90.61,92.1,92.05,92.0,91.9); Admin = @(7.49,7.35,7.65,7.63,7.60,7.53)
        CenterMargin = @(5.3,5.6,5.1,4.95,5.0,5.2); Corp = @(0.24,0.23,0.32,0.32,0.30,0.28)
        WC = @(10.5,10.5,10.9,11.2,11.1,11); Capex = @(0.42,0.43,0.38,0.36,0.37,0.38)
        DA = @(0.46,0.46,0.45,0.42,0.40,0.39); OtherCap = @(0.20,0.20,0.075,0.10,0.11,0.12)
        DebtRate = @(6.45,6.45,6.75,6.9,6.75,6.6); JV = @(-55,-45,-55,-55,-50,-35)
    }
}
$recovery = @{
    Probability = [decimal]'0.02'; Period = 3; Liquid = [decimal]'0.975'; Receivables = [decimal]'0.92'
    OtherCurrent = [decimal]'0.75'; PPE = [decimal]'0.40'; OtherLong = [decimal]'0.25'
    RemainingJV = [decimal]'0.50'; Goodwill = [decimal]0; ClaimsMultiple = [decimal]'1.12'
    IncrementalAuditAndRunoffCosts = 2500
}
$history = @{
    EBIT2023 = 4013; EBIT2024 = 2562; EBIT2025 = 2704; EBITTrailing = 2381
    Debt2022 = 11126; Eq2022 = 15370; Debt2023 = 11656; Eq2023 = 16318
    Debt2024 = 11721; Eq2024 = 16445; Debt2025 = 12369; Eq2025 = 17737
    DebtSep2025 = 12607; EqSep2025 = 18582
    MolinaEBIT2024 = 1707; MolinaDebt2024 = 2923; MolinaEquity2024 = 4496
    MolinaDebt2023 = 2180; MolinaEquity2023 = 4215
}

function Amount-Sum($amounts) {
    $total = [decimal]0
    foreach ($amount in $amounts) { $total += [decimal]$amount }
    return $total
}

function Get-Anchor($values, [int]$period) {
    for ($index = 1; $index -lt $yearAnchors.Count; $index++) {
        if ($period -le $yearAnchors[$index]) {
            $start = [decimal]$values[$index - 1]
            $distance = [decimal]($period - $yearAnchors[$index - 1])
            $width = [decimal]($yearAnchors[$index] - $yearAnchors[$index - 1])
            return $start + ([decimal]$values[$index] - $start) * $distance / $width
        }
    }
    throw "Period outside anchors: $period"
}

function Get-Rate($values, [int]$period) {
    return (Get-Anchor $values $period) / [decimal]100
}

function Get-Discount([decimal]$rate, [int]$years) {
    $divisor = [decimal]1
    for ($n = 0; $n -lt $years; $n++) { $divisor *= 1 + $rate }
    return 1 / $divisor
}

if ((Get-Discount ([decimal]'0.25') 2) -ne [decimal]'0.64') { throw 'Known discount failed.' }
if ((Amount-Sum @([decimal]'0.1', [decimal]'0.2')) -ne [decimal]'0.3') { throw 'Known sum failed.' }
if ((Get-Anchor @(2,4,6,10,14,20) 4) -ne [decimal]8) { throw 'Known interpolation failed.' }

$discountRate = $treasury + $erp
$premiumKeys = @('IMA','Group','PDP','State','Other')
$externalKeys = @('ExtPharmacy','ExtPrimary','ExtHome')
$grossKeys = @('Pharmacy','Primary','Home')
$fiscalKeys = @($premiumKeys + @('Fees') + $externalKeys + $grossKeys + @('Benefits','Admin','InsDA','CenterEBIT','CorporateCost'))
$ninePremium = Amount-Sum ($premiumKeys | ForEach-Object { $nineMonths[$_] })
$nineExternal = Amount-Sum ($externalKeys | ForEach-Object { $nineMonths[$_] })
$nineRevenue = $ninePremium + [decimal]$nineMonths.Fees + $nineExternal + [decimal]$nineMonths.Investment
$nineEbit = $ninePremium + [decimal]$nineMonths.Fees - [decimal]$nineMonths.Benefits - [decimal]$nineMonths.Admin - [decimal]$nineMonths.InsDA + [decimal]$nineMonths.CenterEBIT - [decimal]$nineMonths.CorporateCost + [decimal]$nineMonths.Investment
if ($nineRevenue -ne $nineMonths.Revenue -or $nineEbit -ne $nineMonths.EBIT) { throw 'Nine-month segments fail to reconcile' }
$q4Premium = Amount-Sum ($premiumKeys | ForEach-Object { $fourth[$_] })
$fourth.Benefits = $q4Premium * [decimal]$fourth.MedicalRatio
$fourth.Admin = ($q4Premium + [decimal]$fourth.Fees) * [decimal]$fourth.AdminRatio
$fourth.CenterEBIT = (Amount-Sum ($grossKeys | ForEach-Object { $fourth[$_] })) * [decimal]$fourth.CenterMargin
$fiscal26 = @{}
$decemberWeights = @{}
foreach ($key in $fiscalKeys) {
    $fiscal26[$key] = [decimal]$nineMonths[$key] + [decimal]$fourth[$key]
    $decemberWeights[$key] = [decimal]$fourth[$key] / (3 * $fiscal26[$key])
}

$q4External = Amount-Sum ($externalKeys | ForEach-Object { $fourth[$_] })
$q4Center = Amount-Sum ($grossKeys | ForEach-Object { $fourth[$_] })
$q4Revenue = $q4Premium + [decimal]$fourth.Fees + $q4External + [decimal]$fourth.Investment
$q4Ebit = $q4Premium + [decimal]$fourth.Fees - $fourth.Benefits - $fourth.Admin - [decimal]$fourth.InsDA + $fourth.CenterEBIT - [decimal]$fourth.CorporateCost + [decimal]$fourth.Investment
$q4Pretax = $q4Ebit - [decimal]$fourth.Interest + [decimal]$fourth.EquityMethodIncome
$q4Common = $q4Pretax * (1 - $taxRate) - $annualNci / 4
$q4Cfo = $q4GuidanceFullYearCfo - [decimal]$nineMonths.CFO
$q4OtherWC = $q4Common + [decimal]$fourth.NetDA - $q4Cfo
$dividend = $dividendPerShare * $basicShares
$fractionBeforeValuation = [decimal]2 / 3
$newJVGuarantee = $newJVChargePerShare * $shares
$excess = [decimal]$gentiva.Gross - ([decimal]$gentiva.Gross - [decimal]$gentiva.BookTaxBasis) * $taxRate - [decimal]$gentiva.ClosingAndTiming

# Strip contract-matched funding from both sides. Group swaps with the hedged debt.
$sep = @{
    Liquid = (Amount-Sum @($reported.Cash,$reported.CurrentInvestments,$reported.LongInvestments)) - $reported.BridgeCash - $reported.FhlbAdvance
    Receivables = [decimal]$reported.Receivables
    OtherCurrent = [decimal]$reported.OtherCurrent - $reported.BridgeReceivable - $reported.SecuritiesLendingCollateral
    Claims = [decimal]$reported.Claims
    OtherCurrentLiabilities = (Amount-Sum @($reported.Accounts,$reported.Overdraft,$reported.Unearned)) - $reported.BridgeDue - $reported.FhlbAdvance - $reported.SecuritiesLendingCollateral
    LongAssets = (Amount-Sum @($reported.PPE,$reported.Goodwill,$reported.EquityMethod,$reported.OtherLongAssets)) - $gentiva.BookTaxBasis
    LongLiabilities = [decimal]$reported.OtherLongLiabilities - $reported.SwapLiability
    Debt = [decimal]$reported.Notes + $reported.SwapLiability
    Equity = [decimal]$reported.Common - $gentiva.BookTaxBasis
    Minority = [decimal]$reported.Noncontrolling
}
$sep.WC = $sep.Liquid + $sep.Receivables + $sep.OtherCurrent - $sep.Claims - $sep.OtherCurrentLiabilities
if ($sep.Liquid + $sep.Receivables + $sep.OtherCurrent + $sep.LongAssets + $reported.BridgeDue + $reported.FhlbAdvance + $reported.SecuritiesLendingCollateral + $gentiva.BookTaxBasis -ne $reported.Assets) {
    throw 'September operating asset reclassification fails to reconcile'
}
$investedCapital = $sep.WC + $sep.LongAssets - $sep.LongLiabilities
$debtShare = $sep.Debt / $investedCapital

# October/November bridge. The CFO timing proxy includes ordinary interest cash flows.
$opening = $sep.Clone()
$opening.Liquid += ($q4Cfo - [decimal]$fourth.Capex - [decimal]$fourth.OtherInvestment) * $fractionBeforeValuation - $dividend + $tender.Revolver - $tender.Cash
$opening.OtherCurrent += $q4OtherWC * $fractionBeforeValuation
$opening.LongAssets += ([decimal]$fourth.Capex + [decimal]$fourth.OtherInvestment - [decimal]$fourth.NetDA) * $fractionBeforeValuation
$opening.LongLiabilities += $newJVGuarantee - $oldJVGuarantee
$opening.Debt += $tender.Revolver - $tender.Principal
$opening.Equity += $q4Common * $fractionBeforeValuation - $dividend + $tender.Principal - $tender.Cash + $oldJVGuarantee - $newJVGuarantee
$opening.WC = $opening.Liquid + $opening.Receivables + $opening.OtherCurrent - $opening.Claims - $opening.OtherCurrentLiabilities

function Assert-Balance($state, [string]$label) {
    $assets = $state.Liquid + $state.Receivables + $state.OtherCurrent + $state.LongAssets
    $funding = $state.Claims + $state.OtherCurrentLiabilities + $state.LongLiabilities + $state.Debt + $state.Equity + $state.Minority
    $errorAmount = $assets - $funding
    if ($errorAmount -gt [decimal]'0.000001' -or $errorAmount -lt [decimal]'-0.000001') {
        throw "Unbalanced $label by $errorAmount USD million"
    }
    return $errorAmount
}
$sepGap = Assert-Balance $sep 'September balance sheet'
$openingGap = Assert-Balance $opening 'November opening balance sheet'

$seedVolume = @{}
$seedPrice = @{}
foreach ($key in @('IMA','Group','PDP')) {
    $seedVolume[$key] = (([decimal]$nineMonths[$key] / [decimal]$ninePmpm[$key]) + ([decimal]$fourth[$key] / [decimal]$fourthPmpm[$key])) / 12
    $seedPrice[$key] = $fiscal26[$key] / (12 * $seedVolume[$key])
}
$seedVolume.State = $fiscal26StateAverage
$seedPrice.State = $fiscal26.State / (12 * $seedVolume.State)

function Get-FiscalSchedule($case) {
    $volume = $seedVolume.Clone()
    $price = $seedPrice.Clone()
    $prior = $fiscal26
    $volumeDrivers = @{ IMA='IMAV'; Group='GroupV'; PDP='PDPV'; State='StateV' }
    $priceDrivers = @{ IMA='IMAP'; Group='GroupPDPP'; PDP='GroupPDPP'; State='StateP' }
    $cwDrivers = @{ ExtPharmacy='RxV'; ExtPrimary='ClinicV'; ExtHome='HomeV' }
    for ($period = 1; $period -le 10; $period++) {
        $next = @{}
        $priorMedicareContracts = $volume.IMA + $volume.Group + $volume.PDP
        foreach ($key in @('IMA','Group','PDP','State')) {
            $volume[$key] *= 1 + (Get-Rate $case[$volumeDrivers[$key]] $period)
            $price[$key] *= 1 + (Get-Rate $case[$priceDrivers[$key]] $period)
            $next[$key] = 12 * $volume[$key] * $price[$key]
        }
        $next.IMAUnits = $volume.IMA
        $next.IMAPmpm = $price.IMA
        $otherGrowth = Get-Rate $case.OtherGrowth $period
        foreach ($key in @('Other','Fees')) { $next[$key] = $prior[$key] * (1 + $otherGrowth) }
        $grossPremium = Amount-Sum ($premiumKeys | ForEach-Object { $next[$_] })
        $next.Benefits = $grossPremium * (Get-Rate $case.Benefits $period)
        $next.InsDA = ($grossPremium + $next.Fees) * [decimal]'0.0035'
        $externalPrice = 1 + (Get-Rate $case.ExtP $period)
        foreach ($key in $externalKeys) { $next[$key] = $prior[$key] * (1 + (Get-Rate $case[$cwDrivers[$key]] $period)) * $externalPrice }
        $internalFactor = (1 + (Get-Rate $case.InternalP $period)) * ($volume.IMA + $volume.Group + $volume.PDP) / $priorMedicareContracts
        for ($business = 0; $business -lt $grossKeys.Count; $business++) {
            $key = $grossKeys[$business]
            $externalKey = $externalKeys[$business]
            $next[$key] = $next[$externalKey] + ($prior[$key] - $prior[$externalKey]) * $internalFactor
        }
        $next.Core = $grossPremium + $next.Fees + (Amount-Sum ($externalKeys | ForEach-Object { $next[$_] }))
        $next.Admin = ($grossPremium + $next.Fees) * (Get-Rate $case.Admin $period) + $next.Core * ($shareCompensationRatio - $sbcIncludedInAdminCurves)
        $next.CenterEBIT = (Amount-Sum ($grossKeys | ForEach-Object { $next[$_] })) * (Get-Rate $case.CenterMargin $period)
        $next.CorporateCost = $next.Core * (Get-Rate $case.Corp $period)
        $next.Capex = $next.Core * (Get-Rate $case.Capex $period)
        $next.NetDA = $next.Core * (Get-Rate $case.DA $period)
        $next.OtherInvestment = $next.Core * (Get-Rate $case.OtherCap $period)
        $next.JV = Get-Anchor $case.JV $period
        $next
        $prior = $next
    }
}

function Get-NovemberFlow($prior, $current, [string]$key, [decimal]$decShare) {
    return [decimal]$current[$key] * (1 - $decShare) + [decimal]$prior[$key] * $decShare
}

function Get-Valuation([string]$id, $case, $fiscal, [decimal]$rate, [switch]$NoBorrow, [switch]$HoldRatios, $baseRows) {
    $state = $opening.Clone()
    $priorFiscal = $fiscal26.Clone()
    $priorFiscal.Capex = [decimal]$nineMonths.Capex + [decimal]$fourth.Capex
    $priorFiscal.NetDA = [decimal]$nineMonths.NetDA + [decimal]$fourth.NetDA
    $priorFiscal.OtherInvestment = [decimal]$fourth.OtherInvestment * 4
    $priorFiscal.JV = [decimal]$fourth.EquityMethodIncome * 4
    $historicCore = (Amount-Sum ($premiumKeys | ForEach-Object { $fiscal26[$_] })) + $fiscal26.Fees + (Amount-Sum ($externalKeys | ForEach-Object { $fiscal26[$_] }))
    $priorRevenue = $historicCore + [decimal]$nineMonths.Investment + [decimal]$fourth.Investment
    $otherAssetsRatio = $opening.OtherCurrent / $historicCore
    $receivablesRatio = $sep.Receivables / $historicCore
    $otherLiabilityRatio = $sep.OtherCurrentLiabilities / $historicCore
    $usedDebtShare = $debtShare
    if ($NoBorrow) { $usedDebtShare = [decimal]0 }
    $pv = [decimal]0
    $rows = @(for ($period = 1; $period -le 10; $period++) {
        $fy = $fiscal[$period - 1]
        $flow = @{}
        foreach ($key in $fiscalKeys) { $flow[$key] = Get-NovemberFlow $priorFiscal $fy $key $decemberWeights[$key] }
        $premium = Amount-Sum ($premiumKeys | ForEach-Object { $flow[$_] })
        $external = Amount-Sum ($externalKeys | ForEach-Object { $flow[$_] })
        $center = Amount-Sum ($grossKeys | ForEach-Object { $flow[$_] })
        $core = $premium + $flow.Fees + $external
        $investmentIncome = $state.Liquid * (Get-Rate $operatingLiquidYield $period)
        $revenue = $core + $investmentIncome
        $insurance = $premium + $flow.Fees - $flow.Benefits - $flow.Admin - $flow.InsDA
        $ebit = $insurance + $flow.CenterEBIT - $flow.CorporateCost + $investmentIncome
        $capex = Get-NovemberFlow $priorFiscal $fy 'Capex' ([decimal]$fourth.Capex / (3 * ([decimal]$nineMonths.Capex + [decimal]$fourth.Capex)))
        $da = Get-NovemberFlow $priorFiscal $fy 'NetDA' ([decimal]$fourth.NetDA / (3 * ([decimal]$nineMonths.NetDA + [decimal]$fourth.NetDA)))
        $other = Get-NovemberFlow $priorFiscal $fy 'OtherInvestment' ([decimal]1 / 12)
        $jv = Get-NovemberFlow $priorFiscal $fy 'JV' ([decimal]1 / 12)
        $workingRatio = Get-Rate $case.WC $period
        if ($HoldRatios -and $period -gt $case.PreFade) {
            $held = $baseRows[$case.PreFade - 1]
            $ebit = $revenue * $held.Margin
            $capex = $core * $held.Capex / $held.Core
            $da = $core * $held.DA / $held.Core
            $workingRatio = $held.WC / $held.FiscalCore
        }
        $interestRate = Get-Rate $case.DebtRate $period
        $interest = $state.Debt * $interestRate
        $preTax = $ebit + $jv - $interest
        $tax = [decimal]0
        if ($preTax -gt 0) { $tax = $preTax * $taxRate }
        $ni = $preTax - $tax - $annualNci
        $close = $state.Clone()
        $close.WC = $fy.Core * $workingRatio
        $close.Claims = $fy.Benefits * $operatingDays / 365
        $close.OtherCurrentLiabilities = $fy.Core * $otherLiabilityRatio
        $close.Receivables = $fy.Core * $receivablesRatio
        $close.OtherCurrent = $fy.Core * $otherAssetsRatio
        $close.Liquid = $close.WC + $close.Claims + $close.OtherCurrentLiabilities - $close.Receivables - $close.OtherCurrent
        $wcInvestment = $close.WC - $state.WC
        # Fund incremental long-lived operating capacity before the terminal year.
        # Apply the same explicit-period capital plan when only the discount rate changes.
        $capacity = [decimal]0
        if ($period -ge $capacityRampStart) {
            if ($HoldRatios) {
                $capacity = $baseRows[$period - 1].Capacity
            } else {
                $steadyInvestment = [decimal]$case.G * $ebit * (1 - $taxRate) / ($discountRate + [decimal]$case.RSpread)
                $gapToSteadyInvestment = $steadyInvestment - ($capex - $da + $wcInvestment + $other)
                if ($gapToSteadyInvestment -gt 0) {
                    $rampShare = [decimal]($period - $capacityRampStart + 1) / (11 - $capacityRampStart)
                    $capacity = $gapToSteadyInvestment * $rampShare
                }
            }
            $other += $capacity
        }
        $netInvestment = $capex - $da + $wcInvestment + $other
        $newDebt = $usedDebtShare * $netInvestment
        $close.Debt += $newDebt
        $close.LongAssets += $capex - $da + $other
        $ocf = $ni - $netInvestment + $newDebt
        $close.Equity += $ni - $ocf
        $gap = Assert-Balance $close "$id period $period"
        if ($close.Liquid -lt 0 -or $close.Debt -lt 0 -or $close.LongAssets -lt 0) { throw "Unfunded balance in $id period $period" }
        $df = Get-Discount $rate $period
        $pv += $df * $ocf
        [pscustomobject][ordered]@{
            Period=$period; Year=$valuationDate.Year+$period; IMA=$flow.IMA; Group=$flow.Group; PDP=$flow.PDP; State=$flow.State
            OtherPremium=$flow.Other; Fees=$flow.Fees; InsRevenue=$premium+$flow.Fees; Premium=$premium
            CWPharmacy=$flow.Pharmacy; CWPrimary=$flow.Primary; CWHome=$flow.Home; CWGross=$center; CWExternal=$external
            CWIntersegment=$center-$external; InvestmentIncome=$investmentIncome; Revenue=$revenue; Growth=$revenue/$priorRevenue-1
            Core=$core; FiscalCore=$fy.Core; Benefits=$flow.Benefits; Admin=$flow.Admin; InsDA=$flow.InsDA
            InsEBIT=$insurance; CWEBIT=$flow.CenterEBIT; Corp=$flow.CorporateCost; EBIT=$ebit; Margin=$ebit/$revenue
            SBC=$core*$shareCompensationRatio; Interest=$interest; JV=$jv; Pretax=$preTax; Tax=$tax; NI=$ni
            DA=$da; Capex=$capex; WCInvest=$wcInvestment; OtherInvest=$other; Capacity=$capacity; NetInvest=$netInvestment; NetBorrow=$newDebt
            OCF=$ocf; Discount=$df; PV=$df*$ocf; OpenDebt=$state.Debt; Rate=$interestRate
            OpLiquid=$close.Liquid; Claims=$close.Claims; Receivables=$close.Receivables; OtherCurrent=$close.OtherCurrent
            OtherCurrentLiab=$close.OtherCurrentLiabilities; WC=$close.WC; LongAssets=$close.LongAssets; LongLiab=$close.LongLiabilities
            Debt=$close.Debt; Equity=$close.Equity; Minority=$close.Minority; BalanceError=$gap
            IMAFYMembers=$fy.IMAUnits; IMAFYPMPM=$fy.IMAPmpm
        }
        $priorRevenue = $revenue
        $priorFiscal = $fy
        $state = $close
    })
    $last = $rows[-1]
    $g = [decimal]$case.G
    if ($g -ge $rate) { throw "Terminal growth reaches discount rate for $id" }
    $returnOnCapital = $rate + [decimal]$case.RSpread
    $reinvestmentShare = $g / $returnOnCapital
    $year11Ebit = $last.EBIT * (1 + $g)
    $year11Nopat = $year11Ebit * (1 - $taxRate)
    $year11Interest = $last.Debt * $last.Rate
    $year11Pretax = $year11Ebit + $last.JV * (1 + $g) - $year11Interest
    $year11Tax = [decimal]0
    if ($year11Pretax -gt 0) { $year11Tax = $year11Pretax * $taxRate }
    $year11Ni = $year11Pretax - $year11Tax - $annualNci * (1 + $g)
    $terminalInvestment = $reinvestmentShare * $year11Nopat
    $terminalBorrow = $usedDebtShare * $terminalInvestment
    $terminalOcf = $year11Ni - $terminalInvestment + $terminalBorrow
    $terminalValue = $terminalOcf / ($rate - $g)
    $pvTerminal = $terminalValue * $last.Discount
    $equityValue = $pv + $pvTerminal + $excess
    $unfloored = $equityValue / $shares
    $floored = $unfloored
    if ($floored -lt 0) { $floored = [decimal]0 }
    $minCoverage = $rows[0].EBIT / $rows[0].Interest
    $maxBookDebtShare = [decimal]0
    foreach ($row in $rows) {
        $coverage = $row.EBIT / $row.Interest
        if ($coverage -lt $minCoverage) { $minCoverage = $coverage }
        $bookDebtShare = $row.Debt / ($row.Debt + $row.Equity + $row.Minority)
        if ($bookDebtShare -gt $maxBookDebtShare) { $maxBookDebtShare = $bookDebtShare }
    }
    return [pscustomobject][ordered]@{
        ID=$id; Name=$case.Name; Probability=$case.Probability; Rows=$rows; G=$g; R=$returnOnCapital
        ReinvestShare=$reinvestmentShare; P11EBIT=$year11Ebit; P11NOPAT=$year11Nopat; P11Interest=$year11Interest; P11NI=$year11Ni
        P11Invest=$terminalInvestment; P11Borrow=$terminalBorrow; P11OCF=$terminalOcf; TV=$terminalValue
        PVOwner=$pv; PVTerminal=$pvTerminal; Excess=$excess; RawEquity=$equityValue; Unfloored=$unfloored; Value=$floored
        TerminalGrowth=$last.Growth; TerminalMargin=$last.Margin; PreFade=$case.PreFade
        MinCoverage=$minCoverage; MaxBookDebtShare=$maxBookDebtShare
    }
}

function Get-Recovery([decimal]$rate) {
    $liquid = $opening.Liquid * [decimal]$recovery.Liquid
    $receivables = $opening.Receivables * [decimal]$recovery.Receivables
    $otherCurrent = $opening.OtherCurrent * [decimal]$recovery.OtherCurrent
    $ppe = [decimal]$reported.PPE * [decimal]$recovery.PPE
    $otherLong = ([decimal]$reported.OtherLongAssets + $opening.LongAssets - $sep.LongAssets) * [decimal]$recovery.OtherLong
    $jv = ([decimal]$reported.EquityMethod - $gentiva.BookTaxBasis) * [decimal]$recovery.RemainingJV
    $goodwill = [decimal]$reported.Goodwill * [decimal]$recovery.Goodwill
    $gross = Amount-Sum @($liquid,$receivables,$otherCurrent,$ppe,$otherLong,$jv,$goodwill,$excess)
    $claims = $opening.Claims * [decimal]$recovery.ClaimsMultiple
    $priority = Amount-Sum @($claims,$opening.OtherCurrentLiabilities,$opening.LongLiabilities,$opening.Debt,$opening.Minority,$recovery.IncrementalAuditAndRunoffCosts)
    $residual = $gross - $priority
    $raw = $residual * (Get-Discount $rate $recovery.Period) / $shares
    $value = $raw
    if ($value -lt 0) { $value = [decimal]0 }
    return [pscustomobject][ordered]@{
        ID='E'; Name='Capital Restructuring'; Probability=$recovery.Probability; Year=$valuationDate.Year+$recovery.Period
        Liquid=$liquid; Receivables=$receivables; OtherCurrent=$otherCurrent; PPE=$ppe; OtherLong=$otherLong; JV=$jv
        Goodwill=$goodwill; Gentiva=$excess; Gross=$gross; Claims=$claims; OtherCurrentLiab=$opening.OtherCurrentLiabilities
        OtherLongLiab=$opening.LongLiabilities; Debt=$opening.Debt; Minority=$opening.Minority; AdditionalCosts=$recovery.IncrementalAuditAndRunoffCosts
        Priority=$priority; RawEquity=$residual; Unfloored=$raw; Value=$value
    }
}

$base = @()
$sensitivity = @()
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $fiscal = @(Get-FiscalSchedule $case)
    $outcome = Get-Valuation $id $case $fiscal $discountRate
    $base += $outcome
    $sensitivity += [pscustomobject][ordered]@{
        ID=$id; Minus100=(Get-Valuation $id $case $fiscal ($discountRate-$rateSensitivity)).Value
        Plus100=(Get-Valuation $id $case $fiscal ($discountRate+$rateSensitivity)).Value
        NoBorrow=(Get-Valuation $id $case $fiscal $discountRate -NoBorrow).Value
        Hold=(Get-Valuation $id $case $fiscal $discountRate -HoldRatios -baseRows $outcome.Rows).Value
    }
}
$distress = Get-Recovery $discountRate
$base += $distress
$sensitivity += [pscustomobject][ordered]@{
    ID='E'; Minus100=(Get-Recovery ($discountRate-$rateSensitivity)).Value; Plus100=(Get-Recovery ($discountRate+$rateSensitivity)).Value
    NoBorrow=$distress.Value; Hold=$null
}
$weight = Amount-Sum ($base | ForEach-Object { $_.Probability })
if ($weight -ne 1) { throw "Outcome probabilities sum to $weight" }
$weightedValue = Amount-Sum ($base | ForEach-Object { $_.Probability * $_.Value })

$cap22 = Amount-Sum @($history.Debt2022,$history.Eq2022)
$cap23 = Amount-Sum @($history.Debt2023,$history.Eq2023)
$cap24 = Amount-Sum @($history.Debt2024,$history.Eq2024)
$cap25 = Amount-Sum @($history.Debt2025,$history.Eq2025)
$capSep25 = Amount-Sum @($history.DebtSep2025,$history.EqSep2025)
$trailingCapital = Amount-Sum @($reported.Common,$reported.Noncontrolling,$reported.Notes)
$returnHistory = [ordered]@{
    FY2023=[decimal]$history.EBIT2023 * (1-$taxRate) / (($cap22+$cap23)/2)
    FY2024=[decimal]$history.EBIT2024 * (1-$taxRate) / (($cap23+$cap24)/2)
    FY2025=[decimal]$history.EBIT2025 * (1-$taxRate) / (($cap24+$cap25)/2)
    TTM=[decimal]$history.EBITTrailing * (1-$taxRate) / (($capSep25+$trailingCapital)/2)
    Molina2024=[decimal]$history.MolinaEBIT2024 * (1-$taxRate) / ((Amount-Sum @($history.MolinaDebt2024,$history.MolinaEquity2024,$history.MolinaDebt2023,$history.MolinaEquity2023))/2)
}

$constants = [pscustomobject][ordered]@{
    Date=$valuationDate.ToString('yyyy-MM-dd'); Treasury=$treasury; ERP=$erp; Rate=$discountRate; Shares=$shares
    InvestedCapital=$investedCapital; L=$debtShare; Excess=$excess; WeightedValue=$weightedValue; Weight=$weight
    OpeningGap=$openingGap; SeptemberGap=$sepGap; OpeningDividend=$dividend; NewJVLiability=$newJVGuarantee
}
$bridge = [pscustomobject][ordered]@{
    Q4Premium=$q4Premium; Q4CenterGross=$q4Center; Q4CenterExternal=$q4External; Q4Revenue=$q4Revenue
    FY2026Revenue=$q4Revenue+$nineRevenue; FY2026Center=$q4Center+20047; FY2026Insurance=$q4Premium+[decimal]$fourth.Fees+116282+([decimal]$fourth.Investment*[decimal]'0.4')
    FY2026InsuranceBenefit=($fourth.Benefits+[decimal]$nineMonths.Benefits)/($q4Premium+$ninePremium); FY2026Ebit=$q4Ebit+$nineEbit
    Q4EBIT=$q4Ebit; Q4NormalizedCommon=$q4Common; Q4CFO=$q4Cfo; Q4NonliquidWC=$q4OtherWC
    OctoberNovemberCFO=$q4Cfo*$fractionBeforeValuation; OctoberNovemberCapex=[decimal]$fourth.Capex*$fractionBeforeValuation
    OctoberNovemberOther=[decimal]$fourth.OtherInvestment*$fractionBeforeValuation
    OctoberNovemberWCBuildup=$q4OtherWC*$fractionBeforeValuation; OctoberNovemberNI=$q4Common*$fractionBeforeValuation
}
$package = [pscustomobject][ordered]@{
    Constants=$constants; Sep=$sep; Opening=$opening; Bridge=$bridge; History=$returnHistory
    Sensitivities=$sensitivity; Outcomes=$base
}
if ($Output -eq 'Json') { $package | ConvertTo-Json -Depth 7 -Compress; return }

$constants | Format-List
$bridge | Format-List
[pscustomobject]$sep | Format-List
[pscustomobject]$opening | Format-List
[pscustomobject]$returnHistory | Format-List
$base | Select-Object ID,Name,Probability,@{Name='Value';Expression={ '{0:N2}' -f $_.Value }},@{Name='Unfloored';Expression={ '{0:N2}' -f $_.Unfloored }},PVOwner,PVTerminal,TV,R,G | Format-Table -AutoSize | Out-String -Width 240
$sensitivity | Format-Table -AutoSize | Out-String -Width 200
$distress | Format-List
if ($Output -eq 'All') {
    foreach ($outcome in $base | Where-Object ID -ne 'E') {
        $outcome.Name
        $outcome.Rows | Select-Object Year,IMA,Group,PDP,State,OtherPremium,Fees,CWGross,CWExternal,Revenue,EBIT,Interest,Tax,NI | Format-Table -AutoSize | Out-String -Width 500
        $outcome.Rows | Select-Object Year,DA,Capex,WCInvest,OtherInvest,Capacity,NetBorrow,OCF,PV | Format-Table -AutoSize | Out-String -Width 340
        $outcome.Rows | Select-Object Year,OpLiquid,Receivables,OtherCurrent,Claims,OtherCurrentLiab,WC,LongAssets,LongLiab,Debt,Equity,Minority,BalanceError | Format-Table -AutoSize | Out-String -Width 480
    }
}
