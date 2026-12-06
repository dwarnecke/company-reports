$ErrorActionPreference = 'Stop'

# Values independently transcribed from the already-cited filings, in USD billions and billions of shares.
# Columns in the historical rows: FY2025, 9M2026, 9M2025 (10-K Item 8 and 10-Q pp. 5, 8, Note 11).
$history = [ordered]@{
    Revenue       = @(65.179d, 67.170d, 45.887d)
    GrossProfit   = @(54.127d, 56.392d, 38.207d)
    Research      = @(13.337d, 11.576d, 9.536d)
    Selling       = @(11.094d, 9.489d, 7.963d)
    IPRDCharge    = @(2.910d, 7.541d, 2.381d)
    Special       = @(0.484d, 1.285d, 0.400d)
    NetOtherCost  = @(0.571d, -0.002d, 0.462d)
    IncomeTax     = @(5.091d, 5.561d, 3.463d)
    NetIncome     = @(20.640d, 20.942d, 14.002d)
    DA            = @(1.997d, 1.588d, 1.411d)
    SBC           = @(0.626d, 0.562d, 0.490d)
    Capex         = @(8.672d, 8.983d, 5.821d)
    WorkingUses   = @(8.093d, 1.899d, 4.419d)
    IPRDCash      = @(3.008d, 7.548d, 2.584d)
    Acquisitions  = @(0.661d, 10.692d, 0.549d)
}
$sep = @{
    Assets=148.072d; Equity=40.271d; CurrentLiabilities=46.996d; LongLiabilities=60.805d
    Cash=4.885d; CurrentDebt=2.517d; LongDebt=46.986d; Securities=1.189d
    TradeAssets=60.304d; TradePayables=43.661d; PPE=32.188d; GoodwillAndIntangibles=27.958d
    DeferredTaxAsset=10.955d; TaxPayable=6.070d; Earnouts=2.888d
}
$coverShares = 0.940745031d
$trustShares = 0.050d
$q3BasicShares = 0.8919d
$q3DilutedShares = 0.8934d
$dividendRate = 1.73d
$fyGuidance = @(91d, 92d)
$q3MilestonesAndOther = 0.900d
$milestones9M = 0.910d
$milestonesQ3 = 0.410d
$h1USSales = 26.532d
$h1Rate = 0.02d
$h1Products = @{ Mounjaro=9.024d; Zepbound=9.006d; Trulicity=1.508d }
$royalty = 0.085d  # Refute judgment within the range in 10-K Note 3 and Q3 10-Q Note 3.
$treasuryCheck = 0.0493d
$adjustedPayoutERP = 0.0462d
$valuationDate = [datetime]'2026-11-30'
$restructuringName = 'Balance Sheet Restructuring'
$expectedWeightedRefute = 671.269941877d

# Use stage 03's editable forecast drivers. The review calls no earlier valuation code.
. (Join-Path $PSScriptRoot '03-model-inputs.ps1')

function Assert-Near([decimal] $Actual, [decimal] $Expected, [string] $Label, [decimal] $Tolerance = 0.000000001d) {
    if ([math]::Abs($Actual - $Expected) -gt $Tolerance) {
        throw "$Label differs: expected $Expected, got $Actual"
    }
}

function Decimal-Sum($Numbers) {
    $sum = 0d
    foreach ($number in $Numbers) { $sum += [decimal]$number }
    return $sum
}

function Money-Cents([decimal] $Amount) { return [math]::Round($Amount, 2, [MidpointRounding]::AwayFromZero) }
function Per-Hundred($Number) { return [decimal]$Number / 100d }

$smallFactor = 1d
foreach ($period in 1..2) { $smallFactor *= 1.10d }
Assert-Near (121d / $smallFactor) 100d 'Two-period discount test'

$ttm = [ordered]@{}
foreach ($line in $history.Keys) {
    $fiscalYear, $currentNineMonths, $priorNineMonths = $history[$line]
    $ttm[$line] = $fiscalYear + $currentNineMonths - $priorNineMonths
}
$ttmEBIT = $ttm.GrossProfit - (Decimal-Sum @($ttm.Research, $ttm.Selling, $ttm.IPRDCharge, $ttm.Special))
Assert-Near ($ttmEBIT - $ttm.NetOtherCost - $ttm.IncomeTax) $ttm.NetIncome 'Trailing income bridge'
$q4Sales = (Decimal-Sum $fyGuidance) / 2d - $history.Revenue[1]
$q4ProductSum = Decimal-Sum @($products.Values | ForEach-Object { $_[2] })
Assert-Near $q4ProductSum $q4Sales 'Q4 product allocation against issuer sales guidance'
$q3RemainingAdjustment = $q3MilestonesAndOther - $milestonesQ3
$h1Benefit = $h1USSales * $h1Rate
$h1TrulicityBenefit = $h1Benefit * $h1Products.Trulicity / (Decimal-Sum $h1Products.Values)
$baseSales = $q4Sales + $history.Revenue[1] - $milestones9M - $q3RemainingAdjustment
$startMix = [decimal]$products.Foundayo[2] / $q4Sales
Assert-Near ($history.Revenue[1] - (Decimal-Sum @($products.Values | ForEach-Object { $_[1] })) + $q4ProductSum) $baseSales 'Original recurring product base'

$externalShares = $coverShares - $trustShares
$reviewShares = $externalShares + ($q3DilutedShares - $q3BasicShares)
$reviewRate = $treasuryCheck + $adjustedPayoutERP
Assert-Near $reviewRate ($treasury + $premium) 'Recorded discount rate'
Assert-Near $reviewShares $shares 'Recorded economic diluted count'
$debtAtValuation = $sep.CurrentDebt + $sep.LongDebt
$liabilitiesAtSeptember = $sep.CurrentLiabilities + $sep.LongLiabilities
Assert-Near ($liabilitiesAtSeptember + $sep.Equity) $sep.Assets 'September balance sheet'
$lenderShare = $debtAtValuation / ($sep.Equity + $debtAtValuation - ($sep.Cash + $sep.Securities - $minimumCash - $trappedCash))
$otherOperatingAssets = $sep.Assets - $sep.Cash - $sep.Securities - $sep.TradeAssets - $sep.PPE - $sep.GoodwillAndIntangibles - $sep.DeferredTaxAsset
$otherOperatingLiabilities = $liabilitiesAtSeptember - $debtAtValuation - $sep.TradePayables - $sep.TaxPayable - $sep.Earnouts
$q4Start = [datetime]'2026-09-30'
$q4End = [datetime]'2026-12-31'
$quarterDays = [decimal]($q4End - $q4Start).Days
$elapsedDays = [decimal]($valuationDate - $q4Start).Days
$elapsedFraction = $elapsedDays / $quarterDays
$decemberFraction = ($quarterDays - $elapsedDays) / $quarterDays
$stubEBITMargin = $quarterGrossMargin - $quarterResearch - $quarterSelling
$octNovProfit = ($q4Sales * $stubEBITMargin * $elapsedFraction - $debtAtValuation * $quarterAnnualDebtCost * $elapsedDays / 365d) * (1d - $quarterTax)
$cashBeforeDividend = $sep.Cash + $octNovProfit + ($quarterDA - $quarterCapex) * $elapsedFraction -
    $octNovWcUse - $octNovMeridaUpfront - $octNovExternalInvestment - $octNovRepurchases
$oldReserve = $reviewShares * $dividendRate
$correctedReserve = $externalShares * $dividendRate
$originalExcess = $cashBeforeDividend - $oldReserve + $sep.Securities - $minimumCash - $trappedCash
$correctedExcess = $cashBeforeDividend - $correctedReserve + $sep.Securities - $minimumCash - $trappedCash
Assert-Near ($correctedExcess - $originalExcess) 0.002595d 'Dividend reserve correction in USD billions'

function Rebuild-Case([string] $Id, [int] $AppliedFindings) {
    $driver = $cases[$Id]
    $reserve = $oldReserve
    $excess = $originalExcess
    if ($AppliedFindings -ge 1) {
        $reserve = $correctedReserve
        $excess = $correctedExcess
    }
    $calendar = @{}
    $priorDecember = @{}
    foreach ($product in $products.Keys) {
        $reported, $remove, $fourthQuarter = $products[$product]
        $calendar[$product] = $reported + $fourthQuarter - $remove
        $priorDecember[$product] = $fourthQuarter * $decemberFraction
    }
    if ($AppliedFindings -ge 2) {
        $calendar.TirzepatideUS -= $h1Benefit - $h1TrulicityBenefit
        $calendar.Trulicity -= $h1TrulicityBenefit
        Assert-Near (Decimal-Sum $calendar.Values) ($baseSales - $h1Benefit) 'Corrected recurring product base'
    }

    $investedFixedAssets = $sep.PPE + $sep.GoodwillAndIntangibles +
        ($quarterCapex - $quarterDA) * $elapsedFraction + $octNovMeridaUpfront + $octNovExternalInvestment
    $operatingCash = $minimumCash + $trappedCash
    $openingTradeAssets = $sep.TradeAssets + $octNovWcUse
    $tradeCapital = $openingTradeAssets - $sep.TradePayables
    $deferredTaxLedger = $sep.DeferredTaxAsset
    $taxDueLedger = $sep.TaxPayable
    $earnoutLedger = $sep.Earnouts
    $debt = $debtAtValuation
    $capitalAccount = $sep.Equity + $octNovProfit - $octNovRepurchases - $reserve - $excess
    $initialAssets = $investedFixedAssets + $operatingCash + $openingTradeAssets + $otherOperatingAssets + $deferredTaxLedger
    Assert-Near ($liabilitiesAtSeptember + $capitalAccount) $initialAssets "$Id opening ledger"

    $factor = 1d
    $pvExplicit = 0d
    $rows = @(
        for ($index = 0; $index -lt 10; $index++) {
            $year = $valuationDate.Year + $index + 1
            $periodEnd = [datetime]::new($year, 11, 30)
            $calendarStart = [datetime]::new($year, 1, 1)
            $calendarEnd = [datetime]::new($year + 1, 1, 1)
            $yearDays = [decimal]($calendarEnd - $calendarStart).Days
            $decemberWeight = ($calendarEnd - $periodEnd.AddDays(1)).Days / $yearDays
            $periodSales = 0d
            $pillSales = 0d
            foreach ($product in $products.Keys) {
                $calendarAmount = switch ($product) {
                    'Successors' { [decimal]$driver.Successors[$index] }
                    'TirzepatideUS' { $calendar[$product] * (1d + (Per-Hundred $driver.USVolume[$index])) * (1d + (Per-Hundred $driver.USPrice[$index])) }
                    'TirzepatideInternational' { $calendar[$product] * (1d + (Per-Hundred $driver.IntVolume[$index])) * (1d + (Per-Hundred $driver.IntPrice[$index])) }
                    'Foundayo' { $calendar[$product] * (1d + (Per-Hundred $driver.PillVolume[$index])) * (1d + (Per-Hundred $driver.PillPrice[$index])) }
                    default { $calendar[$product] * (1d + (Per-Hundred $commonProductGrowth[$product][$index])) }
                }
                $december = $calendarAmount * $decemberWeight
                $windowSales = $calendarAmount - $december + $priorDecember[$product]
                $periodSales += $windowSales
                if ($product -eq 'Foundayo') { $pillSales = $windowSales }
                $priorDecember[$product] = $december
                $calendar[$product] = $calendarAmount
            }
            $priorYearSales = 0d
            $startDA = 0d
            $startCapex = 0d
            $settleTaxes = 0d
            if ($index -eq 0) {
                $priorYearSales = $q4Sales * $decemberFraction
                $startDA = $quarterDA * $decemberFraction
                $startCapex = $quarterCapex * $decemberFraction
                $settleTaxes = $taxPayableSettlement
            }
            $forecastSales = $periodSales - $priorYearSales
            $ongoingMargin = Per-Hundred ($driver.Gross[$index] - $driver.Research[$index] - $driver.Selling[$index])
            $royaltyCost = 0d
            if ($AppliedFindings -ge 3) { $royaltyCost = [math]::Max(0d, $pillSales - $periodSales * $startMix) * $royalty }
            $incident = 0d
            if ($driver.ContainsKey('IncidentCost')) { $incident = $driver.IncidentCost[$index] }
            $ebit = $forecastSales * $ongoingMargin + $priorYearSales * $stubEBITMargin - $royaltyCost - $incident
            $interest = $debt * (Per-Hundred $driver.Interest[$index])
            $beforeTax = $ebit - $interest
            $income = $beforeTax - [math]::Max(0d, $beforeTax) * (Per-Hundred $driver.Tax[$index])

            $nextTrade = $periodSales * (Per-Hundred $driver.WC[$index])
            $credits = $cashTaxCreditUse[$index]
            $workingInvestment = $nextTrade - $tradeCapital + $settleTaxes - $credits
            $capex = $forecastSales * (Per-Hundred $driver.Capex[$index]) + $startCapex
            $da = $forecastSales * (Per-Hundred $driver.DA[$index]) + $startDA
            $externalInvestment = $periodSales * (Per-Hundred $driver.External[$index])
            $earnoutsPaid = $earnoutSettlement[$index]
            $totalInvestment = $capex + $externalInvestment - $da + $workingInvestment + $earnoutsPaid
            $borrowing = $totalInvestment * $lenderShare
            $ownerCash = $income - $totalInvestment + $borrowing
            $debt += $borrowing
            $capitalAccount += $income - $ownerCash

            $investedFixedAssets += $capex + $externalInvestment - $da
            $deferredTaxLedger -= $credits
            $taxDueLedger -= $settleTaxes
            $earnoutLedger -= $earnoutsPaid
            $receivableAndInventory = $periodSales * $tradeAssetRatio
            $assets = $receivableAndInventory + $investedFixedAssets + $operatingCash + $otherOperatingAssets + $deferredTaxLedger
            $liabilities = $receivableAndInventory - $nextTrade + $taxDueLedger + $earnoutLedger + $otherOperatingLiabilities
            Assert-Near ($liabilities + $debt + $capitalAccount) $assets "$Id operating balance at $year"
            Assert-Near ($income + $da - $capex - $workingInvestment - $externalInvestment - $earnoutsPaid + $borrowing) $ownerCash "$Id owner cash at $year"
            $tradeCapital = $nextTrade
            $factor *= 1d + $reviewRate
            $pvExplicit += $ownerCash / $factor
            [pscustomobject]@{ End=$periodEnd; Revenue=$periodSales; EBIT=$ebit; NetIncome=$income; Cash=$ownerCash; Royalty=$royaltyCost }
        }
    )
    $g = Per-Hundred $driver.G
    $newReturn = $reviewRate
    if ($driver.TerminalReturn -gt 0) { $newReturn = Per-Hundred $driver.TerminalReturn }
    $taxAfter = 1d - (Per-Hundred $driver.Tax[-1])
    $nextNOPAT = $rows[-1].EBIT * (1d + $g) * $taxAfter
    $nextInterest = $debt * (Per-Hundred $driver.Interest[-1])
    $nextInvestment = $g / $newReturn * $nextNOPAT
    $nextCash = $nextNOPAT - $nextInterest * $taxAfter - $nextInvestment * (1d - $lenderShare)
    $pvTerminal = ($nextCash / ($reviewRate - $g)) / $factor
    $raw = ($pvExplicit + $pvTerminal + $excess) / $reviewShares
    return @{
        Value=[math]::Max(0d, $raw); PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; P10Factor=$factor
        TerminalNOPAT=$nextNOPAT; TerminalInvestment=$nextInvestment; TerminalCash=$nextCash; Rows=$rows
    }
}

$assetTotal = 0d
$recoverable = 0d
foreach ($amount in $distressAssets.Values) {
    $book, $recoveredFraction = $amount
    $assetTotal += $book
    $recoverable += $book * $recoveredFraction
}
Assert-Near $assetTotal $sep.Assets 'Restructuring asset total'
$claims = $debtAtValuation + ($liabilitiesAtSeptember - $debtAtValuation) * $distressOperatingClaimsFraction + $distressNewClaims + $distressProcessCosts
$distressFactor = 1d
foreach ($period in 1..$distressPeriod) { $distressFactor *= 1d + $reviewRate }
$distressRaw = ($recoverable - $claims) / $distressFactor / $reviewShares
$distressFloor = [math]::Max(0d, $distressRaw)

function Read-Section([string] $Markdown, [string] $Heading) {
    $headingPattern = [regex]::Escape($Heading)
    $section = [regex]::Match($Markdown, "(?ms)^## $headingPattern\s*\r?\n(.*?)(?=^## |\z)")
    if (-not $section.Success) { throw "Missing section $Heading" }
    return $section.Groups[1].Value
}

function Read-OutcomeTable([string] $Markdown, [string] $Heading) {
    $rows = [regex]::Matches((Read-Section $Markdown $Heading), '(?m)^\|\s*([A-G])\s*\|\s*([^|]+?)\s*\|\s*(\d\.\d{2})\s*\|\s*\$([\d,]+\.\d{2})\s*\|')
    $parsed = [ordered]@{}
    foreach ($row in $rows) {
        $id = $row.Groups[1].Value
        if ($parsed.Contains($id)) { throw "Duplicate outcome $id in $Heading" }
        $parsed[$id] = [pscustomobject]@{
            Name=$row.Groups[2].Value; Probability=[decimal]$row.Groups[3].Value
            Value=[decimal]($row.Groups[4].Value.Replace(',', ''))
        }
    }
    if ($parsed.Count -ne 7) { throw "Expected seven outcomes in $Heading" }
    return $parsed
}

$runFolder = Split-Path -Parent $PSScriptRoot
$weigh = Get-Content (Join-Path $runFolder '02-weigh.md') -Raw -Encoding utf8
$model = Get-Content (Join-Path $runFolder '03-model.md') -Raw -Encoding utf8
$refute = Get-Content (Join-Path $runFolder '04-refute.md') -Raw -Encoding utf8
$compare = Get-Content (Join-Path $runFolder '05-compare.md') -Raw -Encoding utf8
$modelTable = Read-OutcomeTable $model 'Outcome table'
$refuteTable = Read-OutcomeTable $refute 'Outcome table'
$compareTable = Read-OutcomeTable $compare 'Outcome table'
$weighRows = [regex]::Matches((Read-Section $weigh 'Outcomes'), '(?m)^\|\s*([A-G])\s*\|\s*([^|]+?)\s*\|[^|]+\|\s*(\d\.\d{2})\s*\|')
if ($weighRows.Count -ne 7) { throw 'Expected seven Weigh odds' }
$weights = @{}
foreach ($row in $weighRows) {
    $id = $row.Groups[1].Value
    if ($weights.ContainsKey($id)) { throw "Duplicate Weigh outcome $id" }
    $weights[$id] = [decimal]$row.Groups[3].Value
    if ($row.Groups[2].Value -cne $compareTable[$id].Name) { throw "Weigh outcome name differs for $id" }
}

$rawLevels = @(0d, 0d, 0d, 0d)
$rebuild = [ordered]@{}
$printedWeighted = 0d
$probabilityTotal = 0d
$reviewRows = [ordered]@{}
Write-Output 'ID | Model to R1 to R2 to R3 | P1 sales | PV explicit | PV terminal | P10 discount divisor'
foreach ($id in $compareTable.Keys) {
    $weight = $weights[$id]
    $caseName = $restructuringName
    if ($id -eq 'G') {
        Assert-Near $weight $distressProbability 'G driver probability'
        $levels = @($distressFloor, $distressFloor, $distressFloor, $distressFloor)
        Write-Output ("G | raw recovery per share {0:F6}, assets {1:F6}, claims {2:F6}" -f $distressRaw, $recoverable, $claims)
    } else {
        $caseName = $cases[$id].Name
        Assert-Near $weight $cases[$id].Probability "$id driver probability"
        $runs = @(0..3 | ForEach-Object { Rebuild-Case $id $_ })
        $levels = @($runs | ForEach-Object { $_.Value })
        $lastRun = $runs[-1]
        $rebuild[$id] = $levels
        Write-Output ('{0} | {1} | {2:F6} | {3:F6} | {4:F6} | {5:F9}' -f `
            $id, (($levels | ForEach-Object { '{0:F6}' -f $_ }) -join ' / '), `
            $lastRun.Rows[0].Revenue, $lastRun.PVExplicit, $lastRun.PVTerminal, $lastRun.P10Factor)
    }
    $probabilityTotal += $weight
    $step = 0.01d
    if ($weight -ge 0.10d) { $step = 0.05d }
    Assert-Near ($weight % $step) 0d "$id probability step"
    foreach ($table in @($modelTable, $refuteTable, $compareTable)) {
        if ($table[$id].Name -cne $caseName) { throw "Name differs for $id" }
        Assert-Near $table[$id].Probability $weight "$id table probability"
    }
    Assert-Near (Money-Cents $levels[0]) $modelTable[$id].Value "$id Model valuation"
    Assert-Near (Money-Cents $levels[3]) $refuteTable[$id].Value "$id Refute valuation"
    Assert-Near (Money-Cents $levels[3]) $compareTable[$id].Value "$id Compare valuation"
    foreach ($index in 0..3) { $rawLevels[$index] += $weight * $levels[$index] }
    $printedWeighted += $weight * $compareTable[$id].Value
    $reviewRows[$id] = $compareTable[$id]
}
Assert-Near $probabilityTotal 1d 'Printed probability total' 0.000000001d
Assert-Near $rawLevels[3] $expectedWeightedRefute 'Weighted Refute reconstruction'
$publishedTotal = [regex]::Match((Read-Section $compare 'Outcome table'), '\*\*\$([\d,]+\.\d{2})\*\*').Groups[1].Value
Assert-Near (Money-Cents $printedWeighted) ([decimal]$publishedTotal) 'Printed weighted total'

$changeSection = Read-Section $refute 'Change log'
$arrow = [char]0x2192
$changePattern = "(?m)^\|\s*R([123])\s*\|\s*([A-F])\s*\|\s*(\d\.\d{2})\s*$arrow\s*(\d\.\d{2})\s*\|\s*\`$([\d,]+\.\d{2})\s*$arrow\s*\`$([\d,]+\.\d{2})\s*\|"
$changes = [regex]::Matches($changeSection, $changePattern)
if ($changes.Count -ne 18) { throw "Expected 18 Refute change log entries, got $($changes.Count)" }
$uniqueChanges = @{}
foreach ($change in $changes) {
    $stage = [int]$change.Groups[1].Value
    $id = $change.Groups[2].Value
    $key = "$stage-$id"
    if ($uniqueChanges.ContainsKey($key)) { throw "Duplicate Refute change log row $key" }
    $uniqueChanges[$key] = $true
    Assert-Near ([decimal]$change.Groups[3].Value) $weights[$id] "$key prior odds"
    Assert-Near ([decimal]$change.Groups[4].Value) $weights[$id] "$key revised odds"
    Assert-Near ([decimal]$change.Groups[5].Value) (Money-Cents $rebuild[$id][$stage - 1]) "$key prior value"
    Assert-Near ([decimal]$change.Groups[6].Value) (Money-Cents $rebuild[$id][$stage]) "$key revised value"
}
if ((Read-Section $compare 'Findings') -match '(?m)^\|\s*C\d+.*\|\s*Confirmed\b') {
    throw 'Compare includes an applied finding that needs to be checked'
}
$findings = Read-Section $refute 'Findings'
$minus = [char]0x2212
foreach ($index in 1..3) {
    $findingLine = [regex]::Match($findings, "(?m)^\| R$index \|.*$").Value
    if ($findingLine -notmatch 'applied') { throw "R$index applied finding is missing" }
    $effectToken = ($findingLine.Split('|')[-2]).Trim().Replace('$', '').Replace($minus, '-')
    $effect = $rawLevels[$index] - $rawLevels[$index - 1]
    Assert-Near ([math]::Round($effect, 6)) ([decimal]$effectToken) "R$index weighted effect"
    Write-Output ('R{0} weighted effect {1:F9}' -f $index, $effect)
}

$invariant = [Globalization.CultureInfo]::InvariantCulture
$jsonLines = @(
    foreach ($row in $reviewRows.Values) {
        $nameJson = ConvertTo-Json -InputObject $row.Name -Compress
        '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f `
            $nameJson, $row.Probability.ToString('F2', $invariant), $row.Value.ToString('F2', $invariant)
    }
)
$outcomesJson = "[`n" + ($jsonLines -join ",`n") + "`n]"
$parsedJson = ConvertFrom-Json -InputObject $outcomesJson
$parsedOutcomes = @($parsedJson)
$orderedRows = @($reviewRows.Values)
if ($parsedOutcomes.Count -ne $reviewRows.Count) { throw 'Wrong JSON item count' }
$jsonWeighted = 0d
for ($index = 0; $index -lt $parsedOutcomes.Count; $index++) {
    $item = $parsedOutcomes[$index]
    $row = $orderedRows[$index]
    $keys = @($item.PSObject.Properties.Name)
    if ($keys.Count -ne 3 -or @($keys | Where-Object { $_ -cnotin @('name', 'probability', 'fair_value') }).Count) { throw 'Wrong JSON fields' }
    if ($item.name -cne $row.Name -or $item.probability -is [string] -or $item.fair_value -is [string]) { throw 'Wrong JSON name or numeric types' }
    Assert-Near ([decimal]$item.probability) $row.Probability "$($row.Name) JSON probability"
    Assert-Near ([decimal]$item.fair_value) $row.Value "$($row.Name) JSON value"
    $jsonWeighted += [decimal]$item.probability * [decimal]$item.fair_value
}
Assert-Near $jsonWeighted $printedWeighted 'JSON weighted value'
Write-Output ('TTM revenue/EBIT/NI {0:F3}/{1:F3}/{2:F3}; remaining Q4 guidance {3:F3}; recurring base {4:F5}; excess {5:F6}.' -f `
    $ttm.Revenue, $ttmEBIT, $ttm.NetIncome, $q4Sales, ($baseSales - $h1Benefit), $correctedExcess)
Write-Output ('TTM D&A {0:F3}, capex {1:F3}, WC {2:F3}, SBC {3:F3}, acquisitions and acquired R&D {4:F3}.' -f `
    $ttm.DA, $ttm.Capex, $ttm.WorkingUses, $ttm.SBC, ($ttm.IPRDCash + $ttm.Acquisitions))
Write-Output ('P1 sales include {0:F6} from Q4 {1}; funding share {2:P8}; dividend reserve {3:F9}; R2 core/Trulicity split {4:F9}/{5:F9}.' -f `
    ($q4Sales * $decemberFraction), $valuationDate.Year, $lenderShare, $correctedReserve, ($h1Benefit - $h1TrulicityBenefit), $h1TrulicityBenefit)
Write-Output ('Probabilities {0:F9}; weighted on precise values {1:F9}; table and JSON {2:F6}, rounded {3:F2}.' -f `
    $probabilityTotal, $rawLevels[3], $printedWeighted, (Money-Cents $printedWeighted))
Write-Output $outcomesJson
