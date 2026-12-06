$ErrorActionPreference = 'Stop'
# USD millions, millions of shares, and decimals unless stated otherwise.
$runFolder = Split-Path $PSScriptRoot -Parent
$assumptions = Join-Path $runFolder '03-model.md'
$weigh = Join-Path $runFolder '02-weigh.md'
$refute = Join-Path $runFolder '04-refute.md'
$compare = Join-Path $runFolder '05-compare.md'
$groups = @('US Pet','US Livestock','Intl Pet','Intl Livestock','Other')
$ids = @('A','B','C','D')
$g = @{A=.030d;B=.025d;C=.020d;D=.0225d}
$return = @{A=.155d;B=.125d;C=.0934d;D=.115d}
$treasury = .0493d
$erp = .0441d
$shares = 406.316147d
$periods = 10
$fadeStart = 5
$reportedQ4Sales25 = 2259d
$reportedQ4Income25 = 534d
$reportedNineIncome26 = 1883d
$nineSales = [decimal[]]@(2889,713,1903,1535,81)
$q4SalesByGroup = [decimal[]]@(840,230,555,496,28)
$baseMargin = [decimal[]]@(.795d,.57d,.715d,.625d,.40d)
$guidedSales = (9220d+9320d)/2
$guidedCostRatio = .29d
$adjustedYtdCosts = 2001d
$q4Sga = (2340d+2370d)/2-1742d+4d
$q4Rd = (705d+715d)/2-526d
$q4Amort = 30d
$q4OtherOp = 12d
$q4Cash = @{Capex=161d;DA=121d;WC=-120d;Other=20d}
$septemberDebt = 9049d+6d
$septemberEquity = 3303d
$septemberCashAndInvestments = 1333d+200d
$septemberWc = 1692d+2536d+532d-419d-899d-300d-113d+1d
$septemberPlant = 3782d
$septemberOther = 269d+2888d+850d+608d+398d-201d-104d-188d-295d-217d+5d
$restrictedAndRetained = 102d
$cashFloorRate = .03d
$buybacks = 180d
$dividendPerShare = .53d
$q4InterestRate = .0275d
$firstTax = .21d
$finalTax = .215d
$covenant = 3.5d
$taxAssetUse = 10d
$reserve = 295d
$settlementPeriod = 3
$recoveryDebtFace = 9150d+6d
$recoveryOtherClaims = 11785d-$septemberDebt-104d+200d
$processCost = .07d
$recoveries = 1692d*.85d+2536d*.55d+532d*.30d+398d*.35d+1500d
$comparisonTolerance = .000001d
$numberTolerance = .000000001d

function Total ([decimal[]]$Amounts) {
    $total = 0d
    foreach ($amount in $Amounts) { $total += $amount }
    $total
}
function Require-Close ([decimal]$Actual,[decimal]$Expected,[string]$Label,[decimal]$Tolerance=$numberTolerance) {
    if ([Math]::Abs($Actual-$Expected) -gt $Tolerance) { throw "$Label expected $Expected, got $Actual" }
}
function Format-Numbers ([decimal[]]$Amounts) {
    ($Amounts | ForEach-Object { $_.ToString('F9',[Globalization.CultureInfo]::InvariantCulture) }) -join '|'
}
function Read-Table ([string]$Path,[string]$Heading) {
    $within = $false
    foreach ($line in (Get-Content -LiteralPath $Path -Encoding UTF8)) {
        if ($line -eq $Heading) { $within = $true; continue }
        if (!$within) { continue }
        if ($line -match '^#{2,3} ') { break }
        if ($line.StartsWith('| ')) { ,$line.Trim().Trim('|').Split('|').Trim() }
    }
}
function Read-Number ([string]$Text) {
    [decimal]($Text -replace '[\*\$,]','')
}
function Round-Cents ([decimal]$Value) {
    [decimal]::Round($Value,2,[MidpointRounding]::AwayFromZero)
}
function Ratio ([decimal[]]$Path,[int]$Period) {
    if ($Period -le $fadeStart) { return $Path[$Period-1] }
    $weight = [decimal]($Period-$fadeStart)/($periods-$fadeStart)
    $Path[4]+$weight*($Path[5]-$Path[4])
}
function Parse-Rates ([string]$Text) {
    [regex]::Matches($Text,'-?\d+(?:\.\d+)?') | ForEach-Object { [decimal]$_.Value/100 }
}

$factor = 1d
foreach ($p in 1..2) { $factor *= 1.10d }
Require-Close (121d/$factor) 100d 'Decimal discount test'
$discount = $treasury+$erp
$drivers = @{}
foreach ($id in @('All')+$ids) { $drivers[$id] = @{} }
$modelText = Get-Content -LiteralPath $assumptions -Raw -Encoding UTF8
$driverText = $modelText.Substring($modelText.IndexOf('### Revenue drivers')).Replace([char]0x2212,'-')
foreach ($line in ($driverText -split '\r?\n')) {
    if ($line -notmatch '^\| (All|[A-D]) \|') { continue }
    $cells = $line.Trim().Trim('|').Split('|').Trim()
    $id,$label = $cells[0],$cells[1]
    if ($label -in $groups) {
        $drivers[$id][$label] = [decimal[]]@($cells[2..7] | ForEach-Object { Total @(Parse-Rates $_) })
        continue
    }
    $keys = switch -Wildcard ($label) {
        '*gross adjustments' { 'USMargin'; 'IntlMargin'; 'SharedMargin' }
        'SG&A*' { 'SGA'; 'RD'; 'OtherOp' }
        'Capex*' { 'Capex'; 'DA'; 'WC'; 'OtherInvestment' }
        'Effective debt rate' { 'Interest' }
        'Intangible amortization*' { 'Amort'; 'SBC' }
    }
    $paths = [regex]::Matches($cells[2],'\*\*([^*]+)\*\*')
    for ($i=0; $i -lt $keys.Count; $i++) {
        $drivers[$id][@($keys)[$i]] = [decimal[]]@(Parse-Rates $paths[$i].Groups[1].Value)
    }
}

$nineRevenue = Total $nineSales
$q4Sales = $guidedSales-$nineRevenue
Require-Close (Total $q4SalesByGroup) $q4Sales 'Q4 allocation'
$trailingSales = $nineRevenue+$reportedQ4Sales25
$trailingIncome = $reportedNineIncome26+$reportedQ4Income25
$q4Gross = $q4Sales-($guidedSales*$guidedCostRatio-$adjustedYtdCosts)
$q4Ebit = $q4Gross-$q4Sga-$q4Rd-$q4Amort-$q4OtherOp
$q4Income = ($q4Ebit-$septemberDebt*$q4InterestRate/4)*(1-$firstTax)
$q4Reinvestment = $q4Cash.Capex-$q4Cash.DA+$q4Cash.WC+$q4Cash.Other
$valuationCash = $septemberCashAndInvestments+2*($q4Income-$q4Reinvestment)/3-$buybacks-$shares*$dividendPerShare
$openingCash = ($guidedSales+($reportedQ4Sales25-$q4Sales)/3)*$cashFloorRate+$restrictedAndRetained
$excess = $valuationCash-$openingCash
$openingWc = $septemberWc+2*$q4Cash.WC/3
$openingPlant = $septemberPlant+2*($q4Cash.Capex-$q4Cash.DA+$q4Amort)/3
$openingOther = $septemberOther+2*($q4Cash.Other-$q4Amort)/3
$openingEquity = $septemberEquity+2*$q4Income/3-$buybacks-$shares*$dividendPerShare-$excess
Require-Close ($openingCash+$openingWc+$openingPlant+$openingOther) ($septemberDebt+$openingEquity) 'Opening balance'
$septInvested = $septemberDebt+$septemberEquity-$septemberCashAndInvestments+$trailingSales*$cashFloorRate+$restrictedAndRetained
$debtShare = $septemberDebt/$septInvested
"Baseline|$(Format-Numbers @($trailingSales,$trailingIncome,$q4Sales,($q4Gross/3),$q4Income,$debtShare,$excess,$shares))"

$recomputed = @{}
foreach ($id in $ids) {
    $d = $drivers[$id]
    $operating = @()
    $salesByGroup = [decimal[]]@(for ($i=0;$i -lt $groups.Count;$i++) { $nineSales[$i]+$q4SalesByGroup[$i] })
    foreach ($t in 1..$periods) {
        $decemberWeight = 0d
        $forecastWeight = 1d
        if ($t -eq 1) { $decemberWeight = 1d/3; $forecastWeight = 11d/12 }
        $forecastSales = 0d
        $forecastGross = 0d
        $blendedGross = 0d
        for ($i=0;$i -lt $groups.Count;$i++) {
            $forecast = $salesByGroup[$i]*(1+(Ratio $d[$groups[$i]] $t))*$forecastWeight
            $margin = $baseMargin[$i]+(Ratio $d.SharedMargin $t)
            if ($i -eq 0) { $margin += Ratio $d.USMargin $t }
            if ($i -eq 2) { $margin += Ratio $d.IntlMargin $t }
            $salesByGroup[$i] = $forecast+$q4SalesByGroup[$i]*$decemberWeight
            $forecastSales += $forecast
            $forecastGross += $forecast*$margin
            $blendedGross += $salesByGroup[$i]*$margin
        }
        $sales = $forecastSales+$q4Sales*$decemberWeight
        $gross = $forecastGross+$q4Gross*$decemberWeight
        $amort = (Ratio $drivers.All.Amort $t)*$forecastSales+$q4Amort*$decemberWeight
        $otherOp = ((Ratio $d.SGA $t)+(Ratio $d.RD $t)+(Ratio $d.OtherOp $t))*$forecastSales+
            ($q4Sga+$q4Rd+$q4OtherOp)*$decemberWeight
        $operating += [pscustomobject]@{ Sales=$sales; Gross=$gross; EBIT=$gross-$amort-$otherOp
            ForecastSales=$forecastSales; DecemberWeight=$decemberWeight; Amort=$amort
            OldGross=$blendedGross*$forecastSales/$sales+$q4Gross*$decemberWeight }
    }
    $last = $operating[-1]
    $futureNopat = $last.EBIT*(1+$g[$id])*(1-$finalTax)
    $futureInvestment = $futureNopat*$g[$id]/$return[$id]
    $futureSales = $last.Sales*(1+$g[$id])
    $otherRates = [decimal[]]$d.OtherInvestment.Clone()
    $otherRates[-1] = ($futureInvestment-($futureSales-$last.Sales)*($d.WC[-1]+$cashFloorRate))/$futureSales-
        $d.Capex[-1]+$d.DA[-1]
    $debt,$equity,$cash,$wc,$plant,$otherAssets = $septemberDebt,$openingEquity,$openingCash,$openingWc,$openingPlant,$openingOther
    $factor = 1d
    $presentCash = 0d
    $firstPvEffect = 0d
    foreach ($t in 1..$periods) {
        $row = $operating[$t-1]
        $capex = (Ratio $d.Capex $t)*$row.ForecastSales+$q4Cash.Capex*$row.DecemberWeight
        $da = (Ratio $d.DA $t)*$row.ForecastSales+$q4Cash.DA*$row.DecemberWeight
        $other = (Ratio $otherRates $t)*$row.ForecastSales+$q4Cash.Other*$row.DecemberWeight
        if ($t -le 3) { $other -= $taxAssetUse }
        if ($t -eq $settlementPeriod) { $other += $reserve }
        $previousWorkingAssets = $cash+$wc
        $wc = (Ratio $d.WC $t)*$row.Sales
        $cash = $restrictedAndRetained+$cashFloorRate*$row.Sales
        $investment = $capex-$da+$cash+$wc-$previousWorkingAssets+$other
        $interest = $debt*(Ratio $d.Interest $t)
        $tax = $firstTax+($finalTax-$firstTax)*[decimal][Math]::Min($t-1,4)/4
        $income = $row.EBIT-$interest-[Math]::Max(0d,$row.EBIT-$interest)*$tax
        $proportionalBorrowing = $investment*$debtShare
        $borrow = [Math]::Min($proportionalBorrowing,[Math]::Max(0d,$covenant*($row.EBIT+$da)+$cash-$restrictedAndRetained-$debt))
        $owner = $income-$investment+$borrow
        $factor *= 1+$discount
        $presentCash += $owner/$factor
        if ($t -eq 1) {
            $grossEffect = $row.Gross-$row.OldGross
            $oldEbit = $row.EBIT-$grossEffect
            $oldBorrow = [Math]::Min($proportionalBorrowing,[Math]::Max(0d,$covenant*($oldEbit+$da)+$cash-$restrictedAndRetained-$debt))
            Require-Close $borrow $oldBorrow "$id first-year financing under both mixes"
            if ($oldEbit -lt $interest) { throw "$id positive tax basis is required for the R1 roll-forward" }
            $firstPvEffect = $grossEffect*(1-$tax)/$factor
            "FirstYear|$id|$(Format-Numbers @($row.Sales,$row.EBIT,$owner,$grossEffect,$firstPvEffect))"
        }
        $debt += $borrow
        $equity += $income-$owner
        $plant += $capex-$da+$row.Amort
        $otherAssets += $other-$row.Amort
        Require-Close ($cash+$wc+$plant+$otherAssets) ($debt+$equity) "$id balance at P$t"
    }
    $futureIncome = $futureNopat-$debt*$d.Interest[-1]*(1-$finalTax)
    $futureOwner = $futureIncome-$futureInvestment*(1-$debtShare)
    $terminal = $futureOwner/($discount-$g[$id])
    $pvTerminal = $terminal/$factor
    $value = ($presentCash+$pvTerminal+$excess)/$shares
    $recomputed[$id] = @{Corrected=$value; Original=$value-$firstPvEffect/$shares}
    "Case|$id|$(Format-Numbers @($recomputed[$id].Original,$value,$presentCash,$futureNopat,$futureInvestment,$futureOwner,$terminal,$pvTerminal,$factor))"
}
$grossRecovery = $valuationCash-$restrictedAndRetained+$openingPlant*.60d+$recoveries
$claims = $recoveryDebtFace+$recoveryOtherClaims+$grossRecovery*$processCost
$factor = 1d
foreach ($t in 1..$settlementPeriod) { $factor *= 1+$discount }
$rawRecovery = ($grossRecovery-$claims)/$factor/$shares
$floor = [Math]::Max(0d,$rawRecovery)
$recomputed.E = @{ Corrected=$floor; Original=$floor }
"Recovery|$(Format-Numbers @($grossRecovery,$claims,$rawRecovery,$floor))"

$sourceTables = @{}
foreach ($source in @($refute,$compare)) {
    $table = @(Read-Table $source '## Outcome table')
    $sourceTables[$source] = @($table | Where-Object { $_[0] -match '^[A-E]$' })
    if ($sourceTables[$source].Count -ne 5) { throw "Incomplete outcome table in $source" }
}
$weightedRows = @(Read-Table $compare '## Outcome table' | Where-Object { $_[1] -eq '**Probability-weighted value**' })
$weighRows = @(Read-Table $weigh '## Outcomes' | Where-Object { $_[0] -match '^[A-E]$' })
$oldLog = @(Read-Table $refute '## Change log' | Where-Object { $_[0] -eq 'R1' })
$compareLog = @(Read-Table $compare '## Change log' | Where-Object { $_[0] -eq 'C5' })
if ($oldLog.Count -ne 4 -or $compareLog.Count -ne 1 -or $weighRows.Count -ne 5) { throw 'Outcome or change log coverage differs' }
$probSum,$printed,$correctedWeighted,$originalWeighted = 0d,0d,0d,0d
$seen = @{}
$objects = @(foreach ($row in $sourceTables[$compare]) {
    $id,$name = $row[0],$row[1]
    if ($seen.ContainsKey($id) -or !$name) { throw "Duplicate or unnamed outcome $id" }
    $seen[$id] = $true
    $p,$price = (Read-Number $row[2]),(Read-Number $row[3])
    $weighRow = @($weighRows | Where-Object { $_[0] -eq $id })[0]
    if ($name -cne $weighRow[1]) { throw "Outcome name mismatch for $id" }
    Require-Close $p (Read-Number $weighRow[3]) "$id weighed probability"
    $step = $(if ($p -lt .10d) { .01d } else { .05d })
    Require-Close ($p % $step) 0d "$id probability increment"
    Require-Close $price (Round-Cents $recomputed[$id].Corrected) "$id Compare value"
    $refuteRow = @($sourceTables[$refute] | Where-Object { $_[0] -eq $id })[0]
    Require-Close (Read-Number $refuteRow[3]) $price "$id Refute value"
    Require-Close (Read-Number $refuteRow[2]) $p "$id Refute probability"
    if ($id -in $ids) {
        $entry = @($oldLog | Where-Object { $_[1] -eq $id })
        if ($entry.Count -ne 1) { throw "Incomplete R1 row for $id" }
        $logRow = $entry[0]
        $logProb = $logRow[2].Split([char]0x2192).Trim()
        $logPrice = $logRow[3].Split([char]0x2192).Trim()
        Require-Close (Read-Number $logProb[0]) $p "$id R1 probability before"
        Require-Close (Read-Number $logProb[1]) $p "$id R1 probability after"
        Require-Close (Read-Number $logPrice[0]) (Round-Cents $recomputed[$id].Original) "$id R1 value before"
        Require-Close (Read-Number $logPrice[1]) $price "$id R1 value after"
    }
    if ($id -eq 'A') {
        $c5p = $compareLog[0][2].Split([char]0x2192).Trim()
        $c5v = $compareLog[0][3].Split([char]0x2192).Trim()
        if ($compareLog[0][1] -ne $id) { throw 'C5 outcome mismatch' }
        foreach ($part in $c5p) { Require-Close (Read-Number $part) $p 'C5 probability' }
        foreach ($part in $c5v) { Require-Close (Read-Number $part) $price 'C5 value' }
    }
    $probSum += $p
    $printed += $p*$price
    $correctedWeighted += $p*$recomputed[$id].Corrected
    $originalWeighted += $p*$recomputed[$id].Original
    [pscustomobject][ordered]@{name=$name;probability=$p;fair_value=$price}
})
Require-Close $probSum 1d 'Final probabilities'
Require-Close (Round-Cents $printed) (Read-Number $weightedRows[0][3]) 'Weighted value using printed prices'
Require-Close ($correctedWeighted-$originalWeighted) .001379d 'Published R1 finding effect' $comparisonTolerance
Require-Close $correctedWeighted 85.426568d 'Refute unrounded weighted value' $comparisonTolerance
"Weighted|$(Format-Numbers @($originalWeighted,$correctedWeighted,($correctedWeighted-$originalWeighted),$probSum,$printed,(Round-Cents $printed)))"

$numberCulture = [Globalization.CultureInfo]::InvariantCulture
$jsonRows = foreach ($item in $objects) {
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f (
        (ConvertTo-Json -InputObject $item.name -Compress),$item.probability.ToString('F2',$numberCulture),
        $item.fair_value.ToString('F2',$numberCulture))
}
$json = "[`n$($jsonRows -join ",`n")`n]"
$parsed = ConvertFrom-Json -InputObject $json
if (!$json.StartsWith('[') -or $parsed -isnot [array] -or $parsed.Count -ne $objects.Count) {
    throw 'Invalid outcome JSON array'
}
for ($i=0;$i -lt $parsed.Count;$i++) {
    $fields = @($parsed[$i].PSObject.Properties.Name)
    if (($fields -join '|') -cne 'name|probability|fair_value' -or $parsed[$i].name -cne $objects[$i].name) {
        throw "Invalid JSON keys or name at row $i"
    }
    Require-Close ([decimal]$parsed[$i].probability) $objects[$i].probability "JSON probability row $i"
    Require-Close ([decimal]$parsed[$i].fair_value) $objects[$i].fair_value "JSON fair value row $i"
}
$json
