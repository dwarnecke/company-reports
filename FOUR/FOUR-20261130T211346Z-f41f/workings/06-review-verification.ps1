$ErrorActionPreference = 'Stop'

# Filed contractual and reporting inputs in USD millions.
$reviewFacts = @{
    Treasury=.0493d; ERP=.0441d; FaceNote=633d; Coupon=.005d; CashTax=.26d
    LegacyAtSeptember=2586d; LegacyAfter2030=1710d
    FiledLegacy=@(57d,223d,208d,197d,191d); LegacyStep=5d
    Q4RevenueLow=625d; Q4RevenueHigh=640d; TerminalYears=600
}
$reviewRate = $reviewFacts.Treasury+$reviewFacts.ERP
$couponPayments = 2d*($reviewFacts.FaceNote*$reviewFacts.Coupon/2d)
$refutePath = Join-Path $PSScriptRoot '..\04-refute.md'
$comparePath = Join-Path $PSScriptRoot '..\05-compare.md'
$weighPath = Join-Path $PSScriptRoot '..\02-weigh.md'
$refute = Get-Content -LiteralPath $refutePath -Encoding utf8
$compare = Get-Content -LiteralPath $comparePath -Encoding utf8
$weigh = Get-Content -LiteralPath $weighPath -Encoding utf8

# Rerun the original operating drivers, without loading the Refute or Compare implementation.
$null = . "$PSScriptRoot\03-model-dcf.ps1"
$culture = [Globalization.CultureInfo]::InvariantCulture
function Assert-Close([decimal]$observed,[decimal]$expected,[string]$label,[decimal]$tolerance=.000001d) {
    if ([Math]::Abs($observed-$expected) -gt $tolerance) {
        throw "$label failed. Computed $observed, expected $expected."
    }
}
function Publish($fields) {
    ($fields | ForEach-Object {
        if ($_ -is [decimal]) { $_.ToString('0.000000',[Globalization.CultureInfo]::InvariantCulture) } else { $_ }
    }) -join '|'
}
function At-Cent([decimal]$amount) { return [decimal]::Round($amount,2) }

Assert-Close (121d/(1.10d*1.10d)) 100d 'Known calculation'
Assert-Close $reviewRate $baseRate 'Equity rate' 0d
Assert-Close $couponPayments 3.165d 'Contractual payments' 0d
$filedLegacy = $reviewFacts.LegacyAfter2030
foreach ($item in $reviewFacts.FiledLegacy) { $filedLegacy += $item }
Assert-Close $filedLegacy $reviewFacts.LegacyAtSeptember 'Filed legacy balance' 0d
Assert-Close $shares (74.943944d+2.897424d+10.253296d*1.2224d) 'Share bridge'
Assert-Close $L (5539d/6315d) 'Debt share'
Assert-Close $excess (1242d+2d*130d/3d-10.253296d*1.5d-143d-633d-250d+8d) 'Cash bridge'
if ($q4Net -lt $reviewFacts.Q4RevenueLow -or $q4Net -gt $reviewFacts.Q4RevenueHigh) { throw 'P1 stub outside guidance.' }

function Review-Advance([decimal]$investment,[decimal]$debt,[decimal]$creditProfit,[decimal]$limit,[bool]$noNew) {
    $desired = $investment*$L
    $available = $limit*$creditProfit+$bs.OperatingCash-$debt
    if ($desired -lt 0d) { return [Math]::Max($desired,-$debt) }
    if ($noNew -or $available -le 0d) { return 0d }
    return [Math]::Min([Math]::Min($desired,$available),$drawLimit)
}

function Review-Case($case,[decimal]$discount,[bool]$noNew,[bool]$hold,[int]$revision,[int]$years) {
    $forecast = Get-Scenario $case $discount $noNew $hold
    $legacyRemaining = $reviewFacts.LegacyAtSeptember - $reviewFacts.FiledLegacy[0]*2d/3d
    $explicitPV = 0d
    $factor = 1d
    $openingPrincipal = $openingDebt
    $commonCapital = $openingCommonBook
    $remainingNOL = $usableOpeningNOL
    $debtCashRate = $ordinaryDebtRate
    foreach ($year in $forecast.Rows) {
        if ($year.Year -ge $refiYear) { $debtCashRate = $case.Refi }
        $charge = $openingPrincipal*$debtCashRate
        if ($revision -ge 4 -and $year.Year -eq 1) { $charge += $couponPayments }
        $booklessIncome = $year.EBIT-$charge
        $taxable = $booklessIncome+$legacyAmortNotDeductible*$year.LegacyDA
        $lossApplied = [Math]::Min($remainingNOL,[Math]::Min($annualNOLCap,[Math]::Max(0d,$taxable)*$domesticTaxableShare*.8d))
        $remainingNOL -= $lossApplied
        $taxPaid = [Math]::Max(0d,$taxable*$taxRate-$lossApplied*$federalTax)
        $commonEarnings = $booklessIncome-$taxPaid-$year.Minority-$year.Preferred
        $investment = $year.Capex+$year.WC+$year.Other-$year.DA
        $newDebt = Review-Advance $investment $openingPrincipal ($year.EBIT+$year.DA+$year.SBC) $case.Leverage $noNew
        $claimsPaid = $traPayments[$year.Year-1]+$legacyPayments[$year.Year-1]
        if ($year.Year -eq 3) { $claimsPaid += $case.Earnout }
        $cashToOwners = $commonEarnings-$investment+$newDebt-$claimsPaid
        $openingPrincipal += $newDebt
        $commonCapital += $commonEarnings-$cashToOwners
        if ($year.Year -eq 2) { $commonCapital += $bs.PreferredBook }
        $operatingCapital = $year.WCClosing+$year.Core+$year.Intangibles+$year.Goodwill+$bs.OperatingCash+$netOtherOperating
        $sources = $openingPrincipal+$commonCapital+$year.Claims+$year.PreferredBook+$bs.MinorityBook
        Assert-Close $operatingCapital $sources "P$($year.Year) funding"
        if ($revision -lt 4) { Assert-Close $cashToOwners $year.OCF "P$($year.Year) original cash flow" }
        $legacyRemaining -= $year.LegacyDA
        $factor *= 1d+$discount
        $explicitPV += $cashToOwners/$factor
    }
    $yearOne = $forecast.Rows[0]
    Assert-Close $yearOne.Revenue ($q4Net/3d+$q4.ParamountDecember+$yearOne.FiscalRevenue*11d/12d) 'P1 date bridge'
    Assert-Close $legacyRemaining 658.75d 'Unexhausted P10 legacy'

    $terminalR = $discount
    if ($revision -lt 2 -and $case.HasMoat) { $terminalR = $baseReturnWithMoat }
    $last = $forecast.Rows[-1]
    $growthFactor = 1d+$case.G
    $oldAmortization = $last.LegacyDA*$growthFactor
    if ($revision -ge 3) {
        $oldAmortization = $acquiredCalendar[-1]-$reviewFacts.LegacyStep*11d/12d
    }
    $initialLegacy = $oldAmortization
    $ebit = $last.EBIT*$growthFactor
    $lenderProfit = ($last.EBIT+$last.DA+$last.SBC)*$growthFactor
    $minority = $last.Minority*$growthFactor
    $startingDebt = $openingPrincipal
    $afterTaxRate = $case.Refi*(1d-$reviewFacts.CashTax)
    $pvOpeningDebt = 0d
    $pvOperations = 0d
    $pvDirect = 0d
    $tailFactor = 1d
    $firstDraw = 0
    $exhaustion = 0
    $terminalAtP10 = 0d
    for ($period=11;$period -le 10+$years;$period++) {
        $legacyCharge = $oldAmortization
        if ($revision -ge 3) {
            $legacyCharge = [Math]::Min($legacyRemaining,[Math]::Max(0d,$oldAmortization))
            $legacyRemaining -= $legacyCharge
            $oldAmortization -= $reviewFacts.LegacyStep
            if ($legacyRemaining -eq 0d -and $exhaustion -eq 0) { $exhaustion = $period }
        } else {
            $oldAmortization *= $growthFactor
        }
        $cashTaxBeforeInterest = ($ebit+$legacyCharge*$legacyAmortNotDeductible)*$reviewFacts.CashTax
        $nopat = $ebit-$cashTaxBeforeInterest
        if ($cashTaxBeforeInterest -le ($openingPrincipal*$case.Refi*$reviewFacts.CashTax)) {
            throw 'Terminal tax shield requires a positive taxable base.'
        }
        $investment = $nopat*$case.G/$terminalR
        $advance = Review-Advance $investment $openingPrincipal $lenderProfit $case.Leverage $noNew
        $beforeFinance = $nopat-$minority-$investment
        $owner = $beforeFinance-$afterTaxRate*$openingPrincipal+$advance
        if ($period -eq 11) {
            $firstInvestment = $investment
            $firstNopat = $nopat
            $firstOwner = $owner
            $firstAdvance = $advance
            if ($revision -eq 0) { $terminalAtP10 = $owner/($discount-$case.G); break }
        }
        if ($advance -gt 0d -and $firstDraw -eq 0) { $firstDraw = $period }
        $tailFactor /= 1d+$discount
        $pvOpeningDebt += $openingPrincipal*$tailFactor
        $pvOperations += $beforeFinance*$tailFactor
        $pvDirect += $owner*$tailFactor
        $openingPrincipal += $advance
        $ebit *= $growthFactor
        $lenderProfit *= $growthFactor
        $minority *= $growthFactor
    }
    if ($revision -gt 0) {
        # PV of principal changes equals the PV of opening debt times the discount
        # rate, less initial principal, plus the discounted final principal.
        $terminalAtP10 = $pvOperations+($discount-$afterTaxRate)*$pvOpeningDebt-$startingDebt+$openingPrincipal*$tailFactor
        Assert-Close $terminalAtP10 $pvDirect 'Terminal debt present-value identity'
    }
    $pvTerminal = $terminalAtP10/$factor
    $price = [Math]::Max(0d,($explicitPV+$pvTerminal+$excess)/$shares)
    if ($revision -eq 0) { Assert-Close $price $forecast.Price 'Starting price' }
    return [pscustomobject]@{
        Price=$price; ExplicitPV=$explicitPV; TerminalPV=$pvTerminal; Nopat=$firstNopat
        Investment=$firstInvestment; Owner=$firstOwner; Advance=$firstAdvance; FirstDraw=$firstDraw
        Exhaustion=$exhaustion; TerminalLegacy=$initialLegacy
    }
}

$estate = ($openingIntangibles+$openingGoodwill)*$recovery.IntangibleRecovery+$openingCore*$recovery.TangibleRecovery+
    $bs.OperatingCash+$bs.Receivables*$recovery.ReceivablesRecovery+$bs.Prepaids*$recovery.OtherCurrentRecovery+
    ($bs.OtherNoncurrentAssets-$bs.Securities)*$recovery.OtherNoncurrentRecovery+$bs.SettlementAssets-$bs.SettlementLiabilities-
    ($bs.Payables+$bs.Accruals-$bs.AccruedPreferred-$bs.CurrentLegacyEarnout)-$bs.LeaseDebt+$bs.ROUAssets
$estateClaims = $openingDebt+$openingClaims+$preferredShares*100d+$bs.MinorityBook+$recovery.ProfessionalCost+4d*$quarterlyPreferredDividend
$eUnflooredBefore = ($estate+$excess-$estateClaims)/((1d+$reviewRate)*$shares)
$eUnfloored = ($estate+$excess-$estateClaims-$couponPayments)/((1d+$reviewRate)*$shares)
$eReviewed = [Math]::Max(0d,$eUnfloored)
Assert-Close (At-Cent $eUnflooredBefore) (-18.32d) 'Old unfloored recovery' 0d
Assert-Close (At-Cent $eUnfloored) (-18.35d) 'New unfloored recovery' 0d
Publish @('RECOVERY',$estate,$estateClaims,$eUnflooredBefore,$eUnfloored,$eReviewed)

$revisions = @{}
$weightedPrevious = 0d
$findingNames = @('Model','R1','R2','R3','R5')
$findingEffects = @(0d,-.3756d,-1.3496d,1.2727d,-.0225d)
foreach ($step in 0..4) {
    $weightedReview = $eOdds*$eReviewed
    foreach ($id in $cases.Keys) {
        $checked = Review-Case $cases[$id] $reviewRate $false $false $step $reviewFacts.TerminalYears
        $revisions["$step-$id"] = $checked
        $weightedReview += $cases[$id].Odds*$checked.Price
        Publish @('CASE',$findingNames[$step],$id,$checked.Price,$checked.ExplicitPV,$checked.TerminalPV,
            $checked.Nopat,$checked.Investment,$checked.Advance,$checked.Owner,$checked.FirstDraw,$checked.Exhaustion)
    }
    if ($step -gt 0) {
        $effect = $weightedReview-$weightedPrevious
        Assert-Close ([decimal]::Round($effect,4)) $findingEffects[$step] $findingNames[$step] 0d
        Publish @('EFFECT',$findingNames[$step],$effect)
    }
    $weightedPrevious = $weightedReview
}

$heldB = Get-Scenario $cases['B'] $reviewRate $false $true
$heldEnd = $heldB.Rows[-1]
$fixedWC = $heldEnd.Revenue*$cases['B'].G*$heldB.P5.WcRatio
$priorWC = $heldEnd.Revenue*$cases['B'].G*$heldEnd.WcRatio
$fixedOther = $heldB.RsOther+$priorWC-$fixedWC
Assert-Close ($heldB.RsCapex-$heldB.RsDA+$fixedWC+$fixedOther) $heldB.TI 'R4 terminal component tie'
Publish @('EFFECT','R4',0d,($fixedWC-$priorWC))

$outcomePattern = '^\| ([A-E]) \| ([^|]+?) \| (0\.\d+) \| \$([\d.]+) \|$'
$found = [ordered]@{}
foreach ($line in $compare) {
    if ($line -match $outcomePattern) {
        $id,$name,$probability,$value = $Matches[1],$Matches[2],[decimal]$Matches[3],[decimal]$Matches[4]
        if ($found.Contains($id)) { throw "Duplicate outcome $id." }
        $found[$id] = [pscustomobject]@{ name=$name; probability=$probability; fair_value=$value }
        if (-not ($refute -contains $line)) { throw "Refute and Compare table differ for $id." }
        $weighRow = $weigh | Where-Object { $_ -like "| $id | $name |*" }
        if (-not ($weighRow -match "\| \*\*$($probability.ToString('0.00',$culture))\*\* \|")) {
            throw "Outcome $id differs from Weigh."
        }
    }
}
if ($found.Count -ne 5) { throw 'Outcome count failed.' }

$seenLog = @{}
$changePattern = '^\| (R[1235]) \| ([A-E]) \| (\d\.\d+) \D+ (\d\.\d+) \| \$([\d.]+) \D+ \$([\d.]+)'
$steps = @{R1=1;R2=2;R3=3;R5=4}
foreach ($line in $refute) {
    if ($line -match $changePattern) {
        $finding,$id = $Matches[1],$Matches[2]
        $oldProb,$newProb,$oldValue,$newValue = [decimal]$Matches[3],[decimal]$Matches[4],[decimal]$Matches[5],[decimal]$Matches[6]
        $seenLog["$finding-$id"] = $true
        Assert-Close $oldProb $found[$id].probability "Old probability $id" 0d
        Assert-Close $newProb $found[$id].probability "New probability $id" 0d
        $step = $steps[$finding]
        $previous = $step-1
        if ($id -eq 'E') {
            Assert-Close $oldValue 0d 'E prior price' 0d
            Assert-Close $newValue $eReviewed 'E final price' 0d
            if (-not $line.Contains('18.32') -or -not $line.Contains('18.35')) { throw 'E unfloored change log failed.' }
        } else {
            Assert-Close $oldValue (At-Cent $revisions["$previous-$id"].Price) "$finding $id before" 0d
            Assert-Close $newValue (At-Cent $revisions["$step-$id"].Price) "$finding $id after" 0d
        }
    }
}
foreach ($finding in $steps.Keys) {
    $step = $steps[$finding]
    $previous = $step-1
    foreach ($id in $cases.Keys) {
        if ($revisions["$previous-$id"].Price -ne $revisions["$step-$id"].Price -and -not $seenLog["$finding-$id"]) {
            throw "Missing change log for $finding $id."
        }
    }
}
if (-not $seenLog['R5-E'] -or $seenLog.Count -ne 16) { throw 'Change-log completeness failed.' }

$publishedSens = @{}
foreach ($line in $refute) {
    if ($line -match '^\| ([A-E]) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \|$') {
        $publishedSens[$Matches[1]] = [decimal[]]@($Matches[2],$Matches[3],$Matches[4],$Matches[5])
    }
}
foreach ($id in $cases.Keys) {
    $lo = Review-Case $cases[$id] ($reviewRate-.01d) $false $false 4 $reviewFacts.TerminalYears
    $hi = Review-Case $cases[$id] ($reviewRate+.01d) $false $false 4 $reviewFacts.TerminalYears
    $no = Review-Case $cases[$id] $reviewRate $true $false 4 $reviewFacts.TerminalYears
    $held = Review-Case $cases[$id] $reviewRate $false $true 4 $reviewFacts.TerminalYears
    $sensitivity = @($lo.Price,$hi.Price,$no.Price,$held.Price)
    for ($i=0;$i -lt 4;$i++) {
        Assert-Close (At-Cent $sensitivity[$i]) $publishedSens[$id][$i] "$id sensitivity $i" 0d
    }
    Publish (@('SENSITIVITIES',$id)+$sensitivity)
}
foreach ($eSensitivity in $publishedSens['E']) { Assert-Close $eSensitivity $eReviewed 'E recovery floor' 0d }

$sumOdds = 0d
$printedWeighted = 0d
$jsonRows = foreach ($id in $found.Keys) {
    $item = $found[$id]
    $expected = $eReviewed
    if ($id -ne 'E') { $expected = $revisions["4-$id"].Price }
    Assert-Close $item.fair_value (At-Cent $expected) "$id final value" 0d
    if ($item.probability -le 0d -or $item.probability % .01d -ne 0d -or
        ($item.probability -ge .10d -and $item.probability % .05d -ne 0d)) { throw "Invalid probability step for $id." }
    $sumOdds += $item.probability
    $printedWeighted += $item.probability*$item.fair_value
    $escapedName = ConvertTo-Json -InputObject $item.name -Compress
    '  {"name": '+$escapedName+', "probability": '+$item.probability.ToString('0.00',$culture)+
        ', "fair_value": '+$item.fair_value.ToString('0.00',$culture)+'}'
}
Assert-Close $sumOdds 1d 'Probability sum' .000000001d
Assert-Close (At-Cent $printedWeighted) (At-Cent $weightedPrevious) 'Printed versus unrounded weighted value' 0d
Assert-Close (At-Cent $printedWeighted) 47.90d 'Published weighted value' 0d
Publish @('WEIGHTED',$sumOdds,$printedWeighted,$weightedPrevious,(At-Cent $printedWeighted))
$json = "[`n"+($jsonRows -join ",`n")+"`n]"
$parsed = ConvertFrom-Json -InputObject $json
$expectedJsonRows = @($found.Values)
if ($parsed.Count -ne $found.Count) { throw 'JSON object count failed.' }
for ($i=0;$i -lt $parsed.Count;$i++) {
    $item = $parsed[$i]
    $expected = $expectedJsonRows[$i]
    if (($item.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $item.name -cne $expected.name -or [decimal]$item.probability -ne $expected.probability -or
        [decimal]$item.fair_value -ne $expected.fair_value) { throw "JSON row $i does not match the final table." }
}
$json
