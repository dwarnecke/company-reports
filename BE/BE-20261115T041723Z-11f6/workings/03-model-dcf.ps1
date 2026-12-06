$ErrorActionPreference = 'Stop'

# Bloom Energy model-stage DCF. Monetary amounts are USD millions, capacity is
# MW, shares are millions, and rates are decimal fractions. All calculations
# use [decimal]; [math] is used only to round displayed results.

[decimal]$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic check failed.' }
Write-Output "Decimal test (2 + 3): $known"

function A([string]$Text) {
    $culture = [System.Globalization.CultureInfo]::InvariantCulture
    return @($Text.Split(',') | ForEach-Object { [decimal]::Parse($_.Trim(), $culture) })
}

function MinD([decimal]$A, [decimal]$B) { if ($A -lt $B) { return $A } return $B }
function MaxD([decimal]$A, [decimal]$B) { if ($A -gt $B) { return $A } return $B }
function Pct([decimal]$Value) { return [math]::Round([decimal]100 * $Value, 2) }
function R2([decimal]$Value) { return [math]::Round($Value, 2) }
function R3([decimal]$Value) { return [math]::Round($Value, 3) }

# Constants fixed by the stage policy and research-stage baseline.
[datetime]$valuationDate = [datetime]'2026-11-14'
[decimal]$treasury10Y = [decimal]0.0515
[decimal]$impliedERP = [decimal]0.0441
[decimal]$r = $treasury10Y + $impliedERP
[decimal]$shares = [decimal]324.289
[decimal]$excessAssets = [decimal]1886.702
[decimal]$minimumOperatingCash = [decimal]600.000

# September 30, 2026 operating balance sheet. Financing obligations are
# asset-linked managed-services funding and therefore remain an operating
# liability; unrestricted cash above the $600m minimum is excluded.
[decimal]$totalAssets = [decimal]6571.583
[decimal]$totalLiabilities = [decimal]4608.473
[decimal]$balanceSheetDebt = [decimal]2476.449
[decimal]$investedCapitalSep30 = ($totalAssets - $excessAssets) -
    ($totalLiabilities - $balanceSheetDebt)
[decimal]$L = $balanceSheetDebt / $investedCapitalSep30

[decimal]$ppeSep30 = [decimal]539.726
[decimal]$nwcSep30 = [decimal]634.743 + [decimal]792.833 + [decimal]927.670 +
    [decimal]95.743 + [decimal]90.967 + [decimal]178.244 -
    [decimal]493.033 - [decimal]70.267 - [decimal]479.782 - [decimal]278.985
[decimal]$otherInvestedSep30 = $investedCapitalSep30 - $ppeSep30 - $nwcSep30

# The latest balance sheet predates the valuation date by 45 days. Period 1
# excludes that stub. To avoid charging the stub's investment to future owners,
# roll the operating balances to November 14 using 45/410 of the central O2
# path to its period-1 endpoint. The offset is not added to verified excess cash.
[decimal]$daysStub = [decimal]45
[decimal]$daysSep30ToP1 = [decimal]410
[decimal]$stubFraction = $daysStub / $daysSep30ToP1
[decimal]$q3DA = [decimal]13.805
[decimal]$q3Capex = [decimal]153.487
[decimal]$stubDA = $q3DA * [decimal]45 / [decimal]92
[decimal]$stubCapex = $q3Capex * [decimal]45 / [decimal]92

# Central O2 period-1 endpoint inputs, also reproduced in the scenario below.
[decimal]$centralP1Revenue = [decimal]1350 * [decimal]3.70 +
    ([decimal]1350 * [decimal]3.70 * [decimal]0.06) +
    (([decimal]1800 + ([decimal]1800 + [decimal]0.80 * [decimal]1350)) /
        [decimal]2 * [decimal]0.145) + [decimal]40
[decimal]$nwcValuationDate = $nwcSep30 + $stubFraction *
    ($centralP1Revenue * [decimal]0.32 - $nwcSep30)
[decimal]$otherValuationDate = $otherInvestedSep30 + $stubFraction *
    ($centralP1Revenue * [decimal]0.12 - $otherInvestedSep30)
[decimal]$ppeValuationDate = $ppeSep30 + $stubCapex - $stubDA
[decimal]$investedCapitalValuationDate = $ppeValuationDate +
    $nwcValuationDate + $otherValuationDate
[decimal]$debtValuationDate = $balanceSheetDebt + $L *
    ($investedCapitalValuationDate - $investedCapitalSep30)

# Financing and tax assumptions.
[decimal]$legacyDebtRate = [decimal]0.0135
[decimal]$refinanceRate = [decimal]0.0740
[decimal]$startingFederalNOL = [decimal]2000.000
[decimal]$federalTaxRate = [decimal]0.21
[decimal]$stateForeignTaxRate = [decimal]0.03
[decimal]$nolUseLimit = [decimal]0.80
[decimal]$serviceAttachRate = [decimal]0.80
[decimal]$openingServiceMW = [decimal]1800
[decimal]$serviceRevenuePerMW = [decimal]0.145

# The 2026 guidance midpoint less reported nine-month revenue; only 47/92 of
# Q4 remains after the valuation date. No 2027 company guidance exists.
[decimal]$fy26GuidanceMidpoint = [decimal]4500.000
[decimal]$nineMonthRevenue = [decimal]3052.256
[decimal]$q4GuidanceMidpoint = $fy26GuidanceMidpoint - $nineMonthRevenue
[decimal]$futureQ4StubRevenue = $q4GuidanceMidpoint * [decimal]47 / [decimal]92

$scenarios = @(
    [pscustomobject]@{
        ID='O1'; Name='Power Platform'; Probability=[decimal]0.28; TerminalG=[decimal]0.025; TerminalRONIC=$r; Restructuring=$false
        MW=A '1500,1800,2100,2300,2450,2500,2500,2450,2400,2350'
        Price=A '3.70,3.72,3.74,3.76,3.78,3.79,3.80,3.81,3.82,3.83'
        InstallRatio=A '0.060,0.055,0.050,0.045,0.040,0.040,0.040,0.040,0.040,0.040'
        ProductGM=A '0.370,0.385,0.400,0.400,0.380,0.360,0.340,0.325,0.315,0.310'
        InstallGM=A '-0.080,-0.050,-0.020,0,0,0,0,0,0,0'
        ServiceGM=A '0.180,0.200,0.220,0.240,0.250,0.250,0.240,0.230,0.225,0.220'
        ElectricGM=A '0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200'
        OpexRatio=A '0.155,0.140,0.125,0.115,0.115,0.120,0.130,0.130,0.128,0.127'
        SBCRatio=A '0.050,0.048,0.046,0.044,0.043,0.042,0.041,0.040,0.040,0.040'
        DARatio=A '0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018'
        CapexRatio=A '0.060,0.060,0.055,0.050,0.045,0.040,0.035,0.030,0.027,0.025'
        NWCRatio=A '0.300,0.270,0.240,0.210,0.180,0.160,0.140,0.125,0.115,0.105'
        OtherRatio=A '0.140,0.130,0.120,0.105,0.090,0.075,0.065,0.055,0.0475,0.040'
        ElectricRevenue=A '40,41,42,43,44,45,46,47,48,49'
    },
    [pscustomobject]@{
        ID='O2'; Name='AI Bridge'; Probability=[decimal]0.42; TerminalG=[decimal]0.025; TerminalRONIC=$r; Restructuring=$false
        MW=A '1350,1550,1700,1600,1450,1250,1050,900,850,850'
        Price=A '3.70,3.68,3.65,3.60,3.55,3.50,3.45,3.40,3.38,3.38'
        InstallRatio=A '0.060,0.055,0.050,0.045,0.040,0.040,0.040,0.040,0.040,0.040'
        ProductGM=A '0.360,0.370,0.370,0.350,0.330,0.310,0.300,0.290,0.285,0.280'
        InstallGM=A '-0.080,-0.060,-0.040,-0.020,0,0,0,0,0,0'
        ServiceGM=A '0.180,0.190,0.200,0.200,0.190,0.180,0.175,0.170,0.170,0.170'
        ElectricGM=A '0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200,0.200'
        OpexRatio=A '0.155,0.145,0.140,0.140,0.140,0.145,0.150,0.140,0.135,0.130'
        SBCRatio=A '0.052,0.050,0.048,0.046,0.045,0.044,0.043,0.042,0.041,0.040'
        DARatio=A '0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018,0.018'
        CapexRatio=A '0.058,0.055,0.050,0.045,0.040,0.035,0.030,0.026,0.024,0.022'
        NWCRatio=A '0.320,0.290,0.250,0.210,0.170,0.140,0.115,0.095,0.085,0.080'
        OtherRatio=A '0.120,0.110,0.100,0.090,0.080,0.070,0.060,0.052,0.046,0.040'
        ElectricRevenue=A '40,40,40,39,38,37,36,35,34,34'
    },
    [pscustomobject]@{
        ID='O3'; Name='Project Retrenchment'; Probability=[decimal]0.20; TerminalG=[decimal]0.020; TerminalRONIC=[decimal]0.080; Restructuring=$false
        MW=A '850,700,600,550,575,625,675,700,740,750'
        Price=A '3.65,3.58,3.52,3.47,3.44,3.42,3.40,3.39,3.39,3.39'
        InstallRatio=A '0.060,0.055,0.050,0.045,0.040,0.040,0.040,0.040,0.040,0.040'
        ProductGM=A '0.300,0.270,0.240,0.220,0.220,0.230,0.240,0.250,0.250,0.250'
        InstallGM=A '-0.100,-0.100,-0.080,-0.060,-0.050,-0.040,-0.030,-0.030,-0.030,-0.030'
        ServiceGM=A '0.150,0.140,0.130,0.120,0.110,0.100,0.100,0.100,0.100,0.100'
        ElectricGM=A '0.150,0.150,0.150,0.150,0.150,0.150,0.150,0.150,0.150,0.150'
        OpexRatio=A '0.190,0.200,0.205,0.205,0.200,0.195,0.185,0.180,0.175,0.170'
        SBCRatio=A '0.060,0.060,0.058,0.056,0.054,0.052,0.050,0.048,0.046,0.045'
        DARatio=A '0.020,0.021,0.022,0.022,0.022,0.022,0.022,0.022,0.022,0.022'
        CapexRatio=A '0.040,0.032,0.025,0.020,0.020,0.020,0.020,0.020,0.020,0.020'
        NWCRatio=A '0.350,0.300,0.240,0.190,0.150,0.125,0.110,0.100,0.095,0.090'
        OtherRatio=A '0.100,0.085,0.070,0.060,0.055,0.050,0.047,0.045,0.043,0.040'
        ElectricRevenue=A '40,38,36,34,32,30,29,28,27,27'
    },
    [pscustomobject]@{
        ID='O4'; Name='Supply Breakdown'; Probability=[decimal]0.08; TerminalG=[decimal]0.010; TerminalRONIC=[decimal]0.060; Restructuring=$false
        MW=A '600,400,250,275,325,375,425,500,525,525'
        Price=A '3.60,3.50,3.40,3.35,3.32,3.30,3.29,3.29,3.29,3.29'
        InstallRatio=A '0.060,0.055,0.050,0.045,0.040,0.040,0.040,0.040,0.040,0.040'
        ProductGM=A '0.200,0.100,0.050,0.080,0.100,0.120,0.150,0.170,0.190,0.200'
        InstallGM=A '-0.150,-0.180,-0.200,-0.180,-0.150,-0.120,-0.100,-0.080,-0.060,-0.050'
        ServiceGM=A '0,-0.100,-0.150,-0.100,-0.050,0,0.030,0.050,0.070,0.080'
        ElectricGM=A '0.100,0.100,0.100,0.100,0.100,0.100,0.100,0.100,0.100,0.100'
        OpexRatio=A '0.280,0.300,0.320,0.300,0.280,0.270,0.260,0.230,0.215,0.205'
        SBCRatio=A '0.070,0.072,0.074,0.072,0.070,0.068,0.065,0.060,0.055,0.050'
        DARatio=A '0.025,0.028,0.030,0.030,0.030,0.030,0.030,0.030,0.030,0.030'
        CapexRatio=A '0.030,0.020,0.012,0.012,0.014,0.016,0.018,0.020,0.022,0.022'
        NWCRatio=A '0.400,0.320,0.220,0.160,0.120,0.100,0.090,0.085,0.082,0.080'
        OtherRatio=A '0.090,0.075,0.060,0.050,0.045,0.042,0.040,0.038,0.036,0.035'
        ElectricRevenue=A '38,34,30,27,25,24,23,22,22,22'
    },
    [pscustomobject]@{
        ID='O5'; Name='Capital Restructuring'; Probability=[decimal]0.02; TerminalG=[decimal]0; TerminalRONIC=[decimal]0; Restructuring=$true
        MW=A '500,325,175,75,0,0,0,0,0,0'
        Price=A '3.55,3.45,3.35,3.25,0,0,0,0,0,0'
        InstallRatio=A '0.060,0.055,0.050,0.045,0,0,0,0,0,0'
        ProductGM=A '0.160,0.050,-0.050,-0.150,0,0,0,0,0,0'
        InstallGM=A '-0.180,-0.220,-0.250,-0.300,0,0,0,0,0,0'
        ServiceGM=A '-0.050,-0.150,-0.250,-0.300,0,0,0,0,0,0'
        ElectricGM=A '0.050,0,-0.050,-0.100,0,0,0,0,0,0'
        OpexRatio=A '0.320,0.360,0.420,0.500,0,0,0,0,0,0'
        SBCRatio=A '0.075,0.080,0.085,0.090,0,0,0,0,0,0'
        DARatio=A '0.030,0.035,0.040,0.045,0,0,0,0,0,0'
        CapexRatio=A '0.025,0.015,0.008,0.005,0,0,0,0,0,0'
        NWCRatio=A '0.420,0.320,0.200,0.100,0,0,0,0,0,0'
        OtherRatio=A '0.090,0.070,0.050,0.030,0,0,0,0,0,0'
        ElectricRevenue=A '36,30,24,18,0,0,0,0,0,0'
    }
)

function Get-Tax(
    [decimal]$Pretax,
    [ref]$NOL
) {
    if ($Pretax -le 0) {
        $NOL.Value = [decimal]$NOL.Value - $Pretax
        return [decimal]0
    }
    [decimal]$maxUse = $Pretax * $nolUseLimit
    [decimal]$use = MinD ([decimal]$NOL.Value) $maxUse
    $NOL.Value = [decimal]$NOL.Value - $use
    return ($Pretax - $use) * $federalTaxRate +
        $Pretax * $stateForeignTaxRate
}

function Run-Scenario(
    [pscustomobject]$S,
    [bool]$ZeroBorrowing,
    [bool]$HoldPreFade
) {
    [decimal]$serviceMW = $openingServiceMW
    [decimal]$ppe = $ppeValuationDate
    [decimal]$nwc = $nwcValuationDate
    [decimal]$other = $otherValuationDate
    [decimal]$ic = $investedCapitalValuationDate
    [decimal]$debt = $debtValuationDate
    [decimal]$nol = $startingFederalNOL
    [decimal]$discountFactor = [decimal]1
    [decimal]$pvFlows = [decimal]0
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        [int]$period = $i + 1
        [datetime]$endDate = $valuationDate.AddYears($period)

        if ($S.Restructuring -and $period -ge 5) {
            $discountFactor = $discountFactor * ([decimal]1 + $r)
            $rows += [pscustomobject]@{
                Period=$period; EndDate=$endDate.ToString('yyyy-MM-dd'); MW=[decimal]0
                Product=[decimal]0; Installation=[decimal]0; Service=[decimal]0; Electricity=[decimal]0; Revenue=[decimal]0
                GrossMargin=[decimal]0; EBITMargin=[decimal]0; SBC=[decimal]0; EBIT=[decimal]0; Interest=[decimal]0; Tax=[decimal]0; NetIncome=[decimal]0
                DA=[decimal]0; Capex=[decimal]0; WCInvestment=[decimal]0; OtherInvestment=[decimal]0; NetBorrowing=[decimal]0; OwnerCash=[decimal]0
                PPE=[decimal]0; NWC=[decimal]0; OtherIC=[decimal]0; InvestedCapital=[decimal]0; Debt=[decimal]0; DiscountFactor=$discountFactor; PV=[decimal]0; NOL=$nol
            }
            continue
        }

        [int]$j = $i
        if ($HoldPreFade -and $i -gt 4) { $j = 4 }

        [decimal]$product = $S.MW[$i] * $S.Price[$i]
        [decimal]$installation = $product * $S.InstallRatio[$i]
        [decimal]$newServiceMW = $serviceMW + $serviceAttachRate * $S.MW[$i]
        [decimal]$service = (($serviceMW + $newServiceMW) / [decimal]2) * $serviceRevenuePerMW
        [decimal]$electricity = $S.ElectricRevenue[$i]
        [decimal]$revenue = $product + $installation + $service + $electricity
        [decimal]$grossProfit = $product * $S.ProductGM[$j] +
            $installation * $S.InstallGM[$j] +
            $service * $S.ServiceGM[$j] +
            $electricity * $S.ElectricGM[$j]
        [decimal]$grossMargin = if ($revenue -eq 0) { [decimal]0 } else { $grossProfit / $revenue }
        [decimal]$ebit = $grossProfit - $revenue * $S.OpexRatio[$j]
        [decimal]$ebitMargin = if ($revenue -eq 0) { [decimal]0 } else { $ebit / $revenue }
        [decimal]$sbc = $revenue * $S.SBCRatio[$j]
        [decimal]$da = $revenue * $S.DARatio[$j]
        [decimal]$capex = $revenue * $S.CapexRatio[$j]
        [decimal]$newPPE = $ppe + $capex - $da
        [decimal]$newNWC = $revenue * $S.NWCRatio[$j]
        [decimal]$wcInvestment = $newNWC - $nwc
        [decimal]$newOther = $revenue * $S.OtherRatio[$j]
        [decimal]$otherInvestment = $newOther - $other
        [decimal]$newIC = $newPPE + $newNWC + $newOther
        [decimal]$netInvestment = $newIC - $ic
        [decimal]$netBorrowing = if ($ZeroBorrowing) { [decimal]0 } else { $L * $netInvestment }

        [decimal]$legacyOpeningDebt = MinD $debt $balanceSheetDebt
        [decimal]$growthOpeningDebt = MaxD ($debt - $balanceSheetDebt) ([decimal]0)
        [decimal]$interest = if ($period -le 4) {
            $legacyOpeningDebt * $legacyDebtRate +
                $growthOpeningDebt * $refinanceRate
        } else {
            $debt * $refinanceRate
        }
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = Get-Tax $pretax ([ref]$nol)
        [decimal]$netIncome = $pretax - $tax
        [decimal]$ownerCash = $netIncome + $da - $capex -
            $wcInvestment - $otherInvestment + $netBorrowing
        [decimal]$newDebt = $debt + $netBorrowing

        $discountFactor = $discountFactor * ([decimal]1 + $r)
        [decimal]$pv = $ownerCash / $discountFactor
        $pvFlows += $pv

        $rows += [pscustomobject]@{
            Period=$period; EndDate=$endDate.ToString('yyyy-MM-dd'); MW=$S.MW[$i]
            Product=$product; Installation=$installation; Service=$service; Electricity=$electricity; Revenue=$revenue
            GrossMargin=$grossMargin; EBITMargin=$ebitMargin; SBC=$sbc; EBIT=$ebit; Interest=$interest; Tax=$tax; NetIncome=$netIncome
            DA=$da; Capex=$capex; WCInvestment=$wcInvestment; OtherInvestment=$otherInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            PPE=$newPPE; NWC=$newNWC; OtherIC=$newOther; InvestedCapital=$newIC; Debt=$newDebt; DiscountFactor=$discountFactor; PV=$pv; NOL=$nol
        }

        $serviceMW = $newServiceMW
        $ppe = $newPPE
        $nwc = $newNWC
        $other = $newOther
        $ic = $newIC
        $debt = $newDebt
    }

    [decimal]$terminalRevenue = [decimal]0
    [decimal]$terminalEBITMargin = [decimal]0
    [decimal]$terminalDA = [decimal]0
    [decimal]$terminalCapex = [decimal]0
    [decimal]$terminalWCInvestment = [decimal]0
    [decimal]$terminalOtherInvestment = [decimal]0
    [decimal]$terminalNetInvestment = [decimal]0
    [decimal]$terminalNetBorrowing = [decimal]0
    [decimal]$terminalOwnerCash = [decimal]0
    [decimal]$terminalValue = [decimal]0
    [decimal]$pvTerminal = [decimal]0
    [decimal]$reinvestmentRate = [decimal]0
    [decimal]$incrementalRONIC = [decimal]0
    [decimal]$balanceSheetRONIC = [decimal]0

    if (-not $S.Restructuring) {
        $last = $rows[-1]
        [decimal]$g = $S.TerminalG
        $terminalRevenue = $last.Revenue * ([decimal]1 + $g)
        $terminalEBITMargin = $last.EBITMargin
        [decimal]$terminalEBIT = $terminalRevenue * $terminalEBITMargin
        [decimal]$terminalNOPAT = $terminalEBIT * ([decimal]1 - ($federalTaxRate + $stateForeignTaxRate))
        [decimal]$period10NOPAT = $last.EBIT * ([decimal]1 - ($federalTaxRate + $stateForeignTaxRate))
        # Investment occurs over the year and funds the change from period-10
        # NOPAT to terminal NOPAT. This convention makes both g/reinvestment and
        # the operating-balance-sheet delta return equal to the stated RONIC.
        $terminalNetInvestment = $g * $period10NOPAT / $S.TerminalRONIC
        $reinvestmentRate = if ($period10NOPAT -eq 0) { [decimal]0 } else { $terminalNetInvestment / $period10NOPAT }
        $incrementalRONIC = if ($reinvestmentRate -eq 0) { [decimal]0 } else { $g / $reinvestmentRate }
        [int]$terminalRatioIndex = if ($HoldPreFade) { 4 } else { 9 }
        $terminalDA = $terminalRevenue * $S.DARatio[$terminalRatioIndex]
        $terminalWCInvestment = $last.NWC * $g
        $terminalOtherInvestment = $last.OtherIC * $g
        $terminalCapex = $terminalDA + $terminalNetInvestment -
            $terminalWCInvestment - $terminalOtherInvestment
        $terminalNetBorrowing = if ($ZeroBorrowing) { [decimal]0 } else { $L * $terminalNetInvestment }
        [decimal]$terminalInterest = $last.Debt * $refinanceRate
        [decimal]$terminalPretax = $terminalEBIT - $terminalInterest
        [decimal]$terminalTax = Get-Tax $terminalPretax ([ref]$nol)
        [decimal]$terminalNetIncome = $terminalPretax - $terminalTax
        $terminalOwnerCash = $terminalNetIncome + $terminalDA -
            $terminalCapex - $terminalWCInvestment -
            $terminalOtherInvestment + $terminalNetBorrowing
        $terminalValue = $terminalOwnerCash / ($r - $g)
        $pvTerminal = $terminalValue / $rows[-1].DiscountFactor
        [decimal]$deltaNOPAT = $terminalNOPAT - $period10NOPAT
        $balanceSheetRONIC = if ($terminalNetInvestment -eq 0) { [decimal]0 } else { $deltaNOPAT / $terminalNetInvestment }
    }

    [decimal]$unflooredEquity = if ($S.Restructuring) {
        # The restructuring mechanism values pre-event owner receipts and a
        # zero common recovery. Excess cash is consumed in the estate and is not
        # separately added because that would double count the recovery assets.
        $pvFlows
    } else {
        $pvFlows + $pvTerminal + $excessAssets
    }
    [decimal]$flooredEquity = MaxD $unflooredEquity ([decimal]0)
    [decimal]$perShare = $flooredEquity / $shares
    [decimal]$unflooredPerShare = $unflooredEquity / $shares

    # Rate sensitivities hold the operating schedule and terminal cash flow fixed.
    $rateSens = @()
    foreach ($rate in @(($r-[decimal]0.01), $r, ($r+[decimal]0.01))) {
        [decimal]$f = [decimal]1
        [decimal]$pvF = [decimal]0
        foreach ($row in $rows) {
            $f = $f * ([decimal]1 + $rate)
            $pvF += $row.OwnerCash / $f
        }
        [decimal]$pvT = if ($S.Restructuring) { [decimal]0 } else {
            ($terminalOwnerCash / ($rate - $S.TerminalG)) / $f
        }
        [decimal]$eq = if ($S.Restructuring) { $pvF } else { $pvF + $pvT + $excessAssets }
        $rateSens += [pscustomobject]@{ Rate=$rate; PerShare=(MaxD $eq ([decimal]0))/$shares }
    }

    return [pscustomobject]@{
        Scenario=$S; Rows=$rows; PVFlows=$pvFlows; TerminalRevenue=$terminalRevenue
        TerminalEBITMargin=$terminalEBITMargin; TerminalDA=$terminalDA; TerminalCapex=$terminalCapex
        TerminalWCInvestment=$terminalWCInvestment; TerminalOtherInvestment=$terminalOtherInvestment
        TerminalNetInvestment=$terminalNetInvestment; TerminalNetBorrowing=$terminalNetBorrowing
        TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        ReinvestmentRate=$reinvestmentRate; IncrementalRONIC=$incrementalRONIC; BalanceSheetRONIC=$balanceSheetRONIC
        UnflooredEquity=$unflooredEquity; UnflooredPerShare=$unflooredPerShare
        FlooredEquity=$flooredEquity; PerShare=$perShare; RateSensitivity=$rateSens
    }
}

$results = @()
foreach ($scenario in $scenarios) {
    $main = Run-Scenario $scenario $false $false
    $zero = Run-Scenario $scenario $true $false
    $preFade = Run-Scenario $scenario $false $true
    $results += [pscustomobject]@{ Scenario=$scenario; Main=$main; ZeroBorrowing=$zero; PreFade=$preFade }
}

# Recheck every annual owner-cash identity and operating-balance-sheet identity.
foreach ($result in $results) {
    foreach ($row in $result.Main.Rows) {
        [decimal]$bridgeCheck = $row.NetIncome + $row.DA - $row.Capex -
            $row.WCInvestment - $row.OtherInvestment + $row.NetBorrowing
        [decimal]$balanceCheck = $row.PPE + $row.NWC + $row.OtherIC
        if ([math]::Abs([double]($bridgeCheck - $row.OwnerCash)) -gt 0.000000001) {
            throw "Owner-cash bridge failed for $($result.Scenario.ID), period $($row.Period)"
        }
        if ([math]::Abs([double]($balanceCheck - $row.InvestedCapital)) -gt 0.000000001) {
            throw "Operating-balance-sheet roll failed for $($result.Scenario.ID), period $($row.Period)"
        }
    }
}

[decimal]$probabilitySum = [decimal]0
[decimal]$weightedValue = [decimal]0
foreach ($result in $results) {
    $probabilitySum += $result.Scenario.Probability
    $weightedValue += $result.Scenario.Probability * $result.Main.PerShare
}
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 0.000000001) {
    throw "Probability sum is $probabilitySum"
}

Write-Output "`nCONSTANTS"
[pscustomobject]@{
    Treasury10Y=$treasury10Y; ERP=$impliedERP; HurdleRate=$r
    ValuationDate=$valuationDate.ToString('yyyy-MM-dd'); SharesMillions=$shares
    ExcessAssetsUSDm=$excessAssets; DebtUSDm=$balanceSheetDebt
    InvestedCapitalUSDm=$investedCapitalSep30; LeverageShare=$L
    ValuationDateOperatingIC=$investedCapitalValuationDate; ValuationDateDebt=$debtValuationDate
} | Format-List | Out-String -Width 260 | Write-Output

Write-Output "PERIOD-1 TIMING"
@($results | ForEach-Object {
    [decimal]$p1 = $_.Main.Rows[0].Revenue
    [pscustomobject]@{
        ID=$_.Scenario.ID; Revenue=$p1; FutureQ4Stub=$futureQ4StubRevenue
        Jan1ToNov14_2027=$p1-$futureQ4StubRevenue
        ImpliedFY2027RunRate=($p1-$futureQ4StubRevenue)*[decimal]365/[decimal]318
        GrossMarginPct=Pct $_.Main.Rows[0].GrossMargin
        EBITMarginPct=Pct $_.Main.Rows[0].EBITMargin
        Capex=$_.Main.Rows[0].Capex; DA=$_.Main.Rows[0].DA; Tax=$_.Main.Rows[0].Tax
    }
}) | Format-Table -AutoSize | Out-String -Width 260 | Write-Output

foreach ($result in $results) {
    $s = $result.Scenario
    $m = $result.Main
    Write-Output "`n$($s.ID) $($s.Name) -- INCOME AND OWNER CASH"
    @($m.Rows | ForEach-Object {
        [pscustomobject]@{
            P=$_.Period; End=$_.EndDate; MW=R2 $_.MW; Product=R2 $_.Product; Install=R2 $_.Installation
            Service=R2 $_.Service; Electric=R2 $_.Electricity; Revenue=R2 $_.Revenue
            GMpct=Pct $_.GrossMargin; EBITpct=Pct $_.EBITMargin; SBC=R2 $_.SBC; EBIT=R2 $_.EBIT
            Interest=R2 $_.Interest; Tax=R2 $_.Tax; NetIncome=R2 $_.NetIncome; DA=R2 $_.DA
            Capex=R2 $_.Capex; WCInv=R2 $_.WCInvestment; OtherInv=R2 $_.OtherInvestment
            NetBorrow=R2 $_.NetBorrowing; OwnerCash=R2 $_.OwnerCash; DF=R3 $_.DiscountFactor; PV=R2 $_.PV
        }
    }) | Format-Table -AutoSize | Out-String -Width 330 | Write-Output

    Write-Output "$($s.ID) OPERATING BALANCE SHEET"
    @($m.Rows | ForEach-Object {
        [pscustomobject]@{
            P=$_.Period; End=$_.EndDate; PPE=R2 $_.PPE; NWC=R2 $_.NWC; OtherIC=R2 $_.OtherIC
            InvestedCapital=R2 $_.InvestedCapital; Debt=R2 $_.Debt; EquityFundedCapital=R2 ($_.InvestedCapital-$_.Debt); NOL=R2 $_.NOL
        }
    }) | Format-Table -AutoSize | Out-String -Width 240 | Write-Output

    Write-Output "$($s.ID) TERMINAL AND VALUE"
    [pscustomobject]@{
        TerminalG=$s.TerminalG; TerminalRevenue=$m.TerminalRevenue; TerminalEBITMarginPct=Pct $m.TerminalEBITMargin
        TerminalDA=$m.TerminalDA; TerminalCapex=$m.TerminalCapex
        TerminalWCInvestment=$m.TerminalWCInvestment; TerminalOtherInvestment=$m.TerminalOtherInvestment
        TerminalNetInvestment=$m.TerminalNetInvestment; TerminalNetBorrowing=$m.TerminalNetBorrowing
        ReinvestmentRatePct=Pct $m.ReinvestmentRate; ImpliedRONIC_Pct=Pct $m.IncrementalRONIC
        BalanceSheetIncrementalRONIC_Pct=Pct $m.BalanceSheetRONIC; TerminalOwnerCash=$m.TerminalOwnerCash
        PVExplicit=$m.PVFlows; TerminalValue=$m.TerminalValue; PVTerminal=$m.PVTerminal
        UnflooredPerShare=$m.UnflooredPerShare; FlooredPerShare=$m.PerShare
        ZeroNewBorrowingPerShare=$result.ZeroBorrowing.PerShare
        PreFadeRatiosHeldPerShare=$result.PreFade.PerShare
    } | Format-List | Out-String -Width 260 | Write-Output

    Write-Output "$($s.ID) RATE SENSITIVITY"
    @($m.RateSensitivity | ForEach-Object {
        [pscustomobject]@{ RatePct=Pct $_.Rate; PerShare=R2 $_.PerShare }
    }) | Format-Table -AutoSize | Out-String -Width 120 | Write-Output
}

Write-Output "`nOUTCOME VALUES"
@($results | ForEach-Object {
    [pscustomobject]@{
        ID=$_.Scenario.ID; Name=$_.Scenario.Name; Probability=$_.Scenario.Probability
        PerShare=R2 $_.Main.PerShare; UnflooredPerShare=R2 $_.Main.UnflooredPerShare
        ZeroBorrowingPerShare=R2 $_.ZeroBorrowing.PerShare
        PreFadeRatiosPerShare=R2 $_.PreFade.PerShare
        WeightedContribution=R2 ($_.Scenario.Probability*$_.Main.PerShare)
    }
}) | Format-Table -AutoSize | Out-String -Width 260 | Write-Output
Write-Output "Probability sum: $probabilitySum"
Write-Output "Probability-weighted scenario value per share: $(R2 $weightedValue)"
