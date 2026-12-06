# Adobe Inc. (ADBE) review-stage independent audit
# Units: USD millions except per-share values, shares (millions), and rates.
# Driver arrays are imported from the refute working solely to avoid retyping them;
# all schedules, terminal values, discounting, and JSON checks below are recomputed
# by separate review-stage functions.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { [decimal]$x }
function Assert-Equal([string]$label, $actual, $expected) {
    if ($actual -ne $expected) { throw "$label actual=$actual expected=$expected" }
}
function Assert-Near([string]$label, [decimal]$actual, [decimal]$expected, [decimal]$tolerance) {
    if ([math]::Abs($actual - $expected) -gt $tolerance) {
        throw "$label actual=$actual expected=$expected tolerance=$tolerance"
    }
}
function Review-DiscountFactors([decimal]$rate, [int]$periods) {
    [decimal]$factor = 1
    $result = @()
    foreach ($period in 1..$periods) {
        $factor = $factor * (1 + $rate)
        $result += (1 / $factor)
    }
    return ,$result
}

# Required known arithmetic test.
Assert-Equal 'known arithmetic' ((D '100') + (D '25') - (D '10')) (D '115')
Write-Output 'Known arithmetic: 100 + 25 - 10 = 115 (PASS)'

# Reuse the prior stage's stated driver arrays, not its calculated results.
$null = . "$PSScriptRoot\04-refute-recompute.ps1"

# Final reviewed constants.
$reviewDate = [datetime]'2026-11-09'
$reviewR = (D '0.0488') + (D '0.0441')
$reviewShares = D '389.7'
$reviewExcessAssets = D '2299'
$reviewOpeningDebt = D '6363'
$reviewOpeningIC = D '15828'
$reviewL = $reviewOpeningDebt / $reviewOpeningIC
$reviewInterest = @('0.042','0.045','0.048','0.050','0.050','0.050','0.050','0.050','0.050','0.050') | ForEach-Object { D $_ }
$reviewTax = @('0.225','0.226','0.227','0.228','0.229','0.230','0.230','0.230','0.230','0.230') | ForEach-Object { D $_ }
$reviewOpeningCM = D '17822'
$reviewOpeningBP = D '7258'
$reviewOpeningOther = D '890'
$reviewOpeningRevenue = $reviewOpeningCM + $reviewOpeningBP + $reviewOpeningOther
$reviewOR = @{ A=D '0.015'; B=D '0.010'; C=D '0.005'; D=D '0.005'; E=D '0.000' }
$reviewTTMSbcExpense = (D '1942') + (D '1584') - (D '1453')
$reviewTTMSbcCashFlowAdjustment = (D '1942') + (D '1582') - (D '1453')

Assert-Equal 'r' $reviewR (D '0.0929')
Assert-Equal 'opening invested capital' $reviewOpeningIC (D '15828')
Assert-Near 'L' $reviewL (D '0.402009097801364670') (D '0.000000000000000001')
Assert-Equal 'TTM SBC expense' $reviewTTMSbcExpense (D '2073')
Assert-Equal 'TTM SBC cash-flow adjustment' $reviewTTMSbcCashFlowAdjustment (D '2071')

function Review-Outcome([string]$id) {
    $driver = $paths[$id]
    $discounts = Review-DiscountFactors $reviewR 10
    $rows = @()
    [decimal]$cm = $reviewOpeningCM
    [decimal]$bp = $reviewOpeningBP
    [decimal]$other = $reviewOpeningOther
    [decimal]$priorRevenue = $reviewOpeningRevenue
    [decimal]$debt = $reviewOpeningDebt
    [decimal]$investedCapital = $reviewOpeningIC
    [decimal]$explicitPV = 0

    foreach ($index in 0..9) {
        [decimal]$cmGrowth = $driver.CG[$index]
        [decimal]$bpGrowth = $driver.DG[$index]
        [decimal]$otherGrowth = $driver.OG[$index]

        if ($index -eq 0) {
            # 18 future days of guided Q4 plus 347 days grown from the Q4 annualized base.
            $cm = (D '4680') * (D '18') / (D '91') + (D '4680') * 4 * (D '347') / (D '365') * (1 + $cmGrowth / 2)
            $bp = (D '1940') * (D '18') / (D '91') + (D '1940') * 4 * (D '347') / (D '365') * (1 + $bpGrowth / 2)
            $other = (D '205') * (D '18') / (D '91') + (D '205') * 4 * (D '347') / (D '365') * (1 + $otherGrowth / 2)
        } else {
            $cm = $cm * (1 + $cmGrowth)
            $bp = $bp * (1 + $bpGrowth)
            $other = $other * (1 + $otherGrowth)
        }

        [decimal]$revenue = $cm + $bp + $other
        [decimal]$operatingIncome = $revenue * [decimal]$driver.OM[$index]
        [decimal]$interestExpense = $debt * $reviewInterest[$index]
        [decimal]$pretaxIncome = $operatingIncome - $interestExpense
        [decimal]$cashTax = if ($pretaxIncome -gt 0) { $pretaxIncome * $reviewTax[$index] } else { 0 }
        [decimal]$netIncome = $pretaxIncome - $cashTax
        [decimal]$da = $revenue * [decimal]$driver.DA[$index]
        [decimal]$capex = $revenue * [decimal]$driver.CX[$index]
        [decimal]$workingCapital = (D '-0.10') * ($revenue - $priorRevenue)
        [decimal]$otherReinvestment = $revenue * $reviewOR[$id]
        [decimal]$netInvestment = $capex - $da + $workingCapital + $otherReinvestment
        [decimal]$netBorrowing = $reviewL * $netInvestment
        [decimal]$ownerCash = $netIncome + $da - $capex - $workingCapital - $otherReinvestment + $netBorrowing

        $investedCapital = $investedCapital + $netInvestment
        $debt = $debt + $netBorrowing
        [decimal]$equity = $investedCapital - $debt
        Assert-Near "$id P$($index + 1) balance" ($debt + $equity) $investedCapital (D '0.000000000001')

        [decimal]$pvOwnerCash = $ownerCash * $discounts[$index]
        $explicitPV = $explicitPV + $pvOwnerCash
        $rows += [pscustomobject]@{
            Period=$index + 1
            End=$reviewDate.AddYears($index + 1).ToString('yyyy-MM-dd')
            CM=$cm; BP=$bp; Other=$other; Revenue=$revenue
            OperatingIncome=$operatingIncome; Interest=$interestExpense; Tax=$cashTax; NetIncome=$netIncome
            DA=$da; Capex=$capex; WorkingCapital=$workingCapital; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            InvestedCapital=$investedCapital; Debt=$debt; DiscountFactor=$discounts[$index]; PVOwnerCash=$pvOwnerCash
        }
        $priorRevenue = $revenue
    }

    $last = $rows[-1]
    [decimal]$terminalGrowth = $driver.g
    [decimal]$terminalRonic = if ($driver.ronic -eq 'r') { $reviewR } else { D $driver.ronic }
    [decimal]$terminalRevenue = $last.Revenue * (1 + $terminalGrowth)
    [decimal]$terminalOperatingIncome = $terminalRevenue * [decimal]$driver.OM[9]
    [decimal]$baseNopat = $last.OperatingIncome * (1 - $reviewTax[9])
    [decimal]$terminalReinvestmentRate = $terminalGrowth / $terminalRonic
    [decimal]$terminalNetInvestment = $baseNopat * $terminalReinvestmentRate
    [decimal]$terminalDA = $terminalRevenue * ($last.DA / $last.Revenue)
    [decimal]$terminalCapex = $terminalRevenue * ($last.Capex / $last.Revenue)
    [decimal]$terminalWorkingCapital = (D '-0.10') * ($terminalRevenue - $last.Revenue)
    [decimal]$terminalOtherReinvestment = $terminalNetInvestment - ($terminalCapex - $terminalDA + $terminalWorkingCapital)
    [decimal]$terminalInterest = $last.Debt * (D '0.050')
    [decimal]$terminalPretax = $terminalOperatingIncome - $terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $reviewTax[9] } else { 0 }
    [decimal]$terminalNetIncome = $terminalPretax - $terminalTax
    [decimal]$terminalBorrowing = $reviewL * $terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNetIncome + $terminalDA - $terminalCapex - $terminalWorkingCapital - $terminalOtherReinvestment + $terminalBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($reviewR - $terminalGrowth)
    [decimal]$pvTerminal = $terminalValue * $discounts[9]
    [decimal]$equityValue = $explicitPV + $pvTerminal + $reviewExcessAssets
    [decimal]$perShare = $equityValue / $reviewShares

    return [pscustomobject]@{
        ID=$id; Name=$driver.Name; Probability=$driver.P; Rows=$rows
        ExplicitPV=$explicitPV; TerminalRevenue=$terminalRevenue; TerminalDA=$terminalDA
        TerminalCapex=$terminalCapex; TerminalWorkingCapital=$terminalWorkingCapital
        TerminalOtherReinvestment=$terminalOtherReinvestment; TerminalNetInvestment=$terminalNetInvestment
        TerminalBorrowing=$terminalBorrowing; TerminalOwnerCash=$terminalOwnerCash
        TerminalValue=$terminalValue; PVTerminal=$pvTerminal; EquityValue=$equityValue; PerShare=$perShare
    }
}

$reviewed = [ordered]@{}
foreach ($id in @('A','B','C','D','E')) { $reviewed[$id] = Review-Outcome $id }

# Failure mechanism: owner contributions are period-end cash flows; common equity is floored at zero.
$failureDiscounts = Review-DiscountFactors $reviewR 2
$failurePV1 = (D '-2000') * $failureDiscounts[0]
$failurePV2 = (D '-1000') * $failureDiscounts[1]
$failureUnfloored = ($failurePV1 + $failurePV2) / $reviewShares
$failurePerShare = [decimal]0

$priorExact = @{
    A=D '486.794164'; B=D '369.831924'; C=D '208.826836';
    D=D '238.411838'; E=D '99.914657'; F=D '0'
}
$finalCents = @{
    A=D '486.79'; B=D '369.83'; C=D '208.83';
    D=D '238.41'; E=D '99.91'; F=D '0.00'
}
$probability = @{ A=D '0.270'; B=D '0.460'; C=D '0.150'; D=D '0.055'; E=D '0.060'; F=D '0.005' }

foreach ($id in @('A','B','C','D','E')) {
    Assert-Near "$id prior exact value" $reviewed[$id].PerShare $priorExact[$id] (D '0.0000005')
    $rounded = [decimal]::Round($reviewed[$id].PerShare, 2, [MidpointRounding]::AwayFromZero)
    Assert-Equal "$id final cents" $rounded $finalCents[$id]
}
Assert-Equal 'F floor' $failurePerShare $finalCents.F

[decimal]$probabilitySum = 0
[decimal]$weightedFull = 0
[decimal]$weightedDisplayed = 0
foreach ($id in @('A','B','C','D','E')) {
    $probabilitySum = $probabilitySum + $probability[$id]
    $weightedFull = $weightedFull + $probability[$id] * $reviewed[$id].PerShare
    $weightedDisplayed = $weightedDisplayed + $probability[$id] * $finalCents[$id]
}
$probabilitySum = $probabilitySum + $probability.F
$weightedFull = $weightedFull + $probability.F * $failurePerShare
$weightedDisplayed = $weightedDisplayed + $probability.F * $finalCents.F
Assert-Near 'probability sum' $probabilitySum (D '1') (D '0.000000001')
Assert-Equal 'weighted value from full schedules' ([decimal]::Round($weightedFull,2,[MidpointRounding]::AwayFromZero)) (D '351.99')
Assert-Equal 'weighted value from displayed values' ([decimal]::Round($weightedDisplayed,2,[MidpointRounding]::AwayFromZero)) (D '351.99')

# Verify prior change-log coverage and final-table transcription.
$refuteReport = Get-Content "$PSScriptRoot\..\04-refute.md" -Raw
$compareReport = Get-Content "$PSScriptRoot\..\05-compare.md" -Raw
foreach ($finding in @('R1','R2','R3','R4')) {
    foreach ($id in @('A','B','C','D','E','F')) {
        if (-not $refuteReport.Contains("| $finding | $id |")) { throw "missing change-log row $finding/$id" }
    }
}
foreach ($id in @('A','B','C','D','E','F')) {
    if (-not $compareReport.Contains("| $id |")) { throw "compare final table missing $id" }
}

# Exhaustive logical audit of the stated ordered partition.
function Assign-Outcome([bool]$solvency, [bool]$professional, [bool]$document, [bool]$ai) {
    if ($solvency) { return 'F' }
    if ($professional -and $document) { return 'E' }
    if ($professional) { return 'C' }
    if ($document) { return 'D' }
    if ($ai) { return 'A' }
    return 'B'
}
$partitionAssignments = @()
foreach ($solvency in @($false,$true)) {
    foreach ($professional in @($false,$true)) {
        foreach ($document in @($false,$true)) {
            foreach ($ai in @($false,$true)) {
                $assigned = @(Assign-Outcome $solvency $professional $document $ai)
                Assert-Equal 'partition assignment count' $assigned.Count 1
                $partitionAssignments += $assigned[0]
            }
        }
    }
}
foreach ($id in @('A','B','C','D','E','F')) {
    if ($partitionAssignments -notcontains $id) { throw "partition does not cover $id" }
}

$descriptions = @{
    A='Paid Firefly, Acrobat AI, enterprise agents, credits and freemium conversion become incremental engines while both customer franchises remain healthy.'
    B='Adobe’s installed workflows retain customers and AI preserves relevance without becoming a separately dominant revenue engine.'
    C='Competing creative, marketing and agentic workflows structurally erode professional seats, pricing or retention while document demand survives.'
    D='Chatbots, browsers, office suites and free interfaces structurally displace paid document workflows while professional creation and marketing remain intact.'
    E='Both professional and document franchises lose paid workflow control to general agents and vertically integrated platforms.'
    F='Adobe cannot fund operations or refinance and enters default, distressed restructuring, bankruptcy or liquidation.'
}
$names = @{ A='AI Platform'; B='Workflow Franchise'; C='Professional Erosion'; D='Document Displacement'; E='Dual Displacement'; F='Solvency Failure' }
$jsonObjects = @()
foreach ($id in @('A','B','C','D','E','F')) {
    $jsonObjects += [ordered]@{
        id=$id
        name=$names[$id]
        description=$descriptions[$id]
        probability=$probability[$id]
        fair_value=$finalCents[$id]
    }
}
$jsonText = $jsonObjects | ConvertTo-Json -Depth 4
$parsed = $jsonText | ConvertFrom-Json
Assert-Equal 'JSON object count' $parsed.Count 6
Assert-Equal 'JSON unique ID count' (@($parsed.id | Sort-Object -Unique).Count) 6
foreach ($item in $parsed) {
    if ($item.probability -is [string] -or $item.fair_value -is [string]) { throw "JSON numeric field serialized as string for $($item.id)" }
    Assert-Equal "JSON name $($item.id)" $item.name $names[$item.id]
    Assert-Near "JSON probability $($item.id)" (D ([string]$item.probability)) $probability[$item.id] (D '0.000000001')
    Assert-Near "JSON value $($item.id)" (D ([string]$item.fair_value)) $finalCents[$item.id] (D '0.000000001')
}

Write-Output ("Constants: r={0:P4}; L={1:P8}; probability sum={2:N9}; weighted full={3:N6}; weighted displayed={4:N6}" -f $reviewR,$reviewL,$probabilitySum,$weightedFull,$weightedDisplayed)
Write-Output ("Baseline SBC: expense={0}; cash-flow adjustment={1}; expense baseline PASS" -f $reviewTTMSbcExpense,$reviewTTMSbcCashFlowAdjustment)
Write-Output 'Change-log coverage: R1-R4 x A-F present (PASS)'
Write-Output 'Partition: 16 binary condition combinations each assign exactly once; A-F all reachable (PASS)'
Write-Output 'JSON: parses; six unique IDs; numeric probabilities/values; matches final table (PASS)'

Write-Output "`nRECOMPUTED CHANGED SCHEDULES"
foreach ($id in @('A','B','C','D','E')) {
    $outcome = $reviewed[$id]
    Write-Output "OUTCOME $id $($outcome.Name)"
    foreach ($row in $outcome.Rows) {
        Write-Output ("P{0} {1} Rev={2:N2} NI={3:N2} DA={4:N2} Capex={5:N2} WC={6:N2} Other={7:N2} Borrow={8:N2} OCF={9:N2} PV={10:N2}" -f $row.Period,$row.End,$row.Revenue,$row.NetIncome,$row.DA,$row.Capex,$row.WorkingCapital,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCash,$row.PVOwnerCash)
    }
    Write-Output ("Terminal Rev={0:N2} DA={1:N2} Capex={2:N2} WC={3:N2} Other={4:N2} NetInv={5:N2} Borrow={6:N2} OCF={7:N2} TV={8:N2} PVTV={9:N2} Equity={10:N2} PerShare={11:N6}" -f $outcome.TerminalRevenue,$outcome.TerminalDA,$outcome.TerminalCapex,$outcome.TerminalWorkingCapital,$outcome.TerminalOtherReinvestment,$outcome.TerminalNetInvestment,$outcome.TerminalBorrowing,$outcome.TerminalOwnerCash,$outcome.TerminalValue,$outcome.PVTerminal,$outcome.EquityValue,$outcome.PerShare)
}
Write-Output ("OUTCOME F Solvency Failure: P1 receipt=-2,000.00 DF={0:N8} PV={1:N2}; P2 receipt=-1,000.00 DF={2:N8} PV={3:N2}; unfloored/share={4:N6}; floored/share=0.00" -f $failureDiscounts[0],$failurePV1,$failureDiscounts[1],$failurePV2,$failureUnfloored)

Write-Output "`nVALIDATED JSON"
Write-Output $jsonText
