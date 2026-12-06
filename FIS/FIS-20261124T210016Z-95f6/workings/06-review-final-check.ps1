$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Stage 6 independent review inputs. Currency figures are USD millions except per-share values.
[decimal]$ReviewDiscountRate = 0.0932d
[decimal]$ReviewShares = 517d
[decimal]$ReviewTaxStart = 0.1225d
[decimal]$ReviewTaxEnd = 0.24d
[decimal]$ReviewNonPurchaseDaStart = 0.115d
[decimal]$ReviewContractCashInvestmentTtm = 457d
[decimal]$ReviewContractAmortizationTtm = 409d
[decimal]$ReviewRevenueTtm = 12938d
[decimal]$ReviewCvr = 378d
[decimal]$ReviewTolerance = 0.000001d

$ExpectedFinal = @{
    O1 = 93.791553d
    O2 = 71.508337d
    O3 = 8.294380d
    O4 = 56.567506d
}
$ExpectedSensitivity = @{
    O1 = @(113.554716d, 79.820527d, 85.590944d, 82.868953d)
    O2 = @(85.252689d, 61.522982d, 64.988484d, 61.204598d)
    O3 = @(9.219073d, 7.554057d, 5.381294d, 8.691291d)
    O4 = @(70.683930d, 46.359093d, 51.864580d, 44.990769d)
}

# Load only the Stage 3 input driver arrays and constants. The valuation below is
# independently rebuilt and does not use Stage 3 or Stage 4 result schedules.
. .\03-model-dcf.ps1 | Out-Null

function Abs-D([decimal]$Value) {
    if ($Value -lt 0d) { return -$Value }
    return $Value
}

function Assert-Close([string]$Label, [decimal]$Actual, [decimal]$Expected, [decimal]$Tolerance = $ReviewTolerance) {
    [decimal]$difference = Abs-D ($Actual - $Expected)
    if ($difference -gt $Tolerance) {
        throw "$Label failed: actual=$Actual expected=$Expected difference=$difference"
    }
}

# Required known check: repeated division, not floating-point exponentiation.
[decimal]$KnownDiscount = 1d / 1.1d / 1.1d
Assert-Close 'Known 10% two-period discount factor' $KnownDiscount 0.8264462809917355371900826446d 0.0000000000000000000000000001d

[decimal]$ReviewContractAmortizationRatio = $ReviewContractAmortizationTtm / $ReviewRevenueTtm
Assert-Close 'TTM gross contract cash investment' $ReviewContractCashInvestmentTtm (469d + 292d - 304d) 0d
Assert-Close 'TTM contract amortization' $ReviewContractAmortizationTtm (398d + 295d - 284d) 0d

function Review-TaxRate([int]$Period, [bool]$CorrectTax) {
    if ($CorrectTax) {
        return $ReviewTaxStart + (($ReviewTaxEnd - $ReviewTaxStart) * [decimal]($Period - 1) / 9d)
    }
    if ($Period -le 3) { return 0.23d }
    return 0.23d + ((0.24d - 0.23d) * [decimal]($Period - 3) / 7d)
}

function Review-Outcome {
    param(
        [pscustomobject]$Config,
        [decimal]$DiscountRate = $ReviewDiscountRate,
        [bool]$GrossContractReinvestment = $false,
        [bool]$CorrectTax = $false,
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
        [decimal]$taxRate = Review-TaxRate $period $CorrectTax
        [decimal]$purchaseAccountingAmortization = 0d
        [decimal]$taxBase = $pretax
        if ($CorrectTax) {
            [decimal]$nonPurchaseDaRatio = $ReviewNonPurchaseDaStart + (($Config.DaRatio[9] - $ReviewNonPurchaseDaStart) * [decimal]($period - 1) / 9d)
            $purchaseAccountingAmortization = $da - ($revenue * $nonPurchaseDaRatio)
            if ($purchaseAccountingAmortization -lt 0d) { $purchaseAccountingAmortization = 0d }
            $taxBase += $purchaseAccountingAmortization
        }
        [decimal]$tax = $taxBase * $taxRate
        [decimal]$netIncome = $pretax - $tax

        [decimal]$capex = $revenue * $Config.CapexRatio[$ratioIndex]
        [decimal]$endNwcCash = $revenue * $Config.NwcRatio[$ratioIndex]
        [decimal]$endDeferredCash = $revenue * $Config.DeferredContractRatio[$period - 1]
        [decimal]$workingCapitalInvestment = $endNwcCash - $previousNwc
        [decimal]$deferredAssetChange = $endDeferredCash - $previousDeferred
        [decimal]$contractAmortization = 0d
        if ($GrossContractReinvestment) { $contractAmortization = $revenue * $ReviewContractAmortizationRatio }
        [decimal]$contractCashInvestment = $deferredAssetChange + $contractAmortization
        [decimal]$otherReinvestment = $contractCashInvestment + $Config.CashTransformation[$period - 1]

        [decimal]$saleProceeds = 0d
        if ($Config.CapitalSale -and $period -eq 1) {
            [decimal]$saleNopatNext = ($capitalRevenue * $CapitalSaleOperatingMargin) * (1d - $TerminalTaxRate) * (1d + $CapitalSaleTerminalGrowth)
            [decimal]$saleNetInvestment = ($CapitalSaleTerminalGrowth / $CapitalSaleReturnOnCapital) * $saleNopatNext
            [decimal]$saleEnterpriseValue = ($saleNopatNext - $saleNetInvestment) / ($DiscountRate - $CapitalSaleTerminalGrowth)
            $saleProceeds = $saleEnterpriseValue * (1d - $CapitalSaleLeakage)
            $otherReinvestment -= $saleProceeds
        }

        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = $DebtShare * $netInvestment
        if ($Config.CapitalSale -and $period -eq 1) {
            [decimal]$retainedEbitda = ($bankRevenue * $Config.BankEbitdaMargin[$ratioIndex]) - ($bankRevenue * $Config.CorporateOverheadRatio[$ratioIndex])
            [decimal]$targetDebt = $TargetGrossLeverage * $retainedEbitda
            $netBorrowing = $targetDebt - $debt
        }
        if ($NoNewBorrowing -and $netBorrowing -gt 0d) { $netBorrowing = 0d }

        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing
        [decimal]$endingDebt = $debt + $netBorrowing
        if ($endingDebt -lt 0d) { $endingDebt = 0d }

        [decimal]$fixedAssetDa = $da - $contractAmortization
        $fixedAssets += $capex - $fixedAssetDa
        if ($fixedAssets -lt 0d) { $fixedAssets = 0d }
        [decimal]$balanceRevenue = $revenue
        [decimal]$balanceNwc = $endNwcCash
        [decimal]$balanceDeferred = $endDeferredCash
        if ($Config.CapitalSale -and $period -eq 1) {
            $balanceRevenue = $bankRevenue + $corporateRevenue
            $balanceNwc = $balanceRevenue * $Config.NwcRatio[$ratioIndex]
            $balanceDeferred = $balanceRevenue * $Config.DeferredContractRatio[$period - 1]
            $fixedAssets *= 1d - $CapitalFixedAssetShare
            $goodwill -= $CapitalGoodwillSold
        }
        if ((-not $Config.CapitalSale) -and $period -eq 2 -and $Config.GoodwillImpairment -gt 0d) {
            $goodwill -= $Config.GoodwillImpairment
        }
        [decimal]$otherNetOperatingAssets = $balanceRevenue * $OtherNetOperatingAssetRatio
        [decimal]$investedCapital = $balanceNwc + $balanceDeferred + $fixedAssets + $goodwill + $otherNetOperatingAssets
        [decimal]$equity = $investedCapital - $endingDebt
        [decimal]$balanceDifference = $investedCapital - ($endingDebt + $equity)
        [decimal]$absoluteBalanceDifference = Abs-D $balanceDifference
        if ($absoluteBalanceDifference -gt $maximumBalanceDifference) { $maximumBalanceDifference = $absoluteBalanceDifference }

        $discountFactor /= 1d + $DiscountRate
        [decimal]$presentValue = $ownerCashFlow * $discountFactor
        $pvCashFlow += $presentValue
        $rows += [pscustomobject]@{
            Period=$period; Revenue=$revenue; EBIT=$ebit; Interest=$interest; Pretax=$pretax; Tax=$tax
            NetIncome=$netIncome; DA=$da; Capex=$capex; WorkingCapitalInvestment=$workingCapitalInvestment
            ContractAmortization=$contractAmortization; ContractCashInvestment=$contractCashInvestment
            OtherReinvestment=$otherReinvestment; NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow
            EndingDebt=$endingDebt; InvestedCapital=$investedCapital; Equity=$equity
            BalanceDifference=$balanceDifference; OperatingMargin=$ebit/$revenue; DiscountFactor=$discountFactor
            PresentValue=$presentValue; SaleProceeds=$saleProceeds
        }

        $debt = $endingDebt
        $previousNwc = $balanceNwc
        $previousDeferred = $balanceDeferred
    }

    $last = $rows[-1]
    [decimal]$terminalReturn = $Config.ReturnOnNewCapital
    if ($Config.Id -eq 'O3') { $terminalReturn = $DiscountRate }
    [decimal]$p11Revenue = $last.Revenue * (1d + $Config.TerminalGrowth)
    [decimal]$p11Ebit = $p11Revenue * $last.OperatingMargin
    [decimal]$p11Nopat = $p11Ebit * (1d - $TerminalTaxRate)
    [decimal]$p11Interest = $last.EndingDebt * $Config.InterestRate[9]
    [decimal]$p11NetIncome = ($p11Ebit - $p11Interest) * (1d - $TerminalTaxRate)
    [decimal]$p11NetInvestment = ($Config.TerminalGrowth / $terminalReturn) * $p11Nopat
    [decimal]$p11NetBorrowing = $DebtShare * $p11NetInvestment
    if ($NoNewBorrowing) { $p11NetBorrowing = 0d }
    [decimal]$p11OwnerCashFlow = $p11NetIncome - $p11NetInvestment + $p11NetBorrowing
    [decimal]$terminalValue = $p11OwnerCashFlow / ($DiscountRate - $Config.TerminalGrowth)
    [decimal]$pvTerminal = $terminalValue * $discountFactor
    [decimal]$excessAssets = $NetExcessAssets
    if ($RemoveCvrDeduction) { $excessAssets += $ReviewCvr }
    [decimal]$equityValue = $pvCashFlow + $pvTerminal + $excessAssets
    [decimal]$unflooredPerShare = $equityValue / $ReviewShares
    [decimal]$perShare = $unflooredPerShare
    if ($perShare -lt 0d) { $perShare = 0d }

    return [pscustomobject]@{
        Rows=$rows; PerShare=$perShare; UnflooredPerShare=$unflooredPerShare
        PvCashFlow=$pvCashFlow; TerminalValue=$terminalValue; PvTerminal=$pvTerminal
        P11Nopat=$p11Nopat; P11NetInvestment=$p11NetInvestment; P11OwnerCashFlow=$p11OwnerCashFlow
        TerminalReturn=$terminalReturn; ExcessAssets=$excessAssets
        MaximumBalanceDifference=$maximumBalanceDifference
    }
}

$Original = @{}
$AfterR1 = @{}
$AfterR2 = @{}
$Final = @{}
$Sensitivity = @{}
foreach ($config in $Configs) {
    $Original[$config.Id] = Review-Outcome -Config $config
    $AfterR1[$config.Id] = Review-Outcome -Config $config -GrossContractReinvestment $true
    $AfterR2[$config.Id] = Review-Outcome -Config $config -GrossContractReinvestment $true -CorrectTax $true
    $Final[$config.Id] = Review-Outcome -Config $config -GrossContractReinvestment $true -CorrectTax $true -RemoveCvrDeduction $true
    $Sensitivity[$config.Id] = @(
        (Review-Outcome -Config $config -DiscountRate ($ReviewDiscountRate - 0.01d) -GrossContractReinvestment $true -CorrectTax $true -RemoveCvrDeduction $true).PerShare,
        (Review-Outcome -Config $config -DiscountRate ($ReviewDiscountRate + 0.01d) -GrossContractReinvestment $true -CorrectTax $true -RemoveCvrDeduction $true).PerShare,
        (Review-Outcome -Config $config -GrossContractReinvestment $true -CorrectTax $true -RemoveCvrDeduction $true -NoNewBorrowing).PerShare,
        (Review-Outcome -Config $config -GrossContractReinvestment $true -CorrectTax $true -RemoveCvrDeduction $true -HoldPreFadeRatios).PerShare
    )
}

# O5 liquidation waterfall re-derived from the reported balance-sheet captions.
[decimal]$O5Recovered = ((740d + 85d) * 1d) + (587d * 1d) + (2357d * 0.9d) + (247d * 0.8d) + `
    (1294d * 0.2d) + (1103d * 0.5d) + (25002d * 0.2d) + (4127d * 0.25d) + `
    (5119d * 0.4d) + (1306d * 0.1d) + (1644d * 0.25d) + (196d * 0.5d)
[decimal]$O5OperatingClaimsReview = 2361d + 638d + 939d + 832d + 1462d
[decimal]$O5Unfloored = ($O5Recovered - $O5OperatingClaimsReview - 20769d - 378d - 125d) / $ReviewShares
[decimal]$O5Floored = 0d
if ($O5Unfloored -gt 0d) { $O5Floored = $O5Unfloored }
Assert-Close 'O5 recovered assets' $O5Recovered 13260.55d 0d
Assert-Close 'O5 operating claims' $O5OperatingClaimsReview 6232d 0d
Assert-Close 'O5 floored value' $O5Floored 0d 0d

# Compare all final base values and sensitivities with the Refute report.
foreach ($config in $Configs) {
    Assert-Close "$($config.Id) final value" $Final[$config.Id].PerShare $ExpectedFinal[$config.Id]
    for ($index = 0; $index -lt 4; $index++) {
        Assert-Close "$($config.Id) sensitivity $index" $Sensitivity[$config.Id][$index] $ExpectedSensitivity[$config.Id][$index]
    }
    Assert-Close "$($config.Id) balance-sheet maximum difference" $Final[$config.Id].MaximumBalanceDifference 0d 0d
}

# Verify the before/after amounts printed in every applied Refute change-log row.
$ExpectedTransitions = @{
    O1 = @(96.00d, 91.53d, 93.06d, 93.79d)
    O2 = @(73.86d, 69.67d, 70.78d, 71.51d)
    O3 = @(11.64d, 7.78d, 7.56d, 8.29d)
    O4 = @(58.51d, 54.98d, 55.84d, 56.57d)
}
foreach ($config in $Configs) {
    $actualTransitions = @(
        [decimal]::Round($Original[$config.Id].PerShare,2),
        [decimal]::Round($AfterR1[$config.Id].PerShare,2),
        [decimal]::Round($AfterR2[$config.Id].PerShare,2),
        [decimal]::Round($Final[$config.Id].PerShare,2)
    )
    for ($index = 0; $index -lt 4; $index++) {
        Assert-Close "$($config.Id) change-log transition $index" $actualTransitions[$index] $ExpectedTransitions[$config.Id][$index] 0d
    }
}

# Reproduce the three applied findings' sequential effects.
[decimal]$OriginalWeighted = 0d
[decimal]$R1Weighted = 0d
[decimal]$R2Weighted = 0d
[decimal]$FinalWeighted = 0d
foreach ($config in $Configs) {
    $OriginalWeighted += $config.Probability * $Original[$config.Id].PerShare
    $R1Weighted += $config.Probability * $AfterR1[$config.Id].PerShare
    $R2Weighted += $config.Probability * $AfterR2[$config.Id].PerShare
    $FinalWeighted += $config.Probability * $Final[$config.Id].PerShare
}
Assert-Close 'R1 weighted effect' ($R1Weighted - $OriginalWeighted) (-3.946252d)
Assert-Close 'R2 weighted effect' ($R2Weighted - $R1Weighted) 0.955575d
Assert-Close 'R3 weighted effect' ($FinalWeighted - $R2Weighted) 0.694584d
Assert-Close 'Final exact weighted value' $FinalWeighted 63.641708d

# Mechanical final-table checks, including printed-value recomputation.
$FinalTable = @(
    [pscustomobject]@{Id='O1'; Name='Integrated Platform'; Probability=0.30d; FairValue=[decimal]::Round($Final.O1.PerShare,2)},
    [pscustomobject]@{Id='O2'; Name='Captive Repair'; Probability=0.40d; FairValue=[decimal]::Round($Final.O2.PerShare,2)},
    [pscustomobject]@{Id='O3'; Name='Modular Erosion'; Probability=0.15d; FairValue=[decimal]::Round($Final.O3.PerShare,2)},
    [pscustomobject]@{Id='O4'; Name='Strategic Separation'; Probability=0.10d; FairValue=[decimal]::Round($Final.O4.PerShare,2)},
    [pscustomobject]@{Id='O5'; Name='Financial Restructuring'; Probability=0.05d; FairValue=[decimal]::Round($O5Floored,2)}
)
[decimal]$ProbabilitySum = 0d
[decimal]$PrintedWeighted = 0d
foreach ($outcome in $FinalTable) {
    if ([string]::IsNullOrWhiteSpace($outcome.Id) -or [string]::IsNullOrWhiteSpace($outcome.Name)) { throw 'Outcome field missing' }
    [decimal]$stepCheck = $outcome.Probability * 20d
    if ($stepCheck -ne [decimal]::Truncate($stepCheck)) { throw "$($outcome.Id) probability is not in a 0.05 step" }
    $ProbabilitySum += $outcome.Probability
    $PrintedWeighted += $outcome.Probability * $outcome.FairValue
}
Assert-Close 'Probability sum' $ProbabilitySum 1d 0.000000001d
Assert-Close 'Weighted value from printed table' ([decimal]::Round($PrintedWeighted,2)) 63.64d 0d

# Refute changed all four going-concern outcomes under R1, R2 and R3. Verify
# that all twelve transitions exist in its change log.
$RefuteReport = Get-Content -LiteralPath ..\04-refute.md -Raw
foreach ($finding in @('R1','R2','R3')) {
    foreach ($id in @('O1','O2','O3','O4')) {
        if ($RefuteReport -notmatch "\|\s*$finding\s*\|\s*$id\s*\|") {
            throw "Missing Refute change-log transition for $finding/$id"
        }
    }
}

# Validate the required bare-array JSON schema and values.
$JsonRows = @()
foreach ($outcome in $FinalTable) {
    $JsonRows += [ordered]@{
        name = $outcome.Name
        probability = $outcome.Probability
        fair_value = $outcome.FairValue
    }
}
$JsonText = ConvertTo-Json -InputObject @($JsonRows) -Depth 3 -Compress
$ParsedJson = ConvertFrom-Json -InputObject $JsonText
if ($ParsedJson.Count -ne 5) { throw 'JSON outcome count failed' }
for ($index = 0; $index -lt $ParsedJson.Count; $index++) {
    $properties = @($ParsedJson[$index].PSObject.Properties.Name)
    if ($properties.Count -ne 3 -or $properties[0] -ne 'name' -or $properties[1] -ne 'probability' -or $properties[2] -ne 'fair_value') {
        throw "JSON schema failed at index $index"
    }
    if ($ParsedJson[$index].name -ne $FinalTable[$index].Name -or `
        [decimal]$ParsedJson[$index].probability -ne $FinalTable[$index].Probability -or `
        [decimal]$ParsedJson[$index].fair_value -ne $FinalTable[$index].FairValue) {
        throw "JSON/table mismatch at index $index"
    }
}

Write-Output ('KNOWN df_10pct_period2={0:N12}; contract_amortization_ratio={1:P6}' -f $KnownDiscount,$ReviewContractAmortizationRatio)
Write-Output ('FINDING_EFFECTS R1={0:N6}; R2={1:N6}; R3={2:N6}; total={3:N6}' -f `
    ($R1Weighted-$OriginalWeighted),($R2Weighted-$R1Weighted),($FinalWeighted-$R2Weighted),($FinalWeighted-$OriginalWeighted))
foreach ($config in $Configs) {
    $result = $Final[$config.Id]
    Write-Output ('RECOMPUTED {0}; value={1:N6}; PV_P1_P10={2:N6}; terminal_value={3:N6}; PV_terminal={4:N6}; excess_assets={5:N6}; P11_NOPAT={6:N6}; P11_net_investment={7:N6}; max_balance_diff={8}' -f `
        $config.Id,$result.PerShare,$result.PvCashFlow,$result.TerminalValue,$result.PvTerminal,$result.ExcessAssets,$result.P11Nopat,$result.P11NetInvestment,$result.MaximumBalanceDifference)
    Write-Output ('TIMING {0}; P1_revenue={1:N6}; P1_OCF={2:N6}; P10_revenue={3:N6}; P10_margin={4:P6}; P10_debt={5:N6}' -f `
        $config.Id,$result.Rows[0].Revenue,$result.Rows[0].OwnerCashFlow,$result.Rows[-1].Revenue,$result.Rows[-1].OperatingMargin,$result.Rows[-1].EndingDebt)
}
Write-Output ('O5 recovered={0:N6}; operating_claims={1:N6}; unfloored_ps={2:N6}; floored_ps={3:N2}' -f $O5Recovered,$O5OperatingClaimsReview,$O5Unfloored,$O5Floored)
Write-Output ('FINAL probability_sum={0:N12}; exact_weighted={1:N6}; printed_weighted_unrounded={2:N6}; printed_weighted_rounded={3:N2}' -f `
    $ProbabilitySum,$FinalWeighted,$PrintedWeighted,[decimal]::Round($PrintedWeighted,2))
Write-Output ('JSON ' + $JsonText)
