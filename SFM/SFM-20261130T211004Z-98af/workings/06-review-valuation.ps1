$ErrorActionPreference = 'Stop'
$invariant = [Globalization.CultureInfo]::InvariantCulture

# Filing inputs and policy, in USD millions unless stated otherwise.
$valuationDate = [datetime]'2026-11-30'
$quarterEnd = [datetime]'2026-09-27'
$treasury = [decimal]0.0493
$erp = [decimal]0.0441
$salesFY25 = [decimal]8806.159
$salesYTD25 = [decimal]6657.468
$salesYTD26 = [decimal]6959.703
$ebitFY25 = [decimal]686.158
$ebitYTD25 = [decimal]563.086
$ebitYTD26 = [decimal]542.266
$incomeFY25 = [decimal]523.670
$incomeYTD25 = [decimal]433.845
$incomeYTD26 = [decimal]406.340
$balance = @{
    Cash = [decimal]228.664; Receivables = [decimal]31.539; Inventory = [decimal]440.434
    Prepaids = [decimal]35.229; RestrictedCash = [decimal]2.595; PPE = [decimal]1246.011
    TradePayables = [decimal]224.740; Accruals = [decimal]272.845; Payroll = [decimal]65.501
    CapexPayables = [decimal]32.265; Equity = [decimal]1529.328
    FinanceCurrent = [decimal]3.509; FinanceLong = [decimal]129.577
    GrossLeaseAsset = [decimal]1863.438; CurrentLease = [decimal]192.553; LongLease = [decimal]1909.922
    Goodwill = [decimal]381.750; Intangibles = [decimal]208.215; OtherAssets = [decimal]23.781
    DeferredTax = [decimal]86.430; OtherClaims = [decimal]44.656
    BasicShares = [decimal]92.232635; AverageBasic = [decimal]93.128; AverageDiluted = [decimal]93.666
    Repurchases = [decimal]30.000
}
$guide = @{ Growth = [decimal]0.043; EBIT = [decimal]605; WeekSales = [decimal]190; WeekEBIT = [decimal]20 }
$cashMinimumRatio = [decimal]0.01
$tax = [decimal]0.25
$sbc = [decimal]0.0033
$daBelowGross = [decimal]0.95
$fourthQuarterCapex = [decimal]45
$fourthQuarterRegularDA = [decimal]49
$coreWCReleaseFY25Q4 = [decimal]2.871
$settlement = [decimal]5.000
$paidDeposit = [decimal]1.3404312
$repurchaseTax = [decimal]0.01
$historicCohorts = [decimal[]]@(33,37,42)
$oldStores = 407
$cohortWeights = [decimal[]]@(0.35,0.75,0.81,0.85,0.88,0.91,0.93,0.94,0.95)
$goingConcern = [ordered]@{
    A = @{ Coupon = [decimal]0.0525; G = [decimal]0.03; Return = [decimal]0.14 }
    B = @{ Coupon = [decimal]0.0525; G = [decimal]0.025; Return = [decimal]0.115 }
    C = @{ Coupon = [decimal]0.0625; G = [decimal]0.02; Return = $treasury + $erp }
}
$distress = @{
    Period = 4; AR = [decimal]0.80; Inventory = [decimal]0.55; PPE = [decimal]0.30
    OtherProceeds = [decimal]40; Revolver = [decimal]200; LeaseClaims = [decimal]90; Costs = [decimal]45
}
$refuteEffects = [ordered]@{ R1 = [decimal]0.013726; R2 = [decimal]-0.003072; R3 = [decimal]-0.009722; C1 = [decimal]0 }
$publishedRefute = @{ A = [decimal]107.101168; B = [decimal]70.705708; C = [decimal]40.503110; D = [decimal]0 }
$originalModel = @{ A = [decimal]107.170098; B = [decimal]70.688001; C = [decimal]40.434893; D = [decimal]0 }

function Read-Stage([string]$Filename) {
    Get-Content -LiteralPath (Join-Path $PSScriptRoot (Join-Path '..' $Filename)) -Encoding UTF8 -Raw
}

function Amount([string]$Value) {
    [decimal]::Parse($Value.Trim().Replace([char]0x2212,[char]'-').Replace('$','').Replace('*',''),$invariant)
}

function Fmt([decimal]$Value, [string]$Style = 'F2') { $Value.ToString($Style,$invariant) }

function Near([decimal]$Actual, [decimal]$Expected, [decimal]$Tolerance = 0.000001) {
    if ([math]::Abs($Actual - $Expected) -gt $Tolerance) {
        throw "Check failed: expected $Expected, got $Actual (tolerance $Tolerance)."
    }
}

function Fiscal-End([int]$Year) {
    $latestPossibleClose = [datetime]::new($Year,12,31).AddDays(3)
    $latestPossibleClose.AddDays(-[int]$latestPossibleClose.DayOfWeek)
}

$knownFactor = ([decimal]1 + [decimal]0.10) * ([decimal]1 + [decimal]0.10)
Near ([decimal]121 / $knownFactor) ([decimal]100) 0

$modelText = Read-Stage '03-model.md'
$weighText = Read-Stage '02-weigh.md'
$refuteText = Read-Stage '04-refute.md'
$compareText = Read-Stage '05-compare.md'

$inputColumns = [ordered]@{
    Stores = 'Annual net openings'; Traffic = 'Comparable transactions'; Basket = 'Comparable basket'
    Gross = 'Gross margin'; SGA = 'SG&A excluding SBC'; DA = 'D&A'
    Closure = 'Closure and other operating costs'; Capex = 'Cash capex'; WC = 'Closing core WC'
}
foreach ($key in $inputColumns.Keys) {
    $label = [regex]::Escape($inputColumns[$key])
    $candidates = [regex]::Matches($modelText,"(?m)^\| $label \|([^|]+)\|([^|]+)\|([^|]+)\|")
    $driverRow = @($candidates | Where-Object { $_.Groups[1].Value.Split(',').Count -eq 10 })
    if ($driverRow.Count -ne 1) { throw "Could not identify driver $key." }
    for ($index = 0; $index -lt 3; $index++) {
        $column = $driverRow[0].Groups[$index + 1].Value.Split(',')
        if ($column.Count -ne 10) { throw "Wrong period count for $key." }
        $goingConcern[@('A','B','C')[$index]][$key] = [decimal[]]@($column | ForEach-Object { Amount $_ })
    }
}

$rate = $treasury + $erp
$discount = @([decimal]1)
for ($year = 1; $year -le 10; $year++) { $discount += $discount[-1] * ([decimal]1 + $rate) }
$shares = $balance.BasicShares + $balance.AverageDiluted - $balance.AverageBasic
$preliminaryDebt = $balance.FinanceCurrent + $balance.FinanceLong
$leaseCapital = $balance.GrossLeaseAsset - $balance.CurrentLease - $balance.LongLease
$otherOperating = $balance.Goodwill + $balance.Intangibles + $balance.OtherAssets + $balance.RestrictedCash - `
    $balance.DeferredTax - $balance.OtherClaims - $balance.CapexPayables
$coreSeptember = $balance.Receivables + $balance.Inventory + $balance.Prepaids - $balance.RestrictedCash - `
    $balance.TradePayables - $balance.Accruals - $balance.Payroll + $balance.CapexPayables
$salesRegularFY26 = $salesFY25 * ([decimal]1 + $guide.Growth)
$minimumCash = $cashMinimumRatio * $salesRegularFY26
$septemberCapital = $balance.PPE + $coreSeptember + $minimumCash + $leaseCapital + $otherOperating
Near ($septemberCapital - $preliminaryDebt + $balance.Cash - $minimumCash) $balance.Equity 0.000000001
$funding = $preliminaryDebt / $septemberCapital

$q4Sales = $salesRegularFY26 - $salesYTD26
$q4EBIT = $guide.EBIT - $ebitYTD26
$q4Weight = $q4Sales / $salesRegularFY26
$quarterStart = $quarterEnd.AddDays(1)
$regularDays = [decimal]91
$quarterDays = [decimal]((Fiscal-End 2026).AddDays(1) - $quarterStart).Days
$beforeDays = [decimal]($valuationDate.AddDays(1) - $quarterStart).Days
$afterRegularDays = $regularDays - $beforeDays
$extraDays = $quarterDays - $regularDays
$preDA = $fourthQuarterRegularDA * $beforeDays / $regularDays
$preCapex = $fourthQuarterCapex * $beforeDays / $quarterDays
$preWCRelease = $coreWCReleaseFY25Q4 * $beforeDays / $regularDays
$preInterest = $preliminaryDebt * $goingConcern.A.Coupon * $beforeDays / [decimal]365
$preNetIncome = ($q4EBIT * $beforeDays / $regularDays - $preInterest) * ([decimal]1 - $tax)
$unrestricted = $balance.Cash - $balance.Repurchases + $preNetIncome + $preDA - $preCapex + $preWCRelease + `
    $sbc * $q4Sales * $beforeDays / $regularDays
$remainingSettlement = $settlement - $paidDeposit
$excise = $balance.Repurchases * $repurchaseTax
$oldExcess = $unrestricted - $minimumCash - $settlement
$excess = $unrestricted - $minimumCash - $remainingSettlement - $excise
$openingWC = $coreSeptember + $minimumCash - $preWCRelease
$openingPPE = $balance.PPE + $preCapex - $preDA
$remainingFY26 = @{
    Sales = $q4Sales * $afterRegularDays / $regularDays + $guide.WeekSales
    EBIT = $q4EBIT * $afterRegularDays / $regularDays + $guide.WeekEBIT
    DA = $fourthQuarterRegularDA * ($afterRegularDays + $extraDays) / $regularDays
    Capex = $fourthQuarterCapex * ($afterRegularDays + $extraDays) / $quarterDays
}

function Equivalent-Stores([decimal[]]$Openings) {
    $total = [decimal]$oldStores
    for ($age = 0; $age -lt $Openings.Count; $age++) {
        $weight = $cohortWeights[[math]::Min($age,$cohortWeights.Count - 1)]
        $total += $weight * $Openings[$Openings.Count - 1 - $age]
    }
    return $total
}

function Project-FiscalYears([hashtable]$Case) {
    $cohorts = $historicCohorts
    $historicEquivalent = Equivalent-Stores $cohorts
    $salesPerEquivalent = $salesRegularFY26 / $historicEquivalent
    for ($index = 0; $index -lt 10; $index++) {
        $year = 2027 + $index
        $cohorts += $Case.Stores[$index]
        $currentEquivalent = Equivalent-Stores $cohorts
        $salesPerEquivalent *= ([decimal]1 + $Case.Traffic[$index] / [decimal]100) * ([decimal]1 + $Case.Basket[$index] / [decimal]100)
        $normalSales = $salesPerEquivalent * $currentEquivalent
        $fiscalStart = (Fiscal-End ($year - 1)).AddDays(1)
        $yearDays = [decimal]((Fiscal-End $year).AddDays(1) - $fiscalStart).Days
        $throughNovember = [decimal]([datetime]::new($year,12,1) - $fiscalStart).Days
        $daysMissed = [decimal]364 - $throughNovember
        $unearnedOpeningWeight = $cohortWeights[0] * $daysMissed / [decimal]364
        $historicalCoverage = $historicEquivalent - $historicCohorts[-1] * $unearnedOpeningWeight
        $coveredEquivalent = $currentEquivalent - $cohorts[-1] * $unearnedOpeningWeight
        $salesSeason = [decimal]1 - $daysMissed / $regularDays * $q4Weight
        $throughNovemberSales = $salesPerEquivalent * $coveredEquivalent * $salesSeason * $historicEquivalent / $historicalCoverage
        $allSales = $normalSales * ([decimal]1 + ($yearDays - [decimal]364) / $regularDays * $q4Weight)
        $margin = ($Case.Gross[$index] - $Case.SGA[$index] - $daBelowGross * $Case.DA[$index] - $Case.Closure[$index]) / [decimal]100 - $sbc
        [pscustomobject]@{
            Full = $normalSales; Prefix = $throughNovemberSales; December = $allSales - $throughNovemberSales
            DaysBeforeDecember = $throughNovember; TotalDays = $yearDays
            Margin = $margin; DA = $Case.DA[$index] / [decimal]100; Capex = $Case.Capex[$index] / [decimal]100
            Working = $Case.WC[$index] / [decimal]100 + $cashMinimumRatio
        }
    }
}

function Cash-Value([hashtable]$Case, [bool]$CalendarAligned, [decimal]$Surplus) {
    $fiscal = @(Project-FiscalYears $Case)
    $debt = $preliminaryDebt
    $wc = $openingWC
    $ppe = $openingPPE
    $equity = $ppe + $wc + $leaseCapital + $otherOperating - $debt
    $pv = [decimal]0
    for ($index = 0; $index -lt $fiscal.Count; $index++) {
        $current = $fiscal[$index]
        $sales = $current.Full
        $ebit = $sales * $current.Margin
        $da = $sales * $current.DA
        $capex = $sales * $current.Capex
        $workingBase = $sales
        if ($index -eq 0) {
            $sales = $remainingFY26.Sales + $current.Prefix
            $ebit = $remainingFY26.EBIT + $current.Prefix * $current.Margin
            $da = $remainingFY26.DA + $current.Prefix * $current.DA
            $capex = $remainingFY26.Capex + $current.Prefix * $current.Capex
        } elseif ($CalendarAligned) {
            $prior = $fiscal[$index - 1]
            $periodDays = ($valuationDate.AddYears($index + 1) - $valuationDate.AddYears($index)).Days
            Near ($prior.TotalDays - $prior.DaysBeforeDecember + $current.DaysBeforeDecember) $periodDays 0
            $sales = $prior.December + $current.Prefix
            $ebit = $prior.December * $prior.Margin + $current.Prefix * $current.Margin
            $da = $prior.December * $prior.DA + $current.Prefix * $current.DA
            $capex = $prior.December * $prior.Capex + $current.Prefix * $current.Capex
            $workingBase = $sales
        }
        $endingWorking = $workingBase * $current.Working
        if ($index -eq 9) {
            $terminalNOPAT = $ebit * ([decimal]1 + $Case.G) * ([decimal]1 - $tax)
            $terminalInvestment = $terminalNOPAT * $Case.G / $Case.Return
            $terminalWorkingUse = $endingWorking * $Case.G
            $capex = $da + ($terminalInvestment - $terminalWorkingUse) / ([decimal]1 + $Case.G)
        }
        $investment = $capex - $da + $endingWorking - $wc
        $borrowed = $funding * $investment
        $income = ($ebit - $debt * $Case.Coupon) * ([decimal]1 - $tax)
        $flow = $income - $investment + $borrowed
        $pv += $flow / $discount[$index + 1]
        $wc = $endingWorking
        $ppe += $capex - $da
        $debt += $borrowed
        $equity += $income - $flow
        Near ($ppe + $wc + $leaseCapital + $otherOperating) ($debt + $equity) 0.000000001
    }
    $terminalIncome = $terminalNOPAT - $debt * $Case.Coupon * ([decimal]1 - $tax)
    $terminalOwner = $terminalIncome - $terminalInvestment * ([decimal]1 - $funding)
    $terminalValue = $terminalOwner / ($rate - $Case.G)
    [pscustomobject]@{
        Value = [math]::Max([decimal]0,($pv + $terminalValue / $discount[10] + $Surplus) / $shares)
        PV = $pv; TV = $terminalValue; P11Investment = $terminalInvestment; P11Owner = $terminalOwner
    }
}

function Outcome-Rows([string]$Report) {
    $pattern = '(?m)^\| ([A-D]) \| ([^|]+?) \| (\d+\.\d+) \| \$(\d+\.\d{2}) \|'
    foreach ($row in [regex]::Matches($Report,$pattern)) {
        [pscustomobject]@{
            ID = $row.Groups[1].Value; Name = $row.Groups[2].Value
            Probability = Amount $row.Groups[3].Value; Value = Amount $row.Groups[4].Value
        }
    }
}

$refuteRows = @(Outcome-Rows $refuteText)
$compareRows = @(Outcome-Rows $compareText)
if ($refuteRows.Count -ne 4 -or $compareRows.Count -ne 4) { throw 'Each outcome table must have four rows.' }
$weighRows = @([regex]::Matches($weighText,'(?m)^\| ([A-D]) \| ([^|]+?) \| [^|]+ \| \*\*(0\.\d+)\*\* \|'))
if ($weighRows.Count -ne 4) { throw 'Weigh outcome table must have four rows.' }
$combined = [ordered]@{ Model = [decimal]0; R1 = [decimal]0; R2 = [decimal]0; R3 = [decimal]0; C1 = [decimal]0 }
$sumPrinted = [decimal]0
$probabilitySum = [decimal]0
$jsonRows = @()

$trailingSales = $salesFY25 + $salesYTD26 - $salesYTD25
$trailingEBIT = $ebitFY25 + $ebitYTD26 - $ebitYTD25
$trailingNet = $incomeFY25 + $incomeYTD26 - $incomeYTD25
'TTM revenue {0}, EBIT {1}, net income {2}' -f (Fmt $trailingSales 'F3'),(Fmt $trailingEBIT 'F3'),(Fmt $trailingNet 'F3')
'r {0}, shares {1}, L {2}, DF10 {3}' -f (Fmt $rate 'F4'),(Fmt $shares 'F6'),(Fmt $funding 'F9'),(Fmt ([decimal]1/$discount[10]) 'F9')
'R1 fund due {0}, R2 tax reserve {1}, unrestricted cash {2}, operating cash {3}, excess assets {4}' -f `
    (Fmt $remainingSettlement 'F7'),(Fmt $excise 'F3'),(Fmt $unrestricted 'F9'),(Fmt $minimumCash 'F9'),(Fmt $excess 'F9')
'FY2026 remaining sales {0}, EBIT {1}; FY27/28 closes {2:yyyy-MM-dd} / {3:yyyy-MM-dd}' -f `
    (Fmt $remainingFY26.Sales 'F6'),(Fmt $remainingFY26.EBIT 'F6'),(Fiscal-End 2027),(Fiscal-End 2028)

for ($index = 0; $index -lt $compareRows.Count; $index++) {
    $row = $compareRows[$index]
    $id = $row.ID
    $fromWeigh = $weighRows[$index].Groups
    $fromRefute = $refuteRows[$index]
    if ($id -ne $fromWeigh[1].Value -or $row.Name -cne $fromWeigh[2].Value -or
        $id -ne $fromRefute.ID -or $row.Name -cne $fromRefute.Name) { throw "Outcome identity changed for $id." }
    Near $row.Probability (Amount $fromWeigh[3].Value) 0
    Near $row.Probability $fromRefute.Probability 0
    Near $row.Value $fromRefute.Value 0
    Near ($row.Probability % [decimal]0.05) 0 0
    $current = [ordered]@{ Model = [decimal]0; R1 = [decimal]0; R2 = [decimal]0; R3 = [decimal]0; C1 = [decimal]0 }

    if ($goingConcern.Contains($id)) {
        $before = Cash-Value $goingConcern[$id] $false $oldExcess
        $corrected = Cash-Value $goingConcern[$id] $true $excess
        $current.Model = $before.Value
        $current.R1 = $before.Value + $paidDeposit / $shares
        $current.R2 = $current.R1 - $excise / $shares
        $current.R3 = $corrected.Value
        $current.C1 = $current.R3
        Near $current.Model $originalModel[$id]
        Near $current.R3 $publishedRefute[$id]
        $beforeKey = 'Model'
        foreach ($key in @('R1','R2','R3','C1')) {
            $stageLog = $refuteText
            if ($key -eq 'C1') { $stageLog = $compareText }
            $p = Fmt $row.Probability
            $old = Fmt $current[$beforeKey]
            $new = Fmt $current[$key]
            $arrow = [char]0x2192
            $logRow = '| {0} | {1} | {2} {3} {2} | ${4} {3} ${5} |' -f $key,$id,$p,$arrow,$old,$new
            if (!$stageLog.Contains($logRow)) { throw "Missing or inconsistent $key change log for $id." }
            $beforeKey = $key
        }
        '{0} | model {1:F9} | R1 {2:F9} | R2 {3:F9} | R3 and C1 {4:F9} | PV10 {5:F6} | TV {6:F6} | P11 investment {7:F6} | P11 owner {8:F6}' -f `
            $id,$current.Model,$current.R1,$current.R2,$current.R3,$corrected.PV,$corrected.TV,$corrected.P11Investment,$corrected.P11Owner
    } else {
        $proceeds = $distress.AR * $balance.Receivables + $distress.Inventory * $balance.Inventory + $distress.PPE * $balance.PPE + $distress.OtherProceeds
        $claims = $balance.TradePayables + $balance.Accruals + $balance.Payroll + $preliminaryDebt + $distress.Revolver + $distress.LeaseClaims + $distress.Costs
        $rawRecovery = ($proceeds - $claims) / ($discount[$distress.Period] * $shares)
        Near ([math]::Max([decimal]0,$rawRecovery)) $row.Value 0
        'D | proceeds {0:F6} | claims {1:F6} | unfloored per share {2:F9} | floored 0.00' -f $proceeds,$claims,$rawRecovery
    }

    Near ([decimal](Fmt $current.C1)) $row.Value 0
    foreach ($key in @('Model','R1','R2','R3','C1')) { $combined[$key] += $row.Probability * $current[$key] }
    $probabilitySum += $row.Probability
    $sumPrinted += $row.Probability * $row.Value
    $jsonName = ConvertTo-Json -InputObject $row.Name -Compress
    $jsonRows += ('  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $jsonName,(Fmt $row.Probability),(Fmt $row.Value))
}

$prior = 'Model'
foreach ($key in $refuteEffects.Keys) {
    $effect = $combined[$key] - $combined[$prior]
    Near $effect $refuteEffects[$key]
    '{0} weighted effect {1:+0.000000000;-0.000000000;0.000000000}' -f $key,$effect
    $prior = $key
}
Near $probabilitySum 1 0.000000001
Near ([decimal](Fmt $sumPrinted)) ([decimal](Fmt $combined.C1)) 0
'Probability sum {0}; weighted from printed outcomes {1}; weighted unrounded {2}; fair value {3}' -f `
    (Fmt $probabilitySum),(Fmt $sumPrinted 'F6'),(Fmt $combined.C1 'F9'),(Fmt $sumPrinted)

$json = "[`n" + ($jsonRows -join ",`n") + "`n]"
[object[]]$parsed = ConvertFrom-Json -InputObject $json
if ($parsed.Count -ne $compareRows.Count) { throw 'JSON row count mismatch.' }
for ($index = 0; $index -lt $parsed.Count; $index++) {
    $candidate = $parsed[$index]
    $row = $compareRows[$index]
    if (($candidate.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or $candidate.name -cne $row.Name) {
        throw "JSON fields or name mismatch for $($row.ID)."
    }
    Near ([decimal]$candidate.probability) $row.Probability 0
    Near ([decimal]$candidate.fair_value) $row.Value 0
}
$json
