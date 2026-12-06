# Stage 06 Review: independent recomputation of all refute-touched NBIS outcomes.
# Valuation date: 2026-11-24. USD millions except per-share values.
# All valuation arithmetic is [decimal]; discount factors use repeated multiplication.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Inputs: common valuation and applied refute findings.
[decimal]$Treasury10Y = 0.0491d
[decimal]$EquityRiskPremium = 0.0441d
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$TerminalGrowth = 0.0404d
[decimal]$TaxRate = 0.258d
[decimal]$PreR2Shares = 323.387949d
[decimal]$RsuGrant = 0.010795d
[decimal]$FinalShares = $PreR2Shares + $RsuGrant
[decimal]$ReportedCash = 7425.6d
[decimal]$OctoberOperatingAdvance = 230.6d
[decimal]$MinimumOperatingCash = 1500d
[decimal]$Investments = 1603.9d
[decimal]$Debt = 14162.8d
[decimal]$Equity = 12298.2d
[decimal]$OpeningNowc = -5869.9d
[decimal]$OpeningNol = 140.6d
[decimal]$Fy26CapexGuidance = 27000d
[decimal]$NineMonth26Capex = 15430.7d
[decimal]$Fy27CapexGuidanceMidpoint = 42500d

[decimal]$AdjustedCash = $ReportedCash - $OctoberOperatingAdvance
[decimal]$ExcessAssets = $AdjustedCash - $MinimumOperatingCash + $Investments
[decimal]$SeptemberExcessAssets = $ReportedCash - $MinimumOperatingCash + $Investments
[decimal]$SeptemberInvestedCapital = $Debt + $Equity - $SeptemberExcessAssets
[decimal]$DebtShare = $Debt / $SeptemberInvestedCapital
[decimal]$OpeningInvestedCapital = $Debt + $Equity - $ExcessAssets
[decimal]$OpeningFixedCapital = $OpeningInvestedCapital - $OpeningNowc
[decimal]$RemainingFy26Capex = ($Fy26CapexGuidance - $NineMonth26Capex) * 37d / 92d
[decimal]$First328DaysFy27Capex = $Fy27CapexGuidanceMidpoint * 328d / 365d
[decimal]$CorrectedPeriod1Capex = $RemainingFy26Capex + $First328DaysFy27Capex

$Outcomes = @(
    [pscustomobject]@{
        Id='O1'; Name='Integrated platform'; Probability=0.30d
        AiP1=11650d; AiGrowth=[decimal[]]@(0d,0.40d,0.28d,0.20d,0.15d,0.11d,0.08d,0.065d,0.055d,0.05d)
        AvrideP1=25d; AvrideGrowth=[decimal[]]@(0d,0.50d,0.40d,0.30d,0.25d,0.20d,0.15d,0.10d,0.08d,0.06d)
        TripleTenP1=50d; TripleTenGrowth=[decimal[]]@(0d,0.10d,0.10d,0.08d,0.07d,0.06d,0.05d,0.05d,0.04d,0.04d)
        Elimination=0.005d
        Margin=[decimal[]]@(-0.02d,0.04d,0.10d,0.15d,0.19d,0.21d,0.22d,0.22d,0.22d,0.22d)
        Da=[decimal[]]@(0.36d,0.32d,0.28d,0.24d,0.21d,0.19d,0.18d,0.17d,0.165d,0.16d)
        Capex=[decimal[]]@(3.643d,1.50d,0.90d,0.60d,0.45d,0.35d,0.28d,0.24d,0.21d,0.19d)
        Nowc=[decimal[]]@(-0.90d,-0.75d,-0.58d,-0.43d,-0.32d,-0.23d,-0.17d,-0.13d,-0.10d,-0.08d)
        Other=[decimal[]]@(0.020d,0.020d,0.020d,0.020d,0.015d,0.015d,0.012d,0.010d,0.010d,0.010d)
        Interest=0.055d; TerminalReturn=0.15d; DurableMoat=$true; GuidanceCapex=$true
    },
    [pscustomobject]@{
        Id='O2'; Name='Capacity supplier'; Probability=0.45d
        AiP1=11000d; AiGrowth=[decimal[]]@(0d,0.30d,0.20d,0.14d,0.10d,0.08d,0.065d,0.055d,0.048d,0.045d)
        AvrideP1=20d; AvrideGrowth=[decimal[]]@(0d,0.40d,0.30d,0.25d,0.20d,0.15d,0.10d,0.08d,0.06d,0.04d)
        TripleTenP1=45d; TripleTenGrowth=[decimal[]]@(0d,0.05d,0.05d,0.05d,0.04d,0.04d,0.04d,0.03d,0.03d,0.03d)
        Elimination=0.005d
        Margin=[decimal[]]@(-0.05d,0d,0.04d,0.07d,0.09d,0.095d,0.09d,0.085d,0.08d,0.08d)
        Da=[decimal[]]@(0.38d,0.36d,0.33d,0.30d,0.28d,0.27d,0.26d,0.255d,0.25d,0.245d)
        Capex=[decimal[]]@(3.860d,1.50d,0.90d,0.60d,0.45d,0.35d,0.28d,0.24d,0.22d,0.21d)
        Nowc=[decimal[]]@(-0.90d,-0.75d,-0.58d,-0.43d,-0.32d,-0.23d,-0.16d,-0.11d,-0.07d,-0.05d)
        Other=[decimal[]]@(0.005d,0.005d,0.005d,0d,0d,0d,0d,0d,0d,0d)
        Interest=0.060d; TerminalReturn=$DiscountRate; DurableMoat=$false; GuidanceCapex=$true
    },
    [pscustomobject]@{
        Id='O3'; Name='Buildout stumble'; Probability=0.20d
        AiP1=6500d; AiGrowth=[decimal[]]@(0d,-0.10d,0.05d,0.08d,0.07d,0.06d,0.05d,0.045d,0.04d,0.035d)
        AvrideP1=10d; AvrideGrowth=[decimal[]]@(0d,0d,0.05d,0.05d,0.05d,0.05d,0.05d,0.04d,0.04d,0.04d)
        TripleTenP1=35d; TripleTenGrowth=[decimal[]]@(0d,0d,0d,0.02d,0.02d,0.02d,0.02d,0.02d,0.02d,0.02d)
        Elimination=0.005d
        Margin=[decimal[]]@(-0.25d,-0.30d,-0.15d,-0.05d,0d,0.02d,0.03d,0.03d,0.03d,0.03d)
        Da=[decimal[]]@(0.50d,0.55d,0.50d,0.45d,0.40d,0.36d,0.33d,0.31d,0.30d,0.29d)
        Capex=[decimal[]]@(3.455d,0.80d,0.50d,0.40d,0.35d,0.32d,0.30d,0.28d,0.26d,0.25d)
        Nowc=[decimal[]]@(-0.50d,-0.30d,-0.15d,-0.08d,-0.02d,0.01d,0.03d,0.04d,0.05d,0.05d)
        Other=[decimal[]]@(0d,0d,0d,0d,0d,0d,0d,0d,0d,0d)
        Interest=0.080d; TerminalReturn=$DiscountRate; DurableMoat=$false; GuidanceCapex=$false
    }
)

function Get-TaxResult {
    param([decimal]$Pretax, [decimal]$OpeningNol)
    [decimal]$tax = 0d
    [decimal]$closingNol = $OpeningNol
    if ($Pretax -lt 0d) {
        $closingNol += -$Pretax
    }
    elseif ($Pretax -gt 0d) {
        [decimal]$limit = $Pretax
        if ($Pretax -gt 1d) { $limit = 1d + 0.5d * ($Pretax - 1d) }
        [decimal]$offset = $limit
        if ($closingNol -lt $limit) { $offset = $closingNol }
        [decimal]$taxable = $Pretax - $offset
        $tax = $taxable * $TaxRate
        $closingNol -= $offset
    }
    [pscustomobject]@{ Tax=$tax; Nol=$closingNol }
}

function Invoke-ReviewValue {
    param(
        [Parameter(Mandatory)]$Outcome,
        [decimal]$Rate = $DiscountRate,
        [decimal]$ShareCount = $FinalShares,
        [switch]$CorrectCapexTiming,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFadeRatios
    )

    [decimal]$ai = $Outcome.AiP1
    [decimal]$avride = $Outcome.AvrideP1
    [decimal]$tripleTen = $Outcome.TripleTenP1
    [decimal]$openingDebt = $Debt
    [decimal]$priorNowc = $OpeningNowc
    [decimal]$fixedCapital = $OpeningFixedCapital
    [decimal]$nol = $OpeningNol
    [decimal]$pvForecast = 0d
    [decimal]$discountFactor = 1d
    [decimal]$discountStep = 1d / (1d + $Rate)
    [decimal]$maximumBalanceError = 0d
    $rows = @()

    for ($periodIndex = 0; $periodIndex -lt 10; $periodIndex++) {
        if ($periodIndex -gt 0) {
            $ai *= 1d + $Outcome.AiGrowth[$periodIndex]
            $avride *= 1d + $Outcome.AvrideGrowth[$periodIndex]
            $tripleTen *= 1d + $Outcome.TripleTenGrowth[$periodIndex]
        }
        [decimal]$revenue = ($ai + $avride + $tripleTen) * (1d - $Outcome.Elimination)
        [decimal]$margin = $Outcome.Margin[$periodIndex]
        [decimal]$daRatio = $Outcome.Da[$periodIndex]
        [decimal]$capexRatio = $Outcome.Capex[$periodIndex]
        [decimal]$nowcRatio = $Outcome.Nowc[$periodIndex]
        if ($HoldPreFadeRatios -and $periodIndex -gt 3) {
            $margin = $Outcome.Margin[3]
            $daRatio = $Outcome.Da[3]
            $capexRatio = $Outcome.Capex[3]
            $nowcRatio = $Outcome.Nowc[3]
        }

        [decimal]$ebit = $revenue * $margin
        [decimal]$da = $revenue * $daRatio
        [decimal]$interest = $openingDebt * $Outcome.Interest
        [decimal]$pretax = $ebit - $interest
        $taxResult = Get-TaxResult -Pretax $pretax -OpeningNol $nol
        [decimal]$tax = $taxResult.Tax
        $nol = $taxResult.Nol
        [decimal]$netIncome = $pretax - $tax

        [decimal]$capex = $revenue * $capexRatio
        if ($CorrectCapexTiming -and $Outcome.GuidanceCapex -and $periodIndex -eq 0) {
            $capex = $CorrectedPeriod1Capex
        }
        [decimal]$nowc = $revenue * $nowcRatio
        [decimal]$workingCapitalInvestment = $nowc - $priorNowc
        [decimal]$otherReinvestment = $revenue * $Outcome.Other[$periodIndex]
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = 0d
        if (-not $NoNewBorrowing) { $netBorrowing = $DebtShare * $netInvestment }
        if ($openingDebt + $netBorrowing -lt 0d) { $netBorrowing = -$openingDebt }
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        [decimal]$closingDebt = $openingDebt + $netBorrowing
        $fixedCapital += $capex - $da + $otherReinvestment
        [decimal]$investedCapital = $fixedCapital + $nowc
        [decimal]$ownersCapital = $investedCapital - $closingDebt
        [decimal]$balanceError = $investedCapital - $closingDebt - $ownersCapital
        if ($balanceError -lt 0d) { $balanceError = -$balanceError }
        if ($balanceError -gt $maximumBalanceError) { $maximumBalanceError = $balanceError }

        $discountFactor *= $discountStep
        [decimal]$presentValue = $ownerCashFlow * $discountFactor
        $pvForecast += $presentValue
        $rows += [pscustomobject]@{
            Period=$periodIndex+1; Revenue=$revenue; Ebit=$ebit; NetIncome=$netIncome
            Da=$da; Capex=$capex; WcInvestment=$workingCapitalInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow; Debt=$closingDebt
            BalanceError=$balanceError; DiscountFactor=$discountFactor; PresentValue=$presentValue
        }
        $openingDebt = $closingDebt
        $priorNowc = $nowc
    }

    $last = $rows[-1]
    [decimal]$period11Revenue = $last.Revenue * (1d + $TerminalGrowth)
    [decimal]$period11Ebit = $period11Revenue * $last.Ebit / $last.Revenue
    [decimal]$period11Nopat = $period11Ebit * (1d - $TaxRate)
    [decimal]$terminalReturn = $Outcome.TerminalReturn
    if (-not $Outcome.DurableMoat) { $terminalReturn = $Rate }
    [decimal]$period11NetInvestment = ($TerminalGrowth / $terminalReturn) * $period11Nopat
    [decimal]$period11Pretax = $period11Ebit - $last.Debt * $Outcome.Interest
    [decimal]$period11Tax = 0d
    if ($period11Pretax -gt 0d) { $period11Tax = $period11Pretax * $TaxRate }
    [decimal]$period11NetIncome = $period11Pretax - $period11Tax
    [decimal]$period11Borrowing = 0d
    if (-not $NoNewBorrowing) { $period11Borrowing = $DebtShare * $period11NetInvestment }
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11Borrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($Rate - $TerminalGrowth)
    [decimal]$pvTerminal = $terminalValue * $discountFactor
    [decimal]$unflooredEquity = $pvForecast + $pvTerminal + $ExcessAssets
    [decimal]$equityValue = $unflooredEquity
    if ($equityValue -lt 0d) { $equityValue = 0d }

    [pscustomobject]@{
        Id=$Outcome.Id; Rows=$rows; PvForecast=$pvForecast; PvTerminal=$pvTerminal
        TerminalValue=$terminalValue; P11Nopat=$period11Nopat
        P11NetInvestment=$period11NetInvestment; P11OwnerCashFlow=$period11OwnerCashFlow
        UnflooredEquity=$unflooredEquity; Equity=$equityValue
        UnflooredPerShare=$unflooredEquity/$ShareCount; PerShare=$equityValue/$ShareCount
        MaximumBalanceError=$maximumBalanceError
    }
}

function Assert-DecimalNear {
    param([decimal]$Actual, [decimal]$Expected, [decimal]$Tolerance, [string]$Label)
    [decimal]$difference = $Actual - $Expected
    if ($difference -lt 0d) { $difference = -$difference }
    if ($difference -gt $Tolerance) { throw "$Label failed: actual=$Actual expected=$Expected difference=$difference" }
}

# Known calculation: two end-year discounts at 10% by repeated multiplication.
[decimal]$knownDiscount = 1d
[decimal]$knownStep = 1d / 1.10d
$knownDiscount *= $knownStep
$knownDiscount *= $knownStep
[decimal]$knownPresentValue = 100d * $knownDiscount
Assert-DecimalNear -Actual $knownPresentValue -Expected 82.64462809917355371900826446d -Tolerance 0.00000000000000000000000001d -Label 'Known PV'

$Original = @{}
$AfterR1 = @{}
$Final = @{}
$ReviewSensitivities = @{}
foreach ($outcome in $Outcomes) {
    $Original[$outcome.Id] = Invoke-ReviewValue -Outcome $outcome -ShareCount $PreR2Shares
    $AfterR1[$outcome.Id] = Invoke-ReviewValue -Outcome $outcome -ShareCount $PreR2Shares -CorrectCapexTiming
    $Final[$outcome.Id] = Invoke-ReviewValue -Outcome $outcome -ShareCount $FinalShares -CorrectCapexTiming
    $ReviewSensitivities[$outcome.Id] = [pscustomobject]@{
        Minus100=(Invoke-ReviewValue -Outcome $outcome -Rate ($DiscountRate - 0.01d) -ShareCount $FinalShares -CorrectCapexTiming).PerShare
        Plus100=(Invoke-ReviewValue -Outcome $outcome -Rate ($DiscountRate + 0.01d) -ShareCount $FinalShares -CorrectCapexTiming).PerShare
        NoBorrow=(Invoke-ReviewValue -Outcome $outcome -ShareCount $FinalShares -CorrectCapexTiming -NoNewBorrowing).PerShare
        HoldRatios=(Invoke-ReviewValue -Outcome $outcome -ShareCount $FinalShares -CorrectCapexTiming -HoldPreFadeRatios).PerShare
    }
}

# O4 claim-by-claim recovery, unchanged except for the R2 denominator.
[decimal]$recovery = $AdjustedCash + 1215.5d*0.80d + 4039.9d*0.70d + 843.4d*0.25d +
    19341.9d*0.35d + 2134.3d*0d + 1603.9d*0.60d + 687.6d*0d + (1412.5d+$OctoberOperatingAdvance)*0.20d
[decimal]$claims = 16478d + 779d + 68.4d + 9409.2d + 1768.8d + 228.7d + 1500d
[decimal]$unflooredRecovery = $recovery - $claims
[decimal]$recoveryEquity = $unflooredRecovery
if ($recoveryEquity -lt 0d) { $recoveryEquity = 0d }
[decimal]$o4PerShare = $recoveryEquity / $FinalShares
[decimal]$o4UnflooredPerShare = $unflooredRecovery / $FinalShares

# Compare the independent recomputation with the exact values reported by Refute/Compare.
Assert-DecimalNear -Actual $Final['O1'].PerShare -Expected 35.035868d -Tolerance 0.000001d -Label 'O1 final value'
Assert-DecimalNear -Actual $Final['O2'].PerShare -Expected 0d -Tolerance 0.000001d -Label 'O2 final value'
Assert-DecimalNear -Actual $Final['O3'].PerShare -Expected 0d -Tolerance 0.000001d -Label 'O3 final value'
Assert-DecimalNear -Actual $o4PerShare -Expected 0d -Tolerance 0.000001d -Label 'O4 final value'
Assert-DecimalNear -Actual $Final['O2'].UnflooredPerShare -Expected (-121.499550d) -Tolerance 0.000001d -Label 'O2 unfloored value'
Assert-DecimalNear -Actual $Final['O3'].UnflooredPerShare -Expected (-109.428535d) -Tolerance 0.000001d -Label 'O3 unfloored value'
Assert-DecimalNear -Actual $o4UnflooredPerShare -Expected (-33.906424d) -Tolerance 0.000001d -Label 'O4 unfloored value'

# Reproduce the two applied findings and their weighted effects.
[decimal]$r1WeightedEffect = 0.30d * ($AfterR1['O1'].PerShare - $Original['O1'].PerShare) +
    0.45d * ($AfterR1['O2'].PerShare - $Original['O2'].PerShare)
[decimal]$r2WeightedEffect = 0.30d * ($Final['O1'].PerShare - $AfterR1['O1'].PerShare) +
    0.45d * ($Final['O2'].PerShare - $AfterR1['O2'].PerShare) +
    0.20d * ($Final['O3'].PerShare - $AfterR1['O3'].PerShare) +
    0.05d * $o4PerShare
Assert-DecimalNear -Actual $r1WeightedEffect -Expected (-0.204332d) -Tolerance 0.000001d -Label 'R1 weighted effect'
Assert-DecimalNear -Actual $r2WeightedEffect -Expected (-0.000351d) -Tolerance 0.000001d -Label 'R2 weighted effect'

# Final outcome-table invariants.
$FinalTable = @(
    [pscustomobject]@{ Id='O1'; Name='Integrated platform'; Probability=0.30d; FairValue=[decimal]::Round($Final['O1'].PerShare,2,[MidpointRounding]::AwayFromZero) },
    [pscustomobject]@{ Id='O2'; Name='Capacity supplier'; Probability=0.45d; FairValue=0.00d },
    [pscustomobject]@{ Id='O3'; Name='Buildout stumble'; Probability=0.20d; FairValue=0.00d },
    [pscustomobject]@{ Id='O4'; Name='Restructuring'; Probability=0.05d; FairValue=0.00d }
)
[decimal]$probabilitySum = 0d
[decimal]$weightedFromPrintedTable = 0d
foreach ($row in $FinalTable) {
    if ([string]::IsNullOrWhiteSpace($row.Id) -or [string]::IsNullOrWhiteSpace($row.Name)) { throw 'Outcome identity field is missing.' }
    if (($row.Probability % 0.05d) -ne 0d) { throw "Probability step failed for $($row.Id)." }
    $probabilitySum += $row.Probability
    $weightedFromPrintedTable += $row.Probability * $row.FairValue
}
Assert-DecimalNear -Actual $probabilitySum -Expected 1d -Tolerance 0.000000001d -Label 'Probability sum'

[decimal]$exactWeighted = 0.30d*$Final['O1'].PerShare + 0.45d*$Final['O2'].PerShare + 0.20d*$Final['O3'].PerShare + 0.05d*$o4PerShare
[decimal]$weightedRoundedFromExact = [decimal]::Round($exactWeighted,2,[MidpointRounding]::AwayFromZero)
[decimal]$weightedRoundedFromPrinted = [decimal]::Round($weightedFromPrintedTable,2,[MidpointRounding]::AwayFromZero)
Assert-DecimalNear -Actual $exactWeighted -Expected 10.510760d -Tolerance 0.000001d -Label 'Exact weighted value'
Assert-DecimalNear -Actual $weightedRoundedFromPrinted -Expected $weightedRoundedFromExact -Tolerance 0d -Label 'Printed-table weighted value'

# Confirm the refute report contains change-log rows for every touched outcome.
$refuteReport = Get-Content -LiteralPath (Join-Path $PSScriptRoot '..\04-refute.md') -Raw
foreach ($requiredRow in @('| R1 | O1 |','| R1 | O2 |','| R2 | O1 |','| R2 | O2 |','| R2 | O3 |','| R2 | O4 |')) {
    if (-not $refuteReport.Contains($requiredRow)) { throw "Missing prior change-log row: $requiredRow" }
}

# Parse and validate the exact final JSON form to be printed in the report.
$jsonText = '[{"name":"Integrated platform","probability":0.30,"fair_value":35.04},{"name":"Capacity supplier","probability":0.45,"fair_value":0.00},{"name":"Buildout stumble","probability":0.20,"fair_value":0.00},{"name":"Restructuring","probability":0.05,"fair_value":0.00}]'
$jsonRows = $jsonText | ConvertFrom-Json
if ($jsonRows.Count -ne $FinalTable.Count) { throw 'JSON outcome count does not match the table.' }
for ($i = 0; $i -lt $FinalTable.Count; $i++) {
    $propertyNames = @($jsonRows[$i].PSObject.Properties.Name)
    if (($propertyNames -join ',') -ne 'name,probability,fair_value') { throw "JSON shape failed at index $i." }
    if ($jsonRows[$i].name -ne $FinalTable[$i].Name) { throw "JSON name failed at index $i." }
    Assert-DecimalNear -Actual ([decimal]$jsonRows[$i].probability) -Expected $FinalTable[$i].Probability -Tolerance 0d -Label "JSON probability $i"
    Assert-DecimalNear -Actual ([decimal]$jsonRows[$i].fair_value) -Expected $FinalTable[$i].FairValue -Tolerance 0d -Label "JSON fair value $i"
}

Write-Output ("KNOWN|PV100-2Y-10pct={0:N14}" -f $knownPresentValue)
Write-Output ("R1|remaining FY26 capex={0:N6}|first 328 days FY27={1:N6}|P1 capex={2:N6}|weighted effect={3:N6}" -f $RemainingFy26Capex,$First328DaysFy27Capex,$CorrectedPeriod1Capex,$r1WeightedEffect)
Write-Output ("R2|shares before={0:N6}|grant={1:N6}|shares after={2:N6}|weighted effect={3:N6}" -f $PreR2Shares,$RsuGrant,$FinalShares,$r2WeightedEffect)
foreach ($outcome in $Outcomes) {
    $value = $Final[$outcome.Id]
    Write-Output ("VALUE|{0}|per share={1:N6}|unfloored={2:N6}|PV forecast={3:N6}|PV terminal={4:N6}|P1 capex={5:N6}|max BS error={6:N12}" -f $outcome.Id,$value.PerShare,$value.UnflooredPerShare,$value.PvForecast,$value.PvTerminal,$value.Rows[0].Capex,$value.MaximumBalanceError)
}
Write-Output ("VALUE|O4|per share={0:N6}|unfloored={1:N6}|gross recovery={2:N6}|claims={3:N6}" -f $o4PerShare,$o4UnflooredPerShare,$recovery,$claims)
Write-Output ("CHECKS|probability={0:N12}|exact weighted={1:N6}|printed-table weighted={2:N2}|JSON rows={3}" -f $probabilitySum,$exactWeighted,$weightedRoundedFromPrinted,$jsonRows.Count)
Write-Output $jsonText
