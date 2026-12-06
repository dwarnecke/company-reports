$ErrorActionPreference = 'Stop'

# Stage 03: ten-period outcome DCF for Rocket Lab. USD millions except per-share data.
# Period t ends t years after the 2026-11-11 valuation date.

[decimal]$treasury10y = 0.0498
[decimal]$impliedErp = 0.0441
[decimal]$r = $treasury10y + $impliedErp
[decimal]$g = 0.0300
[decimal]$shares = 691.848784
[decimal]$transactionSharesLow = 25.429505
[decimal]$transactionSharesHigh = 42.382509
[decimal]$transactionSharesCentral = ($transactionSharesLow + $transactionSharesHigh) / 2
[decimal]$closeOwnershipFactor = $shares / ($shares + $transactionSharesCentral)
[decimal]$operatingCash = 500.000
[decimal]$researchExcessAssetsClose = 1203.849
[decimal]$researchExcessAssetsNoClose = 4203.849
[datetime]$valuationDate = [datetime]'2026-11-11'

# Latest Rocket Lab operating balance sheet at 2026-09-30.
[decimal]$rklbOperatingCurrentAssets = 118.311 + 124.361 + 280.885 + 121.413
[decimal]$rklbOperatingCurrentLiabilities = 85.150 + 19.285 + 45.068 + 423.580 + 41.035
[decimal]$rklbOpeningNwc = $operatingCash + $rklbOperatingCurrentAssets - $rklbOperatingCurrentLiabilities
[decimal]$rklbLongOperatingAssets = 410.083 + 307.849 + 301.420 + (112.449 - 102.905) + 12.155 + 65.509 + 2.009 - 10.399 - 21.336
[decimal]$rklbOpeningInvestedCapital = $rklbOpeningNwc + $rklbLongOperatingAssets
[decimal]$rklbDebt = 1.289 + 1.716 + 14.374
[decimal]$standaloneL = $rklbDebt / $rklbOpeningInvestedCapital

# Estimate the unfiled 42-day interval from 2026-09-30 to the valuation date.
# Q4 guidance midpoint adjusted EBITDA and net interest; Q4 SBC midpoint;
# Q3 transaction-cost and capex run rates; TTM WC investment run rate.
[decimal]$elapsedFractionOfQ4 = [decimal]42 / [decimal]92
[decimal]$futureFractionOfQ4 = [decimal]50 / [decimal]92
[decimal]$futureQ4RevenueMidpoint = 280.000 * $futureFractionOfQ4
[decimal]$elapsedAdjustedEbitda = -17.000 * $elapsedFractionOfQ4
[decimal]$elapsedSbc = 18.000 * $elapsedFractionOfQ4
[decimal]$elapsedTransactionCosts = 21.340 * $elapsedFractionOfQ4
[decimal]$elapsedCapex = 31.100 * $elapsedFractionOfQ4
[decimal]$elapsedWcInvestment = ([decimal]108.018 / [decimal]365) * [decimal]42
[decimal]$elapsedDa = 21.524 * $elapsedFractionOfQ4
[decimal]$elapsedNetBorrowing = $standaloneL * ($elapsedCapex - $elapsedDa + $elapsedWcInvestment)
[decimal]$elapsedNetInterest = 45.000 * $elapsedFractionOfQ4
[decimal]$preValuationCashAdjustment = $elapsedAdjustedEbitda - $elapsedSbc - $elapsedTransactionCosts - $elapsedCapex - $elapsedWcInvestment + $elapsedNetBorrowing + $elapsedNetInterest
[decimal]$excessAssetsClose = $researchExcessAssetsClose + $preValuationCashAdjustment
[decimal]$excessAssetsNoClose = $researchExcessAssetsNoClose + $preValuationCashAdjustment

# Closing capitalization. $1.775bn retained term loan / $8.1bn transaction EV.
[decimal]$retainedIridiumDebt = 1775.000
[decimal]$transactionEnterpriseValue = 8100.000
[decimal]$closeL = $retainedIridiumDebt / $transactionEnterpriseValue
[decimal]$closeOpeningDebt = $retainedIridiumDebt + $rklbDebt
[decimal]$iridiumOperatingNwc = (118.830 + 62.514 + 27.526) - (8.830 + 83.129 + 31.037)
[decimal]$closeOpeningNwc = $rklbOpeningNwc + $iridiumOperatingNwc
[decimal]$closeOpeningInvestedCapital = $rklbOpeningInvestedCapital + $transactionEnterpriseValue
[decimal]$iridiumPartialYear = [decimal]134 / [decimal]365

function Assert-KnownCalculation {
    [decimal]$factor = 1
    1..2 | ForEach-Object { $factor = $factor * (1 + [decimal]0.10) }
    [decimal]$answer = 100 * $factor
    if ($answer -ne [decimal]121.00) { throw "Decimal test failed: $answer" }
}

function New-Scenario {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [bool]$IsClose,
        [bool]$IsDefault,
        [int]$DefaultPeriod,
        [decimal[]]$ElectronMissions,
        [decimal[]]$ElectronAsp,
        [decimal[]]$NeutronMissions,
        [decimal[]]$NeutronAsp,
        [decimal[]]$SpaceRevenue,
        [decimal[]]$NetworkSubscribers,
        [decimal[]]$NetworkArpu,
        [decimal[]]$NetworkOther,
        [decimal[]]$GrossMargin,
        [decimal[]]$EbitdaMargin,
        [decimal[]]$DaRatio,
        [decimal[]]$CapexRatio,
        [decimal[]]$WcRate,
        [decimal[]]$OtherRatio,
        [decimal[]]$TaxRate,
        [decimal[]]$InterestRate,
        [decimal]$PreviousRevenue,
        [decimal]$BorrowShare
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; IsClose=$IsClose; IsDefault=$IsDefault; DefaultPeriod=$DefaultPeriod
        ElectronMissions=$ElectronMissions; ElectronAsp=$ElectronAsp; NeutronMissions=$NeutronMissions; NeutronAsp=$NeutronAsp
        SpaceRevenue=$SpaceRevenue; NetworkSubscribers=$NetworkSubscribers; NetworkArpu=$NetworkArpu; NetworkOther=$NetworkOther
        GrossMargin=$GrossMargin; EbitdaMargin=$EbitdaMargin; DaRatio=$DaRatio; CapexRatio=$CapexRatio
        WcRate=$WcRate; OtherRatio=$OtherRatio; TaxRate=$TaxRate; InterestRate=$InterestRate
        PreviousRevenue=$PreviousRevenue; BorrowShare=$BorrowShare
        OpeningNwc=if($IsClose){$closeOpeningNwc}else{$rklbOpeningNwc}
        OpeningInvestedCapital=if($IsClose){$closeOpeningInvestedCapital}else{$rklbOpeningInvestedCapital}
        OpeningDebt=if($IsClose){$closeOpeningDebt}else{$rklbDebt}
        ExcessAssets=if($IsClose){$excessAssetsClose}else{$excessAssetsNoClose}
        OwnershipFactor=if($IsClose){$closeOwnershipFactor}else{[decimal]1}
    }
}

$scenarios = @(
    New-Scenario -Id 'O1' -Name 'Integrated network' -Probability 0.23 -IsClose $true -IsDefault $false -DefaultPeriod 0 `
      -ElectronMissions ([decimal[]]@(25,29,33,37,41,44,46,48,49,50)) -ElectronAsp ([decimal[]]@(8.9,9.1,9.3,9.5,9.7,9.9,10.1,10.3,10.5,10.7)) `
      -NeutronMissions ([decimal[]]@(0,1,3,5,8,11,15,18,20,20)) -NeutronAsp ([decimal[]]@(0,70,72,74,76,78,80,82,84,86)) `
      -SpaceRevenue ([decimal[]]@(975,1200,1450,1750,2050,2350,2600,2800,2940,3060)) `
      -NetworkSubscribers ([decimal[]]@(2.75,2.90,3.15,3.50,3.90,4.30,4.70,5.05,5.30,5.45)) -NetworkArpu ([decimal[]]@(282,286,296,310,326,344,362,380,397,407)) -NetworkOther ([decimal[]]@(240,250,270,295,320,350,380,410,435,455)) `
      -GrossMargin ([decimal[]]@(0.35,0.36,0.38,0.41,0.44,0.47,0.49,0.50,0.50,0.50)) -EbitdaMargin ([decimal[]]@(-0.02,0.06,0.14,0.21,0.27,0.31,0.34,0.35,0.355,0.36)) `
      -DaRatio ([decimal[]]@(0.12,0.12,0.11,0.10,0.09,0.085,0.08,0.08,0.08,0.08)) -CapexRatio ([decimal[]]@(0.14,0.16,0.17,0.17,0.16,0.15,0.145,0.142,0.142,0.142)) `
      -WcRate ([decimal[]]@(0.20,0.18,0.16,0.14,0.13,0.12,0.12,0.12,0.12,0.12)) -OtherRatio ([decimal[]]@(0.015,0.012,0.010,0.008,0.006,0.005,0.004,0.003,0.003,0.003)) `
      -TaxRate ([decimal[]]@(0.15,0.18,0.20,0.22,0.24,0.25,0.25,0.25,0.25,0.25)) -InterestRate ([decimal[]]@(0.035,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675)) `
      -PreviousRevenue 1400 -BorrowShare $closeL

    New-Scenario -Id 'O2' -Name 'Balanced platform' -Probability 0.35 -IsClose $true -IsDefault $false -DefaultPeriod 0 `
      -ElectronMissions ([decimal[]]@(25,28,31,34,37,40,42,44,45,46)) -ElectronAsp ([decimal[]]@(8.9,9.1,9.3,9.5,9.7,9.9,10.0,10.1,10.2,10.4)) `
      -NeutronMissions ([decimal[]]@(0,0,1,2,4,6,8,10,12,12)) -NeutronAsp ([decimal[]]@(0,0,70,72,74,76,78,80,82,84)) `
      -SpaceRevenue ([decimal[]]@(975,1140,1310,1490,1680,1860,2020,2160,2260,2340)) `
      -NetworkSubscribers ([decimal[]]@(2.75,2.85,2.98,3.12,3.28,3.45,3.62,3.78,3.93,4.05)) -NetworkArpu ([decimal[]]@(282,282,287,293,300,307,314,321,328,335)) -NetworkOther ([decimal[]]@(240,245,255,265,278,290,302,315,328,340)) `
      -GrossMargin ([decimal[]]@(0.35,0.36,0.37,0.39,0.41,0.43,0.44,0.45,0.45,0.45)) -EbitdaMargin ([decimal[]]@(-0.02,0.04,0.10,0.16,0.21,0.24,0.265,0.28,0.285,0.29)) `
      -DaRatio ([decimal[]]@(0.12,0.12,0.115,0.11,0.105,0.10,0.095,0.09,0.09,0.09)) -CapexRatio ([decimal[]]@(0.14,0.15,0.155,0.15,0.145,0.14,0.135,0.133,0.133,0.133)) `
      -WcRate ([decimal[]]@(0.18,0.17,0.16,0.15,0.14,0.13,0.12,0.12,0.12,0.12)) -OtherRatio ([decimal[]]@(0.012,0.010,0.008,0.006,0.005,0.004,0.003,0.002,0.002,0.002)) `
      -TaxRate ([decimal[]]@(0.15,0.18,0.20,0.22,0.24,0.25,0.25,0.25,0.25,0.25)) -InterestRate ([decimal[]]@(0.035,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675)) `
      -PreviousRevenue 1400 -BorrowShare $closeL

    New-Scenario -Id 'O3' -Name 'Network-led reset' -Probability 0.16 -IsClose $true -IsDefault $false -DefaultPeriod 0 `
      -ElectronMissions ([decimal[]]@(25,26,27,28,29,30,30,31,31,32)) -ElectronAsp ([decimal[]]@(8.9,9.0,9.2,9.4,9.5,9.6,9.7,9.8,9.9,10.0)) `
      -NeutronMissions ([decimal[]]@(0,0,0,0,0,0,0,0,0,0)) -NeutronAsp ([decimal[]]@(0,0,0,0,0,0,0,0,0,0)) `
      -SpaceRevenue ([decimal[]]@(975,1040,1110,1180,1250,1310,1370,1420,1470,1515)) `
      -NetworkSubscribers ([decimal[]]@(2.75,2.80,2.88,2.96,3.05,3.14,3.22,3.29,3.35,3.40)) -NetworkArpu ([decimal[]]@(282,280,284,288,293,298,303,309,315,320)) -NetworkOther ([decimal[]]@(240,245,252,260,268,276,285,294,302,310)) `
      -GrossMargin ([decimal[]]@(0.35,0.36,0.38,0.40,0.42,0.43,0.44,0.44,0.44,0.44)) -EbitdaMargin ([decimal[]]@(-0.03,0.03,0.08,0.13,0.17,0.20,0.22,0.23,0.235,0.24)) `
      -DaRatio ([decimal[]]@(0.12,0.13,0.13,0.125,0.12,0.12,0.12,0.12,0.12,0.12)) -CapexRatio ([decimal[]]@(0.13,0.11,0.10,0.10,0.105,0.12,0.13,0.14,0.145,0.15)) `
      -WcRate ([decimal[]]@(0.15,0.12,0.10,0.09,0.08,0.08,0.08,0.08,0.08,0.08)) -OtherRatio ([decimal[]]@(0.020,0.012,0.006,0.003,0.002,0.002,0.001,0.001,0.001,0.001)) `
      -TaxRate ([decimal[]]@(0.15,0.18,0.20,0.22,0.24,0.25,0.25,0.25,0.25,0.25)) -InterestRate ([decimal[]]@(0.035,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675)) `
      -PreviousRevenue 1400 -BorrowShare $closeL

    New-Scenario -Id 'O4' -Name 'Independent launcher' -Probability 0.12 -IsClose $false -IsDefault $false -DefaultPeriod 0 `
      -ElectronMissions ([decimal[]]@(25,29,33,37,41,44,47,50,52,53)) -ElectronAsp ([decimal[]]@(8.9,9.1,9.3,9.5,9.7,9.9,10.1,10.3,10.5,10.7)) `
      -NeutronMissions ([decimal[]]@(0,1,2,3,5,7,9,11,12,12)) -NeutronAsp ([decimal[]]@(0,70,72,74,76,78,80,82,82,84)) `
      -SpaceRevenue ([decimal[]]@(975,1150,1350,1550,1750,1930,2100,2220,2300,2360)) `
      -NetworkSubscribers ([decimal[]]@(0,0,0,0,0,0,0,0,0,0)) -NetworkArpu ([decimal[]]@(0,0,0,0,0,0,0,0,0,0)) -NetworkOther ([decimal[]]@(0,0,0,0,0,0,0,0,0,0)) `
      -GrossMargin ([decimal[]]@(0.35,0.36,0.38,0.41,0.44,0.46,0.47,0.48,0.48,0.48)) -EbitdaMargin ([decimal[]]@(-0.10,-0.03,0.04,0.11,0.17,0.21,0.24,0.26,0.27,0.28)) `
      -DaRatio ([decimal[]]@(0.075,0.08,0.085,0.09,0.09,0.085,0.08,0.08,0.08,0.08)) -CapexRatio ([decimal[]]@(0.14,0.18,0.20,0.19,0.17,0.15,0.135,0.125,0.123,0.123)) `
      -WcRate ([decimal[]]@(0.25,0.22,0.20,0.18,0.15,0.14,0.12,0.12,0.12,0.12)) -OtherRatio ([decimal[]]@(0.015,0.012,0.010,0.008,0.006,0.004,0.003,0.002,0.002,0.002)) `
      -TaxRate ([decimal[]]@(0,0,0,0.05,0.10,0.15,0.20,0.22,0.24,0.25)) -InterestRate ([decimal[]]@(0.06,0.06,0.06,0.06,0.06,0.06,0.06,0.06,0.06,0.06)) `
      -PreviousRevenue 881.900 -BorrowShare $standaloneL

    New-Scenario -Id 'O5' -Name 'Core retrenchment' -Probability 0.08 -IsClose $false -IsDefault $false -DefaultPeriod 0 `
      -ElectronMissions ([decimal[]]@(25,24,23,23,23,23,23,23,24,24)) -ElectronAsp ([decimal[]]@(8.9,9.0,9.2,9.4,9.5,9.6,9.7,9.8,9.9,10.0)) `
      -NeutronMissions ([decimal[]]@(0,0,0,0,0,0,0,0,0,0)) -NeutronAsp ([decimal[]]@(0,0,0,0,0,0,0,0,0,0)) `
      -SpaceRevenue ([decimal[]]@(930,900,920,950,980,1000,1020,1040,1060,1080)) `
      -NetworkSubscribers ([decimal[]]@(0,0,0,0,0,0,0,0,0,0)) -NetworkArpu ([decimal[]]@(0,0,0,0,0,0,0,0,0,0)) -NetworkOther ([decimal[]]@(0,0,0,0,0,0,0,0,0,0)) `
      -GrossMargin ([decimal[]]@(0.34,0.34,0.35,0.36,0.37,0.38,0.39,0.39,0.39,0.39)) -EbitdaMargin ([decimal[]]@(-0.12,-0.06,-0.01,0.04,0.07,0.09,0.105,0.115,0.12,0.13)) `
      -DaRatio ([decimal[]]@(0.075,0.07,0.065,0.06,0.06,0.06,0.06,0.06,0.06,0.06)) -CapexRatio ([decimal[]]@(0.12,0.08,0.07,0.065,0.065,0.07,0.072,0.073,0.074,0.075)) `
      -WcRate ([decimal[]]@(0.10,0.08,0.07,0.06,0.05,0.05,0.05,0.05,0.05,0.05)) -OtherRatio ([decimal[]]@(0.020,0.010,0.005,0.003,0.002,0.001,0.001,0.001,0.001,0.001)) `
      -TaxRate ([decimal[]]@(0,0,0,0,0.05,0.10,0.15,0.18,0.22,0.25)) -InterestRate ([decimal[]]@(0.06,0.06,0.06,0.06,0.06,0.06,0.06,0.06,0.06,0.06)) `
      -PreviousRevenue 881.900 -BorrowShare $standaloneL

    New-Scenario -Id 'O6' -Name 'Leveraged distress' -Probability 0.06 -IsClose $true -IsDefault $true -DefaultPeriod 4 `
      -ElectronMissions ([decimal[]]@(25,25,25,23)) -ElectronAsp ([decimal[]]@(8.9,9.2,9.4,9.6)) `
      -NeutronMissions ([decimal[]]@(0,0,0,0)) -NeutronAsp ([decimal[]]@(0,0,0,0)) `
      -SpaceRevenue ([decimal[]]@(975,1000,980,900)) `
      -NetworkSubscribers ([decimal[]]@(2.75,2.85,2.85,2.75)) -NetworkArpu ([decimal[]]@(282,282,278,275)) -NetworkOther ([decimal[]]@(240,245,240,230)) `
      -GrossMargin ([decimal[]]@(0.35,0.34,0.31,0.28)) -EbitdaMargin ([decimal[]]@(-0.05,-0.08,-0.12,-0.15)) `
      -DaRatio ([decimal[]]@(0.12,0.12,0.12,0.12)) -CapexRatio ([decimal[]]@(0.15,0.13,0.10,0.05)) `
      -WcRate ([decimal[]]@(0.20,0.15,0.10,0.05)) -OtherRatio ([decimal[]]@(0.020,0.020,0.015,0.010)) `
      -TaxRate ([decimal[]]@(0,0,0,0)) -InterestRate ([decimal[]]@(0.035,0.0675,0.0675,0.0675)) `
      -PreviousRevenue 1400 -BorrowShare 0
)

function Get-RevenueSeries {
    param($Scenario)
    $series = @()
    for ($i=0; $i -lt $Scenario.ElectronMissions.Count; $i++) {
        [decimal]$electron = $Scenario.ElectronMissions[$i] * $Scenario.ElectronAsp[$i]
        [decimal]$neutron = $Scenario.NeutronMissions[$i] * $Scenario.NeutronAsp[$i]
        [decimal]$network = $Scenario.NetworkSubscribers[$i] * $Scenario.NetworkArpu[$i] + $Scenario.NetworkOther[$i]
        if ($Scenario.IsClose -and $i -eq 0) { $network *= $iridiumPartialYear }
        $series += [pscustomobject]@{ Electron=$electron; Neutron=$neutron; Space=$Scenario.SpaceRevenue[$i]; Network=$network; Total=$electron+$neutron+$Scenario.SpaceRevenue[$i]+$network }
    }
    return $series
}

function Get-ValueAtRate {
    param($Rows,[decimal]$TerminalOwnerCash,[decimal]$Rate,[decimal]$TerminalGrowth,[decimal]$Excess,[decimal]$OwnershipFactor,[bool]$HasTerminal)
    [decimal]$factor = 1
    [decimal]$pv = 0
    foreach ($row in $Rows) {
        $factor *= (1 + $Rate)
        $pv += $row.OwnerCash / $factor
    }
    [decimal]$pvExplicit = $pv
    [decimal]$pvTerminal = 0
    if ($HasTerminal) {
        $pvTerminal = ($TerminalOwnerCash / ($Rate - $TerminalGrowth)) / $factor
        $pv += $pvTerminal
    }
    [decimal]$preDilutionEquity = $pv + $Excess
    [decimal]$attributable = $preDilutionEquity * $OwnershipFactor
    [decimal]$transactionShareClaim = if($preDilutionEquity -gt 0){$preDilutionEquity - $attributable}else{0}
    [decimal]$unflooredPerShare = $attributable / $shares
    [decimal]$floored = if($unflooredPerShare -lt 0){0}else{$unflooredPerShare}
    return [pscustomobject]@{ UnflooredPerShare=$unflooredPerShare; PerShare=$floored; PvExplicit=$pvExplicit; PvTerminal=$pvTerminal; PvFlows=$pv; PreDilutionEquity=$preDilutionEquity; TransactionShareClaim=$transactionShareClaim; AttributableEquity=$attributable }
}

function Invoke-ScenarioModel {
    param($Scenario,[Nullable[decimal]]$BorrowOverride=$null,[switch]$NoFade)
    $revenues = Get-RevenueSeries -Scenario $Scenario
    [int]$periodCount = $revenues.Count
    [decimal]$borrowShare = if($null -ne $BorrowOverride){$BorrowOverride.Value}else{$Scenario.BorrowShare}

    $grossMargins = [decimal[]]$Scenario.GrossMargin.Clone()
    $ebitdaMargins = [decimal[]]$Scenario.EbitdaMargin.Clone()
    $daRatios = [decimal[]]$Scenario.DaRatio.Clone()
    $capexRatios = [decimal[]]$Scenario.CapexRatio.Clone()
    $wcRates = [decimal[]]$Scenario.WcRate.Clone()
    $otherRatios = [decimal[]]$Scenario.OtherRatio.Clone()
    $taxRates = [decimal[]]$Scenario.TaxRate.Clone()
    $interestRates = [decimal[]]$Scenario.InterestRate.Clone()

    if ($NoFade -and -not $Scenario.IsDefault) {
        [decimal]$preFadeGrowth = ($revenues[5].Total / $revenues[4].Total) - 1
        for ($i=6; $i -lt 10; $i++) {
            [decimal]$total = $revenues[$i-1].Total * (1 + $preFadeGrowth)
            $revenues[$i] = [pscustomobject]@{Electron=0;Neutron=0;Space=$total;Network=0;Total=$total}
            $grossMargins[$i]=$grossMargins[5]; $ebitdaMargins[$i]=$ebitdaMargins[5]; $daRatios[$i]=$daRatios[5]
            $capexRatios[$i]=$capexRatios[5]; $wcRates[$i]=$wcRates[5]; $otherRatios[$i]=$otherRatios[5]
            $taxRates[$i]=$taxRates[5]; $interestRates[$i]=$interestRates[5]
        }
    }

    [decimal]$openingDebt = $Scenario.OpeningDebt
    [decimal]$openingNwc = $Scenario.OpeningNwc
    [decimal]$openingLongAssets = $Scenario.OpeningInvestedCapital - $Scenario.OpeningNwc
    [decimal]$previousRevenue = $Scenario.PreviousRevenue
    [decimal]$discountFactor = 1
    [decimal]$pvOwnerCash = 0
    $rows = @()

    for ($i=0; $i -lt $periodCount; $i++) {
        [int]$period = $i + 1
        [decimal]$revenue = $revenues[$i].Total
        [decimal]$grossProfit = $revenue * $grossMargins[$i]
        [decimal]$ebitda = $revenue * $ebitdaMargins[$i]
        [decimal]$cashOpexExDa = $grossProfit - $ebitda
        [decimal]$da = $revenue * $daRatios[$i]
        [decimal]$ebit = $ebitda - $da
        [decimal]$interest = $openingDebt * $interestRates[$i]
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = if($pretax -gt 0){$pretax * $taxRates[$i]}else{0}
        [decimal]$netIncome = $pretax - $tax
        [decimal]$capex = $revenue * $capexRatios[$i]
        [decimal]$wcInvestment = ($revenue - $previousRevenue) * $wcRates[$i]
        [decimal]$otherReinvestment = $revenue * $otherRatios[$i]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $borrowShare * $netInvestment
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$endingDebt = [math]::Max([double]0,[double]($openingDebt + $netBorrowing))
        [decimal]$endingNwc = $openingNwc + $wcInvestment
        [decimal]$endingLongAssets = $openingLongAssets + $capex - $da + $otherReinvestment
        [decimal]$investedCapital = $endingNwc + $endingLongAssets
        [decimal]$ownerCapital = $investedCapital - $endingDebt
        $discountFactor *= (1 + $r)
        [decimal]$pv = $ownerCash / $discountFactor
        $pvOwnerCash += $pv
        $rows += [pscustomobject]@{
            Period=$period; EndDate=$valuationDate.AddYears($period).ToString('yyyy-MM-dd')
            ElectronRevenue=$revenues[$i].Electron; NeutronRevenue=$revenues[$i].Neutron; SpaceRevenue=$revenues[$i].Space; NetworkRevenue=$revenues[$i].Network
            Revenue=$revenue; Growth=if($i -eq 0){($revenue/$previousRevenue)-1}else{($revenue/$rows[$i-1].Revenue)-1}
            GrossProfit=$grossProfit; CashOpexExDa=$cashOpexExDa; Ebitda=$ebitda; DA=$da; EBIT=$ebit; Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome
            Capex=$capex; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            OpeningDebt=$openingDebt; EndingDebt=$endingDebt; EndingNwc=$endingNwc; EndingLongAssets=$endingLongAssets; InvestedCapital=$investedCapital; OwnerCapital=$ownerCapital; PV=$pv
        }
        $openingDebt=$endingDebt; $openingNwc=$endingNwc; $openingLongAssets=$endingLongAssets; $previousRevenue=$revenue
    }

    [bool]$hasTerminal = -not $Scenario.IsDefault
    [decimal]$terminalOwnerCash = 0
    [decimal]$terminalRevenue = 0
    [decimal]$terminalNopat = 0
    [decimal]$terminalNetInvestment = 0
    [decimal]$terminalReinvestmentRate = 0
    [decimal]$terminalRonic = 0
    [decimal]$balanceSheetRonic = 0
    [decimal]$terminalDa = 0; [decimal]$terminalCapex=0; [decimal]$terminalWc=0; [decimal]$terminalOther=0
    if ($hasTerminal) {
        [int]$j = $periodCount - 1
        [decimal]$terminalRevenue = $rows[$j].Revenue * (1 + $g)
        [decimal]$terminalEbitda = $terminalRevenue * $ebitdaMargins[$j]
        [decimal]$terminalDa = $terminalRevenue * $daRatios[$j]
        [decimal]$terminalEbit = $terminalEbitda - $terminalDa
        [decimal]$terminalInterest = $rows[$j].EndingDebt * $interestRates[$j]
        [decimal]$terminalPretax = $terminalEbit - $terminalInterest
        [decimal]$terminalTax = if($terminalPretax -gt 0){$terminalPretax * [decimal]0.25}else{0}
        [decimal]$terminalNi = $terminalPretax - $terminalTax
        [decimal]$terminalCapex = $terminalRevenue * $capexRatios[$j]
        [decimal]$terminalWc = ($terminalRevenue - $rows[$j].Revenue) * $wcRates[$j]
        [decimal]$terminalOther = $terminalRevenue * $otherRatios[$j]
        [decimal]$terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWc + $terminalOther
        [decimal]$terminalBorrowing = $borrowShare * $terminalNetInvestment
        [decimal]$terminalOwnerCash = $terminalNi + $terminalDa - $terminalCapex - $terminalWc - $terminalOther + $terminalBorrowing
        [decimal]$terminalNopat = $terminalEbit * (1 - [decimal]0.25)
        $terminalReinvestmentRate = $terminalNetInvestment / $terminalNopat
        $terminalRonic = $g / $terminalReinvestmentRate
        [decimal]$year10Nopat = $rows[$j].EBIT * (1 - [decimal]0.25)
        [decimal]$deltaNopat = $terminalNopat - $year10Nopat
        [decimal]$deltaIc = $terminalNetInvestment
        $balanceSheetRonic = $deltaNopat / $deltaIc
    }

    $value = Get-ValueAtRate -Rows $rows -TerminalOwnerCash $terminalOwnerCash -Rate $r -TerminalGrowth $g -Excess $Scenario.ExcessAssets -OwnershipFactor $Scenario.OwnershipFactor -HasTerminal $hasTerminal
    $lowRate = Get-ValueAtRate -Rows $rows -TerminalOwnerCash $terminalOwnerCash -Rate ($r-[decimal]0.01) -TerminalGrowth $g -Excess $Scenario.ExcessAssets -OwnershipFactor $Scenario.OwnershipFactor -HasTerminal $hasTerminal
    $highRate = Get-ValueAtRate -Rows $rows -TerminalOwnerCash $terminalOwnerCash -Rate ($r+[decimal]0.01) -TerminalGrowth $g -Excess $Scenario.ExcessAssets -OwnershipFactor $Scenario.OwnershipFactor -HasTerminal $hasTerminal
    return [pscustomobject]@{
        Scenario=$Scenario; Rows=$rows; BorrowShare=$borrowShare; TerminalRevenue=$terminalRevenue; TerminalDA=$terminalDa; TerminalCapex=$terminalCapex; TerminalWC=$terminalWc; TerminalOther=$terminalOther
        TerminalOwnerCash=$terminalOwnerCash; TerminalNopat=$terminalNopat; TerminalNetInvestment=$terminalNetInvestment; TerminalReinvestmentRate=$terminalReinvestmentRate; TerminalRonic=$terminalRonic; BalanceSheetRonic=$balanceSheetRonic
        Value=$value; LowRate=$lowRate; HighRate=$highRate; HasTerminal=$hasTerminal
    }
}

Assert-KnownCalculation
if ($r -ne [decimal]0.0939) { throw "Rate addition failed: $r" }
[decimal]$probabilitySum = 0
foreach($scenario in $scenarios){$probabilitySum += $scenario.Probability}
if($probabilitySum -ne [decimal]1){throw "Probability sum failed: $probabilitySum"}

$results = @()
foreach($scenario in $scenarios){
    $central = Invoke-ScenarioModel -Scenario $scenario
    $zeroBorrow = Invoke-ScenarioModel -Scenario $scenario -BorrowOverride ([decimal]0)
    $noFade = if($scenario.IsDefault){$null}else{Invoke-ScenarioModel -Scenario $scenario -NoFade}
    $results += [pscustomobject]@{Scenario=$scenario;Central=$central;ZeroBorrow=$zeroBorrow;NoFade=$noFade}
}

Write-Output "CONSTANTS"
Write-Output ("Treasury={0:P4}; ERP={1:P4}; r={2:P4}; g={3:P2}; shares={4:F6}m; txn shares central={5:F6}m; close ownership={6:P4}" -f $treasury10y,$impliedErp,$r,$g,$shares,$transactionSharesCentral,$closeOwnershipFactor)
Write-Output ("Opening IC standalone={0:F3}; debt={1:F3}; L={2:P6}; opening IC close={3:F3}; close debt={4:F3}; close L={5:P6}" -f $rklbOpeningInvestedCapital,$rklbDebt,$standaloneL,$closeOpeningInvestedCapital,$closeOpeningDebt,$closeL)
Write-Output ("Excess assets close={0:F3}; no-close={1:F3}; probability sum={2:F9}" -f $excessAssetsClose,$excessAssetsNoClose,$probabilitySum)
Write-Output ("Unfiled 2026-10-01 to 2026-11-11 date-zero cash adjustment={0:F3}" -f $preValuationCashAdjustment)
Write-Output ("Period-1 remaining Q4 midpoint revenue: 280 x 50/92={0:F3}; O1/O2/O3/O4/O6 next-2027 standalone component={1:F3}; O5={2:F3}" -f $futureQ4RevenueMidpoint,([decimal]1197.5-$futureQ4RevenueMidpoint),([decimal]1152.5-$futureQ4RevenueMidpoint))

[decimal]$weightedValue=0
[decimal]$weightedZeroBorrow=0
[decimal]$weightedLowRate=0
[decimal]$weightedHighRate=0
foreach($bundle in $results){
    $s=$bundle.Scenario; $m=$bundle.Central
    Write-Output ""
    Write-Output ("{0} {1}; probability={2:P2}; value={3:F4}; unfloored={4:F4}; zero-borrow={5:F4}; r-100bp={6:F4}; r+100bp={7:F4}; no-fade={8}" -f $s.Id,$s.Name,$s.Probability,$m.Value.PerShare,$m.Value.UnflooredPerShare,$bundle.ZeroBorrow.Value.PerShare,$m.LowRate.PerShare,$m.HighRate.PerShare,$(if($null -eq $bundle.NoFade){'N/A'}else{$bundle.NoFade.Value.PerShare.ToString('F4')}))
    $weightedValue += $s.Probability * $m.Value.PerShare
    $weightedZeroBorrow += $s.Probability * $bundle.ZeroBorrow.Value.PerShare
    $weightedLowRate += $s.Probability * $m.LowRate.PerShare
    $weightedHighRate += $s.Probability * $m.HighRate.PerShare
    Write-Output ("Value bridge: explicit PV={0:F1}; terminal PV={1:F1}; excess={2:F1}; pre-dilution={3:F1}; txn-share claim={4:F1}; current-holder equity={5:F1}" -f $m.Value.PvExplicit,$m.Value.PvTerminal,$s.ExcessAssets,$m.Value.PreDilutionEquity,$m.Value.TransactionShareClaim,$m.Value.AttributableEquity)
    Write-Output "Period|End|Electron|Neutron|Space|Network|Revenue|Growth|GP|OpExExDA|EBITDA|D&A|EBIT|Interest|Tax|NI|Capex|WC|Other|NetBorrow|OwnerCash|DebtEnd|NWCend|LongAssets|IC|OwnerCapital|PV"
    foreach($row in $m.Rows){
        Write-Output ("{0}|{1}|{2:F1}|{3:F1}|{4:F1}|{5:F1}|{6:F1}|{7:P1}|{8:F1}|{9:F1}|{10:F1}|{11:F1}|{12:F1}|{13:F1}|{14:F1}|{15:F1}|{16:F1}|{17:F1}|{18:F1}|{19:F1}|{20:F1}|{21:F1}|{22:F1}|{23:F1}|{24:F1}|{25:F1}|{26:F1}" -f $row.Period,$row.EndDate,$row.ElectronRevenue,$row.NeutronRevenue,$row.SpaceRevenue,$row.NetworkRevenue,$row.Revenue,$row.Growth,$row.GrossProfit,$row.CashOpexExDa,$row.Ebitda,$row.DA,$row.EBIT,$row.Interest,$row.Tax,$row.NetIncome,$row.Capex,$row.WCInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCash,$row.EndingDebt,$row.EndingNwc,$row.EndingLongAssets,$row.InvestedCapital,$row.OwnerCapital,$row.PV)
    }
    if($m.HasTerminal){
        Write-Output ("Terminal11: revenue={0:F1}; D&A={1:F1}; capex={2:F1}; WC={3:F1}; other={4:F1}; owner cash={5:F1}; net investment={6:F1}; reinvest rate={7:P2}; RONIC={8:P2}; BS RONIC={9:P2}" -f $m.TerminalRevenue,$m.TerminalDA,$m.TerminalCapex,$m.TerminalWC,$m.TerminalOther,$m.TerminalOwnerCash,$m.TerminalNetInvestment,$m.TerminalReinvestmentRate,$m.TerminalRonic,$m.BalanceSheetRonic)
    } else {
        Write-Output "Default mechanism: event after period 4; common recovery judgment=0; no terminal value."
    }
}
Write-Output ""
Write-Output ("Probability-weighted scenario value per share={0:F4}" -f $weightedValue)
Write-Output ("Probability-weighted zero-borrow={0:F4}; r-100bp={1:F4}; r+100bp={2:F4}" -f $weightedZeroBorrow,$weightedLowRate,$weightedHighRate)
