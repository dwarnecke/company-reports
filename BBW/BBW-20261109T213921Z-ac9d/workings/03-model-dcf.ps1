# BBW model-stage scenario DCF
# All monetary amounts are USD millions; per-share amounts are USD.
# Inputs are at the top. Calculations use [decimal] arithmetic throughout.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Decs([string]$Values) {
    return [decimal[]]($Values.Split(',') | ForEach-Object { [decimal]($_.Trim()) })
}

function PowDecimal([decimal]$Base, [int]$Exponent) {
    $result = [decimal]1
    if ($Exponent -gt 0) {
        1..$Exponent | ForEach-Object { $result = $result * $Base }
    }
    return $result
}

function AbsDecimal([decimal]$Value) {
    if ($Value -lt 0) { return -$Value }
    return $Value
}

# Common inputs
$valuationDate = [datetime]'2026-11-09'
$treasury10Y = [decimal]'0.0486'
$impliedERP = [decimal]'0.0441'
$r = $treasury10Y + $impliedERP
$g = [decimal]'0.0200'
$shares = [decimal]'12.330489'
$excessAssets = [decimal]'0'
$taxRate = [decimal]'0.24'
$initialDTC = [decimal]'471.742'
$initialCommercial = [decimal]'41.524'
$initialFranchise = [decimal]'4.485'
$initialRevenue = $initialDTC + $initialCommercial + $initialFranchise
$initialNWC = [decimal]'60.429'
$initialPPE = [decimal]'79.058'
$initialOtherOperating = [decimal]'5.506'
$minimumOperatingCash = [decimal]'15.000'
$initialDebt = [decimal]'0'
$initialInvestedCapital = $minimumOperatingCash + $initialNWC + $initialPPE + $initialOtherOperating
$L = $initialDebt / $initialInvestedCapital
$inflation = [decimal]'0.0200'

# Latest-quarter annualized and fiscal-2026 guidance comparison inputs.
$latestQuarterRevenueAnnualized = [decimal]'115.291' * [decimal]4
$latestQuarterNetMargin = [decimal]'8.760' / [decimal]'115.291'
$latestQuarterCapexAnnualized = [decimal]'8.552' * [decimal]4
$latestQuarterDAAnnualized = [decimal]'4.112' * [decimal]4
$latestQuarterTaxRate = [decimal]'2.871' / [decimal]'11.631'
$guidanceRevenueMidpoint = ([decimal]'500' + [decimal]'525') / [decimal]2
$guidanceAdjustedPretaxMidpoint = ([decimal]'53' + [decimal]'61') / [decimal]2
$guidanceNetMargin = ($guidanceAdjustedPretaxMidpoint * ([decimal]1 - $taxRate)) / $guidanceRevenueMidpoint
$guidanceCapex = [decimal]'25'
$guidanceDA = [decimal]'17'

# Each scenario gives DTC price and volume, partner-location and revenue/location,
# and franchise-location and revenue/location changes. Rates are decimal changes.
$outcomes = @(
    @{
        ID='O1'; Name='Brand platform'; Probability=[decimal]'0.15'
        DTCPrice=Decs '0.025,0.025,0.025,0.022,0.022,0.020,0.020,0.020,0.020,0.020'
        DTCVolume=Decs '-0.010,0.040,0.050,0.050,0.040,0.025,0.015,0.008,0.008,0.010'
        PartnerLocations=Decs '0.150,0.180,0.180,0.150,0.120,0.100,0.080,0.060,0.050,0.040'
        PartnerUnitRevenue=Decs '0.050,0.060,0.050,0.050,0.040,0.040,0.040,0.040,0.040,0.040'
        FranchiseLocations=Decs '0.100,0.150,0.150,0.120,0.100,0.080,0.060,0.050,0.040,0.030'
        FranchiseUnitRevenue=Decs '0.050,0.050,0.050,0.040,0.040,0.040,0.040,0.040,0.040,0.040'
        GrossMargin=Decs '0.555,0.565,0.575,0.580,0.580,0.570,0.560,0.550,0.540,0.530'
        NetMargin=Decs '0.085,0.092,0.096,0.098,0.100,0.090,0.080,0.070,0.065,0.060'
        DARatio=Decs '0.031,0.030,0.029,0.029,0.028,0.028,0.027,0.027,0.026,0.026'
        CapexRatio=Decs '0.050,0.051,0.050,0.044,0.038,0.036,0.034,0.032,0.031,0.030'
        WCRatio=Decs '0.010,0.012,0.013,0.014,0.015,0.012,0.010,0.008,0.006,0.010'
        OtherRatio=Decs '0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001'
        CorpLocations=Decs '390,405,420,435,450,465,480,495,510,525'
        ExternalContributionMargin=[decimal]'0.40'; FailurePeriod=0; Q4FY26=[decimal]'155'
    },
    @{
        ID='O2'; Name='Store engine'; Probability=[decimal]'0.41'
        DTCPrice=Decs '0.025,0.025,0.022,0.020,0.020,0.020,0.020,0.020,0.020,0.020'
        DTCVolume=Decs '-0.02439,0.010,0.010,0.010,0.005,-0.010,-0.010,-0.010,-0.010,0.000'
        PartnerLocations=Decs '0.050,0.060,0.060,0.050,0.040,0.030,0.020,0.020,0.010,0.000'
        PartnerUnitRevenue=Decs '0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020'
        FranchiseLocations=Decs '0.040,0.050,0.050,0.040,0.030,0.020,0.020,0.010,0.010,0.000'
        FranchiseUnitRevenue=Decs '0.015,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020'
        GrossMargin=Decs '0.550,0.557,0.563,0.568,0.570,0.560,0.550,0.540,0.530,0.520'
        NetMargin=Decs '0.080,0.083,0.085,0.086,0.085,0.080,0.072,0.063,0.055,0.050'
        DARatio=Decs '0.031,0.031,0.030,0.030,0.029,0.029,0.028,0.028,0.027,0.027'
        CapexRatio=Decs '0.048,0.047,0.045,0.042,0.040,0.039,0.038,0.037,0.036,0.035'
        WCRatio=Decs '0.010,0.009,0.009,0.008,0.008,0.008,0.007,0.007,0.006,0.006'
        OtherRatio=Decs '0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001'
        CorpLocations=Decs '387,395,402,408,414,420,426,432,438,444'
        ExternalContributionMargin=[decimal]'0.35'; FailurePeriod=0; Q4FY26=[decimal]'150'
    },
    @{
        ID='O3'; Name='External pivot'; Probability=[decimal]'0.18'
        DTCPrice=Decs '0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020'
        DTCVolume=Decs '-0.050,-0.030,-0.025,-0.020,-0.020,-0.020,-0.020,-0.015,-0.015,-0.015'
        PartnerLocations=Decs '0.100,0.180,0.200,0.180,0.150,0.120,0.100,0.080,0.060,0.040'
        PartnerUnitRevenue=Decs '0.020,0.050,0.050,0.050,0.050,0.040,0.040,0.030,0.030,0.020'
        FranchiseLocations=Decs '0.050,0.120,0.150,0.150,0.120,0.100,0.080,0.060,0.050,0.040'
        FranchiseUnitRevenue=Decs '0.010,0.040,0.040,0.040,0.040,0.040,0.030,0.030,0.030,0.020'
        GrossMargin=Decs '0.545,0.552,0.558,0.560,0.558,0.550,0.542,0.535,0.525,0.515'
        NetMargin=Decs '0.070,0.071,0.072,0.071,0.070,0.065,0.060,0.055,0.050,0.045'
        DARatio=Decs '0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.024,0.023,0.023'
        CapexRatio=Decs '0.040,0.038,0.034,0.030,0.027,0.025,0.024,0.023,0.022,0.022'
        WCRatio=Decs '0.015,0.016,0.018,0.019,0.018,0.016,0.014,0.013,0.012,0.012'
        OtherRatio=Decs '0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001,0.001'
        CorpLocations=Decs '380,376,370,365,360,355,350,345,340,335'
        ExternalContributionMargin=[decimal]'0.40'; FailurePeriod=0; Q4FY26=[decimal]'148'
    },
    @{
        ID='O4'; Name='Managed contraction'; Probability=[decimal]'0.23'
        DTCPrice=Decs '0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020,0.020'
        DTCVolume=Decs '-0.080,-0.080,-0.070,-0.060,-0.050,-0.050,-0.040,-0.035,-0.030,-0.020'
        PartnerLocations=Decs '-0.050,-0.060,-0.060,-0.050,-0.050,-0.040,-0.030,-0.020,-0.010,0.000'
        PartnerUnitRevenue=Decs '0.000,0.000,0.000,0.000,0.010,0.010,0.010,0.010,0.010,0.020'
        FranchiseLocations=Decs '-0.030,-0.030,-0.030,-0.020,-0.020,-0.010,-0.010,0.000,0.000,0.000'
        FranchiseUnitRevenue=Decs '0.000,0.000,0.000,0.000,0.000,0.010,0.010,0.010,0.010,0.020'
        GrossMargin=Decs '0.520,0.500,0.490,0.480,0.475,0.470,0.468,0.466,0.465,0.465'
        NetMargin=Decs '0.040,0.035,0.030,0.025,0.020,0.015,0.010,0.008,0.006,0.005'
        DARatio=Decs '0.032,0.032,0.031,0.030,0.029,0.028,0.027,0.026,0.025,0.025'
        CapexRatio=Decs '0.025,0.024,0.023,0.022,0.021,0.021,0.022,0.023,0.024,0.024'
        WCRatio=Decs '-0.015,-0.012,-0.010,-0.008,-0.005,-0.003,-0.002,-0.001,0.000,0.000'
        OtherRatio=Decs '0.005,0.004,0.003,0.002,0.001,0.001,0.001,0.001,0.001,0.001'
        CorpLocations=Decs '360,345,330,315,300,290,280,270,260,250'
        ExternalContributionMargin=[decimal]'0.20'; FailurePeriod=0; Q4FY26=[decimal]'135'
    },
    @{
        ID='O5'; Name='Solvency break'; Probability=[decimal]'0.03'
        DTCPrice=Decs '0.000,0.000,-1.000,0,0,0,0,0,0,0'
        DTCVolume=Decs '-0.150,-0.350,0,0,0,0,0,0,0,0'
        PartnerLocations=Decs '-0.100,-0.300,-1.000,0,0,0,0,0,0,0'
        PartnerUnitRevenue=Decs '0.000,0.000,0,0,0,0,0,0,0,0'
        FranchiseLocations=Decs '-0.100,-0.300,-1.000,0,0,0,0,0,0,0'
        FranchiseUnitRevenue=Decs '0.000,0.000,0,0,0,0,0,0,0,0'
        GrossMargin=Decs '0.400,0.250,0,0,0,0,0,0,0,0'
        NetMargin=Decs '-0.120,-0.250,0,0,0,0,0,0,0,0'
        DARatio=Decs '0.040,0.050,0,0,0,0,0,0,0,0'
        CapexRatio=Decs '0.010,0.005,0,0,0,0,0,0,0,0'
        WCRatio=Decs '-0.030,-0.080,0,0,0,0,0,0,0,0'
        OtherRatio=Decs '0.020,0.030,0,0,0,0,0,0,0,0'
        CorpLocations=Decs '350,280,0,0,0,0,0,0,0,0'
        ExternalContributionMargin=[decimal]'-0.10'; FailurePeriod=2; Q4FY26=[decimal]'120'
    }
)

function Get-DiscountFactor([decimal]$Rate, [int]$Period) {
    return PowDecimal ([decimal]1 + $Rate) $Period
}

function Get-CalendarComponents([decimal]$P1Revenue, [decimal]$Q4FY26Revenue) {
    $q4Stub = $Q4FY26Revenue * [decimal]82 / [decimal]91
    $remaining = $P1Revenue - $q4Stub
    $weights = Decs '128.395,124.247,122.681,16.979010989010989010989010989'
    $sumWeights = ($weights | Measure-Object -Sum).Sum
    return [pscustomobject]@{
        Q4FY26Future82Days=$q4Stub
        Q1FY27=$remaining * $weights[0] / $sumWeights
        Q2FY27=$remaining * $weights[1] / $sumWeights
        Q3FY27=$remaining * $weights[2] / $sumWeights
        Q4FY27First10Days=$remaining * $weights[3] / $sumWeights
    }
}

function Value-With-Rate($Rows, $TerminalOCF, [decimal]$Rate, [bool]$HasTerminal) {
    $pv = [decimal]0
    foreach ($row in $Rows) {
        $pv += $row.OwnerCash / (Get-DiscountFactor $Rate $row.Period)
    }
    if ($HasTerminal) {
        $tv = $TerminalOCF / ($Rate - $g)
        $pv += $tv / (Get-DiscountFactor $Rate 10)
    }
    return $pv
}

$models = @()
foreach ($o in $outcomes) {
    $dtc = $initialDTC
    $commercial = $initialCommercial
    $franchise = $initialFranchise
    $nwc = $initialNWC
    $ppe = $initialPPE
    $otherOperating = $initialOtherOperating
    $debt = $initialDebt
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        $dtc = $dtc * ([decimal]1 + $o.DTCPrice[$i]) * ([decimal]1 + $o.DTCVolume[$i])
        $commercial = $commercial * ([decimal]1 + $o.PartnerLocations[$i]) * ([decimal]1 + $o.PartnerUnitRevenue[$i])
        $franchise = $franchise * ([decimal]1 + $o.FranchiseLocations[$i]) * ([decimal]1 + $o.FranchiseUnitRevenue[$i])
        $revenue = $dtc + $commercial + $franchise
        $grossProfit = $revenue * $o.GrossMargin[$i]
        $netIncome = $revenue * $o.NetMargin[$i]
        if ($netIncome -ge [decimal]0) {
            $pretax = $netIncome / ([decimal]1 - $taxRate)
            $tax = $pretax - $netIncome
        } else {
            $pretax = $netIncome
            $tax = [decimal]0
        }
        $interest = [decimal]0
        $sga = $grossProfit - $pretax - $interest
        $da = $revenue * $o.DARatio[$i]
        $capex = $revenue * $o.CapexRatio[$i]
        $wcInvestment = $revenue * $o.WCRatio[$i]
        $otherReinvestment = $revenue * $o.OtherRatio[$i]
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = $L * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        $nwc += $wcInvestment
        $ppe += $capex - $da
        $otherOperating += $otherReinvestment
        $debt += $netBorrowing
        $investedCapital = $minimumOperatingCash + $nwc + $ppe + $otherOperating
        $endDate = $valuationDate.AddYears($period)
        $inflationFactor = PowDecimal ([decimal]1 + $inflation) $period
        $realDTC = if ($inflationFactor -eq 0) { [decimal]0 } else { $dtc / $inflationFactor }
        $externalShare = if ($revenue -eq 0) { [decimal]0 } else { ($commercial + $franchise) / $revenue }
        $margin = if ($revenue -eq 0) { [decimal]0 } else { $ownerCash / $revenue }
        $discountFactor = Get-DiscountFactor $r $period
        $rows += [pscustomobject]@{
            Period=$period; EndDate=$endDate.ToString('yyyy-MM-dd')
            DTC=$dtc; Commercial=$commercial; Franchise=$franchise; Revenue=$revenue
            GrossMargin=$o.GrossMargin[$i]; GrossProfit=$grossProfit; SGA=$sga; Pretax=$pretax
            Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex
            WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; OwnerCashMargin=$margin
            OperatingCash=$minimumOperatingCash; NWC=$nwc; NetPPE=$ppe
            OtherOperating=$otherOperating; InvestedCapital=$investedCapital; Debt=$debt
            ExternalShare=$externalShare; RealDTC=$realDTC; CorpLocations=$o.CorpLocations[$i]
            ExternalContribution=($commercial + $franchise) * $o.ExternalContributionMargin
            O5Trigger=([int](($o.FailurePeriod -gt 0) -and ($period -ge $o.FailurePeriod)))
            DiscountFactor=$discountFactor; PresentValue=$ownerCash/$discountFactor
        }
    }

    $hasTerminal = $o.FailurePeriod -eq 0
    $terminal = $null
    $terminalOCF = [decimal]0
    $tv = [decimal]0
    if ($hasTerminal) {
        $p10 = $rows[9]
        $terminalRevenue = $p10.Revenue * ([decimal]1 + $g)
        $terminalNI = $terminalRevenue * $o.NetMargin[9]
        $terminalDA = $terminalRevenue * $o.DARatio[9]
        $reinvestmentRate = $g / $r
        $terminalNetInvestment = $terminalNI * $reinvestmentRate
        $terminalWC = $p10.NWC * $g
        $terminalOther = $terminalRevenue * $o.OtherRatio[9]
        $terminalCapex = $terminalDA + $terminalNetInvestment - $terminalWC - $terminalOther
        $terminalOCF = $terminalNI + $terminalDA - $terminalCapex - $terminalWC - $terminalOther
        $terminalIC = $p10.InvestedCapital + $terminalNetInvestment
        $flowRONIC = $g / $reinvestmentRate
        $balanceIncrementalReturn = if ($terminalNetInvestment -eq 0) { [decimal]0 } else { ($terminalNI - $p10.NetIncome) / $terminalNetInvestment }
        $totalCapitalReturn = if ($terminalIC -eq 0) { [decimal]0 } else { $terminalNI / $terminalIC }
        $tv = $terminalOCF / ($r - $g)
        $terminal = [pscustomobject]@{
            Revenue=$terminalRevenue; NetMargin=$o.NetMargin[9]; NetIncome=$terminalNI
            DA=$terminalDA; Capex=$terminalCapex; WCInvestment=$terminalWC
            OtherReinvestment=$terminalOther; NetInvestment=$terminalNetInvestment
            ReinvestmentRate=$reinvestmentRate; OwnerCash=$terminalOCF
            OwnerCashMargin=$terminalOCF/$terminalRevenue; InvestedCapital=$terminalIC
            FlowRONIC=$flowRONIC; BalanceIncrementalReturn=$balanceIncrementalReturn
            TotalCapitalReturn=$totalCapitalReturn; TerminalValue=$tv
        }
    }

    $unflooredEquity = Value-With-Rate $rows $terminalOCF $r $hasTerminal
    $unflooredPerShare = ($unflooredEquity + $excessAssets) / $shares
    $equity = if ($unflooredEquity -lt 0) { [decimal]0 } else { $unflooredEquity }
    $perShare = ($equity + $excessAssets) / $shares
    $lowRateValue = Value-With-Rate $rows $terminalOCF ($r - [decimal]'0.01') $hasTerminal
    $highRateValue = Value-With-Rate $rows $terminalOCF ($r + [decimal]'0.01') $hasTerminal

    # Pre-fade sensitivity: retain P5 net margin, D&A, capex, WC and other ratios for P6-P10 and terminal.
    $preFadePV = [decimal]0
    foreach ($row in $rows) {
        if ($row.Period -le 5) {
            $cf = $row.OwnerCash
        } else {
            $cf = $row.Revenue * ($o.NetMargin[4] + $o.DARatio[4] - $o.CapexRatio[4] - $o.WCRatio[4] - $o.OtherRatio[4])
        }
        $preFadePV += $cf / (Get-DiscountFactor $r $row.Period)
    }
    if ($hasTerminal) {
        $prefadeTerminalRevenue = $rows[9].Revenue * ([decimal]1 + $g)
        $prefadeTerminalOCF = $prefadeTerminalRevenue * ($o.NetMargin[4] + $o.DARatio[4] - $o.CapexRatio[4] - $o.WCRatio[4] - $o.OtherRatio[4])
        $preFadePV += ($prefadeTerminalOCF / ($r - $g)) / (Get-DiscountFactor $r 10)
    }
    $preFadePerShare = if ($preFadePV -lt 0) { [decimal]0 } else { $preFadePV / $shares }

    # Partition tests and final ordered assignment.
    $tests = @()
    for ($i=0; $i -lt 10; $i++) {
        $row = $rows[$i]
        $rollingMargin = $null
        if ($i -ge 2) {
            $rollingMargin = ($rows[$i-2].OwnerCashMargin + $rows[$i-1].OwnerCashMargin + $row.OwnerCashMargin) / [decimal]3
        }
        $tests += [pscustomobject]@{
            Period=$row.Period; EndDate=$row.EndDate; E=$row.ExternalShare; EPass=[int]($row.ExternalShare -ge [decimal]'0.20')
            RealDTC=$row.RealDTC; DAddPass=[int]($row.RealDTC -ge $initialDTC)
            DContractPass=[int]($row.RealDTC -le ([decimal]'0.80' * $initialDTC))
            C=$row.CorpLocations; CContractPass=[int]($row.CorpLocations -le [decimal]'322')
            M=$row.OwnerCashMargin; CashPositivePass=[int]($row.OwnerCashMargin -gt 0)
            Rolling3M=$rollingMargin; MContractPass=if ($null -eq $rollingMargin) { $null } else { [int]($rollingMargin -lt [decimal]'0.03') }
            ExternalContributionPositivePass=[int]($row.ExternalContribution -gt 0)
            O5TriggerPass=$row.O5Trigger
        }
    }
    $avgE = ($rows[7].ExternalShare + $rows[8].ExternalShare + $rows[9].ExternalShare) / [decimal]3
    $avgRealDTC = ($rows[7].RealDTC + $rows[8].RealDTC + $rows[9].RealDTC) / [decimal]3
    $avgM = ($rows[7].OwnerCashMargin + $rows[8].OwnerCashMargin + $rows[9].OwnerCashMargin) / [decimal]3
    $cashPositiveCount = @($rows[7..9] | Where-Object { $_.OwnerCashMargin -gt 0 }).Count
    $anyFailure = @($rows | Where-Object { $_.O5Trigger -eq 1 }).Count -gt 0
    if ($anyFailure) {
        $assigned = 'O5'
    } elseif (($avgE -ge [decimal]'0.20') -and ($avgRealDTC -ge $initialDTC) -and ($rows[9].ExternalContribution -gt 0) -and ($cashPositiveCount -ge 2)) {
        $assigned = 'O1'
    } elseif ($avgE -ge [decimal]'0.20') {
        $assigned = 'O3'
    } else {
        $symptoms = 0
        if ($avgRealDTC -le ([decimal]'0.80' * $initialDTC)) { $symptoms++ }
        if ($rows[9].CorpLocations -le [decimal]'322') { $symptoms++ }
        if ($avgM -lt [decimal]'0.03') { $symptoms++ }
        if ($symptoms -ge 2) { $assigned = 'O4' } else { $assigned = 'O2' }
    }

    $models += [pscustomobject]@{
        ID=$o.ID; Name=$o.Name; Probability=$o.Probability; Rows=$rows; Terminal=$terminal
        HasTerminal=$hasTerminal; TerminalOCF=$terminalOCF; TerminalValue=$tv
        UnflooredEquity=$unflooredEquity; UnflooredPerShare=$unflooredPerShare
        EquityValue=$equity; PerShare=$perShare; NoBorrowingPerShare=$perShare
        LowRatePerShare=$(if ($lowRateValue -lt 0) { [decimal]0 } else { $lowRateValue/$shares })
        HighRatePerShare=$(if ($highRateValue -lt 0) { [decimal]0 } else { $highRateValue/$shares })
        PreFadePerShare=$preFadePerShare; Tests=$tests; AssignedOutcome=$assigned
        AvgE=$avgE; AvgRealDTC=$avgRealDTC; AvgM=$avgM
        Calendar=Get-CalendarComponents $rows[0].Revenue $o.Q4FY26
    }
}

$probabilitySum = ($models.Probability | Measure-Object -Sum).Sum
$weightedValue = [decimal]0
foreach ($m in $models) { $weightedValue += $m.Probability * $m.PerShare }

# Independent internal rechecks of the printed schedules.
$maxOwnerBridgeResidual = [decimal]0
$maxCapitalRollResidual = [decimal]0
$maxCalendarResidual = [decimal]0
foreach ($m in $models) {
    $priorIC = $initialInvestedCapital
    foreach ($row in $m.Rows) {
        $ownerBridge = $row.NetIncome + $row.DA - $row.Capex - $row.WCInvestment - $row.OtherReinvestment + $row.NetBorrowing
        $bridgeResidual = AbsDecimal ($row.OwnerCash - $ownerBridge)
        if ($bridgeResidual -gt $maxOwnerBridgeResidual) { $maxOwnerBridgeResidual = $bridgeResidual }
        $netInvestment = $row.Capex - $row.DA + $row.WCInvestment + $row.OtherReinvestment
        $capitalResidual = AbsDecimal ($row.InvestedCapital - ($priorIC + $netInvestment))
        if ($capitalResidual -gt $maxCapitalRollResidual) { $maxCapitalRollResidual = $capitalResidual }
        $priorIC = $row.InvestedCapital
    }
    $calendarTotal = $m.Calendar.Q4FY26Future82Days + $m.Calendar.Q1FY27 + $m.Calendar.Q2FY27 + $m.Calendar.Q3FY27 + $m.Calendar.Q4FY27First10Days
    $calendarResidual = AbsDecimal ($m.Rows[0].Revenue - $calendarTotal)
    if ($calendarResidual -gt $maxCalendarResidual) { $maxCalendarResidual = $calendarResidual }
}

"DECIMAL TEST: 0.1 + 0.2 = $([decimal]'0.1' + [decimal]'0.2'); (1.1)^2 = $(PowDecimal ([decimal]'1.1') 2)"
"CONSTANTS: Treasury=$treasury10Y ERP=$impliedERP r=$r g=$g shares=$shares excess=$excessAssets IC=$initialInvestedCapital debt=$initialDebt L=$L"
"Probability sum=$probabilitySum; weighted per-share value=$weightedValue"
"RECHECKS: max owner-bridge residual=$maxOwnerBridgeResidual; max invested-capital roll residual=$maxCapitalRollResidual; max P1 calendar residual=$maxCalendarResidual"

foreach ($m in $models) {
    "`n===== $($m.ID) $($m.Name) ====="
    "Value: unfloored equity=$($m.UnflooredEquity); unfloored/share=$($m.UnflooredPerShare); reported/share=$($m.PerShare); no-borrow/share=$($m.NoBorrowingPerShare); r-100bp=$($m.LowRatePerShare); r+100bp=$($m.HighRatePerShare); P5-ratios-held=$($m.PreFadePerShare); assigned=$($m.AssignedOutcome)"
    "P1 calendar: Q4FY26future=$($m.Calendar.Q4FY26Future82Days); Q1FY27=$($m.Calendar.Q1FY27); Q2FY27=$($m.Calendar.Q2FY27); Q3FY27=$($m.Calendar.Q3FY27); Q4FY27first10=$($m.Calendar.Q4FY27First10Days)"
    $m.Rows | Select-Object Period,EndDate,DTC,Commercial,Franchise,Revenue,GrossMargin,GrossProfit,SGA,Pretax,Tax,NetIncome,DA,Capex,WCInvestment,OtherReinvestment,NetBorrowing,OwnerCash,OwnerCashMargin,NWC,NetPPE,OtherOperating,InvestedCapital,Debt | Format-Table -AutoSize
    if ($m.HasTerminal) { "Terminal:"; $m.Terminal | Format-List }
    "Partition tests:"
    $m.Tests | Select-Object Period,EndDate,E,EPass,RealDTC,DAddPass,DContractPass,C,CContractPass,M,CashPositivePass,Rolling3M,MContractPass,ExternalContributionPositivePass,O5TriggerPass | Format-Table -AutoSize
    "P8-P10 averages: E=$($m.AvgE); real DTC=$($m.AvgRealDTC); M=$($m.AvgM)"
}

"`nP1 comparison constants: guidance revenue midpoint=$guidanceRevenueMidpoint; adjusted guidance net margin=$guidanceNetMargin; capex=$guidanceCapex; DA=$guidanceDA; tax=$taxRate"
"Latest quarter annualized: revenue=$latestQuarterRevenueAnnualized; net margin=$latestQuarterNetMargin; capex=$latestQuarterCapexAnnualized; DA=$latestQuarterDAAnnualized; tax=$latestQuarterTaxRate"
"`nOutcome summary:"
$models | Select-Object ID,Name,Probability,PerShare,NoBorrowingPerShare,UnflooredPerShare,LowRatePerShare,HighRatePerShare,PreFadePerShare,AssignedOutcome | Format-Table -AutoSize
