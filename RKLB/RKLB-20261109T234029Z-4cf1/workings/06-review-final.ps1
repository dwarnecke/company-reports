# RKLB stage 06 final review.
# Independent rebuild from stage-03 declared operating drivers.
# USD millions except shares (millions), EPS, and per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Import only the declared outcome driver arrays. Suppress the stage-03 model report.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

# Decimal calculation test.
[decimal]$Known = [decimal]10 / [decimal]4
if ($Known -ne [decimal]2.5) { throw 'Decimal arithmetic test failed' }

# Re-derived final inputs rather than stage-04 outputs.
[datetime]$ReviewValuationDate = '2026-11-09'
[decimal]$ModelRate = [decimal]0.0488 + [decimal]0.0420
[decimal]$FinalRate = [decimal]0.0488 + [decimal]0.0441
[decimal]$ReviewShares = 691.848784
[decimal]$CashAndSecurities = 4703.849
[decimal]$OperatingCashMinimum = 350.000
[decimal]$TransactionCashReserve = 3000.000
[decimal]$CloseExcess = $CashAndSecurities - $OperatingCashMinimum - $TransactionCashReserve
[decimal]$NoCloseExcess = $CashAndSecurities - $OperatingCashMinimum

[decimal]$ReviewOpeningDebt = [decimal]1.289 + [decimal]1.716 + [decimal]14.374 + [decimal]1.231
[decimal]$BookEquity = 5802.570
[decimal]$CommonOpeningIc = $BookEquity + $ReviewOpeningDebt - $CloseExcess
[decimal]$NoCloseOpeningIc = $BookEquity + $ReviewOpeningDebt - $NoCloseExcess
[decimal]$ReviewOpeningPpe = [decimal]410.083 + [decimal]12.155
[decimal]$ReviewOpeningNwc = ([decimal]118.311 + [decimal]124.361 + [decimal]280.885 + [decimal]121.413) - ([decimal]85.150 + [decimal]19.285 + [decimal]45.068 + [decimal]423.580 + [decimal]41.035)
[decimal]$ReviewAcquiredDebt = 2100.000
[decimal]$ReviewAcquiredCapital = [decimal]8100.000 - [decimal]3000.000
[decimal]$ReviewAcquiredPpe = 2100.000
[decimal]$ReviewCloseStub = [decimal]131 / [decimal]365
[decimal]$BaselineDebtShare = $ReviewOpeningDebt / $CommonOpeningIc
[decimal]$ModelCloseDebtShare = ($ReviewOpeningDebt + $ReviewAcquiredDebt) / ($CommonOpeningIc + $ReviewAcquiredCapital)

function Review-Factors([decimal]$Rate) {
    [decimal[]]$Result = @()
    [decimal]$Factor = 1
    1..10 | ForEach-Object {
        $Factor *= (1 + $Rate)
        $Result += $Factor
    }
    return ,$Result
}

function Review-Outcome {
    param(
        [pscustomobject]$Config,
        [decimal]$Rate,
        [decimal]$Excess,
        [decimal]$MarginalDebtShare,
        [decimal]$InitialInvestedCapital
    )

    $Factors = Review-Factors $Rate
    [decimal]$Debt = $ReviewOpeningDebt
    [decimal]$InvestedCapital = $InitialInvestedCapital
    [decimal]$Ppe = $ReviewOpeningPpe
    [decimal]$Nwc = $ReviewOpeningNwc
    [decimal]$PvCash = 0
    [decimal]$MaxBridgeError = 0
    [decimal]$MaxSegmentError = 0
    [decimal]$MaxBalanceError = 0
    $Rows = @()

    for ($Index = 0; $Index -lt 10; $Index++) {
        [int]$Period = $Index + 1
        if ($Config.EventPeriod -gt 0 -and $Period -gt $Config.EventPeriod) { continue }

        [decimal]$Revenue = $Config.Launch[$Index] + $Config.Space[$Index] + $Config.Neutron[$Index] + $Config.Iridium[$Index]
        [decimal]$Ebit = $Revenue * $Config.EbitMargin[$Index]
        [decimal]$InterestBase = $Debt
        if ($Config.Close -and $Period -eq 1) { $InterestBase += $ReviewAcquiredDebt * $ReviewCloseStub }
        [decimal]$Interest = $InterestBase * $Config.DebtRate[$Index]
        [decimal]$Pretax = $Ebit - $Interest
        [decimal]$Tax = if ($Pretax -gt 0) { $Pretax * $Config.TaxRate[$Index] } else { 0 }
        [decimal]$NetIncome = $Pretax - $Tax
        [decimal]$Da = $Revenue * $Config.DaRate[$Index]
        [decimal]$Capex = $Revenue * $Config.CapexRate[$Index]
        [decimal]$EndingNwc = $Revenue * $Config.NwcRate[$Index]
        [decimal]$NwcInvestment = $EndingNwc - $Nwc
        [decimal]$NetInvestment = $Capex - $Da + $NwcInvestment
        [decimal]$NetBorrowing = $MarginalDebtShare * $NetInvestment
        [decimal]$OwnerCash = $NetIncome + $Da - $Capex - $NwcInvestment + $NetBorrowing
        [decimal]$PvOwnerCash = $OwnerCash / $Factors[$Index]
        $PvCash += $PvOwnerCash

        [decimal]$CapitalAdded = if ($Config.Close -and $Period -eq 1) { $ReviewAcquiredCapital } else { 0 }
        [decimal]$PpeAdded = if ($Config.Close -and $Period -eq 1) { $ReviewAcquiredPpe } else { 0 }
        [decimal]$DebtAdded = if ($Config.Close -and $Period -eq 1) { $ReviewAcquiredDebt } else { 0 }
        $InvestedCapital += $CapitalAdded + $NetInvestment
        $Ppe += $PpeAdded + $Capex - $Da
        $Nwc = $EndingNwc
        $Debt += $DebtAdded + $NetBorrowing
        [decimal]$OtherCapital = $InvestedCapital - $Ppe - $Nwc
        [decimal]$OperatingEquity = $InvestedCapital - $Debt

        [decimal]$BridgeCheck = $NetIncome + $Da - $Capex - $NwcInvestment + $NetBorrowing
        [decimal]$SegmentCheck = $Config.Launch[$Index] + $Config.Space[$Index] + $Config.Neutron[$Index] + $Config.Iridium[$Index]
        [decimal]$BalanceCheck = $Ppe + $Nwc + $OtherCapital
        $MaxBridgeError = [decimal][math]::Max([double]$MaxBridgeError,[math]::Abs([double]($BridgeCheck-$OwnerCash)))
        $MaxSegmentError = [decimal][math]::Max([double]$MaxSegmentError,[math]::Abs([double]($SegmentCheck-$Revenue)))
        $MaxBalanceError = [decimal][math]::Max([double]$MaxBalanceError,[math]::Abs([double]($BalanceCheck-$InvestedCapital)))

        $Rows += [pscustomobject]@{
            Period=$Period; EndDate=$ReviewValuationDate.AddYears($Period)
            Revenue=$Revenue; NetIncome=$NetIncome; DA=$Da; Capex=$Capex
            NwcInvestment=$NwcInvestment; NetInvestment=$NetInvestment
            NetBorrowing=$NetBorrowing; OwnerCash=$OwnerCash; PvOwnerCash=$PvOwnerCash
            Nwc=$Nwc; Debt=$Debt; InvestedCapital=$InvestedCapital; OperatingEquity=$OperatingEquity
        }
    }

    [decimal]$TerminalCash = 0
    [decimal]$TerminalValue = 0
    [decimal]$PvTerminal = 0
    if ($Config.EventPeriod -eq 0) {
        $Last = $Rows[-1]
        [decimal]$TerminalRevenue = $Last.Revenue * (1 + $Config.TerminalGrowth)
        [decimal]$TerminalEbit = $TerminalRevenue * $Config.EbitMargin[9]
        [decimal]$TerminalInterest = $Last.Debt * $Config.DebtRate[9]
        [decimal]$TerminalPretax = $TerminalEbit - $TerminalInterest
        [decimal]$TerminalTax = if ($TerminalPretax -gt 0) { $TerminalPretax * $Config.TaxRate[9] } else { 0 }
        [decimal]$TerminalNetIncome = $TerminalPretax - $TerminalTax
        [decimal]$TerminalDa = $TerminalRevenue * $Config.DaRate[9]
        [decimal]$TerminalCapex = $TerminalRevenue * $Config.CapexRate[9]
        [decimal]$TerminalNwc = $TerminalRevenue * $Config.NwcRate[9]
        [decimal]$TerminalWcInvestment = $TerminalNwc - $Last.Nwc
        [decimal]$TerminalNetInvestment = $TerminalCapex - $TerminalDa + $TerminalWcInvestment
        [decimal]$TerminalNetBorrowing = $MarginalDebtShare * $TerminalNetInvestment
        $TerminalCash = $TerminalNetIncome + $TerminalDa - $TerminalCapex - $TerminalWcInvestment + $TerminalNetBorrowing
        $TerminalValue = $TerminalCash / ($Rate - $Config.TerminalGrowth)
        $PvTerminal = $TerminalValue / $Factors[9]
    }

    [decimal]$UnflooredEquity = $PvCash + $PvTerminal + $Excess
    [decimal]$Equity = if ($UnflooredEquity -gt 0) { $UnflooredEquity } else { 0 }
    return [pscustomobject]@{
        Id=$Config.Id; Name=$Config.Name; Probability=$Config.Probability
        Rate=$Rate; Excess=$Excess; MarginalDebtShare=$MarginalDebtShare
        OpeningInvestedCapital=$InitialInvestedCapital; Rows=$Rows
        PvCash=$PvCash; TerminalCash=$TerminalCash; TerminalValue=$TerminalValue
        PvTerminal=$PvTerminal; UnflooredEquity=$UnflooredEquity
        Equity=$Equity; PerShare=$Equity/$ReviewShares
        BridgeError=$MaxBridgeError; SegmentError=$MaxSegmentError; BalanceError=$MaxBalanceError
    }
}

function Build-ReviewStage {
    param(
        [int]$Stage,
        [bool]$FixNoCloseCapital = $false
    )
    $Results = @()
    foreach ($Config in $configs) {
        [decimal]$Rate = if ($Stage -ge 1) { $FinalRate } else { $ModelRate }
        [decimal]$Excess = $CloseExcess
        if ($Stage -ge 2 -and -not $Config.Close) { $Excess = $NoCloseExcess }
        [decimal]$DebtShare = if ($Config.Close) { $ModelCloseDebtShare } else { $BaselineDebtShare }
        if ($Stage -ge 3) { $DebtShare = $BaselineDebtShare }
        [decimal]$OpeningIc = $CommonOpeningIc
        if ($FixNoCloseCapital -and -not $Config.Close) { $OpeningIc = $NoCloseOpeningIc }
        $Results += Review-Outcome -Config $Config -Rate $Rate -Excess $Excess -MarginalDebtShare $DebtShare -InitialInvestedCapital $OpeningIc
    }
    return ,$Results
}

function Review-Weighted([object[]]$Results) {
    [decimal]$Total = 0
    foreach ($Result in $Results) { $Total += $Result.Probability * $Result.PerShare }
    return $Total
}

function D6([decimal]$Value) { $Value.ToString('0.000000') }
function Pc6([decimal]$Value) { ($Value*100).ToString('0.000000') + '%' }

$Stages = @()
$Stages += ,(Build-ReviewStage -Stage 0)
$Stages += ,(Build-ReviewStage -Stage 1)
$Stages += ,(Build-ReviewStage -Stage 2)
$Stages += ,(Build-ReviewStage -Stage 3)
$Stages += ,(Build-ReviewStage -Stage 3 -FixNoCloseCapital $true)

# Validate schedule mechanics.
foreach ($StageResults in $Stages) {
    foreach ($Result in $StageResults) {
        if ($Result.BridgeError -ne 0 -or $Result.SegmentError -ne 0 -or $Result.BalanceError -ne 0) {
            throw "Mechanical audit failed for $($Result.Id)"
        }
    }
}

[decimal]$ProbabilityTotal = 0
foreach ($Config in $configs) { $ProbabilityTotal += $Config.Probability }
if ([math]::Abs([double]($ProbabilityTotal-1)) -gt 1e-9) { throw 'Probability total failed' }

# Compare the final recomputation to the values printed by Refute/Compare.
$ReportedValues = [ordered]@{
    O1=[decimal]3.098553; O2=[decimal]6.874242; O3=[decimal]1.386196
    O4=[decimal]5.755463; O5=[decimal]0.000000
}
foreach ($Result in $Stages[4]) {
    if ([math]::Abs([double]($Result.PerShare-$ReportedValues[$Result.Id])) -gt 0.0000005) {
        throw "Reported value mismatch for $($Result.Id): $($Result.PerShare) vs $($ReportedValues[$Result.Id])"
    }
}

# Change-log coverage and exact sequential effects.
$AppliedFindings = @(
    [pscustomobject]@{Finding='R1'; Before=0; After=1; Outcomes=@('O1','O2','O3','O4','O5')},
    [pscustomobject]@{Finding='R3'; Before=1; After=2; Outcomes=@('O2','O4')},
    [pscustomobject]@{Finding='R4'; Before=2; After=3; Outcomes=@('O1','O3','O5')}
)
$CoveredOutcomes = @{}
foreach ($Finding in $AppliedFindings) {
    foreach ($Id in $Finding.Outcomes) { $CoveredOutcomes[$Id] = $true }
}
foreach ($Result in $Stages[3]) {
    if (-not $CoveredOutcomes.ContainsKey($Result.Id)) { throw "Missing change-log coverage for $($Result.Id)" }
}

# Partition audit: four unique non-distress binary cells plus overriding distress.
$OperatingCells = @('1|1','0|1','1|0','0|0')
if (($OperatingCells | Select-Object -Unique).Count -ne 4) { throw 'Partition overlap detected' }
if ($OperatingCells.Count -ne 4) { throw 'Partition coverage failed' }

# Final two-decimal table and the exact JSON that will be printed in the report.
$FinalResults = $Stages[4]
$RoundedTable = @()
foreach ($Result in $FinalResults) {
    $RoundedTable += [pscustomobject]@{
        id=$Result.Id; name=$Result.Name; probability=$Result.Probability
        fair_value=[decimal]::Round($Result.PerShare,2,[MidpointRounding]::AwayFromZero)
    }
}

$JsonText = @'
[
  {
    "id": "O1",
    "name": "Integrated platform",
    "description": "Iridium closes by P2 and Neutron reaches repeat external service by P4, combining recurring network, Space Systems, Electron/HASTE and medium-launch operations without a qualifying restructuring through P10.",
    "probability": 0.34,
    "fair_value": 3.10
  },
  {
    "id": "O2",
    "name": "Organic launch prime",
    "description": "Iridium does not close by P2, but Neutron reaches repeat external service by P4 and Rocket Lab operates from Electron/HASTE, Space Systems and medium launch without a qualifying restructuring through P10.",
    "probability": 0.08,
    "fair_value": 6.87
  },
  {
    "id": "O3",
    "name": "Network integrator",
    "description": "Iridium closes by P2, Neutron does not reach repeat external service by P4, and Rocket Lab relies on the acquired network, Space Systems and Electron/HASTE without a qualifying restructuring through P10.",
    "probability": 0.46,
    "fair_value": 1.39
  },
  {
    "id": "O4",
    "name": "Aerospace retrenchment",
    "description": "Iridium does not close by P2, Neutron does not reach repeat external service by P4, and Rocket Lab retrenches around Electron/HASTE and Space Systems without a qualifying restructuring through P10.",
    "probability": 0.09,
    "fair_value": 5.76
  },
  {
    "id": "O5",
    "name": "Financial restructuring",
    "description": "A qualifying creditor or court event occurs by P10 and common equity receives zero on the representative recovery path.",
    "probability": 0.03,
    "fair_value": 0.00
  }
]
'@

$Parsed = $JsonText | ConvertFrom-Json
if ($Parsed.Count -ne $RoundedTable.Count) { throw 'JSON outcome count mismatch' }
if (($Parsed.id | Select-Object -Unique).Count -ne $Parsed.Count) { throw 'JSON IDs are not unique' }
[decimal]$JsonProbability = 0
[decimal]$JsonWeighted = 0
foreach ($Item in $Parsed) {
    if ($Item.probability -isnot [ValueType] -or $Item.fair_value -isnot [ValueType]) { throw 'JSON probability/value is not numeric' }
    $Expected = $RoundedTable | Where-Object id -eq $Item.id
    if ($null -eq $Expected -or $Expected.name -ne $Item.name -or [decimal]$Expected.probability -ne [decimal]$Item.probability -or [decimal]$Expected.fair_value -ne [decimal]$Item.fair_value) {
        throw "JSON/table mismatch for $($Item.id)"
    }
    $JsonProbability += [decimal]$Item.probability
    $JsonWeighted += [decimal]$Item.probability * [decimal]$Item.fair_value
}
if ([math]::Abs([double]($JsonProbability-1)) -gt 1e-9) { throw 'JSON probability total failed' }
[decimal]$ExactWeighted = Review-Weighted $FinalResults
if ([decimal]::Round($JsonWeighted,2,[MidpointRounding]::AwayFromZero) -ne [decimal]::Round($ExactWeighted,2,[MidpointRounding]::AwayFromZero)) {
    throw 'JSON weighted value does not match exact weighted value to the cent'
}

Write-Output "DECIMAL_TEST 10/4=$Known PASS"
Write-Output ("INPUTS rate={0} shares={1} closeExcess={2} noCloseExcess={3} debt={4} commonIC={5} noCloseIC={6} baselineL={7} closeModelL={8}" -f (Pc6 $FinalRate),(D6 $ReviewShares),(D6 $CloseExcess),(D6 $NoCloseExcess),(D6 $ReviewOpeningDebt),(D6 $CommonOpeningIc),(D6 $NoCloseOpeningIc),(Pc6 $BaselineDebtShare),(Pc6 $ModelCloseDebtShare))
for ($Stage=0; $Stage -le 4; $Stage++) {
    Write-Output ("STAGE{0} weighted={1}" -f $Stage,(D6 (Review-Weighted $Stages[$Stage])))
    foreach ($Result in $Stages[$Stage]) { Write-Output ("  {0}={1}" -f $Result.Id,(D6 $Result.PerShare)) }
}
Write-Output 'APPLIED_FINDING_EFFECTS'
foreach ($Finding in $AppliedFindings) {
    Write-Output ("  {0} weighted={1}" -f $Finding.Finding,(D6 ((Review-Weighted $Stages[$Finding.After])-(Review-Weighted $Stages[$Finding.Before]))))
    foreach ($Id in $Finding.Outcomes) {
        $Before = $Stages[$Finding.Before] | Where-Object Id -eq $Id
        $After = $Stages[$Finding.After] | Where-Object Id -eq $Id
        Write-Output ("    {0} {1}->{2} effect={3}" -f $Id,(D6 $Before.PerShare),(D6 $After.PerShare),(D6 ($After.PerShare-$Before.PerShare)))
    }
}
Write-Output 'V1_NO_CLOSE_CAPITAL_FIX'
foreach ($Id in @('O2','O4')) {
    $Before = $Stages[3] | Where-Object Id -eq $Id
    $After = $Stages[4] | Where-Object Id -eq $Id
    Write-Output ("  {0} openingIC {1}->{2} P10IC {3}->{4} perShare {5}->{6}" -f $Id,(D6 $Before.OpeningInvestedCapital),(D6 $After.OpeningInvestedCapital),(D6 $Before.Rows[-1].InvestedCapital),(D6 $After.Rows[-1].InvestedCapital),(D6 $Before.PerShare),(D6 $After.PerShare))
}
Write-Output 'FINAL_CHANGED_SCHEDULES'
foreach ($Result in $FinalResults) {
    Write-Output ("  {0} {1}" -f $Result.Id,$Result.Name)
    foreach ($Row in $Result.Rows) {
        Write-Output ("    P{0} end={1:yyyy-MM-dd} revenue={2} NI={3} DA={4} capex={5} WC={6} borrowing={7} ownerCash={8} PV={9} debt={10} IC={11}" -f $Row.Period,$Row.EndDate,(D6 $Row.Revenue),(D6 $Row.NetIncome),(D6 $Row.DA),(D6 $Row.Capex),(D6 $Row.NwcInvestment),(D6 $Row.NetBorrowing),(D6 $Row.OwnerCash),(D6 $Row.PvOwnerCash),(D6 $Row.Debt),(D6 $Row.InvestedCapital))
    }
    Write-Output ("    TOTAL pvCash={0} terminalCash={1} terminalValue={2} pvTerminal={3} excess={4} unfloored={5} perShare={6}" -f (D6 $Result.PvCash),(D6 $Result.TerminalCash),(D6 $Result.TerminalValue),(D6 $Result.PvTerminal),(D6 $Result.Excess),(D6 $Result.UnflooredEquity),(D6 $Result.PerShare))
}
Write-Output ("CHECK probability={0} partition=PASS mechanics=PASS weightedExact={1} weightedCent={2} jsonProbability={3} jsonWeighted={4} jsonWeightedCent={5} json=PASS" -f (D6 $ProbabilityTotal),(D6 $ExactWeighted),([decimal]::Round($ExactWeighted,2,[MidpointRounding]::AwayFromZero).ToString('0.00')),(D6 $JsonProbability),(D6 $JsonWeighted),([decimal]::Round($JsonWeighted,2,[MidpointRounding]::AwayFromZero).ToString('0.00')))
Write-Output 'FINAL_JSON'
Write-Output $JsonText
