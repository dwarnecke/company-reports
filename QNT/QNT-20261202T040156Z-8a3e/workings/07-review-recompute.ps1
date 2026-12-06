param([switch]$Annual)

$ErrorActionPreference = 'Stop'
$valuationDate = [datetime]'2026-12-01'
$baseRate = [decimal]0.0506 + [decimal]0.0462
$coupon = [decimal]0.09
$usTax = [decimal]0.24
$ukTax = [decimal]0.25
$ukPortion = [decimal]0.25
$usPortion = 1 - $ukPortion
$cashTaxFloor = [decimal]0.45
$usLossCapture = [decimal]0.156
$oldUkPool = [decimal]200
$usdPerPound = [decimal]1.0907 / [decimal]0.83543
$ukPool = [decimal]165.838 * $usdPerPound
$ukLimit = [decimal]5 * $usdPerPound
$weightedTax = $usTax * $usPortion + $ukTax * $ukPortion
$reserve = [decimal]100
$variableCash = [decimal]0.02
$filed = @{
    SeptemberCash = [decimal]1936.114; SeptemberEquity = [decimal]2919.836
    CurrentLicenseDebt = [decimal]4.607; LongLicenseDebt = [decimal]55.345; LicenseInterest = [decimal]3.974
    PPandE = [decimal]162.598; Intangibles = [decimal]101.027; Goodwill = [decimal]771.506
    LeaseAssets = [decimal]30.171; LeaseLiabilities = [decimal]31.995; CurrentLeaseLiability = [decimal]2.858
    Receivables = [decimal]3.254; RelatedReceivables = [decimal]0.336; WorkInProgress = [decimal]8.057
    OtherCurrentAssets = [decimal]39.894; SupplierPrepayments = [decimal]20.373; CustomerLease = [decimal]11.546
    Payables = [decimal]19.478; Accruals = [decimal]60.475; OtherLiabilities = [decimal]0.605
    Q2Financing = [decimal]1513.256; Q3Financing = [decimal]1468.336
    Q2Withholding = [decimal]91.984; Q3Withholding = [decimal]130.780
    GrossDTA = [decimal]55.676; LossDTA = [decimal]54.546
    ClassA = 45555575; ClassB = 220260482; Commerce = 2369528; LegacyRSUs = 189452; RSUs = 5584728; Options = 122791
}
$p1 = @{
    Guidance = [decimal[]]@(31, 34); YTDSales = [decimal]22.285; Q4Software = [decimal]1.05
    FY27Access = [decimal]56; FY27Hardware = [decimal]18; FY27Software = [decimal]3
    ProductMargins = [decimal[]]@(.36, .30, .65); Wc = [decimal]0.15; Lease = [decimal]5.773
    Q4Costs = [decimal[]]@(102, 16, 22); FY27Costs = [decimal[]]@(435, 66, 88)
    Q4Investment = [decimal[]]@(28, 9.75, .4); FY27Investment = [decimal[]]@(118, 43, 1.6)
}
$ttmInputs = [ordered]@{
    Revenue = [decimal[]]@(30.931,22.285,23.908); EBIT = [decimal[]]@(-199.295,-764.992,-133.841)
    NetIncome = [decimal[]]@(-192.561,-850.964,-139.442); DA = [decimal[]]@(29.775,27.868,22.442)
    Capex = [decimal[]]@(65.077,64.705,61.021); SBC = [decimal[]]@(0,484.699,0)
    CFO = [decimal[]]@(-160.273,-229.912,-96.859); License = [decimal[]]@(10,0,0)
}
$q2Capex = [decimal]39.177
$q2DA = [decimal]18.460
$q2Cfo = [decimal]-129.085
$cases = [ordered]@{
    R = @{ Name = 'Research Supplier'; Probability = [decimal]0.45; G = [decimal]0.030; Years = 10; Freeze = 8; P5 = 120; P10 = 200 }
    C = @{ Name = 'Competitive Utility'; Probability = [decimal]0.20; G = [decimal]0.035; Years = 10; Freeze = 8; P5 = 300; P10 = 1200 }
    U = @{ Name = 'Protected Platform'; Probability = [decimal]0.15; G = [decimal]0.040; Years = 20; Freeze = 17; P5 = 600; P10 = 3600 }
    P = @{ Name = 'Software Pivot'; Probability = [decimal]0.10; G = [decimal]0.025; Years = 10; Freeze = 8; P5 = 60; P10 = 100 }
    F = @{ Name = 'Financial Failure'; Probability = [decimal]0.10; Years = 5; Recovery = [decimal[]]@(50,35,-57,-45) }
}
$reported = @{
    R = [decimal]2.6400604788; C = [decimal]-1.9762369692; U = [decimal]13.3365027223
    P = [decimal]3.2778552613; F = [decimal]-0.0397653870
}
$reportedWeightedEffects = [decimal[]]@(-.002179, -.448666, .007392)
$expectedFinalCents = [decimal[]]@(2.64, 0.00, 13.34, 3.28, 0.00)
$expectedSensitivities = @{
    R = [decimal[]]@(2.62, 2.67, 2.64, 2.53); C = [decimal[]]@(-1.86, -2.02, -2.02, -5.12)
    U = [decimal[]]@(18.61, 9.47, 13.03, 17.43); P = [decimal[]]@(3.25, 3.31, 3.28, 3.24)
}
$expectedLog = [ordered]@{
    'R1:R' = [decimal[]]@(2.63,2.63); 'R1:C' = [decimal[]]@(-1.98,-1.99); 'R1:P' = [decimal[]]@(3.28,3.27)
    'R2:U' = [decimal[]]@(16.32,13.33)
    'R3:R' = [decimal[]]@(2.63,2.64); 'R3:C' = [decimal[]]@(-1.99,-1.98)
    'R3:U' = [decimal[]]@(13.33,13.34); 'R3:P' = [decimal[]]@(3.27,3.28)
    'C9:P' = [decimal[]]@(3.28,3.28)
}

$control = [decimal]100
foreach ($period in 1..2) { $control *= [decimal]0.8 }
if ($control -ne 64) { throw 'Two-period discount control failed.' }

$debtOpening = $filed.CurrentLicenseDebt + $filed.LongLicenseDebt + $filed.LicenseInterest
$q3Cfo = $ttmInputs.CFO[1] - $q2Cfo
$q3Capex = $ttmInputs.Capex[1] - $q2Capex
$q3DA = $ttmInputs.DA[1] - $q2DA
$excess = $filed.SeptemberCash + ($q3Cfo - $q3Capex) * 2 / 3 - $reserve
$lendingShare = $debtOpening / ($filed.SeptemberEquity + $debtOpening - $filed.SeptemberCash + $reserve)
$shareUnits = ($filed.ClassA + $filed.ClassB - $filed.Commerce + $filed.LegacyRSUs + $filed.RSUs + $filed.Options) / [decimal]1000000
$plantOpening = $filed.PPandE + $filed.Intangibles + ($q3Capex - $q3DA) * 2 / 3
$fixedAssets = $filed.Goodwill + $filed.LeaseAssets - $filed.LeaseLiabilities
$opAssets = $filed.Receivables + $filed.RelatedReceivables + $filed.WorkInProgress + $filed.OtherCurrentAssets + $filed.SupplierPrepayments
$opLiabilities = $filed.Payables + $filed.Accruals + $filed.OtherLiabilities - $filed.CurrentLeaseLiability - $filed.CurrentLicenseDebt - $filed.LicenseInterest
$workingOpening = $reserve + $opAssets - $opLiabilities + $filed.CustomerLease
$openingEquity = $workingOpening + $plantOpening + $fixedAssets - $debtOpening
$q3NetFinancing = $filed.Q3Financing - $filed.Q2Financing
$q3Withholding = $filed.Q3Withholding - $filed.Q2Withholding
if ($q3NetFinancing -ne [decimal]-44.920 -or $q3Withholding -ne [decimal]38.796 -or ($filed.GrossDTA - $filed.LossDTA) -ne [decimal]1.130) { throw 'R4 or R5 did not reconcile.' }
Write-Output ('R4 Q3 net financing and withholding cash paid: {0}, {1}; R5 gross DTA and loss component: {2}, {3}.' -f $q3NetFinancing,$q3Withholding,$filed.GrossDTA,$filed.LossDTA)
Write-Output "Opening excess assets $excess, shares $shareUnits, leverage $lendingShare, rate $baseRate, UK loss anchor $ukPool, UK allowance $ukLimit."
$ttm = [ordered]@{}
foreach ($line in $ttmInputs.Keys) { $ttm[$line] = $ttmInputs[$line][0] + $ttmInputs[$line][1] - $ttmInputs[$line][2] }
Write-Output ('Historical baseline ' + ($ttm | ConvertTo-Json -Compress))

# Only import the raw P2+ driver text from Model. No valuation output or function is loaded.
$rawDriverText = Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-model-dcf.ps1') -Raw
$driverBlocks = [regex]::Matches($rawDriverText, "(?ms)^    ([RCUP]) = @\{[^\r\n]+Rows = @'\r?\n(.*?)\r?\n'@ \}")
$drivers = @{}
foreach ($block in $driverBlocks) {
    $caseId = $block.Groups[1].Value
    $drivers[$caseId] = @($block.Groups[2].Value -split '\r?\n' | ForEach-Object {
        $fields = [decimal[]]($_.Trim() -split '\s+')
        if ($fields.Count -ne 18) { throw "Wrong driver count for $caseId." }
        ,$fields
    })
    if ($drivers[$caseId].Count -ne $cases[$caseId].Years - 1) { throw "Wrong horizon for $caseId." }
}
if ($drivers.Count -ne 4) { throw 'Missing driver blocks.' }

$q4 = ($p1.Guidance[0] + $p1.Guidance[1]) / 2 - $p1.YTDSales
$firstRevenue = [decimal[]]@((($q4 - $p1.Q4Software) / 3 + $p1.FY27Access * 11 / 12),
    $p1.FY27Hardware, ($p1.Q4Software / 3 + $p1.FY27Software * 11 / 12))
$firstCost = [decimal]0
foreach ($i in 0..2) { $firstCost += $p1.Q4Costs[$i] / 3 + $p1.FY27Costs[$i] * 11 / 12 }
$firstCapex, $firstDA, $firstOther = foreach ($i in 0..2) { $p1.Q4Investment[$i] / 3 + $p1.FY27Investment[$i] * 11 / 12 }

function Get-CashTax {
    param([decimal]$EBIT, [decimal]$Interest, [decimal]$USLoss, [decimal]$UKLoss, [decimal]$UKAllowance)
    $usProfit = $EBIT * $usPortion - $Interest
    $ukProfit = $EBIT * $ukPortion
    $usPositive = [math]::Max([decimal]0, $usProfit)
    $ukPositive = [math]::Max([decimal]0, $ukProfit)
    $deductUS = [math]::Min($USLoss, [decimal]0.8 * $usPositive)
    $deductUK = [math]::Min($UKLoss, ($ukPositive + [math]::Min($UKAllowance, $ukPositive)) / 2)
    $tax = [math]::Max($cashTaxFloor, ($usPositive - $deductUS) * $usTax + ($ukPositive - $deductUK) * $ukTax)
    [decimal[]]@($tax, ($USLoss - $deductUS + ($usPositive - $usProfit) * $usLossCapture),
        ($UKLoss - $deductUK + $ukPositive - $ukProfit))
}

function Get-ReviewValue {
    param([string]$Id, [decimal]$Rate, [decimal]$FundingShare, [int]$Step, [switch]$Freeze)
    $case = $cases[$Id]
    $growth = 1 + $case.G
    $terminalReturn = $Rate
    $capexCalibrationReturn = $baseRate
    if ($Id -eq 'U' -and $Step -lt 2) { $terminalReturn = $capexCalibrationReturn = [decimal]0.14 }
    $allowance = [decimal]0
    $ukLoss = $oldUkPool
    if ($Step -ge 3) { $allowance = $ukLimit; $ukLoss = $ukPool }
    $usLoss = [decimal]0
    $debt = $debtOpening
    $plant = $plantOpening
    $working = $workingOpening
    $equity = $openingEquity
    $periodDiscount = [decimal]1 / (1 + $Rate)
    $df = [decimal]1
    $explicitPV = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()

    for ($period = 1; $period -le $case.Years; $period++) {
        if ($period -eq 1) {
            $products = $firstRevenue; $margins = $p1.ProductMargins; $cost = $firstCost
            $capex = $firstCapex; $da = $firstDA; $other = $firstOther; $wcRate = $p1.Wc
            $customerLease = $p1.Lease; $retire = [decimal]0
        } else {
            $d = $drivers[$Id][$period - 2]
            $products = [decimal[]]@(($d[0] * $d[1]), ($d[2] * $d[3]), ($d[4] * $d[5]))
            $margins = $d[6..8]; $cost = $d[9] + $d[10] + $d[11]
            $capex = $d[13]; $da = $d[14]; $wcRate = $d[15]; $retire = $d[17]
            $other = $d[16] * ($products[0] + $products[1] + $products[2])
            $customerLease = [decimal]0
            if ($period -eq 2) { $customerLease = [decimal]1.444 }
        }
        $sales = $products[0] + $products[1] + $products[2]
        $ebit = -$cost
        foreach ($i in 0..2) { $ebit += $products[$i] * $margins[$i] }
        if ($Freeze -and $period -gt $case.Freeze) {
            $reference = $rows[$case.Freeze - 1]
            $scale = $sales / $reference.Sales
            $ebit = $reference.EBIT * $scale; $capex = $reference.Capex * $scale; $da = $reference.DA * $scale
            $wcRate = $reference.WcRate
        }
        $variableReserve = $variableCash * $sales
        $trade = $wcRate * $sales + $customerLease
        $nextWorking = $trade + [math]::Max($reserve, $variableReserve)
        $growingWorking = $nextWorking
        if ($Step -ge 1) { $growingWorking = $trade + $variableReserve }
        $wcChange = $nextWorking - $working
        if ($period -eq $case.Years -and -not $Freeze) {
            $terminalWc = $case.G * $growingWorking
            $calibrationInvestment = $ebit * $growth * (1 - $weightedTax) * ($case.G / $capexCalibrationReturn)
            $capex = $da - $other + ($calibrationInvestment - $terminalWc) / $growth
        }
        $interest = $debt * $coupon
        $tax, $usLoss, $ukLoss = Get-CashTax $ebit $interest $usLoss $ukLoss $allowance
        $ni = $ebit - $interest - $tax
        $netInvestment = $capex + $other - $da + $wcChange
        $netBorrow = [math]::Max(-$debt, $FundingShare * $netInvestment)
        $cash = $ni + $da - $capex - $other - $wcChange + $netBorrow
        $debt += $netBorrow
        $plant += $capex + $other - $da - $retire
        $equity += $ni - $retire - $cash
        $capital = $plant + $nextWorking + $fixedAssets
        if ([math]::Abs($capital - $debt - $equity) -gt [decimal]0.000001 -or $plant -lt 0) { throw "Balance mismatch: $Id P$period." }
        $working = $nextWorking
        $df *= $periodDiscount
        $explicitPV += $df * $cash
        $rows.Add([pscustomobject]@{ Period = $period; End = $valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            Sales = $sales; EBIT = $ebit; Tax = $tax; NI = $ni; Capex = $capex; DA = $da; Other = $other; WcRate = $wcRate
            WcChange = $wcChange; GrowingWorking = $growingWorking; NetBorrow = $netBorrow; FCFE = $cash; DF = $df
            InvestedCapital = $capital; Debt = $debt; Equity = $equity; ProductiveAssets = $plant })
    }
    if ($rows[4].Sales -ne $case.P5 -or $rows[9].Sales -ne $case.P10) { throw "Revenue anchor mismatch: $Id." }

    $last = $rows[$case.Years - 1]
    $terminalEbit = $last.EBIT * $growth
    $terminalNopat = $terminalEbit * (1 - $weightedTax)
    $terminalWc = $last.GrowingWorking * $case.G
    $terminalInvestment = $terminalNopat * ($case.G / $terminalReturn)
    if ($Freeze) { $terminalInvestment = ($last.Capex + $last.Other - $last.DA) * $growth + $terminalWc }
    $terminalNetBorrow = $terminalInvestment * $FundingShare
    $terminalNi = $terminalNopat - $debt * $coupon * (1 - $usTax)
    $terminalFcfe = $terminalNi - $terminalInvestment + $terminalNetBorrow
    $gordon = $terminalFcfe / ($Rate - $case.G)

    # Directly sum the terminal stream, including the actual interest path and loss utilization.
    # 650 years is enough for the checked rate and growth paths to converge below $0.000001m.
    $continuation = [decimal]0
    $terminalFactor = [decimal]1
    $futureEbit = $terminalEbit
    $futureInvestment = $terminalInvestment
    for ($period = 1; $period -le 650; $period++) {
        $interest = $debt * $coupon
        $tax, $usLoss, $ukLoss = Get-CashTax $futureEbit $interest $usLoss $ukLoss $allowance
        $borrowing = $FundingShare * $futureInvestment
        $receipt = $futureEbit - $interest - $tax - $futureInvestment + $borrowing
        $terminalFactor *= $periodDiscount
        $continuation += $terminalFactor * $receipt
        $debt += $borrowing
        $futureInvestment *= $growth
        $futureEbit *= $growth
    }
    $raw = ($explicitPV + $df * $continuation + $excess) / $shareUnits
    [pscustomobject]@{ Raw = $raw; Value = [math]::Max([decimal]0, $raw); Rows = $rows; ExplicitPV = $explicitPV
        TerminalAdjustedPV = $df * $continuation; GordonPV = $df * $gordon; TerminalFCFE = $terminalFcfe
        NOPAT = $terminalNopat; TerminalReinvest = $terminalInvestment; ProductiveReinvest = $terminalInvestment - $terminalWc }
}

$waterfall = [decimal]0
foreach ($claim in $cases.F.Recovery) { $waterfall += $claim }
$failurePV = $waterfall
$failureDiscount = [decimal]1 / (1 + $baseRate)
foreach ($period in 1..$cases.F.Years) { $failurePV *= $failureDiscount }
$failureRaw = $failurePV / $shareUnits
$failureFloor = [math]::Max([decimal]0, $failureRaw)
$runs = @{}
$weighted = [decimal[]]::new(4)
foreach ($step in 0..3) {
    $runs[$step] = @{ F = [pscustomobject]@{ Raw = $failureRaw; Value = $failureFloor } }
    foreach ($id in $cases.Keys) {
        if ($id -ne 'F') { $runs[$step][$id] = Get-ReviewValue $id $baseRate $lendingShare $step }
        $weighted[$step] += $runs[$step][$id].Value * $cases[$id].Probability
    }
    Write-Output "Step $step weighted $($weighted[$step])."
    if ($step -gt 0) {
        $effect = $weighted[$step] - $weighted[$step - 1]
        if ([math]::Round($effect, 6) -ne $reportedWeightedEffects[$step - 1]) { throw "Finding R$step effect mismatch." }
        Write-Output "R$step effect $effect."
    }
}

$oldPivot = $runs[0].P
$plant = $oldPivot.Rows[9].ProductiveAssets
$productiveChange = $oldPivot.ProductiveReinvest
$firstNegative = 0
for ($period = 11; $period -le 200; $period++) {
    $plant += $productiveChange
    if ($plant -lt 0) { $firstNegative = $period; break }
    $productiveChange *= 1 + $cases.P.G
}
if ($firstNegative -ne 105 -or $runs[3].P.ProductiveReinvest -le 0) { throw 'Reserve correction failed.' }
Write-Output "Original P productive assets first negative in P$firstNegative; corrected terminal productive investment $($runs[3].P.ProductiveReinvest)."

foreach ($entry in $expectedLog.GetEnumerator()) {
    $finding, $id = $entry.Key -split ':'
    $beforeStep = 3
    $afterStep = 3
    if ($finding.StartsWith('R')) { $afterStep = [int]$finding.Substring(1); $beforeStep = $afterStep - 1 }
    $before = [math]::Round($runs[$beforeStep][$id].Raw, 2)
    $after = [math]::Round($runs[$afterStep][$id].Raw, 2)
    if ($before -ne $entry.Value[0] -or $after -ne $entry.Value[1]) { throw "Earlier change-log mismatch: $($entry.Key)." }
    Write-Output "Change log $finding $id $before to $after; probability $($cases[$id].Probability)."
}

$totalProbability = [decimal]0
$printedWeighted = [decimal]0
$printed = [System.Collections.Generic.List[object]]::new()
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $result = $runs[3][$id]
    if ($id -notmatch '^[RCUPF]$' -or $case.Name -notmatch '^\S+( \S+){1,2}$' -or $null -eq $result.Value) { throw "Incomplete outcome: $id." }
    if ($case.Probability % [decimal]0.05 -ne 0) { throw "Probability grid mismatch: $id." }
    $totalProbability += $case.Probability
    if ([math]::Abs($result.Raw - $reported[$id]) -gt [decimal]0.00000001) { throw "Prior stage value mismatch: $id." }
    $cents = [math]::Round($result.Value, 2)
    if ($cents -ne $expectedFinalCents[$printed.Count]) { throw "Printed value mismatch: $id." }
    $printedWeighted += $cents * $case.Probability
    $printed.Add([ordered]@{ name = $case.Name; probability = $case.Probability; fair_value = $cents })
    Write-Output "Final $id raw $($result.Raw); floored $cents; explicit PV $($result.ExplicitPV); terminal PV before adjustments $($result.GordonPV); adjusted $($result.TerminalAdjustedPV); terminal owner cash $($result.TerminalFCFE); terminal reinvestment $($result.TerminalReinvest)."
    if ($id -ne 'F') {
        $sensitivity = @(
            (Get-ReviewValue $id ($baseRate - [decimal]0.01) $lendingShare 3),
            (Get-ReviewValue $id ($baseRate + [decimal]0.01) $lendingShare 3),
            (Get-ReviewValue $id $baseRate 0 3),
            (Get-ReviewValue $id $baseRate $lendingShare 3 -Freeze)
        )
        foreach ($i in 0..3) {
            if ([math]::Round($sensitivity[$i].Raw, 2) -ne $expectedSensitivities[$id][$i]) {
                throw "Sensitivity mismatch: $id, $i, actual $($sensitivity[$i].Raw), expected $($expectedSensitivities[$id][$i])."
            }
        }
        Write-Output ('{0} sensitivities, raw: {1}.' -f $id, ($sensitivity.Raw -join ' / '))
        if ($Annual) { $result.Rows | ConvertTo-Csv -NoTypeInformation | Write-Output }
    }
}
Write-Output ('Shared P1 ' + ($runs[3].R.Rows[0] | ConvertTo-Json -Compress))
Write-Output "F residual $waterfall; PV $failurePV."
if ([math]::Abs($totalProbability - 1) -gt [decimal]0.000000001 -or [math]::Round($printedWeighted, 2) -ne [math]::Round($weighted[3], 2)) {
    throw 'Printed weighted fair value or total probabilities failed.'
}
Write-Output "Probability total $totalProbability; printed table weighted $printedWeighted."

$jsonLines = foreach ($row in $printed) {
    $nameJson = ConvertTo-Json -InputObject $row.name -Compress
    $probability = $row.probability.ToString('0.00', [cultureinfo]::InvariantCulture)
    $fairValue = $row.fair_value.ToString('0.00', [cultureinfo]::InvariantCulture)
    '  {{"name": {0}, "probability": {1}, "fair_value": {2}}}' -f $nameJson, $probability, $fairValue
}
$json = "[`n" + ($jsonLines -join ",`n") + "`n]"
$decoded = ConvertFrom-Json -InputObject $json
if ($decoded.Count -ne $printed.Count) { throw 'Invalid JSON array length.' }
for ($i = 0; $i -lt $decoded.Count; $i++) {
    $object = $decoded[$i]
    if (($object.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $object.name -cne $printed[$i].name -or
        [decimal]$object.probability -ne $printed[$i].probability -or [decimal]$object.fair_value -ne $printed[$i].fair_value) {
        throw "JSON and printed table disagree at index $i."
    }
}
Write-Output $json
