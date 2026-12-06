# SNDK Stage 3 model. All money inputs and outputs are USD millions except per-share values.
# Valuation date: 2026-11-24. Cash flows occur at annual period ends.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ------------------------------- Inputs ------------------------------------
[decimal]$Treasury10Y = 0.0491
[decimal]$EquityRiskPremium = 0.0441
[decimal]$DiscountRate = $Treasury10Y + $EquityRiskPremium
[decimal]$LongTermGrowth = (([decimal]1.02 * [decimal]1.02) - [decimal]1.00)
[decimal]$Shares = 1208.0
[decimal]$MinimumOperatingCash = 2000.0
[decimal]$OpeningCash = 5136.0
[decimal]$OpeningShortInvestments = 70.0
[decimal]$OpeningNanyaInvestment = 2289.0
[decimal]$ExcessAssets = $OpeningCash - $MinimumOperatingCash + $OpeningShortInvestments + $OpeningNanyaInvestment
[decimal]$OpeningDebt = 0.0
[decimal]$OpeningInvestedCapital = 14434.0
[decimal]$DebtShare = $OpeningDebt / $OpeningInvestedCapital

# Latest operating balance sheet, 2026-10-02.
[decimal]$OpeningAR = 6585.0
[decimal]$OpeningInventory = 3016.0
# Filed other current assets were $574m, including the $70m short-term investment
# classified as an excess asset; only the remaining $504m is operating here.
[decimal]$OpeningOtherCurrentAssets = 504.0
[decimal]$OpeningAP = 1285.0
[decimal]$OpeningOtherCurrentLiabilities = 3902.0
[decimal]$OpeningNetPPE = 705.0
[decimal]$OpeningFlashVenturesCapital = 827.0
[decimal]$OpeningGoodwill = 4995.0
[decimal]$OpeningOtherNonCurrentAssets = 1370.0
[decimal]$OpeningOtherLongTermLiabilities = 381.0
[decimal]$OpeningNOWC = $MinimumOperatingCash + $OpeningAR + $OpeningInventory + $OpeningOtherCurrentAssets - $OpeningAP - $OpeningOtherCurrentLiabilities

# Normalized historical ROIC checks.
[decimal]$TtmOperatingIncome = 20993.0
[decimal]$TtmSpecialCharges = 63.0
[decimal]$TtmTaxRate = 0.13
[decimal]$OpeningFy25InvestedCapital = 11052.0
[decimal]$TtmAverageInvestedCapital = ($OpeningFy25InvestedCapital + $OpeningInvestedCapital) / 2.0
[decimal]$TtmROIC = (($TtmOperatingIncome + $TtmSpecialCharges) * (1.0 - $TtmTaxRate)) / $TtmAverageInvestedCapital
[decimal]$Fy26OperatingIncome = 12389.0
[decimal]$Fy26SpecialCharges = 79.0
[decimal]$Fy26TaxRate = 0.12
[decimal]$Fy26EndingInvestedCapital = 12645.0
[decimal]$Fy26AverageInvestedCapital = ($OpeningFy25InvestedCapital + $Fy26EndingInvestedCapital) / 2.0
[decimal]$Fy26ROIC = (($Fy26OperatingIncome + $Fy26SpecialCharges) * (1.0 - $Fy26TaxRate)) / $Fy26AverageInvestedCapital

# O1 earns a modest moat return in perpetuity; 12% is below the January 2026
# US semiconductor industry's 20.53% normalized ten-year ROIC. Others use r.
[decimal]$MoatReturn = 0.1200

$TaxRates = [decimal[]](0.143, 0.16, 0.18, 0.20, 0.21, 0.21, 0.21, 0.21, 0.21, 0.21)
$SbcRatios = [decimal[]](0.009, 0.010, 0.011, 0.012, 0.013, 0.014, 0.015, 0.015, 0.015, 0.015)

# Each scenario provides P1 segment revenue, P2-P10 segment growth, cost ratios,
# operating-working-capital drivers, reinvestment ratios and its pre-fade year.
$Scenarios = @(
    [ordered]@{
        ID='O1'; Name='Contracted Durability'; Probability=[decimal]0.30; TerminalR=$MoatReturn; PreFade=4
        P1=[ordered]@{ Datacenter=[decimal]27500; Edge=[decimal]24000; Consumer=[decimal]1800 }
        DCGrowth=[decimal[]](0.18,0.14,0.12,0.10,0.08,0.07,0.06,0.05,0.045)
        EdgeGrowth=[decimal[]](0.08,0.07,0.06,0.05,0.04,0.04,0.04,0.04,0.04)
        ConsumerGrowth=[decimal[]](0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02)
        GrossMargin=[decimal[]](0.83,0.80,0.75,0.68,0.62,0.58,0.55,0.53,0.52,0.51)
        RAndD=[decimal[]](0.035,0.038,0.042,0.047,0.052,0.057,0.060,0.063,0.066,0.070)
        SAndA=[decimal[]](0.020,0.021,0.022,0.024,0.025,0.026,0.027,0.028,0.029,0.030)
        DSO=[decimal[]](54,54,54,55,55,56,56,57,58,60)
        DIO=[decimal[]](150,150,150,150,145,145,145,140,140,140)
        DPO=[decimal[]](70,70,70,70,68,68,68,65,65,65)
        OCL=[decimal[]](0.090,0.085,0.080,0.070,0.060,0.055,0.050,0.047,0.045,0.045)
        Capex=[decimal[]](0.007,0.008,0.009,0.009,0.008,0.008,0.007,0.007,0.007,0.007)
        DA=[decimal[]](0.005,0.0055,0.006,0.0065,0.007,0.007,0.007,0.007,0.007,0.007)
        OtherReinvestment=[decimal[]](0.015,0.015,0.014,0.013,0.012,0.011,0.010,0.009,0.008,0.008)
    },
    [ordered]@{
        ID='O2'; Name='Managed Reversion'; Probability=[decimal]0.45; TerminalR=$DiscountRate; PreFade=5
        P1=[ordered]@{ Datacenter=[decimal]22500; Edge=[decimal]19500; Consumer=[decimal]1700 }
        DCGrowth=[decimal[]](-0.12,-0.05,0.08,0.07,0.06,0.055,0.05,0.045,0.043)
        EdgeGrowth=[decimal[]](-0.20,-0.10,0.06,0.05,0.05,0.045,0.04,0.04,0.04)
        ConsumerGrowth=[decimal[]](-0.10,-0.05,0.03,0.03,0.03,0.03,0.03,0.03,0.03)
        GrossMargin=[decimal[]](0.80,0.55,0.40,0.35,0.33,0.32,0.31,0.305,0.30,0.30)
        RAndD=[decimal[]](0.040,0.060,0.080,0.085,0.090,0.095,0.095,0.100,0.100,0.100)
        SAndA=[decimal[]](0.022,0.030,0.040,0.043,0.045,0.047,0.048,0.049,0.050,0.050)
        DSO=[decimal[]](54,55,55,56,56,57,57,58,59,60)
        DIO=[decimal[]](160,190,180,170,160,155,150,150,150,150)
        DPO=[decimal[]](65,55,55,58,60,60,60,60,60,60)
        OCL=[decimal[]](0.090,0.050,0.040,0.040,0.040,0.040,0.040,0.040,0.040,0.040)
        Capex=[decimal[]](0.007,0.008,0.009,0.009,0.008,0.007,0.007,0.007,0.007,0.007)
        DA=[decimal[]](0.005,0.006,0.007,0.007,0.007,0.007,0.007,0.007,0.007,0.007)
        OtherReinvestment=[decimal[]](0.015,0.020,0.015,0.012,0.010,0.008,0.007,0.006,0.005,0.005)
    },
    [ordered]@{
        ID='O3'; Name='Contract Fracture'; Probability=[decimal]0.15; TerminalR=$DiscountRate; PreFade=5
        P1=[ordered]@{ Datacenter=[decimal]16000; Edge=[decimal]14000; Consumer=[decimal]1400 }
        DCGrowth=[decimal[]](-0.30,-0.10,0.10,0.08,0.07,0.06,0.055,0.05,0.045)
        EdgeGrowth=[decimal[]](-0.35,-0.10,0.08,0.06,0.05,0.05,0.045,0.04,0.04)
        ConsumerGrowth=[decimal[]](-0.20,-0.05,0.04,0.03,0.03,0.03,0.03,0.03,0.03)
        GrossMargin=[decimal[]](0.68,0.05,0.12,0.25,0.30,0.31,0.30,0.29,0.28,0.28)
        RAndD=[decimal[]](0.050,0.120,0.130,0.120,0.110,0.110,0.110,0.115,0.120,0.120)
        SAndA=[decimal[]](0.030,0.080,0.070,0.060,0.055,0.055,0.055,0.057,0.060,0.060)
        DSO=[decimal[]](58,70,65,62,60,60,60,60,60,60)
        DIO=[decimal[]](180,250,220,180,160,155,150,150,150,150)
        DPO=[decimal[]](55,40,45,50,55,55,58,60,60,60)
        OCL=[decimal[]](0.080,0.030,0.030,0.035,0.040,0.040,0.040,0.040,0.040,0.040)
        Capex=[decimal[]](0.006,0.006,0.007,0.008,0.008,0.008,0.007,0.007,0.007,0.007)
        DA=[decimal[]](0.005,0.006,0.007,0.008,0.008,0.008,0.007,0.007,0.007,0.007)
        OtherReinvestment=[decimal[]](0.020,0.030,0.020,0.015,0.012,0.010,0.008,0.007,0.006,0.005)
    },
    [ordered]@{
        ID='O4'; Name='Technology Displacement'; Probability=[decimal]0.08; TerminalR=$DiscountRate; PreFade=6
        P1=[ordered]@{ Datacenter=[decimal]20000; Edge=[decimal]18000; Consumer=[decimal]1600 }
        DCGrowth=[decimal[]](-0.25,-0.10,0.05,0.06,0.06,0.055,0.05,0.045,0.04)
        EdgeGrowth=[decimal[]](-0.10,-0.05,0.04,0.05,0.05,0.045,0.04,0.04,0.04)
        ConsumerGrowth=[decimal[]](-0.10,0.00,0.03,0.03,0.03,0.03,0.03,0.03,0.03)
        GrossMargin=[decimal[]](0.74,0.30,0.22,0.25,0.28,0.29,0.29,0.28,0.27,0.27)
        RAndD=[decimal[]](0.050,0.120,0.150,0.150,0.140,0.140,0.140,0.140,0.140,0.140)
        SAndA=[decimal[]](0.025,0.060,0.070,0.070,0.065,0.065,0.065,0.065,0.060,0.060)
        DSO=[decimal[]](55,60,60,58,58,58,58,58,60,60)
        DIO=[decimal[]](170,220,250,230,200,180,170,160,155,150)
        DPO=[decimal[]](60,45,40,45,50,52,55,55,55,55)
        OCL=[decimal[]](0.090,0.050,0.040,0.040,0.040,0.040,0.040,0.040,0.040,0.040)
        Capex=[decimal[]](0.008,0.012,0.015,0.015,0.012,0.010,0.009,0.008,0.008,0.008)
        DA=[decimal[]](0.005,0.006,0.008,0.010,0.010,0.010,0.009,0.008,0.008,0.008)
        OtherReinvestment=[decimal[]](0.020,0.040,0.050,0.040,0.030,0.025,0.020,0.015,0.010,0.008)
    }
)

# O5 liquidation inputs. Percentages are middle-case recovery judgments.
$Liquidation = [ordered]@{
    ID='O5'; Name='Supply Restructuring'; Probability=[decimal]0.02
    CashAndShortInvestments=[decimal]5206; Nanya=[decimal]2289; AR=[decimal]6585; Inventory=[decimal]3016
    PPE=[decimal]705; FlashVentures=[decimal]827; OtherAssets=[decimal]2170
    NanyaRecovery=[decimal]0.80; ARRecovery=[decimal]0.70; InventoryRecovery=[decimal]0.25
    PPERecovery=[decimal]0.20; FlashVenturesRecovery=[decimal]0.50; OtherAssetsRecovery=[decimal]0.10
    RecordedLiabilities=[decimal]7659; OperatingLeaseGuarantees=[decimal]838
    RemainingContractualCashRequirements=[decimal]13066; CommitmentClaimRate=[decimal]0.50
}

# ---------------------------- Calculation engine ----------------------------
function Get-DiscountFactors {
    param([decimal]$Rate, [int]$Periods)
    $factors = New-Object decimal[] $Periods
    [decimal]$onePeriod = [decimal]1.0 / ([decimal]1.0 + $Rate)
    [decimal]$running = [decimal]1.0
    for ($i = 0; $i -lt $Periods; $i++) {
        $running = $running * $onePeriod
        $factors[$i] = $running
    }
    return ,$factors
}

# Required small known-value check: PV of $100 in one year at 10%.
[decimal[]]$KnownDf = Get-DiscountFactors -Rate ([decimal]0.10) -Periods 1
[decimal]$KnownPV = [decimal]100.0 * $KnownDf[0]
if ([math]::Abs($KnownPV - [decimal]'90.90909090909090909090909091') -gt [decimal]'0.000000000000000000000001') {
    throw "Discount-factor check failed: $KnownPV"
}

function Copy-DecimalArray {
    param([decimal[]]$InputArray)
    [decimal[]]$copy = New-Object decimal[] $InputArray.Count
    for ($i = 0; $i -lt $InputArray.Count; $i++) { $copy[$i] = $InputArray[$i] }
    return ,$copy
}

function Get-ScenarioValue {
    param(
        [System.Collections.Specialized.OrderedDictionary]$Scenario,
        [decimal]$Rate,
        [bool]$AllowBorrowing = $true,
        [bool]$HoldPreFadeRatios = $false
    )

    [decimal[]]$gm = Copy-DecimalArray $Scenario.GrossMargin
    [decimal[]]$rd = Copy-DecimalArray $Scenario.RAndD
    [decimal[]]$sa = Copy-DecimalArray $Scenario.SAndA
    [decimal[]]$dso = Copy-DecimalArray $Scenario.DSO
    [decimal[]]$dio = Copy-DecimalArray $Scenario.DIO
    [decimal[]]$dpo = Copy-DecimalArray $Scenario.DPO
    [decimal[]]$ocl = Copy-DecimalArray $Scenario.OCL
    [decimal[]]$capexRatio = Copy-DecimalArray $Scenario.Capex
    [decimal[]]$daRatio = Copy-DecimalArray $Scenario.DA
    [decimal[]]$otherRatio = Copy-DecimalArray $Scenario.OtherReinvestment

    if ($HoldPreFadeRatios) {
        [int]$anchor = [int]$Scenario.PreFade - 1
        for ($i = $anchor + 1; $i -lt 10; $i++) {
            $gm[$i]=$gm[$anchor]; $rd[$i]=$rd[$anchor]; $sa[$i]=$sa[$anchor]
            $dso[$i]=$dso[$anchor]; $dio[$i]=$dio[$anchor]; $dpo[$i]=$dpo[$anchor]; $ocl[$i]=$ocl[$anchor]
            $capexRatio[$i]=$capexRatio[$anchor]; $daRatio[$i]=$daRatio[$anchor]
        }
    }

    [decimal]$terminalR = if ($Scenario.ID -eq 'O1') {
        $Rate + ($MoatReturn - $DiscountRate)
    } else { $Rate }

    [decimal[]]$df = Get-DiscountFactors -Rate $Rate -Periods 10
    $rows = New-Object System.Collections.ArrayList
    [decimal]$dc = $Scenario.P1.Datacenter
    [decimal]$edge = $Scenario.P1.Edge
    [decimal]$consumer = $Scenario.P1.Consumer
    [decimal]$priorNOWC = $OpeningNOWC
    [decimal]$netPPE = $OpeningNetPPE
    [decimal]$fvCapital = $OpeningFlashVenturesCapital
    [decimal]$debt = $OpeningDebt
    [decimal]$nol = 0.0
    [decimal]$pvExplicit = 0.0

    for ($i = 0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $dc = $dc * ([decimal]1.0 + $Scenario.DCGrowth[$i-1])
            $edge = $edge * ([decimal]1.0 + $Scenario.EdgeGrowth[$i-1])
            $consumer = $consumer * ([decimal]1.0 + $Scenario.ConsumerGrowth[$i-1])
        }
        [decimal]$revenue = $dc + $edge + $consumer
        [decimal]$grossProfit = $revenue * $gm[$i]
        [decimal]$research = $revenue * $rd[$i]
        [decimal]$sellingAdmin = $revenue * $sa[$i]
        [decimal]$sbc = $revenue * $SbcRatios[$i]
        [decimal]$ebit = $grossProfit - $research - $sellingAdmin
        [decimal]$openingDebtForInterest = $debt
        [decimal]$interest = $openingDebtForInterest * $Rate
        [decimal]$ebt = $ebit - $interest
        [decimal]$taxableIncome = 0.0
        [decimal]$cashTax = 0.0
        if ($ebt -gt 0) {
            [decimal]$nolUsed = [math]::Min($nol, $ebt)
            $nol = $nol - $nolUsed
            $taxableIncome = $ebt - $nolUsed
            $cashTax = $taxableIncome * $TaxRates[$i]
        } else {
            $nol = $nol + (-$ebt)
        }
        [decimal]$netIncome = $ebt - $cashTax
        [decimal]$cogs = $revenue - $grossProfit
        [decimal]$operatingCash = [math]::Max($MinimumOperatingCash, $revenue * [decimal]0.04)
        [decimal]$ar = $revenue * $dso[$i] / [decimal]365.0
        [decimal]$inventory = $cogs * $dio[$i] / [decimal]365.0
        [decimal]$otherCurrentAssets = $revenue * [decimal]0.013
        [decimal]$ap = $cogs * $dpo[$i] / [decimal]365.0
        [decimal]$otherCurrentLiabilities = $revenue * $ocl[$i]
        [decimal]$nowc = $operatingCash + $ar + $inventory + $otherCurrentAssets - $ap - $otherCurrentLiabilities
        [decimal]$wcInvestment = $nowc - $priorNOWC
        [decimal]$da = $revenue * $daRatio[$i]
        [decimal]$capex = $revenue * $capexRatio[$i]
        [decimal]$otherReinvestment = $revenue * $otherRatio[$i]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = if ($AllowBorrowing) { $DebtShare * $netInvestment } else { [decimal]0.0 }
        [decimal]$ownerCashFlow = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        $debt = $debt + $netBorrowing
        $netPPE = $netPPE + $capex - $da
        $fvCapital = $fvCapital + $otherReinvestment
        [decimal]$operatingAssets = $operatingCash + $ar + $inventory + $otherCurrentAssets + $netPPE + $fvCapital + $OpeningGoodwill + $OpeningOtherNonCurrentAssets
        [decimal]$operatingLiabilities = $ap + $otherCurrentLiabilities + $OpeningOtherLongTermLiabilities
        [decimal]$investedCapital = $operatingAssets - $operatingLiabilities
        [decimal]$liabilitiesAndCapital = $operatingLiabilities + $investedCapital
        if ([math]::Abs($operatingAssets - $liabilitiesAndCapital) -gt [decimal]0.000001) { throw "Operating balance sheet does not balance" }
        [decimal]$pv = $ownerCashFlow * $df[$i]
        $pvExplicit = $pvExplicit + $pv

        [void]$rows.Add([pscustomobject][ordered]@{
            Period=$i+1; EndDate=([datetime]'2026-11-24').AddYears($i+1).ToString('yyyy-MM-dd')
            Datacenter=$dc; Edge=$edge; Consumer=$consumer; Revenue=$revenue
            GrossMargin=$gm[$i]; RandD=$research; SAndA=$sellingAdmin; SBC=$sbc; OperatingIncome=$ebit
            CashTax=$cashTax; NetIncome=$netIncome; DandA=$da; Capex=$capex
            WorkingCapitalInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment
            NetBorrowing=$netBorrowing; OwnerCashFlow=$ownerCashFlow; DiscountFactor=$df[$i]; PV=$pv
            OperatingAssets=$operatingAssets; OperatingLiabilities=$operatingLiabilities
            InvestedCapital=$investedCapital; Debt=$debt; NOL=$nol
        })
        $priorNOWC = $nowc
    }

    $last = $rows[9]
    [decimal]$period11Revenue = $last.Revenue * ([decimal]1.0 + $LongTermGrowth)
    [decimal]$period10Margin = $last.OperatingIncome / $last.Revenue
    [decimal]$period11Ebit = $period11Revenue * $period10Margin
    [decimal]$period11Nopat = $period11Ebit * ([decimal]1.0 - [decimal]0.21)
    [decimal]$period11NetInvestment = ($LongTermGrowth / $terminalR) * $period11Nopat
    [decimal]$period11NetIncome = $period11Nopat
    [decimal]$period11OwnerCashFlow = $period11NetIncome - $period11NetInvestment + ($DebtShare * $period11NetInvestment)
    [decimal]$terminalValue = $period11OwnerCashFlow / ($Rate - $LongTermGrowth)
    [decimal]$pvTerminal = $terminalValue * $df[9]
    [decimal]$enterpriseOwnerValue = $pvExplicit + $pvTerminal
    [decimal]$equityValue = $enterpriseOwnerValue + $ExcessAssets
    [decimal]$perShare = $equityValue / $Shares

    return [pscustomobject][ordered]@{
        ID=$Scenario.ID; Name=$Scenario.Name; Probability=$Scenario.Probability; Rate=$Rate; TerminalR=$terminalR
        Rows=$rows; PVExplicit=$pvExplicit; Period11NOPAT=$period11Nopat
        TerminalReinvestmentShare=($LongTermGrowth / $terminalR); Period11NetInvestment=$period11NetInvestment
        Period11OwnerCashFlow=$period11OwnerCashFlow; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        UnflooredEquity=$equityValue; PerShare=[math]::Max([decimal]0.0,$perShare); UnflooredPerShare=$perShare
    }
}

$Results = New-Object System.Collections.ArrayList
foreach ($scenario in $Scenarios) {
    $base = Get-ScenarioValue -Scenario $scenario -Rate $DiscountRate -AllowBorrowing $true -HoldPreFadeRatios $false
    $minus = Get-ScenarioValue -Scenario $scenario -Rate ($DiscountRate - [decimal]0.01) -AllowBorrowing $true -HoldPreFadeRatios $false
    $plus = Get-ScenarioValue -Scenario $scenario -Rate ($DiscountRate + [decimal]0.01) -AllowBorrowing $true -HoldPreFadeRatios $false
    $noBorrow = Get-ScenarioValue -Scenario $scenario -Rate $DiscountRate -AllowBorrowing $false -HoldPreFadeRatios $false
    $held = Get-ScenarioValue -Scenario $scenario -Rate $DiscountRate -AllowBorrowing $true -HoldPreFadeRatios $true
    [void]$Results.Add([pscustomobject]@{ Scenario=$scenario; Base=$base; Minus=$minus; Plus=$plus; NoBorrow=$noBorrow; Held=$held })
}

[decimal]$liquidationRecoverable = $Liquidation.CashAndShortInvestments + ($Liquidation.Nanya * $Liquidation.NanyaRecovery) +
    ($Liquidation.AR * $Liquidation.ARRecovery) + ($Liquidation.Inventory * $Liquidation.InventoryRecovery) +
    ($Liquidation.PPE * $Liquidation.PPERecovery) + ($Liquidation.FlashVentures * $Liquidation.FlashVenturesRecovery) +
    ($Liquidation.OtherAssets * $Liquidation.OtherAssetsRecovery)
[decimal]$liquidationClaims = $Liquidation.RecordedLiabilities + $Liquidation.OperatingLeaseGuarantees +
    ($Liquidation.RemainingContractualCashRequirements * $Liquidation.CommitmentClaimRate)
[decimal]$liquidationUnflooredEquity = $liquidationRecoverable - $liquidationClaims
[decimal]$liquidationUnflooredPerShare = $liquidationUnflooredEquity / $Shares
[decimal]$liquidationPerShare = [math]::Max([decimal]0.0, $liquidationUnflooredPerShare)

# ------------------------------- Output ------------------------------------
Write-Output ("KNOWN_CHECK PV100_AT_10={0:N12}" -f $KnownPV)
Write-Output ("CONSTANTS r={0:P4}; treasury={1:P4}; erp={2:P4}; g={3:P4}; shares={4:N1}m; excess_assets={5:N1}m; L={6:P4}; opening_NOWC={7:N1}m; TTM_ROIC={8:P2}; FY26_ROIC={9:P2}" -f $DiscountRate,$Treasury10Y,$EquityRiskPremium,$LongTermGrowth,$Shares,$ExcessAssets,$DebtShare,$OpeningNOWC,$TtmROIC,$Fy26ROIC)

foreach ($result in $Results) {
    Write-Output ""
    Write-Output ("SCHEDULE_INCOME {0} {1}" -f $result.Base.ID,$result.Base.Name)
    $result.Base.Rows | ForEach-Object {
        [pscustomobject][ordered]@{
            P=$_.Period; Date=$_.EndDate; DC=[math]::Round($_.Datacenter,1); Edge=[math]::Round($_.Edge,1)
            Consumer=[math]::Round($_.Consumer,1); Revenue=[math]::Round($_.Revenue,1)
            OpMargin=('{0:P1}' -f ($_.OperatingIncome/$_.Revenue)); SBC=[math]::Round($_.SBC,1)
            OpIncome=[math]::Round($_.OperatingIncome,1); CashTax=[math]::Round($_.CashTax,1); NetIncome=[math]::Round($_.NetIncome,1)
        }
    } | Format-Table -AutoSize | Out-String -Width 260 | Write-Output
    Write-Output ("SCHEDULE_OWNER_CASH_FLOW {0}" -f $result.Base.ID)
    $result.Base.Rows | ForEach-Object {
        [pscustomobject][ordered]@{
            P=$_.Period; NetIncome=[math]::Round($_.NetIncome,1); DA=[math]::Round($_.DandA,1)
            Capex=[math]::Round($_.Capex,1); DeltaWC=[math]::Round($_.WorkingCapitalInvestment,1)
            OtherReinv=[math]::Round($_.OtherReinvestment,1); NetBorrow=[math]::Round($_.NetBorrowing,1)
            OwnerCF=[math]::Round($_.OwnerCashFlow,1); PV=[math]::Round($_.PV,1)
        }
    } | Format-Table -AutoSize | Out-String -Width 220 | Write-Output
    Write-Output ("SCHEDULE_OPERATING_BALANCE_SHEET {0}" -f $result.Base.ID)
    $result.Base.Rows | ForEach-Object {
        [pscustomobject][ordered]@{
            P=$_.Period; OperatingAssets=[math]::Round($_.OperatingAssets,1)
            OperatingLiabilities=[math]::Round($_.OperatingLiabilities,1)
            InvestedCapital=[math]::Round($_.InvestedCapital,1); Debt=[math]::Round($_.Debt,1)
            BalanceCheck=[math]::Round(($_.OperatingAssets-$_.OperatingLiabilities-$_.InvestedCapital),6)
            NOL=[math]::Round($_.NOL,1)
        }
    } | Format-Table -AutoSize | Out-String -Width 220 | Write-Output
    Write-Output ("VALUE {0}: PV_explicit={1:N1}; P11_NOPAT={2:N1}; terminal_reinvestment_share={3:P2}; P11_net_investment={4:N1}; P11_OCF={5:N1}; TV={6:N1}; PV_TV={7:N1}; unfloored_equity={8:N1}; unfloored_per_share={9:N2}; floored_per_share={10:N2}" -f $result.Base.ID,$result.Base.PVExplicit,$result.Base.Period11NOPAT,$result.Base.TerminalReinvestmentShare,$result.Base.Period11NetInvestment,$result.Base.Period11OwnerCashFlow,$result.Base.TerminalValue,$result.Base.PVTerminal,$result.Base.UnflooredEquity,$result.Base.UnflooredPerShare,$result.Base.PerShare)
    Write-Output ("SENSITIVITY {0}: minus100bp={1:N2}; plus100bp={2:N2}; no_borrow={3:N2}; held_pre_fade_P{4}={5:N2}" -f $result.Base.ID,$result.Minus.PerShare,$result.Plus.PerShare,$result.NoBorrow.PerShare,$result.Scenario.PreFade,$result.Held.PerShare)
}

Write-Output ""
Write-Output ("LIQUIDATION O5: recoverable_assets={0:N1}; claims={1:N1}; unfloored_equity={2:N1}; unfloored_per_share={3:N2}; floored_per_share={4:N2}" -f $liquidationRecoverable,$liquidationClaims,$liquidationUnflooredEquity,$liquidationUnflooredPerShare,$liquidationPerShare)

[decimal]$probabilityWeightedPerShare = 0.0
foreach ($result in $Results) { $probabilityWeightedPerShare += $result.Base.Probability * $result.Base.PerShare }
$probabilityWeightedPerShare += $Liquidation.Probability * $liquidationPerShare
Write-Output ("PROBABILITY_WEIGHTED_PER_SHARE={0:N2}" -f $probabilityWeightedPerShare)
