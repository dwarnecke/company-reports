param([switch]$WriteSchedules)
$ErrorActionPreference = 'Stop'

# Import the published driver declarations only. The original cash-flow code and schedules are not inputs.
$driverText = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1')
$driverStart = $driverText.IndexOf('$Treasury = ')
$driverEnd = $driverText.IndexOf('$Ranges = ')
. ([scriptblock]::Create($driverText.Substring($driverStart, $driverEnd - $driverStart)))
$valuationDate = [datetime]'2026-12-11'
$filedAccruedInterest = .003978d
$filedSupplierPayment = .120d
$filedLongSupplier = .072864d
$filedBalance = [ordered]@{
    Cash = 2.106710d + .241712d + .287175d
    Receivables = 1.265054d + .169101d
    Stock = .835552d
    Prepaids = .808580d - .169101d - ($filedSupplierPayment - $filedLongSupplier)
    Payables = .795895d
    Accrual = .558938d - .005386d - $filedAccruedInterest
    ContractLiability = .194889d + .101838d
    LeaseDebt = .005386d + .033317d
    ParDebt = .400d + 2.875d
    Equity = 3.138000d
    TaxAsset = 1.073222d - .015533d
    TaxLiability = .088572d - .015533d
    Plant = .523462d
    AcquiredTechnology = .240988d
    Goodwill = .548860d
    OtherCapital = .263744d - .072864d - .023235d - .001721d - .000225d - .046709d + .044449d - .049224d
}
$creditPrincipal = $filedBalance.ParDebt + $filedBalance.LeaseDebt
$balanceDateOperatingCash = $MinimumCash + $TrappedCash
$capitalShare = $creditPrincipal / ($filedBalance.Equity + $creditPrincipal - $filedBalance.Cash + $balanceDateOperatingCash)

function Compound([decimal]$rate, [int]$years) {
    [decimal]$result = 1
    foreach ($unused in 1..$years) { $result += $result * $rate }
    return $result
}

function FiscalEnd([int]$year) {
    $octEnd = [datetime]::new($year,10,31)
    $daysAfterSunday = [int]$octEnd.DayOfWeek
    $offset = 6 - $daysAfterSunday
    if ($offset -gt 3) { $offset -= 7 }
    return $octEnd.AddDays($offset)
}

function LegacyAmortization([int]$period) {
    $openingDate = $valuationDate.AddYears($period - 1)
    $closingDate = $valuationDate.AddYears($period)
    $currentEnd = FiscalEnd ($closingDate.Year)
    $previousEnd = FiscalEnd ($closingDate.Year - 1)
    $followingEnd = FiscalEnd ($closingDate.Year + 1)
    $firstWeight = [decimal]($currentEnd - $openingDate).Days / ($currentEnd - $previousEnd).Days
    $secondWeight = [decimal]($closingDate - $currentEnd).Days / ($followingEnd - $currentEnd).Days
    return $HistoricalAmort[$period - 1] * $firstWeight + [decimal]$HistoricalAmort[$period] * $secondWeight
}

function DatedFactor([decimal]$rate, [datetime]$end) {
    $nextAnniversary = $valuationDate.AddYears(5)
    $previousAnniversary = $valuationDate.AddYears(4)
    $denominatorDays = ($nextAnniversary - $previousAnniversary).Days
    $stubDays = ($end - $previousAnniversary).Days
    [decimal]$lower = 0
    [decimal]$upper = $rate
    for ($iteration = 0; $iteration -lt 90; $iteration++) {
        $test = ($lower + $upper) / 2d
        if ((Compound $test $denominatorDays) -gt (1 + $rate)) { $upper = $test } else { $lower = $test }
    }
    return (Compound $rate 4) * (Compound (($lower + $upper) / 2d) $stubDays)
}

if ((Compound .10d 2) -ne 1.21d -or 121d / (Compound .10d 2) -ne 100d) { throw 'Known PV check failed' }

function Rebuild([string]$id, [decimal]$discount, [int]$stage, [switch]$NoNewDebt, [switch]$HoldFade) {
    # Stage 1 corrects fiscal dates. Stage 2 recognizes accrued financing interest. Stage 3 fixes goodwill recovery.
    $actualTiming = $stage -ge 1
    $recognizePayable = $stage -ge 2
    $openingFinanceAccrual = [decimal]($recognizePayable) * $filedAccruedInterest
    $openingStubSales = $FirstQuarter * $StubDays / $QuarterDays
    $stubNetIncome = ($StubEBITMargin * $openingStubSales - ( .016d + $filedBalance.LeaseDebt * $LeaseCost ) * $StubDays / 365d) * (1 - $StubTax)
    $excessAtDate = $filedBalance.Cash - $PostClosingBuybacks + $stubNetIncome + $StubDA - $StubCapex - $StubWC - $StubAdvance - $balanceDateOperatingCash - $openingFinanceAccrual
    $borrowShare = $capitalShare
    if ($NoNewDebt) { $borrowShare = 0d }

    if ($id -eq 'G') {
        $recovery = $DefaultLiquidity + .85d * $filedBalance.Receivables + .45d * $filedBalance.Stock + .25d * $filedBalance.Prepaids + .45d * $filedBalance.Plant + .20d * $filedBalance.AcquiredTechnology
        if ($stage -ge 3) { $recovery += .20d * $filedBalance.Goodwill }
        $claims = $creditPrincipal + $filedBalance.Payables + $filedBalance.Accrual + $filedBalance.TaxLiability + $DefaultAdministration
        $factor = Compound $discount 5
        if ($actualTiming) { $factor = DatedFactor $discount ([datetime]'2031-09-15') }
        $raw = ($recovery - $claims) * 1000d / $factor / $Shares
        return [pscustomobject]@{ ID=$id; Name='Credit Restructuring'; Probability=.01d; Gross=$recovery; Claims=$claims; Discount=$factor; Raw=$raw; Value=[math]::Max(0d,$raw) }
    }

    $config = $Cases[$id]
    $wideMarket = $config.Market -eq 'Strong'
    $interconnect = $id -in @('B','F')
    $annualMarket = $RestrainedMarket
    if ($wideMarket) { $annualMarket = $StrongMarket }
    $legacyStubAmortization = .006d
    if ($actualTiming) { $legacyStubAmortization = $HistoricalAmort[0] * $StubDays / ((FiscalEnd 2027) - (FiscalEnd 2026)).Days }
    $plant = $filedBalance.Plant + $StubCapex - $StubDA + $legacyStubAmortization
    $legacyTechnology = $filedBalance.AcquiredTechnology - $legacyStubAmortization
    $additionalTechnology = 0d
    $supplierDeposit = $filedSupplierPayment + $StubAdvance
    $otherCapital = $filedBalance.OtherCapital
    $taxAsset = $filedBalance.TaxAsset
    $taxBenefitRemaining = $DTAUse
    $debtBalance = $creditPrincipal
    $workingCapital = $filedBalance.Receivables + $filedBalance.Stock + $filedBalance.Prepaids - $filedBalance.Payables - $filedBalance.Accrual - $filedBalance.ContractLiability + $balanceDateOperatingCash + $StubWC
    $equityBalance = $workingCapital + $plant + $legacyTechnology + $supplierDeposit + $otherCapital + $taxAsset + $filedBalance.Goodwill - $filedBalance.TaxLiability - $debtBalance
    $installedBase = 1d
    $priorRevenue = $HistoricalRevenue
    $explicitValue = 0d
    $periodSeven = $null
    $schedules = foreach ($period in 1..10) {
        $index = $period - 1
        $phase = $GrowthWeights[$index]
        $market = $annualMarket[$index]
        $systemShare = $config.Share[$index]
        if ($config.Moat) { $systemShare += $FinalChanges.SharePremium * $phase }
        $merchantFraction = .24d * (1 - $phase) + $config.Module * $phase
        $wanSales = $market * $systemShare
        $insideSales = $config.Inside[$index] * $InsidePrice[$index]
        $routeSales = .5846d * $config.Route[$index] * $RoutePrice[$index]

        # The published market dollars already embody the reference price path.
        $newDeployments = $wanSales / 4.5d
        if ($period -eq 1) { $newDeployments = 6.3d / 4.5d }
        $installedBase += .23d * ($newDeployments - $installedBase)
        $supportPrice = Compound .018d $period
        $maintenance = .3591d * $installedBase * $supportPrice
        $projects = .3384d * ($newDeployments + .08d * $insideSales / .65d) * $supportPrice
        $advice = .0489d * (.45d + .55d * $installedBase) * $supportPrice
        $serviceSales = $maintenance + $projects + $advice
        $platformSales = .383628d * (.35d + .65d * $installedBase) * (Compound .016d $period)
        $blueSales = .091787d * (.54d + .46d * $installedBase) * (Compound .009d $period)
        $otherSales = $routeSales + $insideSales + $serviceSales + $platformSales + $blueSales
        $sales = $wanSales + $otherSales
        if ($period -eq 1) {
            $closingStub = $StubDays
            if ($actualTiming) { $closingStub = ($valuationDate.AddYears(1) - (FiscalEnd 2027)).Days }
            $sales = $config.FY27 - $openingStubSales + $config.Q128 * $closingStub / $QuarterDays
            $wanSales = $sales - $otherSales
            $systemShare = $wanSales / $market
        }

        $insideSpread = .392d + .057d * $phase
        if ($interconnect) { $insideSpread += .023d * $phase }
        $routeSpread = .376d + .018d * $phase
        if (!$config.Moat) { $routeSpread -= .024d * $phase }
        $serviceSpread = .407d + .018d * $phase
        $incidentals = .0018d * $sales
        if ($period -eq 4) {
            $insideSpread -= .02d
            $routeSpread -= .034d
            $serviceSpread -= .037d
            $incidentals += .006d * $sales
        }
        $wanSpread = $config.Gross[$index] + $OpticalGrossPadding * (1 - $merchantFraction) - .095d * $merchantFraction
        $equipmentCost = $wanSales * (1 - $wanSpread) + $insideSales * (1 - $insideSpread) + $routeSales * (1 - $routeSpread)
        $remainingCost = .15d * $platformSales + .55d * $blueSales + (1 - $serviceSpread) * $serviceSales
        $overheadIndex = Compound $CleanAssumptions.CostGrowth $period
        $researchExpense = .7823d * $overheadIndex + .014d * $wanSales + .065d * $insideSales + .027d * $routeSales + $FinalChanges.RNDPad * $sales * (.20d + .80d * $phase)
        $sellingExpense = .465d * $overheadIndex + .015d * $sales
        $adminExpense = .173d * $overheadIndex + .008d * $sales
        $stockPay = .031d * $sales - .004d * $phase * $sales
        $oldAmort = $HistoricalAmort[$index]
        if ($actualTiming) { $oldAmort = LegacyAmortization $period }
        elseif ($period -eq 1) { $oldAmort += ($HistoricalAmort[1] - $HistoricalAmort[0]) * $StubDays / 364d }
        if ($period -in 3..7) { $oldAmort += $InServiceAmort }
        $oldAmort = [math]::Min($oldAmort, $legacyTechnology)
        $technologyBuy = $config.Tech * $sales
        $technologyAmort = ($additionalTechnology + .5d * $technologyBuy) / 5d
        $amort = $technologyAmort + $oldAmort
        $opIncome = $sales - ($equipmentCost + $remainingCost + $researchExpense + $sellingExpense + $adminExpense + $stockPay + $incidentals + $amort)

        $capRate = @(.0377d,.048d,.048d,.037d,.039d,.036d,.034d,.033d,.032d,.0315d)[$index]
        if ($interconnect) { $capRate += .007d * $phase }
        if (!$wideMarket) { $capRate -= .005d * $phase }
        $capitalSpending = $sales * $capRate
        $depreciation = .235d * $plant + .105d * $capitalSpending
        $cash = $balanceDateOperatingCash + .052d * ($sales - $HistoricalRevenue)
        $receivables = $sales * $DaysAR[$index] / 365d
        $stock = $equipmentCost * $DaysInventory[$index] / 365d
        $prepaids = .08d * $sales
        $payables = $equipmentCost * $DaysPayables[$index] / 365d
        $liabilityAccrual = .081d * $sales
        $deferredRevenue = .038d * $sales
        if ($period -ge 8 -and $HoldFade) {
            $scaling = $sales / $periodSeven.Revenue
            $opIncome = $periodSeven.EBIT * $scaling
            $capitalSpending = $periodSeven.Capex * $scaling
            $depreciation = $periodSeven.DA * $scaling - $amort
            $cash = $periodSeven.OperatingCash * $scaling
            $receivables = $periodSeven.AR * $scaling
            $stock = $periodSeven.Inventory * $scaling
            $prepaids = $periodSeven.Prepaids * $scaling
            $payables = $periodSeven.AP * $scaling
            $liabilityAccrual = $periodSeven.Accrued * $scaling
            $deferredRevenue = $periodSeven.DeferredRevenue * $scaling
        }
        $daTotal = $depreciation + $amort
        $closedNWC = $cash + $receivables + $stock + $prepaids - ($payables + $liabilityAccrual + $deferredRevenue)
        $closedSupplier = ($wanSales + $insideSales + $routeSales) * $AdvanceRate[$index]
        $closedOther = $filedBalance.OtherCapital + .014d * ($sales - $HistoricalRevenue)
        $deltaWorking = $closedNWC - $workingCapital
        $otherSpend = $technologyBuy + ($closedSupplier + $closedOther) - ($supplierDeposit + $otherCapital)
        $capitalAdded = ($capitalSpending + $deltaWorking + $otherSpend) - $daTotal
        $loanFlow = $borrowShare * $capitalAdded

        $windowStart = $valuationDate.AddYears($period - 1)
        $windowEnd = $valuationDate.AddYears($period)
        $maturity30 = [datetime]'2030-01-31'
        $maturity31 = [datetime]'2031-09-15'
        $windowDays = ($windowEnd - $windowStart).Days
        $fixedSeniorFraction = [decimal][math]::Min($windowDays,[math]::Max(0,($maturity30 - $windowStart).Days)) / $windowDays
        $fixedConvertFraction = [decimal][math]::Min($windowDays,[math]::Max(0,($maturity31 - $windowStart).Days)) / $windowDays
        $interest = .400d * $fixedSeniorFraction * .04d + ($debtBalance - .400d * $fixedSeniorFraction - 2.875d * $fixedConvertFraction - $filedBalance.LeaseDebt) * $CleanAssumptions.RefiCost + $filedBalance.LeaseDebt * $LeaseCost
        $beforeTax = $opIncome - $interest
        $beforeBenefit = [math]::Max(0d, $beforeTax * $CleanAssumptions.Tax)
        $ordinaryTaxBenefit = [math]::Min($taxBenefitRemaining, [math]::Max(0d, $beforeTax * $UsableTaxCreditRate))
        $hedgeTaxBenefit = [math]::Min($HedgeCredit[$index], [math]::Max(0d,$beforeBenefit - $ordinaryTaxBenefit))
        $totalTaxBenefit = $ordinaryTaxBenefit + $hedgeTaxBenefit
        $taxPaid = $beforeBenefit - $totalTaxBenefit
        $income = $beforeTax - $taxPaid
        $ownerFlow = $income + $daTotal - $capitalSpending - $deltaWorking - $otherSpend + $loanFlow
        $periodPV = $ownerFlow / (Compound $discount $period)
        $explicitValue += $periodPV

        $plant += $capitalSpending - $depreciation
        $legacyTechnology -= $oldAmort
        $additionalTechnology += $technologyBuy - $technologyAmort
        $taxAsset -= $totalTaxBenefit
        $equityBalance += $income - $totalTaxBenefit - $ownerFlow
        $debtBalance += $loanFlow
        $taxBenefitRemaining -= $ordinaryTaxBenefit
        $assets = $cash + $receivables + $stock + $prepaids + $plant + $legacyTechnology + $additionalTechnology + $filedBalance.Goodwill + $closedOther + $closedSupplier + $taxAsset
        $liabilities = $payables + $liabilityAccrual + $deferredRevenue + $debtBalance + $filedBalance.TaxLiability
        $difference = $assets - ($liabilities + $equityBalance)
        if ([math]::Abs($difference) -gt .000000001d) { throw "$id period $period did not balance: $difference" }
        $row = [pscustomobject][ordered]@{
            ID=$id; Year=$period; Date=$windowEnd.ToString('yyyy-MM-dd'); Revenue=$sales; Growth=$sales/$priorRevenue-1d; Market=$market; WANShare=$systemShare; WAN=$wanSales;
            Inside=$insideSales; Routing=$routeSales; Platform=$platformSales; Blue=$blueSales; Services=$serviceSales; Maintenance=$maintenance; Implementation=$projects; Advisory=$advice;
            ProductCost=$equipmentCost; OtherCOGS=$remainingCost; DirectRD=$researchExpense; Selling=$sellingExpense; GA=$adminExpense; SBC=$stockPay; OtherCost=$incidentals; AcquiredAmort=$amort;
            EBIT=$opIncome; Margin=$opIncome/$sales; Interest=$interest; CashTax=$taxPaid; TaxBenefit=$totalTaxBenefit; Income=$income; DA=$daTotal; Capex=$capitalSpending; DeltaWC=$deltaWorking;
            OtherReinvestment=$otherSpend; NetInvestment=$capitalAdded; Borrow=$loanFlow; OwnerCF=$ownerFlow; PV=$periodPV; AR=$receivables; Inventory=$stock; Prepaids=$prepaids;
            OperatingCash=$cash; AP=$payables; Accrued=$liabilityAccrual; DeferredRevenue=$deferredRevenue; NWC=$closedNWC; PPE=$plant; Intangibles=$legacyTechnology+$additionalTechnology;
            Goodwill=$filedBalance.Goodwill; OtherOpNet=$closedOther; SupplierAdvance=$closedSupplier; DTA=$taxAsset; TaxPayable=$filedBalance.TaxLiability; Debt=$debtBalance;
            Equity=$equityBalance; Assets=$assets; Liabilities=$liabilities; Check=$difference
        }
        if ($period -eq 7) { $periodSeven = $row }
        $priorRevenue = $sales
        $workingCapital = $closedNWC
        $supplierDeposit = $closedSupplier
        $otherCapital = $closedOther
        $row
    }

    $last = $schedules[-1]
    $terminalRevenue = $last.Revenue * (1 + $Growth)
    $terminalEBIT = $last.EBIT * (1 + $Growth)
    $nopat = $terminalEBIT * (1 - $CleanAssumptions.Tax)
    $afterTaxInterest = (($debtBalance - $filedBalance.LeaseDebt) * $CleanAssumptions.RefiCost + $filedBalance.LeaseDebt * $LeaseCost) * (1 - $CleanAssumptions.Tax)
    $terminalReturn = $discount
    if ($config.Moat) { $terminalReturn = $CleanAssumptions.R }
    $investment = $nopat * $Growth / $terminalReturn
    $termOther = $investment - (($last.Capex - $last.DA) * (1 + $Growth) + $last.NWC * $Growth)
    $termOwner = $nopat - $afterTaxInterest - $investment * (1 - $borrowShare)
    $termValue = $termOwner / ($discount - $Growth) / (Compound $discount 10)
    $valuation = ($explicitValue + $termValue + $excessAtDate) * 1000d / $Shares
    return [pscustomobject]@{
        ID=$id; Name=$config.Name; Probability=$config.P; Raw=$valuation; Value=[math]::Max(0d,$valuation); Rows=$schedules; Excess=$excessAtDate;
        Explicit=$explicitValue; Terminal=$termValue; TerminalRev=$terminalRevenue; TerminalEBIT=$terminalEBIT; NOPAT=$nopat; TerminalIncome=$nopat-$afterTaxInterest;
        TerminalOther=$termOther; TerminalOwner=$termOwner; R=$terminalReturn; TerminalInvestment=$investment; TerminalBorrowing=$investment*$borrowShare;
        P5Gap=$schedules[4].Revenue/$config.Target5-1d; P10Gap=$last.Revenue/$config.Target10-1d
    }
}

$ids = 'A','B','C','D','E','F','G'
$published = @(285.15d,404.35d,158.34d,140.00d,62.86d,247.57d,0d)
$results = foreach ($id in $ids) {
    $before = Rebuild $id $Rate 0
    $dated = Rebuild $id $Rate 1
    $final = Rebuild $id $Rate 3
    $minus = Rebuild $id ($Rate - .01d) 3
    $plus = Rebuild $id ($Rate + .01d) 3
    $noNew = Rebuild $id $Rate 3 -NoNewDebt
    $held = Rebuild $id $Rate 3 -HoldFade
    $comparisons = 0
    if ($id -ne 'G') {
        $original = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
        foreach ($old in $original) {
            $rebuilt = $before.Rows[[int]$old.Year - 1]
            foreach ($property in $old.PSObject.Properties.Name | Where-Object { $_ -notin 'Id','Year','Date' }) {
                if ([math]::Abs([decimal]$old.$property - $rebuilt.$property) -gt .000000001d) { throw "Independent reproduction mismatch $id P$($old.Year) $property $($old.$property) vs $($rebuilt.$property)" }
                $comparisons++
            }
        }
        if ($WriteSchedules) { $final.Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv") }
    } elseif ([math]::Round($before.Raw,2) -ne -9.74d) { throw 'Independent reproduction of the original waterfall failed' }
    [pscustomobject]@{
        ID=$id; Name=$final.Name; Probability=$final.Probability; Published=$published[$ids.IndexOf($id)]; Recomputed=[math]::Round($before.Value,2);
        Timing=[math]::Round($dated.Value,2); FairValue=[math]::Round($final.Value,2); Raw=[math]::Round($final.Raw,4); Minus=[math]::Round($minus.Value,2);
        Plus=[math]::Round($plus.Value,2); NoNew=[math]::Round($noNew.Value,2); Hold=[math]::Round($held.Value,2); Comparisons=$comparisons;
        Before=$before; Interim=$dated; Final=$final
    }
}

[decimal]$probability = 0
$weightedValues = [ordered]@{Published=0d; Recomputed=0d; Timing=0d; FairValue=0d}
foreach ($result in $results) {
    $probability += $result.Probability
    $step = .05d
    if ($result.Probability -lt .10d) { $step = .01d }
    if ($result.Probability % $step -ne 0d -or $result.Recomputed -ne $result.Published) { throw "Outcomes check failed for $($result.ID)" }
    foreach ($key in @($weightedValues.Keys)) { $weightedValues[$key] += $result.Probability * $result.$key }
}
if ([math]::Abs($probability - 1d) -gt .000000001d) { throw 'Probabilities do not sum to 1' }
$invariant = [cultureinfo]::InvariantCulture
$jsonRows = foreach ($outcome in $results) {
    $jsonName = ConvertTo-Json -Compress -InputObject $outcome.Name
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $jsonName,$outcome.Probability.ToString('0.00',$invariant),$outcome.FairValue.ToString('0.00',$invariant)
}
$outcomesJson = "[`n" + ($jsonRows -join ",`n") + "`n]"
$parsed = $outcomesJson | ConvertFrom-Json
if ($parsed.Count -ne $results.Count) { throw 'JSON count differs from outcome table' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    if (($parsed[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $parsed[$i].name -ne $results[$i].Name -or [decimal]$parsed[$i].probability -ne $results[$i].Probability -or [decimal]$parsed[$i].fair_value -ne $results[$i].FairValue) { throw 'JSON differs from outcome table' }
}
if ($WriteSchedules) {
    $outcomesJson | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json')
    $results | ConvertTo-Json -Depth 12 | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-valuation.json')
}
$results | Select-Object ID,Name,Probability,Published,Recomputed,Timing,FairValue,Raw,Minus,Plus,NoNew,Hold,Comparisons | Format-Table -AutoSize
$weightedValues.GetEnumerator() | Format-Table -AutoSize
"Rate $Rate; capital share $capitalShare; shares $Shares; excess $($results[0].Final.Excess); default dated residual $($results[-1].Final.Raw)."
$outcomesJson
