$ErrorActionPreference = 'Stop'
$tolerance = 0.000000001d
$closeYear = 2
$oldBuyerShares = 229.4d
$proposalBuyerShares = 230.6d
$proposalInvestmentsCad = 10d
$expectedEffects = [ordered]@{ R1=0.000146d; R2=-0.002911d; C1=-0.002195d; C2=0.000296d }
$stageIssues = @{
    '04-refute.md' = @{'R1|W3'=0; 'R1|W5'=0; 'R2|W1'=1; 'R2|W4'=1}
    '05-compare.md' = @{'C1|W4'=2; 'C2|W4'=3}
}

# Rebuild annual rows from the documented filing inputs and forecast knots.
# Use neither the printed schedules nor the previous per-share results to price.
. "$PSScriptRoot\04-refute-telus.ps1" | Out-Null

function Assert-Near([decimal]$actual,[decimal]$expected,[string]$description) {
    $difference = $actual-$expected
    if ($difference -lt -$tolerance -or $difference -gt $tolerance) {
        throw "$description expected $expected, found $actual"
    }
}
function PresentValue([decimal]$amount,[decimal]$discountRate,[int]$year) {
    $denominator = 1d
    for ($period=0; $period -lt $year; $period++) { $denominator *= 1+$discountRate }
    $amount/$denominator
}
Assert-Near (PresentValue 121d 0.10d 2) 100d 'Known-answer discount check'
Assert-Near $rate (0.0493d+0.0441d) 'Sourced discount rate'
Assert-Near $cad 1.4275d 'Sourced exchange rate'
Assert-Near $funding (Money (29784+1576-3238-920-469)) 'September financing debt'
Assert-Near $tu (1592d+23d) 'Research share-count estimate'

function Review-Value([int]$scenario,$forecast,[decimal]$discountRate,[decimal]$buyerShareCount,[decimal]$investmentAsset,[switch]$NoDraw) {
    if ($scenario -eq 5) {
        $continuingCash = Money (2500d*(1-$tax)+3000d-2850d-250d)
        $estate = $continuingCash/$discountRate+(Money 1350)
        $residual = $estate-$funding-$minorities-$financialClaim-$spectrumDebt-(Money 450)
        return @{ Price=[math]::Max(0d,(PresentValue $residual $discountRate 3)/$tu); Estate=$estate }
    }

    $id = $ids[$scenario]
    $g = $trend[$scenario]
    $presentFromTelus = 0d
    $presentFromBuyer = 0d
    for ($year=1; $year -le 10; $year++) {
        $row = $forecast.Rows[$year-1]
        $income = $row.Ebit-$row.Interest-$row.Tax-$row.Nci
        Assert-Near $income $row.Ni "$id period $year net income"
        $netInvestment = $row.Capex-$row.Da+$row.Wc+$row.Other
        $regularBorrowing = $share*$netInvestment
        if ($NoDraw -and $regularBorrowing -gt 0) { $regularBorrowing=0d }
        Assert-Near $regularBorrowing $row.Borrow "$id period $year borrowing"
        $cash = $income-$netInvestment+$regularBorrowing
        Assert-Near $cash $row.Cash "$id period $year owner cash"
        Assert-Near $row.Tie 0d "$id period $year balance sheet"
        if ($scenario -eq 3 -and $year -gt $closeYear) {
            $presentFromBuyer += PresentValue $cash $discountRate ($year-$closeYear)
        } else {
            $presentFromTelus += PresentValue $cash $discountRate $year
        }
    }

    $last = $forecast.Rows[9]
    $interestRate = [decimal]($unitCosts[$id][8].Split(' ')[3])/100
    $interest = $last.Debt*$interestRate
    if ($scenario -eq 3) {
        $interest += $buyerDebt*(.045d-$interestRate)
        if (-not $NoDraw) { $interest += $bidCash*$tu*(.065d-$interestRate) }
    }
    $terminalNopat = $last.Ebit*(1+$g)*(1-$tax)
    $terminalIncome = $terminalNopat-$interest*(1-$tax)-$last.Nci*(1+$g)
    $terminalInvestment = ($g/$ret)*$terminalNopat
    $terminalBorrow = $share*$terminalInvestment
    if ($NoDraw) { $terminalBorrow=0d }
    $terminalCash = $terminalIncome-$terminalInvestment+$terminalBorrow
    $terminalValue = $terminalCash/($discountRate-$g)
    Assert-Near $terminalNopat $forecast.Nopat "$id terminal NOPAT"
    Assert-Near $terminalInvestment $forecast.Reinvestment "$id terminal reinvestment"
    Assert-Near $terminalValue $forecast.Terminal "$id terminal value"
    $discountedTerminal = PresentValue $terminalValue $discountRate 10
    $price = ($presentFromTelus+$discountedTerminal+$surplus)/$tu
    if ($scenario -eq 3) {
        $dilutedProForma = $buyerShareCount+$bidShares*$tu
        $buyerAtClose = $presentFromBuyer+$buyerSurplus+$investmentAsset+(PresentValue $terminalValue $discountRate (10-$closeYear))
        $cashAtClose = $bidCash
        if ($NoDraw) { $cashAtClose *= $buyerShareCount/$dilutedProForma }
        $termsAtClose = $cashAtClose+$bidShares*$buyerAtClose/$dilutedProForma
        $price=($presentFromTelus+$surplus)/$tu+(PresentValue $termsAtClose $discountRate $closeYear)
    }
    @{ Price=[math]::Max(0d,$price); Terminal=$terminalValue; Nopat=$terminalNopat; Reinvest=$terminalInvestment; PvTelus=$presentFromTelus; PvTerminal=$discountedTerminal; PvBuyer=$presentFromBuyer }
}

function WeightedValue($caseValues) {
    $sum = 0d
    for ($index=0; $index -lt $ids.Length; $index++) { $sum += $odds[$index]*$caseValues[$index] }
    $sum
}

$savedModels = for ($level=0; $level -le 2; $level++) {
    $drivers = for ($index=0; $index -lt $ids.Length; $index++) { Simulate $index $rate $level }
    $scenarios = for ($index=0; $index -lt $ids.Length; $index++) {
        $calculated = Review-Value $index $drivers[$index] $rate $oldBuyerShares 0d
        Assert-Near $calculated.Price $drivers[$index].Price "$($ids[$index]) as initially priced at step $level"
        $calculated.Price
    }
    @{ Drivers=$drivers; Prices=$scenarios }
}

# Independently check closing and December changes before layering the bidder data.
$baseline = $savedModels[0].Drivers
$interestOnly = $savedModels[1].Drivers
$afterRefute = $savedModels[2].Drivers
foreach ($index in @(2,4)) {
    $id = $ids[$index]
    $janRate = [decimal]($unitCosts[$id][8].Split(' ')[0])/100
    $decDifference = $funding*($janRate-.051d)/12
    Assert-Near ($baseline[$index].Rows[0].Interest-$interestOnly[$index].Rows[0].Interest) $decDifference "$id December interest"
    "$id December interest reduction USD m $(Display $decDifference)"
}
$healthYearSales = $salesYear[6]*(1+.025d)*(1+.02d)
$transferHealth = .45d*$healthYearSales*($waRate-$wlRate)
$transferRemedy = ($buyerAsset-$buyerLiab)*100/(Total $buyerSales)
Assert-Near ($afterRefute[0].Rows[1].Wc-$interestOnly[0].Rows[1].Wc) $transferHealth 'W1 net working capital transferred at sale'
Assert-Near ($afterRefute[3].Rows[2].Wc-$interestOnly[3].Rows[2].Wc) $transferRemedy 'W4 net working capital transferred at remedy closing'
"Closing working capital, W1 $(Display $transferHealth) and W4 $(Display $transferRemedy) USD m"

$pricesAfterC1 = $savedModels[2].Prices.Clone()
$pricesAfterC1[3] = (Review-Value 3 $afterRefute[3] $rate $proposalBuyerShares 0d).Price
$pricesFinal = $pricesAfterC1.Clone()
$buyerInvestment = Money $proposalInvestmentsCad
$buyerOther -= $buyerInvestment
$afterCompareW4 = Simulate 3 $rate 2
Assert-Near ($afterRefute[3].Rows[1].Capital-$afterCompareW4.Rows[1].Capital) $buyerInvestment 'C2 buyer operating capital reclassification'
Assert-Near $afterRefute[3].Rows[1].Debt $afterCompareW4.Rows[1].Debt 'C2 debt consistency'
$finalW4 = Review-Value 3 $afterCompareW4 $rate $proposalBuyerShares $buyerInvestment
$pricesFinal[3] = $finalW4.Price
$allStages = @($savedModels[0].Prices,$savedModels[1].Prices,$savedModels[2].Prices,$pricesAfterC1,$pricesFinal)
$effectIndex=0
foreach ($finding in $expectedEffects.Keys) {
    $effect = (WeightedValue $allStages[$effectIndex+1])-(WeightedValue $allStages[$effectIndex])
    Assert-Near ([decimal]::Round($effect,6)) $expectedEffects[$finding] "$finding published weighted effect"
    "$finding weighted effect $(Display $effect)"
    $effectIndex++
}

function Read-Table([string]$file,[string]$heading) {
    $stageDirectory = Split-Path -Parent $PSScriptRoot
    $content = Get-Content -LiteralPath (Join-Path $stageDirectory $file) -Encoding utf8
    $inTable = $false
    foreach ($line in $content) {
        if ($line -eq "## $heading") { $inTable = $true; continue }
        if ($inTable -and $line.StartsWith('## ')) { break }
        if ($inTable -and $line.StartsWith('|')) { ,($line.Trim('|').Split('|') | ForEach-Object { $_.Trim() }) }
    }
}

function PriceToCents([decimal]$price) { [decimal]::Round($price,2,[MidpointRounding]::AwayFromZero) }
function NumberText([decimal]$number,[string]$format) { $number.ToString($format,[cultureinfo]::InvariantCulture) }

$weighRows = @(Read-Table '02-weigh.md' 'Outcomes' | Where-Object { $_[0] -match '^W[1-6]$' })
$refuteRows = @(Read-Table '04-refute.md' 'Outcome table' | Where-Object { $_[0] -match '^W[1-6]$' })
$compareRows = @(Read-Table '05-compare.md' 'Outcome table' | Where-Object { $_[0] -match '^W[1-6]$' })
if ($weighRows.Count -ne 6 -or $refuteRows.Count -ne 6 -or $compareRows.Count -ne 6) { throw 'Outcome table size mismatch' }

$displayedWeighted = 0d
$probabilityTotal = 0d
$jsonRows = for ($index=0; $index -lt $ids.Length; $index++) {
    $id = $ids[$index]
    $name = $compareRows[$index][1]
    if ($compareRows[$index][0] -ne $id -or $refuteRows[$index][0] -ne $id -or $weighRows[$index][0] -ne $id) { throw "Unexpected outcome ID $id" }
    if (-not $name -or $name -cne $weighRows[$index][1] -or $name -cne $refuteRows[$index][1]) { throw "Name mismatch for $id" }
    $probability = [decimal]$compareRows[$index][2]
    if ($probability % .05d -ne 0 -or $probability -lt 0 -or $probability -gt 1) { throw "Invalid probability step for $id" }
    Assert-Near $probability $odds[$index] "$id model probability"
    Assert-Near $probability ([decimal]$weighRows[$index][3]) "$id Weigh probability"
    Assert-Near $probability ([decimal]$refuteRows[$index][2]) "$id Refute probability"
    $refutePrinted = [decimal]$refuteRows[$index][3].TrimStart('$')
    $printed = [decimal]$compareRows[$index][3].TrimStart('$')
    Assert-Near $refutePrinted (PriceToCents $savedModels[2].Prices[$index]) "$id Refute printed value"
    Assert-Near $printed (PriceToCents $pricesFinal[$index]) "$id Compare printed value"
    $probabilityTotal += $probability
    $displayedWeighted += $probability*$printed
    [pscustomobject][ordered]@{ name=$name; probability=$probability; fair_value=$printed }
}
Assert-Near $probabilityTotal 1d 'Probability total'

foreach ($article in $stageIssues.Keys) {
    $seen = @{}
    foreach ($row in Read-Table $article 'Change log') {
        $key = "$($row[0])|$($row[1])"
        if (-not $stageIssues[$article].ContainsKey($key)) { continue }
        $step = $stageIssues[$article][$key]
        $index = [array]::IndexOf($ids,$row[1])
        $moneyPair = $row[3].Split([char]0x2192)
        $probabilityPair = $row[2].Split([char]0x2192)
        Assert-Near ([decimal]$moneyPair[0].Trim().TrimStart('$')) (PriceToCents $allStages[$step][$index]) "$key before"
        Assert-Near ([decimal]$moneyPair[1].Trim().TrimStart('$')) (PriceToCents $allStages[$step+1][$index]) "$key after"
        foreach ($probability in $probabilityPair) { Assert-Near ([decimal]$probability) $odds[$index] "$key change log probability" }
        $seen.Add($key,$true)
    }
    if ($seen.Count -ne $stageIssues[$article].Count) { throw "Incomplete change log in $article" }
}

$publishedSummary = @(Read-Table '05-compare.md' 'Outcome table' | Where-Object { $_[1] -match 'Corrected probability-weighted value' })
$publishedFairValue = [decimal]$publishedSummary[0][3].Replace('*','').TrimStart('$')
$weightedExact = WeightedValue $pricesFinal
Assert-Near (PriceToCents $displayedWeighted) $publishedFairValue 'Printed outcome-weighted fair value'
Assert-Near (PriceToCents $weightedExact) $publishedFairValue 'Full-precision outcome-weighted fair value'

$refuteSensitivities = @(Read-Table '04-refute.md' 'Sensitivities' | Where-Object { $_[0] -match '^W[135]$' })
$compareSensitivities = @(Read-Table '05-compare.md' 'Sensitivities' | Where-Object { $_[0] -eq 'W4' })
foreach ($row in ($refuteSensitivities+$compareSensitivities)) {
    $id = $row[0]
    $index = [array]::IndexOf($ids,$id)
    $rates = @(($rate-.01d),($rate+.01d),$rate,$rate)
    $values = for ($method=0; $method -lt $rates.Count; $method++) {
        $discountRate = $rates[$method]
        $noDraw = $method -eq 2
        $forecast = Simulate $index $discountRate 2 -NoDraw:$noDraw -Freeze:($method -eq 3)
        $review = Review-Value $index $forecast $discountRate $proposalBuyerShares $buyerInvestment -NoDraw:$noDraw
        Assert-Near (PriceToCents $review.Price) ([decimal]$row[$method+1].TrimStart('$')) "$id printed sensitivity $method"
        NumberText $review.Price '0.00'
    }
    "$id compared sensitivities $($values -join ', ')"
}

foreach ($index in 0..5) {
    $id = $ids[$index]
    $forecast = $afterRefute[$index]
    $review = Review-Value $index $forecast $rate $oldBuyerShares 0d
    if ($index -eq 3) { $review=$finalW4 }
    "$id Refute $(Display $savedModels[2].Prices[$index]) Compare $(Display $pricesFinal[$index]) terminal $(Display $review.Terminal) terminal PV $(Display $review.PvTerminal)"
}
"Weighted from printed values $displayedWeighted; full precision $(Display $weightedExact); fair value $(NumberText $publishedFairValue '0.00')"

$serialized = for ($index=0; $index -lt $jsonRows.Count; $index++) {
    $row = $jsonRows[$index]
    $nameJson = ConvertTo-Json -InputObject $row.name -Compress
    '  {"name": '+$nameJson+', "probability": '+(NumberText $row.probability '0.00')+', "fair_value": '+(NumberText $row.fair_value '0.00')+'}'
}
$json = "[`n"+($serialized -join ",`n")+"`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $jsonRows.Count) { throw 'JSON row count mismatch' }
for ($index=0; $index -lt $parsed.Count; $index++) {
    $x=$parsed[$index]
    $expected=$jsonRows[$index]
    if (($x.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value') { throw 'Unexpected JSON properties' }
    if ($x.name -cne $expected.name -or $x.probability -is [string] -or $x.fair_value -is [string]) { throw 'Unexpected JSON value or type' }
    Assert-Near ([decimal]$x.probability) $expected.probability 'JSON probability'
    Assert-Near ([decimal]$x.fair_value) $expected.fair_value 'JSON fair value'
}
$json
