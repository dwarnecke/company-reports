$ErrorActionPreference = 'Stop'

# CLX Stage 03 Model.
# Money is USD millions except per-share values. Rates are decimals.
# Period 1 ends 2027-11-14 and period 10 ends 2036-11-14.

function Pow-Decimal {
    param([decimal]$Base, [int]$Exponent)
    $result = [decimal]1
    if ($Exponent -gt 0) { 1..$Exponent | ForEach-Object { $result *= $Base } }
    return $result
}

function Path-Value {
    param(
        [decimal]$Year1,
        [decimal]$Year5,
        [decimal]$Year10,
        [int]$Period,
        [bool]$HoldPreFade = $false
    )
    if ($HoldPreFade -and $Period -gt 5) { return $Year5 }
    if ($Period -le 5) {
        return $Year1 + ($Year5 - $Year1) * [decimal]($Period - 1) / [decimal]4
    }
    return $Year5 + ($Year10 - $Year5) * [decimal]($Period - 5) / [decimal]5
}

function Driver-Value {
    param(
        [decimal]$Start,
        [decimal]$End,
        [int]$FiscalStep,
        [bool]$HoldPreFade = $false
    )
    # FiscalStep 0 is FY2028 and 9 is FY2037. FY2031 is step 3.
    $step = if ($HoldPreFade -and $FiscalStep -gt 3) { 3 } else { $FiscalStep }
    return $Start + ($End - $Start) * [decimal]$step / [decimal]9
}

function Pct([decimal]$Value) { return ('{0:N2}%' -f ($Value * [decimal]100)) }
function Money([decimal]$Value) { return ('{0:N1}' -f $Value) }

Write-Output 'KNOWN DECIMAL TEST'
$known = [decimal]1.5 + [decimal]2.5
Write-Output ("1.5 + 2.5 = {0} (expected 4.0)" -f $known)

# Common externally published rate inputs.
$treasury10Y = [decimal]0.0515   # 2026-11-13 Daily Treasury Par Yield Curve Rate
$impliedERP = [decimal]0.0441    # 2026-11-01 Damodaran TTM adjusted-payout ERP
$r = $treasury10Y + $impliedERP
$rMinus100 = $r - [decimal]0.0100
$rPlus100 = $r + [decimal]0.0100

# Research constants.
$valuationDate = [datetime]'2026-11-14'
$dilutedShares = [decimal]121.555396
$excessAssets = [decimal]34

# Latest 2026-09-30 operating balance sheet.
$debt0 = [decimal]5158
$totalAssets = [decimal]7832
$operatingLiabilities = [decimal]1689 + [decimal]89 + [decimal]347 + [decimal]412 + [decimal]16
$investedCapital0 = $totalAssets - $excessAssets - $operatingLiabilities
$L = $debt0 / $investedCapital0
$operatingWorkingCapital0 = [decimal]745 + [decimal]774 + [decimal]228 - [decimal]1689

Write-Output "`nCOMMON CONSTANTS"
Write-Output ("r = {0} + {1} = {2}" -f (Pct $treasury10Y), (Pct $impliedERP), (Pct $r))
Write-Output ("Invested capital = 7,832 - 34 - (1,689 + 89 + 347 + 412 + 16) = {0}" -f $investedCapital0)
Write-Output ("L = 5,158 / {0} = {1}" -f $investedCapital0, (Pct $L))
Write-Output ("Opening operating working capital = 745 + 774 + 228 - 1,689 = {0}" -f $operatingWorkingCapital0)

$segments = @('HW','HH','LS','IN')
$segmentLabels = @{ HW='Health & Wellness'; HH='Household'; LS='Lifestyle'; IN='International' }
$fy2026Segment = @{ HW=[decimal]2697; HH=[decimal]1787; LS=[decimal]1123; IN=[decimal]1113 }
$q1FY2027Segment = @{ HW=[decimal]918; HH=[decimal]423; LS=[decimal]283; IN=[decimal]281 }

# Each segment's fiscal-year revenue driver after FY2027 is price/mix and volume.
# Growth is calculated multiplicatively as (1 + price/mix) * (1 + volume) - 1.
$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Health-led Renewal'; Probability=[decimal]0.25; FY2027Total=[decimal]7627.2
        FY2027Organic=@{ HW=[decimal]0.045; HH=[decimal]0.030; LS=[decimal]0.040; IN=[decimal]0.045 }
        Drivers=@{
            HW=@{P0=[decimal]0.020; V0=[decimal]0.030; PE=[decimal]0.020; VE=[decimal]0.005}
            HH=@{P0=[decimal]0.020; V0=[decimal]0.010; PE=[decimal]0.020; VE=[decimal]0.005}
            LS=@{P0=[decimal]0.020; V0=[decimal]0.010; PE=[decimal]0.020; VE=[decimal]0.005}
            IN=@{P0=[decimal]0.030; V0=[decimal]0.010; PE=[decimal]0.020; VE=[decimal]0.005}
        }
        Gross=@([decimal]0.420,[decimal]0.445,[decimal]0.450)
        EBIT=@([decimal]0.155,[decimal]0.180,[decimal]0.185)
        DA=@([decimal]0.038,[decimal]0.033,[decimal]0.030)
        Capex=@([decimal]0.031,[decimal]0.030)
        OWC=@([decimal]0.0125,[decimal]0.0140,[decimal]0.0150)
        InterestRate=@([decimal]0.0405,[decimal]0.0440,[decimal]0.0460)
        Integration=@([decimal]20,[decimal]10,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
        TerminalG=[decimal]0.025; TerminalRONIC=[decimal]0.22; TaxRate=[decimal]0.23; SBCMargin=[decimal]0.0070
    },
    [pscustomobject]@{
        ID='O2'; Name='Managed Repair'; Probability=[decimal]0.45; FY2027Total=[decimal]7593.6
        FY2027Organic=@{ HW=[decimal]0.035; HH=[decimal]0.025; LS=[decimal]0.035; IN=[decimal]0.050 }
        Drivers=@{
            HW=@{P0=[decimal]0.020; V0=[decimal]0.000; PE=[decimal]0.020; VE=[decimal]0.000}
            HH=@{P0=[decimal]0.020; V0=[decimal]-0.005; PE=[decimal]0.020; VE=[decimal]0.000}
            LS=@{P0=[decimal]0.020; V0=[decimal]-0.0025; PE=[decimal]0.020; VE=[decimal]0.000}
            IN=@{P0=[decimal]0.025; V0=[decimal]0.000; PE=[decimal]0.020; VE=[decimal]0.000}
        }
        Gross=@([decimal]0.415,[decimal]0.435,[decimal]0.440)
        EBIT=@([decimal]0.148,[decimal]0.160,[decimal]0.165)
        DA=@([decimal]0.038,[decimal]0.034,[decimal]0.031)
        Capex=@([decimal]0.031,[decimal]0.030)
        OWC=@([decimal]0.0150,[decimal]0.0165,[decimal]0.0175)
        InterestRate=@([decimal]0.0410,[decimal]0.0470,[decimal]0.0480)
        Integration=@([decimal]20,[decimal]10,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
        TerminalG=[decimal]0.020; TerminalRONIC=[decimal]0.15; TaxRate=[decimal]0.23; SBCMargin=[decimal]0.0070
    },
    [pscustomobject]@{
        ID='O3'; Name='Brand Erosion'; Probability=[decimal]0.18; FY2027Total=[decimal]7492.8
        FY2027Organic=@{ HW=[decimal]0.025; HH=[decimal]0.005; LS=[decimal]0.015; IN=[decimal]0.040 }
        Drivers=@{
            HW=@{P0=[decimal]0.015; V0=[decimal]-0.015; PE=[decimal]0.000; VE=[decimal]0.000}
            HH=@{P0=[decimal]0.020; V0=[decimal]-0.040; PE=[decimal]0.000; VE=[decimal]0.000}
            LS=@{P0=[decimal]0.015; V0=[decimal]-0.030; PE=[decimal]0.000; VE=[decimal]0.000}
            IN=@{P0=[decimal]0.020; V0=[decimal]-0.005; PE=[decimal]0.000; VE=[decimal]0.000}
        }
        AbruptDriverEnd=$true
        Gross=@([decimal]0.400,[decimal]0.385,[decimal]0.380)
        EBIT=@([decimal]0.130,[decimal]0.130,[decimal]0.125)
        DA=@([decimal]0.039,[decimal]0.035,[decimal]0.032)
        Capex=@([decimal]0.030,[decimal]0.029)
        OWC=@([decimal]0.0100,[decimal]0.0100,[decimal]0.0100)
        InterestRate=@([decimal]0.0440,[decimal]0.0520,[decimal]0.0550)
        Integration=@([decimal]25,[decimal]10,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
        TerminalG=[decimal]0.005; TerminalRONIC=[decimal]0.10; TaxRate=[decimal]0.23; SBCMargin=[decimal]0.0065
    },
    [pscustomobject]@{
        ID='O4'; Name='Acquisition Strain'; Probability=[decimal]0.09; FY2027Total=[decimal]7358.4
        FY2027Organic=@{ HW=[decimal]0.010; HH=[decimal]-0.020; LS=[decimal]-0.010; IN=[decimal]0.020 }
        Drivers=@{
            HW=@{P0=[decimal]0.010; V0=[decimal]-0.034; PE=[decimal]0.000; VE=[decimal]0.000}
            HH=@{P0=[decimal]0.010; V0=[decimal]-0.020; PE=[decimal]0.010; VE=[decimal]-0.010}
            LS=@{P0=[decimal]0.010; V0=[decimal]-0.020; PE=[decimal]0.010; VE=[decimal]-0.010}
            IN=@{P0=[decimal]0.020; V0=[decimal]-0.010; PE=[decimal]0.010; VE=[decimal]-0.010}
        }
        AbruptDriverEnd=$true
        Gross=@([decimal]0.385,[decimal]0.350,[decimal]0.370)
        EBIT=@([decimal]0.115,[decimal]0.105,[decimal]0.115)
        DA=@([decimal]0.040,[decimal]0.040,[decimal]0.035)
        Capex=@([decimal]0.030,[decimal]0.027)
        OWC=@([decimal]0.0250,[decimal]0.0300,[decimal]0.0300)
        InterestRate=@([decimal]0.0500,[decimal]0.0650,[decimal]0.0700)
        Integration=@([decimal]40,[decimal]50,[decimal]40,[decimal]30,[decimal]20,[decimal]10,[decimal]0,[decimal]0,[decimal]0,[decimal]0)
        TerminalG=[decimal]0.000; TerminalRONIC=[decimal]0.07; TaxRate=[decimal]0.23; SBCMargin=[decimal]0.0060
    }
)

function Build-FiscalSegments {
    param($Outcome, [bool]$HoldPreFade = $false)
    $fiscal = @{}
    $fy27 = @{}
    $organicBeforeAcquisition = [decimal]0
    foreach ($segment in $segments) {
        $fy27[$segment] = $fy2026Segment[$segment] * ([decimal]1 + $Outcome.FY2027Organic[$segment])
        $organicBeforeAcquisition += $fy27[$segment]
    }
    $gojoAnnualization = $Outcome.FY2027Total - $organicBeforeAcquisition
    $fy27['HW'] += $gojoAnnualization
    $fiscal[1] = $fy27

    2..11 | ForEach-Object {
        $index = $_
        $step = $index - 2
        $prior = $fiscal[$index - 1]
        $current = @{}
        foreach ($segment in $segments) {
            $driver = $Outcome.Drivers[$segment]
            if ($Outcome.AbruptDriverEnd) {
                # O3/O4 retain their adverse mechanism through FY2031, then
                # stabilize as specified by the weigh-stage outcome. The
                # pre-fade sensitivity deliberately keeps the FY2031 driver.
                $useStart = $HoldPreFade -or $step -le 3
                $price = if ($useStart) { $driver.P0 } else { $driver.PE }
                $volume = if ($useStart) { $driver.V0 } else { $driver.VE }
            } else {
                $price = Driver-Value $driver.P0 $driver.PE $step $HoldPreFade
                $volume = Driver-Value $driver.V0 $driver.VE $step $HoldPreFade
            }
            $current[$segment] = $prior[$segment] * ([decimal]1 + $price) * ([decimal]1 + $volume)
        }
        $fiscal[$index] = $current
    }
    return [pscustomobject]@{ Fiscal=$fiscal; GOJOAnnualization=$gojoAnnualization }
}

function Build-PeriodSegments {
    param($Outcome, [bool]$HoldPreFade = $false)
    $fiscalBuild = Build-FiscalSegments $Outcome $HoldPreFade
    $periods = @{}
    $p1 = @{}
    foreach ($segment in $segments) {
        # The 2026-10-01 to 2026-11-14 stub is excluded: 7.5/9 of the
        # unreported FY2027 remainder plus 4.5/12 of FY2028 is still future.
        $p1[$segment] = ($fiscalBuild.Fiscal[1][$segment] - $q1FY2027Segment[$segment]) * [decimal]7.5 / [decimal]9 +
            $fiscalBuild.Fiscal[2][$segment] * [decimal]4.5 / [decimal]12
    }
    $periods[1] = $p1
    2..10 | ForEach-Object {
        $t = $_
        $p = @{}
        foreach ($segment in $segments) {
            $p[$segment] = $fiscalBuild.Fiscal[$t][$segment] * [decimal]7.5 / [decimal]12 +
                $fiscalBuild.Fiscal[$t + 1][$segment] * [decimal]4.5 / [decimal]12
        }
        $periods[$t] = $p
    }
    return [pscustomobject]@{ Periods=$periods; Fiscal=$fiscalBuild.Fiscal; GOJOAnnualization=$fiscalBuild.GOJOAnnualization }
}

function Sum-Segments($PeriodSegments) {
    $sum = [decimal]0
    foreach ($segment in $segments) { $sum += $PeriodSegments[$segment] }
    return $sum
}

function Run-OperatingModel {
    param(
        $Outcome,
        [bool]$ZeroNetBorrowing = $false,
        [bool]$HoldPreFade = $false
    )
    $segmentBuild = Build-PeriodSegments $Outcome $HoldPreFade
    $periodRevenue10 = Sum-Segments $segmentBuild.Periods[10]
    $ebit10 = Path-Value $Outcome.EBIT[0] $Outcome.EBIT[1] $Outcome.EBIT[2] 10 $HoldPreFade
    $da10 = Path-Value $Outcome.DA[0] $Outcome.DA[1] $Outcome.DA[2] 10 $HoldPreFade
    $owc10Ratio = Path-Value $Outcome.OWC[0] $Outcome.OWC[1] $Outcome.OWC[2] 10 $HoldPreFade
    $terminalRevenuePre = $periodRevenue10 * ([decimal]1 + $Outcome.TerminalG)
    $terminalNOPATPre = $terminalRevenuePre * $ebit10 * ([decimal]1 - $Outcome.TaxRate)
    $terminalOWCPre = $terminalRevenuePre * $owc10Ratio
    $period10OWCPre = $periodRevenue10 * $owc10Ratio
    $terminalWCInvestmentPre = $terminalOWCPre - $period10OWCPre
    if ($HoldPreFade) {
        $capex10Ratio = $Outcome.Capex[1]
    } elseif ($Outcome.TerminalG -eq 0) {
        $capex10Ratio = ($terminalRevenuePre * $da10 - $terminalWCInvestmentPre) / $terminalRevenuePre
    } else {
        $requiredNetInvestment = $terminalNOPATPre * $Outcome.TerminalG / $Outcome.TerminalRONIC
        $capex10Ratio = ($requiredNetInvestment + $terminalRevenuePre * $da10 - $terminalWCInvestmentPre) / $terminalRevenuePre
    }

    $debt = $debt0
    $investedCapital = $investedCapital0
    $workingCapital = $operatingWorkingCapital0
    $rows = @()

    1..10 | ForEach-Object {
        $t = $_
        $rev = Sum-Segments $segmentBuild.Periods[$t]
        $grossMargin = Path-Value $Outcome.Gross[0] $Outcome.Gross[1] $Outcome.Gross[2] $t $HoldPreFade
        $ebitMargin = Path-Value $Outcome.EBIT[0] $Outcome.EBIT[1] $Outcome.EBIT[2] $t $HoldPreFade
        $daRatio = Path-Value $Outcome.DA[0] $Outcome.DA[1] $Outcome.DA[2] $t $HoldPreFade
        $capexRatio = Path-Value $Outcome.Capex[0] $Outcome.Capex[1] $capex10Ratio $t $HoldPreFade
        $owcRatio = Path-Value $Outcome.OWC[0] $Outcome.OWC[1] $Outcome.OWC[2] $t $HoldPreFade
        $interestRate = Path-Value $Outcome.InterestRate[0] $Outcome.InterestRate[1] $Outcome.InterestRate[2] $t $HoldPreFade
        $integration = $Outcome.Integration[$t - 1]

        $grossProfit = $rev * $grossMargin
        $adjustedEBIT = $rev * $ebitMargin
        $gaapEBIT = $adjustedEBIT - $integration
        $interest = $debt * $interestRate
        $pretax = $gaapEBIT - $interest
        $tax = if ($pretax -gt 0) { $pretax * $Outcome.TaxRate } else { [decimal]0 }
        $netIncomeConsolidated = $pretax - $tax
        $nci = $rev * [decimal]0.0015
        if ($netIncomeConsolidated -lt $nci) { $nci = [decimal]0 }
        $netIncomeCommon = $netIncomeConsolidated - $nci
        $da = $rev * $daRatio
        $capex = $rev * $capexRatio
        $endingWorkingCapital = $rev * $owcRatio
        $wcInvestment = $endingWorkingCapital - $workingCapital
        $otherReinvestment = [decimal]0
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = if ($ZeroNetBorrowing) { [decimal]0 } else { $L * $netInvestment }
        $ownerCash = $netIncomeCommon + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        $endingDebt = $debt + $netBorrowing
        $endingInvestedCapital = $investedCapital + $netInvestment
        $ownerCapital = $endingInvestedCapital - $endingDebt
        $discountFactor = Pow-Decimal ([decimal]1 + $r) $t
        $pvOwnerCash = $ownerCash / $discountFactor

        $rows += [pscustomobject]@{
            T=$t; EndDate=$valuationDate.AddYears($t).ToString('yyyy-MM-dd')
            HW=$segmentBuild.Periods[$t]['HW']; HH=$segmentBuild.Periods[$t]['HH']
            LS=$segmentBuild.Periods[$t]['LS']; IN=$segmentBuild.Periods[$t]['IN']
            Revenue=$rev; GrossMargin=$grossMargin; GrossProfit=$grossProfit
            AdjustedEBITMargin=$ebitMargin; AdjustedEBIT=$adjustedEBIT
            Integration=$integration; GAAPEBIT=$gaapEBIT; InterestRate=$interestRate
            Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncomeCommon=$netIncomeCommon
            SBC=$rev * $Outcome.SBCMargin; DA=$da; Capex=$capex
            WorkingCapital=$endingWorkingCapital; WCInvestment=$wcInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            Debt=$endingDebt; InvestedCapital=$endingInvestedCapital; OwnerCapital=$ownerCapital
            PVOwnerCash=$pvOwnerCash; NOPAT=$adjustedEBIT * ([decimal]1 - $Outcome.TaxRate)
        }
        $debt = $endingDebt
        $investedCapital = $endingInvestedCapital
        $workingCapital = $endingWorkingCapital
    }

    $last = $rows[-1]
    $termRevenue = $last.Revenue * ([decimal]1 + $Outcome.TerminalG)
    $termGrossMargin = $last.GrossMargin
    $termEBITMargin = $last.AdjustedEBITMargin
    $termEBIT = $termRevenue * $termEBITMargin
    $termNOPAT = $termEBIT * ([decimal]1 - $Outcome.TaxRate)
    $termInterestRate = $last.InterestRate
    $termInterest = $last.Debt * $termInterestRate
    $termPretax = $termEBIT - $termInterest
    $termTax = if ($termPretax -gt 0) { $termPretax * $Outcome.TaxRate } else { [decimal]0 }
    $termNetIncome = $termPretax - $termTax - $termRevenue * [decimal]0.0015
    $termDA = $termRevenue * ($last.DA / $last.Revenue)
    $termWorkingCapital = $termRevenue * ($last.WorkingCapital / $last.Revenue)
    $termWCInvestment = $termWorkingCapital - $last.WorkingCapital

    if ($HoldPreFade) {
        $termCapex = $termRevenue * $Outcome.Capex[1]
        $termNetInvestment = $termCapex - $termDA + $termWCInvestment
    } elseif ($Outcome.TerminalG -eq 0) {
        $termNetInvestment = [decimal]0
        $termCapex = $termDA - $termWCInvestment
    } else {
        $termNetInvestment = $termNOPAT * $Outcome.TerminalG / $Outcome.TerminalRONIC
        $termCapex = $termNetInvestment + $termDA - $termWCInvestment
    }
    $termNetBorrowing = if ($ZeroNetBorrowing) { [decimal]0 } else { $L * $termNetInvestment }
    $termOwnerCash = $termNetIncome + $termDA - $termCapex - $termWCInvestment + $termNetBorrowing
    $termInvestedCapital = $last.InvestedCapital + $termNetInvestment
    $termReinvestmentRate = if ($termNOPAT -ne 0) { $termNetInvestment / $termNOPAT } else { [decimal]0 }
    $impliedRONIC = if ($termReinvestmentRate -ne 0) { $Outcome.TerminalG / $termReinvestmentRate } else { [decimal]0 }
    $balanceSheetRONIC = if ($termNetInvestment -ne 0) { ($termNOPAT - $last.NOPAT) / $termNetInvestment } else { [decimal]0 }
    $totalROIC = if ($last.InvestedCapital -ne 0) { $termNOPAT / $last.InvestedCapital } else { [decimal]0 }

    return [pscustomobject]@{
        Outcome=$Outcome; Rows=$rows; SegmentBuild=$segmentBuild
        Terminal=[pscustomobject]@{
            Revenue=$termRevenue; GrossMargin=$termGrossMargin; EBITMargin=$termEBITMargin
            EBIT=$termEBIT; NOPAT=$termNOPAT; Interest=$termInterest; Tax=$termTax
            NetIncomeCommon=$termNetIncome; DA=$termDA; Capex=$termCapex
            WorkingCapital=$termWorkingCapital; WCInvestment=$termWCInvestment
            NetInvestment=$termNetInvestment; NetBorrowing=$termNetBorrowing
            OwnerCash=$termOwnerCash; InvestedCapital=$termInvestedCapital
            ReinvestmentRate=$termReinvestmentRate; ImpliedRONIC=$impliedRONIC
            BalanceSheetRONIC=$balanceSheetRONIC; TotalROIC=$totalROIC
        }
        Capex10Ratio=$capex10Ratio; ZeroNetBorrowing=$ZeroNetBorrowing; HoldPreFade=$HoldPreFade
    }
}

function Value-Model {
    param($Model, [decimal]$DiscountRate)
    $pvExplicit = [decimal]0
    foreach ($row in $Model.Rows) {
        $factor = Pow-Decimal ([decimal]1 + $DiscountRate) $row.T
        $pvExplicit += $row.OwnerCash / $factor
    }
    $terminalValue = $Model.Terminal.OwnerCash / ($DiscountRate - $Model.Outcome.TerminalG)
    $pvTerminal = $terminalValue / (Pow-Decimal ([decimal]1 + $DiscountRate) 10)
    $equityValue = $pvExplicit + $pvTerminal + $excessAssets
    return [pscustomobject]@{
        PVExplicit=$pvExplicit; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        EquityValue=$equityValue; PerShare=$equityValue / $dilutedShares
    }
}

$modelResults = @()
foreach ($outcome in $outcomes) {
    $baseModel = Run-OperatingModel $outcome $false $false
    $zeroBorrowModel = Run-OperatingModel $outcome $true $false
    $preFadeModel = Run-OperatingModel $outcome $false $true
    $baseValue = Value-Model $baseModel $r
    $zeroBorrowValue = Value-Model $zeroBorrowModel $r
    $lowRateValue = Value-Model $baseModel $rMinus100
    $highRateValue = Value-Model $baseModel $rPlus100
    $preFadeValue = Value-Model $preFadeModel $r
    $modelResults += [pscustomobject]@{
        Outcome=$outcome; BaseModel=$baseModel; BaseValue=$baseValue
        ZeroBorrowModel=$zeroBorrowModel; ZeroBorrowValue=$zeroBorrowValue
        LowRateValue=$lowRateValue; HighRateValue=$highRateValue
        PreFadeModel=$preFadeModel; PreFadeValue=$preFadeValue
    }
}

# O5: financing break at the March 2027 short-facility date. No period-end
# common receipt is assumed before the event. Recovery uses the latest balance
# sheet and explicit distressed-recovery judgments, then floors common at zero.
$o5RecoveryAssets = @(
    [pscustomobject]@{Asset='Cash'; Book=[decimal]184; RecoveryRate=[decimal]1.00},
    [pscustomobject]@{Asset='Receivables'; Book=[decimal]745; RecoveryRate=[decimal]0.80},
    [pscustomobject]@{Asset='Inventory'; Book=[decimal]774; RecoveryRate=[decimal]0.60},
    [pscustomobject]@{Asset='Prepaids/current other'; Book=[decimal]228; RecoveryRate=[decimal]0.25},
    [pscustomobject]@{Asset='PP&E'; Book=[decimal]1482; RecoveryRate=[decimal]0.50},
    [pscustomobject]@{Asset='Goodwill/trademarks/other intangibles'; Book=([decimal]1944+[decimal]988+[decimal]593); RecoveryRate=[decimal]0.15},
    [pscustomobject]@{Asset='ROU and other assets'; Book=([decimal]384+[decimal]510); RecoveryRate=[decimal]0.25}
)
$o5RecoveredAssets = [decimal]0
foreach ($asset in $o5RecoveryAssets) {
    $asset | Add-Member -NotePropertyName Recovered -NotePropertyValue ($asset.Book * $asset.RecoveryRate)
    $o5RecoveredAssets += $asset.Recovered
}
$o5Claims = [decimal]7711 + [decimal]160
$o5UnflooredEquity = $o5RecoveredAssets - $o5Claims
$o5FlooredEquity = if ($o5UnflooredEquity -gt 0) { $o5UnflooredEquity } else { [decimal]0 }
$o5PerShare = $o5FlooredEquity / $dilutedShares
$o5UnflooredPerShare = $o5UnflooredEquity / $dilutedShares

Write-Output "`nOPERATING OUTCOME SCHEDULES"
foreach ($result in $modelResults) {
    $outcome = $result.Outcome
    Write-Output ("`n{0} {1}; probability {2}" -f $outcome.ID, $outcome.Name, (Pct $outcome.Probability))
    Write-Output ("FY2027 GOJO annualization embedded in Health & Wellness = {0}" -f (Money $result.BaseModel.SegmentBuild.GOJOAnnualization))
    Write-Output 'SEGMENT REVENUE'
    $segmentTable = foreach ($row in $result.BaseModel.Rows) {
        [pscustomobject]@{
            T=$row.T; End=$row.EndDate; HW=[decimal]::Round($row.HW,1); Household=[decimal]::Round($row.HH,1)
            Lifestyle=[decimal]::Round($row.LS,1); International=[decimal]::Round($row.IN,1)
            Total=[decimal]::Round($row.Revenue,1)
        }
    }
    $segmentTable | Format-Table -AutoSize | Out-String | Write-Output
    Write-Output 'INCOME, OWNER CASH, AND OPERATING BALANCE SHEET'
    $financialTable = foreach ($row in $result.BaseModel.Rows) {
        [pscustomobject]@{
            T=$row.T; Revenue=[decimal]::Round($row.Revenue,1); GrossMargin=Pct $row.GrossMargin
            AdjEBIT=[decimal]::Round($row.AdjustedEBIT,1); GAAPEBIT=[decimal]::Round($row.GAAPEBIT,1)
            Interest=[decimal]::Round($row.Interest,1); Tax=[decimal]::Round($row.Tax,1)
            NetIncomeCommon=[decimal]::Round($row.NetIncomeCommon,1); DA=[decimal]::Round($row.DA,1)
            Capex=[decimal]::Round($row.Capex,1); WCInvest=[decimal]::Round($row.WCInvestment,1)
            NetBorrow=[decimal]::Round($row.NetBorrowing,1); OwnerCash=[decimal]::Round($row.OwnerCash,1)
            Debt=[decimal]::Round($row.Debt,1); InvestedCapital=[decimal]::Round($row.InvestedCapital,1)
        }
    }
    $financialTable | Format-Table -AutoSize | Out-String | Write-Output
    $term = $result.BaseModel.Terminal
    Write-Output ("TERMINAL: Revenue {0}; EBIT margin {1}; D&A {2}; capex {3}; WC investment {4}; net investment {5}; net borrowing {6}; owner cash {7}" -f
        (Money $term.Revenue), (Pct $term.EBITMargin), (Money $term.DA), (Money $term.Capex),
        (Money $term.WCInvestment), (Money $term.NetInvestment), (Money $term.NetBorrowing), (Money $term.OwnerCash))
    Write-Output ("Terminal reinvestment rate {0}; implied RONIC {1}; balance-sheet incremental return {2}; total ROIC {3}" -f
        (Pct $term.ReinvestmentRate), (Pct $term.ImpliedRONIC), (Pct $term.BalanceSheetRONIC), (Pct $term.TotalROIC))
    Write-Output ("VALUE: explicit PV {0}; terminal PV {1}; excess assets {2}; equity {3}; per share `${4:N2}" -f
        (Money $result.BaseValue.PVExplicit), (Money $result.BaseValue.PVTerminal), $excessAssets,
        (Money $result.BaseValue.EquityValue), $result.BaseValue.PerShare)
    Write-Output ("Zero-net-borrowing per share `${0:N2}; r-100bp `${1:N2}; r+100bp `${2:N2}; pre-fade ratios held `${3:N2}" -f
        $result.ZeroBorrowValue.PerShare, $result.LowRateValue.PerShare, $result.HighRateValue.PerShare, $result.PreFadeValue.PerShare)
}

Write-Output "`nO5 FINANCING BREAK RECOVERY"
$o5RecoveryAssets | Format-Table Asset,Book,RecoveryRate,Recovered -AutoSize | Out-String | Write-Output
Write-Output ("Recovered assets {0}; liabilities plus NCI claims {1}; unfloored common equity {2}; unfloored per share `${3:N2}; floored per share `${4:N2}" -f
    (Money $o5RecoveredAssets), (Money $o5Claims), (Money $o5UnflooredEquity), $o5UnflooredPerShare, $o5PerShare)

$probabilitySum = [decimal]0
$weightedPerShare = [decimal]0
foreach ($result in $modelResults) {
    $probabilitySum += $result.Outcome.Probability
    $weightedPerShare += $result.Outcome.Probability * $result.BaseValue.PerShare
}
$probabilitySum += [decimal]0.03
$weightedPerShare += [decimal]0.03 * $o5PerShare
$probabilityDelta = $probabilitySum - [decimal]1
if ($probabilityDelta -lt 0) { $probabilityDelta = -$probabilityDelta }
if ($probabilityDelta -gt [decimal]0.000000001) { throw 'Probabilities fail the 1e-9 check.' }
Write-Output "`nWEIGHTED RESULT"
Write-Output ("Probability sum {0}; weighted per-share scenario value `${1:N2}" -f $probabilitySum, $weightedPerShare)

Write-Output "`nPERIOD 1 COMPARISON INPUTS"
$latestQuarterRevenue = [decimal]1905
$latestQuarterAdjustedEBIT = [decimal]284
$latestQuarterDA = [decimal]74
$latestQuarterCapex = [decimal]38
$latestQuarterNormalizedTaxRate = [decimal]0.23
$fy2027GuidanceRevenueMidpoint = [decimal]6720 * ([decimal]1 + [decimal]0.135)
$fy2027GuidanceGrossMargin = [decimal]0.415
$fy2027GuidanceTaxRate = [decimal]0.23
foreach ($result in $modelResults) {
    $p1 = $result.BaseModel.Rows[0]
    [pscustomobject]@{
        ID=$result.Outcome.ID
        ModelRevenue=[decimal]::Round($p1.Revenue,1)
        GuidanceRevenue=[decimal]::Round($fy2027GuidanceRevenueMidpoint,1)
        RunRateRevenue=[decimal]::Round($latestQuarterRevenue * 4,1)
        ModelGrossMargin=Pct $p1.GrossMargin
        GuidanceGrossMargin=Pct $fy2027GuidanceGrossMargin
        RunRateGrossMargin='40.42%'
        ModelAdjustedEBITMargin=Pct $p1.AdjustedEBITMargin
        RunRateAdjustedEBITMargin=Pct ($latestQuarterAdjustedEBIT / $latestQuarterRevenue)
        ModelCapex=[decimal]::Round($p1.Capex,1)
        RunRateCapex=[decimal]::Round($latestQuarterCapex * 4,1)
        ModelDA=[decimal]::Round($p1.DA,1)
        RunRateDA=[decimal]::Round($latestQuarterDA * 4,1)
        ModelTaxRate=Pct $result.Outcome.TaxRate
        GuidanceTaxRate=Pct $fy2027GuidanceTaxRate
        RunRateNormalizedTaxRate=Pct $latestQuarterNormalizedTaxRate
    } | Format-List | Out-String | Write-Output
}

Write-Output "`nRECONCILIATION CHECKS"
foreach ($result in $modelResults) {
    $maxBridgeError = [decimal]0
    $maxRollError = [decimal]0
    $priorIC = $investedCapital0
    foreach ($row in $result.BaseModel.Rows) {
        $bridge = $row.NetIncomeCommon + $row.DA - $row.Capex - $row.WCInvestment - $row.OtherReinvestment + $row.NetBorrowing
        $bridgeError = $bridge - $row.OwnerCash
        if ($bridgeError -lt 0) { $bridgeError = -$bridgeError }
        if ($bridgeError -gt $maxBridgeError) { $maxBridgeError = $bridgeError }
        $rollError = ($priorIC + $row.NetInvestment) - $row.InvestedCapital
        if ($rollError -lt 0) { $rollError = -$rollError }
        if ($rollError -gt $maxRollError) { $maxRollError = $rollError }
        $priorIC = $row.InvestedCapital
    }
    Write-Output ("{0}: max owner-cash bridge error {1}; max invested-capital roll error {2}" -f $result.Outcome.ID, $maxBridgeError, $maxRollError)
}

Write-Output "`nOUTCOME SUMMARY"
$summary = foreach ($result in $modelResults) {
    [pscustomobject]@{
        ID=$result.Outcome.ID; Probability=Pct $result.Outcome.Probability
        PerShare=('$' + ('{0:N2}' -f $result.BaseValue.PerShare))
        ZeroBorrow=('$' + ('{0:N2}' -f $result.ZeroBorrowValue.PerShare))
        LowRate=('$' + ('{0:N2}' -f $result.LowRateValue.PerShare))
        HighRate=('$' + ('{0:N2}' -f $result.HighRateValue.PerShare))
        PreFade=('$' + ('{0:N2}' -f $result.PreFadeValue.PerShare))
    }
}
$summary += [pscustomobject]@{ID='O5';Probability='3.00%';PerShare='$0.00';ZeroBorrow='$0.00';LowRate='$0.00';HighRate='$0.00';PreFade='n.m.'}
$summary | Format-Table -AutoSize | Out-String | Write-Output
