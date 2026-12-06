# USD millions and millions of post-split shares, except per-share values.
$ErrorActionPreference = 'Stop'
$invariant = [Globalization.CultureInfo]::InvariantCulture

# Reuse only the declarations of the original drivers. No earlier schedule runs here.
$driverFile = Join-Path $PSScriptRoot '03-model-owner-cash-flow.ps1'
$driverText = Get-Content -LiteralPath $driverFile -Raw
$declaredInputs = [regex]::Match($driverText, '(?s)\$ErrorActionPreference.+?(?=if \(\[decimal\])')
if (-not $declaredInputs.Success) { throw 'Model driver declaration boundary missing.' }
. ([scriptblock]::Create($declaredInputs.Value))

# Inputs specific to source-backed corrections in 04-refute.md and 05-compare.md.
$extensionExecuted = [datetime]'2026-01-29'
$extensionEnds = [datetime]'2034-12-31'
$extensionPayments = [ordered]@{
    '2026-04-15'=[decimal]175
    '2026-12-01'=[decimal]200
    '2027-12-01'=[decimal]230
    '2028-12-01'=[decimal]260
    '2029-12-01'=[decimal]300
}
$revolverEnds = [datetime]'2031-09-09'
[decimal]$revolverFeeRate = '.00175'
[decimal]$undrawnRevolver = 1500
[decimal]$sdssAmortization = 10
[decimal]$sdssTotal = 659 - 10 - 536
[decimal]$compareShift = '.05'
[decimal]$comparisonTolerance = '.00000001'
[decimal]$probabilityTolerance = '.000000001'

function Add-Amounts($items) {
    [decimal]$answer = 0
    foreach ($amount in $items) { $answer += $amount }
    return $answer
}

function Compound-Divisor([decimal]$interest, [int]$term) {
    [decimal]$amount = 1
    for ($i = 0; $i -lt $term; $i++) { $amount *= 1+$interest }
    return $amount
}

function Close([decimal]$a, [decimal]$b, [string]$label) {
    if ([math]::Abs($a-$b) -gt $comparisonTolerance) { throw "$label mismatch: $a vs $b" }
}

function Cents([decimal]$x) { return [math]::Round($x,2,[MidpointRounding]::AwayFromZero) }

if ([decimal]121/(Compound-Divisor ([decimal]'.10') 2) -ne [decimal]100) { throw 'Discount control failed.' }
if ($last.SaleReceivable+$sdssAmortization -ne $sdssTotal) { throw 'SDSS consideration control failed.' }
if ($rate -ne [decimal]'.0955') { throw 'Source rate control failed.' }

$stub = [decimal]($date-$quarter0).TotalDays / ($quarter1-$quarter0).Days
$initialWeights = [decimal[]]@((1-$stub),1,1,1,([decimal]($date.AddYears(1)-$fy28q2Start).Days/($fy28q2End-$fy28q2Start).Days))
$closedOctoberTrade = $last.AR + $last.Inventory + $last.OtherCurrent - $last.STInvest - $last.SaleReceivableCurrent - $last.AP - $last.Accruals - $last.CustomerLiabilities
$closeQ2Trade = $q2Balances.AR + $q2Balances.Inventory + $q2Balances.OtherCA - $q2Balances.AP - $q2Balances.Accruals - $q2Balances.Customer
$octCurrentNetTax = $last.TaxPayable - $last.TaxReceivable
$octWC = $closedOctoberTrade + $minimumOpeningCash - $octCurrentNetTax
$openingWC = $octWC + ($closeQ2Trade-$closedOctoberTrade+$octCurrentNetTax-$q2Balances.TaxNet)*$stub
$taxableQ2 = (Add-Amounts $q2Sales)*$q2GAAPGrossMargin-$q2GAAPOpEx+$q2NormalizedInterestCash
$octLiquid = $last.Cash + $last.STInvest
$octOtherLongAssets = $last.Goodwill+$last.DTA+$last.OtherNonCurrent+$last.SaleReceivableCurrent-$last.SaleReceivable
$octOtherLongLiabilities = $last.DTL+$last.OtherLiabilities
$operatingCapitalInFiling = $octWC+$last.PPE+$last.JV+$octOtherLongAssets-$octOtherLongLiabilities
Close $operatingCapitalInFiling ($last.BookEquity+$minimumOpeningCash-$octLiquid-$last.Nanya-$last.SaleReceivable) 'Filed opening operating capital'
$fundedShareOfCapital = $last.Debt / $operatingCapitalInFiling
$originalLiquidAtValuation = $octLiquid-$stubBuybacks-($openingWC-$octWC) + $stub*($taxableQ2*(1-$q2Tax)+$q2DA+$q2Sbc-$q2Capex-$q2JVNet-$q2VestingTaxCash)
$estimatedPlant = $last.PPE+($q2Capex-$q2DA)*$stub
$estimatedVenture = $last.JV+$q2JVNet*$stub
$otherNetAssets = $octOtherLongAssets-$octOtherLongLiabilities
$dailyAvailabilityCost = (Add-Amounts $extensionPayments.Values) / ($extensionEnds-$extensionExecuted).Days
$stubAvailabilityCost = ($date-$quarter0).Days*$dailyAvailabilityCost
$octAvailabilityBook = $extensionPayments['2026-04-15']-($quarter0-$extensionExecuted).Days*$dailyAvailabilityCost
$novAvailabilityBook = $octAvailabilityBook-$stubAvailabilityCost
$nanyaAfterTax = $last.Nanya - ($last.Nanya-$last.NanyaBasis)*$statutoryTax

function NonOperatingAssets([decimal]$discount, [int]$version) {
    [decimal]$balance = $originalLiquidAtValuation-$minimumOpeningCash
    if ($version -ge 2) { $balance += $stubAvailabilityCost }
    $balance += $nanyaAfterTax/(Compound-Divisor $discount 3)
    [decimal]$installment = $last.SaleInstallment
    if ($version -ge 4) { $installment = $sdssTotal/3 }
    foreach ($y in 1..3) { $balance += $installment/(Compound-Divisor $discount $y) }
    return $balance
}

# Retain years and market drivers independently of the funding and asset passes.
$markets = @{}
foreach ($id in $scenarios.Keys) {
    $case = $scenarios[$id]
    $conventionalId = $id
    if ($id -eq 'C') { $conventionalId = 'B' }
    $conventional = $scenarios[$conventionalId]
    [decimal[]]$sales = $q2Sales.Clone()
    foreach ($m in 0..2) { $sales[$m] *= $initialWeights[0] }
    $inputGrossCosts = (Add-Amounts $q2Sales)*(1-$q2GAAPGrossMargin)*$initialWeights[0]
    $research = $q2RAndD*$initialWeights[0]
    $overhead = ($q2GAAPOpEx-$q2RAndD)*$initialWeights[0]
    foreach ($j in 0..3) {
        $q = $quarterPaths[$conventionalId][$j]
        $weight = $initialWeights[$j+1]
        foreach ($m in 0..2) { $sales[$m] += $q[$m]*$weight }
        $inputGrossCosts += (Add-Amounts $q[0..2])*(1-$q[3])*$weight
        $research += $q[4]*$weight
        $overhead += $q[5]*$weight
    }
    $startingSales = Add-Amounts $sales
    $fixed = $inputGrossCosts*$fixedCostShare
    $fixedOverhead = $overhead*$sgAndAFixedShare
    $overheadPerDollar = ($overhead-$fixedOverhead)/$startingSales
    [decimal[]]$variable = @(0,0,0)
    foreach ($m in 0..2) { $variable[$m] = ($inputGrossCosts-$fixed)*$costMix[$m] }
    $markets[$id] = @(for ($i = 0; $i -lt 10; $i++) {
        $cogs = $inputGrossCosts
        if ($i -gt 0) {
            $j = $i-1
            foreach ($m in 0..2) {
                $sales[$m] = $sales[$m]*$conventional.Bits[$m][$j]*$conventional.Prices[$m][$j]
                $variable[$m] = $variable[$m]*$conventional.Bits[$m][$j]*$conventional.UnitCost[$m][$j]
            }
            $fixed *= $conventional.Fixed[$j]
            $fixedOverhead *= $sgAndAFixedFactor
            $research *= $conventional.RD[$j]
            $cogs = (Add-Amounts $variable)+$fixed+$conventional.GrossAdjust[$j]
        }
        $revenue = Add-Amounts $sales
        $operatingExpenses = $research+$fixedOverhead+$overheadPerDollar*$revenue
        if ($id -eq 'D' -and $i -gt 0) { $operatingExpenses += $case.ExtraRD[$i-1] }
        if ($id -eq 'C') {
            $hbf = $case.HbfStacks[$i]*$case.HbfPrice[$i]
            $displaced = $hbf*$case.Cannibalization
            $cogs += $hbf*(1-$case.HbfMargin[$i])-$displaced*$variable[0]/$sales[0]
            $operatingExpenses += $case.HbfRD[$i]+$hbf*$case.HbfSGA
            $revenue += $hbf-$displaced
        }
        [pscustomobject]@{ Revenue=$revenue; Cost=$cogs; Opex=$operatingExpenses; EBIT=$revenue-$cogs-$operatingExpenses }
    })
}

function RecurringWorkingCapital($case, [decimal]$sales, [decimal]$cost, [decimal]$customer, [decimal]$minimumCash) {
    return $sales*($case.AR+[decimal]'.010'-$customer-[decimal]'.019')+$cost*($case.Inv-$case.AP)+$minimumCash
}

function AvailabilityPeriod([datetime]$lo, [datetime]$hi) {
    if ($lo -ge $extensionEnds) { return [decimal]0 }
    [decimal]$payments = 0
    foreach ($item in $extensionPayments.GetEnumerator()) {
        $when = [datetime]$item.Key
        if ($lo -lt $when -and $when -le $hi) { $payments += $item.Value }
    }
    $expiry = $hi
    if ($expiry -gt $extensionEnds) { $expiry = $extensionEnds }
    return $payments-($expiry-$lo).Days*$dailyAvailabilityCost
}

function Review-Case([string]$id,[int]$version,[decimal]$discount,[bool]$freeze,[decimal]$funding) {
    $case = $scenarios[$id]
    $path = $markets[$id]
    $growth = $case.Growth
    $baseReturn = $case.Return
    if ($id -eq 'C' -and $version -ge 1) { $baseReturn = $rate }
    $terminalReturn = $baseReturn
    if ($baseReturn -eq $rate) { $terminalReturn = $discount }
    $terminalDriver = $path[9]
    $yearTenCash = [math]::Max($minimumLaterCash,$terminalDriver.Revenue*$cashRevenueRatio)
    $steadyWC = RecurringWorkingCapital $case $terminalDriver.Revenue $terminalDriver.Cost $case.Customer[9] $yearTenCash
    $periodElevenReinvestmentRatio = $growth/$baseReturn*$terminalDriver.EBIT*(1-$terminalTax)/$terminalDriver.Revenue
    $otherRatioAtMaturity = $periodElevenReinvestmentRatio-($case.Cap[9]-$case.DA[9])-$steadyWC*$growth/($terminalDriver.Revenue*(1+$growth))

    $oldWC = $openingWC
    $ppAndE = $estimatedPlant
    $venture = $estimatedVenture
    $debt = $last.Debt
    $equity = $oldWC+$ppAndE+$venture+$otherNetAssets-$debt
    [decimal]$fixedNetAssets = $otherNetAssets
    [decimal]$availabilityBook = 0
    if ($version -ge 2) {
        $fixedNetAssets -= $octAvailabilityBook
        $availabilityBook = $novAvailabilityBook
        $equity -= $stubAvailabilityCost
    }
    [decimal]$pv = 0
    $p1Driver = $path[0]
    $p1Cash = [math]::Max($minimumLaterCash,$p1Driver.Revenue*$cashRevenueRatio)
    $rows = @(for ($i = 0; $i -lt 10; $i++) {
        $p = $path[$i]
        $basis = $i
        $cost = $p.Cost
        $ebit = $p.EBIT
        $cash = [math]::Max($minimumLaterCash,$p.Revenue*$cashRevenueRatio)
        if ($freeze) {
            $basis = 0
            $scale = $p.Revenue/$p1Driver.Revenue
            $cost = $p1Driver.Cost*$scale
            $ebit = $p1Driver.EBIT*$scale
            $cash = $p1Cash*$scale
        }
        $wc = (RecurringWorkingCapital $case $p.Revenue $cost $case.Customer[$basis] $cash)-$netLegacyTaxPayables[$i]
        $deltaWC = $wc-$oldWC
        $oldWC = $wc
        $plantInvestment = ($case.Cap[$basis]-$case.DA[$basis]) * $p.Revenue
        [decimal]$bridgeWeight = @(0,0,0,0,0,0,0,$otherCapFadeP8,$otherCapFadeP9,1)[$i]
        $ventureInvestment = $p.Revenue * ($otherRatioAtMaturity*$bridgeWeight+$case.Other[$i]*(1-$bridgeWeight))
        [decimal]$availabilityNet = 0
        if ($version -ge 2) { $availabilityNet = AvailabilityPeriod $date.AddYears($i) $date.AddYears($i+1) }
        $availabilityBook += $availabilityNet
        $netInvestment = $deltaWC+$plantInvestment+$ventureInvestment+$availabilityNet
        $newLoans = [math]::Max(-$debt,$funding*$netInvestment)
        [decimal]$commitmentFee = 0
        if ($version -ge 3 -and $date.AddYears($i) -lt $revolverEnds) {
            $stopFee = $date.AddYears($i+1)
            if ($stopFee -gt $revolverEnds) { $stopFee = $revolverEnds }
            $commitmentFee = ($stopFee-$date.AddYears($i)).Days/([decimal]360)*[math]::Max([decimal]0,$undrawnRevolver-$debt)*$revolverFeeRate
        }
        $pretax = $ebit-$debt*$interestOnDebt-$commitmentFee
        $debt += $newLoans
        [decimal]$availableCredit = @($cashTaxCredit1,$cashTaxCredit2,0,0,0,0,0,0,0,0)[$i]
        $ni = $pretax-[math]::Max([decimal]0,$pretax*$taxRates[$i]-$availableCredit)
        $owner = $ni-$netInvestment+$newLoans
        $ppAndE += $plantInvestment
        $venture += $ventureInvestment
        $equity += $ni-$owner
        $closingNetAssets = $wc+$ppAndE+$venture+$fixedNetAssets+$availabilityBook-$debt
        Close $closingNetAssets $equity "$id P$($i+1) balance"
        $pv += $owner/(Compound-Divisor $discount ($i+1))
        [pscustomobject]@{ EBIT=$ebit; Revenue=$p.Revenue; Cash=$owner; Investment=$netInvestment; Date=$date.AddYears($i+1) }
    })
    Close $availabilityBook 0 "$id Kioxia balance at maturity"
    $terminalEbit = $rows[9].EBIT*(1+$growth)
    $nopat = $terminalEbit*(1-$terminalTax)
    $requirement = $growth/$terminalReturn*$nopat
    $terminalOwners = $nopat - $debt*$interestOnDebt*(1-$terminalTax) - (1-$funding)*$requirement
    $endValue = $terminalOwners/($discount-$growth)
    $endValuePV = $endValue/(Compound-Divisor $discount 10)
    $raw = ($pv+$endValuePV+(NonOperatingAssets $discount $version))/$shares
    return [pscustomobject]@{ ID=$id; Value=[math]::Max([decimal]0,$raw); Raw=$raw; ExplicitPV=$pv; TerminalPV=$endValuePV; Terminal=$endValue
        Nopat11=$nopat; Investment11=$requirement; Owner11=$terminalOwners; P1=$rows[0]; P10=$rows[9] }
}

# Previous documents are used only as expected results and provenance.
$refutePath = Join-Path $PSScriptRoot '..\04-refute.md'
$comparePath = Join-Path $PSScriptRoot '..\05-compare.md'
$refuteText = Get-Content -LiteralPath $refutePath -Raw -Encoding UTF8
$compareText = Get-Content -LiteralPath $comparePath -Raw -Encoding UTF8

function Read-OutcomeTable([string]$report) {
    $section = [regex]::Match($report, '(?ms)^## Outcome table\s*\r?\n(.*?)(?=^## |\z)').Groups[1].Value
    $rows = @([regex]::Matches($section, '(?m)^\| ([A-E]) \| ([^|]+?) \| ([.0-9]+) \| \$([.0-9]+) \|') | ForEach-Object {
        [pscustomobject]@{ ID=$_.Groups[1].Value; Name=$_.Groups[2].Value; Probability=[decimal]$_.Groups[3].Value; Value=[decimal]$_.Groups[4].Value }
    })
    if ($rows.Count -ne 5 -or ($rows.ID | Select-Object -Unique).Count -ne 5) { throw 'Invalid outcome table.' }
    return $rows
}

function Read-Log([string]$report) {
    $section = [regex]::Match($report, '(?ms)^## Change log\s*\r?\n(.*?)(?=^## |\z)').Groups[1].Value
    return @([regex]::Matches($section, '(?m)^\| ([RC][0-9]+) \| ([A-E]) \| ([.0-9]+) . ([.0-9]+) \| \$([.0-9]+) . \$([.0-9]+) \|') | ForEach-Object {
        [pscustomobject]@{ Finding=$_.Groups[1].Value; ID=$_.Groups[2].Value; BeforeP=[decimal]$_.Groups[3].Value; AfterP=[decimal]$_.Groups[4].Value
            BeforeValue=[decimal]$_.Groups[5].Value; AfterValue=[decimal]$_.Groups[6].Value }
    })
}

$beforeRows = @(Read-OutcomeTable $refuteText)
$finalRows = @(Read-OutcomeTable $compareText)
$oldLog = @(Read-Log $refuteText)
$newLog = @(Read-Log $compareText)
$versions = @{}
$crossChecks = @{}
$recoveryRaw = ((Add-Amounts $distressAssets.Values)-(Add-Amounts $distressClaims.Values))/(Compound-Divisor $rate $distressYear)/$shares
$recoveryValue = [math]::Max([decimal]0,$recoveryRaw)
$withoutRescue = ((Add-Amounts $distressAssets.Values)-(Add-Amounts $distressClaims.Values)+$distressClaims.SecuredRescueDraw)/(Compound-Divisor $rate $distressYear)/$shares
foreach ($id in $scenarios.Keys) {
    $versions[$id] = @(foreach ($version in 0..4) { Review-Case $id $version $rate $false $fundedShareOfCapital })
    $before = $beforeRows | Where-Object ID -eq $id
    $observed = $finalRows | Where-Object ID -eq $id
    $recomputed = $versions[$id][4]
    if ((Cents $recomputed.Value) -ne $before.Value -or $before.Value -ne $observed.Value) { throw "$id prior valuation discrepancy." }
    $low = Review-Case $id 4 ($rate-[decimal]'.01') $false $fundedShareOfCapital
    $high = Review-Case $id 4 ($rate+[decimal]'.01') $false $fundedShareOfCapital
    $noDebt = Review-Case $id 4 $rate $false 0
    $preFade = Review-Case $id 4 $rate $true $fundedShareOfCapital
    $crossChecks[$id] = @((Cents $low.Value),(Cents $high.Value),(Cents $noDebt.Value),(Cents $preFade.Value))
    [pscustomobject]@{ Record='Valuation'; ID=$id; Refute=$before.Value; Compare=$observed.Value; Recomputed=$recomputed.Value
        ExplicitPV=$recomputed.ExplicitPV; TerminalPV=$recomputed.TerminalPV; R1before=$versions[$id][0].Investment11; R1after=$recomputed.Investment11
        P1Revenue=$recomputed.P1.Revenue; P1End=$recomputed.P1.Date; P10End=$recomputed.P10.Date }
}
if ((Cents $withoutRescue) -ne [decimal]'.06' -or $recoveryValue -ne 0) { throw 'Distress values fail.' }
$crossChecks.E = @([decimal]0,[decimal]0,(Cents $withoutRescue),[decimal]0)
[pscustomobject]@{ Record='Recovery'; Raw=$recoveryRaw; Base=$recoveryValue; NoNewBorrowing=$withoutRescue }

function Check-Sensitivities([string]$report, $ids) {
    $section = [regex]::Match($report, '(?ms)^## Sensitivities\s*\r?\n(.*?)(?=^## |\z)').Groups[1].Value
    foreach ($id in $ids) {
        $row = [regex]::Match($section, "(?m)^\| $id \| (.*)\|").Groups[1].Value
        $found = @([regex]::Matches($row, '\$([.0-9]+)') | ForEach-Object { [decimal]$_.Groups[1].Value })
        if ($found.Count -ne 4) { throw 'Sensitivity row not found.' }
        foreach ($i in 0..3) { Close $found[$i] $crossChecks[$id][$i] "$id sensitivity $i" }
    }
}
Check-Sensitivities $refuteText $crossChecks.Keys
Check-Sensitivities $compareText @('A','B','C')

$requiredRefute = [ordered]@{ R1=@('C'); R2=@('A','B','C','D'); R3=@('A','B','C','D'); R4=@('A','B','C','D') }
if ($oldLog.Count -ne 13 -or $newLog.Count -ne 3) { throw 'Unexpected count of earlier change rows.' }
[decimal[]]$effects = @(0,0,0,0)
foreach ($f in $requiredRefute.GetEnumerator()) {
    $to = [int]$f.Key.Substring(1)
    foreach ($id in $f.Value) {
        $log = @($oldLog | Where-Object { $_.Finding -eq $f.Key -and $_.ID -eq $id })
        $p = $scenarios[$id].Probability
        $old = $versions[$id][$to-1].Value
        $new = $versions[$id][$to].Value
        if ($log.Count -ne 1 -or $log[0].BeforeP -ne $p -or $log[0].AfterP -ne $p -or $log[0].BeforeValue -ne (Cents $old) -or $log[0].AfterValue -ne (Cents $new)) { throw 'Refute log arithmetic fails.' }
        $effects[$to-1] += $p*($new-$old)
    }
}

[decimal]$probTotal = 0
[decimal]$preciseCompare = 0
[decimal]$displayTotal = 0
[decimal]$preciseRefute = 0
foreach ($row in $finalRows) {
    $id = $row.ID
    $p = $distressProbability
    $expectedName = 'Financial Restructuring'
    $value = $recoveryValue
    if ($id -ne 'E') { $p=$scenarios[$id].Probability; $expectedName=$scenarios[$id].Name; $value=$versions[$id][4].Value }
    $shift = [decimal]0
    if ($id -eq 'A') { $shift = -$compareShift }
    if ($id -eq 'B') { $shift = $compareShift }
    if ($row.Name -cne $expectedName -or $row.Value -ne (Cents $value) -or $row.Probability -ne ($p+$shift)) { throw "Invalid outcome row: $id" }
    if ($row.Probability -ge [decimal]'.10' -and $row.Probability % [decimal]'.05' -ne 0) { throw "Invalid probability step: $id" }
    if ($row.Probability % [decimal]'.01' -ne 0) { throw "Invalid probability precision: $id" }
    if ($id -in @('A','B','C')) {
        $kind = 'C1'
        if ($id -eq 'C') { $kind = 'C2' }
        $log = @($newLog | Where-Object { $_.Finding -eq $kind -and $_.ID -eq $id })
        if ($log.Count -ne 1 -or $log[0].BeforeP -ne $p -or $log[0].AfterP -ne $row.Probability -or $log[0].BeforeValue -ne $row.Value -or $log[0].AfterValue -ne $row.Value) { throw 'Compare log arithmetic fails.' }
    }
    $probTotal += $row.Probability
    $displayTotal += $row.Probability*$row.Value
    $preciseCompare += $row.Probability*$value
    $preciseRefute += $p*$value
}
if ([math]::Abs($probTotal-1) -gt $probabilityTolerance) { throw 'Probability sum fails.' }

function Check-AppliedEffect([string]$report,[string]$finding,[decimal]$recalculated) {
    $prefix = '(?m)^\| '+[regex]::Escape($finding)+' \| [^|]+ \| [^\r\n]+? \| (?:Confirmed(?:, applied)?|Partly confirmed, applied) \| ([+\u2212-]?)\$([.0-9]+) \|'
    $found = [regex]::Match($report,$prefix)
    if (-not $found.Success) { throw "Applied finding row not found: $finding" }
    [decimal]$printed = $found.Groups[2].Value
    if ($found.Groups[1].Value -in @(([string][char]0x2212),'-')) { $printed = -$printed }
    Close $printed ([math]::Round($recalculated,4)) "$finding signed effect"
}
foreach ($i in 0..3) { Check-AppliedEffect $refuteText ('R'+($i+1)) $effects[$i] }
Check-AppliedEffect $refuteText 'R5' 0
Check-AppliedEffect $compareText 'C1' ($preciseCompare-$preciseRefute)
Check-AppliedEffect $compareText 'C2' 0

$jsonObjects = @(foreach ($row in $finalRows) {
    $jsonName = $row.Name | ConvertTo-Json -Compress
    '  {"name": '+$jsonName+', "probability": '+$row.Probability.ToString('0.00',$invariant)+', "fair_value": '+$row.Value.ToString('0.00',$invariant)+'}'
})
$json = "[`n"+($jsonObjects -join ",`n")+"`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $finalRows.Count) { throw 'JSON count mismatch.' }
[decimal]$jsonWeighted = 0
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $p = $parsed[$i]
    $row = $finalRows[$i]
    if (($p.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or $p.name -cne $row.Name -or [decimal]$p.probability -ne $row.Probability -or [decimal]$p.fair_value -ne $row.Value) { throw 'JSON field or value discrepancy.' }
    $jsonWeighted += [decimal]$p.probability*[decimal]$p.fair_value
}
Close $jsonWeighted $displayTotal 'JSON weighted value'

[pscustomobject]@{ Record='Opening'; Rate=$rate; Shares=$shares; ReportedCapital=$operatingCapitalInFiling; BorrowingShare=$fundedShareOfCapital
    StubCapacityAmortization=$stubAvailabilityCost; CorrectedOperatingCapital=$openingWC+$estimatedPlant+$estimatedVenture+$otherNetAssets-$stubAvailabilityCost
    CorrectedExcess=NonOperatingAssets $rate 4; ElapsedDays=($date-$quarter0).Days; ForwardDays=($quarter1-$date).Days; NextQ2Days=($date.AddYears(1)-$fy28q2Start).Days }
[pscustomobject]@{ Record='Effects'; R1=$effects[0]; R2=$effects[1]; R3=$effects[2]; R4=$effects[3]; R5=[decimal]0; C1=$preciseCompare-$preciseRefute; C2=[decimal]0 }
[pscustomobject]@{ Record='Weighted'; Probability=$probTotal; RefuteUnrounded=$preciseRefute; CompareUnrounded=$preciseCompare
    FromPrintedRows=$displayTotal; FromJson=$jsonWeighted; ReportedFairValue=Cents $displayTotal; DisplayDifference=(Cents $displayTotal)-(Cents $preciseCompare) }
$json
