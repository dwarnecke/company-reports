# CoreWeave (CRWV) model-stage DCF
# Units: USD millions except per-share amounts, GW/MW, percentages and dates.
# All valuation arithmetic is [decimal]; [math] is not used for discounting.

$ErrorActionPreference = 'Stop'
$inv = [System.Globalization.CultureInfo]::InvariantCulture

function F([decimal]$x, [int]$n = 1) { $x.ToString("N$n", $inv) }
function P([decimal]$x, [int]$n = 1) { ($x * [decimal]100).ToString("N$n", $inv) + '%' }
function MinD([decimal]$a, [decimal]$b) { if ($a -lt $b) { $a } else { $b } }

# Required arithmetic smoke test.
$smoke = ([decimal]7 / [decimal]4) + [decimal]0.25
if ($smoke -ne [decimal]2) { throw 'Decimal arithmetic smoke test failed.' }

# Common constants.
$valuationDate = [datetime]'2026-11-10'
$treasury10Y = [decimal]0.0488 # Treasury Daily Par Yield Curve, 2026-11-09
$impliedERP = [decimal]0.0441 # Damodaran monthly implied ERP, 2026-11-01, TTM adjusted payout
$r = $treasury10Y + $impliedERP
if ($r -ne [decimal]0.0929) { throw 'Hurdle-rate addition failed.' }
$shares = [decimal]616.370916
$excessAssets = [decimal]3539

# June 30, 2026 filed operating balance sheet.
$openingDebt = [decimal]35068
$openingTotalAssets = [decimal]77070
$openingEquity = [decimal]5024
$openingInvestedCapital = $openingTotalAssets - $excessAssets - ($openingTotalAssets - $openingEquity - $openingDebt)
$L = $openingDebt / $openingInvestedCapital
$openingNetPPE = [decimal]46736
$openingNWC = [decimal]2541 + [decimal]567 - [decimal]3633 - [decimal]6424 - [decimal]9692
$openingOtherNetOperatingAssets = $openingInvestedCapital - $openingNetPPE - $openingNWC
$openingFederalNOL = [decimal]4300
$federalRate = [decimal]0.21
$stateRate = [decimal]0.02
$lossPeriodMinimumTaxPctRevenue = [decimal]0.01

# Management/reference observations used in the period-1 comparisons.
$fy26RevenueGuideMid = ([decimal]13000 + [decimal]13300) / [decimal]2
$fy26AdjustedOperatingMarginMid = (([decimal]1275 + [decimal]1375) / [decimal]2) / $fy26RevenueGuideMid
$fy26CompanyCapexGuideMid = ([decimal]37000 + [decimal]39000) / [decimal]2
$q3RevenueAnnualized = [decimal]3700 * [decimal]4
$q3AdjustedOperatingMargin = [decimal]379 / [decimal]3700
$q2CompanyCapexAnnualized = [decimal]9400 * [decimal]4
$q2DAAnnualized = [decimal]1400 * [decimal]4
$q2TaxEffectiveRate = [decimal]-0.11
$exitARRTarget = ([decimal]20000 + [decimal]21000) / [decimal]2

function New-Outcome {
    param(
        [string]$ID, [string]$Name, [decimal]$Probability,
        [decimal[]]$ActiveGW, [decimal[]]$InfraPricePerMW, [decimal[]]$PlatformShare,
        [decimal[]]$TopTwoShare, [decimal[]]$EBITMargin, [decimal[]]$DAPct,
        [decimal[]]$CapexPct, [decimal[]]$WCPct, [decimal[]]$OtherPct,
        [decimal[]]$SBCPct, [decimal[]]$InterestRate, [decimal[]]$LenderShare,
        [decimal[]]$ImpairmentPct, [int]$DefaultPeriod, [decimal]$TerminalGrowth,
        [decimal]$TerminalRONIC, [int]$PreFadePeriod
    )
    foreach ($arr in @($ActiveGW,$InfraPricePerMW,$PlatformShare,$TopTwoShare,$EBITMargin,$DAPct,$CapexPct,$WCPct,$OtherPct,$SBCPct,$InterestRate,$LenderShare,$ImpairmentPct)) {
        if ($arr.Count -ne 10) { throw "$ID has an input array that is not ten periods long." }
    }
    [pscustomobject]@{
        ID=$ID; Name=$Name; Probability=$Probability; ActiveGW=$ActiveGW; InfraPrice=$InfraPricePerMW;
        PlatformShare=$PlatformShare; TopTwoShare=$TopTwoShare; EBITMargin=$EBITMargin; DAPct=$DAPct;
        CapexPct=$CapexPct; WCPct=$WCPct; OtherPct=$OtherPct; SBCPct=$SBCPct;
        InterestRate=$InterestRate; LenderShare=$LenderShare; ImpairmentPct=$ImpairmentPct;
        DefaultPeriod=$DefaultPeriod; TerminalGrowth=$TerminalGrowth; TerminalRONIC=$TerminalRONIC;
        PreFadePeriod=$PreFadePeriod
    }
}

$outcomes = @(
    (New-Outcome -ID 'O1' -Name 'Platform compounding' -Probability ([decimal]0.14) `
        -ActiveGW ([decimal[]]@(2.50,3.50,4.80,6.20,7.40,8.20,8.80,9.30,9.65,9.60)) `
        -InfraPricePerMW ([decimal[]]@(10.10,10.20,10.30,10.35,10.40,10.45,10.50,10.50,10.50,10.50)) `
        -PlatformShare ([decimal[]]@(0.04,0.07,0.10,0.13,0.16,0.18,0.20,0.22,0.24,0.25)) `
        -TopTwoShare ([decimal[]]@(0.58,0.53,0.48,0.44,0.41,0.39,0.37,0.35,0.34,0.33)) `
        -EBITMargin ([decimal[]]@(0.03,0.09,0.15,0.21,0.26,0.28,0.27,0.24,0.23,0.22)) `
        -DAPct ([decimal[]]@(0.35,0.34,0.32,0.30,0.28,0.27,0.26,0.25,0.24,0.23)) `
        -CapexPct ([decimal[]]@(1.60,1.15,0.78,0.58,0.44,0.34,0.27,0.23,0.22,0.215)) `
        -WCPct ([decimal[]]@(-0.25,-0.10,-0.03,0.00,0.01,0.015,0.015,0.01,0.01,0.01)) `
        -OtherPct ([decimal[]]@(0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005)) `
        -SBCPct ([decimal[]]@(0.05,0.045,0.04,0.035,0.03,0.028,0.025,0.023,0.022,0.02)) `
        -InterestRate ([decimal[]]@(0.09,0.085,0.08,0.075,0.07,0.065,0.06,0.06,0.06,0.06)) `
        -LenderShare ([decimal[]]@($L,$L,$L,$L,$L,$L,$L,$L,$L,$L)) `
        -ImpairmentPct ([decimal[]]@(0,0,0,0,0,0,0,0,0,0)) -DefaultPeriod 0 `
        -TerminalGrowth ([decimal]0.01) -TerminalRONIC $r -PreFadePeriod 6),
    (New-Outcome -ID 'O2' -Name 'Contracted utility' -Probability ([decimal]0.29) `
        -ActiveGW ([decimal[]]@(2.40,3.30,4.30,5.30,6.20,7.00,7.60,8.00,8.25,8.40)) `
        -InfraPricePerMW ([decimal[]]@(9.80,9.70,9.60,9.40,9.20,9.00,8.80,8.70,8.60,8.50)) `
        -PlatformShare ([decimal[]]@(0.04,0.05,0.06,0.07,0.08,0.09,0.10,0.11,0.115,0.12)) `
        -TopTwoShare ([decimal[]]@(0.60,0.57,0.54,0.51,0.49,0.47,0.45,0.44,0.43,0.42)) `
        -EBITMargin ([decimal[]]@(0.01,0.07,0.13,0.18,0.22,0.22,0.18,0.17,0.16,0.15)) `
        -DAPct ([decimal[]]@(0.36,0.35,0.34,0.33,0.32,0.31,0.31,0.31,0.30,0.30)) `
        -CapexPct ([decimal[]]@(1.50,1.05,0.70,0.52,0.42,0.35,0.32,0.29,0.28,0.275)) `
        -WCPct ([decimal[]]@(-0.25,-0.08,-0.02,0,0.005,0.01,0.01,0.01,0.01,0.01)) `
        -OtherPct ([decimal[]]@(0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005)) `
        -SBCPct ([decimal[]]@(0.05,0.045,0.04,0.035,0.03,0.028,0.025,0.023,0.022,0.02)) `
        -InterestRate ([decimal[]]@(0.095,0.09,0.085,0.08,0.075,0.07,0.0675,0.065,0.065,0.065)) `
        -LenderShare ([decimal[]]@($L,$L,$L,$L,$L,$L,$L,$L,$L,$L)) `
        -ImpairmentPct ([decimal[]]@(0,0,0,0,0,0,0,0,0,0)) -DefaultPeriod 0 `
        -TerminalGrowth ([decimal]0.005) -TerminalRONIC ([decimal]0.08) -PreFadePeriod 6),
    (New-Outcome -ID 'O3' -Name 'Capital treadmill' -Probability ([decimal]0.33) `
        -ActiveGW ([decimal[]]@(2.60,3.80,5.20,6.80,8.20,9.50,10.60,11.50,12.20,12.59)) `
        -InfraPricePerMW ([decimal[]]@(9.60,9.50,9.30,9.00,8.70,8.40,8.10,7.90,7.70,7.50)) `
        -PlatformShare ([decimal[]]@(0.04,0.05,0.06,0.07,0.08,0.09,0.10,0.11,0.115,0.12)) `
        -TopTwoShare ([decimal[]]@(0.60,0.56,0.52,0.49,0.47,0.45,0.44,0.43,0.42,0.41)) `
        -EBITMargin ([decimal[]]@(0.00,0.06,0.12,0.18,0.18,0.20,0.20,0.19,0.19,0.19)) `
        -DAPct ([decimal[]]@(0.36,0.36,0.37,0.37,0.37,0.37,0.37,0.36,0.36,0.35)) `
        -CapexPct ([decimal[]]@(1.80,1.50,1.10,0.85,0.65,0.55,0.50,0.47,0.45,0.43)) `
        -WCPct ([decimal[]]@(-0.20,-0.05,0,0.01,0.01,0.01,0.01,0.01,0.01,0.01)) `
        -OtherPct ([decimal[]]@(0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005)) `
        -SBCPct ([decimal[]]@(0.05,0.045,0.04,0.035,0.03,0.028,0.025,0.023,0.022,0.02)) `
        -InterestRate ([decimal[]]@(0.10,0.10,0.0975,0.095,0.095,0.0925,0.09,0.09,0.09,0.09)) `
        -LenderShare ([decimal[]]@($L,$L,$L,$L,$L,$L,$L,$L,$L,$L)) `
        -ImpairmentPct ([decimal[]]@(0,0,0,0,0,0,0,0,0,0)) -DefaultPeriod 0 `
        -TerminalGrowth ([decimal]0.005) -TerminalRONIC ([decimal]0.008) -PreFadePeriod 6),
    (New-Outcome -ID 'O4' -Name 'Recontracting squeeze' -Probability ([decimal]0.14) `
        -ActiveGW ([decimal[]]@(2.40,3.20,3.80,3.40,2.60,2.50,2.55,2.60,2.65,2.67)) `
        -InfraPricePerMW ([decimal[]]@(9.50,9.50,9.20,8.50,7.50,7.00,7.00,7.00,7.00,7.00)) `
        -PlatformShare ([decimal[]]@(0.04,0.05,0.06,0.07,0.08,0.08,0.08,0.08,0.08,0.08)) `
        -TopTwoShare ([decimal[]]@(0.62,0.60,0.58,0.56,0.54,0.52,0.50,0.48,0.47,0.46)) `
        -EBITMargin ([decimal[]]@(0.00,0.04,0.05,0.00,0.05,0.03,-0.02,0.12,0.095,0.085)) `
        -DAPct ([decimal[]]@(0.38,0.40,0.42,0.45,0.50,0.50,0.45,0.40,0.36,0.32)) `
        -CapexPct ([decimal[]]@(0.90,0.55,0.35,0.15,0.10,0.10,0.15,0.25,0.275,0.30)) `
        -WCPct ([decimal[]]@(-0.20,-0.05,0.02,0.08,0.10,0.06,0.02,0.01,0.01,0.01)) `
        -OtherPct ([decimal[]]@(0.01,0.01,0.01,0.02,0.02,0.02,0.01,0.01,0.01,0.01)) `
        -SBCPct ([decimal[]]@(0.05,0.05,0.045,0.04,0.035,0.03,0.03,0.025,0.025,0.02)) `
        -InterestRate ([decimal[]]@(0.10,0.11,0.12,0.13,0.14,0.14,0.12,0.11,0.10,0.10)) `
        -LenderShare ([decimal[]]@($L,$L,$L,$L,$L,$L,$L,$L,$L,$L)) `
        -ImpairmentPct ([decimal[]]@(0,0,0,0,0.12,0,0,0,0,0)) -DefaultPeriod 0 `
        -TerminalGrowth ([decimal]0) -TerminalRONIC ([decimal]0.06) -PreFadePeriod 6),
    (New-Outcome -ID 'O5' -Name 'Balance-sheet break' -Probability ([decimal]0.10) `
        -ActiveGW ([decimal[]]@(2.20,1.00,0,0,0,0,0,0,0,0)) `
        -InfraPricePerMW ([decimal[]]@(8.50,5.00,0,0,0,0,0,0,0,0)) `
        -PlatformShare ([decimal[]]@(0.04,0.04,0,0,0,0,0,0,0,0)) `
        -TopTwoShare ([decimal[]]@(0.65,0.70,0,0,0,0,0,0,0,0)) `
        -EBITMargin ([decimal[]]@(-0.09,-0.30,0,0,0,0,0,0,0,0)) `
        -DAPct ([decimal[]]@(0.40,0.45,0,0,0,0,0,0,0,0)) `
        -CapexPct ([decimal[]]@(0.40,0.10,0,0,0,0,0,0,0,0)) `
        -WCPct ([decimal[]]@(0.05,0.10,0,0,0,0,0,0,0,0)) `
        -OtherPct ([decimal[]]@(0.02,0.02,0,0,0,0,0,0,0,0)) `
        -SBCPct ([decimal[]]@(0.05,0.04,0,0,0,0,0,0,0,0)) `
        -InterestRate ([decimal[]]@(0.12,0.18,0,0,0,0,0,0,0,0)) `
        -LenderShare ([decimal[]]@($L,0,0,0,0,0,0,0,0,0)) `
        -ImpairmentPct ([decimal[]]@(0,0.50,0,0,0,0,0,0,0,0)) -DefaultPeriod 2 `
        -TerminalGrowth ([decimal]0) -TerminalRONIC ([decimal]0) -PreFadePeriod 0)
)

$probSum = [decimal]0
foreach ($o in $outcomes) { $probSum += $o.Probability }
if ($probSum -ne [decimal]1) { throw "Outcome probabilities sum to $probSum." }

function Get-TaxExpense {
    param([decimal]$Revenue,[decimal]$PreTax,[ref]$NOL)
    if ($PreTax -le 0) { return $Revenue * $lossPeriodMinimumTaxPctRevenue }
    $maxNOLUse = $PreTax * [decimal]0.80
    $nolUse = MinD $NOL.Value $maxNOLUse
    $NOL.Value = $NOL.Value - $nolUse
    $federalTaxable = $PreTax - $nolUse
    return ($federalTaxable * $federalRate) + ($PreTax * $stateRate)
}

function Get-DiscountFactor([decimal]$rate,[int]$period) {
    $factor = [decimal]1
    1..$period | ForEach-Object { $factor = $factor * ([decimal]1 + $rate) }
    return $factor
}

function Forecast-Outcome($o) {
    $rows = @()
    $debt = $openingDebt
    $netPPE = $openingNetPPE
    $nwc = $openingNWC
    $otherNetAssets = $openingOtherNetOperatingAssets
    $nol = $openingFederalNOL
    $previousActive = [decimal]1.70
    $previousRevenue = [decimal]0
    $peakActive = $previousActive
    $peakRevenue = [decimal]0
    $cumulativeNBP8To10 = [decimal]0
    $pvReceipts = [decimal]0

    for ($i=0; $i -lt 10; $i++) {
        $p = $i + 1
        $endDate = $valuationDate.AddYears($p).ToString('yyyy-MM-dd')
        $active = $o.ActiveGW[$i]
        $avgActive = ($previousActive + $active) / [decimal]2
        $infraRevenue = if ($active -eq 0 -and $previousActive -eq 0) { [decimal]0 } else { $avgActive * [decimal]1000 * $o.InfraPrice[$i] }
        $platformRevenue = if ($o.PlatformShare[$i] -eq 0) { [decimal]0 } else { $infraRevenue * $o.PlatformShare[$i] / ([decimal]1 - $o.PlatformShare[$i]) }
        $revenue = $infraRevenue + $platformRevenue
        $growth = if ($i -eq 0) { $null } elseif ($previousRevenue -eq 0) { [decimal]-1 } else { ($revenue / $previousRevenue) - [decimal]1 }
        $ebit = $revenue * $o.EBITMargin[$i]
        $sbc = $revenue * $o.SBCPct[$i]
        $da = $revenue * $o.DAPct[$i]
        $interest = $debt * $o.InterestRate[$i]
        $preTax = $ebit - $interest
        $tax = Get-TaxExpense -Revenue $revenue -PreTax $preTax -NOL ([ref]$nol)
        $netIncome = $preTax - $tax
        $capex = $revenue * $o.CapexPct[$i]
        $wcInvestment = $revenue * $o.WCPct[$i]
        $otherInvestment = $revenue * $o.OtherPct[$i]
        $netInvestment = $capex - $da + $wcInvestment + $otherInvestment
        $netBorrowing = $o.LenderShare[$i] * $netInvestment
        if (($debt + $netBorrowing) -lt 0) { $netBorrowing = -$debt }
        $endingDebt = $debt + $netBorrowing
        $impairment = $netPPE * $o.ImpairmentPct[$i]
        $endingNetPPE = $netPPE + $capex - $da - $impairment
        if ($endingNetPPE -lt 0) { $endingNetPPE = [decimal]0 }
        $endingNWC = $nwc + $wcInvestment
        $endingOther = $otherNetAssets + $otherInvestment
        $endingIC = $endingNetPPE + $endingNWC + $endingOther
        $ownerCapital = $endingIC - $endingDebt
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherInvestment + $netBorrowing
        $ownerCashMargin = if ($revenue -eq 0) { [decimal]0 } else { $ownerCash / $revenue }
        $valuedReceipt = if ($o.DefaultPeriod -gt 0 -and $p -ge $o.DefaultPeriod) { [decimal]0 } else { $ownerCash }
        $discountFactor = Get-DiscountFactor $r $p
        $pv = $valuedReceipt / $discountFactor
        $pvReceipts += $pv
        if ($p -ge 8) { $cumulativeNBP8To10 += $netBorrowing }
        if ($active -gt $peakActive) { $peakActive = $active }
        if ($revenue -gt $peakRevenue) { $peakRevenue = $revenue }
        $activeDrop = if ($peakActive -eq 0) { [decimal]0 } else { [decimal]1 - ($active / $peakActive) }
        $revenueDrop = if ($peakRevenue -eq 0) { [decimal]0 } else { [decimal]1 - ($revenue / $peakRevenue) }

        $rows += [pscustomobject]@{
            ID=$o.ID; Period=$p; EndDate=$endDate; ActiveGW=$active; AvgActiveGW=$avgActive;
            InfraPricePerMW=$o.InfraPrice[$i]; InfrastructureRevenue=$infraRevenue; PlatformRevenue=$platformRevenue;
            Revenue=$revenue; Growth=$growth; PlatformShare=$o.PlatformShare[$i]; TopTwoShare=$o.TopTwoShare[$i];
            EBITMargin=$o.EBITMargin[$i]; EBIT=$ebit; SBC=$sbc; DA=$da; OpeningDebt=$debt;
            InterestRate=$o.InterestRate[$i]; Interest=$interest; PreTax=$preTax; Tax=$tax; NetIncome=$netIncome;
            Capex=$capex; WCInvestment=$wcInvestment; OtherInvestment=$otherInvestment; NetInvestment=$netInvestment;
            LenderShare=$o.LenderShare[$i]; NetBorrowing=$netBorrowing; EndingDebt=$endingDebt;
            Impairment=$impairment; ImpairmentPct=$o.ImpairmentPct[$i]; EndingNetPPE=$endingNetPPE;
            EndingNWC=$endingNWC; EndingOtherNetAssets=$endingOther; EndingInvestedCapital=$endingIC;
            OwnerCapital=$ownerCapital; OwnerCash=$ownerCash; OwnerCashMargin=$ownerCashMargin;
            ValuedReceipt=$valuedReceipt; DiscountFactor=$discountFactor; PV=$pv; ActiveDropFromPeak=$activeDrop;
            RevenueDropFromPeak=$revenueDrop;
            DefaultEvent=if ($o.DefaultPeriod -eq $p) { 1 } else { 0 };
            O5Pass=if ($o.DefaultPeriod -eq $p) { 1 } else { 0 };
            O4Pass=0; O1Pass=0; O2Pass=0; Assigned=''; CumulativeNBP8To10=$cumulativeNBP8To10
        }
        $previousActive = $active
        $previousRevenue = $revenue
        $debt = $endingDebt
        $netPPE = $endingNetPPE
        $nwc = $endingNWC
        $otherNetAssets = $endingOther
    }

    # Partition tests, with the rule's precedence.
    for ($i=0; $i -lt 10; $i++) {
        $p = $i + 1
        $impairmentTrigger = $rows[$i].ImpairmentPct -ge [decimal]0.10
        $contractionTrigger = $false
        if ($p -ge 5) {
            $prior = $rows[$i-1]
            $contractionTrigger = ($rows[$i].ActiveDropFromPeak -ge [decimal]0.20 -and $prior.ActiveDropFromPeak -ge [decimal]0.20 -and $rows[$i].RevenueDropFromPeak -ge [decimal]0.20 -and $prior.RevenueDropFromPeak -ge [decimal]0.20)
        }
        $rows[$i].O4Pass = if ($impairmentTrigger -or $contractionTrigger) { 1 } else { 0 }
    }
    $o1Static = ($rows[6].PlatformShare -ge [decimal]0.15 -and $rows[6].TopTwoShare -le [decimal]0.40)
    $o1Cash = $true
    $o2Cash = $true
    $cum = [decimal]0
    foreach ($idx in 7..9) {
        if ($rows[$idx].OwnerCashMargin -lt [decimal]0.10 -or $rows[$idx].NetBorrowing -gt 0) { $o1Cash = $false }
        $cum += $rows[$idx].NetBorrowing
        if ($rows[$idx].OwnerCashMargin -lt [decimal]0.03) { $o2Cash = $false }
    }
    $noPrimaryRefreshFunding = $true # forecasted P8-P10 refresh is funded by operations/customer liabilities
    $o1Final = $o1Static -and $o1Cash
    $o2Final = $o2Cash -and ($cum -le 0) -and $noPrimaryRefreshFunding
    $anyO5 = @($rows | Where-Object O5Pass -eq 1).Count -gt 0
    $anyO4 = @($rows | Where-Object O4Pass -eq 1).Count -gt 0
    if ($o1Final) { $rows[9].O1Pass = 1 }
    if ($o2Final) { $rows[9].O2Pass = 1 }
    $assigned = if ($anyO5) { 'O5' } elseif ($anyO4) { 'O4' } elseif ($o1Final) { 'O1' } elseif ($o2Final) { 'O2' } else { 'O3' }
    $rows[9].Assigned = $assigned

    # Terminal-year economics from P10; no terminal value after a balance-sheet break.
    $terminal = $null
    $terminalValue = [decimal]0
    $preFadeTV = [decimal]0
    if ($o.DefaultPeriod -eq 0) {
        $p10 = $rows[9]
        $terminalRevenue = $p10.Revenue * ([decimal]1 + $o.TerminalGrowth)
        $terminalEBIT = $terminalRevenue * $o.EBITMargin[9]
        $terminalNOPAT = $terminalEBIT * ([decimal]1 - ($federalRate + $stateRate))
        $terminalReinvestmentRate = if ($o.TerminalGrowth -eq 0) { [decimal]0 } else { $o.TerminalGrowth / $o.TerminalRONIC }
        $terminalNetInvestment = $terminalNOPAT * $terminalReinvestmentRate
        $terminalDA = $terminalRevenue * $o.DAPct[9]
        $terminalWC = $terminalRevenue * $o.WCPct[9]
        $terminalOther = $terminalRevenue * $o.OtherPct[9]
        $terminalCapex = $terminalDA + $terminalNetInvestment - $terminalWC - $terminalOther
        if ($terminalCapex -lt 0) { $terminalCapex = [decimal]0 }
        $terminalNB = $o.LenderShare[9] * $terminalNetInvestment
        $terminalInterest = $p10.EndingDebt * $o.InterestRate[9]
        $terminalPreTax = $terminalEBIT - $terminalInterest
        $terminalTax = if ($terminalPreTax -gt 0) { $terminalPreTax * ($federalRate + $stateRate) } else { $terminalRevenue * $lossPeriodMinimumTaxPctRevenue }
        $terminalNI = $terminalPreTax - $terminalTax
        $terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWC - $terminalOther + $terminalNB
        $terminalValue = $terminalOwnerCash / ($r - $o.TerminalGrowth)
        $terminalIC = $p10.EndingInvestedCapital + $terminalNetInvestment
        $p10NOPAT = $p10.EBIT * ([decimal]1 - ($federalRate + $stateRate))
        $bsRONIC = if ($terminalNetInvestment -eq 0) { [decimal]0 } else { ($terminalNOPAT - $p10NOPAT) / $terminalNetInvestment }
        $matureROIC = if ($terminalIC -eq 0) { [decimal]0 } else { $terminalNOPAT / $terminalIC }
        $impliedRONIC = if ($terminalReinvestmentRate -eq 0) { [decimal]0 } else { $o.TerminalGrowth / $terminalReinvestmentRate }
        if ($impliedRONIC -gt $r) { throw "$($o.ID) terminal RONIC exceeds r without a structural moat." }
        if ($bsRONIC -gt $r) { throw "$($o.ID) balance-sheet terminal RONIC exceeds r without a structural moat." }

        $pf = $o.PreFadePeriod - 1
        $pfEBIT = $terminalRevenue * $o.EBITMargin[$pf]
        $pfDA = $terminalRevenue * $o.DAPct[$pf]
        $pfCapex = $terminalRevenue * $o.CapexPct[$pf]
        $pfWC = $terminalRevenue * $o.WCPct[$pf]
        $pfOther = $terminalRevenue * $o.OtherPct[$pf]
        $pfNetInvestment = $pfCapex - $pfDA + $pfWC + $pfOther
        $pfNB = $o.LenderShare[$pf] * $pfNetInvestment
        $pfInterest = $p10.EndingDebt * $o.InterestRate[$pf]
        $pfPreTax = $pfEBIT - $pfInterest
        $pfTax = if ($pfPreTax -gt 0) { $pfPreTax * ($federalRate + $stateRate) } else { $terminalRevenue * $lossPeriodMinimumTaxPctRevenue }
        $pfNI = $pfPreTax - $pfTax
        $pfOwnerCash = $pfNI + $pfDA - $pfCapex - $pfWC - $pfOther + $pfNB
        $preFadeTV = $pfOwnerCash / ($r - $o.TerminalGrowth)
        $terminal = [pscustomobject]@{
            Revenue=$terminalRevenue; Growth=$o.TerminalGrowth; EBITMargin=$o.EBITMargin[9]; EBIT=$terminalEBIT;
            NOPAT=$terminalNOPAT; DA=$terminalDA; Capex=$terminalCapex; WCInvestment=$terminalWC;
            OtherInvestment=$terminalOther; NetInvestment=$terminalNetInvestment; ReinvestmentRate=$terminalReinvestmentRate;
            ImpliedRONIC=$impliedRONIC; BalanceSheetRONIC=$bsRONIC; MatureROIC=$matureROIC; NetBorrowing=$terminalNB; Interest=$terminalInterest;
            NetIncome=$terminalNI; OwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; PreFadeOwnerCash=$pfOwnerCash;
            PreFadeTerminalValue=$preFadeTV
        }
    }

    $pvTerminal = if ($o.DefaultPeriod -eq 0) { $terminalValue / (Get-DiscountFactor $r 10) } else { [decimal]0 }
    $unflooredEquityValue = $pvReceipts + $pvTerminal + $excessAssets
    $equityValue = if ($unflooredEquityValue -lt 0) { [decimal]0 } else { $unflooredEquityValue }
    $perShare = $equityValue / $shares

    # No-net-borrowing counterfactual: debt stays at the opening balance and every net investment dollar is owner-funded.
    $zeroPV = [decimal]0
    $zeroNOL = $openingFederalNOL
    foreach ($row in $rows) {
        $zeroInterest = $openingDebt * $row.InterestRate
        $zeroPreTax = $row.EBIT - $zeroInterest
        $zeroTax = Get-TaxExpense -Revenue $row.Revenue -PreTax $zeroPreTax -NOL ([ref]$zeroNOL)
        $zeroNI = $zeroPreTax - $zeroTax
        $zeroOCF = $zeroNI + $row.DA - $row.Capex - $row.WCInvestment - $row.OtherInvestment
        if (-not ($o.DefaultPeriod -gt 0 -and $row.Period -ge $o.DefaultPeriod)) { $zeroPV += $zeroOCF / $row.DiscountFactor }
    }
    $zeroTV = [decimal]0
    if ($o.DefaultPeriod -eq 0) {
        $zt = $terminal
        $zeroInterestT = $openingDebt * $o.InterestRate[9]
        $zeroPreTaxT = $zt.EBIT - $zeroInterestT
        $zeroTaxT = if ($zeroPreTaxT -gt 0) { $zeroPreTaxT * ($federalRate + $stateRate) } else { $zt.Revenue * $lossPeriodMinimumTaxPctRevenue }
        $zeroNIT = $zeroPreTaxT - $zeroTaxT
        $zeroOCFT = $zeroNIT + $zt.DA - $zt.Capex - $zt.WCInvestment - $zt.OtherInvestment
        $zeroTV = $zeroOCFT / ($r - $o.TerminalGrowth)
        $zeroPV += $zeroTV / (Get-DiscountFactor $r 10)
    }
    $zeroUnfloored = $zeroPV + $excessAssets
    $zeroEquity = if ($zeroUnfloored -lt 0) { [decimal]0 } else { $zeroUnfloored }
    $zeroPerShare = $zeroEquity / $shares

    # Rate and pre-fade sensitivities.
    function Value-AtRate([decimal]$rate,[decimal]$tv) {
        $v = [decimal]0
        foreach ($row in $rows) { $v += $row.ValuedReceipt / (Get-DiscountFactor $rate $row.Period) }
        if ($o.DefaultPeriod -eq 0) { $v += $tv / (Get-DiscountFactor $rate 10) }
        $v += $excessAssets
        if ($v -lt 0) { return [decimal]0 }
        return $v / $shares
    }
    $lowRate = $r - [decimal]0.01
    $highRate = $r + [decimal]0.01
    $lowRateTV = if ($o.DefaultPeriod -eq 0) { $terminal.OwnerCash / ($lowRate - $o.TerminalGrowth) } else { [decimal]0 }
    $highRateTV = if ($o.DefaultPeriod -eq 0) { $terminal.OwnerCash / ($highRate - $o.TerminalGrowth) } else { [decimal]0 }
    $preFadePerShare = Value-AtRate $r $preFadeTV

    return [pscustomobject]@{
        Outcome=$o; Rows=$rows; Terminal=$terminal; PVExplicit=$pvReceipts; PVTerminal=$pvTerminal;
        UnflooredEquityValue=$unflooredEquityValue; EquityValue=$equityValue; PerShare=$perShare;
        ZeroBorrowingUnfloored=$zeroUnfloored; ZeroBorrowingPerShare=$zeroPerShare;
        LowRatePerShare=(Value-AtRate $lowRate $lowRateTV); HighRatePerShare=(Value-AtRate $highRate $highRateTV);
        PreFadePerShare=$preFadePerShare; Assigned=$assigned; O1Pass=$o1Final; O2Pass=$o2Final;
        O4Pass=$anyO4; O5Pass=$anyO5
    }
}

$results = @()
foreach ($o in $outcomes) { $results += Forecast-Outcome $o }

# Reproducible outputs.
$allRows = @()
foreach ($res in $results) { $allRows += $res.Rows }
$allRows | Export-Csv -LiteralPath '.\03-model-schedules.csv' -NoTypeInformation
$results | ForEach-Object {
    [pscustomobject]@{
        ID=$_.Outcome.ID; Name=$_.Outcome.Name; Probability=$_.Outcome.Probability; Assigned=$_.Assigned;
        PVExplicit=$_.PVExplicit; PVTerminal=$_.PVTerminal; UnflooredEquityValue=$_.UnflooredEquityValue;
        PerShare=$_.PerShare; ZeroBorrowingUnfloored=$_.ZeroBorrowingUnfloored;
        ZeroBorrowingPerShare=$_.ZeroBorrowingPerShare; RateMinus100bp=$_.LowRatePerShare;
        RatePlus100bp=$_.HighRatePerShare; PreFadeRatios=$_.PreFadePerShare
    }
} | Export-Csv -LiteralPath '.\03-model-valuations.csv' -NoTypeInformation
$results | Where-Object { $null -ne $_.Terminal } | ForEach-Object {
    [pscustomobject]@{
        ID=$_.Outcome.ID; Revenue=$_.Terminal.Revenue; Growth=$_.Terminal.Growth;
        EBITMargin=$_.Terminal.EBITMargin; NOPAT=$_.Terminal.NOPAT; DA=$_.Terminal.DA;
        Capex=$_.Terminal.Capex; WCInvestment=$_.Terminal.WCInvestment;
        OtherInvestment=$_.Terminal.OtherInvestment; NetInvestment=$_.Terminal.NetInvestment;
        ReinvestmentRate=$_.Terminal.ReinvestmentRate; ImpliedRONIC=$_.Terminal.ImpliedRONIC;
        BalanceSheetRONIC=$_.Terminal.BalanceSheetRONIC; MatureROIC=$_.Terminal.MatureROIC;
        NetBorrowing=$_.Terminal.NetBorrowing; Interest=$_.Terminal.Interest;
        NetIncome=$_.Terminal.NetIncome; OwnerCash=$_.Terminal.OwnerCash;
        TerminalValue=$_.Terminal.TerminalValue; PreFadeOwnerCash=$_.Terminal.PreFadeOwnerCash;
        PreFadeTerminalValue=$_.Terminal.PreFadeTerminalValue
    }
} | Export-Csv -LiteralPath '.\03-model-terminal.csv' -NoTypeInformation
$allRows | Select-Object ID,Period,EndDate,DefaultEvent,O5Pass,ImpairmentPct,ActiveGW,ActiveDropFromPeak,RevenueDropFromPeak,O4Pass,PlatformShare,TopTwoShare,OwnerCashMargin,NetBorrowing,CumulativeNBP8To10,O1Pass,O2Pass,Assigned |
    Export-Csv -LiteralPath '.\03-model-partition-tests.csv' -NoTypeInformation

Write-Output "Decimal smoke test: (7/4)+0.25=$smoke PASS"
Write-Output ("r: {0} + {1} = {2}" -f (P $treasury10Y 2),(P $impliedERP 2),(P $r 2))
Write-Output ("Invested capital: 77,070 - 3,539 - (77,070 - 5,024 - 35,068) = {0}; L = 35,068 / {0} = {1}" -f (F $openingInvestedCapital 3),(P $L 4))
Write-Output ''
foreach ($res in $results) {
    Write-Output ("{0} {1}: assigned={2}; unfloored={3}; per share={4}; no borrowing={5}; r-100bp={6}; r+100bp={7}; prefade={8}" -f `
        $res.Outcome.ID,$res.Outcome.Name,$res.Assigned,(F $res.UnflooredEquityValue 1),(F $res.PerShare 2),` 
        (F $res.ZeroBorrowingPerShare 2),(F $res.LowRatePerShare 2),(F $res.HighRatePerShare 2),(F $res.PreFadePerShare 2))
    foreach ($row in $res.Rows) {
        Write-Output ("  P{0} rev={1} EBIT={2} NI={3} capex={4} WC={5} NB={6} OCF={7} OCF%={8} debt={9} IC={10}" -f `
            $row.Period,(F $row.Revenue),(F $row.EBIT),(F $row.NetIncome),(F $row.Capex),(F $row.WCInvestment),` 
            (F $row.NetBorrowing),(F $row.OwnerCash),(P $row.OwnerCashMargin),(F $row.EndingDebt),(F $row.EndingInvestedCapital))
    }
    if ($null -ne $res.Terminal) {
        Write-Output ("  Terminal: rev={0} g={1} OCF={2} reinv={3} RONIC={4} BS-ROIC={5} TV={6}" -f `
            (F $res.Terminal.Revenue),(P $res.Terminal.Growth),(F $res.Terminal.OwnerCash),` 
            (P $res.Terminal.ReinvestmentRate),(P $res.Terminal.ImpliedRONIC),(P $res.Terminal.BalanceSheetRONIC),(F $res.Terminal.TerminalValue))
    }
}

$weighted = [decimal]0
foreach ($res in $results) { $weighted += $res.Outcome.Probability * $res.PerShare }
Write-Output ''
Write-Output ("Probability-weighted scenario value per share: {0}" -f (F $weighted 2))
