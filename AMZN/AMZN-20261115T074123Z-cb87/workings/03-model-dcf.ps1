Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Amazon model stage. All currency amounts are USD millions unless stated.
# Decimal control required by the analytical policy.
$control = [decimal]1 + [decimal]2
if ($control -ne [decimal]3) { throw 'Decimal arithmetic control failed.' }

# Common constants and sourced opening inputs.
$treasury10Y = [decimal]0.0515
$impliedErp = [decimal]0.0441
$r = $treasury10Y + $impliedErp
$g = [decimal]0.0350
$taxRate = [decimal]0.2100
$shares = [decimal]10945.138
$excessLiquid = [decimal]47726
$nonMarketable = [decimal]294595
$excessAssets = $excessLiquid + $nonMarketable

$sepDebt = [decimal]205488
$sepInvestedCapital = [decimal]476768
$L = $sepDebt / $sepInvestedCapital
$sepPpe = [decimal]508862
$sepWorkingCapital = [decimal]-117108
$sepOtherOperatingNet = $sepInvestedCapital - $sepPpe - $sepWorkingCapital

# October 1-November 15, 2026 stub: already elapsed at the valuation date.
# Half of Q4 guidance midpoint and half of the residual FY2026 capex guide are used.
$stubRevenue = [decimal]243500 / [decimal]2
$stubCapex = ([decimal]220000 - [decimal]175670) / [decimal]2
$stubDa = [decimal]20949 / [decimal]2
$stubWcInvestment = [decimal]0
$stubOtherReinvestment = $stubRevenue * [decimal]0.005
$stubNetInvestment = $stubCapex - $stubDa + $stubWcInvestment + $stubOtherReinvestment
$stubNetBorrowing = $L * $stubNetInvestment

$openingPpe = $sepPpe + $stubCapex - $stubDa
$openingWorkingCapital = $sepWorkingCapital + $stubWcInvestment
$openingOtherOperatingNet = $sepOtherOperatingNet + $stubOtherReinvestment
$openingInvestedCapital = $openingPpe + $openingWorkingCapital + $openingOtherOperatingNet
$openingDebt = $sepDebt + $stubNetBorrowing

# Q4 midpoint is allocated to segments from Q3 growth and holiday seasonality.
# The allocation is a judgment; the consolidated amount equals company guidance.
$q4Segments = @{
    NA = [decimal]142333
    INTL = [decimal]51356
    AWS = [decimal]49811
}
$fy2026Segments = @{
    NA = [decimal]333172 + $q4Segments.NA
    INTL = [decimal]125094 + $q4Segments.INTL
    AWS = [decimal]125803 + $q4Segments.AWS
}
$period1Q4Fraction = [decimal]0.5
$period1Calendar2027Fraction = [decimal]319 / [decimal]365

$q3AnnualRevenue = [decimal]201944 * [decimal]4
$q3OperatingMargin = [decimal]28076 / [decimal]201944
$q3AnnualCapex = [decimal]75900 * [decimal]4
$q3AnnualDa = [decimal]20949 * [decimal]4
$q3TaxRate = [decimal]6180 / ([decimal]28076 - [decimal]1207)
$q4GuidanceMidRevenue = [decimal]243500
$q4GuidanceMidOperatingMargin = [decimal]31000 / $q4GuidanceMidRevenue
$fy2025EffectiveTax = [decimal]19087 / [decimal]97311
$ttmNopatEndIc = ([decimal]104366 * ([decimal]1 - $taxRate)) / $sepInvestedCapital

$interestRates = @(
    [decimal]0.033, [decimal]0.035, [decimal]0.037, [decimal]0.039, [decimal]0.041,
    [decimal]0.043, [decimal]0.044, [decimal]0.045, [decimal]0.045, [decimal]0.045
)

function D([string]$Text) { return [decimal]::Parse($Text, [System.Globalization.CultureInfo]::InvariantCulture) }

function Scenario {
    param(
        [string]$Id, [string]$Name, [decimal]$Probability,
        [string[]]$NaGrowth, [string[]]$IntlGrowth, [string[]]$AwsGrowth,
        [string[]]$NaMargin, [string[]]$IntlMargin, [string[]]$AwsMargin,
        [string[]]$CapexRatio, [string[]]$DaRatio, [string[]]$WcRatio,
        [string[]]$OtherRatio, [decimal]$ScenarioExcessAssets
    )
    return [pscustomobject]@{
        Id = $Id; Name = $Name; Probability = $Probability
        NaGrowth = @($NaGrowth | ForEach-Object { D $_ })
        IntlGrowth = @($IntlGrowth | ForEach-Object { D $_ })
        AwsGrowth = @($AwsGrowth | ForEach-Object { D $_ })
        NaMargin = @($NaMargin | ForEach-Object { D $_ })
        IntlMargin = @($IntlMargin | ForEach-Object { D $_ })
        AwsMargin = @($AwsMargin | ForEach-Object { D $_ })
        CapexRatio = @($CapexRatio | ForEach-Object { D $_ })
        DaRatio = @($DaRatio | ForEach-Object { D $_ })
        WcRatio = @($WcRatio | ForEach-Object { D $_ })
        OtherRatio = @($OtherRatio | ForEach-Object { D $_ })
        ExcessAssets = $ScenarioExcessAssets
    }
}

$scenarios = @(
    Scenario 'O1' 'AI platform scale' (D '0.30') `
        @('0.10','0.09','0.08','0.08','0.07','0.07','0.06','0.06','0.055','0.05') `
        @('0.11','0.10','0.09','0.08','0.08','0.07','0.065','0.06','0.055','0.05') `
        @('0.42','0.40','0.28','0.22','0.18','0.15','0.12','0.09','0.07','0.055') `
        @('0.085','0.090','0.095','0.100','0.105','0.108','0.110','0.112','0.114','0.115') `
        @('0.040','0.047','0.054','0.061','0.067','0.072','0.076','0.079','0.082','0.085') `
        @('0.370','0.360','0.360','0.365','0.370','0.375','0.375','0.375','0.375','0.375') `
        @('0.280','0.260','0.230','0.200','0.160','0.150','0.140','0.130','0.120','0.110') `
        @('0.110','0.120','0.130','0.135','0.130','0.125','0.120','0.110','0.105','0.100') `
        @('0.020','0.018','0.016','0.015','0.015','0.013','0.012','0.011','0.010','0.010') `
        @('0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005') `
        $excessAssets

    Scenario 'O2' 'Capacity digestion' (D '0.35') `
        @('0.08','0.08','0.07','0.07','0.065','0.06','0.055','0.05','0.048','0.045') `
        @('0.09','0.09','0.08','0.075','0.07','0.065','0.06','0.055','0.05','0.045') `
        @('0.32','0.27','0.22','0.18','0.15','0.12','0.10','0.08','0.06','0.05') `
        @('0.083','0.087','0.092','0.096','0.100','0.103','0.105','0.106','0.107','0.108') `
        @('0.038','0.042','0.048','0.053','0.058','0.062','0.065','0.068','0.070','0.072') `
        @('0.360','0.350','0.345','0.340','0.335','0.330','0.330','0.330','0.330','0.330') `
        @('0.270','0.250','0.220','0.180','0.150','0.140','0.130','0.120','0.110','0.100') `
        @('0.110','0.120','0.125','0.125','0.120','0.110','0.105','0.100','0.095','0.090') `
        @('0.020','0.018','0.015','0.012','0.010','0.010','0.009','0.009','0.008','0.008') `
        @('0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005') `
        $excessAssets

    Scenario 'O3' 'Cloud commoditization' (D '0.15') `
        @('0.07','0.065','0.06','0.055','0.05','0.048','0.045','0.042','0.040','0.038') `
        @('0.07','0.065','0.06','0.055','0.05','0.048','0.045','0.042','0.040','0.038') `
        @('0.18','0.14','0.10','0.08','0.07','0.06','0.05','0.045','0.04','0.038') `
        @('0.080','0.082','0.083','0.085','0.085','0.085','0.085','0.085','0.085','0.085') `
        @('0.035','0.038','0.042','0.046','0.050','0.052','0.053','0.054','0.055','0.055') `
        @('0.340','0.320','0.300','0.280','0.270','0.265','0.260','0.260','0.260','0.260') `
        @('0.250','0.220','0.180','0.140','0.110','0.100','0.095','0.090','0.087','0.085') `
        @('0.110','0.115','0.120','0.110','0.100','0.090','0.085','0.080','0.080','0.080') `
        @('0.015','0.012','0.010','0.008','0.006','0.006','0.005','0.005','0.005','0.005') `
        @('0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005') `
        $excessAssets

    Scenario 'O4' 'Regulatory unbundling' (D '0.12') `
        @('0.03','0.03','0.03','0.03','0.032','0.035','0.035','0.035','0.035','0.035') `
        @('0.04','0.04','0.035','0.035','0.035','0.035','0.035','0.035','0.035','0.035') `
        @('0.18','0.15','0.12','0.09','0.07','0.05','0.04','0.035','0.035','0.035') `
        @('0.065','0.060','0.055','0.050','0.050','0.050','0.050','0.050','0.050','0.050') `
        @('0.025','0.025','0.025','0.025','0.027','0.028','0.029','0.030','0.030','0.030') `
        @('0.340','0.330','0.320','0.310','0.300','0.300','0.300','0.300','0.300','0.300') `
        @('0.240','0.200','0.160','0.120','0.095','0.090','0.087','0.084','0.082','0.080') `
        @('0.105','0.110','0.105','0.100','0.090','0.085','0.080','0.078','0.076','0.075') `
        @('0.012','0.010','0.008','0.006','0.005','0.005','0.005','0.005','0.005','0.005') `
        @('0.010','0.008','0.006','0.005','0.005','0.005','0.005','0.005','0.005','0.005') `
        $excessAssets

    Scenario 'O5' 'Counterparty rupture' (D '0.08') `
        @('0.05','0.05','0.055','0.055','0.05','0.048','0.045','0.042','0.040','0.038') `
        @('0.04','0.045','0.05','0.05','0.05','0.048','0.045','0.042','0.040','0.038') `
        @('-0.15','0.00','0.08','0.10','0.08','0.07','0.06','0.05','0.045','0.04') `
        @('0.055','0.060','0.065','0.070','0.075','0.078','0.080','0.082','0.084','0.085') `
        @('0.005','0.015','0.025','0.035','0.040','0.043','0.045','0.047','0.049','0.050') `
        @('0.100','0.150','0.200','0.240','0.260','0.270','0.280','0.280','0.280','0.280') `
        @('0.220','0.200','0.180','0.150','0.130','0.120','0.110','0.100','0.095','0.090') `
        @('0.120','0.130','0.130','0.120','0.110','0.105','0.100','0.095','0.090','0.085') `
        @('0.000','0.005','0.007','0.007','0.006','0.006','0.005','0.005','0.005','0.005') `
        @('0.020','0.015','0.010','0.0075','0.005','0.005','0.005','0.005','0.005','0.005') `
        ($excessLiquid + ($nonMarketable * [decimal]0.50))
)

function Discount-Factor([decimal]$Rate, [int]$Year) {
    $factor = [decimal]1
    foreach ($i in 1..$Year) { $factor = $factor * ([decimal]1 + $Rate) }
    return $factor
}

function Present-Value {
    param([object[]]$Rows, [decimal]$TerminalCash, [decimal]$Rate, [decimal]$Growth, [decimal]$AddAssets)
    $pvExplicit = [decimal]0
    foreach ($row in $Rows) {
        $df = Discount-Factor $Rate $row.Year
        $pvExplicit += $row.OwnerCash / $df
    }
    $df10 = Discount-Factor $Rate 10
    $terminalValue = $TerminalCash / ($Rate - $Growth)
    $pvTerminal = $terminalValue / $df10
    $equity = $pvExplicit + $pvTerminal + $AddAssets
    return [pscustomobject]@{
        PvExplicit = $pvExplicit; TerminalValue = $terminalValue; PvTerminal = $pvTerminal
        EquityValue = $equity; PerShare = $equity / $shares
    }
}

function Build-Model {
    param([pscustomobject]$Scenario, [bool]$UseBorrowing)

    $na = ($q4Segments.NA * $period1Q4Fraction) + (($fy2026Segments.NA * ([decimal]1 + $Scenario.NaGrowth[0])) * $period1Calendar2027Fraction)
    $intl = ($q4Segments.INTL * $period1Q4Fraction) + (($fy2026Segments.INTL * ([decimal]1 + $Scenario.IntlGrowth[0])) * $period1Calendar2027Fraction)
    $aws = ($q4Segments.AWS * $period1Q4Fraction) + (($fy2026Segments.AWS * ([decimal]1 + $Scenario.AwsGrowth[0])) * $period1Calendar2027Fraction)

    $ppe = $openingPpe
    $wcBalance = $openingWorkingCapital
    $otherOperatingNet = $openingOtherOperatingNet
    $debt = $openingDebt
    $rows = @()

    for ($index = 0; $index -lt 10; $index++) {
        $year = $index + 1
        if ($index -gt 0) {
            $na = $na * ([decimal]1 + $Scenario.NaGrowth[$index])
            $intl = $intl * ([decimal]1 + $Scenario.IntlGrowth[$index])
            $aws = $aws * ([decimal]1 + $Scenario.AwsGrowth[$index])
        }

        $revenue = $na + $intl + $aws
        $naOi = $na * $Scenario.NaMargin[$index]
        $intlOi = $intl * $Scenario.IntlMargin[$index]
        $awsOi = $aws * $Scenario.AwsMargin[$index]
        $operatingIncome = $naOi + $intlOi + $awsOi
        $openingDebtForYear = $debt
        $interest = $openingDebtForYear * $interestRates[$index]
        $pretax = $operatingIncome - $interest
        $tax = if ($pretax -gt [decimal]0) { $pretax * $taxRate } else { [decimal]0 }
        $netIncome = $pretax - $tax
        $da = $revenue * $Scenario.DaRatio[$index]
        $capex = $revenue * $Scenario.CapexRatio[$index]
        $wcInvestment = $revenue * $Scenario.WcRatio[$index]
        $otherReinvestment = $revenue * $Scenario.OtherRatio[$index]
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = if ($UseBorrowing) { $L * $netInvestment } else { [decimal]0 }
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing

        $ppe += $capex - $da
        $wcBalance += $wcInvestment
        $otherOperatingNet += $otherReinvestment
        $investedCapital = $ppe + $wcBalance + $otherOperatingNet
        $debt += $netBorrowing
        $operatingEquity = $investedCapital - $debt
        $df = Discount-Factor $r $year

        $rows += [pscustomobject]@{
            Year = $year; EndDate = ([datetime]'2026-11-15').AddYears($year).ToString('yyyy-MM-dd')
            NaRevenue = $na; IntlRevenue = $intl; AwsRevenue = $aws; Revenue = $revenue
            NaOperatingIncome = $naOi; IntlOperatingIncome = $intlOi; AwsOperatingIncome = $awsOi
            OperatingIncome = $operatingIncome; OperatingMargin = $operatingIncome / $revenue
            OpeningDebt = $openingDebtForYear; InterestRate = $interestRates[$index]; Interest = $interest
            PretaxIncome = $pretax; Tax = $tax; NetIncome = $netIncome
            Da = $da; Capex = $capex; WcInvestment = $wcInvestment
            OtherReinvestment = $otherReinvestment; NetInvestment = $netInvestment
            NetBorrowing = $netBorrowing; OwnerCash = $ownerCash
            DiscountFactor = $df; PvOwnerCash = $ownerCash / $df
            Ppe = $ppe; WorkingCapital = $wcBalance; OtherOperatingNet = $otherOperatingNet
            InvestedCapital = $investedCapital; Debt = $debt; OperatingEquity = $operatingEquity
        }
    }

    $last = $rows[-1]
    $terminalNa = $last.NaRevenue * ([decimal]1 + $g)
    $terminalIntl = $last.IntlRevenue * ([decimal]1 + $g)
    $terminalAws = $last.AwsRevenue * ([decimal]1 + $g)
    $terminalRevenue = $terminalNa + $terminalIntl + $terminalAws
    $terminalOi = ($terminalNa * $Scenario.NaMargin[9]) + ($terminalIntl * $Scenario.IntlMargin[9]) + ($terminalAws * $Scenario.AwsMargin[9])
    $terminalInterest = $last.Debt * $interestRates[9]
    $terminalPretax = $terminalOi - $terminalInterest
    $terminalTax = if ($terminalPretax -gt [decimal]0) { $terminalPretax * $taxRate } else { [decimal]0 }
    $terminalNi = $terminalPretax - $terminalTax
    $terminalDa = $terminalRevenue * $Scenario.DaRatio[9]
    $terminalCapex = $terminalRevenue * $Scenario.CapexRatio[9]
    $terminalWcInvestment = $terminalRevenue * $Scenario.WcRatio[9]
    $terminalOtherReinvestment = $terminalRevenue * $Scenario.OtherRatio[9]
    $terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWcInvestment + $terminalOtherReinvestment
    $terminalBorrowing = if ($UseBorrowing) { $L * $terminalNetInvestment } else { [decimal]0 }
    $terminalCash = $terminalNi + $terminalDa - $terminalCapex - $terminalWcInvestment - $terminalOtherReinvestment + $terminalBorrowing
    $terminalNopat = $terminalOi * ([decimal]1 - $taxRate)
    $lastNopat = $last.OperatingIncome * ([decimal]1 - $taxRate)
    $terminalReinvestmentRate = $terminalNetInvestment / $terminalNopat
    $growthOverReinvestment = $g / $terminalReinvestmentRate
    $balanceSheetRonic = ($terminalNopat - $lastNopat) / $terminalNetInvestment

    $value = Present-Value $rows $terminalCash $r $g $Scenario.ExcessAssets
    $valueLowRate = Present-Value $rows $terminalCash ($r - [decimal]0.01) $g $Scenario.ExcessAssets
    $valueHighRate = Present-Value $rows $terminalCash ($r + [decimal]0.01) $g $Scenario.ExcessAssets

    # Sensitivity: hold Year 5 operating/capital ratios in the terminal year.
    $year5 = $rows[4]
    $prefadeOi = $terminalRevenue * $year5.OperatingMargin
    $prefadePretax = $prefadeOi - $terminalInterest
    $prefadeTax = if ($prefadePretax -gt [decimal]0) { $prefadePretax * $taxRate } else { [decimal]0 }
    $prefadeNi = $prefadePretax - $prefadeTax
    $prefadeDa = $terminalRevenue * $Scenario.DaRatio[4]
    $prefadeCapex = $terminalRevenue * $Scenario.CapexRatio[4]
    $prefadeWc = $terminalRevenue * $Scenario.WcRatio[4]
    $prefadeOther = $terminalRevenue * $Scenario.OtherRatio[4]
    $prefadeNetInvestment = $prefadeCapex - $prefadeDa + $prefadeWc + $prefadeOther
    $prefadeBorrowing = if ($UseBorrowing) { $L * $prefadeNetInvestment } else { [decimal]0 }
    $prefadeCash = $prefadeNi + $prefadeDa - $prefadeCapex - $prefadeWc - $prefadeOther + $prefadeBorrowing
    $prefadeValue = Present-Value $rows $prefadeCash $r $g $Scenario.ExcessAssets

    return [pscustomobject]@{
        Scenario = $Scenario; Rows = $rows; Value = $value
        ValueLowRate = $valueLowRate; ValueHighRate = $valueHighRate
        PrefadeCash = $prefadeCash; PrefadeValue = $prefadeValue
        Terminal = [pscustomobject]@{
            Revenue = $terminalRevenue; OperatingIncome = $terminalOi; OperatingMargin = $terminalOi / $terminalRevenue
            Interest = $terminalInterest; Tax = $terminalTax; NetIncome = $terminalNi
            Da = $terminalDa; Capex = $terminalCapex; WcInvestment = $terminalWcInvestment
            OtherReinvestment = $terminalOtherReinvestment; NetInvestment = $terminalNetInvestment
            NetBorrowing = $terminalBorrowing; OwnerCash = $terminalCash
            Nopat = $terminalNopat; ReinvestmentRate = $terminalReinvestmentRate
            GrowthOverReinvestment = $growthOverReinvestment; BalanceSheetRonic = $balanceSheetRonic
            OpeningInvestedCapital = $last.InvestedCapital
            ClosingInvestedCapital = $last.InvestedCapital + $terminalNetInvestment
        }
    }
}

function N([decimal]$Value) { return $Value.ToString('0.0', [System.Globalization.CultureInfo]::InvariantCulture) }
function P([decimal]$Value) { return ($Value * [decimal]100).ToString('0.00', [System.Globalization.CultureInfo]::InvariantCulture) + '%' }
function S([decimal]$Value) { return '$' + $Value.ToString('0.00', [System.Globalization.CultureInfo]::InvariantCulture) }

$probabilitySum = [decimal]0
foreach ($scenario in $scenarios) { $probabilitySum += $scenario.Probability }
if ($probabilitySum -ne [decimal]1) { throw "Probability sum is $probabilitySum, not 1." }

$models = @()
$weightedValue = [decimal]0

Write-Output "CONTROL|1+2=$control"
Write-Output "CONSTANTS|Treasury=$(P $treasury10Y)|ERP=$(P $impliedErp)|r=$(P $r)|g=$(P $g)|shares=$(N $shares)|excess=$(N $excessAssets)|L=$(P $L)|SepIC=$(N $sepInvestedCapital)|SepDebt=$(N $sepDebt)"
Write-Output "OPENING|StubRevenue=$(N $stubRevenue)|StubCapex=$(N $stubCapex)|StubDA=$(N $stubDa)|StubOther=$(N $stubOtherReinvestment)|StubNetInvestment=$(N $stubNetInvestment)|StubNetBorrowing=$(N $stubNetBorrowing)|OpeningIC=$(N $openingInvestedCapital)|OpeningDebt=$(N $openingDebt)|OpeningPPE=$(N $openingPpe)|OpeningWC=$(N $openingWorkingCapital)|OpeningOther=$(N $openingOtherOperatingNet)"
Write-Output "FY2026SEGMENTS|NA=$(N $fy2026Segments.NA)|INTL=$(N $fy2026Segments.INTL)|AWS=$(N $fy2026Segments.AWS)|TOTAL=$(N ($fy2026Segments.NA+$fy2026Segments.INTL+$fy2026Segments.AWS))"
Write-Output "RUNRATES|Q3AnnualRevenue=$(N $q3AnnualRevenue)|Q3OpMargin=$(P $q3OperatingMargin)|Q3AnnualCapex=$(N $q3AnnualCapex)|Q3AnnualDA=$(N $q3AnnualDa)|Q3Tax=$(P $q3TaxRate)|Q4GuideMidRevenue=$(N $q4GuidanceMidRevenue)|Q4GuideMidOpMargin=$(P $q4GuidanceMidOperatingMargin)|FY2025Tax=$(P $fy2025EffectiveTax)|TTMNopatEndIC=$(P $ttmNopatEndIc)"

foreach ($scenario in $scenarios) {
    $model = Build-Model $scenario $true
    $noBorrow = Build-Model $scenario $false
    $models += $model
    $weightedValue += $scenario.Probability * $model.Value.PerShare

    Write-Output "SCENARIO|$($scenario.Id)|$($scenario.Name)|Probability=$(P $scenario.Probability)|PerShare=$(S $model.Value.PerShare)|NoBorrowPerShare=$(S $noBorrow.Value.PerShare)|LowRate=$(S $model.ValueLowRate.PerShare)|HighRate=$(S $model.ValueHighRate.PerShare)|Year5Ratios=$(S $model.PrefadeValue.PerShare)|Assets=$(N $scenario.ExcessAssets)"
    Write-Output "CHECKPOINTS|Year1Revenue=$(N $model.Rows[0].Revenue)|Year1OpMargin=$(P $model.Rows[0].OperatingMargin)|Year1OwnerMargin=$(P ($model.Rows[0].OwnerCash/$model.Rows[0].Revenue))|Year5OwnerMargin=$(P ($model.Rows[4].OwnerCash/$model.Rows[4].Revenue))|Year10OwnerMargin=$(P ($model.Rows[9].OwnerCash/$model.Rows[9].Revenue))|Year10RevenueGrowth=$(P (($model.Rows[9].Revenue/$model.Rows[8].Revenue)-[decimal]1))"
    Write-Output 'SCHEDULE|Year|End|NARev|IntlRev|AWSRev|Revenue|OpIncome|OpMargin|Interest|Tax|NetIncome|DA|Capex|WCInv|OtherInv|NetInv|NetBorrow|OwnerCash|DF|PV'
    foreach ($row in $model.Rows) {
        Write-Output ("ROW|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16}|{17}|{18}|{19}" -f `
            $row.Year,$row.EndDate,(N $row.NaRevenue),(N $row.IntlRevenue),(N $row.AwsRevenue),(N $row.Revenue), `
            (N $row.OperatingIncome),(P $row.OperatingMargin),(N $row.Interest),(N $row.Tax),(N $row.NetIncome), `
            (N $row.Da),(N $row.Capex),(N $row.WcInvestment),(N $row.OtherReinvestment),(N $row.NetInvestment), `
            (N $row.NetBorrowing),(N $row.OwnerCash),($row.DiscountFactor.ToString('0.000000')),(N $row.PvOwnerCash))
    }
    Write-Output 'BALANCE|Year|End|PPE|WCBalance|OtherOpNet|InvestedCapital|Debt|OperatingEquity'
    foreach ($row in $model.Rows) {
        Write-Output ("BS|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}" -f $row.Year,$row.EndDate,(N $row.Ppe),(N $row.WorkingCapital),(N $row.OtherOperatingNet),(N $row.InvestedCapital),(N $row.Debt),(N $row.OperatingEquity))
    }
    Write-Output ("TERMINAL|Revenue={0}|OpIncome={1}|OpMargin={2}|Interest={3}|Tax={4}|NetIncome={5}|DA={6}|Capex={7}|WCInv={8}|OtherInv={9}|NetInv={10}|NetBorrow={11}|OwnerCash={12}|ReinvestmentRate={13}|gOverRate={14}|BSRONIC={15}|TV={16}|PVTV={17}|PVExplicit={18}|Equity={19}" -f `
        (N $model.Terminal.Revenue),(N $model.Terminal.OperatingIncome),(P $model.Terminal.OperatingMargin),(N $model.Terminal.Interest),(N $model.Terminal.Tax),(N $model.Terminal.NetIncome), `
        (N $model.Terminal.Da),(N $model.Terminal.Capex),(N $model.Terminal.WcInvestment),(N $model.Terminal.OtherReinvestment),(N $model.Terminal.NetInvestment),(N $model.Terminal.NetBorrowing), `
        (N $model.Terminal.OwnerCash),(P $model.Terminal.ReinvestmentRate),(P $model.Terminal.GrowthOverReinvestment),(P $model.Terminal.BalanceSheetRonic), `
        (N $model.Value.TerminalValue),(N $model.Value.PvTerminal),(N $model.Value.PvExplicit),(N $model.Value.EquityValue))
    Write-Output "TERMINALBS|OpeningIC=$(N $model.Terminal.OpeningInvestedCapital)|NetInvestment=$(N $model.Terminal.NetInvestment)|ClosingIC=$(N $model.Terminal.ClosingInvestedCapital)|DeltaNOPAT=$(N ($model.Terminal.Nopat-($model.Rows[9].OperatingIncome*([decimal]1-$taxRate))))"
}

Write-Output "WEIGHTED|PerShare=$(S $weightedValue)|ProbabilitySum=$($probabilitySum.ToString('0.000000000'))"
