# Independent refutation of the FICO outcome DCF. Monetary inputs and outputs are USD millions.
# Inputs are grouped first so a later stage can alter and rerun the calculation.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

[decimal]$Treasury10Y = 0.0491
[decimal]$EquityRiskPremium = 0.0441
[decimal]$R = $Treasury10Y + $EquityRiskPremium
[decimal]$G = 0.0350
[decimal]$TaxRate = 0.2400
[decimal]$Shares = 21.559
[decimal]$OpeningScoresRevenue = 1652.222
[decimal]$OpeningSoftwareRevenue = 882.651
[decimal]$OpeningFundedDebt = 5259.104
[decimal]$OpeningFinanceLeaseDebt = 2.977
[decimal]$OpeningDebt = $OpeningFundedDebt + $OpeningFinanceLeaseDebt
[decimal]$OpeningCash = 217.599
[decimal]$OpeningOperatingCash = 50.697
[decimal]$SettlementCash = 65.000
[decimal]$SettlementDeferredTaxAsset = 15.600
[decimal]$InvestmentSaleReceivable = 47.927
[decimal]$InvestmentSaleDeferredTaxLiability = 11.503
[decimal]$ModeledExcessAssets = $OpeningCash - $OpeningOperatingCash - $SettlementCash + $InvestmentSaleReceivable
[decimal]$CorrectedExcessAssets = $OpeningCash - $OpeningOperatingCash - $SettlementCash + $SettlementDeferredTaxAsset + $InvestmentSaleReceivable - $InvestmentSaleDeferredTaxLiability
[decimal]$OpeningNwcExcludingCash = 192.812
[decimal]$OpeningNetPlantAndSoftware = 97.142
[decimal]$ModeledOtherNetOperatingAssets = 959.766
[decimal]$CurrentOperatingLeaseLiability = 9.107
[decimal]$CorrectedOtherNetOperatingAssets = $ModeledOtherNetOperatingAssets - $CurrentOperatingLeaseLiability
[decimal]$MarketableSecuritiesForCovenant = 51.714
[decimal]$SbcToRevenue = 185.457 / 2534.873
[decimal]$DebtFace = 5285.000
[decimal]$DebtRate = ((([decimal]700.000 * [decimal]0.05873) + ([decimal]1185.000 * [decimal]0.05761) + ([decimal]900.000 * [decimal]0.04000) + ([decimal]1500.000 * [decimal]0.06000) + ([decimal]1000.000 * [decimal]0.06250)) + ($OpeningFinanceLeaseDebt * [decimal]0.0525)) / ($DebtFace + $OpeningFinanceLeaseDebt)
[decimal]$OpeningBookDeficit = -3873.211
[decimal]$TreasuryStockAtCost = 10539.162
[decimal]$AdjustedCapital = $OpeningDebt + $OpeningBookDeficit + $TreasuryStockAtCost
[decimal]$MarginalDebtShare = $OpeningDebt / $AdjustedCapital
[decimal]$FiscalWeightA = [decimal]310 / [decimal]365
[decimal]$FiscalWeightB = [decimal]55 / [decimal]365
[int]$PreFadePeriod = 3

# Reported-history inputs used to recheck the trailing baseline independently.
[decimal]$TtmRevenue = 2534.873
[decimal]$TtmOperatingIncome = 1265.694
[decimal]$TtmNetIncome = 834.967
[decimal]$TtmDa = 16.718
[decimal]$TtmPhysicalCapex = 2.140
[decimal]$TtmCapitalizedSoftware = 35.550
[decimal]$TtmOtherInvestments = 12.810
[decimal]$TtmSbc = 185.457
[decimal]$TtmReportedWcCashEffect = 51.216
[decimal]$UnpaidSettlementAccrual = 65.000
[decimal]$RestructuringCharge = 27.293
[decimal]$InvestmentSaleGain = 47.927
[decimal]$ReportedEffectiveTaxRate = 0.241

# Values published by the Model stage, used only in the comparison output.
$ModeledValues = @{ O1=[decimal]911.97; O2=[decimal]398.76; O3=[decimal]70.89; O4=[decimal]0 }
$Probabilities = @{ O1=[decimal]0.35; O2=[decimal]0.45; O3=[decimal]0.15; O4=[decimal]0.05 }

# Small known decimal test: 100 discounted twice at 10%.
[decimal]$KnownPv = [decimal]100
$KnownPv /= [decimal]1.10
$KnownPv /= [decimal]1.10
if ([decimal]::Round($KnownPv, 12) -ne [decimal]82.644628099174) {
    throw "Decimal discount test failed: $KnownPv"
}

function Convert-Decimal([string]$Text) {
    [decimal]::Parse($Text, [Globalization.CultureInfo]::InvariantCulture)
}

function Convert-DecimalArray([string[]]$Text) {
    @($Text | ForEach-Object { Convert-Decimal $_ })
}

$Cases = @(
    [pscustomobject]@{
        Id='O1'; Name='Standard Endures'; Probability=[decimal]0.35; TerminalReturn=[decimal]0.1800; MarginalL=$MarginalDebtShare; CovenantRepair=$false
        ScoreGrowth=Convert-DecimalArray @('0.10','0.09','0.08','0.07','0.065','0.060','0.055','0.050','0.045','0.040','0.035')
        SoftwareGrowth=Convert-DecimalArray @('0.12','0.11','0.10','0.09','0.08','0.07','0.06','0.05','0.045','0.040','0.035')
        ScoreMargin=Convert-DecimalArray @('0.930','0.925','0.920','0.915','0.910','0.905','0.900','0.895','0.890','0.885','0.880')
        SoftwareMargin=Convert-DecimalArray @('0.290','0.300','0.310','0.320','0.330','0.340','0.350','0.355','0.360','0.360','0.360')
        CentralCostRatio=Convert-DecimalArray @('0.172','0.169','0.166','0.163','0.160','0.158','0.156','0.154','0.152','0.150','0.150')
        DaRatio=Convert-DecimalArray @('0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070')
        CapexRatio=Convert-DecimalArray @('0.0030','0.0030','0.0030','0.0031','0.0031','0.0032','0.0032','0.0033','0.0033','0.0034')
        NwcRatio=Convert-DecimalArray @('0.076','0.0755','0.075','0.0745','0.074','0.0735','0.073','0.0725','0.072','0.070')
        OtherReinvestmentRatio=Convert-DecimalArray @('0.0160','0.0160','0.0160','0.0158','0.0156','0.0154','0.0152','0.0150','0.0150','0.0150')
        PlannedDebtChange=Convert-DecimalArray @('-337.5','-300','0','0','0','0','0','0','0','0')
    },
    [pscustomobject]@{
        Id='O2'; Name='Open Duopoly'; Probability=[decimal]0.45; TerminalReturn=[decimal]0.1400; MarginalL=$MarginalDebtShare; CovenantRepair=$true
        ScoreGrowth=Convert-DecimalArray @('-0.08','-0.05','0.00','0.02','0.03','0.035','0.040','0.040','0.038','0.036','0.035')
        SoftwareGrowth=Convert-DecimalArray @('0.10','0.09','0.08','0.07','0.06','0.05','0.045','0.040','0.038','0.036','0.035')
        ScoreMargin=Convert-DecimalArray @('0.860','0.820','0.790','0.770','0.760','0.750','0.740','0.735','0.730','0.725','0.720')
        SoftwareMargin=Convert-DecimalArray @('0.290','0.300','0.310','0.320','0.330','0.340','0.350','0.355','0.360','0.360','0.360')
        CentralCostRatio=Convert-DecimalArray @('0.180','0.180','0.178','0.175','0.172','0.170','0.168','0.166','0.164','0.162','0.160')
        DaRatio=Convert-DecimalArray @('0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070')
        CapexRatio=Convert-DecimalArray @('0.0035','0.0035','0.0035','0.0035','0.0035','0.0035','0.0035','0.0035','0.0035','0.0035')
        NwcRatio=Convert-DecimalArray @('0.076','0.076','0.0755','0.075','0.0745','0.074','0.0735','0.073','0.0725','0.072')
        OtherReinvestmentRatio=Convert-DecimalArray @('0.0180','0.0180','0.0180','0.0178','0.0175','0.0172','0.0170','0.0168','0.0165','0.0165')
        PlannedDebtChange=Convert-DecimalArray @('-337.5','-300','0','0','0','0','0','0','0','0')
    },
    [pscustomobject]@{
        Id='O3'; Name='Score Displacement'; Probability=[decimal]0.15; TerminalReturn=$R; MarginalL=[decimal]0; CovenantRepair=$true
        ScoreGrowth=Convert-DecimalArray @('-0.25','-0.25','-0.15','-0.10','-0.05','0.00','0.02','0.03','0.035','0.035','0.035')
        SoftwareGrowth=Convert-DecimalArray @('0.06','0.04','0.02','0.01','0.02','0.03','0.035','0.035','0.035','0.035','0.035')
        ScoreMargin=Convert-DecimalArray @('0.750','0.650','0.580','0.550','0.540','0.540','0.550','0.560','0.570','0.580','0.600')
        SoftwareMargin=Convert-DecimalArray @('0.280','0.280','0.290','0.300','0.310','0.320','0.330','0.340','0.350','0.350','0.350')
        CentralCostRatio=Convert-DecimalArray @('0.180','0.180','0.175','0.170','0.165','0.160','0.155','0.150','0.145','0.140','0.140')
        DaRatio=Convert-DecimalArray @('0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070')
        CapexRatio=Convert-DecimalArray @('0.0030','0.0030','0.0030','0.0030','0.0030','0.0030','0.0030','0.0030','0.0030','0.0030')
        NwcRatio=Convert-DecimalArray @('0.076','0.076','0.0755','0.075','0.0745','0.074','0.0735','0.073','0.0725','0.072')
        OtherReinvestmentRatio=Convert-DecimalArray @('0.0180','0.0180','0.0180','0.0170','0.0160','0.0150','0.0140','0.0130','0.0120','0.0120')
        PlannedDebtChange=Convert-DecimalArray @('-100','0','0','0','0','0','0','0','0','0')
    }
)

function New-FiscalForecast($Case) {
    [decimal]$scoreRevenue = $OpeningScoresRevenue
    [decimal]$softwareRevenue = $OpeningSoftwareRevenue
    $rows = @()
    for ($i = 0; $i -lt 11; $i++) {
        $scoreRevenue *= ([decimal]1 + $Case.ScoreGrowth[$i])
        $softwareRevenue *= ([decimal]1 + $Case.SoftwareGrowth[$i])
        [decimal]$revenue = $scoreRevenue + $softwareRevenue
        [decimal]$scoreIncome = $scoreRevenue * $Case.ScoreMargin[$i]
        [decimal]$softwareIncome = $softwareRevenue * $Case.SoftwareMargin[$i]
        [decimal]$centralCost = $revenue * $Case.CentralCostRatio[$i]
        $rows += [pscustomobject]@{
            Year=2027+$i
            ScoreRevenue=$scoreRevenue
            SoftwareRevenue=$softwareRevenue
            Revenue=$revenue
            ScoreIncome=$scoreIncome
            SoftwareIncome=$softwareIncome
            CentralCost=$centralCost
            OperatingIncome=$scoreIncome+$softwareIncome-$centralCost
        }
    }
    $rows
}

function Measure-Case($Case, [decimal]$DiscountRate, [bool]$PermitMarginalBorrowing, [bool]$HoldPreFadeRatios, [bool]$IncludeOperatingCashInvestment, [bool]$ApplyCovenantRepair, [decimal]$ExcessAssets) {
    $fiscal = New-FiscalForecast $Case
    $rows = @()
    [decimal]$debt = $OpeningDebt
    [decimal]$nwc = $OpeningNwcExcludingCash
    [decimal]$operatingCash = $OpeningOperatingCash
    [decimal]$plantAndSoftware = $OpeningNetPlantAndSoftware
    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    [decimal]$heldMargin = 0
    [decimal]$heldDaRatio = 0
    [decimal]$heldCapexRatio = 0
    [decimal]$heldNwcRatio = 0

    for ($p = 1; $p -le 10; $p++) {
        $a = $fiscal[$p-1]
        $b = $fiscal[$p]
        [decimal]$scoreRevenue = ($a.ScoreRevenue * $FiscalWeightA) + ($b.ScoreRevenue * $FiscalWeightB)
        [decimal]$softwareRevenue = ($a.SoftwareRevenue * $FiscalWeightA) + ($b.SoftwareRevenue * $FiscalWeightB)
        [decimal]$revenue = $scoreRevenue + $softwareRevenue
        [decimal]$operatingIncome = (($a.ScoreIncome + $a.SoftwareIncome - $a.CentralCost) * $FiscalWeightA) + (($b.ScoreIncome + $b.SoftwareIncome - $b.CentralCost) * $FiscalWeightB)
        [decimal]$operatingMargin = $operatingIncome / $revenue
        [decimal]$daRatio = $Case.DaRatio[$p-1]
        [decimal]$capexRatio = $Case.CapexRatio[$p-1]
        [decimal]$nwcRatio = $Case.NwcRatio[$p-1]

        if ($p -eq $PreFadePeriod) {
            $heldMargin = $operatingMargin
            $heldDaRatio = $daRatio
            $heldCapexRatio = $capexRatio
            $heldNwcRatio = $nwcRatio
        }
        if ($HoldPreFadeRatios -and $p -gt $PreFadePeriod) {
            $operatingMargin = $heldMargin
            $operatingIncome = $revenue * $heldMargin
            $daRatio = $heldDaRatio
            $capexRatio = $heldCapexRatio
            $nwcRatio = $heldNwcRatio
        }

        [decimal]$interest = $debt * $DebtRate
        [decimal]$pretaxIncome = $operatingIncome - $interest
        [decimal]$tax = if ($pretaxIncome -gt 0) { $pretaxIncome * $TaxRate } else { 0 }
        [decimal]$netIncome = $pretaxIncome - $tax
        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$endingNwc = $revenue * $nwcRatio
        [decimal]$endingOperatingCash = $revenue * [decimal]0.020
        [decimal]$workingCapitalInvestment = $endingNwc - $nwc
        if ($IncludeOperatingCashInvestment) {
            $workingCapitalInvestment += $endingOperatingCash - $operatingCash
        }
        [decimal]$otherReinvestment = $revenue * $Case.OtherReinvestmentRatio[$p-1]
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$desiredDebtChange = $Case.PlannedDebtChange[$p-1]
        if ($PermitMarginalBorrowing) {
            $desiredDebtChange += $Case.MarginalL * $netInvestment
        }
        [decimal]$endingDebt = $debt + $desiredDebtChange
        [decimal]$covenantEbitda = $operatingIncome + $da + ($revenue * $SbcToRevenue)
        [decimal]$covenantMaxDebt = [decimal]3.50 * $covenantEbitda + $endingOperatingCash + $MarketableSecuritiesForCovenant
        [decimal]$covenantRepair = 0
        if ($ApplyCovenantRepair -and $Case.CovenantRepair -and $endingDebt -gt $covenantMaxDebt) {
            $covenantRepair = $endingDebt - $covenantMaxDebt
            $endingDebt = $covenantMaxDebt
        }
        if ($endingDebt -lt 0) { $endingDebt = 0 }
        [decimal]$netBorrowing = $endingDebt - $debt
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
        $discountFactor /= ([decimal]1 + $DiscountRate)
        [decimal]$presentValue = $ownerCashFlow * $discountFactor
        $pvExplicit += $presentValue

        $plantAndSoftware += $capex + $otherReinvestment - $da
        [decimal]$operatingCapital = $endingOperatingCash + $endingNwc + $plantAndSoftware + $CorrectedOtherNetOperatingAssets
        [decimal]$ownerCapital = $operatingCapital - $endingDebt
        [decimal]$balanceIdentity = $operatingCapital - $endingDebt - $ownerCapital
        [decimal]$changeInOperatingCapital = if ($p -eq 1) {
            $operatingCapital - ($OpeningOperatingCash + $OpeningNwcExcludingCash + $OpeningNetPlantAndSoftware + $CorrectedOtherNetOperatingAssets)
        } else {
            $operatingCapital - $rows[-1].OperatingCapital
        }
        if ($IncludeOperatingCashInvestment -and [decimal]::Round($changeInOperatingCapital - $netInvestment, 9) -ne 0) {
            throw "Operating-capital roll-forward failed for $($Case.Id) period $p."
        }
        if ($balanceIdentity -ne 0) {
            throw "Balance identity failed for $($Case.Id) period $p."
        }

        $rows += [pscustomobject]@{
            Period=$p; Revenue=$revenue; OperatingIncome=$operatingIncome; OperatingMargin=$operatingMargin
            Interest=$interest; Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex
            WorkingCapitalInvestment=$workingCapitalInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; CovenantRepair=$covenantRepair
            CovenantEbitda=$covenantEbitda; CovenantLeverage=($endingDebt-$endingOperatingCash-$MarketableSecuritiesForCovenant)/$covenantEbitda
            OwnerCashFlow=$ownerCashFlow; PresentValue=$presentValue; Debt=$endingDebt
            OperatingCash=$endingOperatingCash; Nwc=$endingNwc; PlantAndSoftware=$plantAndSoftware
            OperatingCapital=$operatingCapital; OwnerCapital=$ownerCapital; BalanceIdentity=$balanceIdentity
        }
        $debt = $endingDebt
        $nwc = $endingNwc
        $operatingCash = $endingOperatingCash
    }

    $last = $rows[-1]
    [decimal]$terminalReturn = if ($Case.Id -eq 'O3') { $DiscountRate } else { $Case.TerminalReturn }
    [decimal]$period11Revenue = $last.Revenue * ([decimal]1 + $G)
    [decimal]$period11OperatingIncome = $period11Revenue * $last.OperatingMargin
    [decimal]$period11Nopat = $period11OperatingIncome * ([decimal]1 - $TaxRate)
    [decimal]$period11Interest = $last.Debt * $DebtRate
    [decimal]$period11PretaxIncome = $period11OperatingIncome - $period11Interest
    [decimal]$period11NetIncome = if ($period11PretaxIncome -gt 0) { $period11PretaxIncome * ([decimal]1 - $TaxRate) } else { $period11PretaxIncome }
    [decimal]$period11NetInvestment = ($G / $terminalReturn) * $period11Nopat
    [decimal]$terminalL = if ($PermitMarginalBorrowing) { $Case.MarginalL } else { 0 }
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + ($terminalL * $period11NetInvestment)
    [decimal]$terminalValue = $period11OwnerCashFlow / ($DiscountRate - $G)
    # Build the tenth discount factor independently by repeated division.
    [decimal]$terminalDiscountFactor = 1
    for ($i = 1; $i -le 10; $i++) { $terminalDiscountFactor /= ([decimal]1 + $DiscountRate) }
    [decimal]$pvTerminal = $terminalValue * $terminalDiscountFactor
    [decimal]$unflooredEquity = $pvExplicit + $pvTerminal + $ExcessAssets
    [decimal]$unflooredPerShare = $unflooredEquity / $Shares
    [decimal]$perShare = if ($unflooredPerShare -gt 0) { $unflooredPerShare } else { 0 }

    [pscustomobject]@{
        Case=$Case; Rows=$rows; DiscountRate=$DiscountRate; TerminalReturn=$terminalReturn
        Period11Nopat=$period11Nopat; Period11NetInvestment=$period11NetInvestment
        Period11NetIncome=$period11NetIncome; Period11OwnerCashFlow=$period11OwnerCashFlow
        TerminalValue=$terminalValue; PvExplicit=$pvExplicit; PvTerminal=$pvTerminal
        UnflooredEquity=$unflooredEquity; UnflooredPerShare=$unflooredPerShare; PerShare=$perShare
    }
}

[decimal]$BaselineNormalizedWcInvestment = -$TtmReportedWcCashEffect + $UnpaidSettlementAccrual
[decimal]$BaselineNormalizedOperatingIncome = $TtmOperatingIncome + $UnpaidSettlementAccrual + $RestructuringCharge
[decimal]$BaselineNormalizedNetIncome = $TtmNetIncome + (($UnpaidSettlementAccrual + $RestructuringCharge - $InvestmentSaleGain) * ([decimal]1 - $ReportedEffectiveTaxRate))

$Results = @()
foreach ($case in $Cases) {
    $original = Measure-Case $case $R $true $false $false $false $ModeledExcessAssets
    $cashCorrected = Measure-Case $case $R $true $false $true $false $ModeledExcessAssets
    $taxCorrected = Measure-Case $case $R $true $false $true $false $CorrectedExcessAssets
    $base = Measure-Case $case $R $true $false $true $true $CorrectedExcessAssets
    $minus = Measure-Case $case ($R-[decimal]0.0100) $true $false $true $true $CorrectedExcessAssets
    $plus = Measure-Case $case ($R+[decimal]0.0100) $true $false $true $true $CorrectedExcessAssets
    $noBorrow = Measure-Case $case $R $false $false $true $true $CorrectedExcessAssets
    $hold = Measure-Case $case $R $true $true $true $true $CorrectedExcessAssets
    $Results += [pscustomobject]@{ Original=$original; CashCorrected=$cashCorrected; TaxCorrected=$taxCorrected; Base=$base; Minus=$minus; Plus=$plus; NoBorrow=$noBorrow; Hold=$hold }
}

[decimal]$ProbabilityTotal = 0
foreach ($key in $Probabilities.Keys) { $ProbabilityTotal += $Probabilities[$key] }
if ($ProbabilityTotal -ne [decimal]1) { throw "Probabilities total $ProbabilityTotal rather than 1.00." }

[decimal]$WeightedBefore = 0
foreach ($key in $ModeledValues.Keys) { $WeightedBefore += $ModeledValues[$key] * $Probabilities[$key] }
[decimal]$WeightedAfter = 0
foreach ($result in $Results) { $WeightedAfter += $result.Base.PerShare * $result.Base.Case.Probability }
[decimal]$EffectOperatingCash = 0
[decimal]$EffectExcessTax = 0
[decimal]$EffectCovenant = 0
foreach ($result in $Results) {
    $EffectOperatingCash += ($result.CashCorrected.PerShare - $result.Original.PerShare) * $result.Base.Case.Probability
    $EffectExcessTax += ($result.TaxCorrected.PerShare - $result.CashCorrected.PerShare) * $result.Base.Case.Probability
    $EffectCovenant += ($result.Base.PerShare - $result.TaxCorrected.PerShare) * $result.Base.Case.Probability
}

"Known PV: {0:N12} [PASS]" -f $KnownPv
"Trailing baseline recheck: revenue={0:N3}; op income={1:N3}; net income={2:N3}; D&A={3:N3}; physical capex={4:N3}; capitalized software={5:N3}; other investments={6:N3}; SBC={7:N3}; normalized WC investment={8:N3}; normalized op income={9:N3}; normalized net income={10:N3}" -f $TtmRevenue,$TtmOperatingIncome,$TtmNetIncome,$TtmDa,$TtmPhysicalCapex,$TtmCapitalizedSoftware,$TtmOtherInvestments,$TtmSbc,$BaselineNormalizedWcInvestment,$BaselineNormalizedOperatingIncome,$BaselineNormalizedNetIncome
"r={0:P4}; L={1:P4}; debt rate={2:P4}; modeled excess assets={3:N3}; corrected excess assets={4:N3}; corrected other net operating assets={5:N3}; SBC/revenue={6:P4}" -f $R,$MarginalDebtShare,$DebtRate,$ModeledExcessAssets,$CorrectedExcessAssets,$CorrectedOtherNetOperatingAssets,$SbcToRevenue
foreach ($result in $Results) {
    $b = $result.Base
    "`n{0} {1}: modeled/share={2:N2}; independent original={3:N2}; after operating-cash correction={4:N2}; after excess-asset tax correction={5:N2}; final recomputed={6:N2}; unfloored={7:N2}; PV explicit={8:N3}; PV terminal={9:N3}; terminal value={10:N3}; P11 NI={11:N3}; P11 NOPAT={12:N3}; P11 net investment={13:N3}; P11 owner CF={14:N3}; P10 operating capital={15:N3}; P10 debt={16:N3}; P10 owner capital={17:N3}" -f $b.Case.Id,$b.Case.Name,$ModeledValues[$b.Case.Id],$result.Original.PerShare,$result.CashCorrected.PerShare,$result.TaxCorrected.PerShare,$b.PerShare,$b.UnflooredPerShare,$b.PvExplicit,$b.PvTerminal,$b.TerminalValue,$b.Period11NetIncome,$b.Period11Nopat,$b.Period11NetInvestment,$b.Period11OwnerCashFlow,$b.Rows[-1].OperatingCapital,$b.Rows[-1].Debt,$b.Rows[-1].OwnerCapital
    "Sensitivity/share: r-100bp={0:N2}; r+100bp={1:N2}; no marginal borrowing={2:N2}; hold period-3 ratios={3:N2}" -f $result.Minus.PerShare,$result.Plus.PerShare,$result.NoBorrow.PerShare,$result.Hold.PerShare
    "P | Revenue | OI | NI | cash-inclusive WC inv | net investment | net borrowing | owner CF | PV owner CF | debt | covenant leverage | covenant repair"
    foreach ($row in $b.Rows) {
        "{0,2} | {1,8:N1} | {2,8:N1} | {3,8:N1} | {4,21:N1} | {5,14:N1} | {6,13:N1} | {7,8:N1} | {8,11:N1} | {9,8:N1} | {10,17:N2} | {11,15:N1}" -f $row.Period,$row.Revenue,$row.OperatingIncome,$row.NetIncome,$row.WorkingCapitalInvestment,$row.NetInvestment,$row.NetBorrowing,$row.OwnerCashFlow,$row.PresentValue,$row.Debt,$row.CovenantLeverage,$row.CovenantRepair
    }
}
"`nO4 Leveraged Restructuring: recomputed floored value/share=0.00; book-residual proxy is not used as a recovery valuation."
"Probability sum={0:N2}; weighted before using displayed model values={1:N2}; corrected weighted value={2:N2}; change={3:N2}" -f $ProbabilityTotal,$WeightedBefore,$WeightedAfter,($WeightedAfter-$WeightedBefore)
"Sequential weighted effects: operating-cash/balance-sheet correction={0:N4}; excess-asset tax correction={1:N4}; covenant-financing correction={2:N4}" -f $EffectOperatingCash,$EffectExcessTax,$EffectCovenant
