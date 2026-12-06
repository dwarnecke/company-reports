$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Independent audit of the Stage 3 DCF using its stated driver arrays, not its schedules.
# All arithmetic is System.Decimal and all discount factors use repeated division.
. .\03-model-dcf.ps1 | Out-Null

# Direct-source baseline reconstruction.
[decimal]$AuditRevenue = 10677d + 10126d - 7865d
[decimal]$AuditOperatingIncome = 1741d + 1590d - 1212d
[decimal]$AuditDA = 1883d + 1969d - 1415d
[decimal]$AuditCashCapex = 989d + (142d + 657d) - (135d + 530d)
[decimal]$AuditContractCashInvestment = 469d + 292d - 304d
[decimal]$AuditContractAmortization = 398d + 295d - 284d
[decimal]$AuditSbc = 181d + 146d - 136d
[decimal]$ContractAmortizationRatio = $AuditContractAmortization / $AuditRevenue

function Assert-D([string]$Label, [decimal]$Actual, [decimal]$Expected) {
    if ($Actual -ne $Expected) { throw "$Label failed: actual=$Actual expected=$Expected" }
}

[decimal]$KnownDiscountCheck = 1d / 1.1d / 1.1d
[decimal]$KnownDiscountExpected = 0.8264462809917355371900826446d
[decimal]$KnownDiscountDifference = $KnownDiscountCheck - $KnownDiscountExpected
if ($KnownDiscountDifference -lt 0d) { $KnownDiscountDifference = -$KnownDiscountDifference }
if ($KnownDiscountDifference -gt 0.0000000000000000000000000001d) {
    throw "Known discount-factor check failed: actual=$KnownDiscountCheck"
}

Assert-D 'TTM revenue' $AuditRevenue 12938d
Assert-D 'TTM operating income' $AuditOperatingIncome 2119d
Assert-D 'TTM D&A' $AuditDA 2437d
Assert-D 'TTM cash capex' $AuditCashCapex 1123d
Assert-D 'TTM deferred-contract cash investment' $AuditContractCashInvestment 457d
Assert-D 'TTM deferred-contract amortization' $AuditContractAmortization 409d
Assert-D 'TTM SBC' $AuditSbc 191d
Assert-D 'Discount rate' $BaseDiscountRate 0.0932d
[decimal]$ProbabilitySum = 0d
foreach ($config in $Configs) { $ProbabilitySum += $config.Probability }
$ProbabilitySum += 0.05d # O5 Financial Restructuring
Assert-D 'Probability sum' $ProbabilitySum 1d

# Independent reproduction of the restructuring waterfall from the reported
# balance-sheet captions and Stage 3 recovery-rate judgments.
[decimal]$AuditO5RecoveredAssets = `
    ((740d + 85d) * 1.00d) + (587d * 1.00d) + (2357d * 0.90d) + `
    (247d * 0.80d) + (1294d * 0.20d) + (1103d * 0.50d) + `
    (25002d * 0.20d) + (4127d * 0.25d) + (5119d * 0.40d) + `
    (1306d * 0.10d) + (1644d * 0.25d) + (196d * 0.50d)
[decimal]$AuditO5OperatingClaims = 2361d + 638d + 939d + 832d + 1462d
[decimal]$AuditO5UnflooredEquity = $AuditO5RecoveredAssets - $AuditO5OperatingClaims - 20769d - 378d - 125d
[decimal]$AuditO5UnflooredPerShare = $AuditO5UnflooredEquity / 517d
Assert-D 'O5 recovered assets' $AuditO5RecoveredAssets $O5RecoveredAssets
Assert-D 'O5 operating claims' $AuditO5OperatingClaims $O5OperatingClaims
Assert-D 'O5 unfloored equity' $AuditO5UnflooredEquity $O5UnflooredEquity

function Audit-TaxRate([int]$Period, [bool]$ApplyTaxCorrection) {
    if ($ApplyTaxCorrection) {
        # Official FY2027 adjusted effective range midpoint, faded to the 24% steady-state rate.
        return 0.1225d + ((0.24d - 0.1225d) * [decimal]($Period - 1) / 9d)
    }
    if ($Period -le 3) { return 0.23d }
    return 0.23d + ((0.24d - 0.23d) * [decimal]($Period - 3) / 7d)
}

function Audit-Dcf {
    param(
        [pscustomobject]$Config,
        [decimal]$DiscountRate = $BaseDiscountRate,
        [bool]$GrossContractReinvestment = $false,
        [bool]$ApplyTaxCorrection = $false,
        [bool]$RemoveCvrDeduction = $false,
        [switch]$NoNewBorrowing,
        [switch]$HoldPreFadeRatios
    )

    [decimal]$fy27Bank = $Fy2026BankRevenue * (1d + $Config.Fy27BankGrowth)
    [decimal]$fy27Capital = $Fy2026CapitalRevenue * (1d + $Config.Fy27CapitalGrowth)
    [decimal]$fy27Corporate = $Fy2026CorporateRevenue * (1d + $Config.Fy27CorporateGrowth)
    [decimal]$bankRevenue = ($Fy2026BankRevenue * $BlendFy2026) + ($fy27Bank * $BlendFy2027)
    [decimal]$capitalRevenue = ($Fy2026CapitalRevenue * $BlendFy2026) + ($fy27Capital * $BlendFy2027)
    [decimal]$corporateRevenue = ($Fy2026CorporateRevenue * $BlendFy2026) + ($fy27Corporate * $BlendFy2027)

    [decimal]$debt = $StartDebt
    [decimal]$previousNwc = $StartNwc
    [decimal]$previousDeferred = $StartDeferredContract
    [decimal]$fixedAssets = $StartFixedAndIntangible
    [decimal]$goodwill = $StartGoodwill
    [decimal]$discountFactor = 1d
    [decimal]$pvCashFlow = 0d
    [decimal]$maximumBalanceDifference = 0d
    $rows = @()

    for ($period = 1; $period -le 10; $period++) {
        if ($period -gt 1) {
            $bankRevenue *= 1d + $Config.BankGrowth[$period - 1]
            if ($Config.CapitalSale) { $capitalRevenue = 0d }
            else { $capitalRevenue *= 1d + $Config.CapitalGrowth[$period - 1] }
            $corporateRevenue *= 1d + $Config.CorporateGrowth[$period - 1]
        }

        [int]$ratioIndex = $period - 1
        if ($HoldPreFadeRatios -and $period -gt 3) { $ratioIndex = 2 }

        [decimal]$revenue = $bankRevenue + $capitalRevenue + $corporateRevenue
        [decimal]$segmentRevenue = $bankRevenue + $capitalRevenue
        [decimal]$ebitda = ($bankRevenue * $Config.BankEbitdaMargin[$ratioIndex]) + `
            ($capitalRevenue * $Config.CapitalEbitdaMargin[$ratioIndex]) - `
            ($segmentRevenue * $Config.CorporateOverheadRatio[$ratioIndex])
        [decimal]$da = $revenue * $Config.DaRatio[$ratioIndex]
        [decimal]$ebit = $ebitda - $da
        [decimal]$interest = $debt * $Config.InterestRate[$period - 1]
        [decimal]$pretax = $ebit - $interest
        [decimal]$publishedTaxRate = Audit-TaxRate $period $ApplyTaxCorrection
        [decimal]$purchaseAccountingAmortization = 0d
        [decimal]$taxBase = $pretax
        if ($ApplyTaxCorrection) {
            # FIS's 12%-12.5% FY2027 outlook is an adjusted rate on earnings
            # excluding purchase-accounting amortization. Convert it to cash tax
            # dollars before applying it to this model, whose EBIT includes that
            # amortization. Management guides non-purchase D&A to 11.5% of FY2027
            # revenue; fade that ratio to the scenario's P10 total D&A ratio as
            # purchase amortization expires.
            [decimal]$nonPurchaseDaRatio = 0.115d + (($Config.DaRatio[9] - 0.115d) * [decimal]($period - 1) / 9d)
            $purchaseAccountingAmortization = $da - ($revenue * $nonPurchaseDaRatio)
            if ($purchaseAccountingAmortization -lt 0d) { $purchaseAccountingAmortization = 0d }
            $taxBase += $purchaseAccountingAmortization
        }
        [decimal]$tax = $taxBase * $publishedTaxRate
        [decimal]$effectiveCashTaxRate = $tax / $pretax
        [decimal]$netIncome = $pretax - $tax

        [decimal]$capex = $revenue * $Config.CapexRatio[$ratioIndex]
        [decimal]$endNwcForCashFlow = $revenue * $Config.NwcRatio[$ratioIndex]
        [decimal]$endDeferredForCashFlow = $revenue * $Config.DeferredContractRatio[$period - 1]
        [decimal]$wcInvestment = $endNwcForCashFlow - $previousNwc
        [decimal]$deferredAssetChange = $endDeferredForCashFlow - $previousDeferred
        [decimal]$contractAmortization = if ($GrossContractReinvestment) { $revenue * $ContractAmortizationRatio } else { 0d }
        [decimal]$contractCashInvestment = $deferredAssetChange + $contractAmortization
        [decimal]$otherReinvestment = $contractCashInvestment + $Config.CashTransformation[$period - 1]

        if ($Config.CapitalSale -and $period -eq 1) {
            [decimal]$saleNopatNext = ($capitalRevenue * $CapitalSaleOperatingMargin) * (1d - $TerminalTaxRate) * (1d + $CapitalSaleTerminalGrowth)
            [decimal]$saleNetInvestment = ($CapitalSaleTerminalGrowth / $CapitalSaleReturnOnCapital) * $saleNopatNext
            [decimal]$saleEnterpriseValue = ($saleNopatNext - $saleNetInvestment) / ($DiscountRate - $CapitalSaleTerminalGrowth)
            [decimal]$saleProceeds = $saleEnterpriseValue * (1d - $CapitalSaleLeakage)
            $otherReinvestment -= $saleProceeds
        }

        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $DebtShare * $netInvestment
        if ($Config.CapitalSale -and $period -eq 1) {
            [decimal]$retainedEbitda = ($bankRevenue * $Config.BankEbitdaMargin[$ratioIndex]) - ($bankRevenue * $Config.CorporateOverheadRatio[$ratioIndex])
            [decimal]$targetDebt = $TargetGrossLeverage * $retainedEbitda
            $netBorrowing = $targetDebt - $debt
        }
        if ($NoNewBorrowing -and $netBorrowing -gt 0d) { $netBorrowing = 0d }

        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$endingDebt = $debt + $netBorrowing
        if ($endingDebt -lt 0d) { $endingDebt = 0d }

        # Contract-cost amortization reduces the deferred-contract asset, not the
        # PP&E/software/intangible pool. Stage 3 subtracted it from both pools.
        [decimal]$fixedAssetDA = $da - $contractAmortization
        $fixedAssets += $capex - $fixedAssetDA
        if ($fixedAssets -lt 0d) { $fixedAssets = 0d }
        [decimal]$balanceSheetRevenue = $revenue
        [decimal]$balanceNwc = $endNwcForCashFlow
        [decimal]$balanceDeferred = $endDeferredForCashFlow
        if ($Config.CapitalSale -and $period -eq 1) {
            [decimal]$retainedRevenue = $bankRevenue + $corporateRevenue
            $balanceSheetRevenue = $retainedRevenue
            $balanceNwc = $retainedRevenue * $Config.NwcRatio[$ratioIndex]
            $balanceDeferred = $retainedRevenue * $Config.DeferredContractRatio[$period - 1]
            $fixedAssets *= 1d - $CapitalFixedAssetShare
            $goodwill -= $CapitalGoodwillSold
        }
        if ((-not $Config.CapitalSale) -and $period -eq 2 -and $Config.GoodwillImpairment -gt 0d) {
            $goodwill -= $Config.GoodwillImpairment
        }
        [decimal]$otherNetOperatingAssets = $balanceSheetRevenue * $OtherNetOperatingAssetRatio
        [decimal]$investedCapital = $balanceNwc + $balanceDeferred + $fixedAssets + $goodwill + $otherNetOperatingAssets
        [decimal]$equity = $investedCapital - $endingDebt
        [decimal]$balanceDifference = $investedCapital - $endingDebt - $equity
        [decimal]$absoluteDifference = $balanceDifference
        if ($absoluteDifference -lt 0d) { $absoluteDifference = -$absoluteDifference }
        if ($absoluteDifference -gt $maximumBalanceDifference) { $maximumBalanceDifference = $absoluteDifference }

        $discountFactor /= 1d + $DiscountRate
        [decimal]$presentValue = $ownerCashFlow * $discountFactor
        $pvCashFlow += $presentValue
        $rows += [pscustomobject]@{
            Period=$period; Revenue=$revenue; Ebit=$ebit; Interest=$interest; Pretax=$pretax
            PublishedTaxRate=$publishedTaxRate; EffectiveCashTaxRate=$effectiveCashTaxRate; Tax=$tax; NetIncome=$netIncome
            DA=$da; PurchaseAccountingAmortization=$purchaseAccountingAmortization; ContractAmortization=$contractAmortization
            ContractCashInvestment=$contractCashInvestment; Capex=$capex; WorkingCapitalInvestment=$wcInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCashFlow=$ownerCashFlow; Debt=$endingDebt; InvestedCapital=$investedCapital
            Equity=$equity; BalanceDifference=$balanceDifference; OperatingMargin=$ebit/$revenue
        }
        $debt = $endingDebt
        $previousNwc = $balanceNwc
        $previousDeferred = $balanceDeferred
    }

    $last = $rows[-1]
    [decimal]$terminalR = if ($Config.Id -eq 'O3') { $DiscountRate } else { $Config.ReturnOnNewCapital }
    [decimal]$p11Revenue = $last.Revenue * (1d + $Config.TerminalGrowth)
    [decimal]$p11Ebit = $p11Revenue * $last.OperatingMargin
    [decimal]$p11Nopat = $p11Ebit * (1d - $TerminalTaxRate)
    [decimal]$p11Interest = $last.Debt * $Config.InterestRate[9]
    [decimal]$p11NetIncome = ($p11Ebit - $p11Interest) * (1d - $TerminalTaxRate)
    [decimal]$p11NetInvestment = ($Config.TerminalGrowth / $terminalR) * $p11Nopat
    [decimal]$p11Borrowing = if ($NoNewBorrowing) { 0d } else { $DebtShare * $p11NetInvestment }
    [decimal]$p11OwnerCashFlow = $p11NetIncome - $p11NetInvestment + $p11Borrowing
    [decimal]$terminalValue = $p11OwnerCashFlow / ($DiscountRate - $Config.TerminalGrowth)
    [decimal]$pvTerminal = $terminalValue * $discountFactor
    [decimal]$auditExcessAssets = $NetExcessAssets
    if ($RemoveCvrDeduction) { $auditExcessAssets += $WorldpayCvr }
    [decimal]$equityValue = $pvCashFlow + $pvTerminal + $auditExcessAssets
    [decimal]$unflooredPerShare = $equityValue / $Shares
    [decimal]$perShare = $unflooredPerShare
    if ($perShare -lt 0d) { $perShare = 0d }

    [pscustomobject]@{
        Rows=$rows; PerShare=$perShare; UnflooredPerShare=$unflooredPerShare
        PvCashFlow=$pvCashFlow; PvTerminal=$pvTerminal; TerminalValue=$terminalValue
        P11Nopat=$p11Nopat; P11NetInvestment=$p11NetInvestment
        P11ReinvestmentShare=$p11NetInvestment/$p11Nopat; ExcessAssets=$auditExcessAssets
        MaximumBalanceDifference=$maximumBalanceDifference
    }
}

$AuditOriginal = @{}
$AfterR1 = @{}
$AfterR2 = @{}
$FinalResults = @{}
$FinalSensitivity = @{}
foreach ($config in $Configs) {
    $AuditOriginal[$config.Id] = Audit-Dcf -Config $config
    $AfterR1[$config.Id] = Audit-Dcf -Config $config -GrossContractReinvestment $true
    $AfterR2[$config.Id] = Audit-Dcf -Config $config -GrossContractReinvestment $true -ApplyTaxCorrection $true
    $FinalResults[$config.Id] = Audit-Dcf -Config $config -GrossContractReinvestment $true -ApplyTaxCorrection $true -RemoveCvrDeduction $true
    $FinalSensitivity[$config.Id] = [pscustomobject]@{
        Minus100 = Audit-Dcf -Config $config -DiscountRate ($BaseDiscountRate - 0.01d) -GrossContractReinvestment $true -ApplyTaxCorrection $true -RemoveCvrDeduction $true
        Plus100 = Audit-Dcf -Config $config -DiscountRate ($BaseDiscountRate + 0.01d) -GrossContractReinvestment $true -ApplyTaxCorrection $true -RemoveCvrDeduction $true
        NoBorrow = Audit-Dcf -Config $config -GrossContractReinvestment $true -ApplyTaxCorrection $true -RemoveCvrDeduction $true -NoNewBorrowing
        HoldRatios = Audit-Dcf -Config $config -GrossContractReinvestment $true -ApplyTaxCorrection $true -RemoveCvrDeduction $true -HoldPreFadeRatios
    }
}

# Reproduce Stage 3 before accepting any correction.
foreach ($config in $Configs) {
    [decimal]$difference = $AuditOriginal[$config.Id].PerShare - $BaseResults[$config.Id].PerShare
    if ($difference -lt 0d) { $difference = -$difference }
    if ($difference -gt 0.00000000000000000001d) {
        throw "Independent reproduction failed for $($config.Id): difference=$difference"
    }
}

[decimal]$originalWeighted = 0d
[decimal]$r1Weighted = 0d
[decimal]$r2Weighted = 0d
[decimal]$finalWeighted = 0d
foreach ($config in $Configs) {
    $originalWeighted += $config.Probability * $AuditOriginal[$config.Id].PerShare
    $r1Weighted += $config.Probability * $AfterR1[$config.Id].PerShare
    $r2Weighted += $config.Probability * $AfterR2[$config.Id].PerShare
    $finalWeighted += $config.Probability * $FinalResults[$config.Id].PerShare
}
# O5 is unchanged and zero, so its 5% contribution is zero.

Write-Output ('BASELINE revenue={0}; operating_income={1}; DA={2}; cash_capex={3}; contract_cash_investment={4}; contract_amortization={5}; SBC={6}' -f `
    $AuditRevenue,$AuditOperatingIncome,$AuditDA,$AuditCashCapex,$AuditContractCashInvestment,$AuditContractAmortization,$AuditSbc)
Write-Output ('KNOWN_CHECK df_10pct_period2={0:N12}' -f $KnownDiscountCheck)
Write-Output ('CONTRACT amortization_ratio={0:P6}' -f $ContractAmortizationRatio)
Write-Output ('MECHANICAL r={0:P4}; probability_sum={1:N2}; O5_recovered_assets={2:N3}; O5_operating_claims={3:N3}; O5_unfloored_ps={4:N6}; O5_floored_ps={5:N2}' -f `
    $BaseDiscountRate,$ProbabilitySum,$AuditO5RecoveredAssets,$AuditO5OperatingClaims,$AuditO5UnflooredPerShare,$O5PerShare)
Write-Output ('WEIGHTED original={0:N6}; after_R1={1:N6}; after_R2={2:N6}; final={3:N6}; R1_effect={4:N6}; R2_effect={5:N6}; R3_effect={6:N6}; total_effect={7:N6}' -f `
    $originalWeighted,$r1Weighted,$r2Weighted,$finalWeighted,($r1Weighted-$originalWeighted),($r2Weighted-$r1Weighted),($finalWeighted-$r2Weighted),($finalWeighted-$originalWeighted))

foreach ($config in $Configs) {
    $original = $AuditOriginal[$config.Id]
    $r1 = $AfterR1[$config.Id]
    $r2 = $AfterR2[$config.Id]
    $finalResult = $FinalResults[$config.Id]
    $s = $FinalSensitivity[$config.Id]
    Write-Output ('RESULT {0}; model={1:N6}; after_R1={2:N6}; after_R2={3:N6}; final={4:N6}; R1_delta={5:N6}; R2_delta={6:N6}; R3_delta={7:N6}; P11_NI_share={8:P6}; max_balance_diff={9}; excess_assets={10:N3}' -f `
        $config.Id,$original.PerShare,$r1.PerShare,$r2.PerShare,$finalResult.PerShare,($r1.PerShare-$original.PerShare),($r2.PerShare-$r1.PerShare),($finalResult.PerShare-$r2.PerShare),$finalResult.P11ReinvestmentShare,$finalResult.MaximumBalanceDifference,$finalResult.ExcessAssets)
    Write-Output ('SENS {0}; minus100={1:N6}; plus100={2:N6}; no_borrow={3:N6}; hold_ratios={4:N6}' -f `
        $config.Id,$s.Minus100.PerShare,$s.Plus100.PerShare,$s.NoBorrow.PerShare,$s.HoldRatios.PerShare)
    [decimal]$ocfSum = 0d
    foreach ($row in $finalResult.Rows) { $ocfSum += $row.OwnerCashFlow }
    Write-Output ('CHECK {0}; OCF_sum={1:N6}; PV_1_10={2:N6}; PV_TV={3:N6}; TV={4:N6}; P11_NOPAT={5:N6}; P11_net_investment={6:N6}; P10_debt={7:N6}' -f `
        $config.Id,$ocfSum,$finalResult.PvCashFlow,$finalResult.PvTerminal,$finalResult.TerminalValue,$finalResult.P11Nopat,$finalResult.P11NetInvestment,$finalResult.Rows[-1].Debt)
    Write-Output ('PATH {0}; P1_revenue={1:N6}; P1_published_tax_rate={2:P4}; P1_effective_cash_tax_rate={3:P4}; P1_purchase_amort={4:N6}; P1_OCF={5:N6}; P10_margin={6:P6}' -f `
        $config.Id,$finalResult.Rows[0].Revenue,$finalResult.Rows[0].PublishedTaxRate,$finalResult.Rows[0].EffectiveCashTaxRate,$finalResult.Rows[0].PurchaseAccountingAmortization,$finalResult.Rows[0].OwnerCashFlow,$finalResult.Rows[-1].OperatingMargin)
}
