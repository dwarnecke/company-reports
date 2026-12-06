# Lennar Corporation (LEN) review-stage independent check
# Valuation date: 2026-11-10. Dollar figures are USD millions unless noted.
# Imports only the disclosed scenario-driver objects and constants, then uses a
# separately coded operating, roll-forward, discounting, partition, and JSON check.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$decimalTest = [decimal]1.2 + [decimal]3.4
if ($decimalTest -ne [decimal]4.6) { throw 'Decimal arithmetic self-test failed.' }

# Load the prior stage's stated driver arrays and constants. Suppress its report.
. .\04-refute-recompute.ps1 | Out-Null
$reviewScenarios = @($out | ForEach-Object { $_.S })

function Review-DF([decimal]$rate, [int]$period) {
    $factor = [decimal]1
    for ($n = 1; $n -le $period; $n++) { $factor *= ([decimal]1 + $rate) }
    return $factor
}

function Review-Op {
    param(
        [decimal]$homeSales, [decimal]$homeOther, [decimal]$financialServices,
        [decimal]$multifamily, [decimal]$otherRevenue, [decimal]$gross,
        [decimal]$sga, [decimal]$fsMargin, [decimal]$mfMargin,
        [decimal]$deliveries, [decimal]$openingDebt, [decimal]$debtRate,
        [decimal]$corporateGARate
    )
    $revenue = $homeSales + $homeOther + $financialServices + $multifamily + $otherRevenue
    $ebit = $homeSales * $gross - $homeSales * $sga +
        $homeOther * [decimal]0.10 + $homeSales * [decimal]0.0015 +
        $financialServices * $fsMargin + $multifamily * $mfMargin -
        $revenue * $corporateGARate - $deliveries +
        $homeSales * ([decimal]174.629 / [decimal]21601.549)
    $interest = $openingDebt * $debtRate
    $pretax = $ebit - $interest
    $tax = if ($pretax -gt 0) { $pretax * [decimal]0.25 } else { [decimal]0 }
    $afterTax = $pretax - $tax
    $nci = if ($afterTax -gt 0) { $afterTax * [decimal]0.005 } else { [decimal]0 }
    [pscustomobject]@{
        Revenue = $revenue
        EBIT = $ebit
        NI = $afterTax - $nci
        NOPAT = $ebit * [decimal]0.75
    }
}

function Review-Evaluate {
    param([object]$scenario, [decimal[]]$gaPath, [switch]$HoldP5Ratios)
    $x = $scenario.X
    $rows = @()
    $debt = $homeDebt
    $homeWC = $openingHomeWC
    $fsResidual = $openingFSResidual
    $fixedOther = $openingFixedOther

    for ($i = 0; $i -lt 10; $i++) {
        $q = if ($HoldP5Ratios -and $i -ge 5) { 4 } else { $i }
        $fsUnit = [decimal]14
        for ($j = 0; $j -lt $i; $j++) { $fsUnit *= [decimal]1.02 }
        $homeSales = $x.D[$i] * $x.ASP[$i]
        $homeOther = $homeSales * [decimal]0.005
        $fsRevenue = $x.D[$i] * [decimal]0.83 * $fsUnit
        $op = Review-Op $homeSales $homeOther $fsRevenue $x.MFR[$i] $x.OR[$i] `
            $x.Gross[$q] $x.SGA[$q] $x.FSM[$q] $x.MFM[$q] $x.D[$i] `
            $debt $x.IR[$i] $gaPath[$q]

        $capex = $op.Revenue * $x.Capex[$q]
        $da = $op.Revenue * $x.DA[$q]
        $fsCollateral = $openingFSCollateral * ($fsRevenue / $fsRunRate)
        $newFSResidual = $fsCollateral * ([decimal]1 - $warehouseShare)
        $newHomeWC = $op.Revenue * $x.WC[$q] - $newFSResidual
        $wcInvestment = $newHomeWC - $homeWC
        $fsInvestment = $newFSResidual - $fsResidual
        $otherInvestment = $op.Revenue * $x.OtherInv[$q] + $fsInvestment
        $netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        $netBorrowing = $L * $netInvestment
        $endDebt = $debt + $netBorrowing
        $fixedOther += $capex - $da + $otherInvestment
        $endIC = $newHomeWC + $fixedOther
        $ownerCash = $op.NI + $da - $capex - $wcInvestment - $otherInvestment + $netBorrowing

        $rows += [pscustomobject]@{
            P = $i + 1
            EndDate = $valuationDate.AddYears($i + 1).ToString('yyyy-MM-dd')
            Revenue = $op.Revenue
            NI = $op.NI
            DA = $da
            Capex = $capex
            WCInvestment = $wcInvestment
            OtherInvestment = $otherInvestment
            NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing
            OwnerCash = $ownerCash
            EndDebt = $endDebt
            EndIC = $endIC
            EndHomeWC = $newHomeWC
            FSResidual = $newFSResidual
            Gross = $x.Gross[$q]
            CorporateGA = $gaPath[$q]
            Deliveries = $x.D[$i]
            Orders = $x.O[$i]
            Incentives = $x.Inc[$i]
            Impairments = $x.Imp[$i]
            Bulk = $x.Bulk[$i]
            OwnedSites = $x.Own[$i]
            ArchitectureFunding = $x.Arch[$i]
        }
        $debt = $endDebt
        $homeWC = $newHomeWC
        $fsResidual = $newFSResidual
    }

    $last = $rows[9]
    $terminalQ = if ($HoldP5Ratios) { 4 } else { 9 }
    $terminalFSUnit = [decimal]14
    for ($j = 0; $j -lt 9; $j++) { $terminalFSUnit *= [decimal]1.02 }
    $homeSales11 = $x.D[9] * $x.ASP[9] * ([decimal]1 + $g)
    $homeOther11 = $homeSales11 * [decimal]0.005
    $fs11 = $x.D[9] * [decimal]0.83 * $terminalFSUnit * ([decimal]1 + $g)
    $op11 = Review-Op $homeSales11 $homeOther11 $fs11 `
        ($x.MFR[9] * ([decimal]1 + $g)) ($x.OR[9] * ([decimal]1 + $g)) `
        $x.Gross[$terminalQ] $x.SGA[$terminalQ] $x.FSM[$terminalQ] $x.MFM[$terminalQ] `
        ($x.D[9] * ([decimal]1 + $g)) $last.EndDebt $x.IR[9] $gaPath[$terminalQ]
    $capex11 = $op11.Revenue * $x.Capex[$terminalQ]
    $da11 = $op11.Revenue * $x.DA[$terminalQ]
    $fsCollateral11 = $openingFSCollateral * ($fs11 / $fsRunRate)
    $fsResidual11 = $fsCollateral11 * ([decimal]1 - $warehouseShare)
    $homeWC11 = $op11.Revenue * $x.WC[$terminalQ] - $fsResidual11
    $wcInvestment11 = $homeWC11 - $last.EndHomeWC
    $fsInvestment11 = $fsResidual11 - $last.FSResidual
    $otherInvestment11 = $op11.Revenue * $x.OtherInv[$terminalQ] + $fsInvestment11
    $netInvestment11 = $capex11 - $da11 + $wcInvestment11 + $otherInvestment11
    $netBorrowing11 = $L * $netInvestment11
    $ownerCash11 = $op11.NI + $da11 - $capex11 - $wcInvestment11 - $otherInvestment11 + $netBorrowing11

    $pvExplicit = [decimal]0
    foreach ($row in $rows) { $pvExplicit += $row.OwnerCash / (Review-DF $r $row.P) }
    $pvTerminal = ($ownerCash11 / ($r - $g)) / (Review-DF $r 10)
    $equity = $pvExplicit + $pvTerminal + $excessAssets
    $perShare = if ($equity -gt 0) { $equity / $shares } else { [decimal]0 }

    $bridgeResidual = [decimal]0
    $balanceResidual = [decimal]0
    $priorIC = $investedCapital
    foreach ($row in $rows) {
        $bridge = $row.OwnerCash - ($row.NI + $row.DA - $row.Capex - $row.WCInvestment - $row.OtherInvestment + $row.NetBorrowing)
        if ($bridge -lt 0) { $bridge = -$bridge }
        if ($bridge -gt $bridgeResidual) { $bridgeResidual = $bridge }
        $balance = $row.EndIC - ($priorIC + $row.NetInvestment)
        if ($balance -lt 0) { $balance = -$balance }
        if ($balance -gt $balanceResidual) { $balanceResidual = $balance }
        $priorIC = $row.EndIC
    }

    [pscustomobject]@{
        ID = $scenario.ID
        Name = $scenario.Name
        Probability = $scenario.Probability
        Rows = $rows
        Terminal = [pscustomobject]@{
            Revenue = $op11.Revenue
            NI = $op11.NI
            DA = $da11
            Capex = $capex11
            WCInvestment = $wcInvestment11
            OtherInvestment = $otherInvestment11
            NetBorrowing = $netBorrowing11
            OwnerCash = $ownerCash11
        }
        PVExplicit = $pvExplicit
        PVTerminal = $pvTerminal
        Equity = $equity
        PerShare = $perShare
        BridgeResidual = $bridgeResidual
        BalanceResidual = $balanceResidual
    }
}

function Review-O1Point([object]$row) {
    return ($row.Deliveries -ge [decimal]80 -and $row.Gross -ge [decimal]0.19 -and
        $row.Incentives -le [decimal]0.08 -and
        ($row.WCInvestment / $row.Revenue) -le [decimal]0.02 -and
        ($row.OwnerCash / $row.Revenue) -ge [decimal]0.05 -and
        $row.NetBorrowing -le 0 -and $row.Bulk -le [decimal]0.05)
}

function Review-O3Point([object]$row) {
    return ($row.Deliveries -lt [decimal]65 -and $row.Orders -lt [decimal]65 -and
        ($row.Gross -lt [decimal]0.14 -or $row.Impairments -gt [decimal]500))
}

$checks = @()
foreach ($scenario in $reviewScenarios) {
    $original = Review-Evaluate $scenario $gaOriginal
    $corrected = Review-Evaluate $scenario $gaCorrected[$scenario.ID]
    $preFadeCorrected = Review-Evaluate $scenario $gaCorrected[$scenario.ID] -HoldP5Ratios
    $checks += [pscustomobject]@{ Scenario = $scenario; Original = $original; Corrected = $corrected; PreFadeCorrected = $preFadeCorrected }
}

$o5PV = -[decimal]2000 / (Review-DF $r 1)
$o5Unfloored = $o5PV / $shares
$probabilityTotal = ($reviewScenarios | ForEach-Object { $_.Probability } | Measure-Object -Sum).Sum + [decimal]0.02
$weightedExact = ($checks | ForEach-Object { $_.Scenario.Probability * $_.Corrected.PerShare } | Measure-Object -Sum).Sum
$weightedOriginal = ($checks | ForEach-Object { $_.Scenario.Probability * $_.Original.PerShare } | Measure-Object -Sum).Sum

'DECIMAL TEST|{0:N1}' -f $decimalTest
'CONSTANTS|r {0:P4}|g {1:P4}|shares {2:N3}|excess {3:N3}|L {4:P6}' -f $r,$g,$shares,$excessAssets,$L
'PROBABILITY|{0:N12}' -f $probabilityTotal
'O5|PV shortfall {0:N6}|unfloored/share {1:N6}|reported/share 0.00' -f $o5PV,$o5Unfloored

foreach ($entry in $checks) {
    $c = $entry.Corrected
    'VALUE|{0}|original {1:N9}|corrected {2:N9}|effect {3:N9}|PV explicit {4:N6}|PV terminal {5:N6}|equity {6:N6}|bridge residual {7:E3}|balance residual {8:E3}' -f `
        $c.ID,$entry.Original.PerShare,$c.PerShare,($c.PerShare-$entry.Original.PerShare),$c.PVExplicit,$c.PVTerminal,$c.Equity,$c.BridgeResidual,$c.BalanceResidual
    foreach ($row in $c.Rows) {
        'ROW|{0}|P{1}|{2}|GA {3:P3}|NI {4:N6}|owner {5:N6}' -f $c.ID,$row.P,$row.EndDate,$row.CorporateGA,$row.NI,$row.OwnerCash
    }
    'TERMINAL|{0}|revenue {1:N6}|NI {2:N6}|DA {3:N6}|capex {4:N6}|WC {5:N6}|other {6:N6}|borrow {7:N6}|owner {8:N6}' -f `
        $c.ID,$c.Terminal.Revenue,$c.Terminal.NI,$c.Terminal.DA,$c.Terminal.Capex,$c.Terminal.WCInvestment,$c.Terminal.OtherInvestment,$c.Terminal.NetBorrowing,$c.Terminal.OwnerCash
}

# Ordered partition-rule tests. O4 includes both the cumulative architecture
# funding threshold and two consecutive endpoints above 15% owned sites.
foreach ($entry in $checks) {
    $rows = $entry.Corrected.Rows
    $o4First = 0
    $o3First = 0
    $o1Pairs = @()
    for ($i = 0; $i -lt 10; $i++) {
        $ownedTwo = $i -ge 1 -and $rows[$i-1].OwnedSites -gt [decimal]0.15 -and $rows[$i].OwnedSites -gt [decimal]0.15
        if ($o4First -eq 0 -and ($rows[$i].ArchitectureFunding -ge [decimal]3000 -or $ownedTwo)) { $o4First = $i + 1 }
        if ($o3First -eq 0 -and (Review-O3Point $rows[$i])) { $o3First = $i + 1 }
        if ($i -ge 1 -and $i -lt 5 -and (Review-O1Point $rows[$i-1]) -and (Review-O1Point $rows[$i])) {
            $o1Pairs += ('P{0}-P{1}' -f $i,($i+1))
        }
    }
    $o1P10 = Review-O1Point $rows[9]
    'PARTITION|{0}|O4-first {1}|O3-first {2}|O1-pairs-through-P5 {3}|O1-P10 {4}' -f `
        $entry.Scenario.ID,$o4First,$o3First,($o1Pairs -join ','),([int]$o1P10)
}

'WEIGHTED|original {0:N9}|corrected exact {1:N9}|effect {2:N9}|rounded {3:N2}' -f `
    $weightedOriginal,$weightedExact,($weightedExact-$weightedOriginal),([decimal]::Round($weightedExact,2,[MidpointRounding]::AwayFromZero))
$preFadeWeighted = ($checks | ForEach-Object { $_.Scenario.Probability * $_.PreFadeCorrected.PerShare } | Measure-Object -Sum).Sum
foreach ($entry in $checks) {
    'R2 PREFADE|{0}|corrected sensitivity {1:N9}' -f $entry.Scenario.ID,$entry.PreFadeCorrected.PerShare
}
'R2 PREFADE|weighted corrected sensitivity {0:N9}' -f $preFadeWeighted

# Validate the final table and the exact JSON payload that will be printed.
$tableValues = [ordered]@{ O1=[decimal]144.06; O2=[decimal]75.01; O3=[decimal]58.08; O4=[decimal]40.11; O5=[decimal]0.00 }
$tableProbabilities = [ordered]@{ O1=[decimal]0.25; O2=[decimal]0.47; O3=[decimal]0.20; O4=[decimal]0.06; O5=[decimal]0.02 }
$tableWeighted = [decimal]0
foreach ($id in $tableValues.Keys) { $tableWeighted += $tableValues[$id] * $tableProbabilities[$id] }
$json = '[{"id":"O1","name":"Scale Flywheel","description":"Scale savings, lower incentives, normalized land fees, and disciplined working capital produce at least a 5% owner-cash margin without net borrowing while deliveries remain at least 80,000 homes.","probability":0.25,"fair_value":144.06},{"id":"O2","name":"Land-Light Continuity","description":"The land-light model continues without a qualifying architecture or demand break, but incentives, fees, and working-capital needs keep economics below the scale outcome.","probability":0.47,"fair_value":75.01},{"id":"O3","name":"Demand Reset","description":"A demand-driven production reset pushes deliveries and orders below 65,000 with sub-14% gross margin or elevated impairments before a gradual operating recovery.","probability":0.20,"fair_value":58.08},{"id":"O4","name":"Architecture Reset","description":"The land-bank architecture requires at least $3 billion of incremental balance-sheet funding, sustained owned-site exposure, or another qualifying structural intervention before operations recover.","probability":0.06,"fair_value":40.11},{"id":"O5","name":"Financial Failure","description":"A qualifying default, restructuring, bankruptcy, or liquidation absorbs the path and leaves common equity with no recovery after a modeled owner contribution.","probability":0.02,"fair_value":0.00}]'
$parsed = $json | ConvertFrom-Json
if ($parsed.Count -ne 5) { throw 'JSON outcome count failed.' }
if (($parsed.id | Select-Object -Unique).Count -ne 5) { throw 'JSON IDs are not unique.' }
$jsonProbability = [decimal]0
foreach ($item in $parsed) {
    if ($null -eq $item.probability -or $null -eq $item.fair_value) { throw 'JSON numeric field missing.' }
    $p = [decimal]$item.probability
    $v = [decimal]$item.fair_value
    $jsonProbability += $p
    if ($p -ne $tableProbabilities[$item.id] -or $v -ne $tableValues[$item.id]) { throw ('JSON/table mismatch for ' + $item.id) }
}
$jsonProbabilityError = $jsonProbability - [decimal]1
if ($jsonProbabilityError -lt 0) { $jsonProbabilityError = -$jsonProbabilityError }
if ($jsonProbabilityError -gt [decimal]0.000000001) { throw 'JSON probabilities do not total one.' }
if ([decimal]::Round($weightedExact,2,[MidpointRounding]::AwayFromZero) -ne [decimal]85.29) { throw 'Exact weighted value check failed.' }
if ([decimal]::Round($tableWeighted,2,[MidpointRounding]::AwayFromZero) -ne [decimal]85.29) { throw 'Rounded-table weighted value check failed.' }
'TABLE|weighted from rounded values {0:N6}|rounded {1:N2}' -f $tableWeighted,([decimal]::Round($tableWeighted,2,[MidpointRounding]::AwayFromZero))
'JSON|parse pass|unique IDs pass|numeric fields pass|probability {0:N12}|table match pass' -f $jsonProbability
'JSON PAYLOAD'
$json
