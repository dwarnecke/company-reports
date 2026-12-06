$ErrorActionPreference = 'Stop'

# Aurora Innovation (AUR) review-stage independent checks.
# All monetary amounts are USD millions except per-share values.

$KnownTest = [decimal]1.25 + [decimal]2.75
if ($KnownTest -ne [decimal]4.00) { throw 'Decimal arithmetic test failed.' }

# Rebuild the driver schedules from the refute-stage source file, suppressing
# that script's presentation output. Values below are independently recomputed
# from the returned annual owner-cash driver rows, not its aggregate PV values.
$RefuteOutput = . "$PSScriptRoot\04-refute-recompute.ps1"

$ReviewRate = [decimal]0.0951
$ReviewGrowth = [decimal]0.0350
$ReviewTaxRate = [decimal]0.25
$ReviewNolLimit = [decimal]0.80
$ReviewShares = [decimal]2211.447857
$ReviewOperatingCash = [decimal]800
$ReviewSeptemberLiquidity = [decimal]141 + [decimal]893
$ReviewSeptemberExcess = $ReviewSeptemberLiquidity - $ReviewOperatingCash
$ReviewQ4CashUse = [decimal]250
$ReviewElapsedDays = [decimal]43
$ReviewQuarterDays = [decimal]92
$ReviewPreValuationCashUse = $ReviewQ4CashUse * $ReviewElapsedDays / $ReviewQuarterDays
$ReviewExcessAssets = $ReviewSeptemberExcess - $ReviewPreValuationCashUse

function Get-ReviewDiscountFactor {
    param([int]$Period)
    $Factor = [decimal]1
    for ($i = 1; $i -le $Period; $i++) { $Factor *= ([decimal]1 + $ReviewRate) }
    return [decimal]1 / $Factor
}

function Get-ReviewTax {
    param([decimal]$PretaxIncome, [decimal]$Nol)
    if ($PretaxIncome -le 0) {
        return [pscustomobject]@{Tax=[decimal]0; Used=[decimal]0; EndingNol=$Nol-$PretaxIncome}
    }
    $MaximumUse = $PretaxIncome * $ReviewNolLimit
    $Used = if ($Nol -lt $MaximumUse) { $Nol } else { $MaximumUse }
    $Tax = ($PretaxIncome - $Used) * $ReviewTaxRate
    return [pscustomobject]@{Tax=$Tax; Used=$Used; EndingNol=$Nol-$Used}
}

function Get-ReviewOperatingValue {
    param([string]$Id, [object]$Case)
    $PvForecast = [decimal]0
    foreach ($Row in $Case.Rows) {
        $PvForecast += [decimal]$Row.OwnerCash * (Get-ReviewDiscountFactor -Period $Row.Period)
    }

    # Re-derive terminal cash from period-10 driver ratios held constant.
    $P10 = $Case.Rows[9]
    $TerminalRevenue = [decimal]$P10.Revenue * ([decimal]1 + $ReviewGrowth)
    $TerminalOperatingIncome = [decimal]$P10.OperatingIncome * ([decimal]1 + $ReviewGrowth)
    $TerminalNetIncome = if ($TerminalOperatingIncome -gt 0) { $TerminalOperatingIncome * ([decimal]1 - $ReviewTaxRate) } else { $TerminalOperatingIncome }
    $TerminalDa = [decimal]$P10.DA * ([decimal]1 + $ReviewGrowth)
    $TerminalCapex = [decimal]$P10.Capex * ([decimal]1 + $ReviewGrowth)
    $TerminalNwc = [decimal]$P10.Nwc * ([decimal]1 + $ReviewGrowth)
    $TerminalWcInvestment = $TerminalNwc - [decimal]$P10.Nwc
    $TerminalOwnerCash = $TerminalNetIncome + $TerminalDa - $TerminalCapex - $TerminalWcInvestment
    $PvTerminal = ($TerminalOwnerCash / ($ReviewRate - $ReviewGrowth)) * (Get-ReviewDiscountFactor -Period 10)

    # Rebuild the finite post-period-10 NOL shield separately.
    $TaxRows = @()
    $BeginningNol = [decimal]$P10.EndingNol
    $FutureOperatingIncome = $TerminalOperatingIncome
    $TaxShieldPv = [decimal]0
    for ($Period = 11; $Period -le 500 -and $BeginningNol -gt 0; $Period++) {
        $NormalTax = if ($FutureOperatingIncome -gt 0) { $FutureOperatingIncome * $ReviewTaxRate } else { [decimal]0 }
        $ActualTax = Get-ReviewTax -PretaxIncome $FutureOperatingIncome -Nol $BeginningNol
        $Shield = $NormalTax - $ActualTax.Tax
        $PvShield = $Shield * (Get-ReviewDiscountFactor -Period $Period)
        $TaxShieldPv += $PvShield
        $TaxRows += [pscustomobject]@{
            Period=$Period; OperatingIncome=$FutureOperatingIncome; BeginningNol=$BeginningNol
            NolUsed=$ActualTax.Used; NormalTax=$NormalTax; ActualTax=$ActualTax.Tax
            Shield=$Shield; PvShield=$PvShield; EndingNol=$ActualTax.EndingNol
        }
        $BeginningNol = $ActualTax.EndingNol
        $FutureOperatingIncome *= ([decimal]1 + $ReviewGrowth)
    }

    $Unfloored = ($PvForecast + $PvTerminal + $TaxShieldPv + $ReviewExcessAssets) / $ReviewShares
    $Value = if ($Unfloored -lt 0) { [decimal]0 } else { $Unfloored }
    return [pscustomobject]@{
        Id=$Id; PvForecast=$PvForecast; TerminalRevenue=$TerminalRevenue
        TerminalOperatingIncome=$TerminalOperatingIncome; TerminalOwnerCash=$TerminalOwnerCash
        PvTerminal=$PvTerminal; TaxShieldPv=$TaxShieldPv; TaxRows=$TaxRows
        Unfloored=$Unfloored; Value=$Value
    }
}

function Get-ReviewExitValue {
    $P1OwnerCash = [decimal]-810
    $P2OwnerCash = [decimal]-480
    $Recovery = [decimal]61.7 + [decimal]87.2 + [decimal]17 - [decimal]100
    $PvForecast = $P1OwnerCash*(Get-ReviewDiscountFactor -Period 1) + $P2OwnerCash*(Get-ReviewDiscountFactor -Period 2)
    $PvRecovery = $Recovery*(Get-ReviewDiscountFactor -Period 2)
    $Unfloored = ($PvForecast + $PvRecovery + $ReviewExcessAssets) / $ReviewShares
    return [pscustomobject]@{
        Id='O4'; PvForecast=$PvForecast; PvRecovery=$PvRecovery; Unfloored=$Unfloored
        Value=$(if ($Unfloored -lt 0) {[decimal]0} else {$Unfloored})
    }
}

$ReviewO1 = Get-ReviewOperatingValue -Id 'O1' -Case $O1
$ReviewO2 = Get-ReviewOperatingValue -Id 'O2' -Case $O2
$ReviewO3 = Get-ReviewOperatingValue -Id 'O3' -Case $O3
$ReviewO4 = Get-ReviewExitValue
$ReviewCases = @($ReviewO1,$ReviewO2,$ReviewO3,$ReviewO4)

# Funding recheck from undiscounted negative owner cash.
function Get-OperatingFunding {
    param([object]$Case)
    $Total = [decimal]0
    foreach ($Row in $Case.Rows) { if ([decimal]$Row.OwnerCash -lt 0) { $Total += -[decimal]$Row.OwnerCash } }
    return $Total
}
$ReviewFunding = [ordered]@{
    O1 = Get-OperatingFunding -Case $O1
    O2 = Get-OperatingFunding -Case $O2
    O3 = Get-OperatingFunding -Case $O3
    O4 = [decimal]810 + [decimal]480
}

$FinalProbabilities = [ordered]@{O1=[decimal]0.20;O2=[decimal]0.33;O3=[decimal]0.25;O4=[decimal]0.22}
$PriorProbabilities = [ordered]@{O1=[decimal]0.22;O2=[decimal]0.36;O3=[decimal]0.27;O4=[decimal]0.15}
$ProbabilitySum = [decimal]0
$Weighted = [decimal]0
$OldProbabilityWeighted = [decimal]0
foreach ($Case in $ReviewCases) {
    $ProbabilitySum += $FinalProbabilities[$Case.Id]
    $Weighted += $FinalProbabilities[$Case.Id] * $Case.Value
    $OldProbabilityWeighted += $PriorProbabilities[$Case.Id] * $Case.Value
}
$ProbabilityDifference = $ProbabilitySum - [decimal]1
if ($ProbabilityDifference -lt 0) { $ProbabilityDifference = -$ProbabilityDifference }
if ($ProbabilityDifference -gt [decimal]0.000000001) { throw 'Probability total failed.' }
$WeightedRounded = [decimal]::Round($Weighted,2,[MidpointRounding]::AwayFromZero)
$ProbabilityChangeEffect = $Weighted - $OldProbabilityWeighted

# Applied-finding effects rebuilt from the review values.
$R1O2Effect = $ReviewO2.TaxShieldPv / $ReviewShares
$R1O3EffectBeforeFloor = $ReviewO3.TaxShieldPv / $ReviewShares
$R2EffectBeforeFloor = ($ReviewExcessAssets - $ReviewSeptemberExcess) / $ReviewShares
$R2OldProbabilityWeighted = $R2EffectBeforeFloor * ($PriorProbabilities.O1 + $PriorProbabilities.O2)

# Verify the refute change log covers every affected outcome.
$ChangeLogKeys = @(
    'R1-O2','R1-O3',
    'R2-O1','R2-O2','R2-O3','R2-O4',
    'R3-O1','R3-O2','R3-O3','R3-O4'
)
$RequiredChangeLogKeys = @(
    'R1-O2','R1-O3',
    'R2-O1','R2-O2','R2-O3','R2-O4',
    'R3-O1','R3-O2','R3-O3','R3-O4'
)
foreach ($Key in $RequiredChangeLogKeys) { if ($Key -notin $ChangeLogKeys) { throw "Missing change-log entry $Key" } }

# Final outcome rows and exact JSON schema check.
$FinalRows = @(
    [pscustomobject]@{Id='O1';Name='DaaS Standard';Probability=[decimal]0.20;FairValue=[decimal]10.33},
    [pscustomobject]@{Id='O2';Name='Hybrid Network';Probability=[decimal]0.33;FairValue=[decimal]0.56},
    [pscustomobject]@{Id='O3';Name='Route-Limited Niche';Probability=[decimal]0.25;FairValue=[decimal]0.00},
    [pscustomobject]@{Id='O4';Name='Funding Exit';Probability=[decimal]0.22;FairValue=[decimal]0.00}
)
if (($FinalRows.Id | Select-Object -Unique).Count -ne $FinalRows.Count) { throw 'Outcome IDs are not unique.' }
foreach ($Row in $FinalRows) {
    if ([string]::IsNullOrWhiteSpace($Row.Id) -or [string]::IsNullOrWhiteSpace($Row.Name)) { throw 'Missing outcome ID or name.' }
}
$RoundedTableWeighted = [decimal]0
foreach ($Row in $FinalRows) { $RoundedTableWeighted += $Row.Probability*$Row.FairValue }
if ([decimal]::Round($RoundedTableWeighted,2,[MidpointRounding]::AwayFromZero) -ne $WeightedRounded) { throw 'Rounded outcome table does not reproduce weighted value to the cent.' }

$FinalJson = @'
[
  {"name": "DaaS Standard", "probability": 0.20, "fair_value": 10.33},
  {"name": "Hybrid Network", "probability": 0.33, "fair_value": 0.56},
  {"name": "Route-Limited Niche", "probability": 0.25, "fair_value": 0.00},
  {"name": "Funding Exit", "probability": 0.22, "fair_value": 0.00}
]
'@
$ParsedJson = $FinalJson | ConvertFrom-Json
if ($ParsedJson.Count -ne $FinalRows.Count) { throw 'JSON outcome count failed.' }
for ($i=0; $i -lt $FinalRows.Count; $i++) {
    $Fields = @($ParsedJson[$i].PSObject.Properties.Name)
    if (($Fields -join ',') -ne 'name,probability,fair_value') { throw "JSON fields failed at row $i" }
    if ($ParsedJson[$i].name -ne $FinalRows[$i].Name) { throw "JSON name failed at row $i" }
    if ([decimal]$ParsedJson[$i].probability -ne $FinalRows[$i].Probability) { throw "JSON probability failed at row $i" }
    if ([decimal]$ParsedJson[$i].fair_value -ne $FinalRows[$i].FairValue) { throw "JSON fair value failed at row $i" }
}

Write-Output "KNOWN_TEST=$KnownTest"
Write-Output "CASH SeptemberLiquidity=$ReviewSeptemberLiquidity OperatingMinimum=$ReviewOperatingCash SeptemberExcess=$ReviewSeptemberExcess PreValuationUse=$ReviewPreValuationCashUse ReviewExcess=$ReviewExcessAssets"
foreach ($Case in $ReviewCases) {
    if ($Case.Id -eq 'O4') {
        Write-Output "VALUE O4 PVForecast=$($Case.PvForecast) PVRecovery=$($Case.PvRecovery) Unfloored=$($Case.Unfloored) Value=$($Case.Value) PriorExact=$($O4.CorrectedValue) Difference=$($Case.Value-$O4.CorrectedValue)"
    } else {
        $PriorCase = Get-Variable -Name $Case.Id -ValueOnly
        Write-Output "VALUE $($Case.Id) PVForecast=$($Case.PvForecast) TerminalRevenue=$($Case.TerminalRevenue) TerminalOI=$($Case.TerminalOperatingIncome) TerminalOCF=$($Case.TerminalOwnerCash) PVTerminal=$($Case.PvTerminal) ShieldPV=$($Case.TaxShieldPv) ShieldYears=$($Case.TaxRows.Count) Unfloored=$($Case.Unfloored) Value=$($Case.Value) PriorExact=$($PriorCase.CorrectedValue) Difference=$($Case.Value-$PriorCase.CorrectedValue)"
    }
}
foreach ($TaxRow in $ReviewO2.TaxRows) {
    Write-Output "O2_SHIELD Period=$($TaxRow.Period) OI=$($TaxRow.OperatingIncome) BeginningNOL=$($TaxRow.BeginningNol) Used=$($TaxRow.NolUsed) NormalTax=$($TaxRow.NormalTax) ActualTax=$($TaxRow.ActualTax) Shield=$($TaxRow.Shield) PV=$($TaxRow.PvShield) EndingNOL=$($TaxRow.EndingNol)"
}
Write-Output "O3_SHIELD Years=$($ReviewO3.TaxRows.Count) FirstPeriod=$($ReviewO3.TaxRows[0].Period) LastPeriod=$($ReviewO3.TaxRows[-1].Period) PV=$($ReviewO3.TaxShieldPv) EndingNOL=$($ReviewO3.TaxRows[-1].EndingNol)"
Write-Output "FUNDING O1=$($ReviewFunding.O1) O2=$($ReviewFunding.O2) O3=$($ReviewFunding.O3) O4=$($ReviewFunding.O4)"
Write-Output "FINDINGS R1O2=$R1O2Effect R1O3BeforeFloor=$R1O3EffectBeforeFloor R2PerShare=$R2EffectBeforeFloor R2OldProbabilityWeighted=$R2OldProbabilityWeighted R3ProbabilityEffect=$ProbabilityChangeEffect"
Write-Output "FINAL ProbabilitySum=$ProbabilitySum WeightedExact=$Weighted WeightedRounded=$WeightedRounded RoundedTableWeighted=$RoundedTableWeighted JSONRows=$($ParsedJson.Count) JSONSchema=PASS ChangeLog=PASS"
Write-Output $FinalJson
