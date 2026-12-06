# StandardAero ten-period equity DCF by weigh-stage outcome
# USD millions except per-share amounts and percentages.
# All calculations use [decimal] arithmetic; discount factors are built by
# repeated multiplication rather than [math]::Pow.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# --------------------------- Common inputs ---------------------------
[decimal]$treasury10y = 0.0498       # Treasury, 2026-11-10
[decimal]$impliedErp = 0.0441        # Damodaran, 2026-11-01, TTM adjusted payout
[decimal]$r = $treasury10y + $impliedErp
[decimal]$rLow = $r - 0.0100
[decimal]$rHigh = $r + 0.0100

[decimal]$shares = 328.498879
[decimal]$excessAssets = 91.329
[decimal]$minimumOperatingCash = 100.000

# September 30, 2026 opening balance sheet
[decimal]$openingDebt = 2470.833
[decimal]$openingEquity = 2801.163
[decimal]$openingOperatingNwc = 1678.269
[decimal]$openingInvestedCapital = $openingDebt + $openingEquity - $excessAssets
[decimal]$openingLongOperatingCapital = $openingInvestedCapital - $minimumOperatingCash - $openingOperatingNwc
[decimal]$L = $openingDebt / $openingInvestedCapital

# TTM and latest-quarter operating data
[decimal]$ttmRevenue = 6384.019
[decimal]$ttmEsRevenue = 5633.763
[decimal]$ttmCrsRevenue = 750.256
[decimal]$ttmOwnerCash = 238.978
[decimal]$q3Revenue = 1557.449
[decimal]$q3OperatingIncome = 161.064
[decimal]$q3Da = 53.689
[decimal]$q3Capex = 30.000            # management call approximation
[decimal]$q3TaxExpense = 27.762
[decimal]$q3PretaxIncome = 120.561

# FY2026 guidance and actual nine months used to construct period 1.
[decimal]$fy26RevenueGuideLow = 6525.000
[decimal]$fy26RevenueGuideHigh = 6645.000
[decimal]$fy26RevenueGuideMid = ($fy26RevenueGuideLow + $fy26RevenueGuideHigh) / 2
[decimal]$fy26EsGuideMid = (5770.000 + 5870.000) / 2
[decimal]$fy26CrsGuideMid = (755.000 + 775.000) / 2
[decimal]$nineMonthEs = 4220.985
[decimal]$nineMonthCrs = 563.014
[decimal]$q4EsGuide = $fy26EsGuideMid - $nineMonthEs
[decimal]$q4CrsGuide = $fy26CrsGuideMid - $nineMonthCrs
[decimal]$remainingQ4Fraction = [decimal]51 / [decimal]92  # Nov. 11-Dec. 31, 2026
[decimal]$nextQ4ElapsedFraction = [decimal]41 / [decimal]92 # Oct. 1-Nov. 10, 2027

$periodEnds = @(
    '2027-11-10','2028-11-10','2029-11-10','2030-11-10','2031-11-10',
    '2032-11-10','2033-11-10','2034-11-10','2035-11-10','2036-11-10'
)

function DecArray([string[]]$items) {
    $result = @()
    foreach ($item in $items) { $result += [decimal]$item }
    return ,$result
}

# --------------------------- Outcome inputs ---------------------------
$outcomes = [ordered]@{}

$outcomes['O1'] = [pscustomobject]@{
    Id='O1'; Name='Platform flywheel'; Probability=[decimal]0.33
    P1EsGrowth=[decimal]0.095; P1CrsGrowth=[decimal]0.080; Q4Factor=[decimal]1.00
    EsGrowth=(DecArray @('0.095','0.085','0.080','0.075','0.065','0.060','0.055','0.050','0.045','0.040'))
    CrsGrowth=(DecArray @('0.080','0.090','0.085','0.080','0.075','0.070','0.065','0.060','0.050','0.040'))
    OperatingMargin=(DecArray @('0.108','0.113','0.118','0.122','0.125','0.127','0.129','0.130','0.130','0.130'))
    TaxRate=(DecArray @('0.240','0.240','0.240','0.240','0.240','0.240','0.240','0.240','0.240','0.240'))
    DaPct=(DecArray @('0.0300','0.0290','0.0280','0.0270','0.0260','0.0255','0.0250','0.0250','0.0250','0.0250'))
    # The P6-P10 fade raises maintenance/licence reinvestment until terminal
    # marginal return does not exceed r; the narrow regulatory moat is not
    # used to assume a company-wide perpetual excess return.
    CapexPct=(DecArray @('0.0180','0.0180','0.0180','0.0180','0.0180','0.0200','0.0220','0.0230','0.0240','0.0250'))
    OtherReinvestmentPct=(DecArray @('0.0150','0.0100','0.0090','0.0080','0.0080','0.0120','0.0150','0.0190','0.0230','0.0260'))
    NwcPct=(DecArray @('0.255','0.240','0.225','0.210','0.200','0.200','0.200','0.200','0.200','0.200'))
    SbcPct=(DecArray @('0.0030','0.0030','0.0030','0.0030','0.0030','0.0030','0.0030','0.0030','0.0030','0.0030'))
    InterestRate=(DecArray @('0.0600','0.0610','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625'))
    LeapStart=[decimal]485.000
    LeapGrowth=(DecArray @('0.000','0.300','0.280','0.250','0.200','0.150','0.120','0.100','0.080','0.060'))
    ProgramAccretive=(DecArray @('0','0','0','1','1','1','1','1','1','1'))
    OemEvent=(DecArray @('0','0','0','0','0','0','0','0','0','0'))
    DefaultFlag=(DecArray @('0','0','0','0','0','0','0','0','0','0'))
    TerminalGrowth=[decimal]0.030
}

$outcomes['O2'] = [pscustomobject]@{
    Id='O2'; Name='Mixed-fleet carry'; Probability=[decimal]0.47
    P1EsGrowth=[decimal]0.060; P1CrsGrowth=[decimal]0.060; Q4Factor=[decimal]1.00
    EsGrowth=(DecArray @('0.060','0.055','0.050','0.045','0.040','0.035','0.035','0.0325','0.030','0.030'))
    CrsGrowth=(DecArray @('0.060','0.060','0.055','0.050','0.045','0.040','0.035','0.0325','0.030','0.030'))
    OperatingMargin=(DecArray @('0.103','0.105','0.107','0.108','0.109','0.110','0.110','0.111','0.112','0.112'))
    TaxRate=(DecArray @('0.240','0.240','0.240','0.240','0.240','0.240','0.240','0.240','0.240','0.240'))
    DaPct=(DecArray @('0.0300','0.0295','0.0290','0.0285','0.0280','0.0275','0.0270','0.0265','0.0260','0.0255'))
    CapexPct=(DecArray @('0.0160','0.0160','0.0165','0.0165','0.0170','0.0180','0.0200','0.0220','0.0240','0.0255'))
    OtherReinvestmentPct=(DecArray @('0.0120','0.0120','0.0120','0.0120','0.0125','0.0130','0.0140','0.0150','0.0160','0.0170'))
    NwcPct=(DecArray @('0.260','0.255','0.250','0.245','0.240','0.240','0.240','0.240','0.240','0.240'))
    SbcPct=(DecArray @('0.0030','0.0030','0.0030','0.0030','0.0030','0.0030','0.0030','0.0030','0.0030','0.0030'))
    InterestRate=(DecArray @('0.0600','0.0610','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625','0.0625'))
    LeapStart=[decimal]420.000
    LeapGrowth=(DecArray @('0.000','0.220','0.180','0.150','0.120','0.100','0.080','0.060','0.050','0.040'))
    ProgramAccretive=(DecArray @('0','0','0','0','0','0','0','1','1','1'))
    OemEvent=(DecArray @('0','0','0','0','0','0','0','0','0','0'))
    DefaultFlag=(DecArray @('0','0','0','0','0','0','0','0','0','0'))
    TerminalGrowth=[decimal]0.025
}

$outcomes['O3'] = [pscustomobject]@{
    Id='O3'; Name='OEM squeeze'; Probability=[decimal]0.17
    P1EsGrowth=[decimal]0.030; P1CrsGrowth=[decimal]0.010; Q4Factor=[decimal]1.00
    EsGrowth=(DecArray @('0.030','0.000','-0.020','-0.020','0.000','0.010','0.015','0.020','0.025','0.030'))
    CrsGrowth=(DecArray @('0.010','0.000','-0.010','-0.010','0.000','0.010','0.015','0.020','0.025','0.030'))
    OperatingMargin=(DecArray @('0.088','0.080','0.065','0.055','0.055','0.060','0.065','0.070','0.073','0.075'))
    TaxRate=(DecArray @('0.240','0.240','0.240','0.240','0.240','0.240','0.240','0.240','0.240','0.240'))
    DaPct=(DecArray @('0.0300','0.0300','0.0295','0.0290','0.0285','0.0280','0.0275','0.0270','0.0265','0.0260'))
    CapexPct=(DecArray @('0.0140','0.0140','0.0130','0.0120','0.0120','0.0130','0.0140','0.0150','0.0165','0.0177'))
    OtherReinvestmentPct=(DecArray @('0.0130','0.0130','0.0120','0.0110','0.0100','0.0100','0.0110','0.0120','0.0140','0.0150'))
    NwcPct=(DecArray @('0.270','0.280','0.290','0.300','0.300','0.295','0.290','0.285','0.280','0.280'))
    SbcPct=(DecArray @('0.0030','0.0030','0.0028','0.0025','0.0025','0.0025','0.0025','0.0025','0.0025','0.0025'))
    InterestRate=(DecArray @('0.0625','0.0650','0.0700','0.0750','0.0800','0.0800','0.0750','0.0725','0.0700','0.0700'))
    LeapStart=[decimal]350.000
    LeapGrowth=(DecArray @('0.000','0.120','0.050','0.000','-0.050','-0.050','0.000','0.020','0.020','0.020'))
    ProgramAccretive=(DecArray @('0','0','0','0','0','0','0','0','0','0'))
    OemEvent=(DecArray @('0','0','0','1','1','1','1','1','1','1'))
    DefaultFlag=(DecArray @('0','0','0','0','0','0','0','0','0','0'))
    TerminalGrowth=[decimal]0.020
}

$outcomes['O4'] = [pscustomobject]@{
    Id='O4'; Name='Creditor control'; Probability=[decimal]0.03
    P1EsGrowth=[decimal]-0.080; P1CrsGrowth=[decimal]-0.100; Q4Factor=[decimal]0.90
    EsGrowth=(DecArray @('-0.080','-0.120','-0.150','0','0','0','0','0','0','0'))
    CrsGrowth=(DecArray @('-0.100','-0.150','-0.200','0','0','0','0','0','0','0'))
    OperatingMargin=(DecArray @('0.070','0.030','-0.020','0','0','0','0','0','0','0'))
    TaxRate=(DecArray @('0.200','0.100','0','0','0','0','0','0','0','0'))
    DaPct=(DecArray @('0.030','0.030','0.030','0','0','0','0','0','0','0'))
    CapexPct=(DecArray @('0.010','0.008','0.005','0','0','0','0','0','0','0'))
    OtherReinvestmentPct=(DecArray @('0.015','0.010','0.005','0','0','0','0','0','0','0'))
    NwcPct=(DecArray @('0.280','0.310','0.350','0','0','0','0','0','0','0'))
    SbcPct=(DecArray @('0.0025','0.0020','0.0010','0','0','0','0','0','0','0'))
    InterestRate=(DecArray @('0.070','0.080','0.100','0','0','0','0','0','0','0'))
    LeapStart=[decimal]300.000
    LeapGrowth=(DecArray @('0.000','-0.100','-0.250','0','0','0','0','0','0','0'))
    ProgramAccretive=(DecArray @('0','0','0','0','0','0','0','0','0','0'))
    OemEvent=(DecArray @('0','0','0','0','0','0','0','0','0','0'))
    DefaultFlag=(DecArray @('0','0','1','1','1','1','1','1','1','1'))
    TerminalGrowth=[decimal]0.000
}

function Build-Forecast {
    param(
        [Parameter(Mandatory=$true)]$Config,
        [decimal]$DiscountRate = $r,
        [bool]$NoNetBorrowing = $false,
        [bool]$HoldPreFadeRatios = $false
    )

    $rows = @()
    [decimal]$debt = $openingDebt
    [decimal]$nwc = $openingOperatingNwc
    [decimal]$longCapital = $openingLongOperatingCapital
    [decimal]$leapRevenue = $Config.LeapStart
    [decimal]$discountFactor = 1
    [decimal]$pvCashFlows = 0
    [decimal]$priorEs = 0
    [decimal]$priorCrs = 0

    for ($i = 0; $i -lt 10; $i++) {
        $idx = $i
        $ratioIdx = if ($HoldPreFadeRatios -and $i -ge 5) { 4 } else { $i }

        if ($i -eq 0) {
            [decimal]$esRevenue = ($q4EsGuide * $Config.Q4Factor * $remainingQ4Fraction) +
                ($nineMonthEs * (1 + $Config.P1EsGrowth)) +
                ($q4EsGuide * (1 + $Config.P1EsGrowth) * $nextQ4ElapsedFraction)
            [decimal]$crsRevenue = ($q4CrsGuide * $Config.Q4Factor * $remainingQ4Fraction) +
                ($nineMonthCrs * (1 + $Config.P1CrsGrowth)) +
                ($q4CrsGuide * (1 + $Config.P1CrsGrowth) * $nextQ4ElapsedFraction)
        } else {
            [decimal]$esGrowth = $Config.EsGrowth[$ratioIdx]
            [decimal]$crsGrowth = $Config.CrsGrowth[$ratioIdx]
            [decimal]$esRevenue = $priorEs * (1 + $esGrowth)
            [decimal]$crsRevenue = $priorCrs * (1 + $crsGrowth)
            $leapRevenue = $leapRevenue * (1 + $Config.LeapGrowth[$ratioIdx])
        }

        if ($Config.Id -eq 'O4' -and $i -ge 3) {
            $esRevenue = 0
            $crsRevenue = 0
            $leapRevenue = 0
        }

        [decimal]$revenue = $esRevenue + $crsRevenue
        [decimal]$operatingMargin = $Config.OperatingMargin[$ratioIdx]
        [decimal]$operatingIncome = $revenue * $operatingMargin
        [decimal]$interestExpense = $debt * $Config.InterestRate[$ratioIdx]
        [decimal]$pretaxIncome = $operatingIncome - $interestExpense
        [decimal]$taxExpense = if ($pretaxIncome -gt 0) { $pretaxIncome * $Config.TaxRate[$ratioIdx] } else { 0 }
        [decimal]$netIncome = $pretaxIncome - $taxExpense
        [decimal]$da = $revenue * $Config.DaPct[$ratioIdx]
        [decimal]$capex = $revenue * $Config.CapexPct[$ratioIdx]
        [decimal]$otherReinvestment = $revenue * $Config.OtherReinvestmentPct[$ratioIdx]
        [decimal]$sbc = $revenue * $Config.SbcPct[$ratioIdx]
        # After the O4 creditor-control event the going-concern schedule ends.
        # Freeze the last operating balance sheet and do not create a fictitious
        # working-capital release in the post-default zero-revenue rows.
        [decimal]$targetNwc = if ($Config.Id -eq 'O4' -and $i -ge 3) { $nwc } else { $revenue * $Config.NwcPct[$ratioIdx] }
        [decimal]$workingCapitalInvestment = $targetNwc - $nwc
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($NoNetBorrowing) { 0 } else { $L * $netInvestment }
        [decimal]$ownerCash = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        $longCapital = $longCapital + $capex + $otherReinvestment - $da
        $nwc = $targetNwc
        [decimal]$investedCapital = $minimumOperatingCash + $nwc + $longCapital
        [decimal]$closingDebt = $debt + $netBorrowing
        [decimal]$adjustedEbitda = $operatingIncome + $da + $sbc
        [decimal]$netDebtToEbitda = if ($adjustedEbitda -gt 0) { ($closingDebt - $minimumOperatingCash) / $adjustedEbitda } else { [decimal]999 }
        [decimal]$ownerCashMargin = if ($revenue -ne 0) { $ownerCash / $revenue } else { 0 }
        [decimal]$nopat = $operatingIncome * (1 - $Config.TaxRate[$ratioIdx])

        $discountFactor = $discountFactor * (1 + $DiscountRate)
        [decimal]$pvOwnerCash = $ownerCash / $discountFactor
        $pvCashFlows += $pvOwnerCash

        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$periodEnds[$i]
            ESRevenue=$esRevenue; CRSRevenue=$crsRevenue; Revenue=$revenue; LEAPRevenue=$leapRevenue
            OperatingMargin=$operatingMargin; OperatingIncome=$operatingIncome
            OpeningDebt=$debt; InterestRate=$Config.InterestRate[$ratioIdx]; Interest=$interestExpense
            PretaxIncome=$pretaxIncome; TaxRate=$Config.TaxRate[$ratioIdx]; Tax=$taxExpense; NetIncome=$netIncome
            SBC=$sbc; DA=$da; Capex=$capex; WorkingCapitalInvestment=$workingCapitalInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCash=$ownerCash; OwnerCashMargin=$ownerCashMargin
            OperatingNWC=$nwc; LongOperatingCapital=$longCapital; InvestedCapital=$investedCapital
            ClosingDebt=$closingDebt; AdjustedEBITDA=$adjustedEbitda; NetDebtToEBITDA=$netDebtToEbitda
            NOPAT=$nopat; DiscountFactor=$discountFactor; PVOwnerCash=$pvOwnerCash
            ProgramAccretive=[int]$Config.ProgramAccretive[$i]
            OEMEvent=[int]$Config.OemEvent[$i]
            DefaultFlag=[int]$Config.DefaultFlag[$i]
        }

        $debt = $closingDebt
        $priorEs = $esRevenue
        $priorCrs = $crsRevenue
    }

    # Terminal year 11, grown from period 10 and valued at the period-10 date.
    $terminalIdx = if ($HoldPreFadeRatios) { 4 } else { 9 }
    [decimal]$g = $Config.TerminalGrowth
    [decimal]$terminalRevenue = $rows[9].Revenue * (1 + $g)
    [decimal]$terminalOperatingIncome = $terminalRevenue * $Config.OperatingMargin[$terminalIdx]
    [decimal]$terminalInterest = $rows[9].ClosingDebt * $Config.InterestRate[$terminalIdx]
    [decimal]$terminalPretax = $terminalOperatingIncome - $terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $Config.TaxRate[$terminalIdx] } else { 0 }
    [decimal]$terminalNetIncome = $terminalPretax - $terminalTax
    [decimal]$terminalDa = $terminalRevenue * $Config.DaPct[$terminalIdx]
    [decimal]$terminalCapex = $terminalRevenue * $Config.CapexPct[$terminalIdx]
    [decimal]$terminalOther = $terminalRevenue * $Config.OtherReinvestmentPct[$terminalIdx]
    [decimal]$terminalNwc = if ($Config.Id -eq 'O4') { $rows[9].OperatingNWC } else { $terminalRevenue * $Config.NwcPct[$terminalIdx] }
    [decimal]$terminalWcInvestment = $terminalNwc - $rows[9].OperatingNWC
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWcInvestment + $terminalOther
    [decimal]$terminalNetBorrowing = if ($NoNetBorrowing) { 0 } else { $L * $terminalNetInvestment }
    [decimal]$terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex - $terminalWcInvestment - $terminalOther + $terminalNetBorrowing
    [decimal]$terminalNopat = $terminalOperatingIncome * (1 - $Config.TaxRate[$terminalIdx])
    [decimal]$terminalInvestedCapital = $rows[9].InvestedCapital + $terminalNetInvestment
    [decimal]$terminalValue = if ($Config.Id -eq 'O4') { 0 } else { $terminalOwnerCash / ($DiscountRate - $g) }
    [decimal]$pvTerminal = $terminalValue / $rows[9].DiscountFactor
    [decimal]$equityValue = $pvCashFlows + $pvTerminal + $excessAssets
    [decimal]$perShare = $equityValue / $shares

    [decimal]$reinvestmentRate = if ($terminalNopat -ne 0) { $terminalNetInvestment / $terminalNopat } else { 0 }
    [decimal]$ronicFlow = if ($reinvestmentRate -ne 0) { $g / $reinvestmentRate } else { 0 }
    [decimal]$ronicBalanceSheet = if (($terminalInvestedCapital - $rows[9].InvestedCapital) -ne 0) {
        ($terminalNopat - $rows[9].NOPAT) / ($terminalInvestedCapital - $rows[9].InvestedCapital)
    } else { 0 }

    return [pscustomobject]@{
        Config=$Config; Rows=$rows; DiscountRate=$DiscountRate
        PVCashFlows=$pvCashFlows; TerminalRevenue=$terminalRevenue
        TerminalOperatingMargin=$Config.OperatingMargin[$terminalIdx]
        TerminalDA=$terminalDa; TerminalCapex=$terminalCapex
        TerminalWorkingCapitalInvestment=$terminalWcInvestment
        TerminalOtherReinvestment=$terminalOther; TerminalNetInvestment=$terminalNetInvestment
        TerminalNetBorrowing=$terminalNetBorrowing; TerminalOwnerCash=$terminalOwnerCash
        TerminalNOPAT=$terminalNopat; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        EquityValue=$equityValue; PerShare=$perShare
        ReinvestmentRate=$reinvestmentRate; RONICFlow=$ronicFlow; RONICBalanceSheet=$ronicBalanceSheet
        TerminalInvestedCapital=$terminalInvestedCapital
    }
}

function Build-PartitionTests {
    param([Parameter(Mandatory=$true)]$Forecast)

    $rows = $Forecast.Rows
    $tests = @()
    for ($i = 0; $i -lt 10; $i++) {
        [Nullable[decimal]]$rolling4Ocm = $null
        [int]$rollingEconomicPass = 0
        if ($i -ge 4) {
            $window = $rows[($i-3)..$i]
            [decimal]$windowRevenue = ($window | Measure-Object Revenue -Sum).Sum
            [decimal]$windowCash = ($window | Measure-Object OwnerCash -Sum).Sum
            if ($windowRevenue -ne 0) { $rolling4Ocm = $windowCash / $windowRevenue }
            if ($null -ne $rolling4Ocm -and $rolling4Ocm -lt [decimal]0.02 -and $rows[$i].NetDebtToEBITDA -gt [decimal]3.0) {
                $rollingEconomicPass = 1
            }
        }

        [int]$accretiveTwoYear = 0
        if ($i -ge 1 -and $rows[$i-1].ProgramAccretive -eq 1 -and $rows[$i].ProgramAccretive -eq 1) {
            $accretiveTwoYear = 1
        }

        [Nullable[decimal]]$cumP2P5Ocm = $null
        [Nullable[decimal]]$cumP2P5Borrowing = $null
        if ($i -ge 1) {
            $last = [math]::Min($i,4)
            $window = $rows[1..$last]
            [decimal]$windowRevenue = ($window | Measure-Object Revenue -Sum).Sum
            [decimal]$windowCash = ($window | Measure-Object OwnerCash -Sum).Sum
            $cumP2P5Ocm = if ($windowRevenue -ne 0) { $windowCash / $windowRevenue } else { 0 }
            $cumP2P5Borrowing = ($window | Measure-Object NetBorrowing -Sum).Sum
        }

        [Nullable[decimal]]$avgP6P10Ocm = $null
        if ($i -ge 5) {
            $window = $rows[5..$i]
            [decimal]$windowRevenue = ($window | Measure-Object Revenue -Sum).Sum
            [decimal]$windowCash = ($window | Measure-Object OwnerCash -Sum).Sum
            $avgP6P10Ocm = if ($windowRevenue -ne 0) { $windowCash / $windowRevenue } else { 0 }
        }

        $tests += [pscustomobject]@{
            Period=$i+1; EndDate=$rows[$i].EndDate
            DefaultFlag=$rows[$i].DefaultFlag; OEMEvent=$rows[$i].OEMEvent
            Rolling4OCM=$rolling4Ocm; EndingLeverage=$rows[$i].NetDebtToEBITDA
            RollingEconomicPass=$rollingEconomicPass
            LEAPRevenue=$rows[$i].LEAPRevenue
            ProgramAccretive=$rows[$i].ProgramAccretive
            AccretiveTwoYear=$accretiveTwoYear
            CumP2P5OCM=$cumP2P5Ocm; CumP2P5Borrowing=$cumP2P5Borrowing
            AvgP6P10OCM=$avgP6P10Ocm
        }
    }

    [decimal]$p2p5OcmFinal = $tests[4].CumP2P5OCM
    [decimal]$p2p5BorrowingFinal = $tests[4].CumP2P5Borrowing
    [decimal]$p6p10OcmFinal = $tests[9].AvgP6P10OCM
    [bool]$o1Pass = ($rows[3].LEAPRevenue -ge 1000) -and
        ($tests[4].AccretiveTwoYear -eq 1) -and
        ($p2p5OcmFinal -ge [decimal]0.055) -and
        ($p2p5BorrowingFinal -le 0) -and
        ($rows[4].NetDebtToEBITDA -le [decimal]2.5) -and
        ($p6p10OcmFinal -ge [decimal]0.06) -and
        (($rows | Measure-Object OEMEvent -Maximum).Maximum -eq 0)

    [string]$assigned = if (($rows | Measure-Object DefaultFlag -Maximum).Maximum -eq 1) {
        'O4'
    } elseif (($rows | Measure-Object OEMEvent -Maximum).Maximum -eq 1 -or
        ($tests | Measure-Object RollingEconomicPass -Maximum).Maximum -eq 1) {
        'O3'
    } elseif ($o1Pass) {
        'O1'
    } else {
        'O2'
    }

    return [pscustomobject]@{ Rows=$tests; O1Pass=$o1Pass; Assigned=$assigned }
}

# --------------------------- Execute and print ---------------------------
[decimal]$sanity = [decimal]100 / [decimal]4
Write-Output "SANITY: 100 / 4 = $sanity"
Write-Output ("r = {0} + {1} = {2} ({3:N2}%)" -f $treasury10y,$impliedErp,$r,($r*100))
Write-Output ("Opening invested capital={0:N3}; debt={1:N3}; L={2:N6}%" -f $openingInvestedCapital,$openingDebt,($L*100))
Write-Output ("Operating NWC={0:N3}; long operating capital={1:N3}" -f $openingOperatingNwc,$openingLongOperatingCapital)

$results = [ordered]@{}
foreach ($key in $outcomes.Keys) {
    $cfg = $outcomes[$key]
    $main = Build-Forecast -Config $cfg
    $zeroBorrow = Build-Forecast -Config $cfg -NoNetBorrowing $true
    $lowRate = Build-Forecast -Config $cfg -DiscountRate $rLow
    $highRate = Build-Forecast -Config $cfg -DiscountRate $rHigh
    $preFade = Build-Forecast -Config $cfg -HoldPreFadeRatios $true
    $partition = Build-PartitionTests -Forecast $main
    $results[$key] = [pscustomobject]@{Main=$main;ZeroBorrow=$zeroBorrow;LowRate=$lowRate;HighRate=$highRate;PreFade=$preFade;Partition=$partition}

    Write-Output ""
    Write-Output ("{0} {1}" -f $cfg.Id,$cfg.Name)
    $main.Rows | Select-Object Period,EndDate,Revenue,ESRevenue,CRSRevenue,LEAPRevenue,OperatingMargin,NetIncome,DA,Capex,WorkingCapitalInvestment,OtherReinvestment,NetBorrowing,OwnerCash,OwnerCashMargin,ClosingDebt,InvestedCapital,NetDebtToEBITDA | Format-Table -AutoSize
    Write-Output ("PV cash flows={0:N3}; PV terminal={1:N3}; excess assets={2:N3}; equity={3:N3}; per share={4:N3}" -f $main.PVCashFlows,$main.PVTerminal,$excessAssets,$main.EquityValue,$main.PerShare)
    Write-Output ("Per share: zero net borrowing={0:N3}; r-100bp={1:N3}; r+100bp={2:N3}; hold P5 ratios={3:N3}" -f $zeroBorrow.PerShare,$lowRate.PerShare,$highRate.PerShare,$preFade.PerShare)
    Write-Output ("Terminal: revenue={0:N3}; op margin={1:N3}%; DA={2:N3}; capex={3:N3}; WC investment={4:N3}; other reinvestment={5:N3}; net investment={6:N3}; owner cash={7:N3}; reinvestment rate={8:N3}%; RONIC flow={9:N3}%; RONIC balance={10:N3}%" -f $main.TerminalRevenue,($main.TerminalOperatingMargin*100),$main.TerminalDA,$main.TerminalCapex,$main.TerminalWorkingCapitalInvestment,$main.TerminalOtherReinvestment,$main.TerminalNetInvestment,$main.TerminalOwnerCash,($main.ReinvestmentRate*100),($main.RONICFlow*100),($main.RONICBalanceSheet*100))
    Write-Output ("Partition assignment={0}; O1 all-tests pass={1}" -f $partition.Assigned,[int]$partition.O1Pass)
}

# Distress recovery for O4: liquidation haircuts applied to the latest filed balance sheet.
[decimal]$recoveryCash = 191.329
[decimal]$recoveryReceivables = 912.770 * [decimal]0.60
[decimal]$recoveryContractAssets = 1335.587 * [decimal]0.35
[decimal]$recoveryInventory = 752.715 * [decimal]0.30
[decimal]$recoveryPpe = 604.920 * [decimal]0.50
[decimal]$recoveryIntangibles = (862.900 + 386.621) * [decimal]0.10
[decimal]$grossRecoveryAssets = $recoveryCash + $recoveryReceivables + $recoveryContractAssets + $recoveryInventory + $recoveryPpe + $recoveryIntangibles
[decimal]$priorityClaims = $openingDebt + 247.099 + 100.000
[decimal]$unflooredCommonRecovery = $grossRecoveryAssets - $priorityClaims
[decimal]$unflooredRecoveryPerShare = $unflooredCommonRecovery / $shares
[decimal]$flooredRecoveryPerShare = if ($unflooredRecoveryPerShare -gt 0) { $unflooredRecoveryPerShare } else { 0 }
Write-Output ""
Write-Output "O4 LIQUIDATION RECOVERY"
Write-Output ("Gross recovery assets={0:N3}; priority claims={1:N3}; unfloored common={2:N3}; unfloored/share={3:N3}; reported/share={4:N3}" -f $grossRecoveryAssets,$priorityClaims,$unflooredCommonRecovery,$unflooredRecoveryPerShare,$flooredRecoveryPerShare)

# Probability-weighted scenario value, substituting the O4 recovery value.
[decimal]$weightedValue = 0
foreach ($key in $outcomes.Keys) {
    [decimal]$value = if ($key -eq 'O4') { $flooredRecoveryPerShare } else { $results[$key].Main.PerShare }
    $weightedValue += $outcomes[$key].Probability * $value
}
Write-Output ("Probability-weighted scenario value per share={0:N3}" -f $weightedValue)
