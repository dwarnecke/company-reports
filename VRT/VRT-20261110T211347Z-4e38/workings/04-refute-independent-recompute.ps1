$ErrorActionPreference = 'Stop'

# Independent refute-stage recomputation of the VRT model.
# USD millions except per-share amounts and ratios. The script restates every
# forecast driver instead of importing calculated rows from 03-model-dcf.ps1.

# Decimal-arithmetic sanity check required by the analytical policy.
[decimal]$known = ([decimal]2 + [decimal]3) * [decimal]4 / [decimal]2
if ($known -ne [decimal]10) { throw 'Decimal arithmetic sanity check failed.' }

function Get-DecimalPower {
    param([decimal]$Base, [int]$Exponent)
    [decimal]$value = 1
    if ($Exponent -eq 0) { return $value }
    1..$Exponent | ForEach-Object { $value *= $Base }
    return $value
}

# Rate and capital inputs, independently restated from the cited sources.
[decimal]$originalTreasury10Y = 0.0488
[decimal]$treasury10Y = 0.0498
[decimal]$impliedErp = 0.0441
[decimal]$originalR = $originalTreasury10Y + $impliedErp
[decimal]$r = $treasury10Y + $impliedErp
[decimal]$shares = 392.746774
[decimal]$excessAssets = 1511.7
[decimal]$openingDebt = 2928.5
[decimal]$reportedEquity = 5502.0
[decimal]$operatingCash = 750.0
[decimal]$openingNwc = -420.9
[decimal]$operatingEquity = $reportedEquity - $excessAssets
[decimal]$openingInvestedCapital = $openingDebt + $operatingEquity
[decimal]$L = $openingDebt / $openingInvestedCapital
[decimal]$openingLongLived = $openingInvestedCapital - $operatingCash - $openingNwc

# Re-derived TTM baseline: FY2025 + 9M2026 - 9M2025.
$ttmLines = @(
    [pscustomobject]@{ Line='Revenue'; FY=[decimal]10229.9; CYTD=[decimal]10236.6; PYTD=[decimal]7349.9 },
    [pscustomobject]@{ Line='Net income'; FY=[decimal]1332.8; CYTD=[decimal]1652.4; PYTD=[decimal]887.2 },
    [pscustomobject]@{ Line='D&A'; FY=[decimal]308.6; CYTD=[decimal]331.4; PYTD=[decimal]220.3 },
    [pscustomobject]@{ Line='Capex'; FY=[decimal]226.4; CYTD=[decimal]430.3; PYTD=[decimal]131.4 },
    [pscustomobject]@{ Line='Working-capital investment'; FY=[decimal]-339.3; CYTD=[decimal]-540.5; PYTD=[decimal]166.7 },
    [pscustomobject]@{ Line='Net borrowing'; FY=[decimal]-20.9; CYTD=[decimal]12.0; PYTD=[decimal]-15.7 }
)
foreach ($line in $ttmLines) {
    $line | Add-Member -NotePropertyName TTM -NotePropertyValue ($line.FY + $line.CYTD - $line.PYTD)
}

[decimal]$ttmOwnerCashBeforeOther =
    ($ttmLines | Where-Object Line -eq 'Net income').TTM +
    ($ttmLines | Where-Object Line -eq 'D&A').TTM -
    ($ttmLines | Where-Object Line -eq 'Capex').TTM -
    ($ttmLines | Where-Object Line -eq 'Working-capital investment').TTM +
    ($ttmLines | Where-Object Line -eq 'Net borrowing').TTM
[decimal]$ttmAcquisitions = 1267.2
[decimal]$ttmAffiliateInvestment = 29.0
[decimal]$ttmOwnerCashAfterIdentifiedOther = $ttmOwnerCashBeforeOther - $ttmAcquisitions - $ttmAffiliateInvestment

# TTM regional revenue independently restated from the filings.
[decimal]$openingAmericas = 8760.3
[decimal]$openingApac = 2504.9
[decimal]$openingEmea = 1851.4
[decimal]$openingRevenue = $openingAmericas + $openingApac + $openingEmea

function New-AuditSpec {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [decimal[]]$AmericasGrowth, [decimal[]]$ApacGrowth, [decimal[]]$EmeaGrowth,
        [decimal[]]$OperatingMargin, [decimal[]]$DaRatio, [decimal[]]$CapexRatio,
        [decimal[]]$NwcRatio, [decimal[]]$OtherRatio, [decimal[]]$TaxRate,
        [decimal[]]$InterestRate, [decimal]$TerminalGrowth
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability
        AmericasGrowth=$AmericasGrowth; ApacGrowth=$ApacGrowth; EmeaGrowth=$EmeaGrowth
        OperatingMargin=$OperatingMargin; DaRatio=$DaRatio; CapexRatio=$CapexRatio
        NwcRatio=$NwcRatio; OtherRatio=$OtherRatio; TaxRate=$TaxRate
        InterestRate=$InterestRate; TerminalGrowth=$TerminalGrowth
    }
}

# Stated model drivers, transcribed here as audit inputs.
$specs = @(
    (New-AuditSpec 'O1' 'Architecture leader' 0.30 `
        @(0.48,0.21,0.20,0.18,0.15,0.12,0.10,0.08,0.06,0.05) `
        @(0.28,0.18,0.18,0.16,0.13,0.10,0.08,0.07,0.06,0.05) `
        @(0.23,0.20,0.18,0.16,0.13,0.10,0.08,0.07,0.06,0.05) `
        @(0.235,0.245,0.255,0.265,0.270,0.270,0.268,0.265,0.260,0.255) `
        @(0.032,0.031,0.030,0.029,0.028,0.028,0.028,0.028,0.028,0.028) `
        @(0.040,0.040,0.038,0.036,0.035,0.034,0.033,0.032,0.032,0.032) `
        @(-0.010,0.000,0.005,0.010,0.010,0.010,0.010,0.010,0.010,0.010) `
        @(0.050,0.050,0.025,0.020,0.025,0.027,0.028,0.029,0.030,0.030) `
        @(0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24) `
        @(0.052,0.055,0.060,0.060,0.060,0.060,0.060,0.060,0.060,0.060) 0.035),
    (New-AuditSpec 'O2' 'Balanced scaling' 0.42 `
        @(0.40,0.14,0.11,0.09,0.07,0.06,0.05,0.045,0.04,0.04) `
        @(0.25,0.12,0.10,0.08,0.06,0.05,0.05,0.045,0.04,0.04) `
        @(0.20,0.12,0.09,0.07,0.06,0.05,0.04,0.04,0.035,0.035) `
        @(0.225,0.230,0.235,0.235,0.230,0.225,0.220,0.215,0.210,0.205) `
        @(0.032,0.032,0.031,0.031,0.030,0.030,0.030,0.030,0.030,0.030) `
        @(0.038,0.036,0.035,0.034,0.033,0.032,0.032,0.032,0.032,0.032) `
        @(0.000,0.010,0.020,0.030,0.035,0.040,0.040,0.040,0.040,0.040) `
        @(0.030,0.030,0.020,0.020,0.025,0.030,0.035,0.038,0.040,0.040) `
        @(0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24,0.24) `
        @(0.052,0.055,0.060,0.060,0.060,0.060,0.060,0.060,0.060,0.060) 0.030),
    (New-AuditSpec 'O3' 'Execution overload' 0.14 `
        @(0.24,0.04,0.02,0.03,0.05,0.05,0.045,0.04,0.035,0.035) `
        @(0.20,0.06,0.04,0.05,0.06,0.05,0.045,0.04,0.035,0.035) `
        @(0.10,0.05,0.03,0.04,0.05,0.05,0.045,0.04,0.035,0.035) `
        @(0.170,0.145,0.130,0.140,0.150,0.160,0.170,0.175,0.180,0.180) `
        @(0.033,0.035,0.036,0.035,0.034,0.033,0.032,0.032,0.032,0.032) `
        @(0.035,0.030,0.028,0.030,0.032,0.033,0.033,0.033,0.033,0.033) `
        @(0.060,0.080,0.080,0.070,0.060,0.050,0.050,0.050,0.050,0.050) `
        @(0.030,0.030,0.025,0.025,0.030,0.035,0.038,0.040,0.040,0.040) `
        @(0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25) `
        @(0.052,0.055,0.065,0.065,0.065,0.065,0.065,0.065,0.065,0.065) 0.025),
    (New-AuditSpec 'O4' 'Buildout reversal' 0.12 `
        @(0.00,-0.20,-0.10,0.00,0.03,0.04,0.04,0.035,0.03,0.025) `
        @(0.05,-0.15,-0.10,0.01,0.04,0.04,0.04,0.035,0.03,0.025) `
        @(-0.05,-0.18,-0.10,0.00,0.03,0.04,0.04,0.035,0.03,0.025) `
        @(0.080,0.030,0.050,0.080,0.110,0.130,0.150,0.160,0.170,0.180) `
        @(0.035,0.045,0.045,0.040,0.038,0.035,0.033,0.032,0.032,0.032) `
        @(0.025,0.015,0.015,0.020,0.025,0.030,0.032,0.033,0.033,0.033) `
        @(0.120,0.140,0.120,0.100,0.080,0.070,0.060,0.050,0.050,0.050) `
        @(0.005,0.005,0.005,0.010,0.015,0.020,0.025,0.028,0.030,0.030) `
        @(0.23,0.23,0.23,0.23,0.23,0.23,0.23,0.23,0.23,0.23) `
        @(0.052,0.080,0.080,0.080,0.075,0.070,0.065,0.065,0.065,0.065) 0.020)
)

function Get-AuditForecast {
    param([pscustomobject]$Spec, [decimal]$DiscountRate, [bool]$HoldPeriod5Ratios = $false)
    [decimal]$americas = $openingAmericas
    [decimal]$apac = $openingApac
    [decimal]$emea = $openingEmea
    [decimal]$priorRevenue = $openingRevenue
    [decimal]$nwc = $openingNwc
    [decimal]$debt = $openingDebt
    [decimal]$longLived = $openingLongLived
    [decimal]$pvExplicit = 0
    [decimal]$discountFactor = 1
    [decimal]$maxBalanceResidual = 0
    [decimal]$maxDebtShareResidual = 0
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        [int]$ratioIndex = $i
        if ($HoldPeriod5Ratios -and $i -ge 5) { $ratioIndex = 4 }
        $americas *= (1 + $Spec.AmericasGrowth[$i])
        $apac *= (1 + $Spec.ApacGrowth[$i])
        $emea *= (1 + $Spec.EmeaGrowth[$i])
        [decimal]$revenue = $americas + $apac + $emea
        [decimal]$operatingProfit = $revenue * $Spec.OperatingMargin[$ratioIndex]
        [decimal]$openingPeriodDebt = $debt
        [decimal]$interest = $openingPeriodDebt * $Spec.InterestRate[$i]
        [decimal]$pretax = $operatingProfit - $interest
        [decimal]$tax = 0
        if ($pretax -gt 0) { $tax = $pretax * $Spec.TaxRate[$ratioIndex] }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $Spec.DaRatio[$ratioIndex]
        [decimal]$capex = $revenue * $Spec.CapexRatio[$ratioIndex]
        [decimal]$endingNwc = $revenue * $Spec.NwcRatio[$ratioIndex]
        [decimal]$wcInvestment = $endingNwc - $nwc
        [decimal]$other = $revenue * $Spec.OtherRatio[$ratioIndex]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $other
        [decimal]$netBorrowing = $L * $netInvestment
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $other + $netBorrowing
        $longLived += $capex + $other - $da
        [decimal]$investedCapital = $operatingCash + $endingNwc + $longLived
        $debt += $netBorrowing
        [decimal]$ownerCapital = $investedCapital - $debt
        [decimal]$balanceResidual = $investedCapital - ($debt + $ownerCapital)
        [decimal]$debtShareResidual = $debt - ($L * $investedCapital)
        if ([math]::Abs([double]$balanceResidual) -gt [double]$maxBalanceResidual) { $maxBalanceResidual = [decimal][math]::Abs([double]$balanceResidual) }
        if ([math]::Abs([double]$debtShareResidual) -gt [double]$maxDebtShareResidual) { $maxDebtShareResidual = [decimal][math]::Abs([double]$debtShareResidual) }
        $discountFactor *= (1 + $DiscountRate)
        [decimal]$pv = $ownerCash / $discountFactor
        $pvExplicit += $pv
        $rows += [pscustomobject]@{
            Period=$i+1; Revenue=$revenue; Growth=($revenue/$priorRevenue-1)
            OperatingProfit=$operatingProfit; OpeningDebt=$openingPeriodDebt; Interest=$interest
            Pretax=$pretax; Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex
            EndingNwc=$endingNwc; WcInvestment=$wcInvestment; Other=$other
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            OwnerCashMargin=$ownerCash/$revenue; LongLived=$longLived
            InvestedCapital=$investedCapital; EndingDebt=$debt; OwnerCapital=$ownerCapital; PV=$pv
        }
        $priorRevenue = $revenue
        $nwc = $endingNwc
    }

    $last = $rows[-1]
    [decimal]$g = $Spec.TerminalGrowth
    [int]$terminalRatioIndex = 9
    if ($HoldPeriod5Ratios) { $terminalRatioIndex = 4 }
    [decimal]$terminalRevenue = $last.Revenue * (1 + $g)
    [decimal]$terminalOpProfit = $terminalRevenue * $Spec.OperatingMargin[$terminalRatioIndex]
    [decimal]$terminalInterest = $last.EndingDebt * $Spec.InterestRate[9]
    [decimal]$terminalPretax = $terminalOpProfit - $terminalInterest
    [decimal]$terminalTax = 0
    if ($terminalPretax -gt 0) { $terminalTax = $terminalPretax * $Spec.TaxRate[$terminalRatioIndex] }
    [decimal]$terminalNi = $terminalPretax - $terminalTax
    [decimal]$terminalDa = $terminalRevenue * $Spec.DaRatio[$terminalRatioIndex]
    [decimal]$terminalCapex = $terminalRevenue * $Spec.CapexRatio[$terminalRatioIndex]
    [decimal]$terminalNwc = $terminalRevenue * $Spec.NwcRatio[$terminalRatioIndex]
    [decimal]$terminalWc = $terminalNwc - $last.EndingNwc
    [decimal]$terminalOther = $terminalRevenue * $Spec.OtherRatio[$terminalRatioIndex]
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWc + $terminalOther
    [decimal]$terminalBorrowing = $L * $terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNi + $terminalDa - $terminalCapex - $terminalWc - $terminalOther + $terminalBorrowing

    # Reproduction of the modeled one-stage Gordon formula.
    [decimal]$modeledTerminalValue = $terminalOwnerCash / ($DiscountRate - $g)
    [decimal]$pvModeledTerminal = $modeledTerminalValue / $discountFactor
    [decimal]$modeledEquity = $pvExplicit + $pvModeledTerminal + $excessAssets
    [decimal]$modeledPerShare = $modeledEquity / $shares

    # Exact continuation under the stated rules: ratios, g, interest rate and L
    # remain fixed after P10, with interest charged on each opening debt balance.
    # k is net investment as a fraction of current-period revenue.
    [decimal]$k = $Spec.CapexRatio[$terminalRatioIndex] - $Spec.DaRatio[$terminalRatioIndex] + $Spec.OtherRatio[$terminalRatioIndex] + ($Spec.NwcRatio[$terminalRatioIndex] * $g / (1 + $g))
    [decimal]$afterTaxInterestRate = $Spec.InterestRate[9] * (1 - $Spec.TaxRate[$terminalRatioIndex])
    [decimal]$cashBeforeOpeningDebtInterestRatio =
        ($Spec.OperatingMargin[$terminalRatioIndex] * (1 - $Spec.TaxRate[$terminalRatioIndex])) - ((1 - $L) * $k)
    [decimal]$pvTerminalRevenueCash = $cashBeforeOpeningDebtInterestRatio * $terminalRevenue / ($DiscountRate - $g)
    [decimal]$pvTerminalOpeningDebtInterest = $afterTaxInterestRate * $last.EndingDebt / $DiscountRate
    [decimal]$pvTerminalFutureDebtInterest =
        $afterTaxInterestRate * $L * $k * $terminalRevenue / ($DiscountRate * ($DiscountRate - $g))
    [decimal]$exactTerminalValue =
        $pvTerminalRevenueCash - $pvTerminalOpeningDebtInterest - $pvTerminalFutureDebtInterest
    [decimal]$pvExactTerminal = $exactTerminalValue / $discountFactor
    [decimal]$correctedEquity = $pvExplicit + $pvExactTerminal + $excessAssets
    [decimal]$correctedPerShare = $correctedEquity / $shares

    # Direct P12 cash flow verifies that P11 cash does not grow at g immediately.
    [decimal]$p11Debt = $last.EndingDebt + $terminalBorrowing
    [decimal]$p12Revenue = $terminalRevenue * (1 + $g)
    [decimal]$p12OpProfit = $p12Revenue * $Spec.OperatingMargin[$terminalRatioIndex]
    [decimal]$p12Interest = $p11Debt * $Spec.InterestRate[9]
    [decimal]$p12Pretax = $p12OpProfit - $p12Interest
    [decimal]$p12Tax = 0
    if ($p12Pretax -gt 0) { $p12Tax = $p12Pretax * $Spec.TaxRate[$terminalRatioIndex] }
    [decimal]$p12Ni = $p12Pretax - $p12Tax
    [decimal]$p12Da = $p12Revenue * $Spec.DaRatio[$terminalRatioIndex]
    [decimal]$p12Capex = $p12Revenue * $Spec.CapexRatio[$terminalRatioIndex]
    [decimal]$p12Nwc = $p12Revenue * $Spec.NwcRatio[$terminalRatioIndex]
    [decimal]$p12Wc = $p12Nwc - $terminalNwc
    [decimal]$p12Other = $p12Revenue * $Spec.OtherRatio[$terminalRatioIndex]
    [decimal]$p12NetInvestment = $p12Capex - $p12Da + $p12Wc + $p12Other
    [decimal]$p12Borrowing = $L * $p12NetInvestment
    [decimal]$p12OwnerCash = $p12Ni + $p12Da - $p12Capex - $p12Wc - $p12Other + $p12Borrowing

    # Correct NOPAT-based terminal returns.
    [decimal]$terminalNopat = $terminalOpProfit * (1 - $Spec.TaxRate[$terminalRatioIndex])
    [decimal]$p10Nopat = $last.OperatingProfit * (1 - $Spec.TaxRate[$terminalRatioIndex])
    [decimal]$nopatGrowth = $terminalNopat - $p10Nopat
    # NOPAT is a return to all invested capital, so the matching reinvestment
    # rate uses total net investment, not only the equity-funded share.
    [decimal]$nopatReinvestmentRate = $terminalNetInvestment / $terminalNopat
    [decimal]$growthOverNopatReinvestment = $g / $nopatReinvestmentRate
    [decimal]$balanceSheetIncrementalNopatReturn = $nopatGrowth / $terminalNetInvestment

    [pscustomobject]@{
        Spec=$Spec; DiscountRate=$DiscountRate; Rows=$rows; PvExplicit=$pvExplicit; DiscountFactor=$discountFactor
        ModeledTerminalValue=$modeledTerminalValue; ExactTerminalValue=$exactTerminalValue
        TerminalOwnerCash=$terminalOwnerCash; P12OwnerCash=$p12OwnerCash
        P12OwnerCashGrowth=$p12OwnerCash/$terminalOwnerCash-1
        ModeledPerShare=$modeledPerShare; CorrectedPerShare=$correctedPerShare
        PerShareEffect=$correctedPerShare-$modeledPerShare
        CorrectedEquity=$correctedEquity; NopatReinvestmentRate=$nopatReinvestmentRate
        GrowthOverNopatReinvestment=$growthOverNopatReinvestment
        BalanceSheetIncrementalNopatReturn=$balanceSheetIncrementalNopatReturn
        MaxBalanceResidual=$maxBalanceResidual; MaxDebtShareResidual=$maxDebtShareResidual
    }
}

$originalRateForecasts = @()
$forecasts = @()
$originalPeriod5HoldForecasts = @()
$correctedPeriod5HoldForecasts = @()
foreach ($spec in $specs) {
    $originalRateForecasts += Get-AuditForecast $spec $originalR
    $forecasts += Get-AuditForecast $spec $r
    $originalPeriod5HoldForecasts += Get-AuditForecast $spec $originalR $true
    $correctedPeriod5HoldForecasts += Get-AuditForecast $spec $r $true
}

# O5 independent recomputation.
[decimal]$o5Revenue = 12000
[decimal]$o5OperatingProfit = $o5Revenue * -0.02
[decimal]$o5Interest = $openingDebt * 0.08
[decimal]$o5NetIncome = $o5OperatingProfit - $o5Interest
[decimal]$o5Da = $o5Revenue * 0.04
[decimal]$o5Capex = $o5Revenue * 0.02
[decimal]$o5EndingNwc = $o5Revenue * 0.15
[decimal]$o5WcInvestment = $o5EndingNwc - $openingNwc
[decimal]$o5Other = $o5Revenue * 0.015
[decimal]$o5OwnerCash = $o5NetIncome + $o5Da - $o5Capex - $o5WcInvestment - $o5Other
[decimal]$o5UnflooredEquity = $excessAssets + $o5OwnerCash / (1 + $r)
[decimal]$o5PerShare = 0
if ($o5UnflooredEquity -gt 0) { $o5PerShare = $o5UnflooredEquity / $shares }

[decimal]$probabilityTotal = ($specs | ForEach-Object Probability | Measure-Object -Sum).Sum + 0.02
[decimal]$originalModeledWeighted = 0
[decimal]$rateCorrectedModeledWeighted = 0
[decimal]$correctedWeighted = 0
for ($i=0; $i -lt $forecasts.Count; $i++) {
    $original = $originalRateForecasts[$i]
    $forecast = $forecasts[$i]
    $originalModeledWeighted += $original.Spec.Probability * $original.ModeledPerShare
    $rateCorrectedModeledWeighted += $forecast.Spec.Probability * $forecast.ModeledPerShare
    $correctedWeighted += $forecast.Spec.Probability * $forecast.CorrectedPerShare
}
$originalModeledWeighted += 0.02 * $o5PerShare
$rateCorrectedModeledWeighted += 0.02 * $o5PerShare
$correctedWeighted += 0.02 * $o5PerShare

Write-Output ('Decimal test={0}; audit date={1}' -f $known,(Get-Date -Format 'yyyy-MM-dd HH:mm:ss zzz'))
Write-Output ('original r={0:P6}; corrected r={1:P6}; shares={2:N6}; excess assets={3:N1}; L={4:P8}' -f $originalR,$r,$shares,$excessAssets,$L)
Write-Output 'TTM re-derivation: FY2025 + 9M2026 - 9M2025'
foreach ($line in $ttmLines) {
    Write-Output ('{0,-30} {1,9:N1} {2,9:N1} {3,9:N1} {4,10:N1}' -f $line.Line,$line.FY,$line.CYTD,$line.PYTD,$line.TTM)
}
Write-Output ('TTM owner cash before other={0:N1}; after acquisitions and affiliate investment={1:N1}' -f $ttmOwnerCashBeforeOther,$ttmOwnerCashAfterIdentifiedOther)
Write-Output ('Probability total={0:N12}' -f $probabilityTotal)
Write-Output 'Outcome recomputation and corrected terminal continuation'
for ($i=0; $i -lt $forecasts.Count; $i++) {
    $original = $originalRateForecasts[$i]
    $forecast = $forecasts[$i]
    Write-Output ('{0} originalPS={1:N6} rateCorrectedPS={2:N6} finalPS={3:N6} rateEffect={4:N6} terminalEffect={5:N6} totalEffect={6:N6}' -f `
        $forecast.Spec.Id,$original.ModeledPerShare,$forecast.ModeledPerShare,$forecast.CorrectedPerShare,` 
        ($forecast.ModeledPerShare-$original.ModeledPerShare),($forecast.CorrectedPerShare-$forecast.ModeledPerShare),($forecast.CorrectedPerShare-$original.ModeledPerShare))
    Write-Output ('   rate-corrected modeledTV={0:N3} exactTV={1:N3} P12/P11cash={2:P6} g={3:P4}' -f `
        $forecast.ModeledTerminalValue,$forecast.ExactTerminalValue,$forecast.P12OwnerCashGrowth,$forecast.Spec.TerminalGrowth)
    Write-Output ('   NOPAT reinvestment={0:P6}; g/reinvestment={1:P6}; balance-sheet incremental NOPAT return={2:P6}; max BS residual={3:N12}; max debt-share residual={4:N12}' -f `
        $forecast.NopatReinvestmentRate,$forecast.GrowthOverNopatReinvestment,$forecast.BalanceSheetIncrementalNopatReturn,` 
        $forecast.MaxBalanceResidual,$forecast.MaxDebtShareResidual)
    $p1 = $forecast.Rows[0]
    Write-Output ('   P1 revenue={0:N3}; op margin={1:P3}; capex={2:N3}; D&A={3:N3}; tax={4:N3}; owner cash={5:N3}' -f `
        $p1.Revenue,$forecast.Spec.OperatingMargin[0],$p1.Capex,$p1.DA,$p1.Tax,$p1.OwnerCash)
    Write-Output ('   P5-ratios held: original reported-method PS={0:N6}; corrected exact-continuation PS={1:N6}' -f `
        $originalPeriod5HoldForecasts[$i].ModeledPerShare,$correctedPeriod5HoldForecasts[$i].CorrectedPerShare)
}
Write-Output ('O5 owner cash={0:N3}; unfloored equity={1:N3}; floored per-share={2:N2}' -f $o5OwnerCash,$o5UnflooredEquity,$o5PerShare)
Write-Output ('Weighted original={0:N6}; rate-corrected={1:N6}; final={2:N6}; rate effect={3:N6}; terminal effect={4:N6}; total effect={5:N6}' -f `
    $originalModeledWeighted,$rateCorrectedModeledWeighted,$correctedWeighted,` 
    ($rateCorrectedModeledWeighted-$originalModeledWeighted),($correctedWeighted-$rateCorrectedModeledWeighted),($correctedWeighted-$originalModeledWeighted))

# Period-1 independent comparison to the latest guidance and Q3 run rate.
[decimal]$guidanceRevenueRunRate = 4413.0 * 4
[decimal]$q3RevenueRunRate = 4312.8 * 4
[decimal]$guidanceAdjustedMargin = 0.258
[decimal]$q3AdjustedMargin = 0.252
[decimal]$q3GaapMargin = 983.8 / 4312.8
[decimal]$guidanceCapex = 14650.0 * 0.04
[decimal]$q3CapexRunRate = (139.1 + 2.7) * 4
[decimal]$q3DaRunRate = 107.9 * 4
[decimal]$q3TaxRate = 230.3 / 994.8
$p1AdjustedMargins = @([decimal]0.255,[decimal]0.245,[decimal]0.195,[decimal]0.105)
Write-Output ('P1 comparators: revenue guidance/run={0:N1}/{1:N1}; adjusted margin guidance/run={2:P2}/{3:P2}; GAAP margin run={4:P2}; capex guidance/run={5:N1}/{6:N1}; D&A run={7:N1}; tax run={8:P2}' -f `
    $guidanceRevenueRunRate,$q3RevenueRunRate,$guidanceAdjustedMargin,$q3AdjustedMargin,$q3GaapMargin,$guidanceCapex,$q3CapexRunRate,$q3DaRunRate,$q3TaxRate)
for ($i=0; $i -lt $forecasts.Count; $i++) {
    $forecast = $forecasts[$i]
    $p1 = $forecast.Rows[0]
    Write-Output ('{0} revenue vs guidance/run={1:P2}/{2:P2}; adjusted margin={3:P2}; GAAP margin={4:P2}; capex vs guidance/run={5:P2}/{6:P2}; D&A vs run={7:P2}; tax rate={8:P2}' -f `
        $forecast.Spec.Id,($p1.Revenue/$guidanceRevenueRunRate-1),($p1.Revenue/$q3RevenueRunRate-1),$p1AdjustedMargins[$i],` 
        $forecast.Spec.OperatingMargin[0],($p1.Capex/$guidanceCapex-1),($p1.Capex/$q3CapexRunRate-1),($p1.DA/$q3DaRunRate-1),($p1.Tax/$p1.Pretax))
}
