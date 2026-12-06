# Microsoft review-stage independent reconstruction and final-table checks.
# Monetary inputs are USD billions except per-share amounts and where noted.
# All numeric work uses [decimal]; discount factors use repeated division.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------ review inputs ------------------------
# Source-supported 4 November 2026 notes correction.
[decimal]$ReviewNewDebtCarryingValue = 24.877000
[decimal]$ReviewNewCashProxy = 24.877000

# Values printed by Refute/Compare and exact values previously recomputed.
$ExpectedPrinted = @{
    O1=[decimal]'456.92'; O2=[decimal]'290.50';
    O3=[decimal]'177.21'; O4=[decimal]'236.35'
}
$ExpectedExact = @{
    O1=[decimal]'456.91632928857879524314792682'
    O2=[decimal]'290.50191936164764755610748809'
    O3=[decimal]'177.21388557064845677815632098'
    O4=[decimal]'236.34970664558870568117468116'
}
$ExpectedOriginal = @{
    O1=[decimal]'455.38023994696120612716248656'
    O2=[decimal]'288.88939432983061822546356430'
    O3=[decimal]'175.53623190339521803383889645'
    O4=[decimal]'234.73718161377167635053075737'
}
[decimal]$ExpectedWeightedChange = [decimal]'1.59172005105268465683155549'

# Import stated outcome drivers and reported baseline inputs. The review does
# not call the prior projection function; it reconstructs the DCF below.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

# --------------------------- controls --------------------------
[decimal]$Known = [decimal]100 / [decimal]4
if ($Known -ne [decimal]25) { throw 'Known decimal calculation failed.' }
if ($ReviewNewDebtCarryingValue -ne $NewNoteDebtCarryingValue) { throw 'Review debt input differs from Refute.' }
if ($ReviewNewCashProxy -ne $NewNoteNetCashProceeds) { throw 'Review cash input differs from Refute.' }

function Review-Outcome {
    param(
        $Case,
        [decimal]$OpeningDebtReview,
        [decimal]$ExcessAssetsReview
    )

    [decimal]$Agents = 0
    [decimal]$Devices = 0
    [decimal]$Debt = $OpeningDebtReview
    [decimal]$PriorNwc = $OpeningOperatingCurrentAssets - $OpeningOperatingCurrentLiabilities
    [decimal]$DiscountFactor = 1
    [decimal]$PvExplicit = 0
    $Rows = [System.Collections.Generic.List[object]]::new()

    for ($i=0; $i -lt 10; $i++) {
        if ($i -eq 0) {
            $Agents = [decimal]$Case.P1A
            $Devices = [decimal]$Case.P1D
        } else {
            $Agents = $Agents * ([decimal]1 + [decimal]$Case.AG[$i])
            $Devices = $Devices * ([decimal]1 + [decimal]$Case.DG[$i])
        }

        [decimal]$Revenue = $Agents + $Devices
        [decimal]$OperatingMargin = [decimal]$Case.GM[$i] - [decimal]$Case.RD[$i] - [decimal]$Case.SM[$i] - [decimal]$Case.GA[$i]
        [decimal]$OperatingIncome = $Revenue * $OperatingMargin
        [decimal]$Interest = $Debt * $InterestRate
        [decimal]$NetIncome = ($OperatingIncome - $Interest) * ([decimal]1 - $TaxRate)
        [decimal]$Capex = $Revenue * [decimal]$Case.Capex[$i]
        [decimal]$Da = $Revenue * [decimal]$Case.DA[$i]
        [decimal]$Other = $Revenue * [decimal]$Case.Other[$i]
        [decimal]$Nwc = $Revenue * [decimal]$Case.NWC[$i]
        [decimal]$NwcInvestment = $Nwc - $PriorNwc
        [decimal]$NetInvestment = $Capex - $Da + $NwcInvestment + $Other
        [decimal]$Borrowing = $DebtShare * $NetInvestment
        [decimal]$OwnerCashFlow = $NetIncome + $Da - $Capex - $NwcInvestment - $Other + $Borrowing
        [decimal]$ClosingDebt = $Debt + $Borrowing
        $DiscountFactor = $DiscountFactor / ([decimal]1 + $R)
        [decimal]$Pv = $OwnerCashFlow * $DiscountFactor
        $PvExplicit += $Pv

        $Rows.Add([pscustomobject]@{
            Period=$i+1; Revenue=$Revenue; OperatingMargin=$OperatingMargin;
            OperatingIncome=$OperatingIncome; Interest=$Interest; NetIncome=$NetIncome;
            Capex=$Capex; DA=$Da; NwcInvestment=$NwcInvestment; Other=$Other;
            NetInvestment=$NetInvestment; Borrowing=$Borrowing;
            OwnerCashFlow=$OwnerCashFlow; ClosingDebt=$ClosingDebt;
            DiscountFactor=$DiscountFactor; PV=$Pv
        })

        $Debt = $ClosingDebt
        $PriorNwc = $Nwc
    }

    $Last = $Rows[9]
    [decimal]$P11Revenue = [decimal]$Last.Revenue * ([decimal]1 + [decimal]$Case.G)
    [decimal]$P11OperatingIncome = $P11Revenue * [decimal]$Last.OperatingMargin
    [decimal]$P11Nopat = $P11OperatingIncome * ([decimal]1 - $TaxRate)
    [decimal]$P11NetIncome = ($P11OperatingIncome - ([decimal]$Last.ClosingDebt * $InterestRate)) * ([decimal]1 - $TaxRate)
    [decimal]$P11NetInvestment = ([decimal]$Case.G / [decimal]$Case.NewR) * $P11Nopat
    [decimal]$P11Borrowing = $DebtShare * $P11NetInvestment
    [decimal]$P11OwnerCashFlow = $P11NetIncome - $P11NetInvestment + $P11Borrowing
    [decimal]$TerminalValue = $P11OwnerCashFlow / ($R - [decimal]$Case.G)
    [decimal]$PvTerminal = $TerminalValue * $DiscountFactor
    [decimal]$EquityValue = $PvExplicit + $PvTerminal + $ExcessAssetsReview
    [decimal]$PerShare = $EquityValue / $Shares

    return [pscustomobject]@{
        Rows=$Rows; PvExplicit=$PvExplicit; P11Nopat=$P11Nopat;
        P11NetInvestment=$P11NetInvestment; P11OwnerCashFlow=$P11OwnerCashFlow;
        TerminalValue=$TerminalValue; PvTerminal=$PvTerminal;
        EquityValue=$EquityValue; PerShare=$PerShare
    }
}

# Baseline touched by R2.
[decimal]$ReviewBaseDebt = $SeniorDebt + $FinanceLeaseDebt
[decimal]$ReviewCorrectedDebt = $ReviewBaseDebt + $ReviewNewDebtCarryingValue
[decimal]$ReviewBaseExcessAssets = $CashAndShortInvestments + $EquityAndOtherInvestments - $RestrictedSupplierInvestments - ($TtmRevenue*$MinimumCashRatio)
[decimal]$ReviewCorrectedExcessAssets = $ReviewBaseExcessAssets + $ReviewNewCashProxy

if ($ReviewCorrectedDebt -ne [decimal]'131.331') { throw "Corrected debt failed: $ReviewCorrectedDebt" }
if ($ReviewCorrectedExcessAssets -ne [decimal]'107.6651') { throw "Corrected excess assets failed: $ReviewCorrectedExcessAssets" }

$ReviewBase = @{}
$ReviewCorrected = @{}
[decimal]$ReviewWeightedBase = 0
[decimal]$ReviewWeightedCorrected = 0
[decimal]$ProbabilityTotal = 0

foreach ($Case in $Cases) {
    if ([string]::IsNullOrWhiteSpace([string]$Case.Id)) { throw 'Missing outcome ID.' }
    if ([string]::IsNullOrWhiteSpace([string]$Case.Name)) { throw "Missing name for $($Case.Id)." }
    if ([decimal]$Case.P -le 0) { throw "Non-positive probability for $($Case.Id)." }
    if (([decimal]$Case.P * [decimal]20) -ne [decimal]([int]([decimal]$Case.P * [decimal]20))) { throw "Probability not in 0.05 steps: $($Case.Id)" }

    $Base = Review-Outcome -Case $Case -OpeningDebtReview $ReviewBaseDebt -ExcessAssetsReview $ReviewBaseExcessAssets
    $Corrected = Review-Outcome -Case $Case -OpeningDebtReview $ReviewCorrectedDebt -ExcessAssetsReview $ReviewCorrectedExcessAssets
    $ReviewBase[$Case.Id] = $Base
    $ReviewCorrected[$Case.Id] = $Corrected
    $ReviewWeightedBase += [decimal]$Case.P * [decimal]$Base.PerShare
    $ReviewWeightedCorrected += [decimal]$Case.P * [decimal]$Corrected.PerShare
    $ProbabilityTotal += [decimal]$Case.P

    if ([decimal]$Base.PerShare -ne $ExpectedOriginal[$Case.Id]) { throw "Original value failed for $($Case.Id): $($Base.PerShare)" }
    if ([decimal]$Corrected.PerShare -ne $ExpectedExact[$Case.Id]) { throw "Corrected value failed for $($Case.Id): $($Corrected.PerShare)" }
    if ([math]::Round([decimal]$Corrected.PerShare,2) -ne $ExpectedPrinted[$Case.Id]) { throw "Printed value failed for $($Case.Id)." }
}

[decimal]$ProbabilityDifference = $ProbabilityTotal - [decimal]1
if ($ProbabilityDifference -lt 0) { $ProbabilityDifference = -$ProbabilityDifference }
if ($ProbabilityDifference -gt [decimal]'0.000000001') { throw "Probability total failed: $ProbabilityTotal" }
[decimal]$ReviewWeightedChange = $ReviewWeightedCorrected - $ReviewWeightedBase
if ($ReviewWeightedChange -ne $ExpectedWeightedChange) { throw "Weighted R2 effect failed: $ReviewWeightedChange" }

# Check exact and printed-table weighted values independently.
[decimal]$PrintedWeighted = 0
foreach ($Case in $Cases) { $PrintedWeighted += [decimal]$Case.P * $ExpectedPrinted[$Case.Id] }
[decimal]$ExactWeightedRounded = [math]::Round($ReviewWeightedCorrected,2)
[decimal]$PrintedWeightedRounded = [math]::Round($PrintedWeighted,2)
if ($ExactWeightedRounded -ne [decimal]'331.95') { throw "Exact weighted rounding failed: $ExactWeightedRounded" }
if ($PrintedWeightedRounded -ne [decimal]'331.95') { throw "Printed weighted rounding failed: $PrintedWeightedRounded" }

# Validate the exact final JSON shape and values that will be emitted.
$FinalJson = @'
[
  {"name": "Stack Compounds", "probability": 0.40, "fair_value": 456.92},
  {"name": "Compute Utility", "probability": 0.30, "fair_value": 290.50},
  {"name": "Agent Displacement", "probability": 0.15, "fair_value": 177.21},
  {"name": "Regulated Access", "probability": 0.15, "fair_value": 236.35}
]
'@
$Parsed = $FinalJson | ConvertFrom-Json
if ($Parsed.Count -ne 4) { throw "JSON outcome count failed: $($Parsed.Count)" }
for ($i=0; $i -lt 4; $i++) {
    $Props = @($Parsed[$i].PSObject.Properties.Name)
    if ($Props.Count -ne 3 -or $Props -notcontains 'name' -or $Props -notcontains 'probability' -or $Props -notcontains 'fair_value') { throw "JSON shape failed at index $i." }
    $Case = $Cases[$i]
    if ([string]$Parsed[$i].name -ne [string]$Case.Name) { throw "JSON name failed at index $i." }
    if ([decimal]$Parsed[$i].probability -ne [decimal]$Case.P) { throw "JSON probability failed at index $i." }
    if ([decimal]$Parsed[$i].fair_value -ne $ExpectedPrinted[$Case.Id]) { throw "JSON value failed at index $i." }
}

Write-Output 'REVIEW BASELINE TOUCHED BY R2'
[pscustomobject]@{
    BaseDebt=$ReviewBaseDebt; AddedDebt=$ReviewNewDebtCarryingValue;
    CorrectedDebt=$ReviewCorrectedDebt; BaseExcessAssets=$ReviewBaseExcessAssets;
    AddedCashProxy=$ReviewNewCashProxy; CorrectedExcessAssets=$ReviewCorrectedExcessAssets
} | Format-List

Write-Output 'OUTCOME RECOMPUTATION'
foreach ($Case in $Cases) {
    $Base = $ReviewBase[$Case.Id]
    $Corrected = $ReviewCorrected[$Case.Id]
    [pscustomobject]@{
        Id=$Case.Id; Probability=$Case.P; Original=$Base.PerShare;
        Corrected=$Corrected.PerShare; Effect=([decimal]$Corrected.PerShare-[decimal]$Base.PerShare);
        PvExplicit=$Corrected.PvExplicit; P11Nopat=$Corrected.P11Nopat;
        P11NetInvestment=$Corrected.P11NetInvestment;
        P11OwnerCashFlow=$Corrected.P11OwnerCashFlow;
        TerminalValue=$Corrected.TerminalValue; PvTerminal=$Corrected.PvTerminal
    } | Format-List
}

Write-Output 'FINAL CHECKS'
[pscustomobject]@{
    ProbabilityTotal=$ProbabilityTotal; WeightedBase=$ReviewWeightedBase;
    WeightedCorrected=$ReviewWeightedCorrected; WeightedChange=$ReviewWeightedChange;
    PrintedWeighted=$PrintedWeighted; ExactWeightedRounded=$ExactWeightedRounded;
    PrintedWeightedRounded=$PrintedWeightedRounded; JsonParsed=$true
} | Format-List
