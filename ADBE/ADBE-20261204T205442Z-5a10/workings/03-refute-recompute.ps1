param([switch]$Original, [switch]$Save)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Only the published driver sheet is imported. No model code or schedule is used.
$discountRate = [decimal]0.0508 + [decimal]0.0462
$balanceDebt = [decimal]6.363
$faceDebt = [decimal]6.400
$quarterRevenue = ([decimal]6.80 + [decimal]6.85) / 2
$quarterIncome = ([decimal]4.65 + [decimal]4.70) / 2 * [decimal]0.389
$yearRevenue = [decimal]19.776 + $quarterRevenue
$liquidAssets = [decimal]4.359 + [decimal]1.280
$hedgeLiability = [decimal]0.020 + [decimal]0.005 - [decimal]0.003 - [decimal]0.008
$openingLiquidAssets = $liquidAssets + [decimal]3.050 - [decimal]0.065 - [decimal]0.340 - [decimal]0.020 - [decimal]1.750 + [decimal]0.200 - [decimal]0.005 - [decimal]0.004 - [decimal]0.035
$surplus = $openingLiquidAssets - $operatingCash - $hedgeLiability
$debtFraction = $balanceDebt / ([decimal]11.764 + $balanceDebt - ($liquidAssets - $operatingCash - $hedgeLiability))
$legacyAmort = @(0.210, 0.153, 0.147, 0.142, 0.075, 0.065, 0.042, 0.032, 0.019, 0)
$otherOpeningAssets = [decimal]1.746 - ([decimal]0.815 - [decimal]0.295) - [decimal]0.008 + [decimal]1.928 + [decimal]0.286
$fixedOtherLiabilities = [decimal]0.630 + [decimal]0.576 - [decimal]0.005 + [decimal]0.399
$fixedGoodwill = [decimal]14.037 + [decimal]0.340 - [decimal]0.135
$beginDeferred = [decimal]7.204 + ([decimal]3.050 - $quarterIncome - [decimal]0.200 - [decimal]0.500) + [decimal]0.025
$beginWC = $operatingCash + [decimal]2.081 + ([decimal]1.438 - [decimal]0.295 - [decimal]0.003) - [decimal]0.529 - ([decimal]2.516 - [decimal]0.020) - $beginDeferred

if ([decimal]::Round(100 / ([decimal]1.1 * [decimal]1.1), 2) -ne [decimal]82.64) { throw 'Decimal control' }
if ($yearRevenue -ne [decimal]26.601 -or $surplus -ne [decimal]5.306) { throw 'Starting bridge' }

function Get-InterpolatedRatio($Assumptions, [int]$Year) {
    $result = [decimal]$Assumptions[0]
    for ($j = 1; $j -lt $phasePeriods.Count; $j++) {
        $elapsed = [math]::Max(0, [math]::Min($Year, $phasePeriods[$j]) - $phasePeriods[$j - 1])
        $result += ([decimal]$Assumptions[$j] - [decimal]$Assumptions[$j - 1]) * $elapsed / ($phasePeriods[$j] - $phasePeriods[$j - 1])
    }
    $result / 100
}

function Get-RevenueFactor($YearChanges, [int]$Index) {
    1 + [decimal]$YearChanges[$Index] / 100
}

function Get-AuditPath([string]$Id, $Drivers, [decimal]$Rate, [decimal]$DebtShare, [switch]$Freeze) {
    $creativeUnits = [decimal]1
    $creativeYield = [decimal]1
    $unadjustedYield = [decimal]1
    $documentIndex = [decimal]1
    $experienceIndex = [decimal]1
    $legacy = [decimal]$bridge.Legacy
    $pp = [decimal]1.870 + [decimal]0.065 - [decimal]0.060 + [decimal]0.005 - [decimal]0.005
    $brokerAsset = [decimal]0.815 + [decimal]0.085 - [decimal]0.070
    $oldIP = [decimal]0.956 - [decimal]0.067 - [decimal]0.004
    $purchasedIP = [decimal]0.135 + [decimal]0.020 + [decimal]0.004 - [decimal]0.005
    $other = $otherOpeningAssets
    $wc = $beginWC
    $debt = $faceDebt
    $equity = $wc + $pp + $brokerAsset + $oldIP + $purchasedIP + $other + $fixedGoodwill - $fixedOtherLiabilities - $debt
    $accumulator = [decimal]1
    $currentValue = [decimal]0
    $priorSales = $yearRevenue
    $annual = [System.Collections.Generic.List[object]]::new()

    for ($year = 1; $year -le 10; $year++) {
        $index = $year - 1
        $creativeUnits *= Get-RevenueFactor $Drivers.CreativeSeats $index
        $yieldIncrease = Get-RevenueFactor $Drivers.CreativeYield $index
        $unadjustedYield *= $yieldIncrease
        $priceStep = [decimal]$competitivePricingShift[$Id] / 100
        $realizedStep = $priceStep
        if ($year -eq 1 -or $year -eq 10) { $realizedStep = [decimal]0 }
        if ($year -eq 9) { $realizedStep /= 2 }
        $creativeYield *= $yieldIncrease + $realizedStep
        $documentIndex *= (Get-RevenueFactor $Drivers.DocumentSeats $index) * (Get-RevenueFactor $Drivers.DocumentYield $index)
        $experienceIndex *= (Get-RevenueFactor $Drivers.CXLogos $index) * (Get-RevenueFactor $Drivers.CXUsage $index) * (Get-RevenueFactor $Drivers.CXYield $index)
        $legacy *= 1 - $legacyDecline
        $creativeSales = [decimal]$bridge.Creative * $creativeUnits * $creativeYield
        $documentSales = [decimal]$bridge.Documents * $documentIndex
        $experienceSales = [decimal]$bridge.Experience * $experienceIndex
        $legacySales = $legacy
        if ($year -eq 1) {
            $nextCreativeYield = Get-RevenueFactor $Drivers.CreativeYield 1
            if (-not $Original) { $nextCreativeYield += $priceStep }
            $creativeSales *= 1 + (Get-RevenueFactor $Drivers.CreativeSeats 1) * $nextCreativeYield / 364
            $documentSales *= 1 + (Get-RevenueFactor $Drivers.DocumentSeats 1) * (Get-RevenueFactor $Drivers.DocumentYield 1) / 364
            $experienceSales *= 1 + (Get-RevenueFactor $Drivers.CXLogos 1) * (Get-RevenueFactor $Drivers.CXUsage 1) * (Get-RevenueFactor $Drivers.CXYield 1) / 364
            $legacySales *= 1 + (1 - $legacyDecline) / 364
        }
        $salesTotal = $creativeSales + $documentSales + $experienceSales + $legacySales

        $fixedAssetSpend = $salesTotal * (Get-InterpolatedRatio $Drivers.Capex $year)
        $fixedAssetDep = $salesTotal * $ppDepRatio
        $brokerExpense = $brokerAsset * $commissionAmortization
        $acquiredAmort = $purchasedIP * $boltOnAmortization
        $legacyExpense = [decimal]$legacyAmort[$index]
        $deferredRatio = Get-InterpolatedRatio $Drivers.Deferral $year
        if ($Freeze -and $year -gt 5) {
            $fifth = $annual[4]
            $fixedAssetSpend = $salesTotal * ($fifth.Capex / $fifth.Revenue)
            $fixedAssetDep = $salesTotal * ($fifth.Depreciation / $fifth.Revenue)
            $residualAmort = $salesTotal * ($fifth.DA / $fifth.Revenue) - $fixedAssetDep - $legacyExpense
            $brokerExpense = $residualAmort * $brokerExpense / ($brokerExpense + $acquiredAmort)
            $acquiredAmort = $residualAmort - $brokerExpense
            $deferredRatio = $fifth.Deferred / $fifth.Revenue
        }
        $allIPAmort = $acquiredAmort + $legacyExpense
        $delivery = $creativeSales * $unadjustedYield / $creativeYield * (Get-InterpolatedRatio $Drivers.CreativeDelivery $year) + $documentSales * (Get-InterpolatedRatio $Drivers.DocDelivery $year) + $experienceSales * (Get-InterpolatedRatio $Drivers.CXDelivery $year) + $legacySales * $legacyCost + [decimal]0.45 * $allIPAmort
        $development = $salesTotal * (Get-InterpolatedRatio $Drivers.RD $year)
        $marketing = $salesTotal * (Get-InterpolatedRatio $Drivers.Sales $year) + $brokerExpense
        $administration = $salesTotal * (Get-InterpolatedRatio $Drivers.GA $year)
        $separateAmort = $allIPAmort * [decimal]0.55
        if ($Freeze -and $year -gt 5) {
            $administration = $salesTotal * (1 - $annual[4].Margin) - $delivery - $development - $marketing - $separateAmort
        }
        $operatingProfit = $salesTotal - ($delivery + $development + $marketing + $administration + $separateAmort)
        $interestExpense = $debt * (Get-InterpolatedRatio $Drivers.Rate $year)
        $grossTax = ($operatingProfit - $interestExpense) * $incomeTax
        $creditsUsed = [decimal]0
        if ($year -le 3) { $creditsUsed = $incomeTaxCredit }
        $netIncome = $operatingProfit - $interestExpense - $grossTax + $creditsUsed

        $oCash = $operatingCash * $salesTotal / $yearRevenue
        $ar = $salesTotal * $tradeReceivableRatio
        $prepaids = $salesTotal * $prepaidRatio
        $tradeCredit = $salesTotal * $tradePayableRatio
        $accrual = $salesTotal * $accrualRatio
        $deferred = $salesTotal * $deferredRatio
        $newWC = $oCash + $ar + $prepaids - $tradeCredit - $accrual - $deferred
        $brokerCash = $salesTotal * $commissionSpend
        $ipCash = $salesTotal * (Get-InterpolatedRatio $Drivers.IP $year)
        $totalDA = $fixedAssetDep + $brokerExpense + $allIPAmort
        $workingInvestment = $newWC - $wc
        $investment = $fixedAssetSpend + $workingInvestment + $brokerCash + $ipCash - $totalDA
        $newFinancing = $investment * $DebtShare
        $cashToOwners = $netIncome + $totalDA - $fixedAssetSpend - $workingInvestment - $brokerCash - $ipCash + $newFinancing
        $accumulator *= 1 + $Rate
        $currentValue += $cashToOwners / $accumulator

        $pp += $fixedAssetSpend - $fixedAssetDep
        $brokerAsset += $brokerCash - $brokerExpense
        $oldIP -= $legacyExpense
        $purchasedIP += $ipCash - $acquiredAmort
        $other -= $creditsUsed
        $wc = $newWC
        $debt += $newFinancing
        $equity += $operatingProfit - $interestExpense - $grossTax - $cashToOwners
        $assets = $oCash + $ar + $prepaids + $pp + $brokerAsset + $oldIP + $purchasedIP + $other + $fixedGoodwill
        $liabs = $tradeCredit + $accrual + $deferred + $fixedOtherLiabilities
        $balanceError = $assets - $liabs - $debt - $equity
        if ([math]::Abs($balanceError) -gt [decimal]0.000000001) { throw "Balance fails in $Id period $year" }
        if ([math]::Abs($cashToOwners - ($netIncome - $investment + $newFinancing)) -gt [decimal]0.000000001) { throw 'Owner cash formula' }

        $annual.Add([pscustomobject]@{
            ID=$Id; P=$year; Date=$valuationDate.AddYears($year).ToString('yyyy-MM-dd'); Revenue=$salesTotal; Growth=$salesTotal/$priorSales-1
            Creative=$creativeSales; Docs=$documentSales; CX=$experienceSales; Legacy=$legacySales
            Delivery=$delivery; RD=$development; Sales=$marketing; GA=$administration; StandaloneAmort=$separateAmort
            EBIT=$operatingProfit; Margin=$operatingProfit/$salesTotal; Interest=$interestExpense; Taxes=$grossTax-$creditsUsed; NI=$netIncome
            DA=$totalDA; Depreciation=$fixedAssetDep; Capex=$fixedAssetSpend; WCInvestment=$workingInvestment; OtherInvestment=$brokerCash+$ipCash
            Investment=$investment; Borrow=$newFinancing; Owner=$cashToOwners; DF=$accumulator; PV=$cashToOwners/$accumulator
            Deferred=$deferred; Assets=$assets; Liabs=$liabs; Debt=$debt; Equity=$equity; BalanceError=$balanceError
        })
        $priorSales = $salesTotal
    }

    $last = $annual[9]
    $return = $Rate
    if ($Drivers.Moat) { $return = $moatReturn }
    $terminalSales = $last.Revenue * (1 + $longGrowth)
    $terminalNOPAT = $terminalSales * $last.Margin * (1 - $incomeTax)
    $terminalNI = $terminalNOPAT - (1 - $incomeTax) * $debt * (Get-InterpolatedRatio $Drivers.Rate 10)
    $terminalInvestment = $terminalNOPAT * $longGrowth / $return
    $terminalCash = $terminalNI - (1 - $DebtShare) * $terminalInvestment
    $terminalValue = $terminalCash / ($Rate - $longGrowth)
    $terminalPV = $terminalValue / $accumulator
    $rawPrice = ($currentValue + $terminalPV + $surplus) / $shares
    [pscustomobject]@{
        ID=$Id; Name=$Drivers.Name; Probability=[decimal]$Drivers.Prob; Value=[math]::Max([decimal]0,$rawPrice); Unfloored=$rawPrice
        P5Gap=$annual[4].Revenue/[decimal]$researchSize[$Id][0]-1; P10Gap=$last.Revenue/[decimal]$researchSize[$Id][1]-1
        R=$return; TerminalNOPAT=$terminalNOPAT; TerminalNI=$terminalNI; TerminalInvestment=$terminalInvestment; TerminalCash=$terminalCash
        TV=$terminalValue; PVT=$terminalPV; ExplicitPV=$currentValue; Excess=$surplus; Rows=$annual
    }
}

$audited = foreach ($entry in $outcomes.GetEnumerator()) { Get-AuditPath $entry.Key $entry.Value $discountRate $debtFraction }
$discountFive = [decimal]1
1..5 | ForEach-Object { $discountFive *= 1 + $discountRate }
$liquidationGross = [decimal]0.75 + [decimal]2.081 * [decimal]0.65 + [decimal]1.870 * [decimal]0.45 + [decimal]3.20
$liquidationClaims = $faceDebt + [decimal]2.45 + [decimal]1.15
$liquidationRaw = ($liquidationGross - $liquidationClaims) / $discountFive / $shares
$audited += [pscustomobject]@{ID='F'; Name='Creditor Restructuring'; Probability=[decimal]0.01; Value=[math]::Max([decimal]0,$liquidationRaw); Unfloored=$liquidationRaw}

$sensitivities = foreach ($entry in $outcomes.GetEnumerator()) {
    [pscustomobject]@{
        ID=$entry.Key
        Minus100=(Get-AuditPath $entry.Key $entry.Value ($discountRate-[decimal]0.01) $debtFraction).Value
        Plus100=(Get-AuditPath $entry.Key $entry.Value ($discountRate+[decimal]0.01) $debtFraction).Value
        NoBorrow=(Get-AuditPath $entry.Key $entry.Value $discountRate 0).Value
        Freeze=(Get-AuditPath $entry.Key $entry.Value $discountRate $debtFraction -Freeze).Value
    }
}
$weightCheck = [decimal]0
$weighted = [decimal]0
$weightedPrinted = [decimal]0
foreach ($case in $audited) {
    $weightCheck += $case.Probability
    $weighted += $case.Probability * $case.Value
    $weightedPrinted += $case.Probability * [decimal]::Round($case.Value, 2)
}
if ($weightCheck -ne 1) { throw 'Probability total' }
if ($Save) {
    $audited | Select-Object * -ExcludeProperty Rows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-values.csv')
    $audited[0..4] | ForEach-Object { $_.Rows } | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-annual.csv')
    $sensitivities | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-sensitivities.csv')
}
[pscustomobject]@{Cases=$audited; Sensitivities=$sensitivities; Weighted=$weighted; WeightedPrinted=$weightedPrinted; L=$debtFraction; Excess=$surplus; Rate=$discountRate; LiquidationAssets=$liquidationGross; LiquidationClaims=$liquidationClaims}
