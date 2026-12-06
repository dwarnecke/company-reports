# Final review-stage independent recomputation of the outcomes changed by R1.
# Units: USD millions except per-share values, shares, and rates.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---------------------------- Model inputs ---------------------------------
[decimal]$Treasury10Y = 0.0491
[decimal]$ERP = 0.0441
[decimal]$DiscountRate = $Treasury10Y + $ERP
[decimal]$TaxRate = 0.23
[decimal]$DebtInterestRate = 0.05
[decimal]$Shares = 1043.011

[decimal]$OpeningDebt = 7524
[decimal]$BookEquity = 13096
[decimal]$Cash = 2393
[decimal]$CurrentMarketableSecurities = 2214
[decimal]$LongMarketableSecurities = 2354
[decimal]$StrategicInvestments = 2050
[decimal]$FY26Subscription = 15785
[decimal]$FY26Professional = 447
[decimal]$Q4Subscription = 4250
[decimal]$Q4Professional = 120
[decimal]$MinimumCash = ($FY26Subscription + $FY26Professional) * 0.05
[decimal]$ExcessAssets = $Cash + $CurrentMarketableSecurities + $LongMarketableSecurities + $StrategicInvestments - $MinimumCash
[decimal]$InvestedCapital = $OpeningDebt + $BookEquity - $ExcessAssets
[decimal]$CorrectDebtShare = $OpeningDebt / $InvestedCapital
[decimal]$OldDebtShare = $OpeningDebt / ($OpeningDebt + $BookEquity)

# Inputs needed to reproduce applied findings R2 and R3.
[decimal]$OpeningTtmRevenue = 12667
[decimal]$OpeningDebtForRoic = 1491
[decimal]$OpeningEquityForRoic = 11301
[decimal]$OpeningCashAndInvestments = 2725 + 2686 + 4266 + 1508
[decimal]$TtmRevenue = 13278 + 11863 - 9710
[decimal]$TtmOperatingIncome = 1824 + 1050 - 1381
[decimal]$TtmNetIncome = 1748 + 1044 - 1347
[decimal]$TtmDA = 738 + 1055 - 526
[decimal]$TtmCapex = 868 + 346 - 630
[decimal]$TtmWorkingCapitalInvestment = -1 * ((-312 + 442 - 740) + (-758 - 589 + 462) + (-384 - 221 + 199) + (55 + 81 - 48) + (1179 - 845 + 713) + (249 - 122 + 211))
[decimal]$TtmOtherReinvestment = 10036 + 227
[decimal]$TtmNetBorrowing = 3943 + 3991 - 4000 + 4529 - 2484
[decimal]$TtmNormalizedNetIncome = $TtmNetIncome - (367 * (1 - $TaxRate)) + ((218 + 188 + 37) * (1 - $TaxRate))

$Outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Control Tower'; Probability=[decimal]0.35; FY27Sub=[decimal]0.18; FY27Pro=[decimal]0.10
        SubGrowth=[decimal[]]@(0.17,0.15,0.13,0.11,0.09,0.07,0.055,0.045,0.04)
        ProGrowth=[decimal[]]@(0.08,0.07,0.06,0.05,0.04,0.03,0.03,0.03,0.03)
        Margin=[decimal[]]@(0.12,0.14,0.16,0.18,0.20,0.22,0.23,0.24,0.25,0.26)
        DA=[decimal[]]@(0.08,0.075,0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.04)
        Capex=[decimal[]]@(0.035,0.038,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04)
        WC=[decimal[]]@(0.005,0.005,0.005,0.005,0.005,0.0048,0.0046,0.0044,0.0042,0.004)
        Other=[decimal[]]@(0.02,0.02,0.02,0.02,0.02,0.018,0.016,0.014,0.012,0.01)
        TerminalGrowth=[decimal]0.03; ReturnOnNewCapital=[decimal]0.15
        ExpectedBefore=[decimal]79.43; ExpectedAfter=[decimal]82.09
    },
    [pscustomobject]@{
        ID='O2'; Name='Captive Core'; Probability=[decimal]0.40; FY27Sub=[decimal]0.14; FY27Pro=[decimal]0.08
        SubGrowth=[decimal[]]@(0.12,0.10,0.08,0.07,0.06,0.05,0.045,0.04,0.035)
        ProGrowth=[decimal[]]@(0.06,0.05,0.04,0.04,0.03,0.03,0.03,0.03,0.03)
        Margin=[decimal[]]@(0.105,0.11,0.12,0.13,0.14,0.15,0.16,0.17,0.18,0.19)
        DA=[decimal[]]@(0.08,0.075,0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.04)
        Capex=[decimal[]]@(0.032,0.033,0.035,0.035,0.035,0.035,0.035,0.035,0.035,0.035)
        WC=[decimal[]]@(0.005,0.005,0.005,0.005,0.005,0.0048,0.0046,0.0044,0.0042,0.004)
        Other=[decimal[]]@(0.01,0.01,0.01,0.01,0.01,0.009,0.008,0.007,0.006,0.005)
        TerminalGrowth=[decimal]0.025; ReturnOnNewCapital=[decimal]0.12
        ExpectedBefore=[decimal]47.05; ExpectedAfter=[decimal]48.25
    },
    [pscustomobject]@{
        ID='O3'; Name='Agent Bypass'; Probability=[decimal]0.20; FY27Sub=[decimal]0.07; FY27Pro=[decimal]0
        SubGrowth=[decimal[]]@(0.03,-0.02,-0.04,-0.03,-0.01,0.01,0.02,0.025,0.03)
        ProGrowth=[decimal[]]@(0,-0.03,-0.05,-0.04,-0.02,0,0.01,0.02,0.02)
        Margin=[decimal[]]@(0.08,0.06,0.02,-0.02,-0.03,-0.01,0.02,0.05,0.08,0.10)
        DA=[decimal[]]@(0.08,0.075,0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.04)
        Capex=[decimal[]]@(0.03,0.028,0.025,0.025,0.025,0.028,0.03,0.03,0.03,0.03)
        WC=[decimal[]]@(0.003,0.003,0.003,0.003,0.003,0.0028,0.0026,0.0024,0.0022,0.002)
        Other=[decimal[]]@(0.005,0.005,0.005,0.003,0.002,0.001,0,0,0,0)
        TerminalGrowth=[decimal]0.02; ReturnOnNewCapital=$DiscountRate
        ExpectedBefore=[decimal]15.94; ExpectedAfter=[decimal]15.96
    },
    [pscustomobject]@{
        ID='O4'; Name='Federal Exclusion'; Probability=[decimal]0.04; FY27Sub=[decimal]0.05; FY27Pro=[decimal]0
        SubGrowth=[decimal[]]@(-0.02,0.02,0.04,0.05,0.05,0.045,0.04,0.035,0.03)
        ProGrowth=[decimal[]]@(-0.05,0,0.02,0.03,0.03,0.03,0.03,0.025,0.025)
        Margin=[decimal[]]@(0.06,0.04,0.05,0.07,0.09,0.11,0.13,0.14,0.15,0.16)
        DA=[decimal[]]@(0.08,0.075,0.07,0.065,0.06,0.055,0.05,0.045,0.04,0.04)
        Capex=[decimal[]]@(0.032,0.03,0.03,0.03,0.032,0.033,0.035,0.035,0.035,0.035)
        WC=[decimal[]]@(0.006,0.006,0.006,0.006,0.006,0.0055,0.005,0.0045,0.0042,0.004)
        Other=[decimal[]]@(0.005,0.005,0.005,0.005,0.005,0.004,0.003,0.002,0.001,0)
        TerminalGrowth=[decimal]0.025; ReturnOnNewCapital=[decimal]0.11
        ExpectedBefore=[decimal]28.45; ExpectedAfter=[decimal]29.10
    }
)

# ----------------------------- Functions -----------------------------------
function Get-DiscountFactors([decimal]$Rate) {
    [decimal[]]$Factors = @()
    [decimal]$Factor = 1
    for ($i = 1; $i -le 10; $i++) {
        $Factor /= (1 + $Rate)
        $Factors += $Factor
    }
    return $Factors
}

function Recompute-Outcome {
    param([pscustomobject]$Outcome, [decimal]$DebtShare)

    [decimal[]]$DiscountFactors = Get-DiscountFactors $DiscountRate
    [decimal]$FY27SubRevenue = $FY26Subscription * (1 + $Outcome.FY27Sub)
    [decimal]$FY27ProRevenue = $FY26Professional * (1 + $Outcome.FY27Pro)
    [decimal]$SubRevenue = ($Q4Subscription * 37 / 92) + ($FY27SubRevenue * 328 / 365)
    [decimal]$ProRevenue = ($Q4Professional * 37 / 92) + ($FY27ProRevenue * 328 / 365)
    [decimal]$Debt = $OpeningDebt
    [decimal]$Nol = 0
    [decimal]$PvExplicit = 0
    $Rows = @()

    for ($Period = 1; $Period -le 10; $Period++) {
        [int]$Index = $Period - 1
        if ($Period -gt 1) {
            $SubRevenue *= (1 + $Outcome.SubGrowth[$Index - 1])
            $ProRevenue *= (1 + $Outcome.ProGrowth[$Index - 1])
        }
        [decimal]$Revenue = $SubRevenue + $ProRevenue
        [decimal]$OperatingIncome = $Revenue * $Outcome.Margin[$Index]
        [decimal]$InterestExpense = $Debt * $DebtInterestRate
        [decimal]$PretaxIncome = $OperatingIncome - $InterestExpense
        [decimal]$Tax = 0
        if ($PretaxIncome -gt 0) {
            [decimal]$NolUsed = if ($Nol -lt $PretaxIncome) { $Nol } else { $PretaxIncome }
            $Nol -= $NolUsed
            $Tax = ($PretaxIncome - $NolUsed) * $TaxRate
        } else {
            $Nol += -1 * $PretaxIncome
        }
        [decimal]$NetIncome = $PretaxIncome - $Tax
        [decimal]$DA = $Revenue * $Outcome.DA[$Index]
        [decimal]$Capex = $Revenue * $Outcome.Capex[$Index]
        [decimal]$WorkingCapital = $Revenue * $Outcome.WC[$Index]
        [decimal]$OtherReinvestment = $Revenue * $Outcome.Other[$Index]
        [decimal]$NetInvestment = $Capex - $DA + $WorkingCapital + $OtherReinvestment
        [decimal]$NetBorrowing = $DebtShare * $NetInvestment
        [decimal]$OwnerCashFlow = $NetIncome + $DA - $Capex - $WorkingCapital - $OtherReinvestment + $NetBorrowing
        $Debt += $NetBorrowing
        [decimal]$PresentValue = $OwnerCashFlow * $DiscountFactors[$Index]
        $PvExplicit += $PresentValue
        $Rows += [pscustomobject]@{ Period=$Period; Revenue=$Revenue; NetIncome=$NetIncome; NetInvestment=$NetInvestment; OwnerCashFlow=$OwnerCashFlow; Debt=$Debt; PresentValue=$PresentValue }
    }

    $Last = $Rows[-1]
    [decimal]$Period11Revenue = $Last.Revenue * (1 + $Outcome.TerminalGrowth)
    [decimal]$Period11OperatingIncome = $Period11Revenue * $Outcome.Margin[9]
    [decimal]$Period11NOPAT = $Period11OperatingIncome * (1 - $TaxRate)
    [decimal]$Period11PretaxIncome = $Period11OperatingIncome - ($Last.Debt * $DebtInterestRate)
    [decimal]$Period11Tax = if ($Period11PretaxIncome -gt 0) { $Period11PretaxIncome * $TaxRate } else { 0 }
    [decimal]$Period11NetIncome = $Period11PretaxIncome - $Period11Tax
    [decimal]$Period11NetInvestment = ($Outcome.TerminalGrowth / $Outcome.ReturnOnNewCapital) * $Period11NOPAT
    [decimal]$Period11NetBorrowing = $DebtShare * $Period11NetInvestment
    [decimal]$Period11OwnerCashFlow = $Period11NetIncome - $Period11NetInvestment + $Period11NetBorrowing
    [decimal]$TerminalValue = $Period11OwnerCashFlow / ($DiscountRate - $Outcome.TerminalGrowth)
    [decimal]$PvTerminal = $TerminalValue * $DiscountFactors[9]
    [decimal]$EquityValue = $PvExplicit + $PvTerminal + $ExcessAssets
    [decimal]$PerShare = if ($EquityValue -gt 0) { $EquityValue / $Shares } else { 0 }

    return [pscustomobject]@{
        PerShare=$PerShare; PvExplicit=$PvExplicit; PvTerminal=$PvTerminal
        Period11NOPAT=$Period11NOPAT; Period11NetInvestment=$Period11NetInvestment
        Period11OwnerCashFlow=$Period11OwnerCashFlow; TerminalValue=$TerminalValue; Rows=$Rows
    }
}

function F2([decimal]$Value) { $Value.ToString('0.00') }
function F4([decimal]$Value) { $Value.ToString('0.0000') }
function Pct4([decimal]$Value) { ($Value * 100).ToString('0.0000') + '%' }

# ------------------------------ Checks -------------------------------------
[decimal[]]$KnownFactors = Get-DiscountFactors 0.10
[decimal]$KnownPv = 100 * $KnownFactors[1]
if ([decimal]::Round($KnownPv, 6) -ne [decimal]82.644628) { throw 'Known discount-factor check failed' }

# R1 baseline check.
if ([decimal]::Round($ExcessAssets, 1) -ne [decimal]8199.4) { throw 'Excess-assets check failed' }
if ([decimal]::Round($InvestedCapital, 1) -ne [decimal]12420.6) { throw 'Invested-capital check failed' }
if ([decimal]::Round($CorrectDebtShare, 6) -ne [decimal]0.605768) { throw 'Correct debt-share check failed' }

# R2 historical ROIC timing check.
[decimal]$OpeningMinimumCash = $OpeningTtmRevenue * 0.05
[decimal]$OpeningExcessAssets = $OpeningCashAndInvestments - $OpeningMinimumCash
[decimal]$OpeningInvestedCapital = $OpeningDebtForRoic + $OpeningEquityForRoic - $OpeningExcessAssets
[decimal]$AverageInvestedCapital = ($OpeningInvestedCapital + $InvestedCapital) / 2
[decimal]$HistoricalROIC = ($TtmOperatingIncome * (1 - $TaxRate)) / $AverageInvestedCapital
if ([decimal]::Round($HistoricalROIC, 6) -ne [decimal]0.156826) { throw 'R2 ROIC check failed' }

# R3 trailing owner-cash-flow check.
[decimal]$TtmOwnerCashFlow = $TtmNormalizedNetIncome + $TtmDA - $TtmCapex - $TtmWorkingCapitalInvestment - $TtmOtherReinvestment + $TtmNetBorrowing
if ([decimal]::Round($TtmOwnerCashFlow, 2) -ne [decimal](-2525.48)) { throw 'R3 owner-cash-flow check failed' }

[decimal]$ProbabilitySum = 0.01
[decimal]$WeightedBefore = 0
[decimal]$WeightedAfter = 0
[decimal]$WeightedPrinted = 0
$ReviewRows = @()
$ChangeLogIDs = @('O1','O2','O3','O4')

foreach ($Outcome in $Outcomes) {
    if ([string]::IsNullOrWhiteSpace($Outcome.ID) -or [string]::IsNullOrWhiteSpace($Outcome.Name)) { throw 'Missing outcome ID or name' }
    $ProbabilitySum += $Outcome.Probability
    if ($Outcome.Probability -ge 0.10) {
        if ((($Outcome.Probability / 0.05) % 1) -ne 0) { throw "Probability step failure: $($Outcome.ID)" }
    } else {
        if ((($Outcome.Probability / 0.01) % 1) -ne 0) { throw "Probability step failure: $($Outcome.ID)" }
    }
    if ($ChangeLogIDs -notcontains $Outcome.ID) { throw "Changed outcome missing from change log: $($Outcome.ID)" }

    $Before = Recompute-Outcome $Outcome $OldDebtShare
    $After = Recompute-Outcome $Outcome $CorrectDebtShare
    [decimal]$BeforePrinted = [decimal]::Round($Before.PerShare, 2)
    [decimal]$AfterPrinted = [decimal]::Round($After.PerShare, 2)
    if ($BeforePrinted -ne $Outcome.ExpectedBefore) { throw "Before-value mismatch $($Outcome.ID): $BeforePrinted" }
    if ($AfterPrinted -ne $Outcome.ExpectedAfter) { throw "After-value mismatch $($Outcome.ID): $AfterPrinted" }
    $WeightedBefore += $Outcome.Probability * $Before.PerShare
    $WeightedAfter += $Outcome.Probability * $After.PerShare
    $WeightedPrinted += $Outcome.Probability * $AfterPrinted
    $ReviewRows += [pscustomobject]@{ Outcome=$Outcome; Before=$Before; After=$After }
}

[decimal]$ProbabilityDifference = $ProbabilitySum - 1
if ($ProbabilityDifference -lt 0) { $ProbabilityDifference *= -1 }
if ($ProbabilityDifference -gt [decimal]0.000000001) { throw "Probability sum failure: $ProbabilitySum" }
if ([decimal]::Round($WeightedAfter - $WeightedBefore, 2) -ne [decimal]1.44) { throw 'R1 weighted effect failed' }
if ([decimal]::Round($WeightedPrinted, 2) -ne [decimal]52.39) { throw 'Printed-table weighted value failed' }

# Exact final JSON structure and equality to the printed outcome table.
$FinalJson = @'
[
  {"name": "Control Tower", "probability": 0.35, "fair_value": 82.09},
  {"name": "Captive Core", "probability": 0.40, "fair_value": 48.25},
  {"name": "Agent Bypass", "probability": 0.20, "fair_value": 15.96},
  {"name": "Federal Exclusion", "probability": 0.04, "fair_value": 29.10},
  {"name": "Debt Restructuring", "probability": 0.01, "fair_value": 0.00}
]
'@
$ParsedJson = $FinalJson | ConvertFrom-Json
if ($ParsedJson.Count -ne 5) { throw 'JSON outcome count failed' }
$ExpectedNames = @('Control Tower','Captive Core','Agent Bypass','Federal Exclusion','Debt Restructuring')
[decimal[]]$ExpectedProbabilities = @(0.35,0.40,0.20,0.04,0.01)
[decimal[]]$ExpectedValues = @(82.09,48.25,15.96,29.10,0.00)
for ($i = 0; $i -lt $ParsedJson.Count; $i++) {
    $PropertyNames = @($ParsedJson[$i].PSObject.Properties.Name)
    if (($PropertyNames -join ',') -ne 'name,probability,fair_value') { throw "JSON fields failed at index $i" }
    if ($ParsedJson[$i].name -ne $ExpectedNames[$i] -or [decimal]$ParsedJson[$i].probability -ne $ExpectedProbabilities[$i] -or [decimal]$ParsedJson[$i].fair_value -ne $ExpectedValues[$i]) { throw "JSON equality failed at index $i" }
}

Write-Output "KNOWN|PV100Y2at10=$(F4 $KnownPv)"
Write-Output "R1|ExcessAssets=$(F2 $ExcessAssets)|InvestedCapital=$(F2 $InvestedCapital)|OldL=$(Pct4 $OldDebtShare)|CorrectL=$(Pct4 $CorrectDebtShare)"
Write-Output "R2|OpeningInvested=$(F2 $OpeningInvestedCapital)|AverageInvested=$(F2 $AverageInvestedCapital)|ROIC=$(Pct4 $HistoricalROIC)"
Write-Output "R3|NormalizedNI=$(F2 $TtmNormalizedNetIncome)|OwnerCashFlow=$(F2 $TtmOwnerCashFlow)"
foreach ($Row in $ReviewRows) {
    $O = $Row.Outcome
    $A = $Row.After
    Write-Output "VALUE|$($O.ID)|Before=$(F2 $Row.Before.PerShare)|After=$(F2 $A.PerShare)|Printed=$(F2 ([decimal]::Round($A.PerShare,2)))|PVExplicit=$(F2 $A.PvExplicit)|PVTerminal=$(F2 $A.PvTerminal)|P11NOPAT=$(F2 $A.Period11NOPAT)|P11Investment=$(F2 $A.Period11NetInvestment)|P11OCF=$(F2 $A.Period11OwnerCashFlow)|TV=$(F2 $A.TerminalValue)"
}
Write-Output "FINAL|Probability=$(F2 $ProbabilitySum)|WeightedBefore=$(F2 $WeightedBefore)|WeightedAfter=$(F2 $WeightedAfter)|Effect=$(F2 ($WeightedAfter-$WeightedBefore))|WeightedPrinted=$(F2 $WeightedPrinted)|JSON=PASS"
