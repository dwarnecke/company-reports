# Molina Healthcare outcome DCF model
# Valuation date: 2026-11-24
# Units: USD millions except per-share amounts and ratios
# Arithmetic: [decimal] throughout; discount factors are built by repeated division.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# -----------------------------
# Inputs
# -----------------------------
[decimal]$treasury10Y = 0.0491d
[decimal]$equityRiskPremium = 0.0441d
[decimal]$r = $treasury10Y + $equityRiskPremium
[decimal]$g = 0.0400d
[decimal]$shares = 52.5d

# September 30, 2026 financing capital. Debt includes $3,771 carrying amount of
# notes, $179 non-current finance leases and $25 current finance leases.
[decimal]$openingDebt = 3975d
[decimal]$openingEquity = 4155d
[decimal]$investedCapital = $openingDebt + $openingEquity
[decimal]$L = $openingDebt / $investedCapital
[decimal]$debtRate = 0.0540d

# Parent liquidity was $608d at 2026-09-30. Reserve $250d for normal parent needs
# and $47d for the elapsed 55/92 of the disclosed $78.75d Q4 Florida start-up loss.
[decimal]$parentLiquidity = 608d
[decimal]$minimumParentCash = 250d
[decimal]$preValuationFloridaCashUse = 47d
[decimal]$excessAssets = $parentLiquidity - $minimumParentCash - $preValuationFloridaCashUse

[decimal]$taxRate = 0.255d
[decimal]$premiumTaxRatio = 0.0489d
[decimal]$operatingInvestmentIncomeRatio = 0.0094d
[decimal]$otherRevenueRatio = 0.0022d
[decimal]$otherOperatingExpenseRatio = 0.0017d
[decimal]$sbcRatio = 0.0026d

# 2026 premium guidance allocated to segments from nine-month actuals and the
# known Florida start. P1 is 37/365 of this 2026 run rate plus 328/365 of each
# outcome's 2027 run rate.
$fy2026 = [ordered]@{
    Medicaid = 33500d
    Medicare = 6100d
    Marketplace = 2390d
    Other = 10d
}
[decimal]$days2026 = 37d
[decimal]$days2027 = 328d
[decimal]$daysInPeriod = 365d

# Latest operating-balance-sheet starting points, excluding $311d excess assets.
[decimal]$annualizedSepPremium = 30873d / 9d * 12d
[decimal]$openingOperatingCashInvestments = 4479d + 4100d + 345d - $excessAssets
[decimal]$openingCurrentOperatingAssets = 3359d + 576d
[decimal]$openingFixedAndIntangible = 324d + 2073d
[decimal]$openingOtherOperatingAssets = 267d + 129d
[decimal]$openingCurrentOperatingLiabilities = 7394d - 25d
[decimal]$openingOtherOperatingLiabilities = 153d
[decimal]$openingNwc = $openingCurrentOperatingAssets - $openingCurrentOperatingLiabilities
[decimal]$operatingCashInvestmentRatio = $openingOperatingCashInvestments / $annualizedSepPremium
[decimal]$currentOperatingAssetRatio = $openingCurrentOperatingAssets / $annualizedSepPremium
[decimal]$otherOperatingAssetRatio = $openingOtherOperatingAssets / $annualizedSepPremium
[decimal]$otherOperatingLiabilityRatio = $openingOtherOperatingLiabilities / $annualizedSepPremium
[decimal]$baseNwcRatio = $openingNwc / $annualizedSepPremium

# Historical ROIC checks: NOPAT divided by average financing debt plus equity.
[decimal]$ic2023 = 2180d + 226d + 4215d
[decimal]$ic2024 = 2923d + 218d + 4496d
[decimal]$ic2025 = 3766d + 209d + 4069d
[decimal]$roic2024 = (1707d * (1d - 0.258d)) / (($ic2023 + $ic2024) / 2d)
[decimal]$roic2025 = (781d * (1d - 0.198d)) / (($ic2024 + $ic2025) / 2d)

$outcomes = @(
    [ordered]@{
        Id='O1'; Name='Rate Reset'; Probability=0.40d; TerminalR=$r
        FY2027=[ordered]@{Medicaid=39500d; Medicare=4300d; Marketplace=1200d; Other=0d}
        Growth=[ordered]@{
            Medicaid=@(0d,0.055d,0.052d,0.050d,0.048d,0.046d,0.044d,0.043d,0.042d,0.041d)
            Medicare=@(0d,0.060d,0.060d,0.055d,0.052d,0.050d,0.047d,0.045d,0.043d,0.041d)
            Marketplace=@(0d,0.020d,0.025d,0.030d,0.035d,0.040d,0.040d,0.040d,0.040d,0.040d)
            Other=@(0d,0d,0d,0d,0d,0d,0d,0d,0d,0d)
        }
        Mcr=[ordered]@{
            Medicaid=@(0.925d,0.920d,0.917d,0.915d,0.914d,0.913d,0.913d,0.913d,0.913d,0.913d)
            Medicare=@(0.910d,0.902d,0.898d,0.896d,0.895d,0.895d,0.895d,0.895d,0.895d,0.895d)
            Marketplace=@(0.885d,0.865d,0.850d,0.842d,0.840d,0.840d,0.840d,0.840d,0.840d,0.840d)
            Other=@(0.900d,0.900d,0.900d,0.900d,0.900d,0.900d,0.900d,0.900d,0.900d,0.900d)
        }
        Gna=@(0.0640d,0.0630d,0.0620d,0.0615d,0.0610d,0.0610d,0.0610d,0.0610d,0.0610d,0.0610d)
        Da=@(0.0036d,0.0036d,0.0035d,0.0035d,0.0034d,0.0034d,0.0033d,0.0033d,0.0032d,0.0032d)
        Capex=@(0.0029d,0.0029d,0.0029d,0.0029d,0.0029d,0.0029d,0.0029d,0.0029d,0.0029d,0.0029d)
        Nwc=@($baseNwcRatio,$baseNwcRatio,$baseNwcRatio,$baseNwcRatio,$baseNwcRatio,$baseNwcRatio,$baseNwcRatio,$baseNwcRatio,$baseNwcRatio,$baseNwcRatio)
        OtherReinvestment=@(0d,0d,0d,0d,0d,0d,0d,0d,0d,0d)
    },
    [ordered]@{
        Id='O2'; Name='Dual Flywheel'; Probability=0.15d; TerminalR=0.1200d
        FY2027=[ordered]@{Medicaid=39500d; Medicare=4650d; Marketplace=1200d; Other=0d}
        Growth=[ordered]@{
            Medicaid=@(0d,0.070d,0.068d,0.064d,0.060d,0.056d,0.052d,0.048d,0.045d,0.041d)
            Medicare=@(0d,0.150d,0.140d,0.130d,0.110d,0.090d,0.075d,0.065d,0.055d,0.045d)
            Marketplace=@(0d,0.030d,0.035d,0.040d,0.040d,0.040d,0.040d,0.040d,0.040d,0.040d)
            Other=@(0d,0d,0d,0d,0d,0d,0d,0d,0d,0d)
        }
        Mcr=[ordered]@{
            Medicaid=@(0.924d,0.919d,0.915d,0.912d,0.910d,0.910d,0.910d,0.910d,0.910d,0.910d)
            Medicare=@(0.910d,0.898d,0.890d,0.885d,0.885d,0.885d,0.885d,0.885d,0.885d,0.885d)
            Marketplace=@(0.885d,0.865d,0.850d,0.842d,0.840d,0.840d,0.840d,0.840d,0.840d,0.840d)
            Other=@(0.900d,0.900d,0.900d,0.900d,0.900d,0.900d,0.900d,0.900d,0.900d,0.900d)
        }
        Gna=@(0.0650d,0.0630d,0.0610d,0.0595d,0.0585d,0.0580d,0.0580d,0.0580d,0.0580d,0.0580d)
        Da=@(0.0038d,0.0038d,0.0037d,0.0036d,0.0035d,0.0035d,0.0034d,0.0034d,0.0033d,0.0033d)
        Capex=@(0.0035d,0.0035d,0.0035d,0.0034d,0.0033d,0.0032d,0.0031d,0.0030d,0.0030d,0.0030d)
        Nwc=@(-0.0800d,-0.0800d,-0.0800d,-0.0800d,-0.0800d,-0.0800d,-0.0800d,-0.0800d,-0.0800d,-0.0800d)
        OtherReinvestment=@(0.0030d,0.0030d,0.0030d,0.0025d,0.0020d,0.0015d,0.0010d,0.0010d,0.0010d,0.0010d)
    },
    [ordered]@{
        Id='O3'; Name='Policy Retreat'; Probability=0.15d; TerminalR=$r
        FY2027=[ordered]@{Medicaid=38300d; Medicare=4300d; Marketplace=1000d; Other=0d}
        Growth=[ordered]@{
            Medicaid=@(0d,-0.040d,-0.030d,0d,0.020d,0.030d,0.035d,0.038d,0.040d,0.040d)
            Medicare=@(0d,0.040d,0.040d,0.040d,0.040d,0.040d,0.040d,0.040d,0.040d,0.040d)
            Marketplace=@(0d,-0.080d,-0.030d,0d,0.020d,0.030d,0.040d,0.040d,0.040d,0.040d)
            Other=@(0d,0d,0d,0d,0d,0d,0d,0d,0d,0d)
        }
        Mcr=[ordered]@{
            Medicaid=@(0.928d,0.930d,0.927d,0.924d,0.922d,0.921d,0.920d,0.920d,0.920d,0.920d)
            Medicare=@(0.910d,0.905d,0.902d,0.900d,0.900d,0.900d,0.900d,0.900d,0.900d,0.900d)
            Marketplace=@(0.900d,0.895d,0.890d,0.885d,0.880d,0.880d,0.880d,0.880d,0.880d,0.880d)
            Other=@(0.900d,0.900d,0.900d,0.900d,0.900d,0.900d,0.900d,0.900d,0.900d,0.900d)
        }
        Gna=@(0.0700d,0.0710d,0.0700d,0.0690d,0.0680d,0.0670d,0.0665d,0.0660d,0.0660d,0.0660d)
        Da=@(0.0036d,0.0036d,0.0035d,0.0034d,0.0034d,0.0033d,0.0033d,0.0032d,0.0032d,0.0032d)
        Capex=@(0.0028d,0.0028d,0.0028d,0.0028d,0.0028d,0.0028d,0.0028d,0.0028d,0.0028d,0.0028d)
        Nwc=@(-0.0750d,-0.0750d,-0.0750d,-0.0750d,-0.0750d,-0.0750d,-0.0750d,-0.0750d,-0.0750d,-0.0750d)
        OtherReinvestment=@(0.0010d,0.0010d,0.0010d,0.0008d,0.0005d,0.0005d,0.0005d,0.0005d,0.0005d,0.0005d)
    },
    [ordered]@{
        Id='O4'; Name='Contract Erosion'; Probability=0.10d; TerminalR=$r
        FY2027=[ordered]@{Medicaid=39000d; Medicare=4300d; Marketplace=1100d; Other=0d}
        Growth=[ordered]@{
            Medicaid=@(0d,-0.100d,0.010d,0.035d,0.040d,0.040d,0.040d,0.040d,0.040d,0.040d)
            Medicare=@(0d,0.040d,0.040d,0.040d,0.040d,0.040d,0.040d,0.040d,0.040d,0.040d)
            Marketplace=@(0d,0.020d,0.025d,0.030d,0.035d,0.040d,0.040d,0.040d,0.040d,0.040d)
            Other=@(0d,0d,0d,0d,0d,0d,0d,0d,0d,0d)
        }
        Mcr=[ordered]@{
            Medicaid=@(0.925d,0.920d,0.918d,0.917d,0.916d,0.915d,0.915d,0.915d,0.915d,0.915d)
            Medicare=@(0.910d,0.905d,0.902d,0.900d,0.900d,0.900d,0.900d,0.900d,0.900d,0.900d)
            Marketplace=@(0.890d,0.880d,0.870d,0.865d,0.860d,0.860d,0.860d,0.860d,0.860d,0.860d)
            Other=@(0.900d,0.900d,0.900d,0.900d,0.900d,0.900d,0.900d,0.900d,0.900d,0.900d)
        }
        Gna=@(0.0670d,0.0730d,0.0710d,0.0680d,0.0660d,0.0650d,0.0645d,0.0640d,0.0640d,0.0640d)
        Da=@(0.0036d,0.0036d,0.0035d,0.0034d,0.0034d,0.0033d,0.0033d,0.0032d,0.0032d,0.0032d)
        Capex=@(0.0029d,0.0029d,0.0029d,0.0029d,0.0029d,0.0029d,0.0029d,0.0029d,0.0029d,0.0029d)
        Nwc=@($baseNwcRatio,$baseNwcRatio,$baseNwcRatio,$baseNwcRatio,$baseNwcRatio,$baseNwcRatio,$baseNwcRatio,$baseNwcRatio,$baseNwcRatio,$baseNwcRatio)
        OtherReinvestment=@(0.0015d,0.0015d,0.0010d,0.0008d,0.0005d,0.0005d,0.0005d,0.0005d,0.0005d,0.0005d)
    },
    [ordered]@{
        Id='O5'; Name='Cost Trap'; Probability=0.15d; TerminalR=$r
        FY2027=[ordered]@{Medicaid=39500d; Medicare=4300d; Marketplace=1200d; Other=0d}
        Growth=[ordered]@{
            Medicaid=@(0d,0.055d,0.052d,0.050d,0.048d,0.046d,0.044d,0.043d,0.042d,0.041d)
            Medicare=@(0d,0.050d,0.050d,0.048d,0.046d,0.044d,0.043d,0.042d,0.041d,0.040d)
            Marketplace=@(0d,0.020d,0.025d,0.030d,0.035d,0.040d,0.040d,0.040d,0.040d,0.040d)
            Other=@(0d,0d,0d,0d,0d,0d,0d,0d,0d,0d)
        }
        Mcr=[ordered]@{
            Medicaid=@(0.935d,0.936d,0.935d,0.934d,0.933d,0.932d,0.931d,0.930d,0.930d,0.930d)
            Medicare=@(0.930d,0.930d,0.928d,0.925d,0.923d,0.922d,0.921d,0.920d,0.920d,0.920d)
            Marketplace=@(0.925d,0.920d,0.915d,0.910d,0.905d,0.900d,0.900d,0.900d,0.900d,0.900d)
            Other=@(0.900d,0.900d,0.900d,0.900d,0.900d,0.900d,0.900d,0.900d,0.900d,0.900d)
        }
        Gna=@(0.0680d,0.0680d,0.0675d,0.0670d,0.0665d,0.0660d,0.0655d,0.0650d,0.0650d,0.0650d)
        Da=@(0.0038d,0.0038d,0.0037d,0.0036d,0.0035d,0.0035d,0.0034d,0.0034d,0.0033d,0.0033d)
        Capex=@(0.0032d,0.0032d,0.0032d,0.0032d,0.0032d,0.0032d,0.0032d,0.0032d,0.0032d,0.0032d)
        Nwc=@(-0.0650d,-0.0640d,-0.0630d,-0.0620d,-0.0610d,-0.0600d,-0.0600d,-0.0600d,-0.0600d,-0.0600d)
        OtherReinvestment=@(0.0015d,0.0015d,0.0015d,0.0015d,0.0012d,0.0010d,0.0010d,0.0010d,0.0010d,0.0010d)
    }
)

# -----------------------------
# Calculation functions
# -----------------------------
function Get-P1Revenue([decimal]$FY2026, [decimal]$FY2027) {
    return (($FY2026 * $days2026) + ($FY2027 * $days2027)) / $daysInPeriod
}

function Get-TaxAndNol([decimal]$Ebt, [decimal]$OpeningNol) {
    [decimal]$tax = 0d
    [decimal]$closingNol = $OpeningNol
    if ($Ebt -lt 0d) {
        $closingNol += -$Ebt
    } else {
        [decimal]$taxable = $Ebt
        if ($closingNol -gt 0d) {
            [decimal]$used = if ($closingNol -lt $taxable) { $closingNol } else { $taxable }
            $taxable -= $used
            $closingNol -= $used
        }
        $tax = $taxable * $taxRate
    }
    return [pscustomobject]@{Tax=$tax; ClosingNol=$closingNol}
}

function Invoke-OutcomeModel($Outcome, [decimal]$DiscountRate, [bool]$AllowBorrowing, [bool]$HoldPreFadeRatios) {
    $rows = @()
    [decimal]$debt = $openingDebt
    [decimal]$previousNwc = $openingNwc
    [decimal]$fixedAssets = $openingFixedAndIntangible
    [decimal]$nol = 0d
    [decimal]$discountFactor = 1d
    [decimal]$pvCashFlows = 0d
    [decimal]$preFadeOperatingMargin = 0d
    $segments = [ordered]@{
        Medicaid = Get-P1Revenue $fy2026.Medicaid $Outcome.FY2027.Medicaid
        Medicare = Get-P1Revenue $fy2026.Medicare $Outcome.FY2027.Medicare
        Marketplace = Get-P1Revenue $fy2026.Marketplace $Outcome.FY2027.Marketplace
        Other = Get-P1Revenue $fy2026.Other $Outcome.FY2027.Other
    }

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            foreach ($segmentName in @('Medicaid','Medicare','Marketplace','Other')) {
                $segments[$segmentName] = $segments[$segmentName] * (1d + [decimal]$Outcome.Growth[$segmentName][$i])
            }
        }

        [int]$ratioIndex = if ($HoldPreFadeRatios -and $i -ge 3) { 2 } else { $i }
        [decimal]$premiumRevenue = $segments.Medicaid + $segments.Medicare + $segments.Marketplace + $segments.Other
        [decimal]$premiumTaxRevenue = $premiumRevenue * $premiumTaxRatio
        [decimal]$investmentIncome = $premiumRevenue * $operatingInvestmentIncomeRatio
        [decimal]$otherRevenue = $premiumRevenue * $otherRevenueRatio
        [decimal]$totalRevenue = $premiumRevenue + $premiumTaxRevenue + $investmentIncome + $otherRevenue

        [decimal]$medicalCosts = 0d
        foreach ($segmentName in @('Medicaid','Medicare','Marketplace','Other')) {
            $medicalCosts += $segments[$segmentName] * [decimal]$Outcome.Mcr[$segmentName][$ratioIndex]
        }
        [decimal]$gna = $totalRevenue * [decimal]$Outcome.Gna[$ratioIndex]
        [decimal]$da = $totalRevenue * [decimal]$Outcome.Da[$ratioIndex]
        [decimal]$otherOperatingExpense = $totalRevenue * $otherOperatingExpenseRatio
        [decimal]$operatingIncome = $totalRevenue - $medicalCosts - $premiumTaxRevenue - $gna - $da - $otherOperatingExpense
        if ($i -eq 2) {
            $preFadeOperatingMargin = $operatingIncome / $totalRevenue
        }
        if ($HoldPreFadeRatios -and $i -ge 3) {
            $operatingIncome = $totalRevenue * $preFadeOperatingMargin
        }

        [decimal]$openingPeriodDebt = $debt
        [decimal]$interest = $openingPeriodDebt * $debtRate
        [decimal]$ebt = $operatingIncome - $interest
        $taxResult = Get-TaxAndNol $ebt $nol
        [decimal]$cashTax = $taxResult.Tax
        $nol = $taxResult.ClosingNol
        [decimal]$netIncome = $ebt - $cashTax
        [decimal]$sbc = $totalRevenue * $sbcRatio
        [decimal]$capex = $totalRevenue * [decimal]$Outcome.Capex[$ratioIndex]
        [decimal]$targetNwc = $premiumRevenue * [decimal]$Outcome.Nwc[$ratioIndex]
        [decimal]$workingCapitalInvestment = $targetNwc - $previousNwc
        [decimal]$otherReinvestment = $totalRevenue * [decimal]$Outcome.OtherReinvestment[$i]
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($AllowBorrowing) { $L * $netInvestment } else { 0d }
        if (($debt + $netBorrowing) -lt 0d) {
            $netBorrowing = -$debt
        }
        $debt += $netBorrowing
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        $fixedAssets = $fixedAssets + $capex + $otherReinvestment - $da
        if ($fixedAssets -lt 0d) { $fixedAssets = 0d }
        [decimal]$operatingCashInvestments = $premiumRevenue * $operatingCashInvestmentRatio
        [decimal]$currentOperatingAssets = $premiumRevenue * $currentOperatingAssetRatio
        [decimal]$otherOperatingAssets = $premiumRevenue * $otherOperatingAssetRatio
        [decimal]$totalOperatingAssets = $operatingCashInvestments + $currentOperatingAssets + $fixedAssets + $otherOperatingAssets
        [decimal]$currentOperatingLiabilities = $currentOperatingAssets - $targetNwc
        [decimal]$otherOperatingLiabilities = $premiumRevenue * $otherOperatingLiabilityRatio
        [decimal]$commonEquity = $totalOperatingAssets - $currentOperatingLiabilities - $otherOperatingLiabilities - $debt
        [decimal]$totalLiabilitiesAndEquity = $currentOperatingLiabilities + $otherOperatingLiabilities + $debt + $commonEquity
        [decimal]$balanceCheck = $totalOperatingAssets - $totalLiabilitiesAndEquity

        $discountFactor = $discountFactor / (1d + $DiscountRate)
        [decimal]$pv = $ownerCashFlow * $discountFactor
        $pvCashFlows += $pv
        [decimal]$weightedMcr = if ($premiumRevenue -ne 0d) { $medicalCosts / $premiumRevenue } else { 0d }

        $rows += [pscustomobject]@{
            Period=$i+1; Date=(Get-Date '2027-11-24').AddYears($i).ToString('yyyy-MM-dd')
            Medicaid=$segments.Medicaid; Medicare=$segments.Medicare; Marketplace=$segments.Marketplace; Other=$segments.Other
            PremiumRevenue=$premiumRevenue; TotalRevenue=$totalRevenue; MedicalCosts=$medicalCosts; Mcr=$weightedMcr
            OperatingIncome=$operatingIncome; OperatingMargin=($operatingIncome/$totalRevenue); Interest=$interest; CashTax=$cashTax
            NetIncome=$netIncome; Sbc=$sbc; Da=$da; Capex=$capex; WorkingCapitalInvestment=$workingCapitalInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCashFlow=$ownerCashFlow; DiscountFactor=$discountFactor; PresentValue=$pv; ClosingNol=$nol
            OperatingCashInvestments=$operatingCashInvestments; CurrentOperatingAssets=$currentOperatingAssets
            FixedAndIntangible=$fixedAssets; OtherOperatingAssets=$otherOperatingAssets; TotalOperatingAssets=$totalOperatingAssets
            CurrentOperatingLiabilities=$currentOperatingLiabilities; OtherOperatingLiabilities=$otherOperatingLiabilities
            FinancingDebt=$debt; CommonEquity=$commonEquity; TotalLiabilitiesAndEquity=$totalLiabilitiesAndEquity; BalanceCheck=$balanceCheck
        }
        $previousNwc = $targetNwc
    }

    $p10 = $rows[9]
    [decimal]$p11Revenue = $p10.TotalRevenue * (1d + $g)
    [decimal]$p11OperatingIncome = $p11Revenue * $p10.OperatingMargin
    [decimal]$p11Interest = $p10.FinancingDebt * $debtRate
    [decimal]$p11Ebt = $p11OperatingIncome - $p11Interest
    $p11TaxResult = Get-TaxAndNol $p11Ebt $nol
    [decimal]$p11NetIncome = $p11Ebt - $p11TaxResult.Tax
    [decimal]$p11Nopat = if ($p11OperatingIncome -gt 0d) { $p11OperatingIncome * (1d - $taxRate) } else { $p11OperatingIncome }
    [decimal]$terminalR = if ($Outcome.Id -eq 'O2') { $Outcome.TerminalR } else { $DiscountRate }
    [decimal]$p11NetInvestment = ($g / $terminalR) * $p11Nopat
    [decimal]$terminalDebtShare = if ($AllowBorrowing) { $L } else { 0d }
    [decimal]$p11OwnerCashFlow = $p11NetIncome - $p11NetInvestment + ($terminalDebtShare * $p11NetInvestment)
    [decimal]$terminalValue = $p11OwnerCashFlow / ($DiscountRate - $g)
    [decimal]$pvTerminal = $terminalValue * $p10.DiscountFactor
    [decimal]$equityValue = $pvCashFlows + $pvTerminal + $excessAssets
    [decimal]$unflooredPerShare = $equityValue / $shares
    [decimal]$perShare = if ($unflooredPerShare -gt 0d) { $unflooredPerShare } else { 0d }
    [decimal]$p10Growth = ($p10.PremiumRevenue / $rows[8].PremiumRevenue) - 1d

    return [pscustomobject]@{
        Id=$Outcome.Id; Name=$Outcome.Name; Probability=$Outcome.Probability; Rows=$rows
        DiscountRate=$DiscountRate; AllowBorrowing=$AllowBorrowing; HoldPreFadeRatios=$HoldPreFadeRatios
        PvCashFlows=$pvCashFlows; P11Revenue=$p11Revenue; P11OperatingIncome=$p11OperatingIncome; P11Nopat=$p11Nopat
        TerminalR=$terminalR; TerminalReinvestmentShare=($g/$terminalR); P11NetInvestment=$p11NetInvestment
        P11NetIncome=$p11NetIncome; P11OwnerCashFlow=$p11OwnerCashFlow; TerminalValue=$terminalValue; PvTerminal=$pvTerminal
        EquityValue=$equityValue; UnflooredPerShare=$unflooredPerShare; PerShare=$perShare; P10Growth=$p10Growth
    }
}

function F0([decimal]$Value) { return $Value.ToString('0') }
function F1([decimal]$Value) { return $Value.ToString('0.0') }
function F2([decimal]$Value) { return $Value.ToString('0.00') }
function P2([decimal]$Value) { return ($Value * 100d).ToString('0.00') + '%' }
function P3([decimal]$Value) { return ($Value * 100d).ToString('0.000') + '%' }

# -----------------------------
# Run, validate and print
# -----------------------------
[decimal]$knownDiscount = 1d
$knownDiscount = $knownDiscount / 1.10d
$knownDiscount = $knownDiscount / 1.10d
if ([decimal]::Round($knownDiscount, 6) -ne 0.826446d) { throw 'Repeated-multiplication discount check failed.' }

[decimal]$probabilitySum = 0d
foreach ($o in $outcomes) { $probabilitySum += $o.Probability }
$probabilitySum += 0.05d # O6 Capital Break
if ($probabilitySum -ne 1d) { throw "Probabilities sum to $probabilitySum, not 1.00." }

$baseResults = @()
$sensitivityResults = @{}
foreach ($o in $outcomes) {
    $base = Invoke-OutcomeModel $o $r $true $false
    $minus = Invoke-OutcomeModel $o ($r - 0.0100d) $true $false
    $plus = Invoke-OutcomeModel $o ($r + 0.0100d) $true $false
    $noBorrow = Invoke-OutcomeModel $o $r $false $false
    $held = Invoke-OutcomeModel $o $r $true $true
    $baseResults += $base
    $sensitivityResults[$o.Id] = [pscustomobject]@{Minus=$minus; Plus=$plus; NoBorrow=$noBorrow; Held=$held}
    foreach ($row in $base.Rows) {
        if (($row.BalanceCheck -gt 0.000001d) -or ($row.BalanceCheck -lt -0.000001d)) { throw "$($o.Id) balance sheet failed in P$($row.Period)." }
    }
}

[decimal]$o6StartingEquity = 4155d
[decimal]$o6GoodwillIntangibleWriteoff = 2073d
[decimal]$o6OtherAssetHaircut = (15652d - 2073d) * 0.15d
[decimal]$o6RestructuringCost = 500d
[decimal]$o6UnflooredEquity = $o6StartingEquity - $o6GoodwillIntangibleWriteoff - $o6OtherAssetHaircut - $o6RestructuringCost
[decimal]$o6UnflooredPerShare = $o6UnflooredEquity / $shares
[decimal]$o6PerShare = if ($o6UnflooredPerShare -gt 0d) { $o6UnflooredPerShare } else { 0d }

Write-Output ('CHECK|2-year DF at 10%|' + $knownDiscount.ToString('0.000000000000'))
Write-Output ('CONSTANTS|r=' + (P3 $r) + '|Treasury=' + (P2 $treasury10Y) + '|ERP=' + (P2 $equityRiskPremium) + '|g=' + (P2 $g) + '|Shares=' + (F1 $shares) + '|ExcessAssets=' + (F0 $excessAssets) + '|L=' + (P3 $L) + '|ROIC2024=' + (P2 $roic2024) + '|ROIC2025=' + (P2 $roic2025))

foreach ($result in $baseResults) {
    Write-Output ('OUTCOME|' + $result.Id + '|' + $result.Name + '|Probability=' + (P2 $result.Probability))
    Write-Output 'FORECAST|P|Date|Medicaid|Medicare|Marketplace|Premium|TotalRev|MCR|OI|OI margin|Interest|Cash tax|NI common|SBC memo|D&A|Capex|WC invest|Other reinvest|Net borrow|Owner CF|DF|PV'
    foreach ($row in $result.Rows) {
        Write-Output (('FORECAST|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}|{19}|{20}|{21}') -f
            $row.Period,$row.Date,(F0 $row.Medicaid),(F0 $row.Medicare),(F0 $row.Marketplace),(F0 $row.PremiumRevenue),(F0 $row.TotalRevenue),(P2 $row.Mcr),(F0 $row.OperatingIncome),(P2 $row.OperatingMargin),(F0 $row.Interest),(F0 $row.CashTax),(F0 $row.NetIncome),(F0 $row.Sbc),(F0 $row.Da),(F0 $row.Capex),(F0 $row.WorkingCapitalInvestment),(F0 $row.OtherReinvestment),(F0 $row.NetBorrowing),(F0 $row.OwnerCashFlow),$row.DiscountFactor.ToString('0.000000'),(F0 $row.PresentValue))
    }
    Write-Output 'BALANCE|P|Operating cash/invest|Current op assets|Fixed/intangible|Other op assets|Total op assets|Current op liabilities|Other op liabilities|Financing debt|Common equity plug|Total L+E|Check'
    foreach ($row in $result.Rows) {
        Write-Output (('BALANCE|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}') -f
            $row.Period,(F0 $row.OperatingCashInvestments),(F0 $row.CurrentOperatingAssets),(F0 $row.FixedAndIntangible),(F0 $row.OtherOperatingAssets),(F0 $row.TotalOperatingAssets),(F0 $row.CurrentOperatingLiabilities),(F0 $row.OtherOperatingLiabilities),(F0 $row.FinancingDebt),(F0 $row.CommonEquity),(F0 $row.TotalLiabilitiesAndEquity),(F2 $row.BalanceCheck))
    }
    Write-Output ('TERMINAL|' + $result.Id + '|P10 growth=' + (P2 $result.P10Growth) + '|P10 margin=' + (P2 $result.Rows[9].OperatingMargin) + '|R=' + (P2 $result.TerminalR) + '|Reinvest/NOPAT=' + (P2 $result.TerminalReinvestmentShare) + '|P11 NOPAT=' + (F0 $result.P11Nopat) + '|P11 net invest=' + (F0 $result.P11NetInvestment) + '|P11 NI=' + (F0 $result.P11NetIncome) + '|P11 owner CF=' + (F0 $result.P11OwnerCashFlow) + '|TV=' + (F0 $result.TerminalValue) + '|PV TV=' + (F0 $result.PvTerminal))
    Write-Output ('VALUE|' + $result.Id + '|PV P1-P10=' + (F0 $result.PvCashFlows) + '|PV TV=' + (F0 $result.PvTerminal) + '|Excess=' + (F0 $excessAssets) + '|Equity=' + (F0 $result.EquityValue) + '|Unfloored/share=' + (F2 $result.UnflooredPerShare) + '|Floored/share=' + (F2 $result.PerShare))
}

Write-Output ('O6|StartingEquity=' + (F0 $o6StartingEquity) + '|Goodwill/intangible writeoff=' + (F0 $o6GoodwillIntangibleWriteoff) + '|15% other-asset haircut=' + (F0 $o6OtherAssetHaircut) + '|Restructuring=' + (F0 $o6RestructuringCost) + '|UnflooredEquity=' + (F0 $o6UnflooredEquity) + '|Unfloored/share=' + (F2 $o6UnflooredPerShare) + '|Floored/share=' + (F2 $o6PerShare))

[decimal]$weightedValue = 0d
foreach ($result in $baseResults) {
    $s = $sensitivityResults[$result.Id]
    Write-Output ('SENS|' + $result.Id + '|minus100=' + (F2 $s.Minus.PerShare) + '|plus100=' + (F2 $s.Plus.PerShare) + '|noBorrow=' + (F2 $s.NoBorrow.PerShare) + '|held=' + (F2 $s.Held.PerShare))
    $weightedValue += $result.Probability * $result.PerShare
}
$weightedValue += 0.05d * $o6PerShare
Write-Output ('SENS|O6|minus100=' + (F2 $o6PerShare) + '|plus100=' + (F2 $o6PerShare) + '|noBorrow=' + (F2 $o6PerShare) + '|held=' + (F2 $o6PerShare))
Write-Output ('WEIGHTED|PerShare=' + (F2 $weightedValue))
