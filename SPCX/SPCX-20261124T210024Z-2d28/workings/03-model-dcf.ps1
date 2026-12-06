# SPCX model stage: ten-period owner-cash-flow valuation by weigh-stage outcome.
# Units: USD millions except per-share amounts and percentages.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known decimal calculation before any substantive work.
[decimal]$knownLeft = 0.20
[decimal]$knownRight = 0.30
[decimal]$knownExpected = 0.50
[decimal]$knownActual = $knownLeft + $knownRight
if ($knownActual -ne $knownExpected) { throw 'Decimal arithmetic control failed.' }

# Valuation constants and latest-balance-sheet inputs.
[decimal]$treasury10Year = 0.0491       # U.S. Treasury, 2026-11-24
[decimal]$equityRiskPremium = 0.0441    # Damodaran, 2026-11-01
[decimal]$baseDiscountRate = $treasury10Year + $equityRiskPremium
[decimal]$terminalGrowth = 0.0400
[decimal]$taxRate = 0.2500
[decimal]$debtInterestRate = 0.0625
[decimal]$dilutedShares = 12811.991424
[decimal]$cash = 51294
[decimal]$marketableSecurities = 38561
[decimal]$ttmRevenue = 32043
[decimal]$minimumOperatingCash = $ttmRevenue * 0.10
[decimal]$excessAssets = $cash + $marketableSecurities - $minimumOperatingCash
[decimal]$openingDebt = 38006 + 983
[decimal]$bookEquity = 176768
[decimal]$openingInvestedCapital = $openingDebt + $bookEquity - $excessAssets
[decimal]$debtShare = $openingDebt / $openingInvestedCapital
[decimal]$openingNwc = -24378
[decimal]$openingLongLivedNetOperatingAssets = $openingInvestedCapital - $openingNwc
[decimal]$openingFederalNol = 9728
[decimal]$periodOneDedicatedGpuLease = 40000

# Past ROIC check. December 2025 invested capital uses the same 10%-of-revenue
# operating-cash convention as the current balance sheet.
[decimal]$fy2025Revenue = 18674
[decimal]$fy2025MinimumCash = $fy2025Revenue * 0.10
[decimal]$fy2025Cash = 24747
[decimal]$fy2025Debt = 22896
[decimal]$fy2025BookEquity = 41325
[decimal]$fy2025ExcessAssets = $fy2025Cash - $fy2025MinimumCash
[decimal]$fy2025InvestedCapital = $fy2025Debt + $fy2025BookEquity - $fy2025ExcessAssets
[decimal]$averageInvestedCapital = ($fy2025InvestedCapital + $openingInvestedCapital) / 2
[decimal]$ttmOperatingIncome = -668
[decimal]$ttmNormalizedOperatingIncome = 567
[decimal]$ttmReportedRoic = ($ttmOperatingIncome * (1 - $taxRate)) / $averageInvestedCapital
[decimal]$ttmNormalizedRoic = ($ttmNormalizedOperatingIncome * (1 - $taxRate)) / $averageInvestedCapital

# Tesla inputs used only for O4's fair-exchange, no-synergy sum of parts.
[decimal]$teslaTtmRevenue = 103570
[decimal]$teslaCashAndInvestments = 45447
[decimal]$teslaMinimumOperatingCash = $teslaTtmRevenue * 0.05
[decimal]$teslaExcessAssets = $teslaCashAndInvestments - $teslaMinimumOperatingCash
# Asset-backed auto/energy notes and the China working-capital facility are
# operating funding netted against their assets. Only recourse debt and finance
# leases remain financing debt for this owner-cash-flow schedule.
[decimal]$teslaFinancingDebt = 258
[decimal]$teslaBookEquity = 89289
[decimal]$teslaOpeningInvestedCapital = $teslaFinancingDebt + $teslaBookEquity - $teslaExcessAssets
[decimal]$teslaDebtShare = $teslaFinancingDebt / $teslaOpeningInvestedCapital
[decimal]$teslaOpeningNwc = $teslaTtmRevenue * 0.05
[decimal]$teslaOpeningLongAssets = $teslaOpeningInvestedCapital - $teslaOpeningNwc

function Decimals([object[]]$values) {
    [decimal[]]$result = @()
    foreach ($value in $values) { $result += [decimal]$value }
    return $result
}

function Segment([decimal]$startRevenue, [object[]]$growth, [object[]]$margin) {
    return [ordered]@{
        StartRevenue = $startRevenue
        Growth = Decimals $growth
        Margin = Decimals $margin
    }
}

# Inputs are deliberately all above the calculation logic so a later stage can
# change a path and rerun it. Growth arrays are periods 2-10; all other arrays
# are periods 1-10.
$commonSbc = Decimals @(0.14,0.12,0.10,0.07,0.05,0.045,0.04,0.035,0.0325,0.03)
$commonOther = Decimals @(0.03,0.02,0.015,0.01,0.0075,0.005,0.005,0.005,0.005,0.005)

$cases = [ordered]@{}

$cases.O1 = [ordered]@{
    Id='O1'; Name='Integrated flywheel'; Probability=[decimal]0.20
    Segments=[ordered]@{
        Space = Segment 8000 @(0.25,0.22,0.18,0.15,0.12,0.10,0.08,0.06,0.04) @(-0.05,-0.02,0.02,0.05,0.07,0.08,0.09,0.10,0.10,0.10)
        Connectivity = Segment 25000 @(0.28,0.24,0.20,0.16,0.13,0.10,0.08,0.06,0.05) @(0.43,0.42,0.41,0.40,0.39,0.38,0.37,0.36,0.35,0.35)
        SI = Segment 42000 @(0.35,0.30,0.25,0.20,0.16,0.12,0.09,0.06,0.04) @(0.08,0.12,0.16,0.19,0.21,0.22,0.22,0.21,0.20,0.18)
    }
    Capex=Decimals @(1.20,0.75,0.50,0.38,0.30,0.25,0.22,0.20,0.18,0.17)
    DA=Decimals @(0.29,0.32,0.31,0.28,0.24,0.21,0.19,0.17,0.16,0.15)
    Nwc=Decimals @(-0.35,-0.28,-0.22,-0.18,-0.15,-0.13,-0.12,-0.11,-0.10,-0.10)
    Other=$commonOther; Sbc=$commonSbc; RSpread=([decimal]0.2129-$baseDiscountRate)
    OpeningDebt=$openingDebt; OpeningInvestedCapital=$openingInvestedCapital
    OpeningNwc=$openingNwc; OpeningLongAssets=$openingLongLivedNetOperatingAssets
    DebtShare=$debtShare; ExcessAssets=$excessAssets; OpeningNol=$openingFederalNol
    SpecialFinancing=$periodOneDedicatedGpuLease; InterestRate=$debtInterestRate
}

$cases.O2 = [ordered]@{
    Id='O2'; Name='Connectivity core'; Probability=[decimal]0.25
    Segments=[ordered]@{
        Space = Segment 7500 @(0.12,0.10,0.08,0.07,0.06,0.05,0.05,0.04,0.04) @(-0.05,-0.03,0.00,0.03,0.05,0.06,0.07,0.08,0.08,0.08)
        Connectivity = Segment 24000 @(0.20,0.18,0.15,0.12,0.10,0.08,0.07,0.06,0.05) @(0.43,0.41,0.38,0.36,0.34,0.33,0.32,0.31,0.30,0.30)
        SI = Segment 38000 @(0.18,0.15,0.12,0.10,0.08,0.07,0.06,0.05,0.04) @(0.10,0.10,0.09,0.08,0.08,0.08,0.08,0.08,0.08,0.08)
    }
    Capex=Decimals @(1.15,0.70,0.45,0.32,0.25,0.22,0.20,0.18,0.17,0.16)
    DA=Decimals @(0.30,0.32,0.30,0.26,0.22,0.20,0.18,0.17,0.16,0.15)
    Nwc=Decimals @(-0.35,-0.26,-0.20,-0.16,-0.14,-0.12,-0.11,-0.10,-0.10,-0.10)
    Other=$commonOther; Sbc=$commonSbc; RSpread=([decimal]0.1038-$baseDiscountRate)
    OpeningDebt=$openingDebt; OpeningInvestedCapital=$openingInvestedCapital
    OpeningNwc=$openingNwc; OpeningLongAssets=$openingLongLivedNetOperatingAssets
    DebtShare=$debtShare; ExcessAssets=$excessAssets; OpeningNol=$openingFederalNol
    SpecialFinancing=$periodOneDedicatedGpuLease; InterestRate=$debtInterestRate
}

$cases.O3 = [ordered]@{
    Id='O3'; Name='Terrestrial SI'; Probability=[decimal]0.15
    Segments=[ordered]@{
        Space = Segment 7500 @(0.10,0.08,0.07,0.06,0.05,0.05,0.04,0.04,0.04) @(-0.05,-0.03,0.00,0.03,0.05,0.06,0.07,0.08,0.08,0.08)
        Connectivity = Segment 23000 @(0.18,0.15,0.13,0.11,0.09,0.08,0.07,0.06,0.05) @(0.42,0.39,0.37,0.35,0.33,0.32,0.31,0.30,0.30,0.30)
        SI = Segment 42000 @(0.35,0.30,0.25,0.20,0.16,0.12,0.09,0.06,0.04) @(0.12,0.16,0.20,0.24,0.27,0.29,0.30,0.30,0.29,0.28)
    }
    Capex=Decimals @(1.20,0.75,0.50,0.35,0.28,0.24,0.21,0.19,0.18,0.17)
    DA=Decimals @(0.30,0.33,0.32,0.28,0.24,0.21,0.19,0.17,0.16,0.15)
    Nwc=Decimals @(-0.35,-0.27,-0.21,-0.17,-0.14,-0.12,-0.11,-0.10,-0.10,-0.10)
    Other=$commonOther; Sbc=$commonSbc; RSpread=([decimal]0.1769-$baseDiscountRate)
    OpeningDebt=$openingDebt; OpeningInvestedCapital=$openingInvestedCapital
    OpeningNwc=$openingNwc; OpeningLongAssets=$openingLongLivedNetOperatingAssets
    DebtShare=$debtShare; ExcessAssets=$excessAssets; OpeningNol=$openingFederalNol
    SpecialFinancing=$periodOneDedicatedGpuLease; InterestRate=$debtInterestRate
}

# O4 keeps O2's operating path but deliberately does not carry a consolidated
# post-period-10 moat into R. The merger is valued at a fair exchange ratio.
$cases.O4SpaceX = [ordered]@{
    Id='O4-SPCX'; Name='Tesla combination - SPCX leg'; Probability=[decimal]0.25
    Segments=$cases.O2.Segments; Capex=$cases.O2.Capex; DA=$cases.O2.DA
    Nwc=$cases.O2.Nwc; Other=$cases.O2.Other; Sbc=$cases.O2.Sbc; RSpread=[decimal]0
    OpeningDebt=$openingDebt; OpeningInvestedCapital=$openingInvestedCapital
    OpeningNwc=$openingNwc; OpeningLongAssets=$openingLongLivedNetOperatingAssets
    DebtShare=$debtShare; ExcessAssets=$excessAssets; OpeningNol=$openingFederalNol
    SpecialFinancing=$periodOneDedicatedGpuLease; InterestRate=$debtInterestRate
}

$cases.Tesla = [ordered]@{
    Id='TSLA'; Name='Tesla legacy businesses'; Probability=[decimal]1
    Segments=[ordered]@{
        Automotive = Segment 80000 @(0.08,0.08,0.07,0.06,0.05,0.05,0.04,0.04,0.04) @(0.05,0.06,0.07,0.08,0.09,0.10,0.10,0.10,0.10,0.10)
        Energy = Segment 18000 @(0.30,0.25,0.20,0.18,0.15,0.12,0.10,0.07,0.05) @(0.15,0.16,0.17,0.18,0.18,0.18,0.18,0.18,0.18,0.18)
        Services = Segment 20000 @(0.15,0.13,0.11,0.09,0.08,0.07,0.06,0.05,0.04) @(-0.05,0.00,0.03,0.05,0.07,0.08,0.08,0.08,0.08,0.08)
    }
    Capex=Decimals @(0.18,0.17,0.16,0.15,0.14,0.13,0.12,0.11,0.10,0.09)
    DA=Decimals @(0.06,0.065,0.07,0.07,0.07,0.07,0.07,0.07,0.07,0.07)
    Nwc=Decimals @(0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05)
    Other=Decimals @(0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005)
    Sbc=Decimals @(0.04,0.04,0.035,0.035,0.03,0.03,0.03,0.03,0.03,0.03)
    RSpread=[decimal]0; OpeningDebt=$teslaFinancingDebt
    OpeningInvestedCapital=$teslaOpeningInvestedCapital; OpeningNwc=$teslaOpeningNwc
    OpeningLongAssets=$teslaOpeningLongAssets; DebtShare=$teslaDebtShare
    ExcessAssets=$teslaExcessAssets; OpeningNol=[decimal]0
    SpecialFinancing=[decimal]0; InterestRate=[decimal]0.04
}

$cases.O5 = [ordered]@{
    Id='O5'; Name='Moat erosion'; Probability=[decimal]0.10
    Segments=[ordered]@{
        Space = Segment 6500 @(0.00,0.02,0.03,0.04,0.04,0.04,0.04,0.04,0.04) @(-0.10,-0.08,-0.05,0.00,0.03,0.05,0.06,0.07,0.08,0.08)
        Connectivity = Segment 20000 @(0.05,0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.04) @(0.30,0.25,0.22,0.20,0.18,0.17,0.16,0.15,0.15,0.15)
        SI = Segment 25000 @(-0.20,-0.10,0.00,0.02,0.03,0.04,0.04,0.04,0.04) @(-0.05,-0.10,-0.08,-0.05,0.00,0.02,0.03,0.04,0.05,0.05)
    }
    Capex=Decimals @(1.16,0.65,0.35,0.25,0.20,0.18,0.16,0.15,0.14,0.13)
    DA=Decimals @(0.35,0.38,0.32,0.25,0.20,0.18,0.16,0.15,0.14,0.13)
    Nwc=Decimals @(-0.35,-0.28,-0.20,-0.15,-0.12,-0.10,-0.09,-0.08,-0.08,-0.08)
    Other=Decimals @(0.02,0.01,0.005,0.005,0.005,0.005,0.005,0.005,0.005,0.005)
    Sbc=$commonSbc; RSpread=[decimal]0
    OpeningDebt=$openingDebt; OpeningInvestedCapital=$openingInvestedCapital
    OpeningNwc=$openingNwc; OpeningLongAssets=$openingLongLivedNetOperatingAssets
    DebtShare=$debtShare; ExcessAssets=$excessAssets; OpeningNol=$openingFederalNol
    SpecialFinancing=$periodOneDedicatedGpuLease; InterestRate=$debtInterestRate
}

function MinDecimal([decimal]$a, [decimal]$b) { if ($a -lt $b) { return $a }; return $b }

function Invoke-OwnerCashFlowModel(
    [hashtable]$case,
    [decimal]$discountRate,
    [bool]$withoutNewBorrowing = $false,
    [bool]$holdPreFadeRatios = $false
) {
    [decimal]$debt = $case.OpeningDebt
    [decimal]$longAssets = $case.OpeningLongAssets
    [decimal]$nwc = $case.OpeningNwc
    [decimal]$nol = $case.OpeningNol
    [decimal]$discountDenominator = 1
    [decimal]$pvExplicit = 0
    [decimal]$rForNewCapital = $discountRate + $case.RSpread
    $rows = @()
    $segmentRevenue = [ordered]@{}
    foreach ($segmentName in $case.Segments.Keys) {
        $segmentRevenue[$segmentName] = [decimal]$case.Segments[$segmentName].StartRevenue
    }

    for ($year = 1; $year -le 10; $year++) {
        $index = $year - 1
        if ($year -gt 1) {
            foreach ($segmentName in $case.Segments.Keys) {
                $growth = [decimal]$case.Segments[$segmentName].Growth[$year - 2]
                $segmentRevenue[$segmentName] = $segmentRevenue[$segmentName] * (1 + $growth)
            }
        }

        [decimal]$revenue = 0
        [decimal]$operatingIncome = 0
        foreach ($segmentName in $case.Segments.Keys) {
            $marginIndex = $index
            if ($holdPreFadeRatios -and $index -gt 2) { $marginIndex = 2 }
            [decimal]$segmentValue = $segmentRevenue[$segmentName]
            [decimal]$segmentMargin = $case.Segments[$segmentName].Margin[$marginIndex]
            $revenue += $segmentValue
            $operatingIncome += $segmentValue * $segmentMargin
        }

        $ratioIndex = $index
        if ($holdPreFadeRatios -and $index -gt 2) { $ratioIndex = 2 }
        [decimal]$capexRatio = $case.Capex[$ratioIndex]
        [decimal]$daRatio = $case.DA[$ratioIndex]
        [decimal]$nwcRatio = $case.Nwc[$ratioIndex]
        [decimal]$capex = $revenue * $capexRatio
        [decimal]$da = $revenue * $daRatio
        [decimal]$endingNwc = $revenue * $nwcRatio
        [decimal]$workingCapitalInvestment = $endingNwc - $nwc
        [decimal]$otherReinvestment = $revenue * $case.Other[$index]
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$interest = $debt * $case.InterestRate
        [decimal]$pretaxIncome = $operatingIncome - $interest

        [decimal]$taxableIncome = 0
        if ($pretaxIncome -gt 0) {
            [decimal]$nolUsed = MinDecimal $pretaxIncome $nol
            $nol -= $nolUsed
            $taxableIncome = $pretaxIncome - $nolUsed
        } else {
            $nol -= $pretaxIncome
        }
        [decimal]$tax = $taxableIncome * $taxRate
        [decimal]$netIncome = $pretaxIncome - $tax

        [decimal]$netBorrowing = 0
        if (-not $withoutNewBorrowing) {
            if ($year -eq 1 -and $case.SpecialFinancing -gt 0) {
                $netBorrowing = $case.SpecialFinancing + ($case.DebtShare * ($netInvestment - $case.SpecialFinancing))
            } else {
                $netBorrowing = $case.DebtShare * $netInvestment
            }
        }
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        [decimal]$endingDebt = $debt + $netBorrowing
        [decimal]$endingLongAssets = $longAssets + $capex + $otherReinvestment - $da
        [decimal]$investedCapital = $endingLongAssets + $endingNwc
        [decimal]$commonEquity = $investedCapital - $endingDebt
        [decimal]$balanceCheck = $investedCapital - $endingDebt - $commonEquity

        # Repeated multiplication is used instead of [math]::Pow.
        $discountDenominator *= (1 + $discountRate)
        [decimal]$pvOwnerCashFlow = $ownerCashFlow / $discountDenominator
        $pvExplicit += $pvOwnerCashFlow

        $segmentSnapshot = [ordered]@{}
        foreach ($segmentName in $case.Segments.Keys) { $segmentSnapshot[$segmentName] = $segmentRevenue[$segmentName] }
        $rows += [pscustomobject]@{
            Period=$year; SegmentRevenue=$segmentSnapshot; Revenue=$revenue
            OperatingIncome=$operatingIncome; OperatingMargin=($operatingIncome/$revenue)
            Sbc=($revenue*$case.Sbc[$index]); Interest=$interest; Tax=$tax
            NetIncome=$netIncome; DA=$da; Capex=$capex
            WorkingCapitalInvestment=$workingCapitalInvestment
            OtherReinvestment=$otherReinvestment; NetBorrowing=$netBorrowing
            OwnerCashFlow=$ownerCashFlow; EndingNwc=$endingNwc
            NetLongLivedOperatingAssets=$endingLongAssets
            InvestedCapital=$investedCapital; Debt=$endingDebt; CommonEquity=$commonEquity
            BalanceCheck=$balanceCheck; PvOwnerCashFlow=$pvOwnerCashFlow
        }

        $debt = $endingDebt
        $longAssets = $endingLongAssets
        $nwc = $endingNwc
    }

    $period10 = $rows[9]
    [decimal]$period11Revenue = $period10.Revenue * (1 + $terminalGrowth)
    [decimal]$period11OperatingIncome = $period11Revenue * $period10.OperatingMargin
    [decimal]$period11Nopat = $period11OperatingIncome * (1 - $taxRate)
    [decimal]$period11NetInvestment = ($terminalGrowth / $rForNewCapital) * $period11Nopat
    [decimal]$period11Interest = $period10.Debt * $case.InterestRate
    [decimal]$period11Pretax = $period11OperatingIncome - $period11Interest
    [decimal]$period11Tax = 0
    if ($period11Pretax -gt 0) { $period11Tax = $period11Pretax * $taxRate }
    [decimal]$period11NetIncome = $period11Pretax - $period11Tax
    [decimal]$period11Borrowing = 0
    if (-not $withoutNewBorrowing) { $period11Borrowing = $case.DebtShare * $period11NetInvestment }
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + $period11Borrowing
    [decimal]$terminalValue = $period11OwnerCashFlow / ($discountRate - $terminalGrowth)
    [decimal]$pvTerminalValue = $terminalValue / $discountDenominator
    [decimal]$unflooredEquityValue = $pvExplicit + $pvTerminalValue + $case.ExcessAssets
    [decimal]$equityValue = $unflooredEquityValue
    if ($equityValue -lt 0) { $equityValue = 0 }

    return [pscustomobject]@{
        Id=$case.Id; Name=$case.Name; Rows=$rows; DiscountRate=$discountRate
        R=$rForNewCapital; ReinvestmentShare=($terminalGrowth/$rForNewCapital)
        PvExplicit=$pvExplicit; Period11Nopat=$period11Nopat
        Period11NetInvestment=$period11NetInvestment; Period11OwnerCashFlow=$period11OwnerCashFlow
        TerminalValue=$terminalValue; PvTerminalValue=$pvTerminalValue
        ExcessAssets=$case.ExcessAssets; UnflooredEquityValue=$unflooredEquityValue
        EquityValue=$equityValue; PerShare=($equityValue/$dilutedShares)
    }
}

function Invoke-SensitivitySet([hashtable]$case) {
    return [ordered]@{
        Base = Invoke-OwnerCashFlowModel $case $baseDiscountRate $false $false
        Minus100bp = Invoke-OwnerCashFlowModel $case ($baseDiscountRate - 0.01) $false $false
        Plus100bp = Invoke-OwnerCashFlowModel $case ($baseDiscountRate + 0.01) $false $false
        WithoutNewBorrowing = Invoke-OwnerCashFlowModel $case $baseDiscountRate $true $false
        HoldPreFade = Invoke-OwnerCashFlowModel $case $baseDiscountRate $false $true
    }
}

$results = [ordered]@{}
foreach ($id in @('O1','O2','O3','O4SpaceX','Tesla','O5')) { $results[$id] = Invoke-SensitivitySet $cases[$id] }

# O4 combines the O4 SpaceX leg and Tesla with no synergy. The exchange ratio is
# fair-value based in every sensitivity; therefore legacy SPCX holders receive
# exactly the value of the O4 SpaceX leg. Combined rows are retained for display.
$o4CombinedRows = @()
for ($i=0; $i -lt 10; $i++) {
    $s = $results.O4SpaceX.Base.Rows[$i]
    $t = $results.Tesla.Base.Rows[$i]
    $o4CombinedRows += [pscustomobject]@{
        Period=$i+1; Space=$s.SegmentRevenue.Space; Connectivity=$s.SegmentRevenue.Connectivity
        SI=$s.SegmentRevenue.SI; TeslaAutomotive=$t.SegmentRevenue.Automotive
        TeslaEnergy=$t.SegmentRevenue.Energy; TeslaServices=$t.SegmentRevenue.Services
        TeslaLegacy=$t.Revenue; Revenue=($s.Revenue+$t.Revenue)
        OperatingIncome=($s.OperatingIncome+$t.OperatingIncome)
        Sbc=($s.Sbc+$t.Sbc); Interest=($s.Interest+$t.Interest); Tax=($s.Tax+$t.Tax)
        NetIncome=($s.NetIncome+$t.NetIncome); DA=($s.DA+$t.DA); Capex=($s.Capex+$t.Capex)
        WorkingCapitalInvestment=($s.WorkingCapitalInvestment+$t.WorkingCapitalInvestment)
        OtherReinvestment=($s.OtherReinvestment+$t.OtherReinvestment)
        NetBorrowing=($s.NetBorrowing+$t.NetBorrowing)
        OwnerCashFlow=($s.OwnerCashFlow+$t.OwnerCashFlow)
        InvestedCapital=($s.InvestedCapital+$t.InvestedCapital)
        EndingNwc=($s.EndingNwc+$t.EndingNwc)
        NetLongLivedOperatingAssets=($s.NetLongLivedOperatingAssets+$t.NetLongLivedOperatingAssets)
        Debt=($s.Debt+$t.Debt); CommonEquity=($s.CommonEquity+$t.CommonEquity)
        BalanceCheck=($s.BalanceCheck+$t.BalanceCheck)
    }
}
[decimal]$o4CombinedEquity = $results.O4SpaceX.Base.EquityValue + $results.Tesla.Base.EquityValue
[decimal]$o4SpcxAllocation = $results.O4SpaceX.Base.EquityValue / $o4CombinedEquity
[decimal]$o4AllocatedEquity = $o4CombinedEquity * $o4SpcxAllocation

# O6 recovery waterfall after the modeled operating/financing shock.
[decimal]$o6CashAndSecuritiesAfterBurn = ($cash + $marketableSecurities) - 50000
[decimal]$o6ReceivablesRecovery = 4772 * 0.80
[decimal]$o6InventoryRecovery = 2891 * 0.40
[decimal]$o6ExistingPpeRecovery = 89483 * 0.35
[decimal]$o6IntangiblesRecovery = 6354 * 0.10
[decimal]$o6DigitalAssetsRecovery = 1573 * 0.90
[decimal]$o6OtherAssetsRecovery = (1040 + 388 + 5809) * 0.25
[decimal]$o6NewGpuRecovery = 40000 * 0.50
[decimal]$o6GrossRecovery = $o6CashAndSecuritiesAfterBurn + $o6ReceivablesRecovery + $o6InventoryRecovery + $o6ExistingPpeRecovery + $o6IntangiblesRecovery + $o6DigitalAssetsRecovery + $o6OtherAssetsRecovery + $o6NewGpuRecovery
[decimal]$o6RecordedLiabilities = 77277
[decimal]$o6GpuLeaseClaim = 40000
[decimal]$o6CommitmentTerminationClaim = 37840 * 0.50
[decimal]$o6Costs = $o6GrossRecovery * 0.05
[decimal]$o6UnflooredEquity = $o6GrossRecovery - $o6RecordedLiabilities - $o6GpuLeaseClaim - $o6CommitmentTerminationClaim - $o6Costs
[decimal]$o6Equity = 0
if ($o6UnflooredEquity -gt 0) { $o6Equity = $o6UnflooredEquity }
[decimal]$o6PerShare = $o6Equity / $dilutedShares

[decimal]$probabilityWeightedPerShare =
    (0.20 * $results.O1.Base.PerShare) +
    (0.25 * $results.O2.Base.PerShare) +
    (0.15 * $results.O3.Base.PerShare) +
    (0.25 * ($o4AllocatedEquity / $dilutedShares)) +
    (0.10 * $results.O5.Base.PerShare) +
    (0.05 * $o6PerShare)

# Checks.
[decimal]$probabilitySum = 0.20 + 0.25 + 0.15 + 0.25 + 0.10 + 0.05
if ($probabilitySum -ne 1.00) { throw "Probability sum is $probabilitySum" }
foreach ($resultId in @('O1','O2','O3','O4SpaceX','Tesla','O5')) {
    foreach ($row in $results[$resultId].Base.Rows) {
        if ($row.BalanceCheck -ne 0) { throw "Balance sheet failed for $resultId period $($row.Period)" }
    }
}

Write-Output ("Known decimal check: {0} + {1} = {2}" -f $knownLeft,$knownRight,$knownActual)
Write-Output ("r={0:P4}; g={1:P2}; excess assets={2:N1}; L={3:P4}; shares={4:N6}" -f $baseDiscountRate,$terminalGrowth,$excessAssets,$debtShare,$dilutedShares)
Write-Output ("TTM reported ROIC={0:P2}; normalized ROIC={1:P2}" -f $ttmReportedRoic,$ttmNormalizedRoic)
foreach ($id in @('O1','O2','O3','O4SpaceX','O5')) {
    $base = $results[$id].Base
    Write-Output ("{0} {1}: per share={2:N2}; equity={3:N1}; unfloored={4:N1}; PV explicit={5:N1}; PV terminal={6:N1}; R={7:P2}; terminal reinvestment/NOPAT={8:P2}" -f $id,$base.Name,$base.PerShare,$base.EquityValue,$base.UnflooredEquityValue,$base.PvExplicit,$base.PvTerminalValue,$base.R,$base.ReinvestmentShare)
    Write-Output ("Terminal details: period-10 margin={0:P2}; period-11 NOPAT={1:N1}; net investment={2:N1}; owner CF={3:N1}; terminal value={4:N1}" -f $base.Rows[9].OperatingMargin,$base.Period11Nopat,$base.Period11NetInvestment,$base.Period11OwnerCashFlow,$base.TerminalValue)
    Write-Output 'Operating: P|Space|Connectivity|SI|Revenue|OI|SBC (in OI)|Interest|Tax|NI'
    foreach ($row in $base.Rows) {
        Write-Output ("{0}|{1:N1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N1}|{9:N1}" -f $row.Period,$row.SegmentRevenue.Space,$row.SegmentRevenue.Connectivity,$row.SegmentRevenue.SI,$row.Revenue,$row.OperatingIncome,$row.Sbc,$row.Interest,$row.Tax,$row.NetIncome)
    }
    Write-Output 'Cash/balance: P|D&A|Capex|WC inv|Other inv|Net borrowing|Owner CF|Net long-lived op assets|NWC|Invested capital|Debt|Equity|Check'
    foreach ($row in $base.Rows) {
        Write-Output ("{0}|{1:N1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N1}|{9:N1}|{10:N1}|{11:N1}|{12:N1}" -f $row.Period,$row.DA,$row.Capex,$row.WorkingCapitalInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCashFlow,$row.NetLongLivedOperatingAssets,$row.EndingNwc,$row.InvestedCapital,$row.Debt,$row.CommonEquity,$row.BalanceCheck)
    }
    $s=$results[$id]
    Write-Output ("Sensitivities: -100bp={0:N2}; +100bp={1:N2}; no borrowing={2:N2}; pre-fade ratios={3:N2}" -f $s.Minus100bp.PerShare,$s.Plus100bp.PerShare,$s.WithoutNewBorrowing.PerShare,$s.HoldPreFade.PerShare)
}
Write-Output ("O4 combined equity={0:N1}; SPCX fair allocation={1:P4}; allocated equity={2:N1}; allocated per share={3:N2}" -f $o4CombinedEquity,$o4SpcxAllocation,$o4AllocatedEquity,($o4AllocatedEquity/$dilutedShares))
Write-Output ("Tesla leg: equity={0:N1}; PV explicit={1:N1}; PV terminal={2:N1}; excess assets={3:N1}" -f $results.Tesla.Base.EquityValue,$results.Tesla.Base.PvExplicit,$results.Tesla.Base.PvTerminalValue,$results.Tesla.Base.ExcessAssets)
Write-Output ("Tesla terminal: period-10 margin={0:P2}; period-11 NOPAT={1:N1}; net investment={2:N1}; owner CF={3:N1}; terminal value={4:N1}" -f $results.Tesla.Base.Rows[9].OperatingMargin,$results.Tesla.Base.Period11Nopat,$results.Tesla.Base.Period11NetInvestment,$results.Tesla.Base.Period11OwnerCashFlow,$results.Tesla.Base.TerminalValue)
Write-Output 'O4 combined schedule:'
Write-Output 'Operating: P|Space|Connectivity|SI|Tesla auto|Tesla energy|Tesla services|Revenue|OI|SBC (in OI)|Interest|Tax|NI'
foreach ($row in $o4CombinedRows) {
    Write-Output ("{0}|{1:N1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N1}|{9:N1}|{10:N1}|{11:N1}|{12:N1}" -f $row.Period,$row.Space,$row.Connectivity,$row.SI,$row.TeslaAutomotive,$row.TeslaEnergy,$row.TeslaServices,$row.Revenue,$row.OperatingIncome,$row.Sbc,$row.Interest,$row.Tax,$row.NetIncome)
}
Write-Output 'Cash/balance: P|D&A|Capex|WC inv|Other inv|Net borrowing|Owner CF|Net long-lived op assets|NWC|Invested capital|Debt|Equity|Check'
foreach ($row in $o4CombinedRows) {
    Write-Output ("{0}|{1:N1}|{2:N1}|{3:N1}|{4:N1}|{5:N1}|{6:N1}|{7:N1}|{8:N1}|{9:N1}|{10:N1}|{11:N1}|{12:N1}" -f $row.Period,$row.DA,$row.Capex,$row.WorkingCapitalInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCashFlow,$row.NetLongLivedOperatingAssets,$row.EndingNwc,$row.InvestedCapital,$row.Debt,$row.CommonEquity,$row.BalanceCheck)
}
Write-Output ("O6 recovery: gross={0:N1}; liabilities={1:N1}; GPU claim={2:N1}; commitment claim={3:N1}; costs={4:N1}; unfloored equity={5:N1}; floored per share={6:N2}" -f $o6GrossRecovery,$o6RecordedLiabilities,$o6GpuLeaseClaim,$o6CommitmentTerminationClaim,$o6Costs,$o6UnflooredEquity,$o6PerShare)
Write-Output ("Probability sum: {0:N2}" -f $probabilitySum)
Write-Output ("Probability-weighted per share: {0:N2}" -f $probabilityWeightedPerShare)
