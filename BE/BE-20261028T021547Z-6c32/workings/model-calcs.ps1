$ErrorActionPreference = 'Stop'

# All amounts are $ billions except per-share values, MW/GW, ratios, and shares.
# Known arithmetic test required by the analytical policy.
$known = [decimal]2 * [decimal]3
Write-Output "KNOWN_TEST|2 x 3|$known"

$r = [decimal]0.0919
$g = [decimal]0.0300
$shares = [decimal]325.188689
$openingNwc = [decimal]0.913876
$openingPpe = [decimal]0.539726
$openingOther = [decimal]0.383253
$stubRevenueCommon = (([decimal]4.4 + [decimal]4.6) / [decimal]2 - [decimal]3.052256) * [decimal]27 / [decimal]92
$stubOwnerCashCommon = $stubRevenueCommon * ([decimal]0.063840 / [decimal]3.829939)
$netExcessAssets = ([decimal]2.486702 + $stubOwnerCashCommon - [decimal]0.500) - [decimal]0.184995 - [decimal]0.002950

function Get-PresentValue {
    param([decimal]$Amount, [int]$Period, [decimal]$Rate)
    $factor = [decimal]1
    if ($Period -gt 0) {
        1..$Period | ForEach-Object { $factor = $factor * ([decimal]1 + $Rate) }
    }
    return $Amount / $factor
}

function New-Outcome {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal[]]$Gw,
        [decimal[]]$Asp,
        [decimal[]]$InstallRatio,
        [decimal[]]$ServiceYield,
        [decimal[]]$Electricity,
        [decimal[]]$ProductGm,
        [decimal[]]$InstallGm,
        [decimal[]]$ServiceGm,
        [decimal[]]$ElectricityGm,
        [decimal[]]$OpexRatio,
        [decimal[]]$RuptureCharge,
        [decimal[]]$InterestExpense,
        [decimal[]]$AffiliateLoss,
        [decimal[]]$TaxRate,
        [decimal[]]$NciRatio,
        [decimal[]]$DaRatio,
        [decimal[]]$CapexRatio,
        [decimal[]]$NwcRatio,
        [decimal[]]$OtherCapitalRatio,
        [decimal[]]$SbcRatio,
        [bool]$HasTerminal,
        [bool]$AddExcessAssets
    )

    $rows = @()
    $fleet = [decimal]1.8
    $priorNwc = $openingNwc
    $priorPpe = $openingPpe
    $priorOther = $openingOther
    $stagePv = [decimal]0

    for ($i = 0; $i -lt 10; $i++) {
        $t = $i + 1
        $product = $Gw[$i] * $Asp[$i]
        $installation = $product * $InstallRatio[$i]
        $averageFleet = $fleet + ($Gw[$i] / [decimal]2)
        $service = $averageFleet * $ServiceYield[$i]
        $fleet = $fleet + $Gw[$i]
        $revenue = $product + $installation + $service + $Electricity[$i]
        $grossProfit = ($product * $ProductGm[$i]) + ($installation * $InstallGm[$i]) + ($service * $ServiceGm[$i]) + ($Electricity[$i] * $ElectricityGm[$i])
        $opex = $revenue * $OpexRatio[$i]
        $operatingIncome = $grossProfit - $opex - $RuptureCharge[$i]
        $pretax = $operatingIncome - $InterestExpense[$i] - $AffiliateLoss[$i]
        if ($pretax -gt [decimal]0) { $tax = $pretax * $TaxRate[$i] } else { $tax = [decimal]0 }
        $netIncome = $pretax - $tax
        if ($netIncome -gt [decimal]0) { $nci = $revenue * $NciRatio[$i] } else { $nci = [decimal]0 }
        $netIncomeCommon = $netIncome - $nci
        $da = $revenue * $DaRatio[$i]
        $capex = $revenue * $CapexRatio[$i]
        $nwc = $revenue * $NwcRatio[$i]
        $wcInvestment = $nwc - $priorNwc
        $otherCapital = $revenue * $OtherCapitalRatio[$i]
        $otherReinvestment = $otherCapital - $priorOther
        $ppe = $priorPpe + $capex - $da
        $investedCapital = $nwc + $ppe + $otherCapital
        $ownerCash = $netIncomeCommon + $da - $capex - $wcInvestment - $otherReinvestment
        if ($revenue -ne [decimal]0) {
            $grossMargin = $grossProfit / $revenue
            $ownerCashMargin = $ownerCash / $revenue
        } else {
            $grossMargin = [decimal]0
            $ownerCashMargin = [decimal]0
        }
        # O4 restructures at the end of P3. Post-event operating assets belong to the estate;
        # no P4-P10 release is a receipt to common, whose recovery is modeled at zero.
        if (($Id -eq 'O4') -and ($t -gt 3)) {
            $wcInvestment = [decimal]0
            $otherReinvestment = [decimal]0
            $nwc = [decimal]0
            $ppe = [decimal]0
            $otherCapital = [decimal]0
            $investedCapital = [decimal]0
            $ownerCash = [decimal]0
            $ownerCashMargin = [decimal]0
        }
        $sbc = $revenue * $SbcRatio[$i]
        $pvOwnerCash = Get-PresentValue -Amount $ownerCash -Period $t -Rate $r
        $stagePv = $stagePv + $pvOwnerCash
        $date = "{0}-10-27" -f (2026 + $t)

        $rows += [pscustomobject]@{
            Id = $Id; Name = $Name; T = $t; Date = $date; Gw = $Gw[$i]; Asp = $Asp[$i]
            Product = $product; Installation = $installation; Service = $service; Electricity = $Electricity[$i]
            Revenue = $revenue; GrossProfit = $grossProfit; GrossMargin = $grossMargin
            Opex = $opex; RuptureCharge = $RuptureCharge[$i]; OperatingIncome = $operatingIncome
            InterestExpense = $InterestExpense[$i]; AffiliateLoss = $AffiliateLoss[$i]; Pretax = $pretax
            Tax = $tax; TaxRate = $TaxRate[$i]; NetIncomeCommon = $netIncomeCommon; Sbc = $sbc
            DA = $da; Capex = $capex; Nwc = $nwc; WorkingCapitalInvestment = $wcInvestment
            OtherCapital = $otherCapital; OtherReinvestment = $otherReinvestment; Ppe = $ppe
            InvestedCapital = $investedCapital; OwnerCash = $ownerCash; OwnerCashMargin = $ownerCashMargin
            ServiceGm = $ServiceGm[$i]; Fleet = $fleet; PvOwnerCash = $pvOwnerCash
        }
        $priorNwc = $nwc
        $priorPpe = $ppe
        $priorOther = $otherCapital
    }

    $terminalValue = [decimal]0
    $terminalPv = [decimal]0
    $terminalRevenue = [decimal]0
    $terminalNopat = [decimal]0
    $terminalNiCommon = [decimal]0
    $terminalDa = [decimal]0
    $terminalCapex = [decimal]0
    $terminalWcInvestment = [decimal]0
    $terminalOtherReinvestment = [decimal]0
    $terminalReinvestment = [decimal]0
    $terminalOwnerCash = [decimal]0
    $flowRonic = [decimal]0
    $balanceSheetRoic = [decimal]0
    $preFadePerShare = [decimal]0

    if ($HasTerminal) {
        $last = $rows[9]
        $terminalRevenue = $last.Revenue * ([decimal]1 + $g)
        $terminalNiCommon = $last.NetIncomeCommon * ([decimal]1 + $g)
        $terminalNopat = $last.OperatingIncome * ([decimal]1 - $last.TaxRate) * ([decimal]1 + $g)
        $terminalDa = $last.DA * ([decimal]1 + $g)
        $terminalCapex = $terminalDa + ($last.Ppe * $g)
        $terminalWcInvestment = $last.Nwc * $g
        $terminalOtherReinvestment = $last.OtherCapital * $g
        $terminalReinvestment = ($terminalCapex - $terminalDa) + $terminalWcInvestment + $terminalOtherReinvestment
        $terminalOwnerCash = $terminalNiCommon + $terminalDa - $terminalCapex - $terminalWcInvestment - $terminalOtherReinvestment
        $terminalValue = $terminalOwnerCash / ($r - $g)
        $terminalPv = Get-PresentValue -Amount $terminalValue -Period 10 -Rate $r
        $lastNopat = $last.OperatingIncome * ([decimal]1 - $last.TaxRate)
        if (($lastNopat -ne [decimal]0) -and ($terminalReinvestment -ne [decimal]0)) {
            $flowRonic = $g / ($terminalReinvestment / $lastNopat)
        } else {
            $flowRonic = [decimal]0
        }
        $balanceSheetRoic = ($last.OperatingIncome * ([decimal]1 - $last.TaxRate)) / $last.InvestedCapital

        # Terminal-only sensitivity: keep period-8 common-income and NOPAT margins instead of the P9-P10 fade.
        $pre = $rows[7]
        $preNiMargin = $pre.NetIncomeCommon / $pre.Revenue
        $preNopatMargin = ($pre.OperatingIncome * ([decimal]1 - $pre.TaxRate)) / $pre.Revenue
        $preNi11 = $terminalRevenue * $preNiMargin
        $preNopat11 = $terminalRevenue * $preNopatMargin
        $preIcRatio = $pre.InvestedCapital / $pre.Revenue
        $preIc10 = $last.Revenue * $preIcRatio
        $preReinvestment = $preIc10 * $g
        $preOwnerCash11 = $preNi11 - $preReinvestment
        $preTv = $preOwnerCash11 / ($r - $g)
        $preTvPv = Get-PresentValue -Amount $preTv -Period 10 -Rate $r
        $preEquity = $stagePv + $preTvPv
        if ($AddExcessAssets) { $preEquity = $preEquity + $netExcessAssets }
        $preFadePerShare = ($preEquity * [decimal]1000) / $shares
    }

    $unflooredEquity = $stagePv + $terminalPv
    if ($AddExcessAssets) { $unflooredEquity = $unflooredEquity + $netExcessAssets }
    if ($unflooredEquity -gt [decimal]0) { $equity = $unflooredEquity } else { $equity = [decimal]0 }
    $perShare = ($equity * [decimal]1000) / $shares

    $rateDown = $r - [decimal]0.01
    $rateUp = $r + [decimal]0.01
    $stagePvDown = [decimal]0
    $stagePvUp = [decimal]0
    foreach ($row in $rows) {
        $stagePvDown = $stagePvDown + (Get-PresentValue -Amount $row.OwnerCash -Period $row.T -Rate $rateDown)
        $stagePvUp = $stagePvUp + (Get-PresentValue -Amount $row.OwnerCash -Period $row.T -Rate $rateUp)
    }
    $terminalPvDown = [decimal]0
    $terminalPvUp = [decimal]0
    if ($HasTerminal) {
        $tvDown = $terminalOwnerCash / ($rateDown - $g)
        $tvUp = $terminalOwnerCash / ($rateUp - $g)
        $terminalPvDown = Get-PresentValue -Amount $tvDown -Period 10 -Rate $rateDown
        $terminalPvUp = Get-PresentValue -Amount $tvUp -Period 10 -Rate $rateUp
    }
    $equityDown = $stagePvDown + $terminalPvDown
    $equityUp = $stagePvUp + $terminalPvUp
    if ($AddExcessAssets) {
        $equityDown = $equityDown + $netExcessAssets
        $equityUp = $equityUp + $netExcessAssets
    }
    if ($equityDown -lt [decimal]0) { $equityDown = [decimal]0 }
    if ($equityUp -lt [decimal]0) { $equityUp = [decimal]0 }

    $summary = [pscustomobject]@{
        Id = $Id; Name = $Name; Probability = $Probability; StagePv = $stagePv; TerminalValue = $terminalValue
        TerminalPv = $terminalPv; UnflooredEquity = $unflooredEquity; Equity = $equity; PerShare = $perShare
        PerShareRateDown = ($equityDown * [decimal]1000) / $shares; PerShareRateUp = ($equityUp * [decimal]1000) / $shares
        PreFadePerShare = $preFadePerShare; TerminalRevenue = $terminalRevenue; TerminalNopat = $terminalNopat
        TerminalNiCommon = $terminalNiCommon; TerminalDa = $terminalDa; TerminalCapex = $terminalCapex
        TerminalWcInvestment = $terminalWcInvestment; TerminalOtherReinvestment = $terminalOtherReinvestment
        TerminalReinvestment = $terminalReinvestment; TerminalOwnerCash = $terminalOwnerCash
        FlowRonic = $flowRonic; BalanceSheetRoic = $balanceSheetRoic
    }
    return [pscustomobject]@{ Rows = $rows; Summary = $summary }
}

$electricity = @([decimal]0.040,[decimal]0.041,[decimal]0.042,[decimal]0.043,[decimal]0.044,[decimal]0.045,[decimal]0.046,[decimal]0.047,[decimal]0.048,[decimal]0.049)
$zero10 = @([decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)

$o1 = New-Outcome -Id 'O1' -Name 'Platform Scale' -Probability ([decimal]0.32) `
    -Gw @([decimal]1.80,[decimal]2.20,[decimal]2.60,[decimal]3.00,[decimal]3.40,[decimal]3.70,[decimal]3.90,[decimal]4.10,[decimal]4.25,[decimal]4.35) `
    -Asp @([decimal]3.05,[decimal]3.03,[decimal]3.01,[decimal]2.98,[decimal]2.95,[decimal]2.91,[decimal]2.87,[decimal]2.83,[decimal]2.79,[decimal]2.75) `
    -InstallRatio @([decimal]0.040,[decimal]0.038,[decimal]0.036,[decimal]0.034,[decimal]0.032,[decimal]0.030,[decimal]0.028,[decimal]0.026,[decimal]0.025,[decimal]0.025) `
    -ServiceYield @([decimal]0.145,[decimal]0.145,[decimal]0.145,[decimal]0.145,[decimal]0.145,[decimal]0.145,[decimal]0.145,[decimal]0.145,[decimal]0.145,[decimal]0.145) `
    -Electricity $electricity `
    -ProductGm @([decimal]0.380,[decimal]0.380,[decimal]0.380,[decimal]0.375,[decimal]0.370,[decimal]0.365,[decimal]0.360,[decimal]0.355,[decimal]0.350,[decimal]0.350) `
    -InstallGm @([decimal]-0.05,[decimal]-0.03,[decimal]0,[decimal]0.02,[decimal]0.03,[decimal]0.04,[decimal]0.05,[decimal]0.05,[decimal]0.05,[decimal]0.05) `
    -ServiceGm @([decimal]0.16,[decimal]0.17,[decimal]0.18,[decimal]0.19,[decimal]0.20,[decimal]0.20,[decimal]0.20,[decimal]0.20,[decimal]0.20,[decimal]0.20) `
    -ElectricityGm @([decimal]0.27,[decimal]0.27,[decimal]0.27,[decimal]0.26,[decimal]0.26,[decimal]0.26,[decimal]0.25,[decimal]0.25,[decimal]0.25,[decimal]0.25) `
    -OpexRatio @([decimal]0.155,[decimal]0.145,[decimal]0.135,[decimal]0.128,[decimal]0.123,[decimal]0.120,[decimal]0.120,[decimal]0.121,[decimal]0.123,[decimal]0.125) `
    -RuptureCharge $zero10 `
    -InterestExpense @([decimal]0.030,[decimal]0.030,[decimal]0.028,[decimal]0.025,[decimal]0.020,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015) `
    -AffiliateLoss @([decimal]0.010,[decimal]0.010,[decimal]0.010,[decimal]0.010,[decimal]0.005,[decimal]0.005,[decimal]0,[decimal]0,[decimal]0,[decimal]0) `
    -TaxRate @([decimal]0.01,[decimal]0.05,[decimal]0.12,[decimal]0.18,[decimal]0.21,[decimal]0.21,[decimal]0.21,[decimal]0.21,[decimal]0.21,[decimal]0.21) `
    -NciRatio @([decimal]0.0015,[decimal]0.0015,[decimal]0.0015,[decimal]0.0015,[decimal]0.0015,[decimal]0.0015,[decimal]0.0015,[decimal]0.0015,[decimal]0.0015,[decimal]0.0015) `
    -DaRatio @([decimal]0.014,[decimal]0.014,[decimal]0.014,[decimal]0.014,[decimal]0.014,[decimal]0.014,[decimal]0.014,[decimal]0.014,[decimal]0.014,[decimal]0.014) `
    -CapexRatio @([decimal]0.080,[decimal]0.065,[decimal]0.055,[decimal]0.045,[decimal]0.037,[decimal]0.032,[decimal]0.028,[decimal]0.025,[decimal]0.023,[decimal]0.0230) `
    -NwcRatio @([decimal]0.200,[decimal]0.190,[decimal]0.180,[decimal]0.170,[decimal]0.160,[decimal]0.150,[decimal]0.145,[decimal]0.140,[decimal]0.135,[decimal]0.130) `
    -OtherCapitalRatio @([decimal]0.080,[decimal]0.070,[decimal]0.060,[decimal]0.050,[decimal]0.045,[decimal]0.040,[decimal]0.035,[decimal]0.030,[decimal]0.0275,[decimal]0.025) `
    -SbcRatio @([decimal]0.050,[decimal]0.047,[decimal]0.044,[decimal]0.041,[decimal]0.039,[decimal]0.037,[decimal]0.035,[decimal]0.033,[decimal]0.031,[decimal]0.030) `
    -HasTerminal $true -AddExcessAssets $true

$o2 = New-Outcome -Id 'O2' -Name 'Bridge Niche' -Probability ([decimal]0.47) `
    -Gw @([decimal]1.70,[decimal]1.80,[decimal]1.60,[decimal]1.40,[decimal]1.20,[decimal]1.10,[decimal]1.00,[decimal]0.90,[decimal]0.85,[decimal]0.90) `
    -Asp @([decimal]3.00,[decimal]2.98,[decimal]2.95,[decimal]2.92,[decimal]2.90,[decimal]2.86,[decimal]2.82,[decimal]2.78,[decimal]2.73,[decimal]2.68) `
    -InstallRatio @([decimal]0.040,[decimal]0.038,[decimal]0.036,[decimal]0.034,[decimal]0.032,[decimal]0.030,[decimal]0.028,[decimal]0.026,[decimal]0.025,[decimal]0.025) `
    -ServiceYield @([decimal]0.145,[decimal]0.145,[decimal]0.145,[decimal]0.145,[decimal]0.145,[decimal]0.145,[decimal]0.145,[decimal]0.145,[decimal]0.145,[decimal]0.145) `
    -Electricity $electricity `
    -ProductGm @([decimal]0.350,[decimal]0.350,[decimal]0.340,[decimal]0.330,[decimal]0.320,[decimal]0.310,[decimal]0.300,[decimal]0.290,[decimal]0.280,[decimal]0.270) `
    -InstallGm @([decimal]-0.05,[decimal]-0.03,[decimal]-0.01,[decimal]0,[decimal]0.01,[decimal]0.02,[decimal]0.03,[decimal]0.03,[decimal]0.03,[decimal]0.03) `
    -ServiceGm @([decimal]0.15,[decimal]0.16,[decimal]0.16,[decimal]0.17,[decimal]0.17,[decimal]0.17,[decimal]0.17,[decimal]0.17,[decimal]0.16,[decimal]0.15) `
    -ElectricityGm @([decimal]0.27,[decimal]0.27,[decimal]0.26,[decimal]0.26,[decimal]0.26,[decimal]0.25,[decimal]0.25,[decimal]0.25,[decimal]0.25,[decimal]0.25) `
    -OpexRatio @([decimal]0.170,[decimal]0.168,[decimal]0.166,[decimal]0.164,[decimal]0.162,[decimal]0.160,[decimal]0.158,[decimal]0.156,[decimal]0.154,[decimal]0.152) `
    -RuptureCharge $zero10 `
    -InterestExpense @([decimal]0.030,[decimal]0.030,[decimal]0.028,[decimal]0.025,[decimal]0.020,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015) `
    -AffiliateLoss @([decimal]0.010,[decimal]0.010,[decimal]0.010,[decimal]0.010,[decimal]0.005,[decimal]0.005,[decimal]0,[decimal]0,[decimal]0,[decimal]0) `
    -TaxRate @([decimal]0.01,[decimal]0.01,[decimal]0.05,[decimal]0.10,[decimal]0.15,[decimal]0.18,[decimal]0.21,[decimal]0.21,[decimal]0.21,[decimal]0.21) `
    -NciRatio @([decimal]0.0015,[decimal]0.0015,[decimal]0.0015,[decimal]0.0015,[decimal]0.0015,[decimal]0.0015,[decimal]0.0015,[decimal]0.0015,[decimal]0.0015,[decimal]0.0015) `
    -DaRatio @([decimal]0.014,[decimal]0.014,[decimal]0.014,[decimal]0.014,[decimal]0.014,[decimal]0.014,[decimal]0.014,[decimal]0.014,[decimal]0.014,[decimal]0.014) `
    -CapexRatio @([decimal]0.060,[decimal]0.050,[decimal]0.040,[decimal]0.035,[decimal]0.041,[decimal]0.035,[decimal]0.030,[decimal]0.027,[decimal]0.024,[decimal]0.0215) `
    -NwcRatio @([decimal]0.200,[decimal]0.200,[decimal]0.210,[decimal]0.220,[decimal]0.230,[decimal]0.240,[decimal]0.250,[decimal]0.260,[decimal]0.270,[decimal]0.260) `
    -OtherCapitalRatio @([decimal]0.080,[decimal]0.075,[decimal]0.080,[decimal]0.090,[decimal]0.100,[decimal]0.110,[decimal]0.120,[decimal]0.130,[decimal]0.140,[decimal]0.137) `
    -SbcRatio @([decimal]0.052,[decimal]0.050,[decimal]0.048,[decimal]0.046,[decimal]0.044,[decimal]0.042,[decimal]0.040,[decimal]0.038,[decimal]0.036,[decimal]0.035) `
    -HasTerminal $true -AddExcessAssets $true

$o3 = New-Outcome -Id 'O3' -Name 'Quality Reset' -Probability ([decimal]0.17) `
    -Gw @([decimal]1.40,[decimal]0.55,[decimal]0.45,[decimal]0.55,[decimal]0.65,[decimal]0.75,[decimal]0.85,[decimal]0.95,[decimal]1.00,[decimal]1.00) `
    -Asp @([decimal]3.00,[decimal]2.90,[decimal]2.85,[decimal]2.82,[decimal]2.79,[decimal]2.75,[decimal]2.72,[decimal]2.68,[decimal]2.64,[decimal]2.60) `
    -InstallRatio @([decimal]0.050,[decimal]0.050,[decimal]0.045,[decimal]0.040,[decimal]0.038,[decimal]0.036,[decimal]0.034,[decimal]0.032,[decimal]0.030,[decimal]0.030) `
    -ServiceYield @([decimal]0.145,[decimal]0.130,[decimal]0.120,[decimal]0.120,[decimal]0.125,[decimal]0.130,[decimal]0.135,[decimal]0.138,[decimal]0.140,[decimal]0.140) `
    -Electricity $electricity `
    -ProductGm @([decimal]0.320,[decimal]0.200,[decimal]0.220,[decimal]0.250,[decimal]0.280,[decimal]0.300,[decimal]0.300,[decimal]0.300,[decimal]0.300,[decimal]0.300) `
    -InstallGm @([decimal]-0.10,[decimal]-0.15,[decimal]-0.10,[decimal]-0.05,[decimal]0,[decimal]0.01,[decimal]0.02,[decimal]0.03,[decimal]0.03,[decimal]0.03) `
    -ServiceGm @([decimal]0.12,[decimal]0,[decimal]0.05,[decimal]0.08,[decimal]0.10,[decimal]0.12,[decimal]0.14,[decimal]0.15,[decimal]0.15,[decimal]0.15) `
    -ElectricityGm @([decimal]0.25,[decimal]0.20,[decimal]0.20,[decimal]0.22,[decimal]0.23,[decimal]0.24,[decimal]0.25,[decimal]0.25,[decimal]0.25,[decimal]0.25) `
    -OpexRatio @([decimal]0.180,[decimal]0.220,[decimal]0.200,[decimal]0.180,[decimal]0.170,[decimal]0.160,[decimal]0.160,[decimal]0.160,[decimal]0.165,[decimal]0.165) `
    -RuptureCharge @([decimal]0.250,[decimal]0.200,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0) `
    -InterestExpense @([decimal]0.030,[decimal]0.030,[decimal]0.028,[decimal]0.025,[decimal]0.020,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015) `
    -AffiliateLoss @([decimal]0.010,[decimal]0.010,[decimal]0.010,[decimal]0.010,[decimal]0.005,[decimal]0.005,[decimal]0,[decimal]0,[decimal]0,[decimal]0) `
    -TaxRate @([decimal]0,[decimal]0,[decimal]0,[decimal]0.01,[decimal]0.01,[decimal]0.05,[decimal]0.10,[decimal]0.15,[decimal]0.18,[decimal]0.21) `
    -NciRatio @([decimal]0.0015,[decimal]0.0015,[decimal]0.0015,[decimal]0.0015,[decimal]0.0015,[decimal]0.0015,[decimal]0.0015,[decimal]0.0015,[decimal]0.0015,[decimal]0.0015) `
    -DaRatio @([decimal]0.014,[decimal]0.016,[decimal]0.016,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015,[decimal]0.015) `
    -CapexRatio @([decimal]0.060,[decimal]0.045,[decimal]0.035,[decimal]0.030,[decimal]0.027,[decimal]0.025,[decimal]0.023,[decimal]0.022,[decimal]0.021,[decimal]0.048) `
    -NwcRatio @([decimal]0.220,[decimal]0.450,[decimal]0.500,[decimal]0.420,[decimal]0.360,[decimal]0.320,[decimal]0.280,[decimal]0.240,[decimal]0.210,[decimal]0.190) `
    -OtherCapitalRatio @([decimal]0.100,[decimal]0.200,[decimal]0.220,[decimal]0.180,[decimal]0.150,[decimal]0.120,[decimal]0.100,[decimal]0.080,[decimal]0.065,[decimal]0.055) `
    -SbcRatio @([decimal]0.055,[decimal]0.060,[decimal]0.058,[decimal]0.055,[decimal]0.052,[decimal]0.048,[decimal]0.045,[decimal]0.042,[decimal]0.040,[decimal]0.038) `
    -HasTerminal $true -AddExcessAssets $true

$o4 = New-Outcome -Id 'O4' -Name 'Creditor Reset' -Probability ([decimal]0.04) `
    -Gw @([decimal]1.20,[decimal]0.50,[decimal]0.20,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0) `
    -Asp @([decimal]2.90,[decimal]2.70,[decimal]2.50,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0) `
    -InstallRatio @([decimal]0.050,[decimal]0.050,[decimal]0.040,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0) `
    -ServiceYield @([decimal]0.145,[decimal]0.120,[decimal]0.080,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0) `
    -Electricity @([decimal]0.040,[decimal]0.030,[decimal]0.020,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0) `
    -ProductGm @([decimal]0.250,[decimal]0.100,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0) `
    -InstallGm @([decimal]-0.15,[decimal]-0.25,[decimal]-0.30,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0) `
    -ServiceGm @([decimal]0.05,[decimal]-0.10,[decimal]-0.30,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0) `
    -ElectricityGm @([decimal]0.20,[decimal]0.10,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0) `
    -OpexRatio @([decimal]0.220,[decimal]0.300,[decimal]0.400,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0) `
    -RuptureCharge @([decimal]0.300,[decimal]0.500,[decimal]0.800,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0) `
    -InterestExpense @([decimal]0.030,[decimal]0.050,[decimal]0.100,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0) `
    -AffiliateLoss @([decimal]0.010,[decimal]0.020,[decimal]0.030,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0) `
    -TaxRate $zero10 -NciRatio $zero10 `
    -DaRatio @([decimal]0.014,[decimal]0.020,[decimal]0.030,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0) `
    -CapexRatio @([decimal]0.080,[decimal]0.050,[decimal]0.030,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0) `
    -NwcRatio @([decimal]0.220,[decimal]0.180,[decimal]0.100,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0) `
    -OtherCapitalRatio @([decimal]0.100,[decimal]0.060,[decimal]0.020,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0) `
    -SbcRatio @([decimal]0.060,[decimal]0.070,[decimal]0.080,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0) `
    -HasTerminal $false -AddExcessAssets $false

$all = @($o1,$o2,$o3,$o4)
foreach ($outcome in $all) {
    Write-Output "SCHEDULE|$($outcome.Summary.Id)|$($outcome.Summary.Name)"
    Write-Output 'T|Date|GW|ASP_bn_per_GW|Product|Install|Service|Electricity|Revenue|GrossMargin|Opex|Rupture|OpIncome|Interest|AffiliateLoss|Tax|NICommon|SBC|D&A|Capex|WCInv|OtherReinv|OwnerCash|OCMargin|NWC|NetPPE|OtherCapital|InvestedCapital|PV'
    foreach ($row in $outcome.Rows) {
        Write-Output ("{0}|{1}|{2:N3}|{3:N3}|{4:N3}|{5:N3}|{6:N3}|{7:N3}|{8:N3}|{9:P2}|{10:N3}|{11:N3}|{12:N3}|{13:N3}|{14:N3}|{15:N3}|{16:N3}|{17:N3}|{18:N3}|{19:N3}|{20:N3}|{21:N3}|{22:N3}|{23:P2}|{24:N3}|{25:N3}|{26:N3}|{27:N3}|{28:N3}" -f $row.T,$row.Date,$row.Gw,$row.Asp,$row.Product,$row.Installation,$row.Service,$row.Electricity,$row.Revenue,$row.GrossMargin,$row.Opex,$row.RuptureCharge,$row.OperatingIncome,$row.InterestExpense,$row.AffiliateLoss,$row.Tax,$row.NetIncomeCommon,$row.Sbc,$row.DA,$row.Capex,$row.WorkingCapitalInvestment,$row.OtherReinvestment,$row.OwnerCash,$row.OwnerCashMargin,$row.Nwc,$row.Ppe,$row.OtherCapital,$row.InvestedCapital,$row.PvOwnerCash)
    }
    $s = $outcome.Summary
    Write-Output ("TERMINAL|{0}|Revenue={1:N3}|NOPAT={2:N3}|NICommon={3:N3}|D&A={4:N3}|Capex={5:N3}|WCInv={6:N3}|OtherReinv={7:N3}|TotalReinv={8:N3}|OwnerCash={9:N3}|FlowRONIC={10:P2}|BSROIC={11:P2}" -f $s.Id,$s.TerminalRevenue,$s.TerminalNopat,$s.TerminalNiCommon,$s.TerminalDa,$s.TerminalCapex,$s.TerminalWcInvestment,$s.TerminalOtherReinvestment,$s.TerminalReinvestment,$s.TerminalOwnerCash,$s.FlowRonic,$s.BalanceSheetRoic)
    Write-Output ("VALUE|{0}|StagePV={1:N3}|TV={2:N3}|TVPV={3:N3}|UnflooredEquity={4:N3}|Equity={5:N3}|PerShare={6:N2}|rMinus100={7:N2}|rPlus100={8:N2}|PreFade={9:N2}" -f $s.Id,$s.StagePv,$s.TerminalValue,$s.TerminalPv,$s.UnflooredEquity,$s.Equity,$s.PerShare,$s.PerShareRateDown,$s.PerShareRateUp,$s.PreFadePerShare)
}

$weighted = [decimal]0
foreach ($outcome in $all) { $weighted = $weighted + ($outcome.Summary.Probability * $outcome.Summary.PerShare) }
Write-Output ("WEIGHTED|PerShare={0:N2}|ProbabilitySum={1}" -f $weighted,([decimal]0.32+[decimal]0.47+[decimal]0.17+[decimal]0.04))

# Partition-test calculations.
$o1FirstFive = [decimal]0
$o1SecondFive = [decimal]0
for ($i=0; $i -lt 5; $i++) { $o1FirstFive = $o1FirstFive + $o1.Rows[$i].Gw }
for ($i=5; $i -lt 10; $i++) { $o1SecondFive = $o1SecondFive + $o1.Rows[$i].Gw }
Write-Output ("TEST|O1|AcceptedGW_P1_5={0}|AcceptedGW_P6_10={1}|OCM_P4={2:P2}|OCM_P5={3:P2}|OCM_P10={4:P2}|ServiceGM_P4={5:P2}|ServiceGM_P5={6:P2}|ServiceGM_P10={7:P2}" -f $o1FirstFive,$o1SecondFive,$o1.Rows[3].OwnerCashMargin,$o1.Rows[4].OwnerCashMargin,$o1.Rows[9].OwnerCashMargin,$o1.Rows[3].ServiceGm,$o1.Rows[4].ServiceGm,$o1.Rows[9].ServiceGm)
Write-Output ("TEST|O2|OCM_P4={0:P2}|OCM_P5={1:P2}|OCM_P10={2:P2}|ServiceGM_P4={3:P2}|ServiceGM_P5={4:P2}|ServiceGM_P10={5:P2}" -f $o2.Rows[3].OwnerCashMargin,$o2.Rows[4].OwnerCashMargin,$o2.Rows[9].OwnerCashMargin,$o2.Rows[3].ServiceGm,$o2.Rows[4].ServiceGm,$o2.Rows[9].ServiceGm)
Write-Output ("TEST|O3|OwnerCash_P1={0:N3}|OwnerCash_P2={1:N3}|Charges_P1_2={2:N3}" -f $o3.Rows[0].OwnerCash,$o3.Rows[1].OwnerCash,($o3.Rows[0].RuptureCharge+$o3.Rows[1].RuptureCharge))
Write-Output ("TEST|O4|OwnerCash_P1={0:N3}|OwnerCash_P2={1:N3}|OwnerCash_P3={2:N3}|DefaultEnd=P3|Recovery=0" -f $o4.Rows[0].OwnerCash,$o4.Rows[1].OwnerCash,$o4.Rows[2].OwnerCash)

# Valuation-date stub from September 30 balance sheet through October 27.
$q4GuideMid = ([decimal]4.4 + [decimal]4.6) / [decimal]2 - [decimal]3.052256
$stubRevenue = $q4GuideMid * [decimal]27 / [decimal]92
$ttmOwnerCashMargin = [decimal]0.063840 / [decimal]3.829939
$stubOwnerCash = $stubRevenue * $ttmOwnerCashMargin
$valuationDateCash = [decimal]2.486702 + $stubOwnerCash
$valuationDateExcess = $valuationDateCash - [decimal]0.500
$netExcessCheck = $valuationDateExcess - [decimal]0.184995 - [decimal]0.002950
Write-Output ("STUB|Q4GuideMid={0:N6}|RevenueOct1_27={1:N6}|TTMOCMargin={2:P4}|OwnerCashOct1_27={3:N6}|CashAtDate={4:N6}|ExcessAtDate={5:N6}|NetExcessAfterNonconvertDebtLike={6:N6}" -f $q4GuideMid,$stubRevenue,$ttmOwnerCashMargin,$stubOwnerCash,$valuationDateCash,$valuationDateExcess,$netExcessCheck)

