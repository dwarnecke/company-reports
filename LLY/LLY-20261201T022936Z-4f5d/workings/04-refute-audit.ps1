param([switch]$ShowSchedules)
$ErrorActionPreference = 'Stop'

# Only the preceding stage's stated drivers are shared. No valuation code or schedules are imported.
. (Join-Path $PSScriptRoot '03-model-inputs.ps1')

# Independently transcribed sources in USD billions. Filed 10-K / 10-Q rows are
# FY2025, 9M2026, and 9M2025. Positive working capital and capex denote uses.
$filed = [ordered]@{
    Revenue          = @(65.179d, 67.170d, 45.887d)
    CostOfSales      = @(11.052d, 10.778d, 7.680d)
    Research         = @(13.337d, 11.576d, 9.536d)
    Selling          = @(11.094d, 9.489d, 7.963d)
    IPRDExpense      = @(2.910d, 7.541d, 2.381d)
    SpecialCharges   = @(0.484d, 1.285d, 0.400d)
    OtherNetExpense  = @(0.571d, -0.002d, 0.462d)
    Tax              = @(5.091d, 5.561d, 3.463d)
    NetIncome        = @(20.640d, 20.942d, 14.002d)
    DA               = @(1.997d, 1.588d, 1.411d)
    SBC              = @(0.626d, 0.562d, 0.490d)
    PPCapex          = @(7.841d, 8.437d, 5.294d)
    TotalCapex       = @(8.672d, 8.983d, 5.821d)
    BusinessPurchase = @(0.661d, 10.692d, 0.549d)
    IPRDCash         = @(3.008d, 7.548d, 2.584d)
    OperatingCash    = @(16.813d, 27.420d, 13.588d)
    Interest         = @(0.895d, 1.055d, 0.672d)
    WorkingCapital   = @(8.093d, 1.899d, 4.419d)
    Mounjaro         = @(22.965d, 29.328d, 15.556d)
    Zepbound         = @(13.542d, 14.440d, 9.281d)
}
$september = @{
    Assets=148.072d; CurrentAssets=65.263d; Cash=4.885d; OtherCurrentAssets=0.091d
    Receivables=25.231d; Inventory=18.194d; Prepaid=16.862d
    ShortInvestments=0.074d; PublicBonds=0.355d; QuotedEquities=0.760d
    Plant=32.188d; Goodwill=9.874d; Intangibles=18.084d; DeferredTax=10.955d
    CurrentLiabilities=46.996d; LongLiabilities=60.805d; CurrentDebt=2.517d; LongDebt=46.986d
    Equity=40.271d; CurrentEarnouts=0.818d; LongEarnouts=2.070d; LongTax=6.070d
}
$guidanceLow = [decimal]91
$guidanceHigh = [decimal]92
$filedQuarterSales = [decimal]24.397
$quarterFavorableItems = [decimal]0.900
$coverBasic = [decimal]0.940745031
$trust = [decimal]0.050
$dilutedAverage = [decimal]0.8934
$basicAverage = [decimal]0.8919
$dividendCashRate = [decimal]1.73
$verifiedTreasury = [decimal]0.0493
$verifiedERP = [decimal]0.0462
$novemberERP = [decimal]0.0441
$firstHalfUSTotal = [decimal]26.532
$firstHalfTrueupFraction = [decimal]0.02
$firstHalfAffectedCore = [decimal]9.024 + [decimal]9.006
$firstHalfAffectedTrulicity = [decimal]1.508
$foundayoRoyalty = [decimal]0.085
$sepNormalization = [decimal]1.400
$lillyROICChecks = [ordered]@{
    FY2024 = @(12.899d, 2.090d, 12.680d, 38.9592d)
    FY2025 = @(26.302d, 5.091d, 25.731d, 53.209d)
    TTM = @(34.876d, 7.189d, 34.769d, 70.72725d)
}
$abbVieEBIT = [decimal]15.075
$abbVieIncomeTax = [decimal]2.364
$abbViePretax = [decimal]6.597
$abbVieCapital24 = [decimal]67.144 + [decimal]3.364 - [decimal]5.524
$abbVieCapital25 = [decimal]67.496 - [decimal]3.228 - [decimal]5.229

function Check-Close([decimal]$Left, [decimal]$Right, [string]$Description) {
    if ([math]::Abs($Left - $Right) -gt [decimal]0.00000001) {
        throw "$Description differs: $Left versus $Right"
    }
}

function Total-Decimals($Values) {
    $total = [decimal]0
    foreach ($value in $Values) { $total += [decimal]$value }
    return $total
}

function Percent($Value) { return [decimal]$Value / [decimal]100 }
function Text-Number($Value, [int]$Places=2) {
    return ([decimal]$Value).ToString("F$Places", [Globalization.CultureInfo]::InvariantCulture)
}

$smallTest = [decimal]1
for ($i = 0; $i -lt 2; $i++) { $smallTest *= [decimal]1.10 }
Check-Close ([decimal]121 / $smallTest) 100 'Known decimal check'

$trailing = [ordered]@{}
foreach ($line in $filed.Keys) {
    $fiscal, $current, $prior = $filed[$line]
    $trailing[$line] = [decimal]$fiscal + $current - $prior
}
$trailingEBIT = $trailing.Revenue - $trailing.CostOfSales - $trailing.Research - $trailing.Selling -
    $trailing.IPRDExpense - $trailing.SpecialCharges
Check-Close ($trailingEBIT - $trailing.OtherNetExpense - $trailing.Tax) $trailing.NetIncome 'Filed trailing income reconciliation'
$dilution = $dilutedAverage - $basicAverage
$cashDividendShares = $coverBasic - $trust
$economicShares = $cashDividendShares + $dilution
$baseRate = $verifiedTreasury + $verifiedERP
Check-Close $economicShares $shares 'Research diluted share proxy'
Check-Close $baseRate ($treasury + $premium) 'Published rates'

$interestDebt = [decimal]$september.CurrentDebt + $september.LongDebt
$markedSecurities = [decimal]$september.ShortInvestments + $september.PublicBonds + $september.QuotedEquities
$septemberCushion = [decimal]$september.Cash + $markedSecurities - $minimumCash - $trappedCash
$openingInvested = $interestDebt + $september.Equity - $septemberCushion
$borrowFraction = $interestDebt / $openingInvested
$liabilitiesAtSeptember = [decimal]$september.CurrentLiabilities + $september.LongLiabilities
Check-Close ($liabilitiesAtSeptember + $september.Equity) $september.Assets 'Filed balance sheet'
$earnoutsAtSeptember = [decimal]$september.CurrentEarnouts + $september.LongEarnouts
$tradeAssetsAtSeptember = [decimal]$september.Receivables + $september.Inventory + $september.Prepaid +
    $september.OtherCurrentAssets - $september.ShortInvestments
$tradeLiabilitiesAtSeptember = [decimal]$september.CurrentLiabilities - $september.CurrentDebt -
    $september.CurrentEarnouts
$retainedAssets = [decimal]$september.Assets - $september.Cash - $markedSecurities - $tradeAssetsAtSeptember -
    $september.Plant - $september.Goodwill - $september.Intangibles - $september.DeferredTax
$retainedLiabilities = $liabilitiesAtSeptember - $interestDebt - $tradeLiabilitiesAtSeptember -
    $earnoutsAtSeptember - $september.LongTax

$estimatedQ4Sales = ($guidanceLow + $guidanceHigh) / [decimal]2 - $filed.Revenue[1]
$claimedQ4Sales = Total-Decimals ($products.Values | ForEach-Object { $_[2] })
Check-Close $estimatedQ4Sales $claimedQ4Sales 'Period 1 uses guidance bridge'
$q4MarginCheck = $quarterGrossMargin - $quarterResearch - $quarterSelling
$elapsedQ4 = [decimal]61 / [decimal]92
$decemberQ4 = [decimal]31 / [decimal]92
$referencePillMix = [decimal]$products.Foundayo[2] / $estimatedQ4Sales
$nonrecurringH1 = $firstHalfUSTotal * $firstHalfTrueupFraction
$coreCorrection = $nonrecurringH1 * $firstHalfAffectedCore / ($firstHalfAffectedCore + $firstHalfAffectedTrulicity)

function Cash-Opening([bool]$CorrectDividend) {
    $recordShares = $economicShares
    if ($CorrectDividend) { $recordShares = $cashDividendShares }
    $dividend = $dividendCashRate * $recordShares
    $octNovEBIT = $estimatedQ4Sales * $q4MarginCheck * $elapsedQ4
    $interest = $interestDebt * $quarterAnnualDebtCost * [decimal]61 / [decimal]365
    $net = ($octNovEBIT - $interest) * (1 - $quarterTax)
    $plantCash = $quarterCapex * $elapsedQ4
    $da = $quarterDA * $elapsedQ4
    $development = $octNovMeridaUpfront + $octNovExternalInvestment
    $funds = [decimal]$september.Cash + $net + $da - $plantCash - $octNovWcUse -
        $development - $octNovRepurchases - $dividend
    $excess = $funds - $minimumCash - $trappedCash + $markedSecurities
    $plant = [decimal]$september.Plant + $plantCash - $plantAllocationOfDA * $da
    $intangibles = [decimal]$september.Intangibles + $september.Goodwill + $development - (1 - $plantAllocationOfDA) * $da
    $trade = $tradeAssetsAtSeptember - $tradeLiabilitiesAtSeptember + $octNovWcUse
    $summedEquity = [decimal]$september.Equity + $net - $octNovRepurchases - $dividend - $excess
    $operatingAssets = $minimumCash + $trappedCash + $tradeAssetsAtSeptember + $octNovWcUse +
        $plant + $intangibles + $retainedAssets + $september.DeferredTax
    Check-Close ($liabilitiesAtSeptember + $summedEquity) $operatingAssets 'Opening operating balance sheet'
    return @{ Excess=$excess; Plant=$plant; Intangibles=$intangibles; Trade=$trade; Equity=$summedEquity; Dividend=$dividend }
}

function Project-Sales($Case, [bool]$CleanH1) {
    $periods = [ordered]@{}
    $productsInYear = [ordered]@{}
    $quarter = [ordered]@{}
    foreach ($name in $products.Keys) {
        $actual, $adjustment, $quarterEstimate = $products[$name]
        $productsInYear[$name] = [decimal]$actual - $adjustment + $quarterEstimate
        $quarter[$name] = [decimal]$quarterEstimate
    }
    if ($CleanH1) {
        $productsInYear.TirzepatideUS -= $coreCorrection
        $productsInYear.Trulicity -= $nonrecurringH1 - $coreCorrection
    }
    $prior = $quarter
    for ($p = 0; $p -lt 10; $p++) {
        $next = [ordered]@{}
        $year = 2027 + $p
        $lastDecemberWeight = [decimal]31 / ([datetime]"$year-01-01" - [datetime]("$($year-1)-01-01")).Days
        if ($p -eq 0) { $lastDecemberWeight = $decemberQ4 }
        $yearDays = ([datetime]("$($year+1)-01-01") - [datetime]"$year-01-01").Days
        $thisWeight = [decimal]($yearDays - 31) / [decimal]$yearDays
        foreach ($name in $products.Keys) {
            if ($name -eq 'Successors') {
                $next[$name] = [decimal]$Case.Successors[$p]
            } elseif ($commonProductGrowth.ContainsKey($name)) {
                $next[$name] = $productsInYear[$name] * (1 + (Percent $commonProductGrowth[$name][$p]))
            } else {
                $driver = @{ TirzepatideUS='US'; TirzepatideInternational='Int'; Foundayo='Pill' }[$name]
                $quantity = 1 + (Percent $Case["${driver}Volume"][$p])
                $price = 1 + (Percent $Case["${driver}Price"][$p])
                $next[$name] = $productsInYear[$name] * $quantity * $price
            }
        }
        $sale = [ordered]@{}
        foreach ($name in $products.Keys) {
            $sale[$name] = $lastDecemberWeight * $prior[$name] + $thisWeight * $next[$name]
        }
        $periods[$year.ToString()] = $sale
        $productsInYear = $next
        $prior = $next
    }
    return $periods
}

# Correction flags are cumulative in the finding order for clean attribution.
function Revalue($Id, [int]$Findings, [decimal]$Rate, [bool]$SkipDebt, [bool]$HoldFade) {
    $case = $cases[$Id]
    $start = Cash-Opening ($Findings -ge 1)
    $projectedSales = Project-Sales $case ($Findings -ge 2)
    $oldEquity = $start.Equity
    $oldDebt = $interestDebt
    $productiveAssets = $start.Plant + $start.Intangibles
    $fixedTaxAssets = [decimal]$september.DeferredTax
    $fixedTaxLiability = [decimal]$september.LongTax
    $fixedEarnouts = $earnoutsAtSeptember
    $tradeWC = $start.Trade
    $discountDivisor = [decimal]1
    $cashPresentValue = [decimal]0
    $lastRevenue = ($guidanceHigh + $guidanceLow) / [decimal]2 - $sepNormalization
    if ($Findings -ge 2) { $lastRevenue -= $nonrecurringH1 }
    $preFadeRoyaltyShare = [decimal]0
    $rows = @(
        for ($p = 0; $p -lt 10; $p++) {
            $calendarYear = 2027 + $p
            $sale = $projectedSales[$calendarYear.ToString()]
            $revenue = Total-Decimals $sale.Values
            $index = $p
            if ($HoldFade -and ($p + 1) -gt $case.PreFade) { $index = $case.PreFade - 1 }
            $december = [decimal]0
            if ($p -eq 0) { $december = $estimatedQ4Sales * $decemberQ4 }
            $forecastSales = $revenue - $december
            $gross = $forecastSales * (Percent $case.Gross[$index]) + $december * $quarterGrossMargin
            $internalRAndD = $forecastSales * (Percent $case.Research[$index]) + $december * $quarterResearch
            $admin = $forecastSales * (Percent $case.Selling[$index]) + $december * $quarterSelling
            $royalty = [decimal]0
            if ($Findings -ge 3) {
                $royalty = [math]::Max([decimal]0, ($sale.Foundayo - $revenue * $referencePillMix)) * $foundayoRoyalty
                if ($p + 1 -eq $case.PreFade) { $preFadeRoyaltyShare = $royalty / $revenue }
                if ($HoldFade -and ($p + 1) -gt $case.PreFade) { $royalty = $preFadeRoyaltyShare * $revenue }
            }
            $eventCost = [decimal]0
            if ($case.ContainsKey('IncidentCost')) { $eventCost = [decimal]$case.IncidentCost[$p] }
            $operating = $gross - $internalRAndD - $admin - $royalty - $eventCost
            $interest = $oldDebt * (Percent $case.Interest[$p])
            $profit = $operating - $interest
            $incomeTax = (Percent $case.Tax[$p]) * [math]::Max([decimal]0, $profit)
            $profit -= $incomeTax
            $da = $forecastSales * (Percent $case.DA[$index])
            $physical = $forecastSales * (Percent $case.Capex[$index])
            $taxPayment = [decimal]0
            if ($p -eq 0) {
                $da += $quarterDA * $decemberQ4
                $physical += $quarterCapex * $decemberQ4
                $taxPayment = $taxPayableSettlement
            }
            $credit = [decimal]$cashTaxCreditUse[$p]
            $earnout = [decimal]$earnoutSettlement[$p]
            $newWC = $revenue * (Percent $case.WC[$index])
            $wcUse = $newWC - $tradeWC + $taxPayment - $credit
            $acquired = $revenue * (Percent $case.External[$p])
            $netOutlay = $physical - $da + $wcUse + $acquired + $earnout
            $financing = $netOutlay * $borrowFraction
            if ($SkipDebt -and $financing -gt 0) { $financing = [decimal]0 }
            $endDebt = $oldDebt + $financing
            $cash = $profit + $da - $physical - $wcUse - $acquired - $earnout + $financing
            $productiveAssets += $physical + $acquired - $da
            $fixedTaxAssets -= $credit
            $fixedTaxLiability -= $taxPayment
            $fixedEarnouts -= $earnout
            $grossCurrent = $revenue * $tradeAssetRatio
            $assets = $grossCurrent + $productiveAssets + $fixedTaxAssets + $retainedAssets + $minimumCash + $trappedCash
            $opsLiab = $grossCurrent - $newWC + $fixedEarnouts + $fixedTaxLiability + $retainedLiabilities
            $endEquity = $oldEquity + $profit - $cash
            Check-Close ($opsLiab + $endDebt + $endEquity) $assets "$Id period $($p+1) operating balance"
            Check-Close ($profit - $netOutlay + $financing) $cash "$Id period $($p+1) cash bridge"
            $discountDivisor *= 1 + $Rate
            $cashPresentValue += $cash / $discountDivisor
            [pscustomobject]@{
                Year=$calendarYear; Revenue=$revenue; EBMargin=($operating/$revenue); EBIT=$operating
                Growth=($revenue/$lastRevenue-1); Royalty=$royalty; Interest=$interest; Tax=$incomeTax
                Profit=$profit; DA=$da; Capex=$physical; WC=$wcUse; OtherInvestment=($acquired+$earnout)
                DebtChange=$financing; Cash=$cash; Assets=$assets; OperatingLiabilities=$opsLiab
                Debt=$endDebt; Equity=$endEquity; Discount=$discountDivisor
                Coverage=($operating/$interest); Leverage=($endDebt/($operating+$da))
            }
            $lastRevenue = $revenue
            $tradeWC = $newWC
            $oldDebt = $endDebt
            $oldEquity = $endEquity
        }
    )
    $growth = Percent $case.G
    $roic = $Rate
    if ($case.TerminalReturn -gt 0) { $roic = Percent $case.TerminalReturn }
    $operatingNext = $rows[-1].EBIT * (1 + $growth)
    $netTaxFraction = 1 - (Percent $case.Tax[-1])
    $nopat = $operatingNext * $netTaxFraction
    $interestNext = $oldDebt * (Percent $case.Interest[-1])
    $earningsNext = $nopat - $interestNext * $netTaxFraction
    $investNext = ($growth / $roic) * $nopat
    $borrowNext = [decimal]0
    if (-not $SkipDebt) { $borrowNext = $investNext * $borrowFraction }
    $terminalCash = $earningsNext - $investNext + $borrowNext
    $terminalValue = $terminalCash / ($Rate - $growth)
    $raw = ($cashPresentValue + $terminalValue / $discountDivisor + $start.Excess) / $economicShares
    return @{
        Raw=$raw; EquityValue=[math]::Max($raw,[decimal]0); Rows=$rows; NOPAT=$nopat
        TerminalNetInvestment=$investNext; TerminalOwnerCash=$terminalCash; TerminalDebtRaise=$borrowNext
        TerminalPresentValue=($terminalValue/$discountDivisor); ExplicitPresentValue=$cashPresentValue
        ClosingExcess=$start.Excess; TerminalReturn=$roic
    }
}

function Check-Distress([decimal]$Rate) {
    $recovery = [decimal]0
    $bookAssetTotal = [decimal]0
    foreach ($account in $distressAssets.Keys) {
        $held, $rateOfRecovery = $distressAssets[$account]
        $bookAssetTotal += [decimal]$held
        $recovery += [decimal]$held * $rateOfRecovery
    }
    Check-Close $bookAssetTotal $september.Assets 'Recovery asset base'
    $claims = $interestDebt + ($liabilitiesAtSeptember - $interestDebt) * $distressOperatingClaimsFraction +
        $distressNewClaims + $distressProcessCosts
    $factor = [decimal]1
    for ($p = 0; $p -lt $distressPeriod; $p++) { $factor *= 1 + $Rate }
    $raw = ($recovery - $claims) / $factor / $economicShares
    return @{ Raw=$raw; EquityValue=[math]::Max($raw, [decimal]0); Assets=$recovery; Claims=$claims }
}

Write-Output ('Known decimal check passed. Treasury + ERP = {0}. Basic proxy {1}b, diluted {2}b, L = {3}.' -f $baseRate,$cashDividendShares,$economicShares,$borrowFraction)
Write-Output ('TTM from filings: ' + (($trailing.Keys | ForEach-Object { "$_=$($trailing[$_])" }) -join ' '))
Write-Output ("Independent EBIT=$trailingEBIT TTM tirzepatide share=$(Text-Number (100 * ($trailing.Mounjaro+$trailing.Zepbound)/$trailing.Revenue))%")
Write-Output "Q3 recurring reference=$($filedQuarterSales-$quarterFavorableItems) Q4 guidance bridge=$estimatedQ4Sales H1 correction=$nonrecurringH1 core=$coreCorrection"
Write-Output "Original opening excess=$((Cash-Opening $false).Excess) corrected=$((Cash-Opening $true).Excess)"
$historicalReturns = foreach ($name in $lillyROICChecks.Keys) {
    $op, $tax, $pretax, $meanCapital = $lillyROICChecks[$name]
    "$name=$(Text-Number (100 * [decimal]$op * (1 - [decimal]$tax / $pretax) / $meanCapital))%"
}
$benchROIC = $abbVieEBIT * (1 - $abbVieIncomeTax / $abbViePretax) / (($abbVieCapital24 + $abbVieCapital25) / 2)
Write-Output ('Book ROIC: Lilly ' + ($historicalReturns -join ' ') + " AbbVie FY2025=$(Text-Number (100 * $benchROIC))%")
$pSum = $distressProbability
$weightedByStep = @([decimal]0,[decimal]0,[decimal]0,[decimal]0)
$weightedNovember = [decimal]0
Write-Output 'ID|Orig|R1|R2|R3|Lower|Higher|NoBorrow|Freeze|OrigFreeze|P1 sales orig|P1 sales corrected|P10 growth corrected %|P10 EBIT margin %|NOPAT|Term inv|Term cash|Term borrow|P10 royalty|PV10|PVTV'
foreach ($id in $cases.Keys) {
    $p = [decimal]$cases[$id].Probability
    $pSum += $p
    $steps = @(0..3 | ForEach-Object { Revalue $id $_ $baseRate $false $false })
    for ($step = 0; $step -lt $steps.Count; $step++) { $weightedByStep[$step] += $p * $steps[$step].EquityValue }
    $corrected = $steps[-1]
    $novemberRateCase = Revalue $id 3 ($verifiedTreasury + $novemberERP) $false $false
    $weightedNovember += $p * $novemberRateCase.EquityValue
    $low = Revalue $id 3 ($baseRate - [decimal]0.01) $false $false
    $high = Revalue $id 3 ($baseRate + [decimal]0.01) $false $false
    $noDebt = Revalue $id 3 $baseRate $true $false
    $freeze = Revalue $id 3 $baseRate $false $true
    $startingFreeze = Revalue $id 0 $baseRate $false $true
    $diagnostics = @($low.EquityValue,$high.EquityValue,$noDebt.EquityValue,$freeze.EquityValue,$startingFreeze.EquityValue,
        $steps[0].Rows[0].Revenue,$corrected.Rows[0].Revenue,($corrected.Rows[-1].Growth * 100),
        ($corrected.Rows[-1].EBMargin * 100),$corrected.NOPAT,$corrected.TerminalNetInvestment,$corrected.TerminalOwnerCash,
        $corrected.TerminalDebtRaise,$corrected.Rows[-1].Royalty,$corrected.ExplicitPresentValue,$corrected.TerminalPresentValue)
    Write-Output ($id + '|' + ((@($steps.EquityValue) + $diagnostics | ForEach-Object { Text-Number $_ 6 }) -join '|'))
    if ($ShowSchedules) {
        $first = $corrected.Rows[0]
        $second = $corrected.Rows[1]
        $last = $corrected.Rows[-1]
        $marginalProfit = ($second.EBIT - $first.EBIT) / ($second.Revenue - $first.Revenue)
        $debtGrowth = $corrected.TerminalDebtRaise / $last.Debt
        Write-Output (('2028 added operating profit / added sales {0}%; P10-to-P11 debt growth {1}%; ' +
            'minimum owner cash {2}; ending debt {3}; P1 EBIT {4}; P1 NI {5}; P1 owner cash {6}') -f
            (Text-Number (100 * $marginalProfit)), (Text-Number (100 * $debtGrowth)),
            (Text-Number (($corrected.Rows.Cash|Measure-Object -Minimum).Minimum)),
            (Text-Number $last.Debt), (Text-Number $first.EBIT), (Text-Number $first.Profit), (Text-Number $first.Cash))
        Write-Output ("Case $id schedules (corrected)")
        $corrected.Rows | Select-Object Year,Revenue,EBIT,Interest,Tax,Profit,DA,Capex,WC,OtherInvestment,
            DebtChange,Cash,Assets,OperatingLiabilities,Debt,Equity,Discount | ConvertTo-Csv -NoTypeInformation
    }
}
$distress = Check-Distress $baseRate
Check-Close $pSum 1 'Weigh probability sum'
Write-Output ("G recovery {0} claims {1} raw {2} floored {3}" -f $distress.Assets,$distress.Claims,$distress.Raw,$distress.EquityValue)
Write-Output ('Weighted levels: ' + (($weightedByStep | ForEach-Object { Text-Number $_ 9 }) -join ' | '))
Write-Output ('Weighted changes: ' + ((1..3 | ForEach-Object { Text-Number ($weightedByStep[$_] - $weightedByStep[$_-1]) 9 }) -join ' | '))
Write-Output ('Corrected value with November-only ERP: ' + (Text-Number $weightedNovember))
