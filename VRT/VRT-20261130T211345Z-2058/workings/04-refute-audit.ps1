param([switch]$Annual)
$ErrorActionPreference = 'Stop'

# Sourced baseline inputs from Vertiv FY2025 10-K and September 2026 10-Q.
$annual25 = @(10229.9d,1829.7d,1332.8d,97.1d,211.5d,220.0d,6.4d,339.3d,-67.4d,717.5d,45.9d,1184.8d,0d,2113.8d)
$nine25 = @(7349.9d,1249.8d,887.2d,70.9d,149.4d,126.7d,4.7d,-166.7d,-73.8d,49.4d,38.7d,195.7d,0d,1108.9d)
$nine26 = @(10236.6d,2061.8d,1652.4d,106.7d,224.7d,425.0d,5.3d,540.5d,80.1d,2312.9d,50.5d,278.1d,29.0d,2660.6d)
$baselineNames = @('Sales','EBIT','NI','Depreciation','Amortization','PP&E capex','Software','WC cash','WC cash tax','Deferred revenue','SBC','Acquisitions','Affiliate investments','CFO')
$usTenYear = 0.0493d
$impliedPremium = 0.0441d
$correctionA = $usTenYear + $impliedPremium
$uigTrancheCap = 575d
$uigEligibilityFraction = 0.50d
$uigEarliestModeledCashPeriod = 2
$q3SalesReported = 4312.8d
$q3EbitReported = 983.8d
$q3ComparableEbit = 516.7d
$q3ComparableSales = 2675.8d
$q2DelayedRevenue = @(100d,150d)
$trailingServiceSales = 1839.3d + 1817.0d - 1319.8d
$trailingServiceCost = 1067.5d + 1050.9d - 775.3d
$trailingProductCost = 5447.2d + 5307.7d - 3980.8d

# Only the preceding script's declared drivers are imported. Its calculation functions and schedules are never invoked.
$modelPath = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$syntax = [System.Management.Automation.Language.Parser]::ParseFile($modelPath,[ref]$null,[ref]$null)
foreach ($statement in $syntax.EndBlock.Statements) {
    if ($statement -is [System.Management.Automation.Language.FunctionDefinitionAst]) { break }
    if ($statement -isnot [System.Management.Automation.Language.AssignmentStatementAst]) { throw 'Unexpected model input block.' }
    . ([scriptblock]::Create($statement.Extent.Text))
}

function Add-Decimal($Numbers) {
    [decimal]$total = 0d
    foreach ($number in $Numbers) { $total += [decimal]$number }
    $total
}

function Coupon-Charge([decimal]$StartDebt,[decimal]$NewRate,[int]$YearIndex) {
    $issuedPrincipal = Add-Decimal $principal
    $retained = [Math]::Min($StartDebt,$issuedPrincipal)
    $startingFactor = $retained / $issuedPrincipal
    $activeRates = @($coupon)
    $securedRefiFraction = 0d
    $firstUnsecuredRefiFraction = 0d
    if ($YearIndex -eq 2) { $securedRefiFraction = 15d / 366d }
    if ($YearIndex -ge 3) { $securedRefiFraction = 1d }
    if ($YearIndex -eq 10) { $firstUnsecuredRefiFraction = 260d / 365d }
    if ($YearIndex -ge 11) { $firstUnsecuredRefiFraction = 1d }
    $activeRates[0] = (1d - $securedRefiFraction) * $coupon[0] + $securedRefiFraction * $NewRate
    $activeRates[1] = (1d - $firstUnsecuredRefiFraction) * $coupon[1] + $firstUnsecuredRefiFraction * $NewRate
    if ($YearIndex -ge 5) { $activeRates[5] = $NewRate }
    $oldCouponCash = 0d
    for ($j = 0; $j -lt $activeRates.Count; $j++) { $oldCouponCash += $principal[$j] * $activeRates[$j] }
    $startingFactor * $oldCouponCash + ($StartDebt - $retained) * $NewRate
}

if (121d / (1.1d * 1.1d) -ne 100d) { throw 'Known-value decimal check failed.' }
$requiredRate = $usTenYear + $impliedPremium
if ($requiredRate -ne ($treasury + $erp)) { throw 'Model rates differed from the primary-source rates.' }
if ((Add-Decimal ($scenarios.Probability + $probabilityD)) -ne 1d) { throw 'Probability sum differs from one.' }
$ttm = for ($i=0; $i -lt $annual25.Length; $i++) { $nine26[$i] + $annual25[$i] - $nine25[$i] }
for ($i=0; $i -lt $ttm.Length; $i++) { '{0}|{1:F3}' -f $baselineNames[$i],$ttm[$i] }
'TTM D&A {0:F1} | WC investment ex taxes {1:F1} | WC investment ex tax/deposits {2:F1} | cash after capex/software {3:F1}' -f ($ttm[3]+$ttm[4]),($ttm[8]-$ttm[7]),($ttm[8]-$ttm[7]+$ttm[9]),($ttm[13]-$ttm[5]-$ttm[6])

$annualSalesReference = (Add-Decimal $nineMonthSales) + $q4Sales
$reserve = $reserveRatio * $annualSalesReference
$notePrincipal = Add-Decimal $principal
$reportedEarnouts = Add-Decimal $preExistingEarnout
$reportedLiquid = $septemberCash + $shortInvestments
$equityBookCapital = $bookEquity + $bookDebt + $reportedEarnouts - $reportedLiquid - $privateInvestments - $restrictedCash + $reserve
$grossTrade = (Add-Decimal $septTradeAssets) - $restrictedCash + $reserve
$otherTradeClaims = (Add-Decimal $septTradeLiabilities) - $preExistingEarnout[0] - $septOtherLiabilities[0]
$nonCurrentOperatingAssets = (Add-Decimal $septOtherAssets) - $privateInvestments
$nonCurrentOperatingClaims = (Add-Decimal $septOtherLiabilities) - $preExistingEarnout[1]
$residualOperatingAssets = $nonCurrentOperatingAssets - $nonCurrentOperatingClaims
$assetBookCapital = $grossTrade - $otherTradeClaims - $septDeposits + $septPpe + $septGoodwill + $septIntangibles + $residualOperatingAssets
if ($assetBookCapital -ne $equityBookCapital) { throw 'The source balance sheet failed the independent funding bridge.' }
$loanFraction = $bookDebt / $equityBookCapital

$preValuationMonths = 2d/3d
$postValuationMonth = 1d/3d
$fourthQuarterFcf = $fyAdjustedFcf - $nine26[13] + $nine26[5] + $nine26[6]
$excessAtStart = $reportedLiquid - $uigCash - $dividendPayable - $reserve - $trappedCash + $privateInvestments + $fourthQuarterFcf * $preValuationMonths
$quarterCapexTotal = $fyCapexWithSoftware - $nine26[5] - $nine26[6]
$quarterCapexPpe = $quarterCapexTotal-$q4Software
$quarterOperatingIncome = $q4AdjustedEbit - $q4IntangibleAmort
$quarterCashTaxIncome = ($quarterOperatingIncome - (Coupon-Charge $notePrincipal 0d 1)/4d + 15d) * (1d - $taxRate)
$quarterWorkingCapitalUse = $quarterCashTaxIncome + $q4IntangibleAmort + $q4Depreciation - $quarterCapexTotal - $fourthQuarterFcf
$beginWorkingCapital = $grossTrade - $otherTradeClaims - $septDeposits + $preValuationMonths*$quarterWorkingCapitalUse
$beginPpe = $septPpe + $preValuationMonths*($quarterCapexPpe - $q4Depreciation)
$beginIntangibles = $septIntangibles + $uigIntangibles + $preValuationMonths*($q4Software - $q4IntangibleAmort)

function Rebuild-Case($Design,[decimal]$Discount,[decimal]$L,[bool]$Hold,$ReturnOverride,[int]$FirstUigCashPeriod=1) {
    $regions = @($Design.Americas,$Design.Asia,$Design.Emea)
    $regionalWeights = @((1d - $euUigMix),0d,$euUigMix)
    $latest = @($nineMonthSales)
    for ($j=0; $j -lt 3; $j++) { $latest[$j] += $q4Sales*$q4Mix[$j] }
    $debtAtEnd = $notePrincipal
    $lastNetWc = $beginWorkingCapital
    $netPpe = $beginPpe
    $netIntangibles = $beginIntangibles
    $unpaidTakeover = $reportedEarnouts + $Design.UigEarn1 + $Design.UigEarn2
    $goodwill = $septGoodwill + $uigCash + $Design.UigEarn1 + $Design.UigEarn2 - $uigIntangibles
    $priorOperatingAssets = $lastNetWc + $netPpe + $netIntangibles + $goodwill + $residualOperatingAssets
    $equityAtEnd = $priorOperatingAssets - $debtAtEnd - $unpaidTakeover
    $pvOperating = 0d
    $pvDivisor = 1d
    $forecast = @()
    $maxBalanceGap = 0d
    for ($year=1; $year -le 10; $year++) {
        $p = $year-1
        for ($j=0; $j -lt 3; $j++) {
            $regionMultiplier = 1d + $regions[$j][$p]/100d
            if ($year -eq 1) {
                $uigWeight = $regionalWeights[$j]
                $calendar27 = ($latest[$j] - $uigQ4Sales*$uigWeight)*$regionMultiplier + $Design.Uig27*$uigWeight
                $latest[$j] = $nextJanNovFraction*$calendar27 + $postValuationMonth*$q4Sales*$q4Mix[$j]
            } else { $latest[$j] *= $regionMultiplier }
        }
        $sales = Add-Decimal $latest
        $januaryToNovember = $sales
        if ($year -eq 1) { $januaryToNovember -= $postValuationMonth*$q4Sales }
        $marginExAmort = ($Design.Gross[$p] - $Design.Sga[$p] - $Design.Engineering[$p] - $Design.Other[$p])/100d
        $soft = $januaryToNovember*$laterSoftwareRate
        $amort = [Math]::Min($amortSchedule[$p],$netIntangibles + $sales*$laterSoftwareRate)
        $physicalDep = $januaryToNovember*$Design.Dep[$p]/100d
        $physicalCapex = $januaryToNovember*$Design.Capex[$p]/100d
        $ebitBeforeAmort = $januaryToNovember*$marginExAmort
        if ($year -eq 1) {
            $soft += $postValuationMonth*$q4Software
            $amort = $amort*$nextJanNovFraction + $postValuationMonth*$q4IntangibleAmort
            $physicalDep += $postValuationMonth*$q4Depreciation
            $physicalCapex += $postValuationMonth*$quarterCapexPpe
            $ebitBeforeAmort += $postValuationMonth*$q4AdjustedEbit
        }
        $ebit = $ebitBeforeAmort - $amort
        $wcRatio = ($Design.Trade[$p] - $Design.Deposits[$p])/100d
        if ($Hold -and $year -gt $Design.PreFade) {
            $anchor = $forecast[$Design.PreFade-1]
            $ebit = $sales*$anchor.EBIT/$anchor.Sales
            $physicalCapex = $sales*$anchor.Capex/$anchor.Sales
            $physicalDep = $sales*$anchor.DA/$anchor.Sales - $amort
            $wcRatio = $anchor.NetWc/$anchor.Sales
        }
        $signedPayments = 0d
        if ($year -le 2) { $signedPayments += $preExistingEarnout[$year-1] }
        if ($year -eq $FirstUigCashPeriod) { $signedPayments += $Design.UigEarn1 }
        if ($year -eq ($FirstUigCashPeriod+1)) { $signedPayments += $Design.UigEarn2 }
        $netWorkingCapital = $sales*$wcRatio
        $netWcUse = $netWorkingCapital - $lastNetWc
        $cashFromOperatingCapital = $physicalDep+$amort - $physicalCapex - $soft - $netWcUse
        $openingInterest = Coupon-Charge $debtAtEnd $Design.FundingRate $year
        $commonIncome = ($ebit-$openingInterest)*(1d-$taxRate) + $taxCredits[$p]
        $newDebt = [Math]::Max(-$debtAtEnd, ($signedPayments - $cashFromOperatingCapital)*$L)
        $netPpe += $physicalCapex - $physicalDep
        $netIntangibles += $soft - $amort
        $operatingAssets = $netWorkingCapital + $netPpe + $netIntangibles + $goodwill + $residualOperatingAssets
        $ownerCash = $commonIncome + $cashFromOperatingCapital - $signedPayments + $newDebt
        $debtAtEnd += $newDebt
        $unpaidTakeover -= $signedPayments
        $equityAtEnd += $commonIncome - $ownerCash
        $maxBalanceGap = [Math]::Max($maxBalanceGap,[Math]::Abs($operatingAssets - $debtAtEnd - $unpaidTakeover - $equityAtEnd))
        $pvDivisor *= 1d + $Discount
        $pvOperating += $ownerCash/$pvDivisor
        $lastNetWc = $netWorkingCapital
        $forecast += [pscustomobject]@{ Year=$year; Sales=$sales; EBIT=$ebit; NI=$commonIncome; Capex=$physicalCapex; DA=$physicalDep+$amort; NetWc=$netWorkingCapital; OwnerCash=$ownerCash; Borrow=$newDebt; NOA=$operatingAssets; Debt=$debtAtEnd; Earnout=$unpaidTakeover; Equity=$equityAtEnd }
    }
    if ($maxBalanceGap -gt 0.000000001d) { throw "Unbalanced audit balance sheet: $($Design.ID)." }
    $terminalR = $Discount
    if ($null -ne $Design.R) { $terminalR = $Design.R }
    if ($null -ne $ReturnOverride) { $terminalR = [decimal]$ReturnOverride }
    $capitalNeed = ($Design.G/$terminalR) * $forecast[-1].EBIT * (1d+$Design.G) * (1d-$taxRate)
    $forwardInterest = Coupon-Charge $debtAtEnd $Design.FundingRate 11
    $forwardIncome = ($forecast[-1].EBIT*(1d+$Design.G) - $forwardInterest)*(1d-$taxRate)
    $terminalDebtDraw = $capitalNeed*$L
    $cashIn11 = $forwardIncome - (1d-$L)*$capitalNeed
    $presentTerminal = $cashIn11 / (($Discount-$Design.G)*$pvDivisor)
    $unfloored = ($pvOperating+$presentTerminal+$excessAtStart)/$shares
    [pscustomobject]@{ Value=[Math]::Max(0d,$unfloored); Raw=$unfloored; ExplicitPV=$pvOperating; TerminalPV=$presentTerminal; TerminalNOPAT=$forecast[-1].EBIT*(1d+$Design.G)*(1d-$taxRate); NewInvestment=$capitalNeed; TerminalBorrow=$terminalDebtDraw; TerminalOwnerCash=$cashIn11; GrowthDebtDraw=$debtAtEnd*$Design.G; NeedResidual=$capitalNeed - (($forecast[-1].Capex - $forecast[-1].DA + $forecast[-1].Sales*$laterSoftwareRate)*(1d+$Design.G) + $forecast[-1].NetWc*$Design.G); InitialYear=$forecast[0]; Forecast=$forecast; BalanceGap=$maxBalanceGap }
}

$cashOnSale = $distress.Cash + $septTradeAssets[0]*$distress.AR + $septTradeAssets[1]*$distress.Inventory + $beginPpe*$distress.Ppe
$cashOnSale += ($beginIntangibles+$septGoodwill+$uigCash-$uigIntangibles)*$distress.IpAndGoodwill
$cashOnSale += ($septTradeAssets[2]-$restrictedCash+$nonCurrentOperatingAssets)*$distress.OtherOpAssets
$leaseObligations = $septOtherLiabilities[0]+$septOtherLiabilities[1]
$claimShortfall = $notePrincipal + $otherTradeClaims + $septDeposits*$distress.Deposits + $leaseObligations + ($nonCurrentOperatingClaims-$leaseObligations)*$distress.LongOpClaims + $distress.PriorAndUigClaim + $distress.Admin - $cashOnSale
$distressDivisor = 1d
for ($year=1; $year -le $distress.Years; $year++) { $distressDivisor *= 1d+$requiredRate }
$distressUnfloored = -$claimShortfall/$distressDivisor/$shares
$distressValue = [Math]::Max(0d,$distressUnfloored)

'RECON | r {0:P2} | equity IC {1:F3} | asset IC {2:F3} | L {3:F9} | excess {4:F3} | opening WC {5:F3} | Q4 sales {6:F1} | Q4 normalized EBIT {7:F1} | Q4 CFO after capex and software {8:F1}' -f $requiredRate,$equityBookCapital,$assetBookCapital,$loanFraction,$excessAtStart,$beginWorkingCapital,$q4Sales,$quarterOperatingIncome,$fourthQuarterFcf
'Q3 RUN RATES | as reported {0:F1} | low-adjusted {1:F1} | high-adjusted {2:F1} | Q3 YoY incremental EBIT margin {3:P2} | 9M incremental EBIT margin {4:P2}' -f (4d*$q3SalesReported),(4d*($q3SalesReported-$q2DelayedRevenue[1])),(4d*($q3SalesReported-$q2DelayedRevenue[0])),(($q3EbitReported-$q3ComparableEbit)/($q3SalesReported-$q3ComparableSales)),(($nine26[1]-$nine25[1])/($nine26[0]-$nine25[0]))
'SERVICE | sales {0:F1} | sales share {1:P2} | gross profit {2:F1} | total gross profit {3:F1} | gross profit share {4:P2} | gross margin {5:P2}' -f $trailingServiceSales,($trailingServiceSales/$ttm[0]),($trailingServiceSales-$trailingServiceCost),($ttm[0]-$trailingServiceCost-$trailingProductCost),(($trailingServiceSales-$trailingServiceCost)/($ttm[0]-$trailingServiceCost-$trailingProductCost)),(($trailingServiceSales-$trailingServiceCost)/$trailingServiceSales)
$traneCapitalYears = @($tranePriorCapital, $traneCapital)
$traneNetCapital = foreach ($observation in $traneCapitalYears) { $observation.Debt+$observation.Equity-$observation.Cash }
$traneHistoricalReturn = $traneCapital.EBIT*(1d-$taxRate)/((Add-Decimal $traneNetCapital)/2d)
$modelProtectedCapitalShare = ($scenarios[0].R-$requiredRate)/($traneHistoricalReturn-$requiredRate)
'BENCHMARK | Trane historical book ROIC {0:P2} | illustrative capital share for VRT 15% if protected share earns Trane historic rate {1:P2} | trailing VRT SBC as sales {2:P2}' -f $traneHistoricalReturn,$modelProtectedCapitalShare,($ttm[10]/$ttm[0])
'D | recoveries {0:F3} | claims {1:F3} | raw {2:F6} | floor {3:F6}' -f $cashOnSale,($cashOnSale+$claimShortfall),$distressUnfloored,$distressValue
$priorWeighted = $probabilityD*$distressValue
$updatedWeighted = $priorWeighted
$amountsWeighted = $priorWeighted
$timingWeighted = $priorWeighted
$minimumPositive = $uigTrancheCap * $uigEligibilityFraction
foreach ($design in $scenarios) {
    $old = Rebuild-Case $design $requiredRate $loanFraction $false $null
    $sizedDesign = $design | Select-Object *
    foreach ($property in @('UigEarn1','UigEarn2')) {
        $chosen = $sizedDesign.$property
        if ($chosen -lt $minimumPositive) {
            $sizedDesign.$property = if ($chosen -gt $minimumPositive/2d) { $minimumPositive } else { 0d }
        }
    }
    $resized = Rebuild-Case $sizedDesign $requiredRate $loanFraction $false $null
    $retimed = Rebuild-Case $sizedDesign $requiredRate $loanFraction $false $null $uigEarliestModeledCashPeriod
    $override = $null
    if ($design.ID -eq 'A') { $override = $correctionA }
    $corrected = Rebuild-Case $sizedDesign $requiredRate $loanFraction $false $override $uigEarliestModeledCashPeriod
    $priorWeighted += $old.Value*$design.Probability
    $amountsWeighted += $resized.Value*$design.Probability
    $timingWeighted += $retimed.Value*$design.Probability
    $updatedWeighted += $corrected.Value*$design.Probability
    'CASE {0} | original {1:F6} | corrected {2:F6} | weighted impact {3:F6} | P1 sales {4:F3} | P1 EBIT {5:F3} | P1 FCFE {6:F3} | max BS gap {7:F9}' -f $design.ID,$old.Value,$corrected.Value,(($corrected.Value-$old.Value)*$design.Probability),$old.InitialYear.Sales,$old.InitialYear.EBIT,$old.InitialYear.OwnerCash,$old.BalanceGap
    'OLD | explicit PV {0:F3} | TV PV {1:F3} | NOPAT 11 {2:F3} | reinvest 11 {3:F3} | borrowing {4:F3} v debt-growth draw {5:F3} | reinvest wedge {6:F3}' -f $old.ExplicitPV,$old.TerminalPV,$old.TerminalNOPAT,$old.NewInvestment,$old.TerminalBorrow,$old.GrowthDebtDraw,$old.NeedResidual
    'CHANGE LOG | {0} | original {1:F6} | eligibility {2:F6} | timing {3:F6} | gate {4:F6} | first payment {5:F1} | second payment {6:F1}' -f $design.ID,$old.Value,$resized.Value,$retimed.Value,$corrected.Value,$sizedDesign.UigEarn1,$sizedDesign.UigEarn2
    'NEW | explicit PV {0:F3} | TV PV {1:F3} | reinvest 11 {2:F3} | borrowing {3:F3} | FCFE 11 {4:F3} | reinvest wedge {5:F3} | P1 FCFE {6:F3} | P1 ending debt {7:F3} | P2 ending debt {8:F3}' -f $corrected.ExplicitPV,$corrected.TerminalPV,$corrected.NewInvestment,$corrected.TerminalBorrow,$corrected.TerminalOwnerCash,$corrected.NeedResidual,$corrected.InitialYear.OwnerCash,$corrected.InitialYear.Debt,$corrected.Forecast[1].Debt
    $rateDown = $requiredRate-0.01d
    $rateUp = $requiredRate+0.01d
    $rDown = $override
    $rUp = $override
    if ($null -ne $override) { $rDown=$rateDown; $rUp=$rateUp }
    $originalMinus = (Rebuild-Case $design $rateDown $loanFraction $false $null).Value
    $originalPlus = (Rebuild-Case $design $rateUp $loanFraction $false $null).Value
    $originalNoDebt = (Rebuild-Case $design $requiredRate 0d $false $null).Value
    $originalHold = (Rebuild-Case $design $requiredRate $loanFraction $true $null).Value
    'ORIGINAL SENS | {0:F6} | {1:F6} | {2:F6} | {3:F6}' -f $originalMinus,$originalPlus,$originalNoDebt,$originalHold
    'REVISED SENS | {0:F6} | {1:F6} | {2:F6} | {3:F6}' -f (Rebuild-Case $sizedDesign $rateDown $loanFraction $false $rDown $uigEarliestModeledCashPeriod).Value,(Rebuild-Case $sizedDesign $rateUp $loanFraction $false $rUp $uigEarliestModeledCashPeriod).Value,(Rebuild-Case $sizedDesign $requiredRate 0d $false $override $uigEarliestModeledCashPeriod).Value,(Rebuild-Case $sizedDesign $requiredRate $loanFraction $true $override $uigEarliestModeledCashPeriod).Value
    'INCREMENTALS | P2 {0:P2} | P3 {1:P2} | P4 {2:P2} | P4 dollar EBIT change {3:F1} | P4 dollar sales change {4:F1}' -f (($old.Forecast[1].EBIT-$old.Forecast[0].EBIT)/($old.Forecast[1].Sales-$old.Forecast[0].Sales)),(($old.Forecast[2].EBIT-$old.Forecast[1].EBIT)/($old.Forecast[2].Sales-$old.Forecast[1].Sales)),(($old.Forecast[3].EBIT-$old.Forecast[2].EBIT)/($old.Forecast[3].Sales-$old.Forecast[2].Sales)),($old.Forecast[3].EBIT-$old.Forecast[2].EBIT),($old.Forecast[3].Sales-$old.Forecast[2].Sales)
    if ($Annual) {
        'Year|Revenue|EBIT|NI|FCFE|Operating assets|Debt|Earnout|Equity'
        foreach ($row in $corrected.Forecast) {
            '{0}|{1:F2}|{2:F2}|{3:F2}|{4:F2}|{5:F2}|{6:F2}|{7:F2}|{8:F2}' -f $row.Year,$row.Sales,$row.EBIT,$row.NI,$row.OwnerCash,$row.NOA,$row.Debt,$row.Earnout,$row.Equity
        }
    }
}
'WEIGHTED | original {0:F6} | R1 eligibility {1:F6} | R2 timing {2:F6} | R3 moat {3:F6} | updated {4:F6} | total change {5:F6}' -f $priorWeighted,($amountsWeighted-$priorWeighted),($timingWeighted-$amountsWeighted),($updatedWeighted-$timingWeighted),$updatedWeighted,($updatedWeighted-$priorWeighted)
