# FICO Review-stage independent recomputation of the Refute-corrected outcomes.
# Monetary inputs and outputs are USD millions except per-share values.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Core valuation inputs.
[decimal]$Treasury10Y = 0.0491
[decimal]$EquityRiskPremium = 0.0441
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$Growth = 0.0350
[decimal]$TaxRate = 0.2400
[decimal]$Shares = 21.559
[decimal]$FiscalWeightCurrent = [decimal]310 / [decimal]365
[decimal]$FiscalWeightNext = [decimal]55 / [decimal]365

# Opening operating and financing inputs.
[decimal]$OpeningScoresRevenue = 1652.222
[decimal]$OpeningSoftwareRevenue = 882.651
[decimal]$OpeningDebt = 5259.104 + 2.977
[decimal]$OpeningOperatingCash = 50.697
[decimal]$OpeningNwcExcludingCash = 192.812
[decimal]$OpeningNetPlantAndSoftware = 97.142
[decimal]$OpeningOtherNetOperatingAssets = 959.766 - 9.107
[decimal]$MarketableSecuritiesForCovenant = 51.714
[decimal]$SbcToRevenue = 185.457 / 2534.873
[decimal]$DebtFace = 5285.000
[decimal]$FinanceLeaseDebt = 2.977
[decimal]$DebtRate = ((([decimal]700.000 * [decimal]0.05873) + ([decimal]1185.000 * [decimal]0.05761) + ([decimal]900.000 * [decimal]0.04000) + ([decimal]1500.000 * [decimal]0.06000) + ([decimal]1000.000 * [decimal]0.06250)) + ($FinanceLeaseDebt * [decimal]0.0525)) / ($DebtFace + $FinanceLeaseDebt)
[decimal]$OpeningBookDeficit = -3873.211
[decimal]$TreasuryStockAtCost = 10539.162
[decimal]$MarginalDebtShare = $OpeningDebt / ($OpeningDebt + $OpeningBookDeficit + $TreasuryStockAtCost)

# R2 excess-asset inputs.
[decimal]$OpeningCash = 217.599
[decimal]$SettlementCash = 65.000
[decimal]$SettlementDeferredTaxAsset = 15.600
[decimal]$InvestmentSaleReceivable = 47.927
[decimal]$InvestmentSaleDeferredTaxLiability = 11.503
[decimal]$UncorrectedExcessAssets = $OpeningCash - $OpeningOperatingCash - $SettlementCash + $InvestmentSaleReceivable
[decimal]$CorrectedExcessAssets = $UncorrectedExcessAssets + $SettlementDeferredTaxAsset - $InvestmentSaleDeferredTaxLiability

# Published table and change-log inputs to be checked.
$Published = @(
    [pscustomobject]@{ Id='O1'; Name='Standard Endures'; Probability=[decimal]0.35; FairValue=[decimal]910.92 },
    [pscustomobject]@{ Id='O2'; Name='Open Duopoly'; Probability=[decimal]0.45; FairValue=[decimal]394.91 },
    [pscustomobject]@{ Id='O3'; Name='Score Displacement'; Probability=[decimal]0.15; FairValue=[decimal]18.91 },
    [pscustomobject]@{ Id='O4'; Name='Leveraged Restructuring'; Probability=[decimal]0.05; FairValue=[decimal]0.00 }
)

# Small known decimal check using a repeatedly multiplied denominator.
[decimal]$KnownDenominator = 1
$KnownDenominator *= [decimal]1.10
$KnownDenominator *= [decimal]1.10
[decimal]$KnownPv = [decimal]100 / $KnownDenominator
if ([decimal]::Round($KnownPv, 12) -ne [decimal]82.644628099174) {
    throw "Decimal discount test failed: $KnownPv"
}

function D([string]$Text) {
    [decimal]::Parse($Text, [Globalization.CultureInfo]::InvariantCulture)
}

function DA([string[]]$Text) {
    @($Text | ForEach-Object { D $_ })
}

$Cases = @(
    [pscustomobject]@{
        Id='O1'; Name='Standard Endures'; Probability=[decimal]0.35; TerminalReturn=[decimal]0.1800; MarginalL=$MarginalDebtShare; CovenantRepair=$false
        ScoreGrowth=DA @('0.10','0.09','0.08','0.07','0.065','0.060','0.055','0.050','0.045','0.040','0.035')
        SoftwareGrowth=DA @('0.12','0.11','0.10','0.09','0.08','0.07','0.06','0.05','0.045','0.040','0.035')
        ScoreMargin=DA @('0.930','0.925','0.920','0.915','0.910','0.905','0.900','0.895','0.890','0.885','0.880')
        SoftwareMargin=DA @('0.290','0.300','0.310','0.320','0.330','0.340','0.350','0.355','0.360','0.360','0.360')
        CentralCostRatio=DA @('0.172','0.169','0.166','0.163','0.160','0.158','0.156','0.154','0.152','0.150','0.150')
        DaRatio=DA @('0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070')
        CapexRatio=DA @('0.0030','0.0030','0.0030','0.0031','0.0031','0.0032','0.0032','0.0033','0.0033','0.0034')
        NwcRatio=DA @('0.076','0.0755','0.075','0.0745','0.074','0.0735','0.073','0.0725','0.072','0.070')
        OtherRatio=DA @('0.0160','0.0160','0.0160','0.0158','0.0156','0.0154','0.0152','0.0150','0.0150','0.0150')
        PlannedDebtChange=DA @('-337.5','-300','0','0','0','0','0','0','0','0')
    },
    [pscustomobject]@{
        Id='O2'; Name='Open Duopoly'; Probability=[decimal]0.45; TerminalReturn=[decimal]0.1400; MarginalL=$MarginalDebtShare; CovenantRepair=$true
        ScoreGrowth=DA @('-0.08','-0.05','0.00','0.02','0.03','0.035','0.040','0.040','0.038','0.036','0.035')
        SoftwareGrowth=DA @('0.10','0.09','0.08','0.07','0.06','0.05','0.045','0.040','0.038','0.036','0.035')
        ScoreMargin=DA @('0.860','0.820','0.790','0.770','0.760','0.750','0.740','0.735','0.730','0.725','0.720')
        SoftwareMargin=DA @('0.290','0.300','0.310','0.320','0.330','0.340','0.350','0.355','0.360','0.360','0.360')
        CentralCostRatio=DA @('0.180','0.180','0.178','0.175','0.172','0.170','0.168','0.166','0.164','0.162','0.160')
        DaRatio=DA @('0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070')
        CapexRatio=DA @('0.0035','0.0035','0.0035','0.0035','0.0035','0.0035','0.0035','0.0035','0.0035','0.0035')
        NwcRatio=DA @('0.076','0.076','0.0755','0.075','0.0745','0.074','0.0735','0.073','0.0725','0.072')
        OtherRatio=DA @('0.0180','0.0180','0.0180','0.0178','0.0175','0.0172','0.0170','0.0168','0.0165','0.0165')
        PlannedDebtChange=DA @('-337.5','-300','0','0','0','0','0','0','0','0')
    },
    [pscustomobject]@{
        Id='O3'; Name='Score Displacement'; Probability=[decimal]0.15; TerminalReturn=$DiscountRate; MarginalL=[decimal]0; CovenantRepair=$true
        ScoreGrowth=DA @('-0.25','-0.25','-0.15','-0.10','-0.05','0.00','0.02','0.03','0.035','0.035','0.035')
        SoftwareGrowth=DA @('0.06','0.04','0.02','0.01','0.02','0.03','0.035','0.035','0.035','0.035','0.035')
        ScoreMargin=DA @('0.750','0.650','0.580','0.550','0.540','0.540','0.550','0.560','0.570','0.580','0.600')
        SoftwareMargin=DA @('0.280','0.280','0.290','0.300','0.310','0.320','0.330','0.340','0.350','0.350','0.350')
        CentralCostRatio=DA @('0.180','0.180','0.175','0.170','0.165','0.160','0.155','0.150','0.145','0.140','0.140')
        DaRatio=DA @('0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070','0.0070')
        CapexRatio=DA @('0.0030','0.0030','0.0030','0.0030','0.0030','0.0030','0.0030','0.0030','0.0030','0.0030')
        NwcRatio=DA @('0.076','0.076','0.0755','0.075','0.0745','0.074','0.0735','0.073','0.0725','0.072')
        OtherRatio=DA @('0.0180','0.0180','0.0180','0.0170','0.0160','0.0150','0.0140','0.0130','0.0120','0.0120')
        PlannedDebtChange=DA @('-100','0','0','0','0','0','0','0','0','0')
    }
)

function New-FiscalRows($Case) {
    [decimal]$scores = $OpeningScoresRevenue
    [decimal]$software = $OpeningSoftwareRevenue
    $rows = @()
    for ($i = 0; $i -lt 11; $i++) {
        $scores *= [decimal]1 + $Case.ScoreGrowth[$i]
        $software *= [decimal]1 + $Case.SoftwareGrowth[$i]
        [decimal]$revenue = $scores + $software
        [decimal]$operatingIncome = ($scores * $Case.ScoreMargin[$i]) + ($software * $Case.SoftwareMargin[$i]) - ($revenue * $Case.CentralCostRatio[$i])
        $rows += [pscustomobject]@{ Scores=$scores; Software=$software; Revenue=$revenue; OperatingIncome=$operatingIncome }
    }
    $rows
}

function Measure-Independent($Case, [bool]$IncludeOperatingCash, [bool]$UseCorrectedExcessAssets, [bool]$ApplyCovenantRepair) {
    $fiscal = New-FiscalRows $Case
    [decimal]$debt = $OpeningDebt
    [decimal]$nwc = $OpeningNwcExcludingCash
    [decimal]$operatingCash = $OpeningOperatingCash
    [decimal]$plantAndSoftware = $OpeningNetPlantAndSoftware
    [decimal]$discountDenominator = 1
    [decimal]$pvExplicit = 0
    $rows = @()

    for ($p = 1; $p -le 10; $p++) {
        $current = $fiscal[$p - 1]
        $next = $fiscal[$p]
        [decimal]$revenue = ($current.Revenue * $FiscalWeightCurrent) + ($next.Revenue * $FiscalWeightNext)
        [decimal]$operatingIncome = ($current.OperatingIncome * $FiscalWeightCurrent) + ($next.OperatingIncome * $FiscalWeightNext)
        [decimal]$interest = $debt * $DebtRate
        [decimal]$pretax = $operatingIncome - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $TaxRate } else { 0 }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $Case.DaRatio[$p - 1]
        [decimal]$capex = $revenue * $Case.CapexRatio[$p - 1]
        [decimal]$endingNwc = $revenue * $Case.NwcRatio[$p - 1]
        [decimal]$endingOperatingCash = $revenue * [decimal]0.020
        [decimal]$wcInvestment = $endingNwc - $nwc
        if ($IncludeOperatingCash) { $wcInvestment += $endingOperatingCash - $operatingCash }
        [decimal]$otherInvestment = $revenue * $Case.OtherRatio[$p - 1]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherInvestment

        [decimal]$endingDebt = $debt + $Case.PlannedDebtChange[$p - 1] + ($Case.MarginalL * $netInvestment)
        [decimal]$covenantEbitda = $operatingIncome + $da + ($revenue * $SbcToRevenue)
        [decimal]$maxDebt = ([decimal]3.50 * $covenantEbitda) + $endingOperatingCash + $MarketableSecuritiesForCovenant
        [decimal]$repair = 0
        if ($ApplyCovenantRepair -and $Case.CovenantRepair -and $endingDebt -gt $maxDebt) {
            $repair = $endingDebt - $maxDebt
            $endingDebt = $maxDebt
        }
        if ($endingDebt -lt 0) { $endingDebt = 0 }
        [decimal]$netBorrowing = $endingDebt - $debt
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $wcInvestment - $otherInvestment + $netBorrowing
        $discountDenominator *= [decimal]1 + $DiscountRate
        [decimal]$pv = $ownerCashFlow / $discountDenominator
        $pvExplicit += $pv

        $plantAndSoftware += $capex + $otherInvestment - $da
        [decimal]$operatingCapital = $endingOperatingCash + $endingNwc + $plantAndSoftware + $OpeningOtherNetOperatingAssets
        [decimal]$previousOperatingCapital = if ($p -eq 1) {
            $OpeningOperatingCash + $OpeningNwcExcludingCash + $OpeningNetPlantAndSoftware + $OpeningOtherNetOperatingAssets
        } else { $rows[-1].OperatingCapital }
        if ($IncludeOperatingCash -and [decimal]::Round(($operatingCapital - $previousOperatingCapital) - $netInvestment, 9) -ne 0) {
            throw "Operating-balance-sheet check failed for $($Case.Id) P$p."
        }

        $rows += [pscustomobject]@{
            Period=$p; Revenue=$revenue; OperatingIncome=$operatingIncome; NetIncome=$netIncome
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow
            PresentValue=$pv; Debt=$endingDebt; CovenantRepair=$repair; OperatingCapital=$operatingCapital
            OperatingMargin=$operatingIncome/$revenue
        }
        $debt = $endingDebt
        $nwc = $endingNwc
        $operatingCash = $endingOperatingCash
    }

    $last = $rows[-1]
    [decimal]$p11Revenue = $last.Revenue * ([decimal]1 + $Growth)
    [decimal]$p11OperatingIncome = $p11Revenue * $last.OperatingMargin
    [decimal]$p11Nopat = $p11OperatingIncome * ([decimal]1 - $TaxRate)
    [decimal]$p11Pretax = $p11OperatingIncome - ($last.Debt * $DebtRate)
    [decimal]$p11NetIncome = if ($p11Pretax -gt 0) { $p11Pretax * ([decimal]1 - $TaxRate) } else { $p11Pretax }
    [decimal]$p11NetInvestment = ($Growth / $Case.TerminalReturn) * $p11Nopat
    [decimal]$p11OwnerCashFlow = $p11NetIncome - $p11NetInvestment + ($Case.MarginalL * $p11NetInvestment)
    [decimal]$terminalValue = $p11OwnerCashFlow / ($DiscountRate - $Growth)
    [decimal]$pvTerminal = $terminalValue / $discountDenominator
    [decimal]$excessAssets = if ($UseCorrectedExcessAssets) { $CorrectedExcessAssets } else { $UncorrectedExcessAssets }
    [decimal]$equity = $pvExplicit + $pvTerminal + $excessAssets
    [decimal]$unfloored = $equity / $Shares
    [decimal]$perShare = if ($unfloored -gt 0) { $unfloored } else { 0 }

    [pscustomobject]@{
        Case=$Case; Rows=$rows; PvExplicit=$pvExplicit; P11Nopat=$p11Nopat
        P11NetInvestment=$p11NetInvestment; P11OwnerCashFlow=$p11OwnerCashFlow
        TerminalValue=$terminalValue; PvTerminal=$pvTerminal; Equity=$equity
        UnflooredPerShare=$unfloored; PerShare=$perShare
    }
}

$Review = @()
foreach ($case in $Cases) {
    $original = Measure-Independent $case $false $false $false
    $r1 = Measure-Independent $case $true $false $false
    $r2 = Measure-Independent $case $true $true $false
    $final = Measure-Independent $case $true $true $true
    $Review += [pscustomobject]@{ Original=$original; R1=$r1; R2=$r2; Final=$final }
}

# Outcome-table integrity checks.
[decimal]$probabilityTotal = 0
[decimal]$printedWeighted = 0
foreach ($row in $Published) {
    if ([string]::IsNullOrWhiteSpace($row.Id) -or [string]::IsNullOrWhiteSpace($row.Name)) { throw 'Missing outcome ID or name.' }
    if (($row.Probability % [decimal]0.05) -ne 0) { throw "Probability step failed for $($row.Id)." }
    $probabilityTotal += $row.Probability
    $printedWeighted += $row.Probability * $row.FairValue
}
[decimal]$probabilityDifference = $probabilityTotal - [decimal]1
if ($probabilityDifference -lt 0) { $probabilityDifference = -$probabilityDifference }
if ($probabilityDifference -gt [decimal]0.000000001) { throw "Probability sum failed: $probabilityTotal" }
if ([decimal]::Round($printedWeighted, 2) -ne [decimal]499.37) { throw "Printed weighted value failed: $printedWeighted" }

# Independent values must reproduce the published outcome values to the cent.
foreach ($result in $Review) {
    $publishedRow = $Published | Where-Object { $_.Id -eq $result.Final.Case.Id }
    if ([decimal]::Round($result.Final.PerShare, 2) -ne $publishedRow.FairValue) {
        throw "Value mismatch for $($result.Final.Case.Id): $($result.Final.PerShare) vs $($publishedRow.FairValue)"
    }
}

# Verify the published JSON shape and values by parsing it.
$ExpectedJson = '[{"name":"Standard Endures","probability":0.35,"fair_value":910.92},{"name":"Open Duopoly","probability":0.45,"fair_value":394.91},{"name":"Score Displacement","probability":0.15,"fair_value":18.91},{"name":"Leveraged Restructuring","probability":0.05,"fair_value":0.00}]'
$ParsedJson = $ExpectedJson | ConvertFrom-Json
if ($ParsedJson.Count -ne 4) { throw 'JSON outcome count failed.' }
for ($i = 0; $i -lt $ParsedJson.Count; $i++) {
    $properties = @($ParsedJson[$i].PSObject.Properties.Name)
    if ($properties.Count -ne 3 -or $properties[0] -ne 'name' -or $properties[1] -ne 'probability' -or $properties[2] -ne 'fair_value') {
        throw "JSON shape failed at index $i."
    }
    if ($ParsedJson[$i].name -ne $Published[$i].Name -or [decimal]$ParsedJson[$i].probability -ne $Published[$i].Probability -or [decimal]$ParsedJson[$i].fair_value -ne $Published[$i].FairValue) {
        throw "JSON/table mismatch at index $i."
    }
}

# Applied-finding effects and displayed change-log checkpoints.
[decimal]$effectR1 = 0
[decimal]$effectR2 = 0
[decimal]$effectR3 = 0
foreach ($result in $Review) {
    $p = $result.Final.Case.Probability
    $effectR1 += ($result.R1.PerShare - $result.Original.PerShare) * $p
    $effectR2 += ($result.R2.PerShare - $result.R1.PerShare) * $p
    $effectR3 += ($result.Final.PerShare - $result.R2.PerShare) * $p
}

"Known PV: {0:N12} [PASS]" -f $KnownPv
"Probability total={0:N12}; printed weighted exact={1:N6}; printed weighted rounded={2:N2}; JSON=[PASS]" -f $probabilityTotal,$printedWeighted,([decimal]::Round($printedWeighted,2))
"R2 excess assets: before={0:N3}; after={1:N3}; increase={2:N3}" -f $UncorrectedExcessAssets,$CorrectedExcessAssets,($CorrectedExcessAssets-$UncorrectedExcessAssets)
foreach ($result in $Review) {
    $f = $result.Final
    "{0} {1}: original={2:N6}; R1={3:N6}; R2={4:N6}; final={5:N6}; displayed={6:N2}; PV explicit={7:N6}; terminal={8:N6}; PV terminal={9:N6}; P11 NOPAT={10:N6}; P11 investment={11:N6}; P11 owner CF={12:N6}; P10 debt={13:N6}" -f $f.Case.Id,$f.Case.Name,$result.Original.PerShare,$result.R1.PerShare,$result.R2.PerShare,$f.PerShare,([decimal]::Round($f.PerShare,2)),$f.PvExplicit,$f.TerminalValue,$f.PvTerminal,$f.P11Nopat,$f.P11NetInvestment,$f.P11OwnerCashFlow,$f.Rows[-1].Debt
}
"Weighted effects: R1={0:N6} (display {1:N2}); R2={2:N6} (display +{3:N2}); R3={4:N6} (display {5:N2}); R4=0.00; C1=0.00" -f $effectR1,([decimal]::Round($effectR1,2)),$effectR2,([decimal]::Round($effectR2,2)),$effectR3,([decimal]::Round($effectR3,2))
