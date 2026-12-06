param([switch]$Json)

$ErrorActionPreference = 'Stop'

# USD billions, shares in billions. Rates are decimal fractions.
$treasury = [decimal]0.0493
$erp = [decimal]0.0462
$priorErp = [decimal]0.0441
$valuationDate = [datetime]'2026-11-30'
$shares = [decimal]4.147835440
$minimumCash = [decimal]3.000
$trappedUnrestrictedCash = [decimal]0
$probability = [ordered]@{ A = [decimal]0.65; B = [decimal]0.08; C = [decimal]0.25; D = [decimal]0.02 }

# Netflix Q3 2026 Form 10-Q, consolidated balance sheet, Notes 5, 7 and 8.
$filed = @{
    Cash = [decimal]8.194275; ShortInvestments = [decimal]0.028678; Equity = [decimal]29.286253
    Debt = [decimal]15.132394; ContentAssets = [decimal]34.605477; ContentLiabilities = [decimal]5.608103
    PPE = [decimal]2.560619; OtherCurrentAssets = [decimal]4.999384; AccountsPayable = [decimal]0.860098
    Accrued = [decimal]3.301264; DeferredRevenue = [decimal]1.779633
    OtherNonCurrentAssets = [decimal]8.293521; OtherNonCurrentLiabilities = [decimal]2.714209
    LeaseAssets = [decimal]1.969057; LeaseLiabilities = [decimal]2.252237
    CurrentLeaseLiabilities = [decimal]0.435730; LongLeaseLiabilities = [decimal]1.816507
    InterestSwapAsset = [decimal]0.001123; InterestSwapLiability = [decimal]0.145158
}
$realizableDeferredTax = [decimal]0.900
$dtaUse = [decimal[]]@(.17,.18,.16,.14,.12,.08,.05,0,0,0)
$taxRates = [decimal[]]@(.17,.175,.18,.185,.19,.192,.195,.198,.20,.20)

# Q3 letter guidance and interim actuals, then cash/expense allocation judgments.
$q4 = @{
    Revenue = [decimal]13.442; OperatingIncome = [decimal]3.500; RestructuringRate = [decimal]0.012
    NineMonthRevenue = [decimal]37.683871; YearAds = [decimal]2.700; Ads = [decimal]0.850
    YearFCF = [decimal]12; NineMonthCFO = [decimal]10.196296; NineMonthCapex = [decimal]0.693540
    ContentDA = [decimal]5.200; ContentCash = [decimal]5.100; DA = [decimal]0.105
    RegularCapex = [decimal]0.350; StudioCapex = [decimal]0.400
    Sales = [decimal]1.150; Tech = [decimal]1.060; GA = [decimal]0.620
    BookInterest = [decimal]0.185; SBC = [decimal]0.150; Tax = [decimal]0.17
    Q3Buybacks = [decimal]4.800; PrincipalMaturity = [decimal]1; NoteCoupon = [decimal]0.04375
}

# Full-year 2027 start values, then years ending each November. Core costs and
# capital ratios interpolate between years 1, 3, 6 and 10. All are judgments.
# Order of cost ratios is content amortization, other cost of revenue, sales,
# technology, then G&A. Capital ratios are regular capex, ordinary D&A and
# closing non-content trade working capital, as shares of core revenue.
$coreA = @{
    Member = [decimal[]]@(.055,.050,.046,.041,.034,.028,.023,.019,.016,.014)
    Yield = [decimal[]]@(.045,.041,.038,.034,.032,.028,.026,.024,.022,.021)
    Ads = [decimal[]]@(.35,.28,.22,.17,.13,.10,.08,.065,.055,.045)
    Interest = [decimal[]]@(.0495,.0515,.0535,.0555,.0568,.0568,.0568,.0568,.0568,.0568)
    Costs = @([decimal[]]@(.334,.139,.075,.077,.039),[decimal[]]@(.324,.140,.073,.074,.037),[decimal[]]@(.316,.140,.071,.071,.035),[decimal[]]@(.312,.138,.070,.070,.034))
    Capital = @([decimal[]]@(.0185,.0082,-.010),[decimal[]]@(.0180,.0088,-.010),[decimal[]]@(.0175,.0095,-.010),[decimal[]]@(.0175,.0102,-.010))
    ContentCash = [decimal[]]@(1.12,1.13,1.13)
}
$coreC = @{
    Member = [decimal[]]@(.035,.022,.010,.001,-.005,-.006,-.004,0,.003,.005)
    Yield = [decimal[]]@(.038,.028,.022,.020,.019,.018,.018,.019,.019,.020)
    Ads = [decimal[]]@(.30,.20,.14,.10,.07,.05,.04,.03,.03,.03)
    Interest = [decimal[]]@(.0495,.0526,.055,.0595,.0643,.0643,.0643,.0643,.0643,.0643)
    Costs = @([decimal[]]@(.346,.146,.078,.079,.040),[decimal[]]@(.360,.149,.078,.076,.040),[decimal[]]@(.393,.153,.083,.074,.043),[decimal[]]@(.412,.155,.083,.074,.044))
    Capital = @([decimal[]]@(.0180,.0082,-.007),[decimal[]]@(.0175,.0088,-.004),[decimal[]]@(.0165,.0094,0),[decimal[]]@(.0160,.0098,.003))
    ContentCash = [decimal[]]@(1.12,1.14,1.15)
}
$periodAnchors = @(1,3,6,10)
$cases = [ordered]@{
    A = @{ Core = $coreA; G = [decimal]0.030; MoatReturn = [decimal]0.140 }
    B = @{ Core = $coreA; G = [decimal]0.030; MoatReturn = [decimal]0.140 }
    C = @{ Core = $coreC; G = [decimal]0.020; MoatReturn = [decimal]0 }
}
$partnerUsers = [decimal[]]@(0,4,10,18,29,40,50,59,66,72)
$partnerYield = [decimal[]]@(0,30,36,42,46,49,52,54,56,58)
$partnerCosts = [decimal[]]@(0,.225,.055,.070,.030)
$partnerCapex = [decimal]0.04
$partnerDA = [decimal]0.03
$partnerWC = [decimal]0.06
$distress = @{ Period = 5; Cash = [decimal]1.5; OtherRecoveries = [decimal]1.5; PlatformAndRights = [decimal]7; PriorityAndCosts = [decimal]2.5; DebtClaims = [decimal]14.337 }

$factor = [decimal]1
foreach ($year in 1..2) { $factor *= [decimal]1.10 }
if ([decimal]121 / $factor -ne [decimal]100) { throw 'Known discount calculation failed.' }

$rate = $treasury + $erp
$swapFinancing = $filed.InterestSwapLiability - $filed.InterestSwapAsset
$filedLiquid = $filed.Cash + $filed.ShortInvestments
$filedAvailableExcess = $filedLiquid - $minimumCash - $trappedUnrestrictedCash
$investedCapital = $filed.Equity + $filed.Debt + $swapFinancing - $filedAvailableExcess
$debtShare = $filed.Debt / $investedCapital
$fiscal26Revenue = $q4.NineMonthRevenue + $q4.Revenue
$fiscal26Subscriptions = $fiscal26Revenue - $q4.YearAds
$q4CashFlow = $q4.YearFCF - ($q4.NineMonthCFO - $q4.NineMonthCapex)
$q4NormalCashFlow = $q4CashFlow + $q4.StudioCapex
$finalCoupon = $q4.PrincipalMaturity * $q4.NoteCoupon / [decimal]2
$preFraction = [decimal]2 / [decimal]3
$decFraction = [decimal]1 / [decimal]3
$preFCF = $q4NormalCashFlow * $preFraction - $finalCoupon * $decFraction
$preRepurchases = $q4.Q3Buybacks * $preFraction
$openingLiquid = $filedLiquid + $preFCF - $q4.PrincipalMaturity - $preRepurchases
$excess = $openingLiquid - $minimumCash - $trappedUnrestrictedCash
$restructuring = $q4.Revenue * $q4.RestructuringRate
$severanceCash = $restructuring * $decFraction * ([decimal]1 - $q4.Tax)
$q4EstimatedNet = ($q4.OperatingIncome - $q4.BookInterest) * ([decimal]1 - $q4.Tax)
$q4WorkingCapital = $q4EstimatedNet + $q4.SBC + $q4.DA - $q4.RegularCapex - $q4.StudioCapex -
    ($q4.ContentCash - $q4.ContentDA) - $q4CashFlow

$filedTrade = $filed.OtherCurrentAssets - $filed.AccountsPayable - $filed.Accrued - $filed.DeferredRevenue + $filed.CurrentLeaseLiabilities
$filedOther = $filed.OtherNonCurrentAssets - $filed.LeaseAssets - $filed.InterestSwapAsset - $realizableDeferredTax -
    ($filed.OtherNonCurrentLiabilities - $filed.LongLeaseLiabilities - $filed.InterestSwapLiability)
$filedCapitalCheck = $minimumCash + $trappedUnrestrictedCash + $filedTrade + $filed.ContentAssets - $filed.ContentLiabilities +
    $filed.PPE + $filedOther + $realizableDeferredTax + $filed.LeaseAssets - $filed.LeaseLiabilities
if ([math]::Abs([decimal]($filedCapitalCheck - $investedCapital)) -gt [decimal]0.0000001) { throw 'Filed operating balance sheet did not tie.' }

$open = @{
    Cash = $minimumCash + $trappedUnrestrictedCash; Trade = $filedTrade + $preFraction * $q4WorkingCapital
    Content = $filed.ContentAssets + $preFraction * ($q4.ContentCash - $q4.ContentDA)
    ContentLiability = $filed.ContentLiabilities
    PPE = $filed.PPE + $preFraction * ($q4.RegularCapex - $q4.DA)
    Other = $filedOther; DTA = $realizableDeferredTax
    ROU = $filed.LeaseAssets; Lease = $filed.LeaseLiabilities; Debt = $filed.Debt - $q4.PrincipalMaturity
}
$openEquity = $open.Cash + $open.Trade + $open.Content - $open.ContentLiability + $open.PPE + $open.Other + $open.DTA +
    $open.ROU - $open.Lease - $open.Debt - $swapFinancing
$cashRatio = $minimumCash / $fiscal26Revenue
$otherRatio = $open.Other / $fiscal26Revenue
$leaseAssetRatio = $open.ROU / $fiscal26Revenue
$leaseLiabilityRatio = $open.Lease / $fiscal26Revenue
$contentLiabilityRatio = $open.ContentLiability / $fiscal26Revenue
$decRevenue = $q4.Revenue * $decFraction
$decAds = $q4.Ads * $decFraction
$decCosts = [decimal[]]@($q4.ContentDA, ($q4.Revenue - $q4.OperatingIncome - $q4.ContentDA - $q4.Sales - $q4.Tech - $q4.GA), $q4.Sales, $q4.Tech, ($q4.GA - $restructuring))

function Get-Interpolated([int]$Period, $Values, [int]$Column) {
    for ($j = 1; $j -lt $periodAnchors.Count; $j++) {
        if ($Period -le $periodAnchors[$j]) {
            $position = [decimal]($Period - $periodAnchors[$j - 1]) / [decimal]($periodAnchors[$j] - $periodAnchors[$j - 1])
            return $Values[$j - 1][$Column] + ($Values[$j][$Column] - $Values[$j - 1][$Column]) * $position
        }
    }
}

function Get-Drivers([string]$Id, [switch]$HoldRatios) {
    $spec = $cases[$Id].Core
    $sub = $fiscal26Subscriptions
    $ad = $q4.YearAds
    $priorRevenue = $fiscal26Revenue
    $preFade = $null
    for ($i = 0; $i -lt 10; $i++) {
        $year = $i + 1
        $sub *= ([decimal]1 + $spec.Member[$i]) * ([decimal]1 + $spec.Yield[$i])
        $ad *= [decimal]1 + $spec.Ads[$i]
        $partner = [decimal]0
        if ($Id -eq 'B') { $partner = $partnerUsers[$i] * $partnerYield[$i] / [decimal]1000 }
        $core = $sub + $ad
        $costs = for ($j = 0; $j -lt 5; $j++) {
            (Get-Interpolated $year $spec.Costs $j) * $core + $partnerCosts[$j] * $partner
        }
        $capex = (Get-Interpolated $year $spec.Capital 0) * $core + $partnerCapex * $partner
        $da = (Get-Interpolated $year $spec.Capital 1) * $core + $partnerDA * $partner
        if ($year -eq 1) {
            $janNov = [decimal]11 / [decimal]12
            $sub = ($decRevenue - $decAds) + $janNov * $sub
            $ad = $decAds + $janNov * $ad
            $core = $sub + $ad
            for ($j = 0; $j -lt 5; $j++) { $costs[$j] = $costs[$j] * $janNov + $decCosts[$j] * $decFraction }
            $capex = $capex * $janNov + $q4.RegularCapex * $decFraction + $q4.StudioCapex
            $da = $da * $janNov + $q4.DA * $decFraction
        }
        $revenue = $core + $partner
        $cash = $cashRatio * $revenue + $trappedUnrestrictedCash
        $trade = (Get-Interpolated $year $spec.Capital 2) * $core + $partnerWC * $partner
        if ($year -eq 3) { $preFade = @{ Revenue = $revenue; Costs = $costs; Capex = $capex; DA = $da; Trade = $trade } }
        if ($HoldRatios -and $year -gt 3) {
            $scale = $revenue / $preFade.Revenue
            $costs = $preFade.Costs | ForEach-Object { [decimal]$_ * $scale }
            $capex = $preFade.Capex * $scale
            $da = $preFade.DA * $scale
            $trade = $preFade.Trade * $scale
        }
        $opex = [decimal]0
        foreach ($cost in $costs) { $opex += [decimal]$cost }
        [pscustomobject]@{
            Year = $year; Date = $valuationDate.AddYears($year).ToString('yyyy-MM-dd'); Revenue = $revenue
            Growth = $revenue / $priorRevenue - [decimal]1; Subscriptions = $sub; Advertising = $ad; Partner = $partner
            Core = $core; ContentDA = $costs[0]; OtherCOGS = $costs[1]; Sales = $costs[2]; Tech = $costs[3]; GA = $costs[4]
            EBIT = $revenue - $opex; Capex = $capex; DA = $da; Cash = $cash; Trade = $trade; Other = $otherRatio * $revenue
            ROU = $leaseAssetRatio * $core; Lease = $leaseLiabilityRatio * $core; ContentLiability = $contentLiabilityRatio * $core
        }
        $priorRevenue = $revenue
    }
}

function Get-Projection([string]$Id, [switch]$NoNewDebt, [switch]$HoldRatios) {
    $case = $cases[$Id]
    $drivers = @(Get-Drivers $Id -HoldRatios:$HoldRatios)
    $mature = $drivers[-1]
    $returnOnNewCapital = $case.MoatReturn
    if ($returnOnNewCapital -eq 0) { $returnOnNewCapital = $rate }
    $g = $case.G
    $matureGrowthCapital = $g / $returnOnNewCapital * $mature.EBIT * ([decimal]1 + $g) * ([decimal]1 - $taxRates[-1])
    $recurringMatureCapital = ($mature.Capex - $mature.DA) * ([decimal]1 + $g) + $g *
        ($mature.Cash - $trappedUnrestrictedCash + $mature.Trade + $mature.Other + $mature.ROU - $mature.Lease)
    $targetContentRatio = [decimal]1 + ($matureGrowthCapital - $recurringMatureCapital) / ($mature.ContentDA * ([decimal]1 + $g))

    $prior = $open.Clone()
    $equity = $openEquity
    for ($i = 0; $i -lt 10; $i++) {
        $row = $drivers[$i]
        $year = $row.Year
        $tax = $taxRates[$i]
        $fundingRate = $case.Core.Interest[$i]
        $debtInterest = $prior.Debt * $fundingRate
        $pretax = $row.EBIT - $debtInterest
        $bookTax = $pretax * $tax
        $netIncome = $pretax - $bookTax
        if ($year -le 3) { $contentRatio = $case.Core.ContentCash[$i] }
        else { $contentRatio = $case.Core.ContentCash[2] + ($targetContentRatio - $case.Core.ContentCash[2]) * [decimal]($year - 3) / [decimal]7 }
        $contentCash = $row.ContentDA * $contentRatio
        if ($year -eq 1) {
            $contentCash = ($row.ContentDA - $q4.ContentDA * $decFraction) * $contentRatio + $q4.ContentCash * $decFraction
        }
        $wc = ($row.Cash + $row.Trade) - ($prior.Cash + $prior.Trade)
        $taxUse = $dtaUse[$i]
        $dta = $prior.DTA - $taxUse
        $otherDelta = ($row.Other + $row.ROU - $row.Lease) - ($prior.Other + $prior.ROU - $prior.Lease)
        $exception = [decimal]0
        if ($year -eq 1) { $exception = $severanceCash }
        $operatingReinvestment = $contentCash + $otherDelta - $taxUse + $exception
        $allDA = $row.ContentDA + $row.DA
        $netInvestment = $row.Capex - $allDA + $wc + $operatingReinvestment
        $borrowing = $netInvestment * $debtShare
        if ($NoNewDebt) { $borrowing = [decimal]0 }
        $debt = $prior.Debt + $borrowing
        $owner = $netIncome - $netInvestment + $borrowing
        $equity += $netIncome - $exception - $owner
        $content = $prior.Content + $contentCash - $row.ContentDA + $row.ContentLiability - $prior.ContentLiability
        $ppe = $prior.PPE + $row.Capex - $row.DA
        $assetsNetOfOpLiabilities = $row.Cash + $row.Trade + $content - $row.ContentLiability + $ppe + $row.Other + $dta + $row.ROU - $row.Lease
        $balance = $assetsNetOfOpLiabilities - $debt - $swapFinancing - $equity
        if ([math]::Abs([decimal]$balance) -gt [decimal]0.0000001) { throw "$Id year $year did not balance: $balance" }
        [pscustomobject][ordered]@{
            Year = $year; Date = $row.Date; Revenue = $row.Revenue; Growth = $row.Growth; Subscriptions = $row.Subscriptions
            Advertising = $row.Advertising; Partner = $row.Partner; ContentDA = $row.ContentDA; OtherCOGS = $row.OtherCOGS
            Sales = $row.Sales; Tech = $row.Tech; GA = $row.GA; EBIT = $row.EBIT; Margin = $row.EBIT / $row.Revenue
            Rate = $fundingRate; Interest = $debtInterest; TaxRate = $tax; BookTax = $bookTax; CashTax = $bookTax - $taxUse
            NetIncome = $netIncome; DA = $allDA; OrdinaryDA = $row.DA; Capex = $row.Capex; WC = $wc
            ContentCash = $contentCash; NonContentOtherInvestment = $otherDelta - $taxUse + $exception
            Investment = $netInvestment; Borrowing = $borrowing; ExceptionalCash = $exception; Owner = $owner
            OpCash = $row.Cash; Trade = $row.Trade; Content = $content; ContentLiability = $row.ContentLiability
            PPE = $ppe; Other = $row.Other; DTA = $dta; ROU = $row.ROU; Lease = $row.Lease
            NetAssets = $assetsNetOfOpLiabilities; Swap = $swapFinancing; Debt = $debt; Equity = $equity; Balance = $balance
        }
        $prior = @{ Cash = $row.Cash; Trade = $row.Trade; Content = $content; ContentLiability = $row.ContentLiability; PPE = $ppe
            Other = $row.Other; DTA = $dta; ROU = $row.ROU; Lease = $row.Lease; Debt = $debt }
    }
}

function Get-Value([string]$Id, [decimal]$DiscountRate, $Rows, [switch]$NoNewDebt) {
    $case = $cases[$Id]
    $g = $case.G
    $R = $case.MoatReturn
    if ($R -eq 0) { $R = $DiscountRate }
    $next = [decimal]1 + $g
    $mature = $Rows[-1]
    $ebit = $mature.EBIT * $next
    $interest = $mature.Debt * $mature.Rate
    $net = ($ebit - $interest) * ([decimal]1 - $mature.TaxRate)
    $nopat = $ebit * ([decimal]1 - $mature.TaxRate)
    $investment = $g / $R * $nopat
    if ($DiscountRate -eq $rate) {
        $ratioInvestment = ($mature.Capex - $mature.DA + $mature.ContentCash) * $next + $g *
            ($mature.OpCash - $trappedUnrestrictedCash + $mature.Trade + $mature.Other + $mature.ROU - $mature.Lease)
        if ([math]::Abs([decimal]($ratioInvestment - $investment)) -gt [decimal]0.0000001) {
            throw "$Id terminal investment does not reconcile to the final ratios."
        }
    }
    $borrow = $investment * $debtShare
    if ($NoNewDebt) { $borrow = [decimal]0 }
    $owner = $net - $investment + $borrow
    if ($DiscountRate -le $g) { throw 'Discount rate must exceed terminal growth.' }
    $tv = $owner / ($DiscountRate - $g)
    $df = [decimal]1
    $pv = [decimal]0
    foreach ($row in $Rows) { $df *= [decimal]1 + $DiscountRate; $pv += $row.Owner / $df }
    $raw = ($pv + $tv / $df + $excess) / $shares
    [pscustomobject][ordered]@{
        R = $R; G = $g; ReinvestmentRate = $g / $R; TerminalRevenue = $mature.Revenue * $next
        TerminalEBIT = $ebit; TerminalInterest = $interest; TerminalNet = $net; TerminalNOPAT = $nopat
        TerminalInvestment = $investment; TerminalBorrowing = $borrow; TerminalOwner = $owner
        TerminalValue = $tv; PVFlows = $pv; PVTerminal = $tv / $df; Excess = $excess
        Raw = $raw; Floored = [math]::Max([decimal]0, $raw)
    }
}

function Get-DistressValue([decimal]$DiscountRate) {
    $factor = [decimal]1
    foreach ($year in 1..$distress.Period) { $factor *= [decimal]1 + $DiscountRate }
    $residual = $distress.Cash + $distress.OtherRecoveries + $distress.PlatformAndRights - $distress.PriorityAndCosts - $distress.DebtClaims
    $raw = $residual / $factor / $shares
    [pscustomobject]@{ Residual = $residual; Raw = $raw; Floored = [math]::Max([decimal]0,$raw) }
}

$reports = [ordered]@{}
$weighted = [decimal]0
$weightedCutoff = [decimal]0
foreach ($id in $cases.Keys) {
    $rows = @(Get-Projection $id)
    $base = Get-Value $id $rate $rows
    $cutoff = Get-Value $id ($treasury + $priorErp) $rows
    $reports[$id] = [pscustomobject]@{
        Rows = $rows; Base = $base; Cutoff = $cutoff.Floored
        LowRate = (Get-Value $id ($rate - [decimal]0.01) $rows).Floored
        HighRate = (Get-Value $id ($rate + [decimal]0.01) $rows).Floored
        NoBorrow = (Get-Value $id $rate @(Get-Projection $id -NoNewDebt) -NoNewDebt).Floored
        HoldRatios = (Get-Value $id $rate @(Get-Projection $id -HoldRatios)).Floored
    }
    $weighted += $base.Floored * $probability[$id]
    $weightedCutoff += $cutoff.Floored * $probability[$id]
}
$reports['D'] = Get-DistressValue $rate
$weighted += $reports['D'].Floored * $probability['D']
$weightedCutoff += (Get-DistressValue ($treasury + $priorErp)).Floored * $probability['D']

$output = [pscustomobject][ordered]@{
    Rate = $rate; Shares = $shares; DebtShare = $debtShare; InvestedCapital = $investedCapital
    Fiscal26Revenue = $fiscal26Revenue; Q4Fcf = $q4CashFlow; Q4WorkingCapital = $q4WorkingCapital
    PreFcf = $preFCF; PreRepurchases = $preRepurchases; OpeningLiquid = $openingLiquid; Excess = $excess
    Opening = $open; OpeningEquity = $openEquity; Reports = $reports; Weighted = $weighted; WeightedCutoff = $weightedCutoff
}
if ($Json) { $output | ConvertTo-Json -Depth 12 -Compress }
else {
    $output | Select-Object -ExcludeProperty Reports -Property * | Format-List
    foreach ($id in $cases.Keys) {
        "Outcome $id"
        $reports[$id].Rows | Format-List
        $reports[$id].Base | Format-List
        $reports[$id] | Select-Object Cutoff,LowRate,HighRate,NoBorrow,HoldRatios | Format-List
    }
    'Outcome D'
    $reports['D'] | Format-List
}
