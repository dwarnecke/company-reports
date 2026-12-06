# Independent refutation-stage reconstruction of the MSCI DCF.
# Units: USD millions, except per-share values, shares and ratios.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------------ Inputs --------------------------------------
[decimal]$Treasury10Y = 0.0492d
[decimal]$EquityRiskPremium = 0.0441d
[decimal]$BaseRate = $Treasury10Y + $EquityRiskPremium
[decimal]$TerminalGrowth = 0.0380d
[decimal]$ModelShares = 72.3d
[decimal]$ActualSharesOctober13 = 71.5d
[decimal]$Q3DilutiveShares = 0.2d
[decimal]$CorrectedShares = $ActualSharesOctober13 + $Q3DilutiveShares

# TTM baseline inputs reconstructed from FY2025 plus YTD 2026 less YTD 2025.
[decimal]$TTMNormalizedNetIncome = 1344.8434d
[decimal]$TTMDA = 197.885d
[decimal]$TTMCapex = 39.619d
[decimal]$TTMOtherReinvestment = 295.242d
[decimal]$FY2025DebtProceeds = 2805.963d
[decimal]$FY2025DebtRepayments = 1101.875d
[decimal]$YTD2026DebtProceeds = 1250.0d
[decimal]$YTD2026DebtRepayments = 740.0d
[decimal]$YTD2025DebtProceeds = 1931.9d
[decimal]$YTD2025DebtRepayments = 926.9d

[decimal]$ReportedCash = 261.0d
[decimal]$RestrictedCash = 3.6d
[decimal]$MinimumCash = 250.0d
[decimal]$ReportedDebt = 6716.9d
[decimal]$ReportedEquity = -3016.4d
[decimal]$TreasuryStockCost = 10958.2d
[decimal]$PostQuarterRepurchases = 74.9d
[decimal]$DeclaredDividend = $ActualSharesOctober13 * 2.05d
[decimal]$ExcessCash = $ReportedCash - $RestrictedCash - $MinimumCash
[decimal]$OpeningDebt = $ReportedDebt + $PostQuarterRepurchases + $DeclaredDividend - $ExcessCash
[decimal]$DebtShare = $ReportedDebt / ($ReportedDebt + $ReportedEquity + $TreasuryStockCost - $ReportedCash)
[decimal]$O5UnflooredEquity = (5595.3d - 3047.8d - 899.1d - 151.4d) - 8611.7d
[decimal]$O5UnflooredPerShare = $O5UnflooredEquity / $CorrectedShares

[decimal]$OpeningNWC = 3571.9d * -0.20d
[decimal]$SeptemberReportedNWC = (860.1d + 90.8d + 87.0d) - (5.9d + 57.9d + 217.7d + 256.7d + 1036.7d)
[decimal]$DecemberReportedNWC = (986.7d + 69.3d + 73.5d) - (15.3d + 74.4d + 242.9d + 265.4d + 1231.8d)
[decimal]$SeptemberNWCRatioToRunRate = $SeptemberReportedNWC / 3571.9d
[decimal]$DecemberNWCRatioToRevenue = $DecemberReportedNWC / 3134.459d
[decimal]$OpeningPPE = 99.1d
[decimal]$OpeningIntangibles = 3946.9d
[decimal]$OpeningOtherNet = -69.5d
[decimal]$ForecastCash = $MinimumCash + $RestrictedCash
[decimal]$PPEDepreciationRatio = 0.0075d

$RunRate = [ordered]@{ Index=2082.7d; Analytics=793.5d; Sustainability=384.8d; Private=310.9d }
[decimal]$CurrentDays = 37d
[decimal]$NextDays = 328d
[decimal]$YearDays = 365d

# Filed tax-inclusive operating working-capital cash effects. Positive is a
# cash source; investment is the negative of the cash effect.
$WorkingCapital = [ordered]@{
    FY2025 = [ordered]@{ Ar=-164.236d; PrepaidTax=-20.849d; Prepaids=-7.591d; Ap=0.559d; TaxPayable=28.609d; Comp=20.612d; Accrued=61.599d; DeferredRevenue=96.426d }
    FY2024 = [ordered]@{ Ar=10.226d; PrepaidTax=10.721d; Prepaids=-9.622d; Ap=4.963d; TaxPayable=16.183d; Comp=6.445d; Accrued=9.589d; DeferredRevenue=46.060d }
    FY2023 = [ordered]@{ Ar=-149.529d; PrepaidTax=-21.931d; Prepaids=1.564d; Ap=-6.044d; TaxPayable=14.721d; Comp=23.218d; Accrued=3.536d; DeferredRevenue=171.968d }
    YTD2026 = [ordered]@{ Ar=126.8d; PrepaidTax=-21.6d; Prepaids=-12.1d; Ap=-9.5d; TaxPayable=-15.2d; Comp=-23.5d; Accrued=-14.0d; DeferredRevenue=-200.4d }
    YTD2025 = [ordered]@{ Ar=79.3d; PrepaidTax=-47.1d; Prepaids=-1.0d; Ap=1.1d; TaxPayable=31.9d; Comp=-28.5d; Accrued=27.3d; DeferredRevenue=-162.3d }
}

function Get-WCCashEffect($Row) {
    [decimal]$sum = 0d
    foreach ($value in $Row.Values) { $sum += [decimal]$value }
    return $sum
}

function Get-Path([decimal]$Start,[decimal]$PreFade,[decimal]$End) {
    [decimal[]]$path = @($Start,(($Start + $PreFade) / 2d),$PreFade)
    foreach ($period in 4..10) {
        [decimal]$fraction = [decimal]($period - 3) / 7d
        $path += $PreFade + (($End - $PreFade) * $fraction)
    }
    return ,$path
}

function New-Case {
    param(
        [string]$Id,[string]$Name,[decimal]$Probability,[decimal[]]$P1,
        [decimal[]]$IndexGrowth,[decimal[]]$AnalyticsGrowth,[decimal[]]$SustainabilityGrowth,[decimal[]]$PrivateGrowth,
        [decimal[]]$IndexMargin,[decimal[]]$AnalyticsMargin,[decimal[]]$SustainabilityMargin,[decimal[]]$PrivateMargin,
        [decimal[]]$DARatio,[decimal[]]$CapexRatio,[decimal[]]$OtherRatio,[decimal[]]$NWCRatio,
        [decimal[]]$ExtraCost,[decimal[]]$Interest,[decimal]$TaxRate,[decimal]$TerminalReturn,
        [bool]$TerminalMoat,[string]$DebtPolicy,[decimal]$PaydownShare
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; P1=$P1
        Growth=[ordered]@{Index=$IndexGrowth;Analytics=$AnalyticsGrowth;Sustainability=$SustainabilityGrowth;Private=$PrivateGrowth}
        Margin=[ordered]@{Index=(Get-Path @IndexMargin);Analytics=(Get-Path @AnalyticsMargin);Sustainability=(Get-Path @SustainabilityMargin);Private=(Get-Path @PrivateMargin)}
        DA=(Get-Path @DARatio); Capex=(Get-Path @CapexRatio); Other=(Get-Path @OtherRatio); NWC=(Get-Path @NWCRatio)
        Extra=(Get-Path @ExtraCost); Interest=(Get-Path @Interest); Tax=$TaxRate; R=$TerminalReturn
        TerminalMoat=$TerminalMoat; DebtPolicy=$DebtPolicy; PaydownShare=$PaydownShare
    }
}

$Cases = @()
$Cases += New-Case -Id O1 -Name 'Durable core' -Probability 0.55d `
    -P1 @(1.08d,1.07d,1.03d,1.08d) `
    -IndexGrowth @(0.085d,0.080d,0.075d,0.070d,0.065d,0.060d,0.055d,0.050d,0.045d) `
    -AnalyticsGrowth @(0.070d,0.065d,0.060d,0.055d,0.050d,0.048d,0.045d,0.042d,0.040d) `
    -SustainabilityGrowth @(0.040d,0.040d,0.040d,0.038d,0.038d,0.038d,0.038d,0.038d,0.038d) `
    -PrivateGrowth @(0.080d,0.075d,0.070d,0.065d,0.060d,0.055d,0.050d,0.045d,0.042d) `
    -IndexMargin @(0.770d,0.770d,0.760d) -AnalyticsMargin @(0.445d,0.445d,0.450d) `
    -SustainabilityMargin @(0.380d,0.380d,0.380d) -PrivateMargin @(0.215d,0.220d,0.250d) `
    -DARatio @(0.056d,0.055d,0.045d) -CapexRatio @(0.012d,0.012d,0.010d) `
    -OtherRatio @(0.040d,0.040d,0.030d) -NWCRatio @(-0.200d,-0.200d,-0.180d) `
    -ExtraCost @(0d,0d,0d) -Interest @(0.045d,0.050d,0.056d) -TaxRate 0.1875d `
    -TerminalReturn 0.150d -TerminalMoat $true -DebtPolicy LxInvestment -PaydownShare 0d

$Cases += New-Case -Id O2 -Name 'Data platform' -Probability 0.20d `
    -P1 @(1.09d,1.08d,1.06d,1.15d) `
    -IndexGrowth @(0.095d,0.090d,0.085d,0.080d,0.070d,0.065d,0.060d,0.055d,0.048d) `
    -AnalyticsGrowth @(0.090d,0.085d,0.080d,0.075d,0.065d,0.060d,0.055d,0.050d,0.045d) `
    -SustainabilityGrowth @(0.070d,0.065d,0.060d,0.055d,0.050d,0.048d,0.045d,0.042d,0.040d) `
    -PrivateGrowth @(0.160d,0.150d,0.130d,0.110d,0.090d,0.075d,0.065d,0.055d,0.050d) `
    -IndexMargin @(0.775d,0.780d,0.770d) -AnalyticsMargin @(0.445d,0.450d,0.470d) `
    -SustainabilityMargin @(0.380d,0.390d,0.420d) -PrivateMargin @(0.180d,0.200d,0.350d) `
    -DARatio @(0.058d,0.058d,0.048d) -CapexRatio @(0.013d,0.013d,0.011d) `
    -OtherRatio @(0.070d,0.065d,0.045d) -NWCRatio @(-0.200d,-0.210d,-0.200d) `
    -ExtraCost @(0d,0d,0d) -Interest @(0.045d,0.050d,0.056d) -TaxRate 0.1875d `
    -TerminalReturn 0.180d -TerminalMoat $true -DebtPolicy LxInvestment -PaydownShare 0d

$Cases += New-Case -Id O3 -Name 'Moat erosion' -Probability 0.20d `
    -P1 @(1.02d,1.01d,0.96d,1.02d) `
    -IndexGrowth @(0d,0.010d,0.020d,0.030d,0.035d,0.038d,0.040d,0.040d,0.040d) `
    -AnalyticsGrowth @(-0.020d,0d,0.010d,0.020d,0.030d,0.035d,0.038d,0.038d,0.038d) `
    -SustainabilityGrowth @(-0.050d,-0.030d,-0.010d,0.010d,0.020d,0.025d,0.030d,0.032d,0.035d) `
    -PrivateGrowth @(0d,0.010d,0.020d,0.030d,0.035d,0.038d,0.040d,0.040d,0.040d) `
    -IndexMargin @(0.740d,0.680d,0.650d) -AnalyticsMargin @(0.400d,0.350d,0.320d) `
    -SustainabilityMargin @(0.300d,0.240d,0.200d) -PrivateMargin @(0.150d,0.140d,0.180d) `
    -DARatio @(0.058d,0.055d,0.045d) -CapexRatio @(0.010d,0.009d,0.009d) `
    -OtherRatio @(0.035d,0.030d,0.025d) -NWCRatio @(-0.180d,-0.160d,-0.150d) `
    -ExtraCost @(0.010d,0.015d,0d) -Interest @(0.050d,0.055d,0.060d) -TaxRate 0.1875d `
    -TerminalReturn 0.0933d -TerminalMoat $false -DebtPolicy Paydown -PaydownShare 0.20d

$Cases += New-Case -Id O4 -Name 'Trust fracture' -Probability 0.04d `
    -P1 @(0.80d,0.90d,0.92d,0.95d) `
    -IndexGrowth @(-0.050d,0d,0.020d,0.030d,0.035d,0.038d,0.040d,0.040d,0.040d) `
    -AnalyticsGrowth @(-0.030d,0d,0.020d,0.030d,0.035d,0.038d,0.040d,0.040d,0.040d) `
    -SustainabilityGrowth @(-0.030d,0d,0.010d,0.020d,0.030d,0.035d,0.038d,0.038d,0.038d) `
    -PrivateGrowth @(0d,0.010d,0.020d,0.030d,0.035d,0.038d,0.040d,0.040d,0.040d) `
    -IndexMargin @(0.600d,0.520d,0.630d) -AnalyticsMargin @(0.300d,0.220d,0.300d) `
    -SustainabilityMargin @(0.200d,0.120d,0.220d) -PrivateMargin @(0.120d,0.080d,0.180d) `
    -DARatio @(0.060d,0.060d,0.050d) -CapexRatio @(0.010d,0.009d,0.009d) `
    -OtherRatio @(0.030d,0.025d,0.025d) -NWCRatio @(-0.160d,-0.120d,-0.120d) `
    -ExtraCost @(0.100d,0.050d,0d) -Interest @(0.060d,0.070d,0.075d) -TaxRate 0.1875d `
    -TerminalReturn 0.0933d -TerminalMoat $false -DebtPolicy Paydown -PaydownShare 0.20d

function Invoke-AuditDCF {
    param(
        [pscustomobject]$Case,
        [decimal]$Rate,
        [decimal]$Shares,
        [switch]$NoNewBorrowing,
        [switch]$HoldRequiredRatios
    )

    $segments = @('Index','Analytics','Sustainability','Private')
    $revenueBySegment = [ordered]@{}
    foreach ($i in 0..3) {
        $segment = $segments[$i]
        $revenueBySegment[$segment] = ([decimal]$RunRate[$segment] * $CurrentDays / $YearDays) +
            ([decimal]$RunRate[$segment] * [decimal]$Case.P1[$i] * $NextDays / $YearDays)
    }

    [decimal]$nwcOpening = $OpeningNWC
    [decimal]$debt = $OpeningDebt
    [decimal]$ppe = $OpeningPPE
    [decimal]$intangibles = $OpeningIntangibles
    [decimal]$openingNetOperatingAssets = $OpeningNWC + $OpeningPPE + $OpeningIntangibles + $OpeningOtherNet
    [decimal]$openingEquity = $openingNetOperatingAssets + $ForecastCash - $OpeningDebt
    [decimal]$discount = 1d
    [decimal]$pv10 = 0d
    [decimal]$preFadeOperatingMargin = 0d
    $rows = @()

    foreach ($period in 1..10) {
        if ($period -gt 1) {
            foreach ($segment in $segments) {
                $revenueBySegment[$segment] = [decimal]$revenueBySegment[$segment] *
                    (1d + [decimal]$Case.Growth[$segment][$period - 2])
            }
        }

        [decimal]$revenue = 0d
        [decimal]$segmentEBITDA = 0d
        foreach ($segment in $segments) {
            $revenue += [decimal]$revenueBySegment[$segment]
            $segmentEBITDA += [decimal]$revenueBySegment[$segment] * [decimal]$Case.Margin[$segment][$period - 1]
        }

        $ratioIndex = $period - 1
        if ($HoldRequiredRatios -and $period -gt 3) { $ratioIndex = 2 }
        [decimal]$daRatio = [decimal]$Case.DA[$ratioIndex]
        [decimal]$capexRatio = [decimal]$Case.Capex[$ratioIndex]
        [decimal]$nwcRatio = [decimal]$Case.NWC[$ratioIndex]
        [decimal]$otherRatio = [decimal]$Case.Other[$period - 1]
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$otherReinvestment = $revenue * $otherRatio
        [decimal]$exceptionalCost = $revenue * [decimal]$Case.Extra[$period - 1]

        [decimal]$operatingIncome = $segmentEBITDA - $da - $exceptionalCost
        if ($HoldRequiredRatios -and $period -gt 3) { $operatingIncome = $revenue * $preFadeOperatingMargin }
        [decimal]$operatingMargin = $operatingIncome / $revenue
        if ($period -eq 3) { $preFadeOperatingMargin = $operatingMargin }

        [decimal]$openingDebtForPeriod = $debt
        [decimal]$interest = $openingDebtForPeriod * [decimal]$Case.Interest[$period - 1]
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$tax = 0d
        if ($pretax -gt 0d) { $tax = $pretax * [decimal]$Case.Tax }
        [decimal]$netIncome = $pretax - $tax

        [decimal]$nwc = $revenue * $nwcRatio
        [decimal]$wcInvestment = $nwc - $nwcOpening
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$preFinanceOCF = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment
        [decimal]$netBorrowing = 0d
        if ($Case.DebtPolicy -eq 'LxInvestment') { $netBorrowing = $DebtShare * $netInvestment }
        elseif ($Case.DebtPolicy -eq 'Paydown' -and $preFinanceOCF -gt 0d) {
            $netBorrowing = -1d * [decimal]$Case.PaydownShare * $preFinanceOCF
            if (($openingDebtForPeriod + $netBorrowing) -lt 0d) { $netBorrowing = -1d * $openingDebtForPeriod }
        }
        # "No new borrowing" forbids positive borrowing; it does not cancel a repayment.
        if ($NoNewBorrowing -and $netBorrowing -gt 0d) { $netBorrowing = 0d }
        [decimal]$ownerCashFlow = $preFinanceOCF + $netBorrowing
        $debt = $openingDebtForPeriod + $netBorrowing

        [decimal]$ppeDepreciation = $revenue * $PPEDepreciationRatio
        if ($ppeDepreciation -gt $da) { $ppeDepreciation = $da }
        $ppe = $ppe + $capex - $ppeDepreciation
        $intangibles = $intangibles + $otherReinvestment - ($da - $ppeDepreciation)
        [decimal]$netOperatingAssets = $nwc + $ppe + $intangibles + $OpeningOtherNet
        [decimal]$equity = $netOperatingAssets + $ForecastCash - $debt
        [decimal]$balanceCheck = ($netOperatingAssets + $ForecastCash) - ($debt + $equity)
        [decimal]$equityRollCheck = ($equity - $openingEquity) - ($netIncome - $ownerCashFlow)

        $discount = $discount / (1d + $Rate)
        [decimal]$pv = $ownerCashFlow * $discount
        $pv10 += $pv
        $rows += [pscustomobject]@{
            Period=$period; Revenue=$revenue; OperatingIncome=$operatingIncome; OperatingMargin=$operatingMargin
            NetIncome=$netIncome; DA=$da; Capex=$capex; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow; Debt=$debt
            NetOperatingAssets=$netOperatingAssets; Equity=$equity; BalanceCheck=$balanceCheck; Discount=$discount; PV=$pv
            EquityRollCheck=$equityRollCheck
        }
        $nwcOpening = $nwc
        $openingEquity = $equity
    }

    $p10 = $rows[9]
    [decimal]$revenue11 = [decimal]$p10.Revenue * (1d + $TerminalGrowth)
    [decimal]$operatingIncome11 = $revenue11 * [decimal]$p10.OperatingMargin
    [decimal]$nopat11 = $operatingIncome11 * (1d - [decimal]$Case.Tax)
    [decimal]$R = [decimal]$Case.R
    if (-not [bool]$Case.TerminalMoat) { $R = $Rate }
    [decimal]$netInvestment11 = ($TerminalGrowth / $R) * $nopat11
    [decimal]$interest11 = [decimal]$p10.Debt * [decimal]$Case.Interest[9]
    [decimal]$pretax11 = $operatingIncome11 - $interest11
    [decimal]$tax11 = 0d
    if ($pretax11 -gt 0d) { $tax11 = $pretax11 * [decimal]$Case.Tax }
    [decimal]$netIncome11 = $pretax11 - $tax11
    [decimal]$terminalL = $DebtShare
    if ($NoNewBorrowing) { $terminalL = 0d }
    [decimal]$ownerCashFlow11 = $netIncome11 - $netInvestment11 + ($terminalL * $netInvestment11)
    [decimal]$terminalValue = $ownerCashFlow11 / ($Rate - $TerminalGrowth)
    [decimal]$pvTerminal = $terminalValue * [decimal]$p10.Discount
    [decimal]$equityValue = $pv10 + $pvTerminal

    [pscustomobject]@{
        Case=$Case; Rows=$rows; PV10=$pv10; NetInvestment11=$netInvestment11; NOPAT11=$nopat11
        OwnerCashFlow11=$ownerCashFlow11; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        EquityValue=$equityValue; PerShare=($equityValue / $Shares); R=$R
    }
}

# ------------------------------- Checks -------------------------------------
[decimal]$knownDiscount = 100d / 1.10d
if ([decimal]::Round($knownDiscount,6) -ne 90.909091d) { throw 'Known decimal discount check failed.' }

[decimal]$probability = 0d
foreach ($case in $Cases) { $probability += [decimal]$case.Probability }
$probability += 0.01d
if ($probability -ne 1.00d) { throw 'Probabilities do not sum to one.' }

[decimal]$fy25WCCash = Get-WCCashEffect $WorkingCapital.FY2025
[decimal]$fy24WCCash = Get-WCCashEffect $WorkingCapital.FY2024
[decimal]$fy23WCCash = Get-WCCashEffect $WorkingCapital.FY2023
[decimal]$ytd26WCCash = Get-WCCashEffect $WorkingCapital.YTD2026
[decimal]$ytd25WCCash = Get-WCCashEffect $WorkingCapital.YTD2025
[decimal]$ttmWCInvestment = -1d * ($fy25WCCash + $ytd26WCCash - $ytd25WCCash)
[decimal]$ttmNetBorrowing = ($FY2025DebtProceeds - $FY2025DebtRepayments) +
    ($YTD2026DebtProceeds - $YTD2026DebtRepayments) -
    ($YTD2025DebtProceeds - $YTD2025DebtRepayments)
[decimal]$ttmPreFinancingOwnerCashFlow = $TTMNormalizedNetIncome + $TTMDA - $TTMCapex -
    $ttmWCInvestment - $TTMOtherReinvestment
[decimal]$ttmOwnerCashFlow = $ttmPreFinancingOwnerCashFlow + $ttmNetBorrowing

$Output = @()
[decimal]$modelWeighted = 0d
[decimal]$correctedWeighted = 0d
foreach ($case in $Cases) {
    $modelBasis = Invoke-AuditDCF -Case $case -Rate $BaseRate -Shares $ModelShares
    $base = Invoke-AuditDCF -Case $case -Rate $BaseRate -Shares $CorrectedShares
    $minus = Invoke-AuditDCF -Case $case -Rate ($BaseRate - 0.01d) -Shares $CorrectedShares
    $plus = Invoke-AuditDCF -Case $case -Rate ($BaseRate + 0.01d) -Shares $CorrectedShares
    $noBorrow = Invoke-AuditDCF -Case $case -Rate $BaseRate -Shares $CorrectedShares -NoNewBorrowing
    $hold = Invoke-AuditDCF -Case $case -Rate $BaseRate -Shares $CorrectedShares -HoldRequiredRatios

    foreach ($row in $base.Rows) {
        [decimal]$absBalance = [decimal]$row.BalanceCheck
        if ($absBalance -lt 0d) { $absBalance *= -1d }
        [decimal]$absEquityRoll = [decimal]$row.EquityRollCheck
        if ($absEquityRoll -lt 0d) { $absEquityRoll *= -1d }
        if ($absBalance -gt 0.000001d) { throw ('Balance sheet failed for {0} period {1}.' -f $case.Id,$row.Period) }
        if ($absEquityRoll -gt 0.000001d) { throw ('Equity roll failed for {0} period {1}.' -f $case.Id,$row.Period) }
    }
    [decimal]$terminalCheck = ($TerminalGrowth / [decimal]$base.R) * [decimal]$base.NOPAT11
    if ($terminalCheck -ne [decimal]$base.NetInvestment11) { throw ('Terminal reinvestment failed for {0}.' -f $case.Id) }

    $modelWeighted += [decimal]$case.Probability * [decimal]$modelBasis.PerShare
    $correctedWeighted += [decimal]$case.Probability * [decimal]$base.PerShare
    $Output += [pscustomobject]@{
        Id=$case.Id; Name=$case.Name; Probability=$case.Probability
        ModelBasis=$modelBasis.PerShare; CorrectedBase=$base.PerShare
        Minus100=$minus.PerShare; Plus100=$plus.PerShare; NoNewBorrowing=$noBorrow.PerShare; HoldRatios=$hold.PerShare
        EquityValue=$base.EquityValue; PV10=$base.PV10; PVTerminal=$base.PVTerminal
        P10Margin=$base.Rows[9].OperatingMargin; P3Margin=$base.Rows[2].OperatingMargin
        TerminalNetInvestment=$base.NetInvestment11; TerminalNOPAT=$base.NOPAT11
    }
}

Write-Output ('CHECK discount 100 at 10%={0:N9}; probability={1:N2}' -f $knownDiscount,$probability)
Write-Output ('CONSTANTS r={0:P4}; L={1:P4}; openingDebt={2:N3}; modelShares={3:N1}; correctedShares={4:N1}' -f $BaseRate,$DebtShare,$OpeningDebt,$ModelShares,$CorrectedShares)
Write-Output ('WORKING CAPITAL investment FY2025={0:N3}; FY2024={1:N3}; FY2023={2:N3}; TTM={3:N3}' -f (-$fy25WCCash),(-$fy24WCCash),(-$fy23WCCash),$ttmWCInvestment)
Write-Output ('NWC BRACKET September={0:N1} ({1:P2}); December={2:N1} ({3:P2}); normalized opening={4:N2} ({5:P2})' -f $SeptemberReportedNWC,$SeptemberNWCRatioToRunRate,$DecemberReportedNWC,$DecemberNWCRatioToRevenue,$OpeningNWC,-0.20d)
Write-Output ('TTM OWNER CASH FLOW pre-financing={0:N4}; netBorrowing={1:N3}; ownerCashFlow={2:N4}' -f $ttmPreFinancingOwnerCashFlow,$ttmNetBorrowing,$ttmOwnerCashFlow)
Write-Output ('O5 unfloored equity={0:N3}; unfloored/share={1:N2}; floored/share=0.00' -f $O5UnflooredEquity,$O5UnflooredPerShare)
$Output | Format-Table Id,Name,Probability,ModelBasis,CorrectedBase,Minus100,Plus100,NoNewBorrowing,HoldRatios,P3Margin,P10Margin,TerminalNetInvestment -AutoSize | Out-String -Width 400 | Write-Output
Write-Output ('WEIGHTED model basis={0:N6}; corrected={1:N6}; effect={2:N6}' -f $modelWeighted,$correctedWeighted,($correctedWeighted-$modelWeighted))
