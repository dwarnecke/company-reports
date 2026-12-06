param([ValidateSet('Summary','All')][string]$Detail = 'Summary')
$ErrorActionPreference = 'Stop'

# Only read the prior script's literal scenario inputs. The prior valuation is never executed here.
$source = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-model-dcf.ps1') -Raw
$published = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\03-model.md') -Raw -Encoding UTF8
$pathText = [regex]::Match($source,'(?ms)^\$paths = \[ordered\]@\{(.*?)^\}\r?$').Groups[1].Value
$caseBlocks = [regex]::Matches($pathText,'(?ms)^    ([A-D]) = @\{(.*?)^    \}')
# Use a single-quoted regex to match the literal PowerShell null token without interpolation.
$literal = '(\w+)\s*=\s*(?:\[decimal\[\]\]\(([0-9., \-]+)\)|\[decimal\](-?[0-9.]+)|(\$null)|''([^'']+)'')'
$cases = [ordered]@{}
foreach ($caseBlock in $caseBlocks) {
    $assumptions = @{}
    foreach ($match in [regex]::Matches($caseBlock.Groups[2].Value,$literal)) {
        $key = $match.Groups[1].Value
        if ($match.Groups[2].Success) {
            $assumptions[$key] = [decimal[]]($match.Groups[2].Value -split ',' | ForEach-Object { [decimal]($_.Trim()) })
        } elseif ($match.Groups[3].Success) {
            $assumptions[$key] = [decimal]$match.Groups[3].Value
        } elseif ($match.Groups[4].Success) {
            $assumptions[$key] = $null
        } else {
            $assumptions[$key] = $match.Groups[5].Value
        }
    }
    if ($assumptions.Count -ne 25) { throw "Expected 25 assumptions in case $($caseBlock.Groups[1].Value) and found $($assumptions.Count)." }
    $cases[$caseBlock.Groups[1].Value] = $assumptions
}
if ($cases.Count -ne 4) { throw 'Missing going-concern input blocks.' }

# Historical source rows from FY26 Form 10-K and October FY27 Form 10-Q.
# Columns: FY26, FY25, FY24, October 2026 quarter, October 2025 quarter.
$history = [ordered]@{
    Revenue          = [decimal[]](21448,18831,16285,4354,3885)
    OperatingIncome  = [decimal[]](5884,4923,3630,868,534)
    NetIncome        = [decimal[]](4566,3869,2963,695,446)
    Depreciation     = [decimal[]](187,172,159,47,44)
    Amortization     = [decimal[]](659,637,630,165,165)
    CashPPE          = [decimal[]](175,84,191,75,38)
    SBC              = [decimal[]](2056,1968,1940,495,543)
    Restructuring    = [decimal[]](293,15,223,11,0)
    RnD              = [decimal[]](3376,2928,2754,788,843)
    CashAcquisitions = [decimal[]](0,184,83,126,0)
    CashOperations   = [decimal[]](8838,6207,4884,1062,637)
    CreditLosses     = [decimal[]](237,134,118,64,40)
    OperatingChanges = [decimal[]](-4,-206,-429,-349,-636)
    TaxReceivable    = [decimal[]](-74,27,-48,92,19)
    LeaseChange      = [decimal[]](-93,-77,-71,-35,-23)
    LoanPurchases    = [decimal[]](6755,3992,2538,1798,1297)
    LoanSales        = [decimal[]](2210,562,234,781,213)
    LoanPrincipal    = [decimal[]](4253,2706,2068,1048,876)
}
$corpCash = [decimal]4042 + 1279 + 371
$cashFloor = [decimal]850
$interestPayable = [decimal]67
$tradeAssets = [decimal]612 + 33 + 714
$tradeLiabilities = [decimal]912 + 516 + 1099 + 103 + 870 - 67 - 103
$loanAssets = [decimal]1566 + 92 - 970
$tangibleAssets = [decimal]1054
$goodwill = [decimal]14077
$finiteAssets = [decimal]4517
$otherAssets = [decimal]652 + 168 + 772
$otherLiabilities = [decimal]686 + 103 + 286 + 320
$octNetTrade = $tradeAssets - $tradeLiabilities + $cashFloor
$fy27GuideRevenue = [decimal[]](5859,4234,3020,5415,2774,661,1261)
$q1ActualRevenue = [decimal[]](1434,999,650,199,708,51,313)
$q2Mix = [decimal[]](1485,1040,700,500,620,283,314.5)
$novMix = [decimal[]](0.33,0.33,0.33,0.12,0.33,0.14,0.33)
$novEbit = [decimal]979.5 / 4
$fy27Ebit = [decimal]7449
$cashTaxGuide = [decimal]2000
$flatTax = [decimal]0.245
$fedLossUse = [decimal]3
$treasury = [decimal]0.0493
$equityPremium = [decimal]0.0441
$valuationRate = $treasury + $equityPremium
$shareCount = [decimal]263469358 / 1000000 + 1
$bankruptcyChance = [decimal]0.01

# Original coupon cohorts ordered by first period without their coupon.
$oldDebt = [decimal[]](500,750,500,750,1250,1000,1250)
$oldCoupon = [decimal[]](0.0135,0.05125,0.0165,0.0495,0.0520,0.0550,0.0550)
$releasePeriod = @(2,3,5,6,8,11,28)
$acquiredAmortization = [decimal[]](435,343,322,302,272,222,167,132,100,85)
$depreciationPercent = [decimal[]](0.0086,0.0087,0.0088,0.0089,0.0090,0.0090,0.0091,0.0092,0.0093,0.0094)
$catchupFraction = [decimal[]](0,0,0,0,0,0,0,0.3333333333,0.6666666667,1)
$preFadePeriod = 7
$dealCash = [decimal]3312
$dealShares = [decimal]368
$dealDiscount = [decimal]0.15
$dealFees = [decimal]55
$originalAssumedBasis = [decimal]2000
$revisedDealIncomeTax = [decimal]0
$disposedGoodwill = [decimal]641
$disposedIntangibles = [decimal]2400
$distressedEarnings = [decimal]725
$distressedMultiple = [decimal]4
$distressedLiquidCash = [decimal]2200
$distressedPriority = [decimal]850
# Section 197 corroboration is an indication using original goodwill and elapsed months.
$initialMailGoodwill = [decimal]8102
$sec197Months = [decimal]180
$elapsedTaxMonths = [decimal]62

function Total($Values) {
    $answer = [decimal]0
    foreach ($number in $Values) { $answer += [decimal]$number }
    return $answer
}
function Reconcile([decimal]$Observed,[decimal]$Expected,[string]$Caption) {
    if ([math]::Abs([decimal]($Observed - $Expected)) -gt [decimal]0.000001) {
        throw "$Caption failed. Observed $Observed, expected $Expected."
    }
}
function Discount-Factor([decimal]$Rate,[int]$Periods) {
    $factor = [decimal]1
    foreach ($unused in 1..$Periods) { $factor *= 1 + $Rate }
    return $factor
}
Reconcile ([decimal]121 / (Discount-Factor 0.10 2)) 100 'Known discount check'
$trailing = [ordered]@{}
foreach ($key in $history.Keys) {
    $h = $history[$key]
    $trailing[$key] = $h[3] - $h[4] + $h[0]
}
$trailing['DA'] = $trailing.Depreciation + $trailing.Amortization
$trailing['OperatingWorkingCapitalUse'] = -($trailing.OperatingChanges - $trailing.TaxReceivable - $trailing.LeaseChange)
$trailing['NetRetainedLoanCashUse'] = $trailing.LoanPurchases - $trailing.LoanSales - $trailing.LoanPrincipal
$trailing['EBITBeforeRestructuring'] = $trailing.OperatingIncome + $trailing.Restructuring
$annualSegmentRevenue = [decimal[]](11592,8584,1272)
$latestSegmentRevenue = [decimal[]](3083,958,313)
$previousSegmentRevenue = [decimal[]](2674,894,317)
$annualSegmentIncome = [decimal[]](8928,6308,604)
$latestSegmentIncome = [decimal[]](2353,628,202)
$previousSegmentIncome = [decimal[]](2105,584,139)
$trailingSegmentRevenue = @()
$trailingSegmentIncome = @()
for ($i = 0; $i -lt 3; $i++) {
    $trailingSegmentRevenue += $annualSegmentRevenue[$i] + $latestSegmentRevenue[$i] - $previousSegmentRevenue[$i]
    $trailingSegmentIncome += $annualSegmentIncome[$i] + $latestSegmentIncome[$i] - $previousSegmentIncome[$i]
}
Reconcile (Total $trailingSegmentRevenue) $trailing.Revenue 'Trailing segment revenue'
$incrementalHistoricalEbit = [decimal]($history.OperatingIncome[0] + $history.Restructuring[0] -
    $history.OperatingIncome[1] - $history.Restructuring[1]) / ($history.Revenue[0] - $history.Revenue[1])
$openDebt = Total $oldDebt
$regularInterest = [decimal]0
for ($i = 0; $i -lt $oldDebt.Count; $i++) { $regularInterest += $oldDebt[$i] * $oldCoupon[$i] }
$openingInvested = $octNetTrade + $tangibleAssets + $goodwill + $finiteAssets + $loanAssets + $otherAssets - $otherLiabilities
$octExcess = $corpCash - $interestPayable - $cashFloor
Reconcile $openingInvested (18235 + 6922 - 970 - $octExcess) 'October financing reconciliation'
$targetDebtFraction = $openDebt / $openingInvested
$novCashChange = ($novEbit - $regularInterest / 12) * (1 - $flatTax) + 69 + 165 - [decimal]21.25 - [decimal]1472 / 3
$freeAssets = $octExcess + $novCashChange
$taxPayment = $cashTaxGuide - ($fy27Ebit - $regularInterest) * $flatTax
$stubOldEbit = $fy27Ebit - $history.OperatingIncome[3] - $novEbit -
    ($fy27GuideRevenue[6] - $q1ActualRevenue[6] - $q2Mix[6]) * [decimal]0.22 + 10
$novRevenue = [decimal[]]::new(7)
$stubOldRevenue = [decimal[]]::new(7)
for ($p = 0; $p -lt 7; $p++) {
    $novRevenue[$p] = $q2Mix[$p] * $novMix[$p]
    $stubOldRevenue[$p] = $fy27GuideRevenue[$p] - $q1ActualRevenue[$p] - $novRevenue[$p]
}
$stubOldRevenue[6] = $q2Mix[6] - $novRevenue[6]
$modeledSaleTax = ($dealCash + $dealShares - $dealFees - $originalAssumedBasis) * $flatTax

function Get-CaseConsistentDrivers([string]$Id,$Case) {
    $copy = $Case.Clone()
    if ($Id -eq 'B' -or $Id -eq 'C') {
        $ordinary = $cases['A']
        foreach ($line in @('QboUsers','QboMix','OnlineActivity','OnlineYield','Desktop','ProTax')) {
            $copy[$line] = $ordinary[$line]
        }
        $copy.StubGrowth = [decimal[]]$Case.StubGrowth.Clone()
        foreach ($index in @(0,1,2,5)) { $copy.StubGrowth[$index] = $ordinary.StubGrowth[$index] }
        if ($Id -eq 'B') {
            foreach ($line in @('KarmaActions','KarmaYield','LoanRatio')) { $copy[$line] = $ordinary[$line] }
            $copy.StubGrowth[4] = $ordinary.StubGrowth[4]
        }
    }
    return $copy
}

function Get-Scenario($Case, [decimal]$Discount, [decimal]$SaleTax, [bool]$FundInvestment, [bool]$Freeze) {
    $tgt = [decimal]0
    if ($FundInvestment) { $tgt = $targetDebtFraction }
    $stableR = $Case.R
    if ($null -eq $stableR) { $stableR = $Discount }
    $growth = $Case.G
    $terminalReinvestShare = $growth / $stableR
    $laterStub = [decimal[]]::new(6)
    $product = [decimal[]]$stubOldRevenue.Clone()
    for ($p = 0; $p -lt 6; $p++) {
        $laterStub[$p] = ($q1ActualRevenue[$p] + $novRevenue[$p]) * (1 + $Case.StubGrowth[$p])
        $product[$p] += $laterStub[$p]
    }
    $stubEbit = $stubOldEbit + (Total $laterStub) * $Case.StubEbit
    $stubCapex = [decimal]255 - 85 - [decimal]21.25 + $Case.StubCapex

    $pp = $tangibleAssets + [decimal]21.25 - 16
    $ip = $finiteAssets - 53
    $gw = $goodwill
    $cashAndTrade = $octNetTrade
    $loans = $loanAssets
    $otherOps = $otherAssets - $otherLiabilities
    $bookCapital = $pp + $ip + $gw + $cashAndTrade + $loans + $otherOps
    $bookCommon = $bookCapital - $openDebt
    $grossCorpDebt = $openDebt
    $pvOps = [decimal]0
    $disc = [decimal]1
    $schedule = @()
    for ($year = 1; $year -le 10; $year++) {
        $i = $year - 1
        $release = [decimal]0
        $addBackTaxTiming = [decimal]0
        if ($year -eq 1) {
            $release = $disposedGoodwill + $disposedIntangibles
            $addBackTaxTiming = $taxPayment
        } else {
            $j = $year - 2
            $product[0] += $product[0] * ($Case.QboUsers[$j] + $Case.QboMix[$j] + $Case.QboUsers[$j] * $Case.QboMix[$j])
            $product[1] += $product[1] * ($Case.OnlineActivity[$j] + $Case.OnlineYield[$j] + $Case.OnlineActivity[$j] * $Case.OnlineYield[$j])
            $product[2] += $product[2] * $Case.Desktop[$j]
            $product[3] += $product[3] * ($Case.TaxUnits[$j] + $Case.TaxMix[$j] + $Case.TaxUnits[$j] * $Case.TaxMix[$j])
            $product[4] += $product[4] * ($Case.KarmaActions[$j] + $Case.KarmaYield[$j] + $Case.KarmaActions[$j] * $Case.KarmaYield[$j])
            $product[5] += $product[5] * $Case.ProTax[$j]
            $product[6] = 0
        }
        $sales = Total $product
        $dep = $sales * $depreciationPercent[$i]
        $amort = $acquiredAmortization[$i]
        $shopWorkingRatio = $Case.Nwc[$i]
        if ($year -eq 1) {
            $opProfit = $stubEbit
            $fixedInvestment = $stubCapex
            $bolt = $sales * [decimal]0.0035
            $directCost = $sales * [decimal]0.2075
            $selling = $sales * [decimal]0.232
            $development = $sales * [decimal]0.147
            $administration = $sales - $directCost - $selling - $development - $amort - $opProfit
        } elseif ($Freeze -and $year -gt $preFadePeriod) {
            $from = $schedule[$preFadePeriod - 1]
            $factor = $sales / $from.Revenue
            $dep = $from.Dep * $factor
            $amort = $from.Amort * $factor
            $opProfit = $from.EBIT * $factor
            $fixedInvestment = $from.Capex * $factor
            $shopWorkingRatio = $from.TradeRatio
            $bolt = $sales * [decimal]0.004
            $directCost = $from.Direct * $factor
            $selling = $from.Selling * $factor
            $development = $from.Development * $factor
            $administration = $from.Administration * $factor
        } else {
            $expenseShare = Total @($Case.DirectCost[$j],$Case.Sales[$j],$Case.Development[$j],$Case.Admin[$j])
            $opProfit = $sales * (1 - $expenseShare) - $amort
            $fixedInvestment = $sales * $Case.Capex[$j]
            $bolt = $sales * [decimal]0.004
            $directCost = $sales * $Case.DirectCost[$j]
            $selling = $sales * $Case.Sales[$j]
            $development = $sales * $Case.Development[$j]
            $administration = $sales * $Case.Admin[$j]
        }
        $costOfRevenue = $directCost + $amort * [decimal]174 / 659
        Reconcile $opProfit ($sales - $directCost - $selling - $development - $administration - $amort) "Cost bridge $($Case.Name) P$year"
        $survivingPrincipal = [decimal]0
        $survivingInterest = [decimal]0
        for ($n = 0; $n -lt $oldDebt.Count; $n++) {
            if ($releasePeriod[$n] -gt $year) {
                $survivingPrincipal += $oldDebt[$n]
                $survivingInterest += $oldDebt[$n] * $oldCoupon[$n]
            }
        }
        $interestCost = $survivingInterest + ($grossCorpDebt - $survivingPrincipal) * $Case.Refi
        $incomeTaxes = [math]::Max([decimal]0, [decimal]($opProfit - $interestCost)) * $flatTax
        if ($year -eq 1) { $incomeTaxes -= $fedLossUse }
        $income = $opProfit - $interestCost - $incomeTaxes
        $nopat = $opProfit * (1 - $flatTax)

        $currentCapital = $sales * ($cashFloor / $trailing.Revenue + $shopWorkingRatio)
        $endingLoans = ($product[0] + $product[1] + $product[2]) * $Case.LoanRatio[$i]
        $workingUse = $currentCapital - $cashAndTrade + $addBackTaxTiming
        $loanUse = $endingLoans - $loans
        $dAndA = $dep + $amort
        $investmentBeforeFade = $fixedInvestment - $dAndA + $workingUse + $loanUse + $bolt
        $extra = $catchupFraction[$i] * [math]::Max([decimal]0,[decimal]($terminalReinvestShare * $nopat - $investmentBeforeFade))
        $otherUse = $loanUse + $bolt + $extra
        $investment = $fixedInvestment + $workingUse + $otherUse - $dAndA
        $debtChange = $tgt * $investment
        # Independent cash expression: gross reported cost addbacks and capital uses.
        $cashToOwners = $income + $dAndA - $fixedInvestment - $workingUse - $otherUse + $debtChange

        $pp += $fixedInvestment - $dep
        $ip += [decimal]0.55 * $bolt + [decimal]0.25 * $extra - $amort
        $gw += [decimal]0.45 * $bolt + [decimal]0.75 * $extra
        if ($year -eq 1) {
            $ip -= $disposedIntangibles
            $gw -= $disposedGoodwill
        }
        $otherOps += $addBackTaxTiming
        $cashAndTrade = $currentCapital
        $loans = $endingLoans
        $grossCorpDebt += $debtChange
        $bookCommon += $income - $release - $cashToOwners
        # Build gross assets and liabilities, not just a book equity plug.
        $minCash = $cashFloor * $sales / $trailing.Revenue
        $currentAssets = $tradeAssets * $sales / $trailing.Revenue
        $currentLiab = $currentAssets - $sales * $shopWorkingRatio
        $totalAssets = $minCash + $currentAssets + $loans + $pp + $ip + $gw + $otherAssets
        $totalOpLiab = $currentLiab + $otherAssets - $otherOps
        $ic = $totalAssets - $totalOpLiab
        Reconcile $ic ($grossCorpDebt + $bookCommon) "Operating balance, $($Case.Name), period $year"
        Reconcile ($ic - $bookCapital) ($investment - $release) "Reinvestment roll, $($Case.Name), period $year"
        $bookCapital = $ic
        $disc *= 1 + $Discount
        $pvOps += $cashToOwners / $disc
        $schedule += [pscustomobject]@{
            P = $year; Revenue = $sales; EBIT = $opProfit; Interest = $interestCost; NI = $income
            Products = $product.Clone(); Taxes = $incomeTaxes; MinCash = $minCash; CurrentAssets = $currentAssets
            CurrentLiabs = $currentLiab; PP = $pp; GW = $gw; IP = $ip; Loans = $loans
            Direct = $directCost; COGS = $costOfRevenue; Selling = $selling; Development = $development; Administration = $administration
            DAndA = $dAndA; Dep = $dep; Amort = $amort; Capex = $fixedInvestment; Working = $workingUse; TradeRatio = $shopWorkingRatio
            Other = $otherUse; Invest = $investment; Borrow = $debtChange; Owner = $cashToOwners
            Invested = $ic; Debt = $grossCorpDebt; Equity = $bookCommon; Assets = $totalAssets; Liabilities = $totalOpLiab
        }
    }
    $last = $schedule[9]
    $interestP11 = $oldDebt[6] * $oldCoupon[6] + ($grossCorpDebt - $oldDebt[6]) * $Case.Refi
    $ebitP11 = $last.EBIT * (1 + $growth)
    $nopatP11 = $ebitP11 * (1 - $flatTax)
    $netP11 = ($ebitP11 - $interestP11) * (1 - $flatTax)
    $investP11 = $growth * $nopatP11 / $stableR
    $financingP11 = $tgt * $investP11
    $terminalFlow = $netP11 + $financingP11 - $investP11
    $terminal = $terminalFlow / ($Discount - $growth)
    $salePv = ($dealCash + $dealShares * (1 - $dealDiscount) - $dealFees - $SaleTax) / (1 + $Discount)
    $rawValue = ($pvOps + $terminal / $disc + $salePv + $freeAssets) / $shareCount
    [pscustomobject]@{
        Schedule = $schedule; PV = $pvOps; TVPV = $terminal / $disc; SalePV = $salePv; R = $stableR
        P11Nopat = $nopatP11; P11Ni = $netP11; P11Invest = $investP11; P11Borrow = $financingP11
        P11Owner = $terminalFlow; RawValue = $rawValue; Value = [math]::Max([decimal]0,[decimal]$rawValue)
        AugNovRevenue = Total $laterStub; AugNovEbit = (Total $laterStub) * $Case.StubEbit; StubEbit = $stubEbit
    }
}

function Get-PrintedDecimal([string]$Original) {
    return [decimal]($Original.Trim().Replace([char]0x2212, '-').Replace(',','').Replace('$','').Replace('%',''))
}

function Compare-PublishedSchedules([string]$Id,$Schedule) {
    $sectionPattern = '(?ms)^### ' + $Id + '\. [^\n]+\n(.*?)(?=^### [A-E]\.)'
    $part = [regex]::Match($published,$sectionPattern).Groups[1].Value
    $lineItems = [regex]::Matches($part,'(?m)^\| (10|[1-9]) \|[^\r\n]+')
    if ($lineItems.Count -ne 20) { throw "Expected 20 displayed forecast rows for $Id." }
    $tested = 0
    foreach ($lineItem in $lineItems) {
        $cells = $lineItem.Value.Trim().Trim('|').Split('|')
        $n = [int]$cells[0].Trim()
        $row = $Schedule[$n - 1]
        if ($cells.Count -eq 11) {
            for ($i = 0; $i -lt 6; $i++) {
                $group = 1 + [int][math]::Floor($i / 3)
                $item = $i % 3
                Reconcile ([decimal][math]::Round($row.Products[$i])) (Get-PrintedDecimal ($cells[$group].Split('/')[$item])) "$Id P$n product $i"
            }
            $expect = @($row.Products[6],$row.Revenue,(100 * $row.EBIT / $row.Revenue))
            for ($i = 0; $i -lt $expect.Count; $i++) {
                $digits = 0
                if ($i -eq 2) { $digits = 2 }
                Reconcile ([decimal][math]::Round([decimal]$expect[$i],$digits)) (Get-PrintedDecimal $cells[$i + 3]) "$Id P$n operating subtotal $i"
            }
            $amounts = @($row.COGS,$row.Selling,$row.Development,$row.Administration)
            $shown = $cells[6].Split('/')
            for ($i = 0; $i -lt $amounts.Count; $i++) {
                Reconcile ([decimal][math]::Round([decimal]$amounts[$i])) (Get-PrintedDecimal $shown[$i]) "$Id P$n cost figure $i"
            }
            $figures = @($row.EBIT,$row.Interest,$row.Taxes,$row.NI,$row.DAndA,$row.Capex,$row.Working,$row.Other,$row.Borrow,$row.Owner)
            $display = @($cells[7].Split('/')) + @($cells[8].Split('/')) + @($cells[9],$cells[10])
            for ($i = 0; $i -lt $figures.Count; $i++) {
                Reconcile ([decimal][math]::Round([decimal]$figures[$i])) (Get-PrintedDecimal $display[$i]) "$Id P$n earnings and cash figure $i"
            }
            $tested += 23
        } elseif ($cells.Count -eq 5) {
            $figures = @($row.MinCash,$row.CurrentAssets,$row.CurrentLiabs,$row.PP,$row.GW,$row.IP,$row.Loans,
                         $row.Assets,$row.Liabilities,$row.Invested,$row.Debt,$row.Equity)
            $display = @($cells[1].Split('/')) + @($cells[2].Split('/')) + @($cells[3].Split('/')) + @($cells[4].Split('/'))
            for ($i = 0; $i -lt $figures.Count; $i++) {
                Reconcile ([decimal][math]::Round([decimal]$figures[$i])) (Get-PrintedDecimal $display[$i]) "$Id P$n balance figure $i"
            }
            $tested += 12
        } else {
            throw "Unexpected published row width for $Id P$n."
        }
    }
    'Matched {0} published product, cash and balance entries for {1}.' -f $tested,$Id
}
'REBUILT BASELINE'
foreach ($key in $trailing.Keys) { '{0} = {1}' -f $key,$trailing[$key] }
'Trailing segment revenue {0}; segment operating income {1}; corporate residual {2}; FY26 incremental EBIT margin ex restructuring {3:P3}.' -f
    ($trailingSegmentRevenue -join ' / '),($trailingSegmentIncome -join ' / '),
    ($trailing.OperatingIncome - (Total $trailingSegmentIncome)),$incrementalHistoricalEbit
'Opening capital {0}; L {1:P8}; current excess {2:F4}; r {3:P2}; shares {4}' -f $openingInvested,$targetDebtFraction,$freeAssets,$valuationRate,$shareCount
'Section 197 original goodwill only: remaining illustrative balance {0:F2}; portion needed to exceed net taxable proceeds {1:P2}.' -f
    ($initialMailGoodwill * (1 - $elapsedTaxMonths / $sec197Months)),
    (($dealCash + $dealShares - $dealFees) / ($initialMailGoodwill * (1 - $elapsedTaxMonths / $sec197Months)))
'November revenue {0:F3}; Dec-July revenue {1:F3}; EBIT {2:F3}.' -f (Total $novRevenue),(Total $stubOldRevenue),$stubOldEbit
$probTotal = $bankruptcyChance
$weighted = [decimal]0
$weightedAfterTax = [decimal]0
$weightedRevised = [decimal]0
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $original = Get-Scenario $case $valuationRate $modeledSaleTax $true $false
    Compare-PublishedSchedules $id $original.Schedule
    $afterTax = Get-Scenario $case $valuationRate $revisedDealIncomeTax $true $false
    $correctedDrivers = Get-CaseConsistentDrivers $id $case
    $revised = Get-Scenario $correctedDrivers $valuationRate $revisedDealIncomeTax $true $false
    $minus = Get-Scenario $correctedDrivers ($valuationRate - [decimal]0.01) $revisedDealIncomeTax $true $false
    $plus = Get-Scenario $correctedDrivers ($valuationRate + [decimal]0.01) $revisedDealIncomeTax $true $false
    $noNew = Get-Scenario $correctedDrivers $valuationRate $revisedDealIncomeTax $false $false
    $freeze = Get-Scenario $correctedDrivers $valuationRate $revisedDealIncomeTax $true $true
    $oldMinus = Get-Scenario $case ($valuationRate - [decimal]0.01) $modeledSaleTax $true $false
    $oldPlus = Get-Scenario $case ($valuationRate + [decimal]0.01) $modeledSaleTax $true $false
    $oldNoNew = Get-Scenario $case $valuationRate $modeledSaleTax $false $false
    $oldFreeze = Get-Scenario $case $valuationRate $modeledSaleTax $true $true
    $probTotal += $case.Probability
    $weighted += $original.Value * $case.Probability
    $weightedAfterTax += $afterTax.Value * $case.Probability
    $weightedRevised += $revised.Value * $case.Probability
    'CASE {0} Before {1:F6}; R1 only {2:F6}; corrected drivers {3:F6}' -f $id,$original.Value,$afterTax.Value,$revised.Value
    'Original sensitivity minus {0:F2}, plus {1:F2}, no new {2:F2}, pre-fade {3:F2}' -f $oldMinus.Value,$oldPlus.Value,$oldNoNew.Value,$oldFreeze.Value
    'Revised sensitivity minus {0:F2}, plus {1:F2}, no new {2:F2}, pre-fade {3:F2}' -f $minus.Value,$plus.Value,$noNew.Value,$freeze.Value
    'Original PV operations {0:F3}; PV terminal {1:F3}; PV deal {2:F3}; P11 NOPAT {3:F3}, reinvest {4:F3}, owner CF {5:F3}' -f
        $original.PV,$original.TVPV,$original.SalePV,$original.P11Nopat,$original.P11Invest,$original.P11Owner
    'Revised PV deal {0:F3}; original Aug-Nov next FY revenue {1:F3}, EBIT {2:F3}; P1 EBIT {3:F3}; P1 Owner CF {4:F3}' -f
        $revised.SalePV,$original.AugNovRevenue,$original.AugNovEbit,$original.StubEbit,$original.Schedule[0].Owner
    'Revised P1 revenue {0:F3}, EBIT {1:F3}, owner {2:F3}; P10 revenue {3:F3}, EBIT {4:F3}, owner {5:F3}' -f
        $revised.Schedule[0].Revenue,$revised.StubEbit,$revised.Schedule[0].Owner,$revised.Schedule[9].Revenue,
        $revised.Schedule[9].EBIT,$revised.Schedule[9].Owner
    'Revised period 11 NOPAT {0:F3}, net investment {1:F3}, owner CF {2:F3}; PV forecast {3:F3}; PV terminal {4:F3}' -f
        $revised.P11Nopat,$revised.P11Invest,$revised.P11Owner,$revised.PV,$revised.TVPV
    'Revised owner cash-flow vector: ' + (($revised.Schedule | ForEach-Object { '{0:F1}' -f $_.Owner }) -join ' / ')
    'Revised P10 growth {0:P3}, EBIT margin {1:P3}, P10 debt {2:F2}, P11 net borrowing {3:F2}' -f
        ($revised.Schedule[9].Revenue / $revised.Schedule[8].Revenue - 1),
        ($revised.Schedule[9].EBIT / $revised.Schedule[9].Revenue),
        $revised.Schedule[9].Debt,$revised.P11Borrow
    'Revised P2-P10 incremental EBIT/change in revenue (%): ' + ((1..9 | ForEach-Object {
        $curr = $revised.Schedule[$_]; $prev = $revised.Schedule[$_ - 1]
        '{0:P1}' -f (($curr.EBIT - $prev.EBIT) / ($curr.Revenue - $prev.Revenue))
    }) -join ' / ')
    if ($Detail -eq 'All') {
        $revised.Schedule | Format-Table P,Revenue,EBIT,Interest,NI,DAndA,Capex,Working,Other,Invest,Borrow,Owner,Assets,Liabilities,Invested,Debt,Equity -AutoSize
    }
}
Reconcile $probTotal 1 'Scenario probability sum'
$recovery = $distressedEarnings * $distressedMultiple + $distressedLiquidCash - $distressedPriority - $openDebt
'E residual {0}; raw per share {1:F6}; floored per share {2:F2}' -f $recovery,($recovery / (Discount-Factor $valuationRate 2) / $shareCount),0
'Original weighted {0:F6}; R1 weighted {1:F6} (effect {2:F6}); corrected weighted {3:F6} (driver effect {4:F6})' -f
    $weighted,$weightedAfterTax,($weightedAfterTax - $weighted),$weightedRevised,($weightedRevised - $weightedAfterTax)
