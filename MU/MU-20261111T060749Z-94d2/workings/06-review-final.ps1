# Micron Technology (MU) review-stage final audit
# Units: USD millions except per-share values, rates, and shares (millions).

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic test failed' }

# Rebuild the Refute-stage schedules from the Model-stage drivers.
$null = . "$PSScriptRoot\04-refute-recompute.ps1"

function Review-DF([decimal]$rate,[int]$period) {
    $factor = [decimal]1
    foreach ($n in 1..$period) { $factor *= ([decimal]1+$rate) }
    return $factor
}

function Round-Cents([decimal]$value) {
    return [decimal]([math]::Round([double]$value,2,[System.MidpointRounding]::AwayFromZero))
}

# Applied-source arithmetic checks.
$reviewFY26OwnerCash = [decimal]84969+[decimal]9503-[decimal]30712-[decimal]15375-(-[decimal]12747)-[decimal]10043
$reviewTTMOwnerCash = [decimal]50469+[decimal]9011-[decimal]25260-[decimal]14745-[decimal]10395
$reviewExcessAssets = [decimal]73453-[decimal]10000-[decimal]9820
if ($reviewFY26OwnerCash -ne [decimal]51089) { throw 'FY2026 owner-cash correction failed' }
if ($reviewTTMOwnerCash -ne [decimal]9080) { throw 'TTM owner-cash check failed' }
if ($reviewExcessAssets -ne [decimal]53633) { throw 'Excess-assets correction failed' }

$expectedDates = @(
    '2027-11-10','2028-11-10','2029-11-10','2030-11-10','2031-11-10',
    '2032-11-10','2033-11-10','2034-11-10','2035-11-10','2036-11-10'
)
for ($i=0;$i -lt 10;$i++) {
    if ([string]$periodDates[$i] -ne $expectedDates[$i]) { throw "Period date mismatch at P$($i+1)" }
}

$prior = $stages.Interest
$probabilitySum = [decimal]0
foreach ($id in @('O1','O2','O3','O4','O5')) { $probabilitySum += $scenarios[$id].Probability }
if ([math]::Abs([double]($probabilitySum-[decimal]1)) -gt 0.000000001) { throw 'Probability sum failed' }

# Refute correctly retained the fixed-rate layers through P10, but its Gordon
# terminal cash flow immediately charged the scenario refinancing rate to the
# 2041 and 2051 notes. Add only the finite after-tax interest savings until the
# November 2041 and November 2051 maturities. Principal is sustainably refinanced,
# so no net principal flow is added.
$tailNotes = @(
    [pscustomobject]@{Principal=[decimal]497;EffectiveRate=[decimal]0.0341;LastPeriod=15},
    [pscustomobject]@{Principal=[decimal]486;EffectiveRate=[decimal]0.0352;LastPeriod=25}
)

$auditRows = @()
$tailRows = @()
$finalExact = [ordered]@{}
$weightedExact = [decimal]0
$maxBridgeResidual = [decimal]0
$maxExplicitPVResidual = [decimal]0
$maxTerminalPVResidual = [decimal]0

foreach ($id in @('O1','O2','O3','O4','O5')) {
    $scenario = $scenarios[$id]
    $result = $prior.Set[$id]

    # Independently sum the explicit cash flows and recheck every owner-cash bridge.
    $explicitPV = [decimal]0
    foreach ($row in $result.Rows) {
        $bridge = $row.NI+$row.DA-$row.Capex-$row.WC-$row.Other+$row.Borrow
        $bridgeResidual = [decimal][math]::Abs([double]($bridge-$row.OCF))
        if ($bridgeResidual -gt $maxBridgeResidual) { $maxBridgeResidual=$bridgeResidual }
        $explicitPV += $row.OCF/(Review-DF $r $row.Period)
    }
    $explicitPVResidual = [decimal][math]::Abs([double]($explicitPV-$result.PVExplicit))
    if ($explicitPVResidual -gt $maxExplicitPVResidual) { $maxExplicitPVResidual=$explicitPVResidual }

    # Independently rebuild the Refute-stage stable terminal cash flow from P10.
    $terminalPV = [decimal]0
    if (!$scenario.Contains('FailurePeriod')) {
        $y10 = $result.Rows[9]
        $terminalRevenue = $y10.Revenue*([decimal]1+$terminalG)
        $terminalGM = $y10.GrossProfit/$y10.Revenue
        $terminalOpIncome = $terminalRevenue*($terminalGM-$scenario.Opex[9])
        $terminalInterest = $y10.Debt*$scenario.Interest[9]
        $terminalPretax = $terminalOpIncome-$terminalInterest
        $terminalTax = if ($terminalPretax -gt 0) {$terminalPretax*$scenario.Tax[9]} else {[decimal]0}
        $terminalNI = $terminalPretax-$terminalTax
        $terminalDA = $terminalRevenue*$scenario.DA[9]
        $terminalCapex = $terminalRevenue*$scenario.Capex[9]
        $terminalAR = $terminalRevenue*$scenario.AR[9]
        $terminalInventory = $terminalRevenue*$scenario.Inventory[9]
        $terminalOCA = $terminalRevenue*$scenario.OtherCA[9]
        $terminalAP = $terminalRevenue*$scenario.AP[9]
        $terminalOCL = $terminalRevenue*$scenario.OtherCL[9]
        $terminalDeposits = $terminalRevenue*$scenario.Deposits[9]
        $terminalWC = ($terminalAR+$terminalInventory+$terminalOCA-$terminalAP-$terminalOCL)-($y10.AR+$y10.Inventory+$y10.OtherCA-$y10.AP-$y10.OtherCL)
        $terminalOther = -($terminalDeposits-$y10.Deposits)
        $terminalInvestment = $terminalCapex-$terminalDA+$terminalWC+$terminalOther
        $terminalBorrow = $L*$terminalInvestment
        $terminalOwnerCash = $terminalNI+$terminalDA-$terminalCapex-$terminalWC-$terminalOther+$terminalBorrow
        $terminalPV = ($terminalOwnerCash/($r-$terminalG))/(Review-DF $r 10)
    }
    $terminalPVResidual = [decimal][math]::Abs([double]($terminalPV-$result.PVTerminal))
    if ($terminalPVResidual -gt $maxTerminalPVResidual) { $maxTerminalPVResidual=$terminalPVResidual }

    # Finite fixed-rate tail following P10.
    $tailPV = [decimal]0
    $annualP11P15 = [decimal]0
    $annualP16P25 = [decimal]0
    if (!$scenario.Contains('FailurePeriod')) {
        $refinanceRate = $scenario.Interest[9]
        $taxRate = $scenario.Tax[9]
        foreach ($note in $tailNotes) {
            $annualAfterTaxSaving = $note.Principal*($refinanceRate-$note.EffectiveRate)*([decimal]1-$taxRate)
            foreach ($period in 11..$note.LastPeriod) {
                $tailPV += $annualAfterTaxSaving/(Review-DF $r $period)
            }
            if ($note.LastPeriod -ge 15) { $annualP11P15 += $annualAfterTaxSaving }
            if ($note.LastPeriod -ge 25) { $annualP16P25 += $annualAfterTaxSaving }
        }
    }

    $equity = $explicitPV+$terminalPV+$tailPV+$reviewExcessAssets+$valuationDateStub
    if ($equity -lt 0) { $equity=[decimal]0 }
    $perShare = $equity/$shares
    $finalExact[$id] = $perShare
    $weightedExact += $scenario.Probability*$perShare

    $auditRows += [pscustomobject]@{
        ID=$id
        PriorValue=$result.PerShare
        ExplicitPV=$explicitPV
        StableTerminalPV=$terminalPV
        FixedNoteTailPV=$tailPV
        FinalValue=$perShare
        Effect=$perShare-$result.PerShare
    }
    if ($tailPV -ne 0) {
        $tailRows += [pscustomobject]@{
            ID=$id
            P11P15AnnualSaving=$annualP11P15
            P16P25AnnualSaving=$annualP16P25
            PVAtValuationDate=$tailPV
            PerShareEffect=$tailPV/$shares
        }
    }
}

if ($maxBridgeResidual -gt [decimal]0.000001) { throw "Owner-cash residual $maxBridgeResidual" }
if ($maxExplicitPVResidual -gt [decimal]0.000001) { throw "Explicit PV residual $maxExplicitPVResidual" }
if ($maxTerminalPVResidual -gt [decimal]0.000001) { throw "Terminal PV residual $maxTerminalPVResidual" }

$table = @()
foreach ($id in @('O1','O2','O3','O4','O5')) {
    $table += [pscustomobject]@{
        id=$id
        name=$scenarios[$id].Name
        probability=[decimal]$scenarios[$id].Probability
        fair_value=(Round-Cents $finalExact[$id])
    }
}
$weightedFromRounded = [decimal]0
foreach ($row in $table) { $weightedFromRounded += $row.probability*$row.fair_value }
if ((Round-Cents $weightedExact) -ne (Round-Cents $weightedFromRounded)) { throw 'Rounded table weighted value mismatch' }

$descriptions = [ordered]@{
    O1='Successive platform qualifications and custom memory renewals preserve product-specific lock-in and strong owner cash after rival capacity arrives.'
    O2='Binding supply agreements and slow capacity ramps sustain scarcity economics through P4 before margins moderate without durable platform dominance.'
    O3='Strong near-term results give way to a conventional capacity and pricing downturn, followed by recovery without permanent competitive impairment.'
    O4='Rival supply, substitution, qualification losses, regulation, or contract erosion causes persistent weak owner-cash economics despite continued solvency.'
    O5='A severe operating or geopolitical shock and contract failure close ordinary financing and transfer value or control to creditors.'
}
$jsonObjects = @()
foreach ($row in $table) {
    $jsonObjects += [ordered]@{
        id=[string]$row.id
        name=[string]$row.name
        description=[string]$descriptions[$row.id]
        probability=[double]$row.probability
        fair_value=[double]$row.fair_value
    }
}
$jsonText = ConvertTo-Json -InputObject @($jsonObjects) -Depth 4
$parsedRaw = $jsonText | ConvertFrom-Json
$parsed = @()
foreach ($entry in @($parsedRaw)) {
    if ($entry -is [System.Array]) {
        foreach ($nested in $entry) { $parsed += $nested }
    } else { $parsed += $entry }
}
if ($parsed.Count -ne 5) { throw 'JSON count failed' }
if (($parsed.id | Select-Object -Unique).Count -ne 5) { throw 'JSON IDs are not unique' }
foreach ($item in $parsed) {
    if ($item.probability -isnot [double] -and $item.probability -isnot [decimal] -and $item.probability -isnot [int]) { throw "JSON probability type failed for $($item.id)" }
    if ($item.fair_value -isnot [double] -and $item.fair_value -isnot [decimal] -and $item.fair_value -isnot [int]) { throw "JSON value type failed for $($item.id)" }
    $matching = $table | Where-Object id -eq $item.id
    if ($null -eq $matching -or [decimal]$item.probability -ne $matching.probability -or [decimal]$item.fair_value -ne $matching.fair_value) { throw "JSON/table mismatch for $($item.id)" }
}

Write-Output "Baseline checks: FY2026 owner cash=$reviewFY26OwnerCash TTM owner cash=$reviewTTMOwnerCash excess assets=$reviewExcessAssets"
Write-Output "Timing: P1=$($periodDates[0]) P10=$($periodDates[9])"
Write-Output "Discounting: P1 factor=$(Review-DF $r 1) P10 factor=$(Review-DF $r 10)"
Write-Output "Probability sum=$probabilitySum"
Write-Output 'Changed post-P10 fixed-note tail schedule'
$tailRows | Format-Table -AutoSize | Out-String -Width 220 | Write-Output
Write-Output 'Outcome recomputation'
$auditRows | Format-Table -AutoSize | Out-String -Width 260 | Write-Output
Write-Output "Maximum owner-cash residual=$maxBridgeResidual explicit-PV residual=$maxExplicitPVResidual terminal-PV residual=$maxTerminalPVResidual"
Write-Output "Weighted exact=$weightedExact weighted from rounded table=$weightedFromRounded rounded=$(Round-Cents $weightedExact)"
Write-Output 'Final table'
$table | Format-Table -AutoSize | Out-String -Width 180 | Write-Output
Write-Output 'Validated JSON'
Write-Output $jsonText
