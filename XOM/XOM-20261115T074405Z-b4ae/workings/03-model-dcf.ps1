$ErrorActionPreference = 'Stop'

# Exxon Mobil model-stage DCF. All monetary amounts are USD millions unless stated.
# The schedule starts on the 2026-11-15 valuation date; period 1 ends 2027-11-15.

# Common constants and latest reported operating balance sheet.
$valuationDate = [datetime]'2026-11-15'
$treasury10Y = [decimal]0.0515
$impliedErp = [decimal]0.0441
$r = $treasury10Y + $impliedErp
$shares = [decimal]4079.222444
$cash = [decimal]12153
$minimumOperatingCash = [decimal]8000
$excessAssets = $cash - $minimumOperatingCash
$debt0 = [decimal]34250
$totalEquityInclNci = [decimal]272520
$investedCapital0 = $debt0 + $totalEquityInclNci - $excessAssets
$L = $debt0 / $investedCapital0
$ppe0 = [decimal]296955
$nwc0 = ([decimal]66533 + [decimal]21532 + [decimal]3270 + [decimal]4137) - ([decimal]78642 + [decimal]7044)
$otherOperatingNet0 = $investedCapital0 - $ppe0 - $nwc0
$eliminationRate = [decimal]168180 / [decimal]620276
$corporateRevenue0 = [decimal]560
$interestRates = @([decimal]0.0300,[decimal]0.0320,[decimal]0.0340,[decimal]0.0360,[decimal]0.0380,[decimal]0.0400,[decimal]0.0420,[decimal]0.0440,[decimal]0.0460,[decimal]0.0475)
$currentQuarterStubWeight = [decimal]46 / [decimal]365
$nextYearWeight = [decimal]319 / [decimal]365
$latestRunRevenue = [decimal]452656
$latestRunAdjustedNetIncome = [decimal]70020
$latestRunCashCapex = [decimal]28008
$latestRunDA = [decimal]27212

# Latest-quarter annualized segment revenue bases. These include intersegment sales.
$segmentBase = [ordered]@{
    Upstream = [decimal]124624
    Energy = [decimal]430272
    Chemical = [decimal]38664
    Specialty = [decimal]26716
}
$segmentNames = @('Upstream','Energy','Chemical','Specialty')

function DArray([double[]]$values) {
    $result = @()
    foreach ($value in $values) { $result += [decimal]$value }
    return ,$result
}

function SegmentHash([decimal]$upstream,[decimal]$energy,[decimal]$chemical,[decimal]$specialty) {
    return [ordered]@{ Upstream=$upstream; Energy=$energy; Chemical=$chemical; Specialty=$specialty }
}

function Linear([decimal]$start,[decimal]$end,[int]$period,[int]$lastPeriod=10) {
    if ($lastPeriod -le 1) { return $end }
    return $start + ($end - $start) * [decimal]($period - 1) / [decimal]($lastPeriod - 1)
}

function MaxD([decimal]$a,[decimal]$b) { if ($a -gt $b) { return $a } else { return $b } }

# Outcome inputs. Segment margins are pretax margins on segment revenue including intersegment sales.
# Volume and price/mix arrays are the annual changes for periods 2-10.
$outcomes = @(
    [ordered]@{
        ID='O1'; Name='Core delivery'; Probability=[decimal]0.44; G=[decimal]0.025
        P1Vol=(SegmentHash 1.05 1.01 1.02 1.02); P1Price=(SegmentHash 0.95 0.84 1.01 1.02)
        VolGrowth=[ordered]@{
            Upstream=(DArray @(0.07,0.07,0.04,0.02,0.00,-0.01,-0.01,0.00,0.00)); Energy=(DArray @(0.01,0.01,0.005,0,0,0,0,0,0))
            Chemical=(DArray @(0.02,0.02,0.015,0.01,0.005,0.005,0.005,0.005,0.005)); Specialty=(DArray @(0.03,0.03,0.02,0.015,0.01,0.01,0.005,0.005,0.005))
        }
        PriceGrowth=[ordered]@{ Upstream=(DArray @(0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025)); Energy=(DArray @(0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025)); Chemical=(DArray @(0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02)); Specialty=(DArray @(0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02)) }
        MarginStart=(SegmentHash 0.32 0.040 0.060 0.200); MarginEnd=(SegmentHash 0.28 0.050 0.080 0.200)
        CorporateCostRatioStart=[decimal]0.011; CorporateCostRatioEnd=[decimal]0.009
        P1DA=[decimal]29000; DAEndRatio=[decimal]0.065; P1Capex=[decimal]28000; PreFadeCapexRatio=[decimal]0.073
        WcRatioStart=[decimal]0.025; WcRatioEnd=[decimal]0.025; OtherRatioStart=[decimal]0.0010; OtherRatioEnd=[decimal]0.0010
        TaxStart=[decimal]0.26; TaxEnd=[decimal]0.25
    },
    [ordered]@{
        ID='O2'; Name='Technology breakout'; Probability=[decimal]0.12; G=[decimal]0.0275
        P1Vol=(SegmentHash 1.07 1.02 1.05 1.05); P1Price=(SegmentHash 0.97 0.86 1.02 1.03)
        VolGrowth=[ordered]@{
            Upstream=(DArray @(0.10,0.09,0.08,0.07,0.05,0.04,0.03,0.02,0.01)); Energy=(DArray @(0.02,0.02,0.02,0.02,0.015,0.01,0.01,0.005,0.005))
            Chemical=(DArray @(0.05,0.05,0.04,0.04,0.03,0.02,0.015,0.01,0.005)); Specialty=(DArray @(0.06,0.06,0.05,0.04,0.03,0.02,0.015,0.01,0.005))
        }
        PriceGrowth=[ordered]@{ Upstream=(DArray @(0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025)); Energy=(DArray @(0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025)); Chemical=(DArray @(0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025)); Specialty=(DArray @(0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025,0.025)) }
        MarginStart=(SegmentHash 0.33 0.045 0.070 0.210); MarginEnd=(SegmentHash 0.38 0.070 0.120 0.250)
        CorporateCostRatioStart=[decimal]0.012; CorporateCostRatioEnd=[decimal]0.008
        P1DA=[decimal]29800; DAEndRatio=[decimal]0.060; P1Capex=[decimal]30000; PreFadeCapexRatio=[decimal]0.080
        WcRatioStart=[decimal]0.027; WcRatioEnd=[decimal]0.027; OtherRatioStart=[decimal]0.0025; OtherRatioEnd=[decimal]0.0025
        TaxStart=[decimal]0.26; TaxEnd=[decimal]0.25
    },
    [ordered]@{
        ID='O3'; Name='Mature harvest'; Probability=[decimal]0.27; G=[decimal]0.020
        P1Vol=(SegmentHash 1.01 0.99 1.00 1.00); P1Price=(SegmentHash 0.92 0.81 0.97 1.00)
        VolGrowth=[ordered]@{
            Upstream=(DArray @(0.03,0.03,0.02,0.01,0.00,-0.01,-0.01,-0.005,0.00)); Energy=(DArray @(0.005,0.005,0,0,0,0,0,0,0))
            Chemical=(DArray @(0.01,0.01,0.005,0,0,0,0,0,0)); Specialty=(DArray @(0.02,0.02,0.01,0.01,0.005,0.005,0,0,0))
        }
        PriceGrowth=[ordered]@{ Upstream=(DArray @(0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02)); Energy=(DArray @(0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02)); Chemical=(DArray @(0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02)); Specialty=(DArray @(0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02)) }
        MarginStart=(SegmentHash 0.28 0.030 0.030 0.180); MarginEnd=(SegmentHash 0.24 0.040 0.050 0.180)
        CorporateCostRatioStart=[decimal]0.012; CorporateCostRatioEnd=[decimal]0.011
        P1DA=[decimal]28500; DAEndRatio=[decimal]0.070; P1Capex=[decimal]27000; PreFadeCapexRatio=[decimal]0.070
        WcRatioStart=[decimal]0.023; WcRatioEnd=[decimal]0.023; OtherRatioStart=[decimal]0.0010; OtherRatioEnd=[decimal]0.0010
        TaxStart=[decimal]0.26; TaxEnd=[decimal]0.25
    },
    [ordered]@{
        ID='O4'; Name='Execution drag'; Probability=[decimal]0.13; G=[decimal]0.010
        P1Vol=(SegmentHash 0.95 0.95 0.95 0.96); P1Price=(SegmentHash 0.92 0.81 0.95 0.98)
        VolGrowth=[ordered]@{
            Upstream=(DArray @(-0.01,-0.02,-0.01,0,0,0.005,0.005,0.005,0.005)); Energy=(DArray @(0,-0.01,-0.01,0,0,0.005,0.005,0.005,0.005))
            Chemical=(DArray @(-0.01,-0.02,-0.01,0,0.005,0.005,0.005,0.005,0.005)); Specialty=(DArray @(0,-0.01,0,0.005,0.005,0.005,0.005,0.005,0.005))
        }
        PriceGrowth=[ordered]@{ Upstream=(DArray @(0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01)); Energy=(DArray @(0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01)); Chemical=(DArray @(0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01)); Specialty=(DArray @(0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01,0.01)) }
        MarginStart=(SegmentHash 0.22 0.020 0.010 0.140); MarginEnd=(SegmentHash 0.22 0.030 0.040 0.150)
        CorporateCostRatioStart=[decimal]0.017; CorporateCostRatioEnd=[decimal]0.014
        P1DA=[decimal]29800; DAEndRatio=[decimal]0.075; P1Capex=[decimal]29000; PreFadeCapexRatio=[decimal]0.085
        WcRatioStart=[decimal]0.035; WcRatioEnd=[decimal]0.030; OtherRatioStart=[decimal]0.0025; OtherRatioEnd=[decimal]0.0015
        TaxStart=[decimal]0.26; TaxEnd=[decimal]0.25
    },
    [ordered]@{
        ID='O5'; Name='Demand reset'; Probability=[decimal]0.04; G=[decimal]0.000
        P1Vol=(SegmentHash 0.95 0.92 0.92 0.95); P1Price=(SegmentHash 0.88 0.80 0.92 0.97)
        VolGrowth=[ordered]@{
            Upstream=(DArray @(-0.03,-0.04,-0.03,-0.02,-0.01,0,0,0,0)); Energy=(DArray @(-0.05,-0.06,-0.05,-0.04,-0.03,-0.02,-0.01,0,0))
            Chemical=(DArray @(-0.04,-0.04,-0.03,-0.02,-0.01,0,0,0,0)); Specialty=(DArray @(-0.02,-0.02,-0.01,-0.01,0,0,0,0,0))
        }
        PriceGrowth=[ordered]@{ Upstream=(DArray @(0,0,0,0,0,0,0,0,0)); Energy=(DArray @(0,0,0,0,0,0,0,0,0)); Chemical=(DArray @(0,0,0,0,0,0,0,0,0)); Specialty=(DArray @(0,0,0,0,0,0,0,0,0)) }
        MarginStart=(SegmentHash 0.18 0.010 -0.020 0.100); MarginEnd=(SegmentHash 0.14 0.015 0.010 0.100)
        CorporateCostRatioStart=[decimal]0.025; CorporateCostRatioEnd=[decimal]0.015
        P1DA=[decimal]29800; DAEndRatio=[decimal]0.080; P1Capex=[decimal]26000; PreFadeCapexRatio=[decimal]0.065
        WcRatioStart=[decimal]0.020; WcRatioEnd=[decimal]0.020; OtherRatioStart=[decimal]0.0050; OtherRatioEnd=[decimal]0.0020
        TaxStart=[decimal]0.26; TaxEnd=[decimal]0.25
    }
)

function Get-OutcomeModel {
    param(
        [hashtable]$Definition,
        [decimal]$HurdleRate,
        [decimal]$DebtShare,
        [bool]$HoldPreFade=$false
    )

    $rows = @()
    $segmentRevenue = [ordered]@{}
    foreach ($segment in $segmentNames) {
        # Period 1 is explicitly composed of 46/365 at the latest-quarter run rate
        # and 319/365 at the outcome's future annualized factor. The target annual
        # factor is the volume factor times the price/mix factor.
        $targetAnnualFactor = $Definition.P1Vol[$segment] * $Definition.P1Price[$segment]
        $futureAnnualFactor = ($targetAnnualFactor - $currentQuarterStubWeight) / $nextYearWeight
        $segmentRevenue[$segment] = $segmentBase[$segment] * ($currentQuarterStubWeight + $nextYearWeight * $futureAnnualFactor)
    }
    $previousNwc = $nwc0
    $ppe = $ppe0
    $otherOperatingNet = $otherOperatingNet0
    $debt = $debt0
    $investedCapital = $investedCapital0
    $corporateRevenue = $corporateRevenue0
    $discountFactor = [decimal]1
    $pvForecast = [decimal]0
    $preFadePeriod = 7

    for ($period=1; $period -le 10; $period++) {
        if ($period -gt 1) {
            $growthIndex = $period - 2
            if ($HoldPreFade -and $period -ge 8) { $growthIndex = $preFadePeriod - 2 }
            foreach ($segment in $segmentNames) {
                $segmentRevenue[$segment] = $segmentRevenue[$segment] * ([decimal]1 + $Definition.VolGrowth[$segment][$growthIndex]) * ([decimal]1 + $Definition.PriceGrowth[$segment][$growthIndex])
            }
            $corporateRevenue = $corporateRevenue * ([decimal]1 + $Definition.G)
        }

        $totalSegmentRevenue = [decimal]0
        foreach ($segment in $segmentNames) { $totalSegmentRevenue += $segmentRevenue[$segment] }
        $revenue = $totalSegmentRevenue * ([decimal]1 - $eliminationRate) + $corporateRevenue

        $ratioPeriod = $period
        if ($HoldPreFade -and $period -ge 8) { $ratioPeriod = $preFadePeriod }
        $segmentPretax = [decimal]0
        $segmentMargins = [ordered]@{}
        foreach ($segment in $segmentNames) {
            $segmentMargins[$segment] = Linear $Definition.MarginStart[$segment] $Definition.MarginEnd[$segment] $ratioPeriod
            $segmentPretax += $segmentRevenue[$segment] * $segmentMargins[$segment]
        }
        $corporateCostRatio = Linear $Definition.CorporateCostRatioStart $Definition.CorporateCostRatioEnd $ratioPeriod
        $corporateCost = $revenue * $corporateCostRatio
        $openingDebt = $debt
        $interest = $openingDebt * $interestRates[$period-1]
        $pretax = $segmentPretax - $corporateCost - $interest
        $taxRate = Linear $Definition.TaxStart $Definition.TaxEnd $ratioPeriod
        $tax = (MaxD $pretax ([decimal]0)) * $taxRate
        $incomeIncludingNci = $pretax - $tax
        $nci = (MaxD $incomeIncludingNci ([decimal]0)) * [decimal]0.038
        $netIncome = $incomeIncludingNci - $nci

        if ($period -eq 1) {
            $da = $Definition.P1DA
        } else {
            $p1DaRatio = $Definition.P1DA / $rows[0].Revenue
            $daRatio = Linear $p1DaRatio $Definition.DAEndRatio $ratioPeriod
            $da = $revenue * $daRatio
        }
        $daRatioUsed = $da / $revenue

        $wcRatio = Linear $Definition.WcRatioStart $Definition.WcRatioEnd $ratioPeriod
        $endingNwc = $revenue * $wcRatio
        $wcInvestment = $endingNwc - $previousNwc
        $otherRatio = Linear $Definition.OtherRatioStart $Definition.OtherRatioEnd $ratioPeriod
        $otherReinvestment = $revenue * $otherRatio

        if ($period -eq 1) {
            $capex = $Definition.P1Capex
            $rawCapexRatio = $capex / $revenue
        } else {
            $p1CapexRatio = $Definition.P1Capex / $rows[0].Revenue
            $rawCapexRatio = Linear $p1CapexRatio $Definition.PreFadeCapexRatio $ratioPeriod 7
            if ($period -gt 7) { $rawCapexRatio = $Definition.PreFadeCapexRatio }
            $rawCapex = $revenue * $rawCapexRatio
            if (-not $HoldPreFade -and $period -ge 8) {
                $sustainableCapex = $da + $Definition.G * $investedCapital - $wcInvestment - $otherReinvestment
                $fadeWeight = [decimal]($period - 7) / [decimal]3
                $capex = $rawCapex * ([decimal]1 - $fadeWeight) + $sustainableCapex * $fadeWeight
            } else {
                $capex = $rawCapex
            }
        }
        $capexRatioUsed = $capex / $revenue
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = $DebtShare * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing

        $ppe += $capex - $da
        $otherOperatingNet += $otherReinvestment
        $debt += $netBorrowing
        $investedCapital += $netInvestment
        $operatingEquity = $investedCapital - $debt
        $previousNwc = $endingNwc

        $discountFactor *= ([decimal]1 + $HurdleRate)
        $pv = $ownerCash / $discountFactor
        $pvForecast += $pv
        $rows += [pscustomobject][ordered]@{
            Period=$period; EndDate=$valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            UpstreamRevenue=$segmentRevenue.Upstream; EnergyRevenue=$segmentRevenue.Energy; ChemicalRevenue=$segmentRevenue.Chemical; SpecialtyRevenue=$segmentRevenue.Specialty
            Revenue=$revenue; SegmentPretax=$segmentPretax; CorporateCost=$corporateCost; Interest=$interest; Pretax=$pretax; Tax=$tax; Nci=$nci; NetIncome=$netIncome
            DA=$da; Capex=$capex; WcInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            Ppe=$ppe; Nwc=$endingNwc; OtherOperatingNet=$otherOperatingNet; InvestedCapital=$investedCapital; Debt=$debt; OperatingEquity=$operatingEquity
            DiscountFactor=$discountFactor; PresentValue=$pv; TaxRate=$taxRate; DaRatio=$daRatioUsed; CapexRatio=$capexRatioUsed; WcRatio=$wcRatio; OtherRatio=$otherRatio
            UpstreamMargin=$segmentMargins.Upstream; EnergyMargin=$segmentMargins.Energy; ChemicalMargin=$segmentMargins.Chemical; SpecialtyMargin=$segmentMargins.Specialty; CorporateCostRatio=$corporateCostRatio
        }
    }

    $last = $rows[-1]
    $terminalSegmentRevenue = [ordered]@{}
    foreach ($segment in $segmentNames) {
        $property = "${segment}Revenue"
        $terminalSegmentRevenue[$segment] = $last.$property * ([decimal]1 + $Definition.G)
    }
    $terminalTotalSegmentRevenue = [decimal]0
    foreach ($segment in $segmentNames) { $terminalTotalSegmentRevenue += $terminalSegmentRevenue[$segment] }
    $terminalCorporateRevenue = $corporateRevenue * ([decimal]1 + $Definition.G)
    $terminalRevenue = $terminalTotalSegmentRevenue * ([decimal]1 - $eliminationRate) + $terminalCorporateRevenue
    $terminalSegmentPretax = [decimal]0
    foreach ($segment in $segmentNames) {
        $marginProperty = "${segment}Margin"
        $terminalSegmentPretax += $terminalSegmentRevenue[$segment] * $last.$marginProperty
    }
    $terminalCorporateCost = $terminalRevenue * $last.CorporateCostRatio
    $terminalInterest = $last.Debt * $interestRates[-1]
    $terminalPretax = $terminalSegmentPretax - $terminalCorporateCost - $terminalInterest
    $terminalTax = (MaxD $terminalPretax ([decimal]0)) * $last.TaxRate
    $terminalIncomeIncludingNci = $terminalPretax - $terminalTax
    $terminalNci = (MaxD $terminalIncomeIncludingNci ([decimal]0)) * [decimal]0.038
    $terminalNetIncome = $terminalIncomeIncludingNci - $terminalNci
    $terminalDa = $terminalRevenue * $last.DaRatio
    $terminalNwc = $terminalRevenue * $last.WcRatio
    $terminalWcInvestment = $terminalNwc - $last.Nwc
    $terminalOtherReinvestment = $terminalRevenue * $last.OtherRatio
    if ($HoldPreFade) {
        $terminalCapex = $terminalRevenue * $last.CapexRatio
    } else {
        $terminalCapex = $terminalDa + $Definition.G * $last.InvestedCapital - $terminalWcInvestment - $terminalOtherReinvestment
    }
    $terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWcInvestment + $terminalOtherReinvestment
    $terminalNetBorrowing = $DebtShare * $terminalNetInvestment
    $terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex - $terminalWcInvestment - $terminalOtherReinvestment + $terminalNetBorrowing
    $terminalValue = $terminalOwnerCash / ($HurdleRate - $Definition.G)
    $pvTerminal = $terminalValue / $last.DiscountFactor
    $unflooredEquityValue = $pvForecast + $pvTerminal + $excessAssets
    $equityValue = MaxD $unflooredEquityValue ([decimal]0)
    $perShare = $equityValue / $shares

    # Terminal return-on-new-capital checks use NOPAT before financing and total reinvestment.
    $terminalNopat = ($terminalSegmentPretax - $terminalCorporateCost) * ([decimal]1 - $last.TaxRate) * ([decimal]1 - [decimal]0.038)
    $lastNopat = ($last.SegmentPretax - $last.CorporateCost) * ([decimal]1 - $last.TaxRate) * ([decimal]1 - [decimal]0.038)
    # Reinvestment during the terminal year is divided by opening terminal-year NOPAT
    # so g / reinvestment rate is on the same period convention as delta NOPAT / delta IC.
    $terminalReinvestmentRate = if ($lastNopat -ne 0) { $terminalNetInvestment / $lastNopat } else { [decimal]0 }
    $ronicFromRate = if ($terminalReinvestmentRate -ne 0) { $Definition.G / $terminalReinvestmentRate } else { [decimal]0 }
    $ronicFromBalanceSheet = if ($terminalNetInvestment -ne 0) { ($terminalNopat - $lastNopat) / $terminalNetInvestment } else { [decimal]0 }

    return [pscustomobject][ordered]@{
        ID=$Definition.ID; Name=$Definition.Name; Probability=$Definition.Probability; G=$Definition.G
        Rows=$rows; PvForecast=$pvForecast; TerminalRevenue=$terminalRevenue; TerminalPretax=$terminalPretax; TerminalNetIncome=$terminalNetIncome
        TerminalDA=$terminalDa; TerminalCapex=$terminalCapex; TerminalWcInvestment=$terminalWcInvestment; TerminalOtherReinvestment=$terminalOtherReinvestment
        TerminalNetInvestment=$terminalNetInvestment; TerminalNetBorrowing=$terminalNetBorrowing; TerminalOwnerCash=$terminalOwnerCash; TerminalNopat=$terminalNopat
        TerminalReinvestmentRate=$terminalReinvestmentRate; RonicFromRate=$ronicFromRate; RonicFromBalanceSheet=$ronicFromBalanceSheet
        TerminalValue=$terminalValue; PvTerminal=$pvTerminal; UnflooredEquityValue=$unflooredEquityValue; EquityValue=$equityValue; PerShare=$perShare
    }
}

Write-Output 'KNOWN CALCULATION TEST'
$known = [decimal]100 / ([decimal]1 + [decimal]0.10)
Write-Output ('100 / 1.10 = {0:N12}; expected 90.909090909091' -f $known)
$knownDifference = $known - [decimal]90.90909090909090909090909091
if ($knownDifference -lt 0) { $knownDifference = -$knownDifference }
if ($knownDifference -gt [decimal]0.000000000001) { throw 'Decimal arithmetic test failed.' }

Write-Output "`nCOMMON CONSTANTS"
Write-Output ('r = {0:N4} + {1:N4} = {2:N4} ({3:N2}%)' -f $treasury10Y,$impliedErp,$r,($r*100))
Write-Output ('Excess assets = {0:N0} - {1:N0} = {2:N0}' -f $cash,$minimumOperatingCash,$excessAssets)
Write-Output ('Invested capital = debt {0:N0} + total equity incl. NCI {1:N0} - excess assets {2:N0} = {3:N0}' -f $debt0,$totalEquityInclNci,$excessAssets,$investedCapital0)
Write-Output ('L = {0:N0} / {1:N0} = {2:N12} ({3:N6}%)' -f $debt0,$investedCapital0,$L,($L*100))
Write-Output ('Opening NWC = ({0:N0}+{1:N0}+{2:N0}+{3:N0})-({4:N0}+{5:N0}) = {6:N0}' -f 66533,21532,3270,4137,78642,7044,$nwc0)
Write-Output ('Opening other operating net = {0:N0} - {1:N0} - {2:N0} = {3:N0}' -f $investedCapital0,$ppe0,$nwc0,$otherOperatingNet0)

$results = @()
$noBorrowResults = @()
$preFadeResults = @()
foreach ($definition in $outcomes) {
    $model = Get-OutcomeModel -Definition $definition -HurdleRate $r -DebtShare $L
    $noBorrow = Get-OutcomeModel -Definition $definition -HurdleRate $r -DebtShare ([decimal]0)
    $preFade = Get-OutcomeModel -Definition $definition -HurdleRate $r -DebtShare $L -HoldPreFade $true
    $downRate = Get-OutcomeModel -Definition $definition -HurdleRate ($r - [decimal]0.01) -DebtShare $L
    $upRate = Get-OutcomeModel -Definition $definition -HurdleRate ($r + [decimal]0.01) -DebtShare $L
    $results += $model; $noBorrowResults += $noBorrow; $preFadeResults += $preFade

    Write-Output ("`n{0} {1}" -f $model.ID,$model.Name)
    Write-Output 'Income and owner-cash schedule'
    foreach ($row in $model.Rows) {
        Write-Output ('P{0} {1} | seg rev U {2:N0} E {3:N0} C {4:N0} S {5:N0} | consolidated {6:N0} | pretax {7:N0} tax {8:N0} NI common {9:N0} | DA {10:N0} capex {11:N0} WC {12:N0} other {13:N0} borrowing {14:N0} | owner cash {15:N0} PV {16:N0}' -f $row.Period,$row.EndDate,$row.UpstreamRevenue,$row.EnergyRevenue,$row.ChemicalRevenue,$row.SpecialtyRevenue,$row.Revenue,$row.Pretax,$row.Tax,$row.NetIncome,$row.DA,$row.Capex,$row.WcInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCash,$row.PresentValue)
    }
    Write-Output 'Operating balance sheet'
    foreach ($row in $model.Rows) {
        Write-Output ('P{0} {1} | PP&E {2:N0} NWC {3:N0} other operating net {4:N0} | IC {5:N0} debt {6:N0} operating equity {7:N0}' -f $row.Period,$row.EndDate,$row.Ppe,$row.Nwc,$row.OtherOperatingNet,$row.InvestedCapital,$row.Debt,$row.OperatingEquity)
    }
    Write-Output ('Terminal | revenue {0:N0} NI {1:N0} DA {2:N0} capex {3:N0} WC investment {4:N0} other {5:N0} net investment {6:N0} borrowing {7:N0} owner cash {8:N0}' -f $model.TerminalRevenue,$model.TerminalNetIncome,$model.TerminalDA,$model.TerminalCapex,$model.TerminalWcInvestment,$model.TerminalOtherReinvestment,$model.TerminalNetInvestment,$model.TerminalNetBorrowing,$model.TerminalOwnerCash)
    Write-Output ('PV forecast {0:N0}; terminal value {1:N0}; PV terminal {2:N0}; excess {3:N0}; unfloored equity {4:N0}; per share {5:N2}' -f $model.PvForecast,$model.TerminalValue,$model.PvTerminal,$excessAssets,$model.UnflooredEquityValue,$model.PerShare)
    Write-Output ('No-net-borrowing per share {0:N2}; pre-fade-ratios-held per share {1:N2}; rate -100bp {2:N2}; rate +100bp {3:N2}' -f $noBorrow.PerShare,$preFade.PerShare,$downRate.PerShare,$upRate.PerShare)
    Write-Output ('Terminal reinvestment/NOPAT {0:N6}; g/reinvestment {1:N4}%; balance-sheet incremental RONIC {2:N4}%' -f $model.TerminalReinvestmentRate,($model.RonicFromRate*100),($model.RonicFromBalanceSheet*100))
}

Write-Output "`nPERIOD-1 COMPONENT CHECK"
Write-Output ('46-day current-quarter stub weight {0:N12}; next 319 days weight {1:N12}; sum {2:N12}' -f $currentQuarterStubWeight,$nextYearWeight,($currentQuarterStubWeight+$nextYearWeight))
foreach ($model in $results) {
    $p1 = $model.Rows[0]
    $futureRevenue = ($p1.Revenue - $currentQuarterStubWeight * $latestRunRevenue) / $nextYearWeight
    $futureNetIncome = ($p1.NetIncome - $currentQuarterStubWeight * $latestRunAdjustedNetIncome) / $nextYearWeight
    $futureCapex = ($p1.Capex - $currentQuarterStubWeight * $latestRunCashCapex) / $nextYearWeight
    $futureDA = ($p1.DA - $currentQuarterStubWeight * $latestRunDA) / $nextYearWeight
    Write-Output ('{0} = 46/365 latest run + 319/365 future annualized: revenue {1:N0}, NI {2:N0} ({3:N3}% margin), capex {4:N0}, DA {5:N0}' -f $model.ID,$futureRevenue,$futureNetIncome,($futureNetIncome/$futureRevenue*100),$futureCapex,$futureDA)
}

$probabilitySum = [decimal]0
$weightedValue = [decimal]0
$weightedNoBorrowValue = [decimal]0
Write-Output "`nOUTCOME VALUES"
for ($i=0; $i -lt $results.Count; $i++) {
    $probabilitySum += $results[$i].Probability
    $weightedValue += $results[$i].Probability * $results[$i].PerShare
    $weightedNoBorrowValue += $results[$i].Probability * $noBorrowResults[$i].PerShare
    Write-Output ('{0} {1,-22} prob {2:N2}% value {3:N2} no-borrow {4:N2} pre-fade {5:N2}' -f $results[$i].ID,$results[$i].Name,($results[$i].Probability*100),$results[$i].PerShare,$noBorrowResults[$i].PerShare,$preFadeResults[$i].PerShare)
}
Write-Output ('Probability sum {0:N12}; weighted value {1:N2}; weighted no-borrow value {2:N2}' -f $probabilitySum,$weightedValue,$weightedNoBorrowValue)
if ($probabilitySum -ne [decimal]1) { throw 'Outcome probabilities do not sum exactly to 1.' }
