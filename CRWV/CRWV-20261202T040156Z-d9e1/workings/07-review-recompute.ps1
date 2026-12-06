$ErrorActionPreference = 'Stop'

# USD billions, except per-share values. The source of each operating curve is
# the literal $paths input in the refute script. Its calculation code is not run.
$driverSource = Join-Path $PSScriptRoot '05-refute-dcf.ps1'
$fiscalHistory = [ordered]@{
    Sales = [decimal[]](5.131,3.559,8.314)
    EBIT = [decimal[]](-.046,.044,.014)
    CommonNI = [decimal[]](-1.196,-.744,-2.075)
    Interest = [decimal[]](1.229,.841,2.022)
    DA = [decimal[]](2.454,1.633,4.429)
    CashCapex = [decimal[]](10.309,6.249,23.558)
    CFO = [decimal[]](3.058,1.499,5.638)
}
$riskFree = [decimal]0.0506
$premium = [decimal]0.0462
$steadyGrowth = [decimal]0.03
$federalTaxRate = [decimal]0.21
$localTaxRate = [decimal]0.04
$publishedShares = [decimal]0.465847732 + [decimal]0.090277992
$optionClaims = [decimal]0.023
$unitClaims = [decimal]0.030
$warrantClaims = [decimal]0.004
$issuedAwards = [decimal]0.001
$capitalizedRate = [decimal]0.230 / [decimal]30.613
$minimumCash = [decimal]1.25
$cashToSales = [decimal]0.025
$sepCash = [decimal]4.184
$sepRestricted = [decimal]2.282
$sepStrategic = [decimal]0.356
$sepPpe = [decimal]56.778
$sepAr = [decimal]4.280
$sepPrepaid = [decimal]0.937
$sepAp = [decimal]2.928
$sepAccrued = [decimal]5.641
$sepInterest = [decimal]0.618
$sepOperatingCurrent = [decimal]0.100
$sepDeposits = [decimal]2.269 + [decimal]7.733 + [decimal]1.915
$sepOtherAssets = [decimal]2.764
$sepOtherLiabilities = [decimal]0.651
$sepIntangiblesGoodwill = [decimal]1.334
$sepRightOfUse = [decimal]18.922 - [decimal]18.697
$sepLoans = [decimal]41.600 + [decimal]5.273
$sepFinanceLease = [decimal]0.649
$sepPrincipal = [decimal]47.505
$sepEquity = [decimal]4.025
$annual2026 = [decimal]13.150
$exit2026 = [decimal]20.500
$annual2026Capex = [decimal]38.000
$sepYtdCapex = [decimal]30.650
$fallOperatingProfit = [decimal]0.250
$fallDepr = [decimal]1.400
$fallTax = [decimal]0.005
$q4Interest = [decimal]1.100
$fallDeposits = [decimal]0.700
$fallOther = [decimal]0.150
$fallNetLoans = [decimal]2.600 - [decimal]1.600
$serviceYieldFactor = [decimal]3.50 / [decimal]5
$loanAdvance = [decimal]0.82
$loanAmortization = [decimal]0.12
$runoffCoverage = [decimal]1.35
$openingFederalCredit = [decimal]0.063
$openingStateCredit = [decimal]0.013
$openingOldLoss = [decimal]4.3
$openingStateLoss = [decimal]0.905
$annualOldLossLimit = [decimal]0.80
$annualStateLossLimit = [decimal]0.15
$earningsLossFraction = [decimal]0.80
$interestEbitdaFraction = [decimal]0.30
$stateCreditTaxFloor = [decimal]0.001
$stateLossBenefit = [decimal]0.025
$federalCreditUseFraction = [decimal]0.75
$givenReturn = [decimal]0.15
$distressProbability = [decimal]0.15
$recoveryPpe = [decimal]0.55
$recoveryAr = [decimal]0.85
$recoveryOther = [decimal]0.45
$recoveryStrategic = [decimal]0.50
$customerClaimRate = [decimal]0.25
$leaseAndExitClaims = [decimal]5.50
$reference = [ordered]@{
    Opening = @{ Weighted = [decimal]32.63339747; A = [decimal]-51.73589920; B = [decimal]163.16698736; C = [decimal]-66.98788043; D = [decimal]-36.00883638 }
    Corrected = @{ Weighted = [decimal]32.69675933; A = [decimal]-49.58862678; B = [decimal]163.48379667; C = [decimal]-66.23619408; D = [decimal]-36.17909441 }
}
$publishedFindingDeltas = [decimal[]](.0532,.6233,-.3929,0,-.2202,0)

$parseTokens = $null
$parseErrors = $null
$modelAst = [System.Management.Automation.Language.Parser]::ParseFile($driverSource, [ref]$parseTokens, [ref]$parseErrors)
if ($parseErrors.Count) { throw 'Could not parse the operating drivers.' }
$driverAssignments = @($modelAst.EndBlock.Statements | Where-Object {
    $_ -is [System.Management.Automation.Language.AssignmentStatementAst] -and $_.Left.Extent.Text -eq '$paths'
})
if ($driverAssignments.Count -ne 1) { throw 'Expected one driver assignment.' }
. ([scriptblock]::Create($driverAssignments[0].Extent.Text))

$knownDivisor = [decimal]1
foreach ($year in 1..2) { $knownDivisor *= [decimal]1.1 }
if ([decimal]121 / $knownDivisor -ne [decimal]100) { throw 'Known discount example failed.' }
$valuationRate = $riskFree + $premium
$statutory = $federalTaxRate + $localTaxRate
$decemberRevenue = $exit2026 / 12
$decemberCapex = ($annual2026Capex - $sepYtdCapex) / 3
$fallCapex = 2 * $decemberCapex
$fallCashUse = $fallOperatingProfit - $q4Interest * 2 / 3 - $fallTax + $fallDepr - $fallCapex +
    $fallDeposits - $fallOther + $fallNetLoans
$openingCash = $sepCash + $fallCashUse
$openingExcess = [math]::Max([decimal]0, $openingCash - $minimumCash) + $sepStrategic
$openingPpe = $sepPpe + $fallCapex - $fallDepr
$openingOther = $sepRestricted + $sepRightOfUse + $sepOtherAssets - $sepStrategic +
    $sepIntangiblesGoodwill - $sepOtherLiabilities + $fallOther
$bookLoan = $sepLoans + $sepFinanceLease
$openingLoans = $bookLoan + $fallNetLoans
$unadjustedCapital = $bookLoan + $sepEquity - ($sepCash - $minimumCash + $sepStrategic)
$unitCounts = [ordered]@{
    A = $paths.A.Probability; B = $paths.B.Probability; C = $paths.C.Probability; D = $distressProbability
}

function Get-ReviewCashTax {
    param([decimal]$Ebit, [decimal]$DA, [decimal]$CouponInterest, [decimal]$Sales, [hashtable]$TaxStock)

    $queuedInterest = $CouponInterest + $TaxStock.Interest
    $usedInterest = [math]::Min($queuedInterest, [math]::Max([decimal]0, $interestEbitdaFraction * ($Ebit + $DA)))
    $TaxStock.Interest = $queuedInterest - $usedInterest
    $preNol = $Ebit - $usedInterest
    $positiveTaxBase = [math]::Max([decimal]0, $preNol)
    $usableNol = $earningsLossFraction * $positiveTaxBase
    $oldLossUse = [math]::Min($usableNol, [math]::Min($TaxStock.OldLoss, $annualOldLossLimit))
    $newLossUse = [math]::Min($usableNol - $oldLossUse, $TaxStock.NewLoss)
    $TaxStock.OldLoss -= $oldLossUse
    $TaxStock.NewLoss += [math]::Max([decimal]0, -$preNol) - $newLossUse
    $grossFederal = $federalTaxRate * ($positiveTaxBase - $oldLossUse - $newLossUse)
    $federalUse = [math]::Min($TaxStock.Federal, $grossFederal * $federalCreditUseFraction)
    $TaxStock.Federal -= $federalUse
    $statePretax = [math]::Max([decimal]0, $Ebit - $CouponInterest)
    $stateNolUse = [math]::Min($TaxStock.StateLoss, [math]::Min($statePretax, $annualStateLossLimit))
    $TaxStock.StateLoss -= $stateNolUse
    $minimumLocal = $Sales * $stateCreditTaxFloor
    $grossLocal = [math]::Max($minimumLocal, $statePretax * $localTaxRate - $stateNolUse * $stateLossBenefit)
    $localUse = [math]::Min($TaxStock.State, $grossLocal - $minimumLocal)
    $TaxStock.State -= $localUse
    $grossFederal + $grossLocal - $federalUse - $localUse
}

function Get-ReviewOutcome {
    param([string]$Id, [int]$Through, [decimal]$Discount = $valuationRate, [string]$Stress = 'Base',
        [decimal]$ServiceScale = $serviceYieldFactor)

    $shares = $publishedShares + $optionClaims + $unitClaims + $warrantClaims
    if ($Through -lt 1) { $shares += $issuedAwards }
    $financePayable = [decimal]0
    if ($Through -ge 5) { $financePayable = $sepInterest }
    $customerOverstatement = [decimal]0
    if ($Through -lt 4) { $customerOverstatement = $sepOperatingCurrent }
    if ($Id -eq 'D') {
        $recovery = $openingCash + $sepRestricted + $openingPpe * $recoveryPpe + $sepAr * $recoveryAr +
            ($sepOtherAssets + $fallOther - $sepStrategic) * $recoveryOther + $sepStrategic * $recoveryStrategic
        $financial = $sepPrincipal + $sepFinanceLease + $fallNetLoans + $financePayable
        $unsecured = $sepAp + $sepAccrued + $sepOperatingCurrent - $customerOverstatement - $financePayable
        $claims = $financial + $unsecured + ($sepDeposits + $fallDeposits + $customerOverstatement) * $customerClaimRate + $leaseAndExitClaims
        $pvRecovery = ($recovery - $claims) / (1 + $Discount)
        return [pscustomobject]@{Raw=$pvRecovery / $shares; Floor=[math]::Max([decimal]0,$pvRecovery / $shares);
            Recovery=$recovery; Claims=$claims; Equity=$pvRecovery; Shares=$shares}
    }

    $curve = $paths[$Id]
    $newCapitalReturn = $Discount
    $explicitFadeReturn = $valuationRate
    if ($Id -eq 'B' -and $Through -lt 3) {
        $newCapitalReturn = $givenReturn
        $explicitFadeReturn = $givenReturn
    }
    $credit = @{Federal=$openingFederalCredit; State=$openingStateCredit; OldLoss=$openingOldLoss;
        NewLoss=[decimal]0; StateLoss=$openingStateLoss; Interest=[decimal]0}
    if ($Through -lt 6) {
        $credit.Federal += $credit.State
        $credit.State = [decimal]0
    }
    $previousNetWorking = $sepAr + $sepPrepaid + $minimumCash - $sepAp - $sepAccrued + $financePayable -
        $sepOperatingCurrent - $sepDeposits - $fallDeposits
    $debtShare = $bookLoan / ($unadjustedCapital + $financePayable)
    $loanBalance = $openingLoans
    $ppeBalance = $openingPpe
    $otherBalance = $openingOther
    $operatingCapital = $ppeBalance + $previousNetWorking + $otherBalance
    $bookCommon = $operatingCapital - $loanBalance - $financePayable
    $divisor = [decimal]1
    $explicit = [decimal]0
    $worstBalanceError = [decimal]0
    $rows = foreach ($period in 1..10) {
        $i = $period - 1
        $serviceAtOriginalYield = $curve.Gw[$i] * $curve.Services[$i]
        $serviceAtActualYield = $serviceAtOriginalYield * $ServiceScale
        $productRevenue = $curve.Gw[$i] * $curve.Yield[$i]
        $capex = $curve.Capex[$i]
        if ($period -eq 1) {
            $productRevenue = $decemberRevenue + 11 * $curve.JanGw * $curve.JanYield / 12
            $serviceAtOriginalYield = $curve.JanServices
            $serviceAtActualYield = $curve.JanServices
            $capex = $decemberCapex + 11 * $curve.AnnualCapex / 12
        }
        $sales = $productRevenue + $serviceAtActualYield
        $da = ($productRevenue + $serviceAtOriginalYield) * $curve.Depr[$i]
        $rentalAndOperation = $productRevenue * $curve.ComputeCost[$i] + $serviceAtActualYield * $curve.ServiceCost
        $overhead = $sales * ($curve.Research[$i] + $curve.Selling[$i] + $curve.General[$i])
        $wc = $sales * $curve.WC[$i] + [math]::Max($minimumCash, $sales * $cashToSales) - $curve.Deposits[$i]
        $otherNet = $curve.Other[$i]
        if ($Through -ge 2 -and $period -lt 10) { $capex *= 1 - $capitalizedRate }
        if ($Stress -eq 'Freeze' -and $period -gt 7) {
            $proportion = $sales / $anchor.Sales
            $da = $anchor.DA * $proportion
            $rentalAndOperation = $anchor.Delivery * $proportion
            $overhead = $anchor.Overhead * $proportion
            $capex = $anchor.Capex * $proportion
            $wc = $anchor.WC * $proportion
        }
        $ebit = $sales - ($rentalAndOperation + $da + $overhead)
        if ($period -eq 10 -and $Stress -ne 'Freeze') {
            $targetIncrement = $steadyGrowth * (1 - $statutory) * $ebit / $explicitFadeReturn
            $steadyWorkingIncrement = $wc * $steadyGrowth / (1 + $steadyGrowth)
            $capex = $targetIncrement - $steadyWorkingIncrement - $otherNet + $da
        }
        $soldBook = $curve.SoldBook[$i]
        $saleCash = $soldBook * $curve.Recovery
        $deltaWorking = $wc - $previousNetWorking
        $netAssets = ($capex - $da) + ($deltaWorking + $otherNet) - $saleCash
        $couponInterest = $loanBalance * $curve.Coupon[$i]
        $cashTax = Get-ReviewCashTax $ebit $da $couponInterest $sales $credit
        $commonNI = $ebit - $couponInterest - $cashTax
        $netLoans = [math]::Max(-$loanBalance, $debtShare * $netAssets)
        if ($netAssets -ge 0) {
            $eligible = $capex * $curve.Eligible[$i] * $loanAdvance - $loanBalance * $loanAmortization
            $netLoans = [math]::Max([decimal]0, [math]::Min($netLoans, $eligible))
            if ($Stress -eq 'CashOnly') { $netLoans = [decimal]0 }
        }
        if ($Id -eq 'C' -and $period -ge 6) {
            $debtCeiling = $curve.LegacyDebt[$i] + [math]::Max([decimal]0, $ebit * (1 - $statutory)) /
                ($runoffCoverage * ($curve.Coupon[$i] + $loanAmortization))
            $netLoans = [math]::Min($netLoans, $debtCeiling - $loanBalance)
        }
        $netFinancing = $netLoans - $financePayable
        $ownerFlow = $commonNI - $netAssets + $netFinancing
        $bookCommon += $commonNI - $ownerFlow - ($soldBook - $saleCash)
        $financePayable = [decimal]0
        $loanBalance += $netLoans
        $ppeBalance += $capex - $da - $soldBook
        $otherBalance += $otherNet
        $operatingCapital = $ppeBalance + $wc + $otherBalance
        $worstBalanceError = [math]::Max($worstBalanceError, [math]::Abs($operatingCapital - $bookCommon - $loanBalance))
        $previousNetWorking = $wc
        $divisor *= 1 + $Discount
        $explicit += $ownerFlow / $divisor
        $row = [pscustomobject]@{Period=$period; Sales=$sales; EBIT=$ebit; NI=$commonNI; DA=$da;
            Capex=$capex; Delivery=$rentalAndOperation; Overhead=$overhead; WC=$wc; Equity=$bookCommon;
            Capital=$operatingCapital; Loan=$loanBalance; Borrowing=$netFinancing; OwnerCash=$ownerFlow; Other=$otherNet}
        if ($period -eq 7) { $anchor = $row }
        $row
    }
    $end = $rows[-1]
    $termEbit = $end.EBIT * (1 + $steadyGrowth)
    $termNopat = $termEbit * (1 - $statutory)
    $termNI = $termEbit - $curve.Coupon[-1] * $loanBalance
    $termNI -= [math]::Max([decimal]0, $termNI) * $statutory
    $termInvestment = $termNopat * $steadyGrowth / $newCapitalReturn
    if ($Stress -eq 'Freeze') {
        $termInvestment = ($anchor.Capex / $anchor.Sales - $end.DA / $end.Sales) * $end.Sales * (1 + $steadyGrowth) +
            $end.WC * $steadyGrowth + $end.Other * (1 + $steadyGrowth)
    }
    $termLoans = $debtShare * $termInvestment
    if ($Stress -eq 'CashOnly') { $termLoans = [math]::Min([decimal]0,$termLoans) }
    $termOwner = $termNI - $termInvestment + $termLoans
    $terminalValue = $termOwner / ($Discount - $steadyGrowth)
    $terminalPV = $terminalValue / $divisor
    $commonPV = $explicit + $terminalPV + $openingExcess
    if ($worstBalanceError -gt [decimal]0.000000001) { throw "Balance sheet failed for $Id." }
    [pscustomobject]@{Raw=$commonPV / $shares; Floor=[math]::Max([decimal]0,$commonPV / $shares);
        Rows=$rows; ExplicitPV=$explicit; TerminalPV=$terminalPV; Equity=$commonPV; TermNI=$termNI;
        TermNOPAT=$termNopat; TermInvestment=$termInvestment; TermLoan=$termLoans; TermOwner=$termOwner;
        TerminalValue=$terminalValue; Divisor=$divisor; BalanceError=$worstBalanceError; Shares=$shares}
}

function Get-ReviewSet {
    param([int]$Through)
    $set = [ordered]@{Weighted=[decimal]0}
    foreach ($id in $unitCounts.Keys) {
        $set[$id] = Get-ReviewOutcome $id $Through
        $set.Weighted += $unitCounts[$id] * $set[$id].Floor
    }
    $set
}

$historyCheck = foreach ($line in $fiscalHistory.Keys) {
    $reported = $fiscalHistory[$line]
    [pscustomobject]@{Line=$line; Trailing=$reported[0] - $reported[1] + $reported[2]}
}
$historyCheck | Format-Table | Out-String | Write-Output
'r {0:F4}; excess assets {1:F9}; corrected L {2:F12}' -f $valuationRate,$openingExcess,($bookLoan/($unadjustedCapital+$sepInterest))
$sets = @{}
foreach ($through in 0..6) { $sets[$through] = Get-ReviewSet $through }
$opening = $sets[0]
$final = $sets[6]
$beforeReinforce = Get-ReviewOutcome B 0 $valuationRate 'Base' 1
if ([math]::Round($beforeReinforce.Floor,2) -ne [decimal]263.48) { throw 'Pre-Reinforce B does not reproduce.' }
'Reinforce N1 B: {0:F8} before, {1:F8} after' -f $beforeReinforce.Floor,$opening.B.Floor
$refuteComparisons = @{ Opening=$opening; Corrected=$final }
foreach ($label in $reference.Keys) {
    $actual = $refuteComparisons[$label]
    foreach ($id in $unitCounts.Keys) {
        if ([math]::Abs($actual[$id].Raw - $reference[$label][$id]) -gt [decimal]0.00000002) {
            throw "$label value for $id differs. Recomputed $($actual[$id].Raw)."
        }
    }
    if ([math]::Abs($actual.Weighted - $reference[$label].Weighted) -gt [decimal]0.00000002) {
        throw "$label weighted value differs."
    }
}
foreach ($finding in 1..6) {
    $before = $sets[$finding-1]
    $after = $sets[$finding]
    $effect = $after.Weighted - $before.Weighted
    if ([math]::Round($effect,4) -ne $publishedFindingDeltas[$finding-1]) { throw "R$finding weighted effect differs." }
    'R{0} weighted effect {1:F8}; weights total {2:F8}' -f $finding,$effect,$after.Weighted
    foreach ($id in $unitCounts.Keys) {
        if ([math]::Abs($before[$id].Raw - $after[$id].Raw) -gt [decimal]0.000000001) {
            '  {0}: {1:F8} to {2:F8} before floor' -f $id,$before[$id].Raw,$after[$id].Raw
        }
    }
}

$largestBalanceError = [decimal]0
foreach ($id in $paths.Keys) {
    $outcome = $final[$id]
    '{0}: P1 sales {1:F6}; explicit PV {2:F6}; terminal investment {3:F6}; terminal value {4:F6}; terminal PV {5:F6}; raw/share {6:F8}' -f
        $id,$outcome.Rows[0].Sales,$outcome.ExplicitPV,$outcome.TermInvestment,$outcome.TerminalValue,$outcome.TerminalPV,$outcome.Raw
    $largestBalanceError = [math]::Max($largestBalanceError, $outcome.BalanceError)
}
'D P1 recovery {0:F8} less claims {1:F8}; PV {2:F8}' -f $final.D.Recovery,$final.D.Claims,$final.D.Equity
'D raw/share {0:F8}; P10 discount divisor {1:F12}; largest observed balance difference {2}' -f
    $final.D.Raw,$final.B.Divisor,$largestBalanceError

foreach ($id in $unitCounts.Keys) {
    $low = Get-ReviewOutcome $id 6 ($valuationRate - [decimal]0.01)
    $high = Get-ReviewOutcome $id 6 ($valuationRate + [decimal]0.01)
    $unfinanced = Get-ReviewOutcome $id 6 $valuationRate 'CashOnly'
    $constant = Get-ReviewOutcome $id 6 $valuationRate 'Freeze'
    'Sensitivities {0}: low r {1:F5}; high r {2:F5}; no borrowing {3:F5}; freeze {4:F5} (all signed)' -f
        $id,$low.Raw,$high.Raw,$unfinanced.Raw,$constant.Raw
}

$printed = @'
[
  {"name": "Merchant Compute", "probability": 0.50, "fair_value": 0.00},
  {"name": "Embedded Platform", "probability": 0.20, "fair_value": 163.48},
  {"name": "Capacity Harvest", "probability": 0.15, "fair_value": 0.00},
  {"name": "Credit Restructuring", "probability": 0.15, "fair_value": 0.00}
]
'@
$parsed = $printed | ConvertFrom-Json
if ($parsed.Count -ne $unitCounts.Count -or !$printed.Trim().StartsWith('[') -or !$printed.Trim().EndsWith(']')) {
    throw 'Outcome JSON must be a bare array with one record per outcome.'
}
$stage06 = Get-Content -Raw -Encoding UTF8 (Join-Path (Split-Path $PSScriptRoot -Parent) '06-compare.md')
$stage05 = Get-Content -Raw -Encoding UTF8 (Join-Path (Split-Path $PSScriptRoot -Parent) '05-refute.md')
$stage02 = Get-Content -Raw -Encoding UTF8 (Join-Path (Split-Path $PSScriptRoot -Parent) '02-weigh.md')
$expectedPriorChanges = 'R1:A','R1:B','R1:C','R1:D','R2:A','R2:B','R2:C','R3:B','R4:D','R5:A','R5:B','R5:C','R6:C'
$priorMatches = [regex]::Matches($stage05, '(?m)^\| R([1-6]) \| ([A-D]) \| ([^|]+) \| ([^|]+) \|')
$recordedPriorChanges = $priorMatches |
    ForEach-Object { 'R' + $_.Groups[1].Value + ':' + $_.Groups[2].Value }
if (($expectedPriorChanges -join ',') -ne ($recordedPriorChanges -join ',')) { throw 'Refute change log incomplete.' }
if ($stage06 -notmatch '(?m)^\| No adopted discrepancies \|') { throw 'Compare change log disagrees.' }

$invariant = [Globalization.CultureInfo]::InvariantCulture
function Read-PrintedDecimal {
    param([string]$Text)
    [decimal]::Parse($Text.Replace([char]0x2212,[char]0x002D), $invariant)
}

foreach ($change in $priorMatches) {
    $finding = [int]$change.Groups[1].Value
    $id = $change.Groups[2].Value
    $rowValues = @([regex]::Matches($change.Groups[4].Value, '([\u2212-]?)\$([\d.]+)') | ForEach-Object {
        Read-PrintedDecimal ($_.Groups[1].Value + $_.Groups[2].Value)
    })
    $rowWeights = @([regex]::Matches($change.Groups[3].Value, '\d+\.\d+') | ForEach-Object {
        Read-PrintedDecimal $_.Value
    })
    $before = $sets[$finding - 1][$id]
    $after = $sets[$finding][$id]
    $expected = @([math]::Round($before.Floor,2), [math]::Round($after.Floor,2))
    if ($rowValues.Count -eq 4) { $expected += @([math]::Round($before.Raw,2), [math]::Round($after.Raw,2)) }
    if ($rowValues.Count -ne $expected.Count -or $rowWeights.Count -ne 2 -or
        $rowWeights[0] -ne $unitCounts[$id] -or $rowWeights[1] -ne $unitCounts[$id]) {
        throw "Numeric mismatch in R$finding change log for $id."
    }
    for ($i = 0; $i -lt $expected.Count; $i++) {
        if ($rowValues[$i] -ne $expected[$i]) { throw "Printed per-share mismatch in R$finding change log for $id." }
    }
}

$printedSchedule = [regex]::Matches($stage05, '(?m)^\| P(10|[1-9]) \| ([^|]+) \| ([^|]+) \| ([^|]+) \|')
$cashFlowSchedule = @($printedSchedule | Where-Object { $_.Groups[2].Value -match '^(?:[-\u2212]?\d+\.\d+ / ){3}[-\u2212]?\d+\.\d+$' })
if ($cashFlowSchedule.Count -ne 10) { throw 'Could not identify all published cash-flow rows.' }
foreach ($periodRow in $cashFlowSchedule) {
    $period = [int]$periodRow.Groups[1].Value
    $column = 2
    foreach ($id in $paths.Keys) {
        $published = @($periodRow.Groups[$column].Value -split ' / ' | ForEach-Object { Read-PrintedDecimal $_ })
        $rebuilt = $final[$id].Rows[$period - 1]
        $calculated = @($rebuilt.Capex, $rebuilt.Borrowing, $rebuilt.OwnerCash, $rebuilt.Loan)
        foreach ($i in 0..3) {
            if ($published[$i] -ne [math]::Round($calculated[$i],2)) {
                throw "Published Stage 05 schedule mismatch at $id P$period column $i."
            }
        }
        $column++
    }
}
'Checked every Stage 05 cash-flow row and all 13 before/after change-log entries.'

$weightTotal = [decimal]0
$printedValue = [decimal]0
$index = 0
foreach ($id in $unitCounts.Keys) {
    $entry = $parsed[$index]
    $expectedName = 'Credit Restructuring'
    if ($id -ne 'D') { $expectedName = $paths[$id].Name }
    $probability = [decimal]$entry.probability
    $perShare = [decimal]$entry.fair_value
    $fields = $entry.PSObject.Properties.Name
    if (($fields -join ',') -ne 'name,probability,fair_value' -or $entry.name -ne $expectedName -or
        $probability -ne $unitCounts[$id] -or $perShare -ne [math]::Round($final[$id].Floor,2)) {
        throw "JSON row for $id failed schema or value checks."
    }
    if ($probability % [decimal]0.05 -ne 0) { throw "Invalid probability increment for $id." }
    $probText = $probability.ToString('F2',$invariant)
    $shareText = $perShare.ToString('F2',$invariant)
    $rowPattern = [regex]::Escape('| ' + $id + ' | ' + $expectedName + ' | ' + $probText + ' | $' + $shareText + ' |')
    if ($stage05 -notmatch $rowPattern -or $stage06 -notmatch $rowPattern) { throw "Published row for $id differs." }
    $weighPattern = '\| ' + $id + ' \| ' + [regex]::Escape($expectedName) + ' \|[^\r\n]*?\| ' + [regex]::Escape($probText) + ' \|'
    if ($stage02 -notmatch $weighPattern) { throw "Weigh row for $id differs." }
    $weightTotal += $probability
    $printedValue += $probability * $perShare
    $index++
}
if ([math]::Abs($weightTotal - [decimal]1) -gt [decimal]0.000000001 -or
    [math]::Round($printedValue,2) -ne [math]::Round($final.Weighted,2)) { throw 'Published total check failed.' }
'Probability total {0:F2}; weighted from printed rows {1:F3}, rounded {2:F2}; weighted at full precision {3:F12}' -f
    $weightTotal,$printedValue,[math]::Round($printedValue,2),$final.Weighted
'Validated JSON:'
$printed
