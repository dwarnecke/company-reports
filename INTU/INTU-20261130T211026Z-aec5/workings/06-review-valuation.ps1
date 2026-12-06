$ErrorActionPreference = 'Stop'

# Original model driver literals, with no invocation of its forecast or of the refute engine.
$modelText = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-model-dcf.ps1') -Raw
$first = $modelText.IndexOf('# All monetary inputs')
$last = $modelText.IndexOf('$rate = $treasury + $erp')
if ($first -lt 0 -or $last -le $first) { throw 'Original inputs unavailable.' }
. ([scriptblock]::Create($modelText.Substring($first, $last - $first)))

# Recorded Refute inputs and original forecast accounting judgments.
$revisedSaleTax = [decimal]0
$originalGoodwillBasisIllustration = [decimal]8102
$amortizationMonths = [decimal]180
$monthsBeforeClose = [decimal]62
$forecastAmortization = [decimal[]](435,343,322,302,272,222,167,132,100,85)
$depreciationRates = [decimal[]](0.0086,0.0087,0.0088,0.0089,0.0090,0.0090,0.0091,0.0092,0.0093,0.0094)
$transitionWeights = [decimal[]](0,0,0,0,0,0,0,0.3333333333,0.6666666667,1)
$yearOneAcquisitionShare = [decimal]0.0035
$laterAcquisitionShare = [decimal]0.004
$refuteFindingEffects = [decimal[]](1.36, 0.00, -3.62)
$expectedWeightRounded = [decimal]373.68
$tolerance = [decimal]0.000001
$probabilityTolerance = [decimal]0.000000001
$compareStub = [decimal[]](5668.67,1162.08)
$formatCulture = [System.Globalization.CultureInfo]::InvariantCulture
$parentFolder = Split-Path -Parent $PSScriptRoot
$weighDocument = Get-Content -LiteralPath (Join-Path $parentFolder '02-weigh.md') -Raw -Encoding UTF8
$modelDocument = Get-Content -LiteralPath (Join-Path $parentFolder '03-model.md') -Raw -Encoding UTF8
$refuteDocument = Get-Content -LiteralPath (Join-Path $parentFolder '04-refute.md') -Raw -Encoding UTF8
$compareDocument = Get-Content -LiteralPath (Join-Path $parentFolder '05-compare.md') -Raw -Encoding UTF8

function Sum-Amount($Values) {
    $sum = [decimal]0
    foreach ($value in $Values) { $sum += $value }
    $sum
}

function Check-Amount([decimal]$Actual,[decimal]$Expected,[string]$Label,[decimal]$Allowed = $tolerance) {
    if ([math]::Abs($Actual - $Expected) -gt $Allowed) {
        throw "$Label mismatch: computed $Actual, expected $Expected."
    }
}

function Discount-Value([decimal]$Rate,[int]$Term) {
    $divisor = [decimal]1
    for ($year = 0; $year -lt $Term; $year++) { $divisor *= 1 + $Rate }
    $divisor
}

function Round-Cents([decimal]$Value) { [math]::Round($Value, 2) }

Check-Amount ([decimal]121 / (Discount-Value 0.10 2)) 100 'Known decimal calculation' 0
$discountRate = $treasury + $erp
$originalCorporateDebt = Sum-Amount ($notes | ForEach-Object { $_.Principal })
$couponAtStart = Sum-Amount ($notes | ForEach-Object { $_.Principal * $_.Coupon })
$octoberCashAboveMinimum = $qBalance.Cash + $qBalance.CurrentInvestments + $qBalance.LongInvestments - $qBalance.InterestPayable - $minimumCash
$octoberTradeCapital = $minimumCash + $qBalance.Receivables + $qBalance.TaxReceivables + $qBalance.Prepaid -
    ($qBalance.Payables + $qBalance.Compensation + $qBalance.DeferredRevenue + $qBalance.TaxesPayable + $qBalance.OtherCurrentLiabilities -
    $qBalance.CurrentLease - $qBalance.InterestPayable)
$octoberNetLoans = $qBalance.LoansHeld + $qBalance.LoansForSale - $qBalance.Warehouse
$octoberOtherCapital = $qBalance.LeaseAsset + $qBalance.DeferredTaxAsset + $qBalance.OtherAssets -
    ($qBalance.LongLease + $qBalance.CurrentLease + $qBalance.DeferredTaxLiability + $qBalance.OtherLongLiab)
$octoberInvested = $octoberTradeCapital + $octoberNetLoans + $octoberOtherCapital +
    $qBalance.NetPPE + $qBalance.Goodwill + $qBalance.AcquiredIntangibles
Check-Amount $octoberInvested ($qBalance.BookEquity + $qBalance.TotalCarryingDebt - $qBalance.Warehouse - $octoberCashAboveMinimum) 'October capital' 0
$openingLeverage = $originalCorporateDebt / $octoberInvested
$novOperatingProfit = $q2Ebit * $novEbitFraction
$novEarnings = ($novOperatingProfit - $couponAtStart / 12) * (1 - $normalTax)
$freeAssets = $octoberCashAboveMinimum + $novEarnings + $novDepreciation + $novAcquiredAmort + $novSbc -
    $novCapex - $novRepurchases - $novNoncashWcChange - $novAccrualCashTaxDifference
$periodOneExtraTaxCash = $fy27CashTaxGuide - ($fy27Ebit - $couponAtStart) * $normalTax
$oldStubEbit = $fy27Ebit - $q1Ebit - $novOperatingProfit + $remainingRestructuring -
    ($fy27[6] - $q1[6] - $q2[6]) * $mailFullEbitMargin
$oldSaleTax = ($saleCash + $saleStock - $saleFees - $saleCashTaxBasis) * $normalTax
$saleBeforeTax = $saleCash + $saleStock * (1 - $saleStockHaircut) - $saleFees
$disposalBookValue = $saleGoodwill + $saleIntangibles

function Get-RevisedDrivers([string]$Id) {
    $driver = $paths[$Id].Clone()
    if ($Id -in @('B','C')) {
        $shared = $paths.A
        foreach ($key in @('QboUsers','QboMix','OnlineActivity','OnlineYield','Desktop','ProTax')) { $driver[$key] = $shared[$key] }
        $driver.StubGrowth = $driver.StubGrowth.Clone()
        foreach ($index in @(0,1,2,5)) { $driver.StubGrowth[$index] = $shared.StubGrowth[$index] }
        if ($Id -eq 'B') {
            foreach ($key in @('KarmaActions','KarmaYield','LoanRatio')) { $driver[$key] = $shared[$key] }
            $driver.StubGrowth[4] = $shared.StubGrowth[4]
        }
    }
    $driver
}

function Invoke-Rebuild($Driver,[decimal]$Rate,[decimal]$SaleTax,[decimal]$BorrowShare,[bool]$HoldRatios = $false) {
    $stableReturn = $Driver.R
    if ($null -eq $stableReturn) { $stableReturn = $Rate }
    $g = $Driver.G
    $november = for ($i = 0; $i -lt $q2.Count; $i++) { $q2[$i] * $novFraction[$i] }
    $oldStub = for ($i = 0; $i -lt 6; $i++) { $fy27[$i] - $q1[$i] - $november[$i] }
    $oldStub = @($oldStub) + @($q2[6] - $november[6])
    $newStub = for ($i = 0; $i -lt 6; $i++) { ($q1[$i] + $november[$i]) * (1 + $Driver.StubGrowth[$i]) }
    $product = [decimal[]]::new(7)
    for ($i = 0; $i -lt 6; $i++) { $product[$i] = $oldStub[$i] + $newStub[$i] }
    $product[6] = $oldStub[6]
    $newStubRevenue = Sum-Amount $newStub
    $newStubEbit = $newStubRevenue * $Driver.StubEbit

    $trade = $octoberTradeCapital
    $loans = $octoberNetLoans
    $fixedAssets = $qBalance.NetPPE + $novCapex - $novDepreciation
    $acquiredCapital = $qBalance.Goodwill + $qBalance.AcquiredIntangibles - $novAcquiredAmort
    $otherCapital = $octoberOtherCapital
    $corporateDebt = $originalCorporateDebt
    $capital = $trade + $loans + $fixedAssets + $acquiredCapital + $otherCapital
    $commonEquity = $capital - $corporateDebt
    $cashFlowPv = [decimal]0
    $periods = @()

    for ($period = 1; $period -le 10; $period++) {
        $offset = $period - 1
        $retiredAssets = [decimal]0
        $cashTaxTiming = [decimal]0
        if ($period -eq 1) {
            $revenue = Sum-Amount $product
            $ebit = $oldStubEbit + $newStubEbit
            $capex = $fy27Capex - $q1Capex - $novCapex + $Driver.StubCapex
            $boltOn = $revenue * $yearOneAcquisitionShare
            $retiredAssets = $disposalBookValue
            $cashTaxTiming = $periodOneExtraTaxCash
        } else {
            $j = $offset - 1
            $volume = @($Driver.QboUsers[$j],$Driver.OnlineActivity[$j],$Driver.Desktop[$j],$Driver.TaxUnits[$j],$Driver.KarmaActions[$j],$Driver.ProTax[$j])
            $yield = @($Driver.QboMix[$j],$Driver.OnlineYield[$j],0,$Driver.TaxMix[$j],$Driver.KarmaYield[$j],0)
            for ($i = 0; $i -lt 6; $i++) { $product[$i] *= (1 + $volume[$i]) * (1 + $yield[$i]) }
            $product[6] = 0
            $revenue = Sum-Amount $product
            $cost = $Driver.DirectCost[$j] + $Driver.Sales[$j] + $Driver.Development[$j] + $Driver.Admin[$j]
            $ebit = $revenue * (1 - $cost) - $forecastAmortization[$offset]
            $capex = $revenue * $Driver.Capex[$j]
            $boltOn = $revenue * $laterAcquisitionShare
        }
        $depr = $revenue * $depreciationRates[$offset]
        $amort = $forecastAmortization[$offset]
        $tradeRatio = $Driver.Nwc[$offset]
        if ($HoldRatios -and $period -gt 7) {
            $fixed = $periods[6]
            $multiple = $revenue / $fixed.Revenue
            $ebit = $fixed.Ebit * $multiple
            $capex = $fixed.Capex * $multiple
            $depr = $fixed.Depreciation * $multiple
            $amort = $fixed.Amortization * $multiple
            $tradeRatio = $fixed.TradeRatio
        }
        $openingNotes = @($notes | Where-Object { $_.MaturityPeriod -ge $period })
        $interest = ($corporateDebt - (Sum-Amount ($openingNotes | ForEach-Object { $_.Principal }))) * $Driver.Refi +
            (Sum-Amount ($openingNotes | ForEach-Object { $_.Principal * $_.Coupon }))
        $tax = [math]::Max([decimal]0, [decimal]($ebit - $interest)) * $normalTax
        if ($period -eq 1) { $tax -= $federalLossTaxBenefit }
        $income = $ebit - $interest - $tax
        $nopat = $ebit * (1 - $normalTax)

        $closingTrade = $revenue * ($tradeRatio + $minimumCash / $ttmRevenue)
        $closingLoans = ($product[0] + $product[1] + $product[2]) * $Driver.LoanRatio[$offset]
        $plainInvestment = $capex - $depr - $amort + $closingTrade - $trade + $closingLoans - $loans + $cashTaxTiming + $boltOn
        $extraInvestment = $transitionWeights[$offset] * [math]::Max([decimal]0, [decimal]($g * $nopat / $stableReturn - $plainInvestment))
        $investment = $plainInvestment + $extraInvestment
        $netBorrow = $BorrowShare * $investment
        $ownerCash = $income - ($investment - $netBorrow)

        $fixedAssets += $capex - $depr
        $acquiredCapital += $boltOn + $extraInvestment - $amort - $retiredAssets
        $otherCapital += $cashTaxTiming
        $closingCapital = $closingTrade + $closingLoans + $fixedAssets + $acquiredCapital + $otherCapital
        $corporateDebt += $netBorrow
        $commonEquity += $income - $ownerCash - $retiredAssets
        Check-Amount $closingCapital ($capital + $investment - $retiredAssets) "Invested capital roll, $($Driver.Name), P$period"
        Check-Amount $closingCapital ($commonEquity + $corporateDebt) "Operating balance sheet, $($Driver.Name), P$period"
        $capital = $closingCapital
        $trade = $closingTrade
        $loans = $closingLoans
        $pvFactor = Discount-Value $Rate $period
        $cashFlowPv += $ownerCash / $pvFactor
        $periods += [pscustomobject]@{
            P = $period; Revenue = $revenue; Ebit = $ebit; NetIncome = $income; OwnerCash = $ownerCash
            Capex = $capex; Depreciation = $depr; Amortization = $amort; TradeRatio = $tradeRatio
        }
    }
    $seasonedNotes = @($notes | Where-Object { $_.MaturityPeriod -ge 11 })
    $terminalInterest = ($corporateDebt - (Sum-Amount ($seasonedNotes | ForEach-Object { $_.Principal }))) * $Driver.Refi +
        (Sum-Amount ($seasonedNotes | ForEach-Object { $_.Principal * $_.Coupon }))
    $terminalEbit = $periods[9].Ebit * (1 + $g)
    $terminalNopat = $terminalEbit * (1 - $normalTax)
    $terminalInvestment = $terminalNopat * $g / $stableReturn
    $terminalOwner = ($terminalEbit - $terminalInterest) * (1 - $normalTax) - (1 - $BorrowShare) * $terminalInvestment
    $terminalPv = $terminalOwner / (($Rate - $g) * (Discount-Value $Rate 10))
    $salePv = ($saleBeforeTax - $SaleTax) / (Discount-Value $Rate 1)
    $rawEquity = ($cashFlowPv + $terminalPv + $salePv + $freeAssets) / $shares
    [pscustomobject]@{
        OldStubRevenue = Sum-Amount $oldStub; OldStubEbit = $oldStubEbit
        NewStubRevenue = $newStubRevenue; NewStubEbit = $newStubEbit; Forecast = $periods
        TerminalNopat = $terminalNopat; TerminalInvestment = $terminalInvestment; TerminalOwner = $terminalOwner
        PvForecast = $cashFlowPv; PvTerminal = $terminalPv; PvSale = $salePv
        Equity = [math]::Max([decimal]0, [decimal]$rawEquity)
    }
}

function Read-OutcomeTable([string]$Document) {
    $section = [regex]::Match($Document,'(?ms)^## Outcome table\s*\r?\n(.*?)(?=^## |\z)').Groups[1].Value
    $rows = [regex]::Matches($section,'(?m)^\| ([A-E]) \| ([^|]+?) \| (0\.\d+) \| \$([\d,.]+) \|')
    if ($rows.Count -ne 5) { throw 'Expected five complete outcome rows.' }
    $table = [ordered]@{}
    foreach ($row in $rows) {
        $id = $row.Groups[1].Value
        $table.Add($id,[pscustomobject]@{ Name = $row.Groups[2].Value; Probability = [decimal]$row.Groups[3].Value; Equity = [decimal]$row.Groups[4].Value })
    }
    return $table
}

$previous = Read-OutcomeTable $refuteDocument
$reported = Read-OutcomeTable $compareDocument
$refuteSensitivity = [regex]::Match($refuteDocument,'(?ms)^## Sensitivities\s*\r?\n(.*?)(?=^## |\z)').Groups[1].Value
$probabilityTotal = Sum-Amount ($reported.Values | ForEach-Object { $_.Probability })
Check-Amount $probabilityTotal 1 'Probability sum' $probabilityTolerance
$weigh = [regex]::Match($weighDocument, '(?ms)^## Outcomes\s*\r?\n(.*?)(?=^## |\z)').Groups[1].Value
$refuteChange = [regex]::Match($refuteDocument,'(?ms)^## Change log\s*\r?\n(.*?)(?=^## |\z)').Groups[1].Value
$compareChange = [regex]::Match($compareDocument,'(?ms)^## Change log\s*\r?\n(.*?)(?=^## |\z)').Groups[1].Value
if ($compareChange -match '(?m)^\| C\d+ \|') { throw 'Unexpected adopted Compare finding.' }
$changeRowsChecked = 0

function Check-Change([string]$Finding,[string]$Id,[decimal]$Probability,[decimal]$Before,[decimal]$After) {
    $record = [regex]::Match($refuteChange, '(?m)^\| ' + $Finding + ' \| ' + $Id + ' \| (0\.\d+)\s+[^\d]+\s+(0\.\d+) \| \$([\d.]+)\s+[^\d]+\s+\$([\d.]+)')
    if (!$record.Success) { throw "Missing change-log entry $Finding $Id." }
    Check-Amount ([decimal]$record.Groups[1].Value) $Probability "Change $Finding $Id probability before" 0
    Check-Amount ([decimal]$record.Groups[2].Value) $Probability "Change $Finding $Id probability after" 0
    Check-Amount ([decimal]$record.Groups[3].Value) (Round-Cents $Before) "Change $Finding $Id before" 0
    Check-Amount ([decimal]$record.Groups[4].Value) (Round-Cents $After) "Change $Finding $Id after" 0
}

$unroundedWeighted = [decimal]0
$printedWeighted = [decimal]0
$effectTax = [decimal]0
$effectRevisedDrivers = [decimal]0
$rows = foreach ($id in $reported.Keys) {
    $record = $reported[$id]
    $prior = $previous[$id]
    if (!$record.Name -or $record.Name -cne $prior.Name -or $record.Probability -ne $prior.Probability -or $record.Equity -ne $prior.Equity) {
        throw "Unexpected Compare change in $id."
    }
    $step = [decimal]0.05
    if ($record.Probability -lt [decimal]0.10) { $step = [decimal]0.01 }
    if ($record.Probability % $step -ne 0) { throw "Probability step for $id is invalid." }
    $originalWeigh = [regex]::Match($weigh,'(?m)^\| ' + $id + ' \| ([^|]+?) \| [^|]+ \| (0\.\d+) \|')
    if (!$originalWeigh.Success -or $record.Name -cne $originalWeigh.Groups[1].Value -or $record.Probability -ne [decimal]$originalWeigh.Groups[2].Value) {
        throw "Weigh outcome mismatch for $id."
    }

    if ($id -eq 'E') {
        $residual = $stressOperatingCashEarnings * $stressSaleMultiple + $stressFreeLiquidAssets - $stressPriorityClaims - $originalCorporateDebt
        $rawRecovery = $residual / (Discount-Value $discountRate $stressTime) / $shares
        $computed = [math]::Max([decimal]0, [decimal]$rawRecovery)
        $last = [pscustomobject]@{ Equity = $computed; Forecast = @($null) }
    } else {
        $raw = Invoke-Rebuild $paths[$id] $discountRate $oldSaleTax $openingLeverage
        $afterTax = Invoke-Rebuild $paths[$id] $discountRate $revisedSaleTax $openingLeverage
        $updated = Get-RevisedDrivers $id
        $last = Invoke-Rebuild $updated $discountRate $revisedSaleTax $openingLeverage
        $computed = $last.Equity
        $testValues = @(
            (Invoke-Rebuild $updated ($discountRate - [decimal]0.01) $revisedSaleTax $openingLeverage).Equity
            (Invoke-Rebuild $updated ($discountRate + [decimal]0.01) $revisedSaleTax $openingLeverage).Equity
            (Invoke-Rebuild $updated $discountRate $revisedSaleTax 0).Equity
            (Invoke-Rebuild $updated $discountRate $revisedSaleTax $openingLeverage $true).Equity
        )
        $sensitivity = [regex]::Match($refuteSensitivity, '(?m)^\| ' + $id + ' \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \|')
        if (!$sensitivity.Success) { throw "Missing Refute sensitivity row for $id." }
        for ($index = 0; $index -lt $testValues.Count; $index++) {
            Check-Amount (Round-Cents $testValues[$index]) ([decimal]$sensitivity.Groups[$index + 1].Value) "$id sensitivity $($index + 1)" 0
        }
        Check-Change 'R1' $id $record.Probability $raw.Equity $afterTax.Equity
        $changeRowsChecked++
        if ($id -in @('B','C')) {
            Check-Change 'R3' $id $record.Probability $afterTax.Equity $last.Equity
            $changeRowsChecked++
        }
        $effectTax += $record.Probability * ($afterTax.Equity - $raw.Equity)
        $effectRevisedDrivers += $record.Probability * ($last.Equity - $afterTax.Equity)

        if ($id -eq 'D') {
            $dStub = [decimal[]]@((Round-Cents $last.NewStubRevenue),(Round-Cents $last.NewStubEbit))
            $commonStub = [decimal[]]@($last.OldStubRevenue,$last.OldStubEbit)
            Check-Amount $dStub[0] $compareStub[0] 'D corrected stub revenue' 0
            Check-Amount $dStub[1] $compareStub[1] 'D corrected stub EBIT' 0
            $publishedStubSales = [regex]::Match($modelDocument,'(?m)^\| August[^|]+ FY2028 revenue \|[^\r\n]+ \| ([\d,.]+) \|\r?$').Groups[1].Value
            $publishedStubEbit = [regex]::Match($modelDocument,'(?m)^\| August[^|]+ EBIT \|[^\r\n]+ \| ([\d,.]+) \|\r?$').Groups[1].Value
            Check-Amount ([decimal]$publishedStubSales - $dStub[0]) 0.35 'R2 revenue copying difference' 0
            Check-Amount ([decimal]$publishedStubEbit - $dStub[1]) 0.07 'R2 EBIT copying difference' 0
        }
    }
    Check-Amount (Round-Cents $computed) $record.Equity "Outcome $id" 0
    $unroundedWeighted += $record.Probability * $computed
    $printedWeighted += $record.Probability * $record.Equity
    [pscustomobject]@{
        ID = $id; Name = $record.Name; Probability = $record.Probability; Reported = $record.Equity; Rebuilt = $computed
        P1Revenue = $last.Forecast[0].Revenue; P1Ebit = $last.Forecast[0].Ebit; P1Owner = $last.Forecast[0].OwnerCash
        P11Nopat = $last.TerminalNopat; P11Investment = $last.TerminalInvestment; P11Owner = $last.TerminalOwner
        PvExplicit = $last.PvForecast; PvTerminal = $last.PvTerminal; PvDeal = $last.PvSale
    }
}

if ($changeRowsChecked -ne 6 -or [regex]::Matches($refuteChange,'(?m)^\| R\d+ \|').Count -ne 6) { throw 'Incorrect count of Refute changes.' }
Check-Amount (Round-Cents $effectTax) $refuteFindingEffects[0] 'R1 change effect' 0
Check-Amount (Round-Cents $effectRevisedDrivers) $refuteFindingEffects[2] 'R3 change effect' 0
Check-Amount (Round-Cents $printedWeighted) $expectedWeightRounded 'weighted value from printed rows' 0
Check-Amount (Round-Cents $unroundedWeighted) $expectedWeightRounded 'weighted value from unrounded models' 0

$jsonLines = foreach ($row in $rows) {
    $name = ConvertTo-Json -InputObject $row.Name -Compress
    $probability = $row.Probability.ToString('0.00', $formatCulture)
    $value = $row.Reported.ToString('0.00', $formatCulture)
    '  {"name": ' + $name + ', "probability": ' + $probability + ', "fair_value": ' + $value + '}'
}
$outcomeJson = "[`n" + ($jsonLines -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $outcomeJson
if ($parsed.Count -ne $rows.Count) { throw 'JSON array size mismatch.' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    if (($parsed[$i].PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $parsed[$i].name -cne $rows[$i].Name -or [decimal]$parsed[$i].probability -ne $rows[$i].Probability -or
        [decimal]$parsed[$i].fair_value -ne $rows[$i].Reported) { throw "JSON mismatch at row $i." }
}

$basisIllustration = $originalGoodwillBasisIllustration * (1 - $monthsBeforeClose / $amortizationMonths)
$portionNeeded = ($saleCash + $saleStock - $saleFees) / $basisIllustration
"Rate $discountRate; share count $shares; October capital $octoberInvested; L $openingLeverage; opening excess assets $freeAssets"
"Goodwill basis illustration $basisIllustration; taxable proceeds coverage portion $portionNeeded"
"Old sale tax $oldSaleTax; unrevised sale proceeds $($saleBeforeTax - $oldSaleTax); revised sale proceeds $saleBeforeTax"
"Refute R1 weighted effect $effectTax; R2 weighted effect $($refuteFindingEffects[1]); R3 weighted effect $effectRevisedDrivers"
"D revised next-year stub $($dStub -join ' / '); common current-year stub $($commonStub -join ' / ')"
"E residual before discounting $residual; raw per share $rawRecovery"
$rows | Format-Table ID,Reported,Rebuilt,P1Revenue,P1Ebit,P1Owner,P11Nopat,P11Investment,P11Owner,PvExplicit,PvTerminal,PvDeal -AutoSize | Out-String -Width 390
"Probabilities $probabilityTotal; weighted from printed $printedWeighted; weighted from drivers $unroundedWeighted"
$outcomeJson
