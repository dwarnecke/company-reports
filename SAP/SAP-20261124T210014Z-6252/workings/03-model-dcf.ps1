# SAP model-stage DCF. Currency inputs and outputs are EUR millions unless stated.
# All arithmetic used for valuation is [decimal]. Discount factors are built by
# repeated division; [math]::Pow is not used.

# Discount-rate and valuation inputs
[decimal]$treasury10Year = 0.0492       # U.S. Treasury, 11/23/2026
[decimal]$equityRiskPremium = 0.0441    # Damodaran, 11/1/2026, TTM adjusted payout
[decimal]$discountRate = $treasury10Year + $equityRiskPremium
[decimal]$shares = 1157
[decimal]$openingDebt = 8550
[decimal]$bookEquity = 46461
[decimal]$cashAtQ3 = 9364
[decimal]$liquidCurrentInvestments = 1311
[decimal]$equityAndAssociateInvestments = 6716
[decimal]$minimumOperatingCash = 788
[decimal]$techWolfReserve = 500
[decimal]$excessAssets = $cashAtQ3 + $liquidCurrentInvestments + $equityAndAssociateInvestments - $minimumOperatingCash - $techWolfReserve
[decimal]$openingInvestedCapital = $openingDebt + $bookEquity - $excessAssets
[decimal]$debtShare = $openingDebt / $openingInvestedCapital
[decimal]$interestRate = 0.055
[decimal]$nonControllingShare = 0.015

# Baseline and first-period bridge inputs
[decimal]$ttmRevenue = 39387
[decimal]$ttmAtsRevenue = 35266
[decimal]$ttmServicesRevenue = 4121
[decimal]$ttmNormalizedOperatingIncome = 11089
[decimal]$ttmNormalizedTaxRate = 0.29
[decimal]$fy2026Revenue = 40701
[decimal]$fy2026ServicesRevenue = 4100
[decimal]$fy2026AtsRevenue = $fy2026Revenue - $fy2026ServicesRevenue
[decimal]$nineMonth2026Revenue = 29703
[decimal]$nineMonth2026ServicesRevenue = 3055
[decimal]$nineMonth2026AtsRevenue = $nineMonth2026Revenue - $nineMonth2026ServicesRevenue
[decimal]$q4Revenue = $fy2026Revenue - $nineMonth2026Revenue
[decimal]$q4ServicesRevenue = $fy2026ServicesRevenue - $nineMonth2026ServicesRevenue
[decimal]$q4AtsRevenue = $fy2026AtsRevenue - $nineMonth2026AtsRevenue
[decimal]$remainingQ4Days = 37
[decimal]$q4Days = 92
[decimal]$fy2027DaysInPeriod1 = 328
[decimal]$daysInYear = 365

# Opening operating balance sheet. Operating liabilities, leases and pensions
# are netted into these operating balances. Excess assets are held separately.
# Q3 operating current assets (receivables 6,976 + other non-financial assets
# 3,339 + tax assets 804) less operating current liabilities (trade payables
# 3,002 + tax liabilities 1,571 + other non-financial liabilities 4,218 +
# provisions 108 + contract liabilities 8,158) = -5,938.
[decimal]$openingNetWorkingCapital = -5938
[decimal]$openingLongTermNetOperatingAssets = $openingInvestedCapital - $openingNetWorkingCapital

[decimal[]]$taxRates = @(0.290, 0.290, 0.285, 0.280, 0.2775, 0.275, 0.2725, 0.270, 0.270, 0.270)

$scenarios = @(
    [ordered]@{
        Id = 'A'; Name = 'Integrated Suite'; Probability = [decimal]0.30
        Fy2027AtsGrowth = [decimal]0.14; Fy2027ServicesGrowth = [decimal]0.03
        AtsGrowth = [decimal[]]@(0.12,0.10,0.08,0.07,0.06,0.05,0.045,0.040,0.035)
        ServicesGrowth = [decimal[]]@(0.03,0.03,0.025,0.02,0.02,0.015,0.015,0.01,0.01)
        OperatingMargin = [decimal[]]@(0.285,0.295,0.305,0.315,0.320,0.320,0.318,0.315,0.312,0.310)
        AtsSegmentMargin = [decimal[]]@(0.405,0.410,0.415,0.420,0.425,0.425,0.424,0.422,0.420,0.418)
        ServicesSegmentMargin = [decimal[]]@(0.100,0.105,0.110,0.112,0.115,0.117,0.118,0.120,0.120,0.120)
        SbcRatio = [decimal[]]@(0.038,0.037,0.036,0.035,0.034,0.033,0.032,0.031,0.030,0.030)
        DaRatio = [decimal[]]@(0.032,0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.025,0.025)
        CapexRatio = [decimal[]]@(0.018,0.019,0.020,0.021,0.021,0.021,0.020,0.020,0.020,0.020)
        WorkingCapitalRatio = [decimal[]]@(0.0050,0.0045,0.0040,0.0035,0.0030,0.0025,0.0020,0.0015,0.0010,0.0010)
        OtherReinvestmentRatio = [decimal[]]@(0.035,0.035,0.032,0.030,0.028,0.026,0.024,0.022,0.020,0.020)
        LongTermGrowth = [decimal]0.030; ReturnOnNewCapital = [decimal]0.150
    },
    [ordered]@{
        Id = 'B'; Name = 'Migration Utility'; Probability = [decimal]0.45
        Fy2027AtsGrowth = [decimal]0.09; Fy2027ServicesGrowth = [decimal]0.00
        AtsGrowth = [decimal[]]@(0.08,0.07,0.06,0.05,0.045,0.040,0.035,0.030,0.0275)
        ServicesGrowth = [decimal[]]@(0.00,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01)
        OperatingMargin = [decimal[]]@(0.285,0.292,0.295,0.295,0.294,0.293,0.292,0.291,0.290,0.290)
        AtsSegmentMargin = [decimal[]]@(0.400,0.402,0.403,0.403,0.402,0.401,0.400,0.400,0.400,0.400)
        ServicesSegmentMargin = [decimal[]]@(0.100,0.100,0.102,0.102,0.102,0.102,0.102,0.102,0.102,0.102)
        SbcRatio = [decimal[]]@(0.038,0.037,0.036,0.035,0.034,0.033,0.032,0.031,0.030,0.030)
        DaRatio = [decimal[]]@(0.032,0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.025,0.025)
        CapexRatio = [decimal[]]@(0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018)
        WorkingCapitalRatio = [decimal[]]@(0.0050,0.0045,0.0040,0.0035,0.0030,0.0025,0.0020,0.0015,0.0010,0.0010)
        OtherReinvestmentRatio = [decimal[]]@(0.025,0.025,0.023,0.021,0.020,0.019,0.018,0.017,0.015,0.015)
        LongTermGrowth = [decimal]0.025; ReturnOnNewCapital = [decimal]0.125
    },
    [ordered]@{
        Id = 'C'; Name = 'Open Interface'; Probability = [decimal]0.20
        Fy2027AtsGrowth = [decimal]0.04; Fy2027ServicesGrowth = [decimal]0.02
        AtsGrowth = [decimal[]]@(0.03,0.02,0.01,0.01,0.015,0.020,0.0225,0.025,0.025)
        ServicesGrowth = [decimal[]]@(0.02,0.02,0.01,0.01,0.01,0.01,0.01,0.01,0.01)
        OperatingMargin = [decimal[]]@(0.265,0.250,0.245,0.245,0.247,0.249,0.250,0.250,0.250,0.250)
        AtsSegmentMargin = [decimal[]]@(0.380,0.365,0.355,0.352,0.352,0.353,0.354,0.355,0.355,0.355)
        ServicesSegmentMargin = [decimal[]]@(0.080,0.075,0.075,0.080,0.085,0.090,0.095,0.100,0.100,0.100)
        SbcRatio = [decimal[]]@(0.040,0.040,0.038,0.037,0.036,0.035,0.034,0.033,0.032,0.032)
        DaRatio = [decimal[]]@(0.033,0.033,0.032,0.031,0.030,0.029,0.028,0.027,0.027,0.027)
        CapexRatio = [decimal[]]@(0.020,0.021,0.022,0.022,0.022,0.022,0.022,0.022,0.022,0.022)
        WorkingCapitalRatio = [decimal[]]@(0.0070,0.0060,0.0050,0.0045,0.0040,0.0035,0.0030,0.0025,0.0020,0.0020)
        OtherReinvestmentRatio = [decimal[]]@(0.040,0.040,0.038,0.035,0.033,0.031,0.029,0.027,0.025,0.025)
        LongTermGrowth = [decimal]0.0225; ReturnOnNewCapital = [decimal]0.105
    },
    [ordered]@{
        Id = 'D'; Name = 'Trust Reset'; Probability = [decimal]0.05
        Fy2027AtsGrowth = [decimal]-0.08; Fy2027ServicesGrowth = [decimal]0.05
        AtsGrowth = [decimal[]]@(-0.05,0.00,0.02,0.03,0.03,0.03,0.03,0.03,0.03)
        ServicesGrowth = [decimal[]]@(0.08,0.04,0.02,0.01,0.01,0.01,0.01,0.01,0.01)
        OperatingMargin = [decimal[]]@(0.220,0.150,0.180,0.210,0.230,0.240,0.245,0.248,0.250,0.250)
        AtsSegmentMargin = [decimal[]]@(0.340,0.280,0.310,0.330,0.340,0.348,0.352,0.354,0.355,0.355)
        ServicesSegmentMargin = [decimal[]]@(0.050,0.000,0.030,0.050,0.060,0.070,0.075,0.080,0.080,0.080)
        SbcRatio = [decimal[]]@(0.045,0.050,0.045,0.040,0.038,0.036,0.035,0.034,0.033,0.032)
        DaRatio = [decimal[]]@(0.033,0.034,0.034,0.033,0.032,0.031,0.030,0.029,0.028,0.028)
        CapexRatio = [decimal[]]@(0.025,0.028,0.026,0.025,0.024,0.023,0.022,0.022,0.022,0.022)
        WorkingCapitalRatio = [decimal[]]@(0.010,0.015,0.010,0.007,0.005,0.004,0.003,0.002,0.002,0.002)
        OtherReinvestmentRatio = [decimal[]]@(0.020,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015)
        LongTermGrowth = [decimal]0.020; ReturnOnNewCapital = $discountRate
    }
)

# Decimal-arithmetic control.
[decimal]$control = [decimal]2 + [decimal]3
if ($control -ne [decimal]5) { throw "Decimal control failed" }
[decimal]$probabilityCheck = 0
foreach ($scenario in $scenarios) { $probabilityCheck += [decimal]$scenario.Probability }
if ($probabilityCheck -ne [decimal]1) { throw "Probability check failed: $probabilityCheck" }

function Invoke-Scenario {
    param(
        [hashtable]$Scenario,
        [decimal]$Rate,
        [bool]$NoNewBorrowing = $false,
        [bool]$HoldPreFadeRatios = $false
    )

    [decimal]$ats = ($q4AtsRevenue * $remainingQ4Days / $q4Days) +
        ($fy2026AtsRevenue * (1 + [decimal]$Scenario.Fy2027AtsGrowth) * $fy2027DaysInPeriod1 / $daysInYear)
    [decimal]$services = ($q4ServicesRevenue * $remainingQ4Days / $q4Days) +
        ($fy2026ServicesRevenue * (1 + [decimal]$Scenario.Fy2027ServicesGrowth) * $fy2027DaysInPeriod1 / $daysInYear)

    [decimal]$debt = $openingDebt
    [decimal]$nwc = $openingNetWorkingCapital
    [decimal]$longTermNoa = $openingLongTermNetOperatingAssets
    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    [decimal]$priorRevenue = $ttmRevenue
    $rows = @()

    for ($period = 1; $period -le 10; $period++) {
        $index = $period - 1
        if ($period -gt 1) {
            $ats *= (1 + [decimal]$Scenario.AtsGrowth[$period - 2])
            $services *= (1 + [decimal]$Scenario.ServicesGrowth[$period - 2])
        }
        [decimal]$revenue = $ats + $services
        [decimal]$revenueGrowth = ($revenue / $priorRevenue) - 1

        $ratioIndex = $index
        if ($HoldPreFadeRatios -and $period -ge 4) { $ratioIndex = 2 }
        [decimal]$operatingMargin = [decimal]$Scenario.OperatingMargin[$ratioIndex]
        [decimal]$atsSegmentMargin = [decimal]$Scenario.AtsSegmentMargin[$index]
        [decimal]$servicesSegmentMargin = [decimal]$Scenario.ServicesSegmentMargin[$index]
        [decimal]$sbcRatio = [decimal]$Scenario.SbcRatio[$index]
        [decimal]$daRatio = [decimal]$Scenario.DaRatio[$ratioIndex]
        [decimal]$capexRatio = [decimal]$Scenario.CapexRatio[$ratioIndex]
        [decimal]$workingCapitalRatio = [decimal]$Scenario.WorkingCapitalRatio[$ratioIndex]
        [decimal]$otherReinvestmentRatio = [decimal]$Scenario.OtherReinvestmentRatio[$index]

        [decimal]$atsSegmentProfit = $ats * $atsSegmentMargin
        [decimal]$servicesSegmentProfit = $services * $servicesSegmentMargin
        [decimal]$ebit = $revenue * $operatingMargin
        [decimal]$unallocatedCost = $atsSegmentProfit + $servicesSegmentProfit - $ebit
        [decimal]$sbc = $revenue * $sbcRatio
        [decimal]$interest = $debt * $interestRate
        [decimal]$profitBeforeTax = $ebit - $interest
        [decimal]$tax = 0
        if ($profitBeforeTax -gt 0) { $tax = $profitBeforeTax * $taxRates[$index] }
        [decimal]$profitAfterTax = $profitBeforeTax - $tax
        [decimal]$commonNetIncome = $profitAfterTax * (1 - $nonControllingShare)

        [decimal]$da = $revenue * $daRatio
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$workingCapitalInvestment = $revenue * $workingCapitalRatio
        [decimal]$otherReinvestment = $revenue * $otherReinvestmentRatio
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment

        [decimal]$periodDebtShare = $debtShare
        if ($NoNewBorrowing) { $periodDebtShare = 0 }
        if (($Scenario.Id -eq 'D') -and ($period -le 3)) { $periodDebtShare = 0 }
        [decimal]$netBorrowing = $periodDebtShare * $netInvestment
        [decimal]$ownerCashFlow = $commonNetIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        $discountFactor = $discountFactor / (1 + $Rate)
        [decimal]$presentValue = $ownerCashFlow * $discountFactor
        $pvExplicit += $presentValue

        $nwc += $workingCapitalInvestment
        $longTermNoa += $capex - $da + $otherReinvestment
        [decimal]$noa = $nwc + $longTermNoa
        $debt += $netBorrowing
        [decimal]$operatingEquity = $noa - $debt
        [decimal]$balanceCheck = $noa - $debt - $operatingEquity

        $rows += [pscustomobject]@{
            Period = $period; AtsRevenue = $ats; ServicesRevenue = $services; Revenue = $revenue; RevenueGrowth = $revenueGrowth
            AtsSegmentProfit = $atsSegmentProfit; ServicesSegmentProfit = $servicesSegmentProfit; UnallocatedCost = $unallocatedCost
            Ebit = $ebit; OperatingMargin = $operatingMargin; Sbc = $sbc; Interest = $interest; Tax = $tax; CommonNetIncome = $commonNetIncome
            Da = $da; Capex = $capex; WorkingCapitalInvestment = $workingCapitalInvestment; OtherReinvestment = $otherReinvestment
            NetInvestment = $netInvestment; NetBorrowing = $netBorrowing; OwnerCashFlow = $ownerCashFlow
            DiscountFactor = $discountFactor; PresentValue = $presentValue
            Nwc = $nwc; LongTermNoa = $longTermNoa; Noa = $noa; Debt = $debt; OperatingEquity = $operatingEquity; BalanceCheck = $balanceCheck
        }
        $priorRevenue = $revenue
    }

    [decimal]$terminalMargin = [decimal]$Scenario.OperatingMargin[9]
    if ($HoldPreFadeRatios) { $terminalMargin = [decimal]$Scenario.OperatingMargin[2] }
    [decimal]$g = [decimal]$Scenario.LongTermGrowth
    [decimal]$rSpread = [decimal]$Scenario.ReturnOnNewCapital - $discountRate
    [decimal]$terminalReturnOnCapital = $Rate + $rSpread
    [decimal]$revenue11 = [decimal]$rows[9].Revenue * (1 + $g)
    [decimal]$ebit11 = $revenue11 * $terminalMargin
    [decimal]$nopat11 = $ebit11 * (1 - $taxRates[9])
    [decimal]$netInvestment11 = ($g / $terminalReturnOnCapital) * $nopat11
    [decimal]$terminalDebtShare = $debtShare
    if ($NoNewBorrowing) { $terminalDebtShare = 0 }
    [decimal]$netBorrowing11 = $terminalDebtShare * $netInvestment11
    [decimal]$interest11 = [decimal]$rows[9].Debt * $interestRate
    [decimal]$profitBeforeTax11 = $ebit11 - $interest11
    [decimal]$tax11 = 0
    if ($profitBeforeTax11 -gt 0) { $tax11 = $profitBeforeTax11 * $taxRates[9] }
    [decimal]$commonNetIncome11 = ($profitBeforeTax11 - $tax11) * (1 - $nonControllingShare)
    [decimal]$ownerCashFlow11 = $commonNetIncome11 - $netInvestment11 + $netBorrowing11
    [decimal]$terminalValue = $ownerCashFlow11 / ($Rate - $g)
    [decimal]$pvTerminalValue = $terminalValue * [decimal]$rows[9].DiscountFactor
    [decimal]$unflooredEquityValue = $pvExplicit + $pvTerminalValue + $excessAssets
    [decimal]$flooredEquityValue = $unflooredEquityValue
    if ($flooredEquityValue -lt 0) { $flooredEquityValue = 0 }
    [decimal]$perShare = $flooredEquityValue / $shares
    [decimal]$unflooredPerShare = $unflooredEquityValue / $shares

    return [pscustomobject]@{
        Scenario = $Scenario; Rows = $rows; Rate = $Rate; PvExplicit = $pvExplicit; TerminalReturnOnCapital = $terminalReturnOnCapital
        Nopat11 = $nopat11; NetInvestment11 = $netInvestment11; ReinvestmentShare = $netInvestment11 / $nopat11
        OwnerCashFlow11 = $ownerCashFlow11; TerminalValue = $terminalValue; PvTerminalValue = $pvTerminalValue
        UnflooredEquityValue = $unflooredEquityValue; FlooredEquityValue = $flooredEquityValue
        PerShare = $perShare; UnflooredPerShare = $unflooredPerShare
    }
}

function Format-Number([decimal]$Value) { return ('{0:N1}' -f $Value) }
function Format-Percent([decimal]$Value) { return ('{0:P1}' -f $Value) }
function Format-Factor([decimal]$Value) { return ('{0:N4}' -f $Value) }

[decimal]$pastNopat = $ttmNormalizedOperatingIncome * (1 - $ttmNormalizedTaxRate)
[decimal]$pastRoic = $pastNopat / $openingInvestedCapital
Write-Output ("Decimal control: 2 + 3 = {0}; probability sum = {1:N2}" -f $control, $probabilityCheck)
Write-Output ("r={0:P2}; Treasury={1:P2}; ERP={2:P2}; shares={3:N0}; excess assets={4:N1}; L={5:P3}; TTM ROIC={6:P2}" -f $discountRate,$treasury10Year,$equityRiskPremium,$shares,$excessAssets,$debtShare,$pastRoic)

$baseResults = @{}
foreach ($scenario in $scenarios) {
    $result = Invoke-Scenario -Scenario $scenario -Rate $discountRate
    $baseResults[$scenario.Id] = $result
    Write-Output ""
    Write-Output ("SCENARIO {0}: {1}" -f $scenario.Id, $scenario.Name)
    Write-Output "Income and segment schedule"
    Write-Output "|P|ATS rev|Services rev|Total rev|Growth|ATS seg profit|Services seg profit|Unallocated cost|EBIT|Op margin|SBC expense|Interest|Tax|NI common|"
    Write-Output "|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"
    foreach ($row in $result.Rows) {
        Write-Output ("|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|" -f $row.Period,(Format-Number $row.AtsRevenue),(Format-Number $row.ServicesRevenue),(Format-Number $row.Revenue),(Format-Percent $row.RevenueGrowth),(Format-Number $row.AtsSegmentProfit),(Format-Number $row.ServicesSegmentProfit),(Format-Number $row.UnallocatedCost),(Format-Number $row.Ebit),(Format-Percent $row.OperatingMargin),(Format-Number $row.Sbc),(Format-Number $row.Interest),(Format-Number $row.Tax),(Format-Number $row.CommonNetIncome))
    }
    Write-Output "Cash-flow schedule"
    Write-Output "|P|D&A|Capex|WC investment|Other reinvestment|Net investment|Net borrowing|Owner cash flow|Discount factor|PV|"
    Write-Output "|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|"
    foreach ($row in $result.Rows) {
        Write-Output ("|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|" -f $row.Period,(Format-Number $row.Da),(Format-Number $row.Capex),(Format-Number $row.WorkingCapitalInvestment),(Format-Number $row.OtherReinvestment),(Format-Number $row.NetInvestment),(Format-Number $row.NetBorrowing),(Format-Number $row.OwnerCashFlow),(Format-Factor $row.DiscountFactor),(Format-Number $row.PresentValue))
    }
    Write-Output "Operating balance-sheet schedule"
    Write-Output "|P|Net working capital|Long-term net operating assets|Net operating assets|Debt|Operating equity|Balance check|"
    Write-Output "|---:|---:|---:|---:|---:|---:|---:|"
    foreach ($row in $result.Rows) {
        Write-Output ("|{0}|{1}|{2}|{3}|{4}|{5}|{6}|" -f $row.Period,(Format-Number $row.Nwc),(Format-Number $row.LongTermNoa),(Format-Number $row.Noa),(Format-Number $row.Debt),(Format-Number $row.OperatingEquity),(Format-Number $row.BalanceCheck))
    }
    Write-Output ("Summary: PV explicit={0}; P11 NOPAT={1}; P11 reinvestment={2} ({3} of NOPAT); P11 owner CF={4}; R={5}; terminal value={6}; PV terminal={7}; excess={8}; equity={9}; unfloored/share={10}; floored/share={11}" -f (Format-Number $result.PvExplicit),(Format-Number $result.Nopat11),(Format-Number $result.NetInvestment11),(Format-Percent $result.ReinvestmentShare),(Format-Number $result.OwnerCashFlow11),(Format-Percent $result.TerminalReturnOnCapital),(Format-Number $result.TerminalValue),(Format-Number $result.PvTerminalValue),(Format-Number $excessAssets),(Format-Number $result.FlooredEquityValue),(Format-Number $result.UnflooredPerShare),(Format-Number $result.PerShare))
}

Write-Output ""
Write-Output "SENSITIVITIES"
Write-Output "|ID|Base -100bp|Base +100bp|No new borrowing|Pre-fade ratios held|"
Write-Output "|---|---:|---:|---:|---:|"
foreach ($scenario in $scenarios) {
    [decimal]$lowerRate = $discountRate - 0.01
    [decimal]$higherRate = $discountRate + 0.01
    $low = Invoke-Scenario -Scenario $scenario -Rate $lowerRate
    $high = Invoke-Scenario -Scenario $scenario -Rate $higherRate
    $noBorrow = Invoke-Scenario -Scenario $scenario -Rate $discountRate -NoNewBorrowing $true
    $preFade = Invoke-Scenario -Scenario $scenario -Rate $discountRate -HoldPreFadeRatios $true
    Write-Output ("|{0}|{1:N2}|{2:N2}|{3:N2}|{4:N2}|" -f $scenario.Id,$low.PerShare,$high.PerShare,$noBorrow.PerShare,$preFade.PerShare)
}

Write-Output ""
Write-Output "OUTCOME VALUES"
Write-Output "|ID|Name|Probability|Per-share value|Probability-weighted contribution|"
Write-Output "|---|---|---:|---:|---:|"
[decimal]$weightedValue = 0
foreach ($scenario in $scenarios) {
    $result = $baseResults[$scenario.Id]
    [decimal]$contribution = [decimal]$scenario.Probability * [decimal]$result.PerShare
    $weightedValue += $contribution
    Write-Output ("|{0}|{1}|{2:P0}|{3:N2}|{4:N2}|" -f $scenario.Id,$scenario.Name,[decimal]$scenario.Probability,[decimal]$result.PerShare,$contribution)
}
Write-Output ("Probability-weighted value per share: {0:N2}" -f $weightedValue)
