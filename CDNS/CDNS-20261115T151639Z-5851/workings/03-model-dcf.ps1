Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Cadence Design Systems (CDNS) outcome DCF
# All monetary inputs and outputs are USD millions except per-share amounts.
# Percentages are decimals. Every forecast calculation uses [decimal].

function Get-DecArray([string[]]$Values) {
    [decimal[]]$result = @()
    foreach ($value in $Values) { $result += [decimal]$value }
    return $result
}

function Get-FlatThenFade([string]$Start, [decimal]$Terminal) {
    [decimal]$s = [decimal]$Start
    [decimal[]]$result = @($s, $s, $s, $s, $s)
    for ($step = 1; $step -le 5; $step++) {
        $result += $s + (($Terminal - $s) * [decimal]$step / [decimal]5)
    }
    return $result
}

function Get-DiscountedValue($Model, [decimal]$DiscountRate) {
    [decimal]$factor = [decimal]1
    [decimal]$pvExplicit = [decimal]0
    foreach ($row in $Model.Rows) {
        $factor = $factor * ([decimal]1 + $DiscountRate)
        $pvExplicit += $row.OwnerCash / $factor
    }
    [decimal]$terminalValue = $Model.TerminalOwnerCash / ($DiscountRate - $script:TerminalGrowth)
    [decimal]$pvTerminal = $terminalValue / $factor
    [decimal]$equityValue = $pvExplicit + $pvTerminal + $script:ExcessAssets
    [decimal]$perShareUnfloored = $equityValue / $script:DilutedShares
    [decimal]$perShare = if ($perShareUnfloored -lt [decimal]0) { [decimal]0 } else { $perShareUnfloored }
    return [pscustomobject]@{
        PVExplicit = $pvExplicit
        TerminalValue = $terminalValue
        PVTerminal = $pvTerminal
        EquityValue = $equityValue
        PerShareUnfloored = $perShareUnfloored
        PerShare = $perShare
    }
}

# Rate inputs and valuation constants.
[decimal]$Treasury10Y = [decimal]'0.0515'       # U.S. Treasury, 2026-11-13
[decimal]$ImpliedERP = [decimal]'0.0441'        # Damodaran, 2026-11-01, TTM adjusted payout
[decimal]$EquityHurdle = $Treasury10Y + $ImpliedERP
$ValuationDate = [datetime]'2026-11-15'
[decimal]$TerminalGrowth = [decimal]'0.038'     # 1.8% CBO real growth + 2.0% FOMC inflation goal
[decimal]$DilutedShares = [decimal]'275.909'
[decimal]$ExcessAssets = [decimal]'688.213'

# September 30, 2026 operating balance sheet and financing.
[decimal]$TotalAssets = [decimal]'12224.774'
[decimal]$TotalLiabilities = [decimal]'2466.479' + [decimal]'2883.044'
[decimal]$DebtCarryingValue = [decimal]'2633.242'
[decimal]$OperatingLiabilities = $TotalLiabilities - $DebtCarryingValue
[decimal]$OpeningInvestedCapital = $TotalAssets - $ExcessAssets - $OperatingLiabilities
[decimal]$LeverageShare = $DebtCarryingValue / $OpeningInvestedCapital
[decimal]$OpeningWorkingCapital = [decimal]'1110.591' + [decimal]'448.824' + [decimal]'342.452' - [decimal]'805.365' - [decimal]'1012.305'
[decimal]$OpeningFixedOtherCapital = $OpeningInvestedCapital - $OpeningWorkingCapital
[decimal]$TTMOperatingIncome = [decimal]'1773.695'
[decimal]$NineMonthEffectiveTaxRate = [decimal]'0.263'
[decimal]$TTMNopat = $TTMOperatingIncome * ([decimal]1 - $NineMonthEffectiveTaxRate)
[decimal]$TTMEndingCapitalRoicProxy = $TTMNopat / $OpeningInvestedCapital

# 2026 management midpoint and product-category proxy. Product categories are not reportable segments.
[decimal]$FY2026Revenue = [decimal]'6402'
[decimal]$Q42026Revenue = [decimal]'1710'
[decimal]$CoreMix = [decimal]'0.69'
[decimal]$IPMix = [decimal]'0.15'
[decimal]$SDAMix = [decimal]'0.16'
[decimal]$BaseCore = $FY2026Revenue * $CoreMix
[decimal]$BaseIP = $FY2026Revenue * $IPMix
[decimal]$BaseSDA = $FY2026Revenue * $SDAMix

# Period 1 is 2026-11-16 through 2027-11-15: 46/92 of Q4 2026 plus
# Q1-Q3 and 46/92 of Q4 2027. 2026 seasonality is the proxy for 2027.
[decimal]$Q4StubFactor = [decimal]'46' / [decimal]'92'
[decimal]$Calendar2027FutureFactor = ([decimal]'1474' + [decimal]'1584' + [decimal]'1633' + ([decimal]'1710' * $Q4StubFactor)) / ([decimal]'1474' + [decimal]'1584' + [decimal]'1633' + [decimal]'1710')

# Forecast tax and debt-rate paths.
[decimal[]]$TaxRates = Get-DecArray @('0.27','0.265','0.26','0.255','0.25','0.25','0.25','0.25','0.25','0.25')
[decimal[]]$InterestRates = Get-DecArray @('0.046','0.048','0.050','0.059','0.059','0.059','0.059','0.059','0.059','0.059')

# Terminal other-reinvestment ratios are solved from a stated terminal RONIC.
function Get-TerminalOtherRatio([decimal]$OperatingMargin, [decimal]$TerminalRonic, [decimal]$DARatio, [decimal]$CapexRatio, [decimal]$WCRatio) {
    [decimal]$nopatMargin = $OperatingMargin * ([decimal]1 - [decimal]'0.25')
    [decimal]$requiredNetInvestmentMargin = ($script:TerminalGrowth / $TerminalRonic) * $nopatMargin
    return $requiredNetInvestmentMargin - $CapexRatio + $DARatio - $WCRatio
}

[decimal]$O1TerminalOther = Get-TerminalOtherRatio ([decimal]'0.34') ([decimal]'0.30') ([decimal]'0.045') ([decimal]'0.035') ([decimal]'0.01')
[decimal]$O2TerminalOther = Get-TerminalOtherRatio ([decimal]'0.30') ([decimal]'0.25') ([decimal]'0.045') ([decimal]'0.035') ([decimal]'0.015')
[decimal]$O3TerminalOther = Get-TerminalOtherRatio ([decimal]'0.25') ([decimal]'0.12') ([decimal]'0.05') ([decimal]'0.035') ([decimal]'0.015')
[decimal]$O4TerminalOther = Get-TerminalOtherRatio ([decimal]'0.19') $EquityHurdle ([decimal]'0.04') ([decimal]'0.035') ([decimal]'0.005')
[decimal]$O5TerminalOther = Get-TerminalOtherRatio ([decimal]'0.26') ([decimal]'0.22') ([decimal]'0.045') ([decimal]'0.035') ([decimal]'0.015')

$Outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Agentic platform'; Probability=[decimal]'0.24'; TerminalRonic=[decimal]'0.30'
        CoreGrowth=Get-DecArray @('0.14','0.14','0.135','0.13','0.13','0.10','0.09','0.08','0.065','0.048')
        IPGrowth=Get-DecArray @('0.13','0.13','0.125','0.125','0.125','0.095','0.085','0.075','0.06','0.046')
        SDAGrowth=Get-DecArray @('0.18','0.17','0.16','0.15','0.145','0.11','0.10','0.09','0.07','0.05')
        OpMargin=Get-DecArray @('0.305','0.315','0.325','0.33','0.335','0.338','0.34','0.34','0.34','0.34')
        DARatio=Get-DecArray @('0.062','0.060','0.057','0.054','0.052','0.050','0.048','0.047','0.046','0.045')
        CapexRatio=Get-DecArray @('0.0375','0.04','0.04','0.04','0.038','0.037','0.036','0.035','0.035','0.035')
        WCRatio=Get-DecArray @('0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01','0.01')
        OtherRatio=Get-FlatThenFade '0.01' $O1TerminalOther
    },
    [pscustomobject]@{
        ID='O2'; Name='Renewal engine'; Probability=[decimal]'0.43'; TerminalRonic=[decimal]'0.25'
        CoreGrowth=Get-DecArray @('0.095','0.09','0.085','0.08','0.08','0.065','0.06','0.055','0.05','0.046')
        IPGrowth=Get-DecArray @('0.09','0.085','0.08','0.08','0.08','0.065','0.06','0.055','0.05','0.045')
        SDAGrowth=Get-DecArray @('0.11','0.10','0.09','0.085','0.085','0.07','0.065','0.06','0.055','0.048')
        OpMargin=Get-DecArray @('0.295','0.297','0.299','0.30','0.30','0.30','0.30','0.30','0.30','0.30')
        DARatio=Get-DecArray @('0.064','0.061','0.058','0.055','0.052','0.050','0.048','0.047','0.046','0.045')
        CapexRatio=Get-DecArray @('0.0375','0.0375','0.037','0.037','0.036','0.036','0.035','0.035','0.035','0.035')
        WCRatio=Get-DecArray @('0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015')
        OtherRatio=Get-FlatThenFade '0.015' $O2TerminalOther
    },
    [pscustomobject]@{
        ID='O3'; Name='Acquisition treadmill'; Probability=[decimal]'0.15'; TerminalRonic=[decimal]'0.12'
        CoreGrowth=Get-DecArray @('0.06','0.058','0.055','0.052','0.05','0.048','0.046','0.044','0.042','0.04')
        IPGrowth=Get-DecArray @('0.05','0.05','0.048','0.046','0.045','0.044','0.043','0.042','0.041','0.04')
        SDAGrowth=Get-DecArray @('0.04','0.045','0.05','0.05','0.048','0.046','0.044','0.042','0.041','0.04')
        OpMargin=Get-DecArray @('0.275','0.27','0.265','0.255','0.25','0.25','0.25','0.25','0.25','0.25')
        DARatio=Get-DecArray @('0.066','0.064','0.062','0.060','0.058','0.056','0.054','0.052','0.051','0.05')
        CapexRatio=Get-DecArray @('0.0375','0.0375','0.037','0.037','0.036','0.036','0.035','0.035','0.035','0.035')
        WCRatio=Get-DecArray @('0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015','0.015')
        OtherRatio=Get-FlatThenFade '0.04' $O3TerminalOther
    },
    [pscustomobject]@{
        ID='O4'; Name='Open workflow shift'; Probability=[decimal]'0.10'; TerminalRonic=$EquityHurdle
        CoreGrowth=Get-DecArray @('0.01','0.00','-0.01','0.00','0.005','0.01','0.015','0.02','0.02','0.02')
        IPGrowth=Get-DecArray @('0.02','0.01','0.00','0.005','0.01','0.015','0.02','0.02','0.02','0.02')
        SDAGrowth=Get-DecArray @('0.03','0.02','0.01','0.01','0.015','0.02','0.02','0.02','0.02','0.02')
        OpMargin=Get-DecArray @('0.27','0.25','0.23','0.21','0.19','0.19','0.19','0.19','0.19','0.19')
        DARatio=Get-DecArray @('0.068','0.064','0.060','0.056','0.052','0.049','0.046','0.044','0.042','0.04')
        CapexRatio=Get-DecArray @('0.0375','0.037','0.036','0.035','0.035','0.035','0.035','0.035','0.035','0.035')
        WCRatio=Get-DecArray @('0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005','0.005')
        OtherRatio=Get-FlatThenFade '0.015' $O4TerminalOther
    },
    [pscustomobject]@{
        ID='O5'; Name='China decoupling'; Probability=[decimal]'0.08'; TerminalRonic=[decimal]'0.22'
        CoreGrowth=Get-DecArray @('-0.02','-0.01','0.02','0.06','0.065','0.06','0.055','0.05','0.045','0.042')
        IPGrowth=Get-DecArray @('-0.03','-0.02','0.02','0.06','0.065','0.06','0.055','0.05','0.045','0.041')
        SDAGrowth=Get-DecArray @('0.01','0.00','0.02','0.07','0.07','0.065','0.06','0.055','0.05','0.045')
        OpMargin=Get-DecArray @('0.25','0.21','0.21','0.22','0.23','0.24','0.25','0.26','0.26','0.26')
        DARatio=Get-DecArray @('0.068','0.066','0.063','0.060','0.057','0.054','0.051','0.048','0.046','0.045')
        CapexRatio=Get-DecArray @('0.0375','0.0375','0.037','0.037','0.036','0.036','0.035','0.035','0.035','0.035')
        WCRatio=Get-DecArray @('0.005','0.005','0.0075','0.01','0.0125','0.015','0.015','0.015','0.015','0.015')
        OtherRatio=Get-FlatThenFade '0.015' $O5TerminalOther
    }
)

function Invoke-OutcomeModel($Outcome, [bool]$ZeroNetBorrowing, [bool]$HoldPeriod5Ratios) {
    [decimal]$core = [decimal]0
    [decimal]$ip = [decimal]0
    [decimal]$sda = [decimal]0
    [decimal]$openingIC = $script:OpeningInvestedCapital
    [decimal]$openingDebt = $script:DebtCarryingValue
    [decimal]$workingCapitalBalance = $script:OpeningWorkingCapital
    [decimal]$fixedOtherCapital = $script:OpeningFixedOtherCapital
    [object[]]$rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        $ratioIndex = if ($HoldPeriod5Ratios -and $i -ge 5) { 4 } else { $i }
        if ($i -eq 0) {
            $core = ($script:Q42026Revenue * $script:Q4StubFactor * $script:CoreMix) + ($script:BaseCore * ([decimal]1 + $Outcome.CoreGrowth[0]) * $script:Calendar2027FutureFactor)
            $ip = ($script:Q42026Revenue * $script:Q4StubFactor * $script:IPMix) + ($script:BaseIP * ([decimal]1 + $Outcome.IPGrowth[0]) * $script:Calendar2027FutureFactor)
            $sda = ($script:Q42026Revenue * $script:Q4StubFactor * $script:SDAMix) + ($script:BaseSDA * ([decimal]1 + $Outcome.SDAGrowth[0]) * $script:Calendar2027FutureFactor)
        } else {
            $growthIndex = if ($HoldPeriod5Ratios -and $i -ge 5) { 4 } else { $i }
            $core = $core * ([decimal]1 + $Outcome.CoreGrowth[$growthIndex])
            $ip = $ip * ([decimal]1 + $Outcome.IPGrowth[$growthIndex])
            $sda = $sda * ([decimal]1 + $Outcome.SDAGrowth[$growthIndex])
        }

        [decimal]$revenue = $core + $ip + $sda
        [decimal]$operatingMargin = $Outcome.OpMargin[$ratioIndex]
        [decimal]$operatingIncome = $revenue * $operatingMargin
        [decimal]$interest = $openingDebt * $script:InterestRates[$i]
        [decimal]$pretaxIncome = $operatingIncome - $interest
        [decimal]$tax = $pretaxIncome * $script:TaxRates[$ratioIndex]
        [decimal]$netIncome = $pretaxIncome - $tax
        [decimal]$da = $revenue * $Outcome.DARatio[$ratioIndex]
        [decimal]$capex = $revenue * $Outcome.CapexRatio[$ratioIndex]
        [decimal]$workingCapitalInvestment = $revenue * $Outcome.WCRatio[$ratioIndex]
        [decimal]$otherReinvestment = $revenue * $Outcome.OtherRatio[$ratioIndex]
        [decimal]$netInvestment = $capex - $da + $workingCapitalInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($ZeroNetBorrowing) { [decimal]0 } else { $script:LeverageShare * $netInvestment }
        [decimal]$ownerCash = $netIncome + $da - $capex - $workingCapitalInvestment - $otherReinvestment + $netBorrowing

        $workingCapitalBalance += $workingCapitalInvestment
        $fixedOtherCapital += ($capex - $da + $otherReinvestment)
        [decimal]$endingIC = $workingCapitalBalance + $fixedOtherCapital
        [decimal]$endingDebt = $openingDebt + $netBorrowing

        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=$script:ValuationDate.AddYears($i+1).ToString('yyyy-MM-dd')
            Core=$core; IP=$ip; SDA=$sda; Revenue=$revenue
            OperatingMargin=$operatingMargin; OperatingIncome=$operatingIncome
            OpeningDebt=$openingDebt; InterestRate=$script:InterestRates[$i]; Interest=$interest
            TaxRate=$script:TaxRates[$ratioIndex]; Tax=$tax; NetIncome=$netIncome
            DA=$da; Capex=$capex; WorkingCapitalInvestment=$workingCapitalInvestment
            OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            WorkingCapitalBalance=$workingCapitalBalance; FixedOtherCapital=$fixedOtherCapital
            EndingInvestedCapital=$endingIC; EndingDebt=$endingDebt
        }
        $openingIC = $endingIC
        $openingDebt = $endingDebt
    }

    $last = $rows[-1]
    [decimal]$terminalRevenue = $last.Revenue * ([decimal]1 + $script:TerminalGrowth)
    $terminalRatioIndex = if ($HoldPeriod5Ratios) { 4 } else { 9 }
    [decimal]$terminalMargin = $Outcome.OpMargin[$terminalRatioIndex]
    [decimal]$terminalOperatingIncome = $terminalRevenue * $terminalMargin
    [decimal]$terminalNopat = $terminalOperatingIncome * ([decimal]1 - [decimal]'0.25')
    [decimal]$period10Nopat = $last.OperatingIncome * ([decimal]1 - $last.TaxRate)
    [decimal]$terminalInterest = $last.EndingDebt * $script:InterestRates[9]
    [decimal]$terminalNetIncome = ($terminalOperatingIncome - $terminalInterest) * ([decimal]1 - [decimal]'0.25')
    [decimal]$terminalDA = $terminalRevenue * $Outcome.DARatio[$terminalRatioIndex]
    [decimal]$terminalCapex = $terminalRevenue * $Outcome.CapexRatio[$terminalRatioIndex]
    [decimal]$terminalWCInvestment = $terminalRevenue * $Outcome.WCRatio[$terminalRatioIndex]
    [decimal]$terminalOtherReinvestment = $terminalRevenue * $Outcome.OtherRatio[$terminalRatioIndex]
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWCInvestment + $terminalOtherReinvestment
    [decimal]$terminalNetBorrowing = if ($ZeroNetBorrowing) { [decimal]0 } else { $script:LeverageShare * $terminalNetInvestment }
    [decimal]$terminalOwnerCash = $terminalNetIncome + $terminalDA - $terminalCapex - $terminalWCInvestment - $terminalOtherReinvestment + $terminalNetBorrowing
    [decimal]$terminalReinvestmentRate = $terminalNetInvestment / $terminalNopat
    [decimal]$terminalImpliedRonic = $script:TerminalGrowth / $terminalReinvestmentRate
    # Period-11 investment funds period-12 growth, so the balance-sheet cross-check
    # is period-12 incremental NOPAT divided by the period-11 change in invested capital.
    [decimal]$period12Nopat = $terminalNopat * ([decimal]1 + $script:TerminalGrowth)
    [decimal]$terminalBalanceSheetRonic = ($period12Nopat - $terminalNopat) / $terminalNetInvestment
    [decimal]$period10Roic = $period10Nopat / (($rows[-2].EndingInvestedCapital + $last.EndingInvestedCapital) / [decimal]2)

    $model = [pscustomobject]@{
        ID=$Outcome.ID; Name=$Outcome.Name; Probability=$Outcome.Probability; Rows=$rows
        TerminalRevenue=$terminalRevenue; TerminalMargin=$terminalMargin
        TerminalDA=$terminalDA; TerminalCapex=$terminalCapex
        TerminalWCInvestment=$terminalWCInvestment; TerminalOtherReinvestment=$terminalOtherReinvestment
        TerminalNetInvestment=$terminalNetInvestment; TerminalNetBorrowing=$terminalNetBorrowing
        TerminalOwnerCash=$terminalOwnerCash; TerminalNopat=$terminalNopat
        TerminalReinvestmentRate=$terminalReinvestmentRate; TerminalImpliedRonic=$terminalImpliedRonic
        TerminalBalanceSheetRonic=$terminalBalanceSheetRonic; Period10Roic=$period10Roic
        ZeroNetBorrowing=$ZeroNetBorrowing; HoldPeriod5Ratios=$HoldPeriod5Ratios
    }
    $model | Add-Member -NotePropertyName Valuation -NotePropertyValue (Get-DiscountedValue $model $script:EquityHurdle)
    return $model
}

$Results = @()
foreach ($outcome in $Outcomes) {
    $central = Invoke-OutcomeModel $outcome $false $false
    $zeroBorrow = Invoke-OutcomeModel $outcome $true $false
    $holdP5 = Invoke-OutcomeModel $outcome $false $true
    $downRate = Get-DiscountedValue $central ($EquityHurdle - [decimal]'0.01')
    $upRate = Get-DiscountedValue $central ($EquityHurdle + [decimal]'0.01')
    $Results += [pscustomobject]@{
        ID=$outcome.ID; Name=$outcome.Name; Probability=$outcome.Probability
        Central=$central; ZeroBorrow=$zeroBorrow; HoldP5=$holdP5
        RateMinus100bp=$downRate; RatePlus100bp=$upRate
    }
}

# Reproducibility checks.
[decimal]$probabilitySum = [decimal]0
[decimal]$weightedValue = [decimal]0
foreach ($result in $Results) {
    $probabilitySum += $result.Probability
    $weightedValue += $result.Probability * $result.Central.Valuation.PerShare
}
if ($probabilitySum -ne [decimal]1) { throw "Probabilities do not sum to one: $probabilitySum" }
if ([math]::Abs([double](($OpeningWorkingCapital + $OpeningFixedOtherCapital) - $OpeningInvestedCapital)) -gt 0.000001) { throw 'Opening operating balance sheet does not balance.' }

"DECIMAL TEST: (1 + 2) / 3 = {0:N12}" -f (([decimal]1 + [decimal]2) / [decimal]3)
"RATE: Treasury={0:P4}; ERP={1:P4}; r={2:P4}; g={3:P4}" -f $Treasury10Y,$ImpliedERP,$EquityHurdle,$TerminalGrowth
"OPENING: IC={0:N6}; Debt={1:N6}; L={2:P8}; WC={3:N6}; Fixed/other={4:N6}" -f $OpeningInvestedCapital,$DebtCarryingValue,$LeverageShare,$OpeningWorkingCapital,$OpeningFixedOtherCapital
"HISTORICAL RETURN PROXY: TTM operating income={0:N6}; tax={1:P4}; NOPAT={2:N6}; NOPAT/ending IC={3:P6}" -f $TTMOperatingIncome,$NineMonthEffectiveTaxRate,$TTMNopat,$TTMEndingCapitalRoicProxy
"P1 TIMING: Q4 stub={0:P6}; 2027 future factor={1:P6}" -f $Q4StubFactor,$Calendar2027FutureFactor
"TERMINAL OTHER REINVESTMENT RATIOS: O1={0:P6}; O2={1:P6}; O3={2:P6}; O4={3:P6}; O5={4:P6}" -f $O1TerminalOther,$O2TerminalOther,$O3TerminalOther,$O4TerminalOther,$O5TerminalOther
""

foreach ($result in $Results) {
    "### {0} {1}" -f $result.ID,$result.Name
    "Revenue and income schedule"
    $result.Central.Rows | Select-Object Period,EndDate,@{n='Core';e={'{0:N1}' -f $_.Core}},@{n='IP';e={'{0:N1}' -f $_.IP}},@{n='SDA';e={'{0:N1}' -f $_.SDA}},@{n='Revenue';e={'{0:N1}' -f $_.Revenue}},@{n='OpMargin';e={'{0:P2}' -f $_.OperatingMargin}},@{n='OpIncome';e={'{0:N1}' -f $_.OperatingIncome}},@{n='Interest';e={'{0:N1}' -f $_.Interest}},@{n='TaxRate';e={'{0:P2}' -f $_.TaxRate}},@{n='NetIncome';e={'{0:N1}' -f $_.NetIncome}} | Format-Table -AutoSize | Out-String -Width 220
    "Owner-cash bridge schedule"
    $result.Central.Rows | Select-Object Period,EndDate,@{n='NetIncome';e={'{0:N1}' -f $_.NetIncome}},@{n='DA';e={'{0:N1}' -f $_.DA}},@{n='Capex';e={'{0:N1}' -f $_.Capex}},@{n='WCInv';e={'{0:N1}' -f $_.WorkingCapitalInvestment}},@{n='OtherReinv';e={'{0:N1}' -f $_.OtherReinvestment}},@{n='NetInvest';e={'{0:N1}' -f $_.NetInvestment}},@{n='NetBorrow';e={'{0:N1}' -f $_.NetBorrowing}},@{n='OwnerCash';e={'{0:N1}' -f $_.OwnerCash}} | Format-Table -AutoSize | Out-String -Width 220
    "Operating balance-sheet and present-value schedule"
    [decimal]$df = [decimal]1
    $balanceRows = foreach ($row in $result.Central.Rows) {
        $df *= ([decimal]1 + $EquityHurdle)
        [pscustomobject]@{
            Period=$row.Period; EndDate=$row.EndDate
            WCBalance=('{0:N1}' -f $row.WorkingCapitalBalance)
            FixedOther=('{0:N1}' -f $row.FixedOtherCapital)
            InvestedCapital=('{0:N1}' -f $row.EndingInvestedCapital)
            Debt=('{0:N1}' -f $row.EndingDebt)
            OperatingEquity=('{0:N1}' -f ($row.EndingInvestedCapital-$row.EndingDebt))
            DiscountFactor=('{0:N6}' -f $df)
            PVCash=('{0:N1}' -f ($row.OwnerCash/$df))
        }
    }
    $balanceRows | Format-Table -AutoSize | Out-String -Width 220
    "Terminal: Revenue={0:N1}; margin={1:P2}; DA={2:N1}; capex={3:N1}; WC investment={4:N1}; other reinvestment={5:N1}; net investment={6:N1}; net borrowing={7:N1}; owner cash={8:N1}; reinvestment rate={9:P4}; RONIC g/reinvestment={10:P4}; RONIC delta NOPAT/delta IC={11:P4}; P10 ROIC={12:P4}" -f $result.Central.TerminalRevenue,$result.Central.TerminalMargin,$result.Central.TerminalDA,$result.Central.TerminalCapex,$result.Central.TerminalWCInvestment,$result.Central.TerminalOtherReinvestment,$result.Central.TerminalNetInvestment,$result.Central.TerminalNetBorrowing,$result.Central.TerminalOwnerCash,$result.Central.TerminalReinvestmentRate,$result.Central.TerminalImpliedRonic,$result.Central.TerminalBalanceSheetRonic,$result.Central.Period10Roic
    "Valuation: explicit PV={0:N1}; terminal value at P10={1:N1}; terminal PV={2:N1}; excess assets={3:N1}; equity value={4:N1}; per share={5:N2}; zero-net-borrow per share={6:N2}; P5-ratios-held per share={7:N2}; r-100bp={8:N2}; r+100bp={9:N2}" -f $result.Central.Valuation.PVExplicit,$result.Central.Valuation.TerminalValue,$result.Central.Valuation.PVTerminal,$ExcessAssets,$result.Central.Valuation.EquityValue,$result.Central.Valuation.PerShare,$result.ZeroBorrow.Valuation.PerShare,$result.HoldP5.Valuation.PerShare,$result.RateMinus100bp.PerShare,$result.RatePlus100bp.PerShare
    ""
}

"OUTCOME VALUES"
$Results | ForEach-Object {
    [pscustomobject]@{
        ID=$_.ID; Name=$_.Name; Probability=('{0:P2}' -f $_.Probability)
        PerShare=('{0:N2}' -f $_.Central.Valuation.PerShare)
        Weighted=('{0:N2}' -f ($_.Probability*$_.Central.Valuation.PerShare))
    }
} | Format-Table -AutoSize | Out-String -Width 160
"Probability sum={0:N10}; probability-weighted scenario value per share={1:N6}" -f $probabilitySum,$weightedValue
