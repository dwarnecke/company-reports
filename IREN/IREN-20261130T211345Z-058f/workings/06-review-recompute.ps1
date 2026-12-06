[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
# Rebuild operating schedules from the original drivers. Do not load the refute or compare calculations.
$null = . (Join-Path $PSScriptRoot '03-model-dcf.ps1')

$reviewRate = [decimal]0.0493 + [decimal]0.0441
$reviewShares = [decimal](424357381 + 34206417 + 6000440) / 1000000000
$reviewLeverage = [decimal]10.352 / [decimal]15.468
$decemberQuarterCloud = [decimal]1.000 / 4 # November 5 CFO prepared remarks, USD bn.
$quarterCashOpex = [decimal]0.224 - [decimal]0.106
$cashOpexIncrease = [decimal[]](0.050, 0.060)
$centRule = [MidpointRounding]::AwayFromZero
$culture = [cultureinfo]::InvariantCulture
$epsilon = [decimal]0.000000001

# FY26 Form 10-K Note 23, issued principal obtained as carrying value plus unamortized costs.
# FY27 Q1 Form 10-Q Note 19 shows the same tranches. Annual interest follows opening debt.
$notes = @(
    @{ Face=[decimal]0.233389; Coupon=[decimal]0.0350; Maturity=[datetime]'2029-12-15' }
    @{ Face=[decimal]0.212310; Coupon=[decimal]0.0325; Maturity=[datetime]'2030-06-15' }
    @{ Face=[decimal]1.000000; Coupon=[decimal]0;      Maturity=[datetime]'2031-07-01' }
    @{ Face=[decimal]1.150000; Coupon=[decimal]0.0025; Maturity=[datetime]'2032-06-01' }
    @{ Face=[decimal]1.150000; Coupon=[decimal]0.0100; Maturity=[datetime]'2033-06-01' }
    @{ Face=[decimal]3.000000; Coupon=[decimal]0.0100; Maturity=[datetime]'2033-12-01' }
)

function Assert-Near([decimal]$actual, [decimal]$expected, [string]$label) {
    if ([math]::Abs($actual - $expected) -gt $epsilon) { throw "$label failed. Actual $actual, expected $expected." }
}

$testDiscount = [decimal]1
foreach ($period in 1..2) { $testDiscount *= [decimal]1.10 }
Assert-Near ([decimal]121 / $testDiscount) 100 'Known discount test'
Assert-Near $reviewRate $DiscountRate 'Treasury plus equity risk premium'
Assert-Near $reviewShares $DilutedShares 'Fixed diluted shares'
Assert-Near $reviewLeverage $DebtShare 'Financing share'
if ([math]::Round([decimal]7.765, 2, $centRule) -ne [decimal]7.77 -or ([decimal]7.765).ToString('F2',$culture) -ne '7.77') {
    throw 'Cent rounding failed.'
}

function Get-ReviewValue($modelRows, $driver, [decimal]$discountRate, [decimal]$newCapitalReturn, [switch]$NoNewDebt) {
    $findDate = $ValuationDate
    $debtOpen = $Opening.Debt
    $openingAssets = Get-InvestedAssets $Opening
    $bookEquity = $openingAssets - $debtOpen
    $taxLoss = $StartingTaxLoss
    $interestCarry = $StartingDisallowedInterest
    $discountFactor = [decimal]1
    $explicitPv = [decimal]0
    $annual = foreach ($row in $modelRows) {
        $faceOpen = [decimal]0
        $noteCoupon = [decimal]0
        foreach ($note in $notes) {
            if ($note.Maturity -gt $findDate) {
                $faceOpen += $note.Face
                $noteCoupon += $note.Face * $note.Coupon
            }
        }
        $interest = ($debtOpen - $faceOpen) * $driver.LoanRate + $noteCoupon
        $deduction = [math]::Min($interest + $interestCarry,
            [math]::Max([decimal]0, ($row.Ebit + $row.Da) * $InterestDeductibilityEbitda))
        $interestCarry += $interest - $deduction
        $taxable = $row.Ebit - $deduction
        $tax = [decimal]0
        if ($taxable -gt 0) {
            $lossOffset = [math]::Min($taxLoss, $taxable * $LossUseLimit)
            $taxLoss -= $lossOffset
            $tax = ($taxable - $lossOffset) * $TaxRate
        } else { $taxLoss -= $taxable * $NewLossUsability }
        $netIncome = $row.Ebit - $interest - $tax
        $netInvestment = $row.Capex - $row.Da + $row.Wc + $row.Other
        $newBorrowing = [math]::Min($driver.LoanLimit[$row.Year - 1], $netInvestment * $reviewLeverage)
        if ($NoNewDebt) { $newBorrowing = [decimal]0 }
        $ownerCashFlow = $netIncome - $netInvestment + $newBorrowing
        $debtOpen += $newBorrowing
        $bookEquity += $netIncome - $ownerCashFlow
        Assert-Near $debtOpen $row.Debt "$($driver.Name) P$($row.Year) debt bridge"
        Assert-Near ($debtOpen + $bookEquity) $row.Assets "$($driver.Name) P$($row.Year) balance sheet"
        Assert-Near ($row.Assets - $openingAssets) $netInvestment "$($driver.Name) P$($row.Year) asset roll-forward"
        $findDate = $findDate.AddYears(1)
        if ($row.End -ne $findDate.ToString('yyyy-MM-dd')) { throw 'Period end did not reconcile.' }
        $discountFactor *= 1 + $discountRate
        $explicitPv += $ownerCashFlow / $discountFactor
        [pscustomobject]@{ Year=$row.Year; Coupon=$noteCoupon; NetIncome=$netIncome; CashFlow=$ownerCashFlow }
        $openingAssets = $row.Assets
    }

    $final = $modelRows[-1]
    $growth = $driver.Growth
    $growingEbit = $final.Ebit * (1 + $growth)
    $nopat = $growingEbit * (1 - $TaxRate)
    $investment = $growth * $nopat / $newCapitalReturn
    $interest = $debtOpen * $driver.LoanRate
    $allowed = [math]::Min($interest, ($growingEbit + $final.Da * (1 + $growth)) * $InterestDeductibilityEbitda)
    $ownerIncome = $growingEbit - $interest - [math]::Max([decimal]0, $growingEbit - $allowed) * $TaxRate
    $borrowing = $reviewLeverage * $investment
    if ($NoNewDebt) { $borrowing = 0 }
    $terminalCash = $ownerIncome - $investment + $borrowing
    $terminal = $terminalCash / ($discountRate - $growth)
    $terminalPv = $terminal / $discountFactor
    $raw = ($explicitPv + $terminalPv + $excessAssets) / $reviewShares
    [pscustomobject]@{
        Annual=$annual; Raw=$raw; Value=[math]::Max([decimal]0,$raw); ExplicitPv=$explicitPv;
        Nopat=$nopat; TerminalInvestment=$investment; Terminal=$terminal; TerminalPv=$terminalPv
    }
}

function Read-OutcomeTable([string]$file) {
    $document = Get-Content -LiteralPath (Join-Path (Split-Path $PSScriptRoot) $file) -Raw -Encoding UTF8
    $tail = ($document -split '(?m)^## Outcome table\s*$', 2)[-1]
    foreach ($row in [regex]::Matches($tail, '(?m)^\|\s*([A-E])\s*\|\s*([^|]+?)\s*\|\s*(\d+\.\d+)\s*\|\s*\$(\d+\.\d{2})\s*\|')) {
        [pscustomobject]@{ Id=$row.Groups[1].Value; Name=$row.Groups[2].Value;
            Probability=[decimal]::Parse($row.Groups[3].Value,$culture); Value=[decimal]::Parse($row.Groups[4].Value,$culture) }
    }
}

$refuteTable = @(Read-OutcomeTable '04-refute.md')
$compareTable = @(Read-OutcomeTable '05-compare.md')
$refuteLog = ((Get-Content -LiteralPath '..\04-refute.md' -Raw -Encoding UTF8) -split '(?m)^## Change log\s*$', 2)[-1]
$compareLog = ((Get-Content -LiteralPath '..\05-compare.md' -Raw -Encoding UTF8) -split '(?m)^## Change log\s*$', 2)[-1]
if ($refuteTable.Count -ne 5 -or $compareTable.Count -ne 5) { throw 'Outcome table must have five rows.' }

$baseWeighted = [decimal]0
$r1Weighted = [decimal]0
$r2Weighted = [decimal]0
$reviewOrder = @('A','B','C','D','E')
$reviewResults = foreach ($id in $Paths.Keys) {
    $path = $Paths[$id]
    $model = Invoke-Scenario $path $reviewRate 'Base'
    $firstReturn = $reviewRate
    if ($path.Return -gt 0) { $firstReturn = $path.Return }
    $r1 = Get-ReviewValue $model.Schedule $path $reviewRate $firstReturn
    $r2 = Get-ReviewValue $model.Schedule $path $reviewRate $reviewRate
    $baseWeighted += $path.Probability * $model.PerShare
    $r1Weighted += $path.Probability * $r1.Value
    $r2Weighted += $path.Probability * $r2.Value

    $first = $model.Schedule[0]
    $decToJunAi = $path.P1Ms[0] + $path.P1Nv[0] + $path.P1Mw[0] * $path.Price[0] * 7 / 12000
    $julToNovAi = $path.P1Ms[1] + $path.P1Nv[1] + $path.P1Mw[1] * $path.Price[0] * 5 / 12000
    $decAi = $decemberQuarterCloud / 3
    $janToJunAi = $decToJunAi - $decAi
    Assert-Near ($decAi + $janToJunAi + $julToNovAi + $first.Mining) $first.Revenue "$id timing check"
    Assert-Near ($path.P1Capex[0] + $path.P1Capex[1]) $first.Capex "$id P1 cash capex"

    $minusRate = $reviewRate - [decimal]0.01
    $plusRate = $reviewRate + [decimal]0.01
    $frozen = Invoke-Scenario $path $reviewRate 'Frozen' $model.Schedule[$path.Fade - 1]
    $unfunded = Invoke-Scenario $path $reviewRate 'NoNewDebt'
    $rateMinus = Get-ReviewValue $model.Schedule $path $minusRate $minusRate
    $ratePlus = Get-ReviewValue $model.Schedule $path $plusRate $plusRate
    $noDebt = Get-ReviewValue $unfunded.Schedule $path $reviewRate $reviewRate -NoNewDebt
    $ratioFreeze = Get-ReviewValue $frozen.Schedule $path $reviewRate $reviewRate

    foreach ($change in @(@{ Id='R1'; Log=$refuteLog; Before=$model.PerShare; After=$r1.Value },
                           @{ Id='C1'; Log=$compareLog; Before=$r2.Value; After=$r2.Value })) {
        $changeStamp = '| {0} | {1} | {2:F2} {3} {2:F2} | ${4:F2} {3} ${5:F2}' -f $change.Id,$id,$path.Probability,
            [char]0x2192,([math]::Round($change.Before,2,$centRule)),([math]::Round($change.After,2,$centRule))
        if (-not $change.Log.Contains($changeStamp)) { throw "Missing or inconsistent $($change.Id) log for $id." }
    }
    [pscustomobject]@{
        Id=$id; OldRaw=$model.RawPerShare; CouponOnlyRaw=$r1.Raw; CorrectedRaw=$r2.Raw; Value=$r2.Value;
        Name=$path.Name; Probability=$path.Probability; P1Sales=$first.Revenue; DecCloudProxy=$decAi; JanJunCloud=$janToJunAi;
        P1OwnerFlow=$r2.Annual[0].CashFlow; ExplicitPv=$r2.ExplicitPv; P11Nopat=$r2.Nopat;
        P11Investment=$r2.TerminalInvestment; Terminal=$r2.Terminal; TerminalPv=$r2.TerminalPv;
        MinusRaw=$rateMinus.Raw; PlusRaw=$ratePlus.Raw; WithoutNewDebtRaw=$noDebt.Raw; FrozenRaw=$ratioFreeze.Raw
    }
}

if (-not $refuteLog.Contains(('| R2 | A | 0.25 {0} 0.25 | $31.93 {0} $31.06 |' -f [char]0x2192))) {
    throw 'R2 change log does not match.'
}
Assert-Near ($r1Weighted - $baseWeighted) ([decimal]0.001892546681804613) 'R1 effect'
Assert-Near ($r2Weighted - $r1Weighted) ([decimal]-0.217120699671074078) 'R2 effect'

$reviewResults += [pscustomobject]@{ Id='E'; Name='Creditor Restructuring'; Probability=$RecoveryProbability;
    CorrectedRaw=$recoveryRawPerShare; Value=$recoveryPerShare }
$probabilityTotal = [decimal]0
$printedTotal = [decimal]0
foreach ($i in 0..4) {
    $current = $reviewResults[$i]
    $printed = [math]::Round($current.Value, 2, $centRule)
    foreach ($priorRow in @($refuteTable[$i], $compareTable[$i])) {
        if ($current.Id -cne $reviewOrder[$i] -or $current.Id -cne $priorRow.Id -or $current.Name -cne $priorRow.Name -or
            $current.Probability -ne $priorRow.Probability -or $printed -ne $priorRow.Value) {
            throw "Outcome table mismatch: $($current.Id)."
        }
    }
    if ($current.Probability -ge [decimal]0.10 -and $current.Probability % [decimal]0.05 -ne 0) { throw 'Invalid 0.05 weight step.' }
    if ($current.Probability % [decimal]0.01 -ne 0) { throw 'Invalid 0.01 weight step.' }
    $probabilityTotal += $current.Probability
    $printedTotal += $current.Probability * $printed
}
Assert-Near $probabilityTotal 1 'Probability total'

$jsonRows = foreach ($row in $compareTable) {
    $jsonName = ConvertTo-Json -InputObject $row.Name -Compress
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $jsonName,
        $row.Probability.ToString('F2',$culture), $row.Value.ToString('F2',$culture)
}
$json = "[`n" + ($jsonRows -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
if (-not $json.Trim().StartsWith('[') -or $parsed.Count -ne $compareTable.Count) { throw 'JSON is not the expected array.' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $keys = @($parsed[$i].PSObject.Properties.Name)
    if ($keys.Count -ne 3 -or ($keys -join ',') -cne 'name,probability,fair_value' -or
        $parsed[$i].name -cne $compareTable[$i].Name -or $parsed[$i].probability -is [string] -or
        $parsed[$i].fair_value -is [string] -or [decimal]$parsed[$i].probability -ne $compareTable[$i].Probability -or
        [decimal]$parsed[$i].fair_value -ne $compareTable[$i].Value) { throw "JSON row $i failed." }
}

$reviewResults | Format-List | Out-String
[pscustomobject]@{
    ProbabilityTotal=$probabilityTotal; OrigWeighted=$baseWeighted; AfterR1=$r1Weighted; UnroundedWeighted=$r2Weighted;
    R1Effect=$r1Weighted-$baseWeighted; R2Effect=$r2Weighted-$r1Weighted; C1Effect=[decimal]0;
    DisplayedRowsWeighted=$printedTotal; DisplayedNearestCent=[math]::Round($printedTotal,2,$centRule);
    DisplayedTiesToEven=[math]::Round($printedTotal,2,[MidpointRounding]::ToEven);
    DecQuarterCloud=$decemberQuarterCloud; DecQuarterCashOpexLow=$quarterCashOpex+$cashOpexIncrease[0];
    DecQuarterCashOpexHigh=$quarterCashOpex+$cashOpexIncrease[1]; JsonRows=$parsed.Count
} | Format-List | Out-String
$json
