$ErrorActionPreference = 'Stop'

# Money and shares in millions. Rates and quantities were checked against the
# Stage 03 assumptions, Stage 04 corrections, and the cited primary sources.
$ReviewedNames = [ordered]@{ A = 'Durable Platform'; B = 'Competitive Supplier'; C = 'Corridor Specialist'; D = 'Distressed Resolution' }
$Weights = [ordered]@{ A = [decimal]0.25; B = [decimal]0.35; C = [decimal]0.20; D = [decimal]0.20 }
$ValuationYear = 2026
$Rate = [decimal]0.0493 + [decimal]0.0462
$Growth = @{ A = [decimal]0.025; B = [decimal]0.020; C = [decimal]0.015 }
$TerminalReturn = @{ A = [decimal]0.15; B = $Rate; C = $Rate }
$SharesBefore = [decimal]2164.62
$SeptemberLiquid = [decimal]141 + [decimal]893
$Q4CashGuide = [decimal]250
$PreDateFraction = [decimal]2 / 3
$CashReserve = [decimal]85
$OpeningPPE = [decimal]189 + [decimal]48 - [decimal]6
$OpeningWorkingCapital = [decimal]31 - [decimal]4 - [decimal]100
$FixedAssets = $CashReserve + [decimal]81 + [decimal]55 - [decimal]13
$FixedLiabs = [decimal]80 + [decimal]8
$BookTechnology = [decimal]617
$FinalAmortFraction = [decimal]7 / 12
$SettlementPrice = [decimal]3.84
$Form4Shares = [decimal]54412 + [decimal]41698 + [decimal]70281
$DistressedOperations = [decimal]650 + [decimal]150
$DistressedRealizations = [decimal]65 + [decimal]15 + [decimal]10
$DistressedClaims = [decimal]65 + [decimal]55 + [decimal]50
$DistressedEndPeriod = 2
$DecemberStub = [decimal[]]@(1.3,3.5,70,17,30,4,17)

# Indexed Federal/State. 9M operating loss 767; Oct-Nov proxy 175.
$JurisdictionRates = [decimal[]]@(0.21,0.03)
$PriorNOL = [decimal[]]@(2688,3142)
$AdmittedPriorNOL = [decimal[]]@(.75,.50)
$AdmittedRecentNOL = [decimal[]]@(.85,.50)
$CreditPool = [decimal[]]@(248,63)
$AdmittedCredits = [decimal]0.50
$DeductionCaps = [decimal[]]@(.80,.60)
$CreditLimit = [decimal]0.75
$PreDateLoss = [decimal]767 + [decimal]175
$FirstStateNOLExpiry = 2029
$FirstStateCreditExpiry = 2032
$StateTranches = [decimal]8
$FirstLegacyFederalExpiry = 2036
$LegacyFederalExpiryFraction = [decimal]0.10
$WorkingCapitalOpex = [decimal]-0.075
$TradePayableRatio = [decimal]0.03

# P1 inputs are annualized January-November; P2-P9 are full model years.
# TaaS/DaaS trucks, paid miles per truck, price per mile, direct cost per mile,
# R&D, SG&A, capex, tangible D&A, trade working capital rate, SBC rate.
$Fleet = @{
    A = @'
250 350 160000 175000 1.95 .85 2.12 .60 825 205 145 36 .065 .205
450 2200 177000 196000 2.02 .83 1.87 .50 850 220 155 49 .055 .190
450 6800 190000 211000 2.08 .81 1.83 .40 875 248 185 65 .050 .168
400 14500 196000 221000 2.10 .79 1.80 .35 900 292 250 83 .045 .148
350 22000 200000 227000 2.12 .77 1.80 .31 925 360 320 102 .043 .135
325 30000 203000 231000 2.14 .75 1.80 .29 950 448 370 123 .041 .125
300 37000 205000 234000 2.16 .73 1.82 .285 985 525 435 143 .040 .116
300 42000 205000 234000 2.16 .715 1.84 .285 1030 592 445 154 .040 .110
300 44000 205000 234000 2.16 .70 1.85 .29 1080 640 455 166 .040 .105
'@
    B = @'
220 170 155000 166000 1.94 .82 2.16 .73 800 195 120 34 .075 .205
400 1200 170000 181000 1.98 .77 1.96 .57 785 196 135 46 .070 .190
425 3200 180000 194000 2.00 .73 1.90 .45 700 195 135 58 .065 .174
425 6500 186000 204000 2.02 .70 1.89 .385 585 195 150 74 .062 .157
400 10000 191000 211000 2.04 .67 1.88 .35 485 196 165 89 .060 .140
375 13700 194000 215000 2.05 .64 1.88 .34 410 198 177 103 .060 .128
350 16500 195000 219000 2.06 .62 1.87 .33 365 201 190 115 .060 .120
350 18700 195000 220000 2.06 .61 1.87 .325 355 205 186 124 .060 .114
350 19750 195000 220000 2.06 .60 1.87 .325 360 209 175 132 .060 .110
'@
    C = @'
210 65 143000 150000 1.95 .82 2.22 .78 430 140 85 28 .10 .19
350 450 154000 160000 2.00 .76 2.02 .64 240 84 75 36 .10 .17
450 1000 164000 168000 2.04 .72 1.87 .52 140 65 60 41 .10 .15
480 1800 170000 176000 2.08 .70 1.82 .47 97 55 55 44 .10 .13
500 2700 172000 181000 2.10 .68 1.80 .43 85 52 52 46 .10 .12
500 3450 174000 185000 2.12 .67 1.80 .42 85 50 50 47 .10 .11
500 3900 175000 185000 2.13 .66 1.80 .42 85 49 50 48 .10 .105
500 4300 175000 185000 2.14 .65 1.82 .42 85 49 52 48 .10 .10
500 4500 175000 185000 2.14 .65 1.86 .42 85 49 54 49 .10 .10
'@
}

$WithheldMillionShares = $Form4Shares / 1000000
$Withholding = $WithheldMillionShares * $SettlementPrice
$OldLiquid = $SeptemberLiquid - $Q4CashGuide * $PreDateFraction
$OldExcess = $OldLiquid - $CashReserve
$SharesAfter = $SharesBefore - $WithheldMillionShares
$ExcessAfter = $OldExcess - $Withholding
$CombinedTax = $JurisdictionRates[0] + $JurisdictionRates[1]
$Tolerance = [decimal]0.000000001

function Assert-Near([decimal]$Actual, [decimal]$Expected, [decimal]$Within, [string]$Label) {
    if ([math]::Abs($Actual - $Expected) -gt $Within) {
        throw "$Label failed. Computed $Actual; expected $Expected."
    }
}

$testDiscount = [decimal]1
foreach ($year in 1..2) { $testDiscount *= [decimal]1.10 }
Assert-Near ([decimal]121 / $testDiscount) 100 0 'Decimal discount calculation'

function Get-ForecastDrivers([string]$CaseId) {
    $period = 0
    $driverRows = foreach ($line in ($Fleet[$CaseId] -split '\r?\n')) {
        $period++
        $driver = [decimal[]]($line -split '\s+')
        $fraction = [decimal]1
        $stub = [decimal[]]@(0,0,0,0,0,0,0)
        if ($period -eq 1) { $fraction = [decimal]11 / 12; $stub = $DecemberStub }
        $taasPaid = $driver[0] * $driver[2] * $fraction / 1000000
        $daasPaid = $driver[1] * $driver[3] * $fraction / 1000000
        $sales = $taasPaid * $driver[4] + $daasPaid * $driver[5] + $stub[0]
        $cost = $taasPaid * $driver[6] + $daasPaid * $driver[7] + $stub[1]
        $opex = ($driver[8] + $driver[9]) * $fraction + $stub[2] + $stub[3]
        [pscustomobject]@{
            Sales = $sales; Direct = $cost; Opex = $opex; Capex = $driver[10] * $fraction + $stub[4]
            Dep = $driver[11] * $fraction + $stub[5]; WC = $sales * $driver[12] + $opex * $WorkingCapitalOpex
            SBC = ($driver[8] + $driver[9]) * $driver[13] * $fraction + $stub[6]
        }
    }
    $driverRows
    $grow = 1 + $Growth[$CaseId]
    $p9 = $driverRows[8]
    [pscustomobject]@{
        Sales = $p9.Sales * $grow; Direct = $p9.Direct * $grow; Opex = $p9.Opex * $grow
        Capex = [decimal]0; Dep = $p9.Dep * $grow; WC = $p9.WC * $grow; SBC = $p9.SBC * $grow
    }
}

function Get-ReviewedCase([string]$CaseId, [decimal]$DiscountRate, [bool]$KeepP7Ratios, [bool]$SettleWithholding, [bool]$IncludeTailTax, [decimal]$AmortEndWeight) {
    $denominator = $SharesBefore
    $cash = $OldLiquid
    if ($SettleWithholding) { $denominator = $SharesAfter; $cash -= $Withholding }
    if ($CaseId -eq 'D') {
        $uncapped = $cash - $DistressedOperations + $DistressedRealizations - $DistressedClaims
        $discountFactor = [decimal]1
        for ($p = 1; $p -le $DistressedEndPeriod; $p++) { $discountFactor *= 1 + $DiscountRate }
        $present = $uncapped / $discountFactor
        return [pscustomobject]@{ FairValue = [math]::Max([decimal]0,$present) / $denominator; Equity = $present; Recovery = $uncapped; TailPV = [decimal]0 }
    }

    $growthRate = $Growth[$CaseId]
    $explicitReturn = $TerminalReturn[$CaseId]
    $newReturn = $DiscountRate
    if ($CaseId -eq 'A') { $newReturn = $explicitReturn }
    $operation = @(Get-ForecastDrivers $CaseId)
    $basisSales = $operation[8].Sales * $AmortEndWeight
    foreach ($j in 0..7) { $basisSales += $operation[$j].Sales }
    $capitalSpent = [decimal]0
    $openingEquity = $FixedAssets - $FixedLiabs + $OpeningPPE + $OpeningWorkingCapital + $BookTechnology
    $bookPlant = $OpeningPPE
    $wcLast = $OpeningWorkingCapital
    $openingTechnology = $BookTechnology
    $oldLoss = [decimal[]]@(($PriorNOL[0] * $AdmittedPriorNOL[0]),($PriorNOL[1] * $AdmittedPriorNOL[1]))
    $recentLoss = [decimal[]]@(($PreDateLoss * $AdmittedRecentNOL[0]),($PreDateLoss * $AdmittedRecentNOL[1]))
    $credit = [decimal[]]@(($CreditPool[0] * $AdmittedCredits),($CreditPool[1] * $AdmittedCredits))
    $stateLossExpiry = $oldLoss[1] / $StateTranches
    $stateCreditExpiry = $credit[1] / $StateTranches
    $pvExplicit = [decimal]0
    $factor = [decimal]1
    $rows = foreach ($i in 0..9) {
        $p = $i + 1
        $year = $ValuationYear + $p
        $item = $operation[$i]
        $recurring = $item.Sales - $item.Direct - $item.Opex
        $dep = $item.Dep
        $capex = $item.Capex
        $wc = $item.WC
        if ($KeepP7Ratios -and $p -gt 7) {
            $recurring = $item.Sales * $p7Margin
            $dep = $item.Sales * $p7Dep
            $capex = $item.Sales * $p7Capex
            $wc = $item.Sales * $p7WC
        }
        if ($p -eq 7) {
            $p7Margin = $recurring / $item.Sales
            $p7Dep = $dep / $item.Sales
            $p7Capex = $capex / $item.Sales
            $p7WC = $wc / $item.Sales
        }
        $amort = [decimal]0
        if ($p -lt 9) { $amort = $BookTechnology * $item.Sales / $basisSales }
        elseif ($p -eq 9) { $amort = $openingTechnology }
        $openingTechnology -= $amort

        if ($year -eq $FirstLegacyFederalExpiry) { $oldLoss[0] *= 1 - $LegacyFederalExpiryFraction }
        if ($year -ge $FirstStateNOLExpiry) { $oldLoss[1] = [math]::Max([decimal]0,$oldLoss[1]-$stateLossExpiry) }
        if ($year -ge $FirstStateCreditExpiry) { $credit[1] = [math]::Max([decimal]0,$credit[1]-$stateCreditExpiry) }
        $tax = [decimal]0
        foreach ($jurisdiction in 0..1) {
            if ($recurring -lt 0) {
                $recentLoss[$jurisdiction] += -$recurring * $AdmittedRecentNOL[$jurisdiction]
                continue
            }
            $allowed = $recurring * $DeductionCaps[$jurisdiction]
            $usedOld = [math]::Min($allowed,$oldLoss[$jurisdiction])
            $usedRecent = [math]::Min($allowed-$usedOld,$recentLoss[$jurisdiction])
            $grossTax = ($recurring-$usedOld-$usedRecent) * $JurisdictionRates[$jurisdiction]
            $usedCredit = [math]::Min($grossTax*$CreditLimit,$credit[$jurisdiction])
            $oldLoss[$jurisdiction] -= $usedOld
            $recentLoss[$jurisdiction] -= $usedRecent
            $credit[$jurisdiction] -= $usedCredit
            $tax += $grossTax - $usedCredit
        }
        $wcChange = $wc - $wcLast
        if ($p -eq 10 -and !$KeepP7Ratios) {
            $capex = $recurring * (1-$CombinedTax) * $growthRate / $explicitReturn + $dep - $wcChange
        }
        $ebit = $recurring - $amort
        $netIncome = $ebit - $tax
        $owner = $netIncome + $dep + $amort - $capex - $wcChange
        $factor *= 1 + $DiscountRate
        $pvExplicit += $owner / $factor

        $bookPlant += $capex - $dep
        $capitalSpent += $netIncome - $owner
        $currentLiabs = $item.Opex*[decimal]0.10 + $item.Sales*$TradePayableRatio
        $assets = $FixedAssets + $currentLiabs + $wc + $bookPlant + $openingTechnology
        $liabs = $FixedLiabs + $currentLiabs
        Assert-Near ($assets-$liabs) ($openingEquity+$capitalSpent) $Tolerance "Balance sheet $CaseId P$p"
        $wcLast = $wc
        [pscustomobject]@{ Sales = $item.Sales; EBIT = $ebit; Amort = $amort; NetIncome = $netIncome; OCF = $owner; Capex = $capex; Dep = $dep; WC = $wc }
    }

    $taxable11 = $rows[9].EBIT*(1+$growthRate)
    $fullNOPAT = $taxable11 * (1-$CombinedTax)
    $netInvestment11 = $fullNOPAT * $growthRate / $newReturn
    if (!$KeepP7Ratios -and $DiscountRate -eq $Rate) {
        $steadyInvestment = ($rows[9].Capex-$rows[9].Dep)*(1+$growthRate)+$rows[9].WC*$growthRate
        Assert-Near $steadyInvestment $netInvestment11 $Tolerance "Terminal net investment $CaseId"
    }
    $terminal = ($fullNOPAT-$netInvestment11) / ($DiscountRate-$growthRate)
    $pvTerminal = $terminal / $factor
    $tailPV = [decimal]0
    $remaining = $recentLoss[0]
    $tailYears = 0
    if ($IncludeTailTax) {
        $taxable = $taxable11
        while ($remaining -gt 0 -and $taxable -gt 0) {
            $deduction = [math]::Min($remaining,$taxable*$DeductionCaps[0])
            $factor *= 1 + $DiscountRate
            $tailPV += $deduction*$JurisdictionRates[0]/$factor
            $remaining -= $deduction
            $taxable *= 1 + $growthRate
            $tailYears++
        }
    }
    $equity = $pvExplicit + $pvTerminal + $tailPV + $cash - $CashReserve
    [pscustomobject]@{
        FairValue = [math]::Max([decimal]0,$equity) / $denominator; Equity = $equity
        ExplicitPV = $pvExplicit; Terminal = $terminal; TerminalPV = $pvTerminal; TerminalInvestment = $netInvestment11
        TailPV = $tailPV; TailYears = $tailYears; FederalRecent = $recentLoss[0]; Rows = $rows
    }
}

function Read-OutcomeTable([string]$FileName) {
    $document = Get-Content -LiteralPath (Join-Path $PSScriptRoot "../$FileName") -Raw -Encoding utf8
    $outcomes = $document -split '(?m)^## Outcome table\s*$', 2
    $table = $outcomes[1] -split '(?m)^## ', 2
    foreach ($match in [regex]::Matches($table[0], '(?m)^\| ([A-D]) \| ([^|]+?) \| (0\.\d+) \| \$(\d+\.\d+) \|')) {
        [pscustomobject]@{ Id = $match.Groups[1].Value; Name = $match.Groups[2].Value; P = [decimal]$match.Groups[3].Value; Value = [decimal]$match.Groups[4].Value }
    }
}

$asModeled = @(Read-OutcomeTable '03-model.md')
$asRefuted = @(Read-OutcomeTable '04-refute.md')
$asCompared = @(Read-OutcomeTable '05-compare.md')
if ($asModeled.Count -ne 4 -or $asRefuted.Count -ne 4 -or $asCompared.Count -ne 4) { throw 'Prior outcome table is incomplete.' }
$weighText = Get-Content -LiteralPath (Join-Path $PSScriptRoot '../02-weigh.md') -Raw -Encoding utf8
$logText = Get-Content -LiteralPath (Join-Path $PSScriptRoot '../04-refute.md') -Raw -Encoding utf8
$compareText = Get-Content -LiteralPath (Join-Path $PSScriptRoot '../05-compare.md') -Raw -Encoding utf8
if ($compareText -notmatch '(?m)^\| None adopted \|') { throw 'Compare change log requires reconciliation.' }
$r1 = [decimal]0
$r2 = [decimal]0
$r3 = [decimal]0
$weightSum = [decimal]0
$weightedRaw = [decimal]0
$weightedPrinted = [decimal]0
$invariant = [Globalization.CultureInfo]::InvariantCulture
$checkedLogRows = 0
'Opening cash={0:F9}, shares={1:F6}, excess={2:F9}, withholding={3:F8}; fixed rate={4:P2}' -f
    ($OldLiquid-$Withholding),$SharesAfter,$ExcessAfter,$Withholding,$Rate

$finalRows = for ($i = 0; $i -lt $asCompared.Count; $i++) {
    $entry = $asCompared[$i]
    $caseId = $entry.Id
    $weight = $Weights[$caseId]
    if ($entry.Name -cne $ReviewedNames[$caseId]) { throw "Name mismatch on $caseId." }
    $expectedWeight = $weight.ToString('0.00',$invariant)
    $expectedWeigh = '(?m)^\| ' + $caseId + ' \| ' + [regex]::Escape($entry.Name) + ' \| [^|]+ \| ' + [regex]::Escape($expectedWeight) + ' \|'
    if ($weighText -notmatch $expectedWeigh) { throw "Weigh row mismatch on $caseId." }
    if ($weight % [decimal]0.05 -ne 0) { throw "Probability step invalid for $caseId." }
    foreach ($earlier in @($asModeled[$i],$asRefuted[$i],$entry)) {
        if ($earlier.Id -ne $caseId -or $earlier.Name -cne $entry.Name -or $earlier.P -ne $weight) { throw "Outcome identifiers or probabilities diverge on $caseId." }
    }

    $before = Get-ReviewedCase $caseId $Rate $false $false $false 1
    $afterR1 = Get-ReviewedCase $caseId $Rate $false $true $false 1
    $afterR2 = Get-ReviewedCase $caseId $Rate $false $true $true 1
    $current = Get-ReviewedCase $caseId $Rate $false $true $true $FinalAmortFraction
    Assert-Near $before.FairValue $asModeled[$i].Value ([decimal]0.000005) "$caseId Stage 03"
    Assert-Near $current.FairValue $asRefuted[$i].Value ([decimal]0.000005) "$caseId Stage 04"
    Assert-Near $current.FairValue $entry.Value ([decimal]0.000005) "$caseId Stage 05"
    $r1 += $weight * ($afterR1.FairValue-$before.FairValue)
    $r2 += $weight * ($afterR2.FairValue-$afterR1.FairValue)
    $r3 += $weight * ($current.FairValue-$afterR2.FairValue)

    foreach ($logPair in @(@('R1',$before,$afterR1),@('R2',$afterR1,$afterR2),@('R3',$afterR2,$current))) {
        $start = $logPair[1].FairValue
        $finish = $logPair[2].FairValue
        if ([math]::Abs($start-$finish) -le $Tolerance) { continue }
        $beforePrinted = $start.ToString('0.00',$invariant)
        $afterPrinted = $finish.ToString('0.00',$invariant)
        $pattern = '(?m)^\| {0} \| {1} \| {2} [^\d]+ {2} \| {3} [^\d]+ {4}' -f
            $logPair[0],$caseId,[regex]::Escape($expectedWeight),[regex]::Escape('$'+$beforePrinted),[regex]::Escape('$'+$afterPrinted)
        if ($logText -notmatch $pattern) { throw "Refute change log mismatch on $caseId for $($logPair[0])." }
        $checkedLogRows++
    }

    $weightedRaw += $weight*$current.FairValue
    $printed = [decimal]::Round($current.FairValue,2)
    $weightedPrinted += $weight*$printed
    $weightSum += $weight
    Write-Host ('{0} before={1:F10}, R1={2:F10}, R2={3:F10}, R3={4:F10}, unrounded equity={5:F6}, earlier published={6:F5}' -f
        $caseId,$before.FairValue,$afterR1.FairValue,$afterR2.FairValue,$current.FairValue,$current.Equity,$entry.Value)
    if ($caseId -eq 'D') {
        Write-Host ('D unfloored final-period recovery={0:F8}, present value={1:F8}' -f $current.Recovery,$current.Equity)
    } else {
        foreach ($year in 0..9) { Assert-Near $afterR2.Rows[$year].OCF $current.Rows[$year].OCF $Tolerance "$caseId R3 owner cash flow P$($year+1)" }
        Write-Host ('{0} P1 revenue={1:F6}, NI={2:F6}, OCF={3:F6}; P1-10 PV={4:F6}; TV={5:F6}, TV PV={6:F6}, P11 net investment={7:F6}; federal pool={8:F6}, tax PV={9:F6}, tax years={10}; P9 amort={11:F6}' -f
            $caseId,$current.Rows[0].Sales,$current.Rows[0].NetIncome,$current.Rows[0].OCF,$current.ExplicitPV,
            $current.Terminal,$current.TerminalPV,$current.TerminalInvestment,$current.FederalRecent,$current.TailPV,$current.TailYears,$current.Rows[8].Amort)
    }
    $minus = Get-ReviewedCase $caseId ($Rate-[decimal]0.01) $false $true $true $FinalAmortFraction
    $plus = Get-ReviewedCase $caseId ($Rate+[decimal]0.01) $false $true $true $FinalAmortFraction
    $ratioValue = 'N/A'
    if ($caseId -ne 'D') {
        $held = Get-ReviewedCase $caseId $Rate $true $true $true $FinalAmortFraction
        $ratioValue = '$' + $held.FairValue.ToString('0.00000',$invariant)
    }
    $sensitivityLine = '| ' + $caseId + ' | $' + $minus.FairValue.ToString('0.00000',$invariant) +
        ' | $' + $plus.FairValue.ToString('0.00000',$invariant) +
        ' | $' + $current.FairValue.ToString('0.00000',$invariant) + ' | ' + $ratioValue + ' |'
    if (!$logText.Contains($sensitivityLine) -or !$compareText.Contains($sensitivityLine)) {
        throw "Prior sensitivities failed to match for $caseId."
    }
    Write-Host "Sensitivity row checked $sensitivityLine"
    [pscustomobject]@{ ID = $caseId; Name = $entry.Name; Probability = $weight; FairValue = $printed }
}

Assert-Near $weightSum 1 $Tolerance 'Final probability sum'
Assert-Near $r1 ([decimal]-0.00005287) ([decimal]0.000000005) 'R1 weighted effect'
Assert-Near $r2 ([decimal]0.03700023) ([decimal]0.000000005) 'R2 weighted effect'
Assert-Near $r3 0 $Tolerance 'R3 weighted effect'
if ($checkedLogRows -ne 4) { throw 'Refute change-log row count differs.' }
Assert-Near $weightedRaw ([decimal]1.65326) ([decimal]0.000005) 'Prior weighted value'
Assert-Near ([decimal]::Round($weightedPrinted,2)) ([decimal]::Round($weightedRaw,2)) 0 'Printed table weighted cents'
$finalRows | Format-Table -AutoSize
'Weighted raw={0:F10}, from printed cents={1:F4}, final={2:F2}; R1/R2/R3 effects={3:F10}/{4:F10}/{5:F10}' -f
    $weightedRaw,$weightedPrinted,([decimal]::Round($weightedPrinted,2)),$r1,$r2,$r3

$jsonLines = foreach ($row in $finalRows) {
    $p = $row.Probability.ToString('0.00',$invariant)
    $fv = $row.FairValue.ToString('0.00',$invariant)
    $name = ConvertTo-Json -InputObject $row.Name -Compress
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $name,$p,$fv
}
$json = "[`n" + ($jsonLines -join ",`n") + "`n]"
$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $finalRows.Count -or !$json.StartsWith('[') -or !$json.EndsWith(']')) { throw 'JSON array shape mismatch.' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    $record = $parsed[$i]
    $row = $finalRows[$i]
    if (($record.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or
        $record.name -cne $row.Name -or [decimal]$record.probability -ne $row.Probability -or
        [decimal]$record.fair_value -ne $row.FairValue -or $record.probability -is [string] -or $record.fair_value -is [string]) {
        throw 'JSON fields differ from the outcome table.'
    }
}
$json
