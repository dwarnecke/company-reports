# Molina Healthcare independent refutation and corrected recomputation
# Inputs: stated drivers in 03-model-dcf.ps1; correction switches are below.
# Units: USD millions except per-share amounts and ratios.
# Arithmetic: [decimal]; discount factors use repeated division, never [math]::Pow.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Reuse only the prior stage's stated input objects and constants. The valuation
# loop below is independent and never calls Invoke-OutcomeModel or uses its rows.
$null = . .\03-model-dcf.ps1

[bool]$correctOperatingCapital = $true
[bool]$removeO2TerminalMoat = $true
[decimal]$capitalBreakProbability = 0.05d
[decimal]$capitalBreakValue = 0d

# Independently entered reported-history inputs for the TTM bridge and owner
# cash-flow check. TTM = FY2025 + 9M2026 - 9M2025. Positive working-capital
# investment is a use of cash; net borrowing is the November 2025 note issue.
$ttmInput = [ordered]@{
    Revenue=@(45426d,32752d,34051d)
    OperatingIncome=@(781d,334d,943d)
    NetIncome=@(472d,112d,632d)
    Da=@(195d,117d,151d)
    Capex=@(101d,94d,102d)
    Sbc=@(47d,85d,27d)
    AcquisitionCash=@(245d,0d,245d)
    WorkingCapitalInvestment=@(1088d,-205d,1006d)
}
[decimal]$ttmNetBorrowing = 850d
[decimal]$normalizingImpairment = 93d
[decimal]$normalizingTerminationBenefits = 21d
[decimal]$normalizingTaxRate = 0.255d

function Get-Ttm([object[]]$Values) {
    [decimal]$Values[0] + [decimal]$Values[1] - [decimal]$Values[2]
}

function Get-RefuteTax([decimal]$Ebt, [decimal]$Nol) {
    [decimal]$tax = 0d
    if ($Ebt -lt 0d) {
        $Nol += -$Ebt
    } else {
        [decimal]$taxable = $Ebt
        [decimal]$use = if ($Nol -lt $taxable) { $Nol } else { $taxable }
        $taxable -= $use
        $Nol -= $use
        $tax = $taxable * $taxRate
    }
    [pscustomobject]@{Tax=$tax; Nol=$Nol}
}

function Invoke-RefuteValue(
    $Outcome,
    [decimal]$DiscountRate,
    [bool]$IncludeAllOperatingCapital,
    [bool]$RemoveTerminalMoat,
    [bool]$AllowBorrowing,
    [bool]$HoldPreFadeRatios
) {
    $segment = [ordered]@{
        Medicaid=(($fy2026.Medicaid*$days2026)+($Outcome.FY2027.Medicaid*$days2027))/$daysInPeriod
        Medicare=(($fy2026.Medicare*$days2026)+($Outcome.FY2027.Medicare*$days2027))/$daysInPeriod
        Marketplace=(($fy2026.Marketplace*$days2026)+($Outcome.FY2027.Marketplace*$days2027))/$daysInPeriod
        Other=(($fy2026.Other*$days2026)+($Outcome.FY2027.Other*$days2027))/$daysInPeriod
    }

    [decimal]$debt = $openingDebt
    [decimal]$fixedAssets = $openingFixedAndIntangible
    [decimal]$currentNwc = $openingNwc
    [decimal]$allOperatingCapital = $openingOperatingCashInvestments + $openingCurrentOperatingAssets + $openingOtherOperatingAssets - $openingCurrentOperatingLiabilities - $openingOtherOperatingLiabilities
    [decimal]$nol = 0d
    [decimal]$df = 1d
    [decimal]$pv = 0d
    [decimal]$preFadeMargin = 0d
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            foreach ($name in @('Medicaid','Medicare','Marketplace','Other')) {
                $segment[$name] *= 1d + [decimal]$Outcome.Growth[$name][$i]
            }
        }
        [int]$ratioIndex = if ($HoldPreFadeRatios -and $i -ge 3) { 2 } else { $i }
        [decimal]$premium = $segment.Medicaid+$segment.Medicare+$segment.Marketplace+$segment.Other
        [decimal]$premiumTax = $premium*$premiumTaxRatio
        [decimal]$investmentIncome = $premium*$operatingInvestmentIncomeRatio
        [decimal]$otherRevenue = $premium*$otherRevenueRatio
        [decimal]$revenue = $premium+$premiumTax+$investmentIncome+$otherRevenue
        [decimal]$medical = 0d
        foreach ($name in @('Medicaid','Medicare','Marketplace','Other')) {
            $medical += $segment[$name]*[decimal]$Outcome.Mcr[$name][$ratioIndex]
        }
        [decimal]$da = $revenue*[decimal]$Outcome.Da[$ratioIndex]
        [decimal]$capex = $revenue*[decimal]$Outcome.Capex[$ratioIndex]
        [decimal]$gna = $revenue*[decimal]$Outcome.Gna[$ratioIndex]
        [decimal]$otherExpense = $revenue*$otherOperatingExpenseRatio
        [decimal]$oi = $revenue-$medical-$premiumTax-$gna-$da-$otherExpense
        if ($i -eq 2) { $preFadeMargin = $oi/$revenue }
        if ($HoldPreFadeRatios -and $i -ge 3) { $oi = $revenue*$preFadeMargin }

        [decimal]$interest = $debt*$debtRate
        [decimal]$ebt = $oi-$interest
        $taxResult = Get-RefuteTax $ebt $nol
        [decimal]$tax = $taxResult.Tax
        $nol = $taxResult.Nol
        [decimal]$ni = $ebt-$tax

        [decimal]$targetCurrentNwc = $premium*[decimal]$Outcome.Nwc[$ratioIndex]
        [decimal]$operatingCash = $premium*$operatingCashInvestmentRatio
        [decimal]$currentAssets = $premium*$currentOperatingAssetRatio
        [decimal]$otherAssets = $premium*$otherOperatingAssetRatio
        [decimal]$currentLiabilities = $currentAssets-$targetCurrentNwc
        [decimal]$otherLiabilities = $premium*$otherOperatingLiabilityRatio
        [decimal]$targetAllOperatingCapital = $operatingCash+$currentAssets+$otherAssets-$currentLiabilities-$otherLiabilities
        [decimal]$wcInvestment = if ($IncludeAllOperatingCapital) { $targetAllOperatingCapital-$allOperatingCapital } else { $targetCurrentNwc-$currentNwc }
        [decimal]$otherReinvestment = $revenue*[decimal]$Outcome.OtherReinvestment[$i]
        [decimal]$netInvestment = $capex-$da+$wcInvestment+$otherReinvestment
        [decimal]$borrowing = if ($AllowBorrowing) { $L*$netInvestment } else { 0d }
        if (($debt+$borrowing) -lt 0d) { $borrowing = -$debt }
        $debt += $borrowing
        [decimal]$ocf = $ni+$da-$capex-$wcInvestment-$otherReinvestment+$borrowing

        $fixedAssets += $capex+$otherReinvestment-$da
        [decimal]$assets = $operatingCash+$currentAssets+$fixedAssets+$otherAssets
        [decimal]$equity = $assets-$currentLiabilities-$otherLiabilities-$debt
        [decimal]$balanceCheck = $assets-($currentLiabilities+$otherLiabilities+$debt+$equity)
        if (($balanceCheck -gt 0.000001d) -or ($balanceCheck -lt -0.000001d)) { throw "Balance failure $($Outcome.Id) P$($i+1)" }

        $df /= 1d+$DiscountRate
        $pv += $ocf*$df
        $rows += [pscustomobject]@{Period=$i+1; Premium=$premium; Revenue=$revenue; OperatingIncome=$oi; NetIncome=$ni; WorkingCapitalInvestment=$wcInvestment; NetInvestment=$netInvestment; Borrowing=$borrowing; OwnerCashFlow=$ocf; Debt=$debt; DiscountFactor=$df; PresentValue=$ocf*$df; BalanceCheck=$balanceCheck}
        $currentNwc = $targetCurrentNwc
        $allOperatingCapital = $targetAllOperatingCapital
    }

    $p10 = $rows[9]
    [decimal]$p10Margin = $p10.OperatingIncome/$p10.Revenue
    [decimal]$p11Revenue = $p10.Revenue*(1d+$g)
    [decimal]$p11Oi = $p11Revenue*$p10Margin
    [decimal]$p11Ebt = $p11Oi-($p10.Debt*$debtRate)
    $p11TaxResult = Get-RefuteTax $p11Ebt $nol
    [decimal]$p11Ni = $p11Ebt-$p11TaxResult.Tax
    [decimal]$p11Nopat = if ($p11Oi -gt 0d) { $p11Oi*(1d-$taxRate) } else { $p11Oi }
    [decimal]$terminalR = if (($Outcome.Id -eq 'O2') -and (-not $RemoveTerminalMoat)) { 0.12d } else { $DiscountRate }
    [decimal]$terminalInvestment = ($g/$terminalR)*$p11Nopat
    [decimal]$terminalL = if ($AllowBorrowing) { $L } else { 0d }
    [decimal]$p11Ocf = $p11Ni-$terminalInvestment+($terminalL*$terminalInvestment)
    [decimal]$tv = $p11Ocf/($DiscountRate-$g)
    [decimal]$equityValue = $pv+($tv*$p10.DiscountFactor)+$excessAssets
    [decimal]$unfloored = $equityValue/$shares
    [decimal]$perShare = if ($unfloored -gt 0d) { $unfloored } else { 0d }
    [pscustomobject]@{Id=$Outcome.Id; PerShare=$perShare; Unfloored=$unfloored; Rows=$rows; TerminalR=$terminalR; P11Nopat=$p11Nopat; TerminalInvestment=$terminalInvestment; P11Ocf=$p11Ocf; TerminalValue=$tv; EquityValue=$equityValue}
}

function Get-ResultSet([bool]$IncludeAllOperatingCapital,[bool]$RemoveTerminalMoat,[decimal]$Rate,[bool]$AllowBorrowing,[bool]$HoldRatios) {
    $set = @{}
    foreach ($o in $outcomes) {
        $set[$o.Id] = Invoke-RefuteValue $o $Rate $IncludeAllOperatingCapital $RemoveTerminalMoat $AllowBorrowing $HoldRatios
    }
    $set
}

function Get-Weighted($Set) {
    [decimal]$weighted = $capitalBreakProbability*$capitalBreakValue
    foreach ($o in $outcomes) { $weighted += $o.Probability*$Set[$o.Id].PerShare }
    $weighted
}

function N2([decimal]$n) { $n.ToString('0.00') }

# Independent as-stated replication, then sequential corrections.
$replicated = Get-ResultSet $false $false $r $true $false
$afterR1 = Get-ResultSet $true $false $r $true $false
$corrected = Get-ResultSet $correctOperatingCapital $removeO2TerminalMoat $r $true $false
$minus = Get-ResultSet $true $true ($r-0.01d) $true $false
$plus = Get-ResultSet $true $true ($r+0.01d) $true $false
$noBorrow = Get-ResultSet $true $true $r $false $false
$held = Get-ResultSet $true $true $r $true $true

[decimal]$weightedOriginal = Get-Weighted $replicated
[decimal]$weightedAfterR1 = Get-Weighted $afterR1
[decimal]$weightedCorrected = Get-Weighted $corrected
[decimal]$probabilitySum = $capitalBreakProbability
foreach ($o in $outcomes) { $probabilitySum += $o.Probability }

Write-Output ('CHECK|2-year DF 10%=' + ((1d/1.10d/1.10d).ToString('0.000000000000')))
[decimal]$ttmRevenue = Get-Ttm $ttmInput.Revenue
[decimal]$ttmOi = Get-Ttm $ttmInput.OperatingIncome
[decimal]$ttmNi = Get-Ttm $ttmInput.NetIncome
[decimal]$ttmDa = Get-Ttm $ttmInput.Da
[decimal]$ttmCapex = Get-Ttm $ttmInput.Capex
[decimal]$ttmSbc = Get-Ttm $ttmInput.Sbc
[decimal]$ttmAcquisitionCash = Get-Ttm $ttmInput.AcquisitionCash
[decimal]$ttmWcInvestment = Get-Ttm $ttmInput.WorkingCapitalInvestment
[decimal]$reportedOwnerCashFlow = $ttmNi+$ttmDa-$ttmCapex-$ttmWcInvestment-$ttmAcquisitionCash+$ttmNetBorrowing
[decimal]$normalizedNi = $ttmNi+($normalizingImpairment+$normalizingTerminationBenefits)*(1d-$normalizingTaxRate)
[decimal]$normalizedOwnerCashFlow = $normalizedNi+$ttmDa-$ttmCapex-$ttmWcInvestment-$ttmAcquisitionCash+$ttmNetBorrowing
Write-Output ('TTM|revenue='+(N2 $ttmRevenue)+'|OI='+(N2 $ttmOi)+'|NI='+(N2 $ttmNi)+'|DA='+(N2 $ttmDa)+'|capex='+(N2 $ttmCapex)+'|SBC='+(N2 $ttmSbc)+'|acquisitions='+(N2 $ttmAcquisitionCash)+'|WC investment='+(N2 $ttmWcInvestment))
Write-Output ('TTMOCF|reported before borrowing='+(N2 ($reportedOwnerCashFlow-$ttmNetBorrowing))+'|reported after borrowing='+(N2 $reportedOwnerCashFlow)+'|normalized NI='+(N2 $normalizedNi)+'|normalized before borrowing='+(N2 ($normalizedOwnerCashFlow-$ttmNetBorrowing))+'|normalized after borrowing='+(N2 $normalizedOwnerCashFlow))
Write-Output ('WEIGHTED|original='+(N2 $weightedOriginal)+'|afterR1='+(N2 $weightedAfterR1)+'|corrected='+(N2 $weightedCorrected)+'|R1 effect='+(N2 ($weightedAfterR1-$weightedOriginal))+'|R2 effect='+(N2 ($weightedCorrected-$weightedAfterR1)))
Write-Output ('CHECK|probability sum=' + $probabilitySum.ToString('0.00'))
foreach ($o in $outcomes) {
    $id=$o.Id
    $p1=$corrected[$id].Rows[0]
    $p10=$corrected[$id].Rows[9]
    [decimal]$pv10=0d
    foreach ($row in $corrected[$id].Rows) { $pv10 += $row.PresentValue }
    [decimal]$terminalPv=$corrected[$id].TerminalValue*$p10.DiscountFactor
    Write-Output ('VALUE|'+$id+'|modeled='+(N2 $replicated[$id].PerShare)+'|afterR1='+(N2 $afterR1[$id].PerShare)+'|corrected='+(N2 $corrected[$id].PerShare)+'|unfloored='+(N2 $corrected[$id].Unfloored))
    Write-Output ('P1|'+$id+'|premium='+(N2 $p1.Premium)+'|revenue='+(N2 $p1.Revenue)+'|OI='+(N2 $p1.OperatingIncome)+'|NI='+(N2 $p1.NetIncome)+'|WC='+(N2 $p1.WorkingCapitalInvestment)+'|net investment='+(N2 $p1.NetInvestment)+'|borrowing='+(N2 $p1.Borrowing)+'|OCF='+(N2 $p1.OwnerCashFlow))
    Write-Output ('BRIDGE|'+$id+'|PV P1-P10='+(N2 $pv10)+'|terminal PV='+(N2 $terminalPv)+'|excess='+(N2 $excessAssets)+'|equity='+(N2 $corrected[$id].EquityValue)+'|P10 margin='+(N2 (100d*$p10.OperatingIncome/$p10.Revenue))+'%')
    Write-Output ('SENS|'+$id+'|minus='+(N2 $minus[$id].PerShare)+'|plus='+(N2 $plus[$id].PerShare)+'|noBorrow='+(N2 $noBorrow[$id].PerShare)+'|held='+(N2 $held[$id].PerShare))
    Write-Output ('TERMINAL|'+$id+'|R='+(N2 (100d*$corrected[$id].TerminalR))+'%|NOPAT='+(N2 $corrected[$id].P11Nopat)+'|investment='+(N2 $corrected[$id].TerminalInvestment)+'|OCF='+(N2 $corrected[$id].P11Ocf)+'|TV='+(N2 $corrected[$id].TerminalValue))
}

# Show the first-period operating-capital correction explicitly for O1.
$o1Original = $replicated['O1'].Rows[0]
$o1Corrected = $corrected['O1'].Rows[0]
Write-Output ('O1P1|original WC='+(N2 $o1Original.WorkingCapitalInvestment)+'|corrected WC='+(N2 $o1Corrected.WorkingCapitalInvestment)+'|original OCF='+(N2 $o1Original.OwnerCashFlow)+'|corrected OCF='+(N2 $o1Corrected.OwnerCashFlow))
Write-Output ('O1P1CAPITAL|opening all operating capital='+(N2 ($openingOperatingCashInvestments+$openingCurrentOperatingAssets+$openingOtherOperatingAssets-$openingCurrentOperatingLiabilities-$openingOtherOperatingLiabilities))+'|target='+(N2 (($openingOperatingCashInvestments+$openingCurrentOperatingAssets+$openingOtherOperatingAssets-$openingCurrentOperatingLiabilities-$openingOtherOperatingLiabilities)+$o1Corrected.WorkingCapitalInvestment)))
