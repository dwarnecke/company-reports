Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ADSK review-stage independent recomputation of all outcomes changed by Refute.
# Monetary values are USD millions except per-share values. The model-stage file
# supplies only the original driver arrays and constants, not the corrected results.
$null = . "$PSScriptRoot\03-model-dcf.ps1"

[decimal]$Known = [decimal]7 / [decimal]4
if ($Known -ne [decimal]1.75) { throw 'Decimal arithmetic self-test failed.' }

# R1 inputs, re-derived from Q2 FY2027 Form 10-Q.
[decimal]$JanuaryLiquid = 2249 + 348 + 376
[decimal]$JulyLiquid = 4098 + 57 + 202
[decimal]$H1InterestIncome = 52
[decimal]$OperatingCash = 1500
[decimal]$ObservedCashYield = ($H1InterestIncome * 2) / (($JanuaryLiquid + $JulyLiquid) / 2)
[decimal]$OperatingCashInterest = $OperatingCash * $ObservedCashYield

# R2 inputs, re-derived from the FY2024-FY2026 statements and disclosed restructuring.
$HistoryInputs = @(
    [pscustomobject]@{Year='FY2024'; Revenue=[decimal]5497; PriorRevenue=[decimal]5005; OpIncome=[decimal]1128; Restructuring=[decimal]0; Tax=[decimal]230; Pretax=[decimal]1136; Capex=[decimal]31; DA=[decimal]139; WC=[decimal]451; Intangibles=[decimal]30},
    [pscustomobject]@{Year='FY2025'; Revenue=[decimal]6131; PriorRevenue=[decimal]5497; OpIncome=[decimal]1354; Restructuring=[decimal]15; Tax=[decimal]272; Pretax=[decimal]1384; Capex=[decimal]40; DA=[decimal]180; WC=[decimal]458; Intangibles=[decimal]62},
    [pscustomobject]@{Year='FY2026'; Revenue=[decimal]7206; PriorRevenue=[decimal]6131; OpIncome=[decimal]1578; Restructuring=[decimal]215; Tax=[decimal]479; Pretax=[decimal]1603; Capex=[decimal]43; DA=[decimal]195; WC=[decimal]501; Intangibles=[decimal]33}
)
$History = foreach ($H in $HistoryInputs) {
    [decimal]$EffectiveTax = $H.Tax / $H.Pretax
    [decimal]$Nopat = ($H.OpIncome + $H.Restructuring) * (1 - $EffectiveTax)
    [decimal]$NetInvestment = $H.Capex - $H.DA + $H.WC + $H.Intangibles
    [decimal]$Growth = $H.Revenue / $H.PriorRevenue - 1
    [decimal]$ReinvestmentRate = $NetInvestment / $Nopat
    [pscustomobject]@{Year=$H.Year; Nopat=$Nopat; NetInvestment=$NetInvestment; Growth=$Growth; ReinvestmentRate=$ReinvestmentRate; Ronic=$Growth/$ReinvestmentRate}
}
[decimal]$TerminalRonicReference = $History[1].Ronic

function Get-ReviewOutcome {
    param(
        [Parameter(Mandatory=$true)][hashtable]$Outcome,
        [switch]$IncludeCashInterest,
        [switch]$CorrectTerminalRonic
    )

    [decimal]$Debt = $OpeningDebt
    [decimal]$Nwc = $OpeningNwc
    [decimal]$LongOps = $OpeningLongOperatingAssets
    [decimal]$Core = 0
    [decimal]$Platform = 0
    [decimal]$Operations = 0
    [decimal]$Df = 1
    [decimal]$PvExplicit = 0
    $Rows = @()

    [decimal]$TargetOtherRatio = $Outcome.Other[9]
    if ($CorrectTerminalRonic -and $Outcome.G -gt 0) {
        [decimal]$RequiredNetInvestmentRatio = ($Outcome.OpMargin[9] * (1 - $Outcome.Tax[9]) * $Outcome.G) / $TerminalRonicReference
        $TargetOtherRatio = $RequiredNetInvestmentRatio - $Outcome.Capex[9] + $Outcome.DA[9] - $Outcome.WC[9]
    }

    for ($i=0; $i -lt 10; $i++) {
        if ($i -eq 0) {
            $Core=$Outcome.P1Core; $Platform=$Outcome.P1Platform; $Operations=$Outcome.P1Operations
        } else {
            $Core *= (1 + $Outcome.CoreGrowth[$i])
            $Platform *= (1 + $Outcome.PlatformGrowth[$i])
            $Operations *= (1 + $Outcome.OperationsGrowth[$i])
        }
        [decimal]$Revenue = $Core + $Platform + $Operations
        [decimal]$OtherRatio = $Outcome.Other[$i]
        if ($CorrectTerminalRonic -and $Outcome.G -gt 0 -and $i -ge 5) {
            [decimal]$Fade = [decimal]($i - 4) / [decimal]5
            $OtherRatio = $Outcome.Other[4] + ($TargetOtherRatio - $Outcome.Other[4]) * $Fade
        }

        [decimal]$Ebit = $Revenue * $Outcome.OpMargin[$i]
        [decimal]$CashInterest = if ($IncludeCashInterest) { $OperatingCashInterest } else { 0 }
        [decimal]$DebtInterest = $Debt * $InterestRates[$i]
        [decimal]$Pretax = $Ebit + $CashInterest - $DebtInterest
        [decimal]$Tax = if ($Pretax -gt 0) { $Pretax * $Outcome.Tax[$i] } else { 0 }
        [decimal]$NetIncome = $Pretax - $Tax
        [decimal]$DA = $Revenue * $Outcome.DA[$i]
        [decimal]$Capex = $Revenue * $Outcome.Capex[$i]
        [decimal]$WC = $Revenue * $Outcome.WC[$i]
        [decimal]$Other = $Revenue * $OtherRatio
        [decimal]$NetInvestment = $Capex - $DA + $WC + $Other
        [decimal]$NetBorrowing = $L * $NetInvestment
        [decimal]$OwnerCash = $NetIncome + $DA - $Capex - $WC - $Other + $NetBorrowing

        $Df *= (1 + $R)
        [decimal]$PvOwnerCash = $OwnerCash / $Df
        $PvExplicit += $PvOwnerCash
        $Nwc += $WC
        $LongOps += $Capex - $DA + $Other
        $Debt += $NetBorrowing

        $Rows += [pscustomobject]@{
            Period=$i+1; EndDate=$ValuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            Revenue=$Revenue; Ebit=$Ebit; CashInterest=$CashInterest; DebtInterest=$DebtInterest
            NetIncome=$NetIncome; DA=$DA; Capex=$Capex; WC=$WC; Other=$Other
            OtherRatio=$OtherRatio; NetBorrowing=$NetBorrowing; OwnerCash=$OwnerCash
            Debt=$Debt; InvestedCapital=$Nwc+$LongOps; DiscountFactor=$Df; PvOwnerCash=$PvOwnerCash
        }
    }

    $Last = $Rows[-1]
    [decimal]$TerminalRevenue = $Last.Revenue * (1 + $Outcome.G)
    [decimal]$TerminalEbit = $TerminalRevenue * $Outcome.OpMargin[9]
    [decimal]$TerminalCashInterest = if ($IncludeCashInterest) { $OperatingCashInterest } else { 0 }
    [decimal]$TerminalPretax = $TerminalEbit + $TerminalCashInterest - ($Last.Debt * $InterestRates[9])
    [decimal]$TerminalTax = if ($TerminalPretax -gt 0) { $TerminalPretax * $Outcome.Tax[9] } else { 0 }
    [decimal]$TerminalNetIncome = $TerminalPretax - $TerminalTax
    [decimal]$TerminalDA = $TerminalRevenue * $Outcome.DA[9]
    [decimal]$TerminalCapex = $TerminalRevenue * $Outcome.Capex[9]
    [decimal]$TerminalWC = $TerminalRevenue * $Outcome.WC[9]
    [decimal]$TerminalOther = $TerminalRevenue * $Last.OtherRatio
    [decimal]$TerminalNetInvestment = $TerminalCapex - $TerminalDA + $TerminalWC + $TerminalOther
    [decimal]$TerminalNetBorrowing = $L * $TerminalNetInvestment
    [decimal]$TerminalOwnerCash = $TerminalNetIncome + $TerminalDA - $TerminalCapex - $TerminalWC - $TerminalOther + $TerminalNetBorrowing
    [decimal]$TerminalValue = $TerminalOwnerCash / ($R - $Outcome.G)
    [decimal]$PvTerminal = $TerminalValue / $Df
    [decimal]$EquityValue = $PvExplicit + $PvTerminal + $ExcessAssets
    [decimal]$PerShare = $EquityValue / $Shares
    [decimal]$TerminalNopat = $TerminalEbit * (1 - $Outcome.Tax[9])
    [decimal]$TerminalReinvestmentRate = $TerminalNetInvestment / $TerminalNopat
    [decimal]$TerminalRonic = if ($TerminalReinvestmentRate -ne 0) { $Outcome.G / $TerminalReinvestmentRate } else { 0 }

    [pscustomobject]@{
        Id=$Outcome.Id; Name=$Outcome.Name; Probability=$Outcome.Probability; Rows=$Rows
        PvExplicit=$PvExplicit; PvTerminal=$PvTerminal; EquityValue=$EquityValue; PerShare=$PerShare
        Terminal=[pscustomobject]@{
            Revenue=$TerminalRevenue; NetIncome=$TerminalNetIncome; DA=$TerminalDA; Capex=$TerminalCapex
            WC=$TerminalWC; Other=$TerminalOther; NetInvestment=$TerminalNetInvestment
            NetBorrowing=$TerminalNetBorrowing; OwnerCash=$TerminalOwnerCash; Value=$TerminalValue
            ReinvestmentRate=$TerminalReinvestmentRate; Ronic=$TerminalRonic
        }
    }
}

$Review = @()
foreach ($O in $Outcomes) {
    $Original = Get-ReviewOutcome -Outcome $O
    $R1 = Get-ReviewOutcome -Outcome $O -IncludeCashInterest
    $Corrected = Get-ReviewOutcome -Outcome $O -IncludeCashInterest -CorrectTerminalRonic
    $Review += [pscustomobject]@{
        Id=$O.Id; Name=$O.Name; Probability=$O.Probability; Original=$Original; R1=$R1; Corrected=$Corrected
        R1Effect=$R1.PerShare-$Original.PerShare; R2Effect=$Corrected.PerShare-$R1.PerShare
    }
}

[decimal]$O5Probability = [decimal]0.01
[decimal]$O5Value = 0
[decimal]$ProbabilitySum = $O5Probability
[decimal]$WeightedExact = 0
foreach ($X in $Review) { $ProbabilitySum += $X.Probability; $WeightedExact += $X.Probability*$X.Corrected.PerShare }
$WeightedExact += $O5Probability*$O5Value

function Round-Cents([decimal]$Value) { return [math]::Round($Value,2,[MidpointRounding]::AwayFromZero) }
$FinalRows = @(
    [pscustomobject]@{Id='O1'; Name='Platform takeoff'; Probability=[decimal]0.30; FairValue=Round-Cents (($Review|Where-Object Id -eq 'O1').Corrected.PerShare)},
    [pscustomobject]@{Id='O2'; Name='Operations breakout'; Probability=[decimal]0.17; FairValue=Round-Cents (($Review|Where-Object Id -eq 'O2').Corrected.PerShare)},
    [pscustomobject]@{Id='O3'; Name='Core compounding'; Probability=[decimal]0.41; FairValue=Round-Cents (($Review|Where-Object Id -eq 'O3').Corrected.PerShare)},
    [pscustomobject]@{Id='O4'; Name='Open-stack erosion'; Probability=[decimal]0.11; FairValue=Round-Cents (($Review|Where-Object Id -eq 'O4').Corrected.PerShare)},
    [pscustomobject]@{Id='O5'; Name='Funding break'; Probability=$O5Probability; FairValue=$O5Value}
)
[decimal]$WeightedFromFinalTable = 0
foreach ($F in $FinalRows) { $WeightedFromFinalTable += $F.Probability*$F.FairValue }
[decimal]$ReportedWeightedBefore = 188.54
[decimal]$ReportedWeightedAfter = Round-Cents $WeightedFromFinalTable
[decimal]$ReviewWeightedEffect = $ReportedWeightedAfter - $ReportedWeightedBefore

if ([math]::Abs([double]($ProbabilitySum-1)) -gt 1e-9) { throw "Probability sum failed: $ProbabilitySum" }
if (($FinalRows.Id | Select-Object -Unique).Count -ne 5) { throw 'Outcome IDs are not unique.' }
foreach ($F in $FinalRows) {
    if ([string]::IsNullOrWhiteSpace($F.Id) -or [string]::IsNullOrWhiteSpace($F.Name)) { throw 'Missing outcome ID or name.' }
}

$JsonText = @'
[
  {"name": "Platform takeoff", "probability": 0.30, "fair_value": 241.07},
  {"name": "Operations breakout", "probability": 0.17, "fair_value": 212.01},
  {"name": "Core compounding", "probability": 0.41, "fair_value": 180.82},
  {"name": "Open-stack erosion", "probability": 0.11, "fair_value": 54.86},
  {"name": "Funding break", "probability": 0.01, "fair_value": 0.00}
]
'@
$JsonParsed = $JsonText | ConvertFrom-Json
if ($JsonParsed.Count -ne 5) { throw 'JSON outcome count failed.' }
for ($i=0; $i -lt 5; $i++) {
    $Names = @($JsonParsed[$i].PSObject.Properties.Name)
    if ($Names.Count -ne 3 -or $Names[0] -ne 'name' -or $Names[1] -ne 'probability' -or $Names[2] -ne 'fair_value') { throw "JSON schema failed at row $i" }
    if ($JsonParsed[$i].name -ne $FinalRows[$i].Name -or [decimal]$JsonParsed[$i].probability -ne $FinalRows[$i].Probability -or [decimal]$JsonParsed[$i].fair_value -ne $FinalRows[$i].FairValue) { throw "JSON/table mismatch at row $i" }
}

'SELF TEST AND CORRECTION INPUTS'
"7 / 4 = $Known"
"Jan_liquid=$JanuaryLiquid; Jul_liquid=$JulyLiquid; H1_interest=$H1InterestIncome; observed_yield=$($ObservedCashYield.ToString('0.000000000')); operating_cash_interest=$($OperatingCashInterest.ToString('0.000000'))"
$History | Format-Table Year,Nopat,NetInvestment,Growth,ReinvestmentRate,Ronic -AutoSize
"terminal_ronic_reference=$($TerminalRonicReference.ToString('0.000000000'))"
'RECOMPUTED VALUES AND APPLIED EFFECTS'
foreach ($X in $Review) {
    "$($X.Id)|original=$($X.Original.PerShare.ToString('0.000000'))|after_R1=$($X.R1.PerShare.ToString('0.000000'))|corrected=$($X.Corrected.PerShare.ToString('0.000000'))|R1_effect=$($X.R1Effect.ToString('0.000000'))|R2_effect=$($X.R2Effect.ToString('0.000000'))|explicit_pv=$($X.Corrected.PvExplicit.ToString('0.000'))|terminal_pv=$($X.Corrected.PvTerminal.ToString('0.000'))|terminal_ronic=$($X.Corrected.Terminal.Ronic.ToString('0.000000'))"
}
'CORRECTED SCHEDULES'
foreach ($X in $Review) {
    "[$($X.Id) $($X.Name)]"
    $X.Corrected.Rows | Format-Table Period,EndDate,Revenue,NetIncome,DA,Capex,WC,Other,NetBorrowing,OwnerCash,Debt,PvOwnerCash -AutoSize | Out-String -Width 260
    $X.Corrected.Terminal | Format-List | Out-String -Width 260
}
'FINAL TABLE AND WEIGHT CHECKS'
$FinalRows | Format-Table -AutoSize
"probability_sum=$($ProbabilitySum.ToString('0.000000000'))"
"weighted_exact_drivers=$($WeightedExact.ToString('0.000000000')); rounded=$((Round-Cents $WeightedExact).ToString('0.00'))"
"weighted_from_cent_table=$($WeightedFromFinalTable.ToString('0.000000000')); rounded=$((Round-Cents $WeightedFromFinalTable).ToString('0.00'))"
"V1_weighted_before=$($ReportedWeightedBefore.ToString('0.00')); after=$($ReportedWeightedAfter.ToString('0.00')); effect=$($ReviewWeightedEffect.ToString('+0.00;-0.00;0.00'))"
'JSON CHECK'
"json_parse=PASS; count=$($JsonParsed.Count); schema=PASS; table_match=PASS"
$JsonText
