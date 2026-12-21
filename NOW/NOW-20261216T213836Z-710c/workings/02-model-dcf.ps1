param(
    [ValidateSet('Base','Rank','Sensitivity','Schedules','All')][string]$Mode = 'All',
    [hashtable]$Changes = @{},
    [switch]$Original
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Min-Decimal([decimal]$Left, [decimal]$Right) { [math]::Min($Left, $Right) }
function Max-Decimal([decimal]$Left, [decimal]$Right) { [math]::Max($Left, $Right) }

function Get-Assumption($Inputs, [string]$Name, [decimal]$Default) {
    if ($Inputs.ContainsKey($Name)) { return [decimal]$Inputs[$Name] }
    return $Default
}

function Between-Knots($Profile, [string]$Field, [int]$Period) {
    $years = $Profile.Knots
    $values = $Profile[$Field]
    for ($index = 1; $index -lt $years.Count; $index++) {
        if ($Period -le $years[$index]) {
            $fraction = [decimal]($Period - $years[$index-1]) / ($years[$index] - $years[$index-1])
            return [decimal]$values[$index-1] + $fraction * ([decimal]$values[$index] - [decimal]$values[$index-1])
        }
    }
    return [decimal]$values[-1]
}

function Get-OperatingCapital($Balance) {
    $Balance.OperatingCash + $Balance.AR + $Balance.Prepaid + $Balance.Commissions + $Balance.PPE + $Balance.ROU + $Balance.AcquiredIntangible + $Balance.TechAssets + $Balance.GrowthAssets + $Balance.Goodwill + $Balance.TaxAsset + $Balance.OtherAsset - $Balance.AP - $Balance.Accrued - $Balance.Deferred - $Balance.LeaseLiability - $Balance.OtherLiability
}

function Get-WorkingCapital($Balance) {
    $Balance.OperatingCash + $Balance.AR + $Balance.Prepaid + $Balance.Commissions - $Balance.AP - $Balance.Accrued - $Balance.Deferred
}

function Get-Stubs($Inputs) {
    $start = $snapshot.Clone()
    $start.OperatingCash = Get-Assumption $Inputs CashFloor $snapshot.OperatingCash
    $start.TechAssets = [decimal]0
    $start.GrowthAssets = [decimal]0
    $capital = Get-OperatingCapital $start
    $cashLike = $start.Cash + $start.Securities - $start.OperatingCash
    $fundingCapital = $start.Equity + $start.CarryingDebt - $cashLike - $start.Strategic
    if ([math]::Abs($fundingCapital - $capital) -gt [decimal]0.002) { throw "Historical balance disagrees: $fundingCapital vs $capital" }
    $end = $start.Clone()
    $stubBilling = Get-Assumption $Inputs StubReceipts $stubBillingFraction
    foreach ($key in $q4OperatingMovements.Keys) { $end[$key] += $q4OperatingMovements[$key] * $stubBilling }
    $end.PPE += ($q4Capex - $q4PPEDep) * $stubFlowFraction
    $end.AcquiredIntangible -= $q4AcquiredAmort * $stubFlowFraction
    $end.TaxAsset -= $q4TaxUse * $stubFlowFraction
    $q4Ebit = ($q4Subscription + $q4Services) * $q4Margin
    $stubIncome = ($q4Ebit - $q4Interest) * (1 - $openingTaxRate) * $stubFlowFraction
    $stubInvestment = (Get-OperatingCapital $end) - $capital
    $stubOwnerCash = $stubIncome - $stubInvestment
    $end.ModelEquity = (Get-OperatingCapital $end) - $end.Debt
    $privateValue = $start.Strategic * (Get-Assumption $Inputs PrivateValue $strategicRecovery)
    [pscustomobject]@{
        Sept = $start; Open = $end; SeptemberCapital = $capital
        DebtShare = $start.Debt / $fundingCapital; StubOwnerCash = $stubOwnerCash
        Excess = $cashLike + $stubOwnerCash + $privateValue; PrivateValue = $privateValue
    }
}

function Get-CohortRates($Profile, $Inputs, [int]$Period) {
    $fade = Min-Decimal 1 (([decimal]($Period-1))/4)
    $longFade = Max-Decimal 0 (1 - [decimal]($Period-10) / 10)
    $longFade = Min-Decimal 1 $longFade
    $drivingFade = $fade * $longFade
    $churn = (Between-Knots $Profile Churn $Period) + (Get-Assumption $Inputs ChurnDowns 0) * $drivingFade * [decimal]0.55
    $downs = (Between-Knots $Profile Downs $Period) + (Get-Assumption $Inputs ChurnDowns 0) * $drivingFade * [decimal]0.45
    $price = (Between-Knots $Profile Price $Period) + (Get-Assumption $Inputs CommercialPrice 0) * $drivingFade
    $attach = (Between-Knots $Profile Attach $Period) + (Get-Assumption $Inputs Attach 0) * $drivingFade
    $logos = (Between-Knots $Profile Logos $Period) + (Get-Assumption $Inputs Logos 0) * $drivingFade
    [pscustomobject]@{
        Churn=$churn; Downs=$downs; Price=$price; Attach=$attach; Logos=$logos
        Net=-$churn-$downs+$price+$attach+$logos
    }
}

function Get-Result([string]$Id, $Inputs, [decimal]$Rate, [switch]$NoNewBorrowing, [switch]$Freeze, $Stub) {
    $profile = $profiles[$Id]
    if ($Id -eq 'F') {
        # Distress condition assumes cash and private investments are spent or impaired
        # before filing. Value acquired and other operating assets at distressed realization.
        $assets = [decimal]0.45 + [decimal]1.10 + [decimal]0.50 + [decimal]1.35 + [decimal]0.15
        $seniorClaims = $snapshot.Debt + [decimal]0.70
        return [pscustomobject]@{ Id=$Id; Name=$profile.Name; Probability=$profile.Probability; Value=[decimal]0; Unfloored=($assets-$seniorClaims)/$shares; RecoveryAssets=$assets; Claims=$seniorClaims }
    }
    $g = Get-Assumption $Inputs TerminalGrowth $perpetualGrowth
    $return = $Rate
    if ($profile.Moat) { $return = Get-Assumption $Inputs NewCapitalReturn $moatReturn }
    $debtShare = $Stub.DebtShare
    if ($NoNewBorrowing) { $debtShare = [decimal]0 }
    $taxRate = Get-Assumption $Inputs Tax $tax
    $useTax = Get-Assumption $Inputs TaxUse $openingDeferredTaxUse
    $serviceMix = Get-Assumption $Inputs ServiceMix $saleServiceFraction
    $openingContract = Get-Assumption $Inputs P1Contract $fiscal26ExitContract
    $recognition = Get-Assumption $Inputs EarlyRecognition $inYearRecognition
    $depreciationRate = Get-Assumption $Inputs EquipmentDep ([decimal]0.30)
    $priorRevenue = $nineMonthRevenue + $q4Subscription + $q4Services
    $prev = $Stub.Open.Clone()
    $discount = [decimal]1
    $pvPeriods = [decimal]0
    $schedule = New-Object 'System.Collections.Generic.List[object]'
    $lock = $null
    $priorAmort = $q4AcquiredAmort
    for ($period=1; $period -le $profile.Horizon; $period++) {
        $p = $period
        $cohort = Get-CohortRates $profile $Inputs $p
        $closingContract = $openingContract * (1 + $cohort.Net)
        $contracted = $openingContract + $recognition * ($closingContract - $openingContract)
        $ai = $contracted * (Between-Knots $profile Usage $p) * (Get-Assumption $Inputs AIUsage 1)
        $security = $contracted * (Between-Knots $profile Cyber $p) * (Get-Assumption $Inputs Security 1)
        $federal = $contracted * (Between-Knots $profile Exclusion $p) * (Get-Assumption $Inputs Federal 1)
        $sub = $contracted + $ai + $security - $federal
        $service = $sub * $serviceMix
        # Replace FY27's final 15 days with the remaining 15 days of FY26. Calendar
        # quarter seasonality is held consistent when projecting the December vintages.
        if ($p -eq 1) {
            $decemberFraction = [decimal]15 / 92
            $subscriptionSeason = $q4Subscription / ($nineMonthSubscription + $q4Subscription)
            $serviceSeason = $q4Services / ($nineMonthRevenue - $nineMonthSubscription + $q4Services)
            $sub += $decemberFraction * ($q4Subscription - $sub * $subscriptionSeason)
            $service += $decemberFraction * ($q4Services - $service * $serviceSeason)
            $closingContract -= $openingContract * $cohort.Net * [decimal]15 / 365
        }
        $revenue = $sub + $service
        $growth = $revenue/$priorRevenue - 1
        $sensitivityFade = Min-Decimal 1 ([decimal]$p / 5)
        $capexRatio = (Between-Knots $profile Capex $p) + (Get-Assumption $Inputs Capex 0) * $sensitivityFade
        $capex = $revenue * $capexRatio
        $ppeDep = $prev.PPE * $depreciationRate + $capex * [decimal]0.15
        $amort = [decimal]0
        if ($p -le $fiscalAcquiredAmort.Count) {
            $thisAmort = $fiscalAcquiredAmort[$p-1]
            $overlapDays = [decimal]15 / 365
            $previousDecember = $priorAmort * $overlapDays
            if ($p -eq 1) { $previousDecember = $q4AcquiredAmort * [decimal]15 / 92 }
            $amort = $thisAmort * (1 - $overlapDays) + $previousDecember
            $amort = Min-Decimal $amort $prev.AcquiredIntangible
            $priorAmort = $thisAmort
        }
        elseif ($p -eq $fiscalAcquiredAmort.Count + 1) { $amort = $prev.AcquiredIntangible }
        $techSpend = $revenue * (Between-Knots $profile Tech $p) * (Get-Assumption $Inputs Tech 1)
        $techAmort = $prev.TechAssets * [decimal]0.20
        $delivery = $revenue * ((Between-Knots $profile Delivery $p) + (Get-Assumption $Inputs Delivery 0) * $sensitivityFade)
        $servicesRatio = Between-Knots $profile ServicesCost $p
        if ($Inputs.ContainsKey('ServiceCost')) { $servicesRatio = Get-Assumption $Inputs ServiceCost $servicesRatio }
        $servicesCost = $service * $servicesRatio
        $sales = $revenue * ((Between-Knots $profile Sales $p) + (Get-Assumption $Inputs CommercialCost 0) * $sensitivityFade)
        $rd = $revenue * ((Between-Knots $profile RD $p) + (Get-Assumption $Inputs RD 0) * $sensitivityFade)
        $admin = $revenue * ((Between-Knots $profile Admin $p) + (Get-Assumption $Inputs Admin 0) * $sensitivityFade)
        $sbc = $revenue * ((Between-Knots $profile SBC $p) + (Get-Assumption $Inputs SBC 0) * $sensitivityFade)
        $otherCost = $revenue * (Between-Knots $profile Event $p) * (Get-Assumption $Inputs IntegrationCost 1)
        $da = $ppeDep + $amort + $techAmort
        $ebit = $revenue - $delivery - $servicesCost - $sales - $rd - $admin - $sbc - $otherCost - $da
        $next = $prev.Clone()
        $next.OperatingCash = $Stub.Open.OperatingCash * $revenue / ($nineMonthRevenue + $q4Subscription + $q4Services)
        $next.AR = $revenue * ((Between-Knots $profile AR $p) + (Get-Assumption $Inputs Receivables 0) * $sensitivityFade)
        $next.Prepaid = $revenue * [decimal]0.066
        $next.AP = $revenue * [decimal]0.018
        $next.Accrued = $revenue * [decimal]0.118
        $next.Deferred = $revenue * ((Between-Knots $profile Deferred $p) + (Get-Assumption $Inputs Deferred 0) * $sensitivityFade)
        $next.Commissions = $revenue * ((Between-Knots $profile Commission $p) + (Get-Assumption $Inputs Commission 0) * $sensitivityFade)
        $leaseGrowth = ($revenue - $priorRevenue) * [decimal]0.04
        $next.ROU += $leaseGrowth
        $next.LeaseLiability += $leaseGrowth
        $taxBenefit = [decimal]0
        $taxWeights = [decimal[]]@(.24,.20,.17,.13,.11,.08,.07)
        if ($p -le $taxWeights.Count) { $taxBenefit = $useTax * $taxWeights[$p-1] }
        $taxBenefit = Min-Decimal $taxBenefit $prev.TaxAsset
        $next.TaxAsset -= $taxBenefit
        if ($Freeze -and $p -gt $profile.PreFade) {
            $capex = $revenue * $lock.Capex
            $capexRatio = $lock.Capex
            $da = $revenue * $lock.DA
            $ppeDep = $da - $amort - $techAmort
            $ebit = $revenue * $lock.Margin
            foreach ($key in @('OperatingCash','AR','Prepaid','AP','Accrued','Deferred','Commissions')) { $next[$key] = $lock[$key] * $revenue }
        }
        if ($p -eq $profile.PreFade) {
            $lock = @{ Margin=$ebit/$revenue; DA=$da/$revenue; Capex=$capexRatio }
            foreach ($key in @('OperatingCash','AR','Prepaid','AP','Accrued','Deferred','Commissions')) { $lock[$key] = $next[$key]/$revenue }
        }
        $working = (Get-WorkingCapital $next) - (Get-WorkingCapital $prev)
        $commissionAmort = $prev.Commissions * [decimal]0.39
        $cashCommission = $commissionAmort + $next.Commissions - $prev.Commissions
        $fadeStart = $profile.Horizon - 5
        $steadyShare = [decimal]0
        if ($p -gt $fadeStart) { $steadyShare = [decimal]($p - $fadeStart) / 5 }
        $taxBlend = Min-Decimal 1 (([decimal]($p-1))/4)
        $periodTax = $openingTaxRate + ($taxRate - $openingTaxRate) * $taxBlend
        $nopat = $ebit * (1 - $periodTax)
        $ordinaryInvestment = $capex - $da + $working + $techSpend - $taxBenefit
        $growthAssets = $steadyShare * (Max-Decimal 0 (($g/$return) * (Max-Decimal 0 $nopat) - $ordinaryInvestment))
        $otherInvestment = $techSpend + $growthAssets - $taxBenefit
        $netInvestment = $capex - $da + $working + $otherInvestment
        $borrow = $debtShare * $netInvestment
        if ($borrow -lt -$prev.Debt) { $borrow = -$prev.Debt }
        $refinanced = Min-Decimal 1 ([decimal]($p - 1) / 7)
        $refiRate = $profile.Refinance + (Get-Assumption $Inputs Refinancing 0)
        $debtRate = $originalDebtRate + ($refiRate - $originalDebtRate) * $refinanced
        $interest = $prev.Debt * $debtRate
        $pretax = $ebit - $interest
        $bookTax = (Max-Decimal $pretax 0) * $periodTax
        $netIncome = $pretax - $bookTax
        $owner = $netIncome - $netInvestment + $borrow
        $next.PPE += $capex - $ppeDep
        $next.AcquiredIntangible -= $amort
        $next.TechAssets += $techSpend - $techAmort
        $next.GrowthAssets += $growthAssets
        $next.Debt = $prev.Debt + $borrow
        $next.ModelEquity = $prev.ModelEquity + $netIncome - $owner
        $capital = Get-OperatingCapital $next
        $error = $capital - $next.Debt - $next.ModelEquity
        if ([math]::Abs($error) -gt [decimal]0.00000001) { throw "Unbalanced $Id P$p : $error" }
        $discount *= 1 + $Rate
        $pvPeriods += $owner / $discount
        $schedule.Add([pscustomobject][ordered]@{
            P=$p; End=$valuationDate.AddYears($p).ToString('yyyy-MM-dd'); Revenue=$revenue; Growth=$growth; Subscription=$sub; UpfrontLicense=$sub*$licenseShare; Service=$service
            ACV=$closingContract; Churn=$cohort.Churn; Downs=$cohort.Downs; Price=$cohort.Price; Attach=$cohort.Attach; Logos=$cohort.Logos; AI=$ai; Cyber=$security; Exclusion=$federal
            Delivery=$delivery; ServiceCost=$servicesCost; Sales=$sales; RD=$rd; Admin=$admin; SBC=$sbc; Events=$otherCost; DA=$da; PPEDep=$ppeDep; AcquiredAmort=$amort; TechAmort=$techAmort
            EBIT=$ebit; Margin=$ebit/$revenue; Interest=$interest; BookTax=$bookTax; CashTax=$bookTax-$taxBenefit; NetIncome=$netIncome; NOPAT=$nopat
            Capex=$capex; WCInvestment=$working; CommissionAmort=$commissionAmort; CommissionCash=$cashCommission; OtherInvestment=$otherInvestment; TechSpend=$techSpend; GrowthSpend=$growthAssets; TaxBenefit=$taxBenefit; NetInvestment=$netInvestment; Borrowing=$borrow
            Owner=$owner; PV=$owner/$discount; OperatingCash=$next.OperatingCash; AR=$next.AR; Prepaid=$next.Prepaid; AP=$next.AP; Accrued=$next.Accrued; Deferred=$next.Deferred; Commissions=$next.Commissions
            NetWC=(Get-WorkingCapital $next); PPE=$next.PPE; ROU=$next.ROU; LeaseLiability=$next.LeaseLiability; LegacyIntangibles=$next.AcquiredIntangible; TechAssets=$next.TechAssets; GrowthAssets=$next.GrowthAssets; Goodwill=$next.Goodwill
            OtherAssets=$next.OtherAsset; OtherLiabilities=$next.OtherLiability; TaxAsset=$next.TaxAsset; IC=$capital; Debt=$next.Debt; Equity=$next.ModelEquity; BalanceError=$error; DebtRate=$debtRate
        })
        $prev = $next
        $openingContract = $closingContract
        $priorRevenue = $revenue
    }
    $last = $schedule[$schedule.Count-1]
    $termRevenue = $last.Revenue * (1 + $g)
    $termEbit = $termRevenue * $last.Margin
    $termTaxRate = $taxRate
    $termNopat = $termEbit * (1 - $termTaxRate)
    $termInterest = $last.Debt * ($profile.Refinance + (Get-Assumption $Inputs Refinancing 0))
    $termTax = (Max-Decimal ($termEbit - $termInterest) 0) * $termTaxRate
    $termNI = $termEbit - $termInterest - $termTax
    $termInvest = $g/$return * $termNopat
    $termBorrow = $debtShare * $termInvest
    $termOwner = $termNI - $termInvest + $termBorrow
    $terminal = $termOwner / ($Rate - $g)
    $pvTerminal = $terminal / $discount
    $unfloored = ($pvPeriods + $pvTerminal + $Stub.Excess) / $shares
    [pscustomobject]@{
        Id=$Id; Name=$profile.Name; Probability=$profile.Probability; Value=(Max-Decimal 0 $unfloored); Unfloored=$unfloored
        Rows=$schedule; r=$Rate; g=$g; Return=$return; ReinvestmentRate=$g/$return; Excess=$Stub.Excess; Last=$last
        PeriodPV=$pvPeriods; TerminalPV=$pvTerminal; TerminalValue=$terminal; TerminalRevenue=$termRevenue; TerminalEBIT=$termEbit
        TerminalNOPAT=$termNopat; TerminalNI=$termNI; TerminalInterest=$termInterest; TerminalInvest=$termInvest; TerminalBorrow=$termBorrow; TerminalOwner=$termOwner
    }
}

function Get-Portfolio($Inputs, [decimal]$Rate, [switch]$NoNewBorrowing, [switch]$Freeze) {
    $stub = Get-Stubs $Inputs
    $results = [ordered]@{}
    $weighted = [decimal]0
    $probability = [decimal]0
    foreach ($id in $profiles.Keys) {
        $result = Get-Result $id $Inputs $Rate -NoNewBorrowing:$NoNewBorrowing -Freeze:$Freeze -Stub $stub
        $results[$id] = $result
        $weighted += $result.Probability * $result.Value
        $probability += $result.Probability
    }
    if ($probability -ne [decimal]1) { throw "Probability total: $probability" }
    [pscustomobject]@{ Stub=$stub; Results=$results; Weighted=$weighted }
}

function Export-Schedules($Portfolio) {
    foreach ($entry in $Portfolio.Results.GetEnumerator()) {
        if ($entry.Key -eq 'F') { continue }
        $entry.Value.Rows | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot ('02-model-schedule-' + $entry.Key + '.csv'))
        "### $($entry.Key) $($entry.Value.Name)"
        '| P | Revenue | Sub | Svc | Margin % | SBC | EBIT | Int | Tax | NI | D&A | Capex | WC inv. | Other inv. | Borrow | Owner CF | Invested capital | Debt | Equity |'
        '|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|--:|'
        foreach ($row in $entry.Value.Rows) {
            '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F1} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} | {12:F2} | {13:F2} | {14:F2} | {15:F2} | {16:F2} | {17:F2} | {18:F2} |' -f $row.P,$row.Revenue,$row.Subscription,$row.Service,($row.Margin*100),$row.SBC,$row.EBIT,$row.Interest,$row.BookTax,$row.NetIncome,$row.DA,$row.Capex,$row.WCInvestment,$row.OtherInvestment,$row.Borrowing,$row.Owner,$row.IC,$row.Debt,$row.Equity
        }
    }
}

$knownDiscount = [decimal]100 / ([decimal]1.1 * [decimal]1.1)
if ([math]::Abs($knownDiscount - [decimal]82.64462809917355) -gt [decimal]0.00000001) { throw 'Discount check failed.' }
if ((Between-Knots @{Knots=1,3; Value=2,4} 'Value' 2) -ne [decimal]3) { throw 'Interpolation check failed.' }
$inputs = @{}
if (-not $Original) { foreach ($key in $finalChanges.Keys) { $inputs[$key] = $finalChanges[$key] } }
foreach ($key in $Changes.Keys) { $inputs[$key] = $Changes[$key] }
$portfolio = Get-Portfolio $inputs $baseRate
'r={0:P4} Treasury={1:P4} ERP={2:P4} shares={3:F6} excess={4:F6} L={5:P6} Sept IC={6:F3} stub owner={7:F6}' -f $baseRate,$treasury,$erp,$shares,$portfolio.Stub.Excess,$portfolio.Stub.DebtShare,$portfolio.Stub.SeptemberCapital,$portfolio.Stub.StubOwnerCash
'Weighted: {0:F4}' -f $portfolio.Weighted
foreach ($result in $portfolio.Results.Values) {
    if ($result.Id -eq 'F') {
        '{0} | Value {1:F4} | Before floor {2:F4} | assets {3:F3} claims {4:F3}' -f $result.Id,$result.Value,$result.Unfloored,$result.RecoveryAssets,$result.Claims
        continue
    }
    '{0} | {1:P0} | {2:F4} | before floor {3:F4} | P1 {4:F3} P5 {5:F3} P10 {6:F3} last {7:F3} growth {8:P2} EBIT % {9:P2} | PV periods {10:F3} PV term {11:F3} TV {12:F3} | R {13:P2} | Term revenue {14:F3} EBIT {15:F3} NOPAT {16:F3} NI {17:F3} interest {18:F3} reinvest {19:F3} net debt {20:F3} owner {21:F3}' -f $result.Id,$result.Probability,$result.Value,$result.Unfloored,$result.Rows[0].Revenue,$result.Rows[4].Revenue,$result.Rows[9].Revenue,$result.Last.Revenue,$result.Last.Growth,$result.Last.Margin,$result.PeriodPV,$result.TerminalPV,$result.TerminalValue,$result.Return,$result.TerminalRevenue,$result.TerminalEBIT,$result.TerminalNOPAT,$result.TerminalNI,$result.TerminalInterest,$result.TerminalInvest,$result.TerminalBorrow,$result.TerminalOwner
}
if ($Mode -in @('Rank','All')) {
    $sweep = foreach ($entry in $ranges.GetEnumerator()) {
        $lowInputs = $inputs.Clone()
        $highInputs = $inputs.Clone()
        $lowInputs[$entry.Key] = $entry.Value.Low
        $highInputs[$entry.Key] = $entry.Value.High
        $low = Get-Portfolio $lowInputs $baseRate
        $high = Get-Portfolio $highInputs $baseRate
        [pscustomobject]@{ Assumption=$entry.Key; Low=$low.Weighted; High=$high.Weighted; Span=[math]::Abs($high.Weighted-$low.Weighted) }
    }
    $sweep | Sort-Object Span -Descending | ForEach-Object { '{0,-20} {1,9:F3} {2,9:F3} {3,9:F3}' -f $_.Assumption,$_.Low,$_.High,$_.Span }
}
if ($Mode -in @('Sensitivity','All')) {
    $lower = Get-Portfolio $inputs ($baseRate-[decimal]0.01)
    $higher = Get-Portfolio $inputs ($baseRate+[decimal]0.01)
    $noDebt = Get-Portfolio $inputs $baseRate -NoNewBorrowing
    $preFade = Get-Portfolio $inputs $baseRate -Freeze
    'ID | -100 bp | +100 bp | No borrowing | Hold pre-fade ratios'
    foreach ($id in $portfolio.Results.Keys) {
        '{0} | {1:F3} | {2:F3} | {3:F3} | {4:F3}' -f $id,$lower.Results[$id].Value,$higher.Results[$id].Value,$noDebt.Results[$id].Value,$preFade.Results[$id].Value
    }
    'Weighted | {0:F3} | {1:F3} | {2:F3} | {3:F3}' -f $lower.Weighted,$higher.Weighted,$noDebt.Weighted,$preFade.Weighted
}
if ($Mode -in @('Schedules','All')) { Export-Schedules $portfolio }
