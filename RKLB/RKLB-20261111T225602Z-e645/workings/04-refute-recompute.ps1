$ErrorActionPreference = 'Stop'

# Stage 04: independent refutation and corrected recomputation for Rocket Lab.
# Units are USD millions except shares and per-share values. Period t ends
# November 11 in 2027 through 2036. This script does not import Stage 03.

[decimal]$known = 100
[decimal]$knownFactor = 1
1..2 | ForEach-Object { $knownFactor *= (1 + [decimal]0.10) }
if (($known * $knownFactor) -ne [decimal]121) { throw 'Decimal test failed.' }

# Filed Rocket Lab TTM bridge: FY2025 + 9M2026 - 9M2025.
$baseline = [ordered]@{
    Revenue = @([decimal]601.799,[decimal]702.248,[decimal]422.147)
    NetIncome = @([decimal]-198.209,[decimal]-173.957,[decimal]-145.287)
    DA = @([decimal]43.935,[decimal]57.651,[decimal]29.191)
    Capex = @([decimal]156.285,[decimal]84.185,[decimal]106.631)
    WCInvestment = @([decimal]63.327,[decimal]60.638,[decimal]15.947)
    SBC = @([decimal]71.099,[decimal]66.001,[decimal]52.894)
}

[decimal]$treasury = 0.0498
[decimal]$erp = 0.0441
[decimal]$r = $treasury + $erp
[decimal]$g = 0.03
[decimal]$shares = 691.848784
[decimal]$probabilitySum = 0
[datetime]$valuationDate = [datetime]'2026-11-11'

# Original model constants.
[decimal]$originalCloseExcess = 1172.226368
[decimal]$noCloseExcess = 4172.226368
[decimal]$originalTxnShares = (25.429505 + 42.382509) / 2
[decimal]$originalOwnership = $shares / ($shares + $originalTxnShares)

# Supported corrections.
# Latest Iridium common shares outstanding multiplied by the midpoint of the
# contractual 0.24-0.40 exchange-ratio range. Assumed RSU/PSU awards use twice
# that midpoint because their award ratio includes cash/stock-price plus the
# common exchange ratio. Options are excluded because exercise-price data are
# unavailable; corrected close values therefore remain slightly high.
[decimal]$iridiumCommon = 106.158479
[decimal]$commonExchangeMid = 0.32
[decimal]$iridiumAwardUnderlying = 4.282000 # Q3 10-Q, outstanding RSUs at 2026-09-30
[decimal]$awardExchangeMid = 0.64
[decimal]$correctedTxnCommonShares = $iridiumCommon * $commonExchangeMid
[decimal]$correctedTxnAwardShares = $iridiumAwardUnderlying * $awardExchangeMid
[decimal]$correctedTxnShares = $correctedTxnCommonShares + $correctedTxnAwardShares
[decimal]$correctedOwnership = $shares / ($shares + $correctedTxnShares)

# Minimum identified close cash: latest common shares * $27 cash plus the
# September 30 principal balance of the Aireon acquisition loans expected to
# be repaid at close. This still omits cash-settled awards and remaining fees.
[decimal]$cashConsideration = $iridiumCommon * 27
[decimal]$aireonDebtToRepay = 2109.5 - 1775.0
[decimal]$minimumCloseCash = $cashConsideration + $aireonDebtToRepay
[decimal]$additionalCloseCash = $minimumCloseCash - 3000
[decimal]$correctedCloseExcess = $originalCloseExcess - $additionalCloseCash

# Operating balance sheet and financing inputs re-derived from the filing.
[decimal]$operatingCash = 500
[decimal]$rocketNwc = $operatingCash + (118.311+124.361+280.885+121.413) - (85.150+19.285+45.068+423.580+41.035)
[decimal]$rocketLong = 410.083+307.849+301.420+(112.449-102.905)+12.155+65.509+2.009-10.399-21.336
[decimal]$rocketIc = $rocketNwc + $rocketLong
[decimal]$rocketDebt = 1.289+1.716+14.374
[decimal]$standaloneL = $rocketDebt/$rocketIc
[decimal]$iridiumNwc = (118.830+62.514+27.526) - (8.830+83.129+31.037)
[decimal]$closeNwc = $rocketNwc + $iridiumNwc
[decimal]$closeIc = $rocketIc + 8100
[decimal]$closeDebt = 1775 + $rocketDebt
[decimal]$closeL = 1775/8100
[decimal]$partial = 134/365
[decimal]$rocketTtmRevenue = 881.900
[decimal]$iridiumTtmRevenue = 902.967

function New-Case {
    param(
        [string]$Id,[string]$Name,[decimal]$Probability,[bool]$Close,[bool]$Default,
        [decimal[]]$ElectronMissions,[decimal[]]$ElectronAsp,[decimal[]]$NeutronMissions,[decimal[]]$NeutronAsp,
        [decimal[]]$Space,[decimal[]]$Subscribers,[decimal[]]$Arpu,[decimal[]]$NetworkOther,
        [decimal[]]$EbitdaMargin,[decimal[]]$DaRatio,[decimal[]]$CapexRatio,[decimal[]]$WcRate,
        [decimal[]]$OtherRatio,[decimal[]]$TaxRate,[decimal[]]$InterestRate,[decimal]$PreviousRevenue,[decimal]$L
    )
    [pscustomobject]@{
        Id=$Id;Name=$Name;Probability=$Probability;Close=$Close;Default=$Default
        ElectronMissions=$ElectronMissions;ElectronAsp=$ElectronAsp;NeutronMissions=$NeutronMissions;NeutronAsp=$NeutronAsp
        Space=$Space;Subscribers=$Subscribers;Arpu=$Arpu;NetworkOther=$NetworkOther
        EbitdaMargin=$EbitdaMargin;DaRatio=$DaRatio;CapexRatio=$CapexRatio;WcRate=$WcRate
        OtherRatio=$OtherRatio;TaxRate=$TaxRate;InterestRate=$InterestRate;PreviousRevenue=$PreviousRevenue;L=$L
        OpeningDebt=if($Close){$closeDebt}else{$rocketDebt};OpeningNwc=if($Close){$closeNwc}else{$rocketNwc}
        OpeningIc=if($Close){$closeIc}else{$rocketIc}
    }
}

$cases = @(
    New-Case 'O1' 'Integrated network' 0.23 $true $false `
      ([decimal[]]@(25,29,33,37,41,44,46,48,49,50)) ([decimal[]]@(8.9,9.1,9.3,9.5,9.7,9.9,10.1,10.3,10.5,10.7)) `
      ([decimal[]]@(0,1,3,5,8,11,15,18,20,20)) ([decimal[]]@(0,70,72,74,76,78,80,82,84,86)) `
      ([decimal[]]@(975,1200,1450,1750,2050,2350,2600,2800,2940,3060)) `
      ([decimal[]]@(2.75,2.90,3.15,3.50,3.90,4.30,4.70,5.05,5.30,5.45)) ([decimal[]]@(282,286,296,310,326,344,362,380,397,407)) ([decimal[]]@(240,250,270,295,320,350,380,410,435,455)) `
      ([decimal[]]@(-0.02,0.06,0.14,0.21,0.27,0.31,0.34,0.35,0.355,0.36)) `
      ([decimal[]]@(0.12,0.12,0.11,0.10,0.09,0.085,0.08,0.08,0.08,0.08)) ([decimal[]]@(0.14,0.16,0.17,0.17,0.16,0.15,0.145,0.142,0.142,0.142)) `
      ([decimal[]]@(0.20,0.18,0.16,0.14,0.13,0.12,0.12,0.12,0.12,0.12)) ([decimal[]]@(0.015,0.012,0.010,0.008,0.006,0.005,0.004,0.003,0.003,0.003)) `
      ([decimal[]]@(0.15,0.18,0.20,0.22,0.24,0.25,0.25,0.25,0.25,0.25)) ([decimal[]]@(0.035,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675)) 1400 $closeL

    New-Case 'O2' 'Balanced platform' 0.35 $true $false `
      ([decimal[]]@(25,28,31,34,37,40,42,44,45,46)) ([decimal[]]@(8.9,9.1,9.3,9.5,9.7,9.9,10.0,10.1,10.2,10.4)) `
      ([decimal[]]@(0,0,1,2,4,6,8,10,12,12)) ([decimal[]]@(0,0,70,72,74,76,78,80,82,84)) `
      ([decimal[]]@(975,1140,1310,1490,1680,1860,2020,2160,2260,2340)) `
      ([decimal[]]@(2.75,2.85,2.98,3.12,3.28,3.45,3.62,3.78,3.93,4.05)) ([decimal[]]@(282,282,287,293,300,307,314,321,328,335)) ([decimal[]]@(240,245,255,265,278,290,302,315,328,340)) `
      ([decimal[]]@(-0.02,0.04,0.10,0.16,0.21,0.24,0.265,0.28,0.285,0.29)) `
      ([decimal[]]@(0.12,0.12,0.115,0.11,0.105,0.10,0.095,0.09,0.09,0.09)) ([decimal[]]@(0.14,0.15,0.155,0.15,0.145,0.14,0.135,0.133,0.133,0.133)) `
      ([decimal[]]@(0.18,0.17,0.16,0.15,0.14,0.13,0.12,0.12,0.12,0.12)) ([decimal[]]@(0.012,0.010,0.008,0.006,0.005,0.004,0.003,0.002,0.002,0.002)) `
      ([decimal[]]@(0.15,0.18,0.20,0.22,0.24,0.25,0.25,0.25,0.25,0.25)) ([decimal[]]@(0.035,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675)) 1400 $closeL

    New-Case 'O3' 'Network-led reset' 0.16 $true $false `
      ([decimal[]]@(25,26,27,28,29,30,30,31,31,32)) ([decimal[]]@(8.9,9.0,9.2,9.4,9.5,9.6,9.7,9.8,9.9,10.0)) `
      ([decimal[]]@(0,0,0,0,0,0,0,0,0,0)) ([decimal[]]@(0,0,0,0,0,0,0,0,0,0)) `
      ([decimal[]]@(975,1040,1110,1180,1250,1310,1370,1420,1470,1515)) `
      ([decimal[]]@(2.75,2.80,2.88,2.96,3.05,3.14,3.22,3.29,3.35,3.40)) ([decimal[]]@(282,280,284,288,293,298,303,309,315,320)) ([decimal[]]@(240,245,252,260,268,276,285,294,302,310)) `
      ([decimal[]]@(-0.03,0.03,0.08,0.13,0.17,0.20,0.22,0.23,0.235,0.24)) `
      ([decimal[]]@(0.12,0.13,0.13,0.125,0.12,0.12,0.12,0.12,0.12,0.12)) ([decimal[]]@(0.13,0.11,0.10,0.10,0.105,0.12,0.13,0.14,0.145,0.15)) `
      ([decimal[]]@(0.15,0.12,0.10,0.09,0.08,0.08,0.08,0.08,0.08,0.08)) ([decimal[]]@(0.020,0.012,0.006,0.003,0.002,0.002,0.001,0.001,0.001,0.001)) `
      ([decimal[]]@(0.15,0.18,0.20,0.22,0.24,0.25,0.25,0.25,0.25,0.25)) ([decimal[]]@(0.035,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675,0.0675)) 1400 $closeL

    New-Case 'O4' 'Independent launcher' 0.12 $false $false `
      ([decimal[]]@(25,29,33,37,41,44,47,50,52,53)) ([decimal[]]@(8.9,9.1,9.3,9.5,9.7,9.9,10.1,10.3,10.5,10.7)) `
      ([decimal[]]@(0,1,2,3,5,7,9,11,12,12)) ([decimal[]]@(0,70,72,74,76,78,80,82,82,84)) `
      ([decimal[]]@(975,1150,1350,1550,1750,1930,2100,2220,2300,2360)) `
      ([decimal[]]@(0,0,0,0,0,0,0,0,0,0)) ([decimal[]]@(0,0,0,0,0,0,0,0,0,0)) ([decimal[]]@(0,0,0,0,0,0,0,0,0,0)) `
      ([decimal[]]@(-0.10,-0.03,0.04,0.11,0.17,0.21,0.24,0.26,0.27,0.28)) `
      ([decimal[]]@(0.075,0.08,0.085,0.09,0.09,0.085,0.08,0.08,0.08,0.08)) ([decimal[]]@(0.14,0.18,0.20,0.19,0.17,0.15,0.135,0.125,0.123,0.123)) `
      ([decimal[]]@(0.25,0.22,0.20,0.18,0.15,0.14,0.12,0.12,0.12,0.12)) ([decimal[]]@(0.015,0.012,0.010,0.008,0.006,0.004,0.003,0.002,0.002,0.002)) `
      ([decimal[]]@(0,0,0,0.05,0.10,0.15,0.20,0.22,0.24,0.25)) ([decimal[]]@(0.06,0.06,0.06,0.06,0.06,0.06,0.06,0.06,0.06,0.06)) 881.900 $standaloneL

    New-Case 'O5' 'Core retrenchment' 0.08 $false $false `
      ([decimal[]]@(25,24,23,23,23,23,23,23,24,24)) ([decimal[]]@(8.9,9.0,9.2,9.4,9.5,9.6,9.7,9.8,9.9,10.0)) `
      ([decimal[]]@(0,0,0,0,0,0,0,0,0,0)) ([decimal[]]@(0,0,0,0,0,0,0,0,0,0)) `
      ([decimal[]]@(930,900,920,950,980,1000,1020,1040,1060,1080)) `
      ([decimal[]]@(0,0,0,0,0,0,0,0,0,0)) ([decimal[]]@(0,0,0,0,0,0,0,0,0,0)) ([decimal[]]@(0,0,0,0,0,0,0,0,0,0)) `
      ([decimal[]]@(-0.12,-0.06,-0.01,0.04,0.07,0.09,0.105,0.115,0.12,0.13)) `
      ([decimal[]]@(0.075,0.07,0.065,0.06,0.06,0.06,0.06,0.06,0.06,0.06)) ([decimal[]]@(0.12,0.08,0.07,0.065,0.065,0.07,0.072,0.073,0.074,0.075)) `
      ([decimal[]]@(0.10,0.08,0.07,0.06,0.05,0.05,0.05,0.05,0.05,0.05)) ([decimal[]]@(0.020,0.010,0.005,0.003,0.002,0.001,0.001,0.001,0.001,0.001)) `
      ([decimal[]]@(0,0,0,0,0.05,0.10,0.15,0.18,0.22,0.25)) ([decimal[]]@(0.06,0.06,0.06,0.06,0.06,0.06,0.06,0.06,0.06,0.06)) 881.900 $standaloneL

    New-Case 'O6' 'Leveraged distress' 0.06 $true $true `
      ([decimal[]]@(25,25,25,23)) ([decimal[]]@(8.9,9.2,9.4,9.6)) `
      ([decimal[]]@(0,0,0,0)) ([decimal[]]@(0,0,0,0)) `
      ([decimal[]]@(975,1000,980,900)) `
      ([decimal[]]@(2.75,2.85,2.85,2.75)) ([decimal[]]@(282,282,278,275)) ([decimal[]]@(240,245,240,230)) `
      ([decimal[]]@(-0.05,-0.08,-0.12,-0.15)) `
      ([decimal[]]@(0.12,0.12,0.12,0.12)) ([decimal[]]@(0.15,0.13,0.10,0.05)) `
      ([decimal[]]@(0.20,0.15,0.10,0.05)) ([decimal[]]@(0.020,0.020,0.015,0.010)) `
      ([decimal[]]@(0,0,0,0)) ([decimal[]]@(0.035,0.0675,0.0675,0.0675)) 1400 0
)

function Get-Components($case) {
    $out = @()
    for($i=0;$i -lt $case.Space.Count;$i++) {
        [decimal]$rocket = $case.ElectronMissions[$i]*$case.ElectronAsp[$i] + $case.NeutronMissions[$i]*$case.NeutronAsp[$i] + $case.Space[$i]
        [decimal]$networkFull = $case.Subscribers[$i]*$case.Arpu[$i] + $case.NetworkOther[$i]
        [decimal]$networkRecognized = if($case.Close -and $i -eq 0){$networkFull*$partial}else{$networkFull}
        $out += [pscustomobject]@{Rocket=$rocket;NetworkFull=$networkFull;NetworkRecognized=$networkRecognized;Revenue=$rocket+$networkRecognized}
    }
    $out
}

function Invoke-Recompute {
    param($case,[bool]$Corrected,[bool]$NoFade=$false,[string[]]$Corrections=@())
    [bool]$allCorrections = $Corrected -and $Corrections.Count -eq 0
    [bool]$doCash = $Corrected -and ($allCorrections -or $Corrections -contains 'Cash')
    [bool]$doDilution = $Corrected -and ($allCorrections -or $Corrections -contains 'Dilution')
    [bool]$doInterest = $Corrected -and ($allCorrections -or $Corrections -contains 'Interest')
    [bool]$doWc = $Corrected -and ($allCorrections -or $Corrections -contains 'WC')
    [bool]$doTail = $Corrected -and ($allCorrections -or $Corrections -contains 'Tail')
    $components = Get-Components $case
    [decimal[]]$revenue = @($components | ForEach-Object {[decimal]$_.Revenue})
    [decimal[]]$ebitdaMargin = [decimal[]]$case.EbitdaMargin.Clone()
    [decimal[]]$daRatio = [decimal[]]$case.DaRatio.Clone()
    [decimal[]]$capexRatio = [decimal[]]$case.CapexRatio.Clone()
    [decimal[]]$wcRate = [decimal[]]$case.WcRate.Clone()
    [decimal[]]$otherRatio = [decimal[]]$case.OtherRatio.Clone()
    [decimal[]]$taxRate = [decimal[]]$case.TaxRate.Clone()
    [decimal[]]$interestRate = [decimal[]]$case.InterestRate.Clone()

    if($NoFade -and -not $case.Default) {
        [decimal]$heldGrowth = $revenue[5]/$revenue[4]-1
        for($i=6;$i -lt 10;$i++) {
            $revenue[$i]=$revenue[$i-1]*(1+$heldGrowth)
            $ebitdaMargin[$i]=$ebitdaMargin[5];$daRatio[$i]=$daRatio[5];$capexRatio[$i]=$capexRatio[5]
            $wcRate[$i]=$wcRate[5];$otherRatio[$i]=$otherRatio[5];$taxRate[$i]=$taxRate[5];$interestRate[$i]=$interestRate[5]
        }
    }

    [decimal]$debt=$case.OpeningDebt
    [decimal]$nwc=$case.OpeningNwc
    [decimal]$long=$case.OpeningIc-$case.OpeningNwc
    [decimal]$prevRevenue=$case.PreviousRevenue
    [decimal]$pvExplicit=0
    [decimal]$df=1
    [decimal]$maxBalanceResidual=0
    $rows=@()

    for($i=0;$i -lt $revenue.Count;$i++) {
        [decimal]$rev=$revenue[$i]
        [decimal]$ebitda=$rev*$ebitdaMargin[$i]
        [decimal]$da=$rev*$daRatio[$i]
        [decimal]$ebit=$ebitda-$da
        [decimal]$interest=$debt*$interestRate[$i]
        if($doInterest -and $case.Close -and $i -eq 0) {
            $interest=$rocketDebt*[decimal]0.06 + [decimal]1775*[decimal]0.0675*$partial
        }
        [decimal]$pretax=$ebit-$interest
        [decimal]$tax=if($pretax -gt 0){$pretax*$taxRate[$i]}else{0}
        [decimal]$ni=$pretax-$tax
        [decimal]$capex=$rev*$capexRatio[$i]
        [decimal]$wc=($rev-$prevRevenue)*$wcRate[$i]
        if($doWc -and $case.Close -and -not $NoFade) {
            if($i -eq 0) {
                $wc=(($components[0].Rocket-$rocketTtmRevenue) + (($components[0].NetworkFull-$iridiumTtmRevenue)*$partial))*$wcRate[$i]
            } else {
                $wc=(($components[$i].Rocket-$components[$i-1].Rocket) + ($components[$i].NetworkFull-$components[$i-1].NetworkFull))*$wcRate[$i]
            }
        }
        [decimal]$other=$rev*$otherRatio[$i]
        [decimal]$netInvestment=$capex-$da+$wc+$other
        [decimal]$borrow=$case.L*$netInvestment
        [decimal]$ownerCash=$ni+$da-$capex-$wc-$other+$borrow
        [decimal]$endDebt=$debt+$borrow
        [decimal]$endNwc=$nwc+$wc
        [decimal]$endLong=$long+$capex-$da+$other
        [decimal]$endIc=$endNwc+$endLong
        [decimal]$residual=[math]::Abs([double](($endIc-($nwc+$long))-$netInvestment))
        if($residual -gt $maxBalanceResidual){$maxBalanceResidual=$residual}
        $df*=(1+$r)
        [decimal]$pv=$ownerCash/$df
        $pvExplicit+=$pv
        $rows += [pscustomobject]@{Period=$i+1;Revenue=$rev;EBITDA=$ebitda;DA=$da;Interest=$interest;Tax=$tax;NI=$ni;Capex=$capex;WC=$wc;Other=$other;Borrow=$borrow;OwnerCash=$ownerCash;Debt=$endDebt;Nwc=$endNwc;Long=$endLong;Ic=$endIc;PV=$pv}
        $debt=$endDebt;$nwc=$endNwc;$long=$endLong;$prevRevenue=$rev
    }

    [decimal]$tailAt10=0
    [decimal]$gordonAt10=0
    if(-not $case.Default) {
        [int]$j=$rows.Count-1
        [decimal]$terminalRevenue=$rows[$j].Revenue*(1+$g)
        [decimal]$terminalDa=$terminalRevenue*$daRatio[$j]
        [decimal]$terminalEbit=$terminalRevenue*($ebitdaMargin[$j]-$daRatio[$j])
        [decimal]$terminalInterest=$rows[$j].Debt*$interestRate[$j]
        [decimal]$terminalPretax=$terminalEbit-$terminalInterest
        [decimal]$terminalTax=if($terminalPretax -gt 0){$terminalPretax*[decimal]0.25}else{0}
        [decimal]$terminalNi=$terminalPretax-$terminalTax
        [decimal]$terminalCapex=$terminalRevenue*$capexRatio[$j]
        [decimal]$terminalWc=($terminalRevenue-$rows[$j].Revenue)*$wcRate[$j]
        [decimal]$terminalOther=$terminalRevenue*$otherRatio[$j]
        [decimal]$terminalNetInvestment=$terminalCapex-$terminalDa+$terminalWc+$terminalOther
        [decimal]$terminalBorrow=$case.L*$terminalNetInvestment
        [decimal]$terminalOwnerCash=$terminalNi+$terminalDa-$terminalCapex-$terminalWc-$terminalOther+$terminalBorrow
        $gordonAt10=$terminalOwnerCash/($r-$g)
        if(-not $doTail) {
            $tailAt10=$gordonAt10
        } else {
            # Exact tail: revenue and reinvestment grow at g, but debt is a stock
            # and interest therefore does not make owner cash grow at g immediately.
            [decimal]$tailRevenue=$rows[$j].Revenue
            [decimal]$tailPreviousRevenue=$tailRevenue
            [decimal]$tailDebt=$rows[$j].Debt
            [decimal]$tailDf=1
            for($n=1;$n -le 500;$n++) {
                $tailRevenue*=(1+$g)
                [decimal]$tailDa=$tailRevenue*$daRatio[$j]
                [decimal]$tailEbit=$tailRevenue*($ebitdaMargin[$j]-$daRatio[$j])
                [decimal]$tailInterest=$tailDebt*$interestRate[$j]
                [decimal]$tailPretax=$tailEbit-$tailInterest
                [decimal]$tailTax=if($tailPretax -gt 0){$tailPretax*[decimal]0.25}else{0}
                [decimal]$tailNi=$tailPretax-$tailTax
                [decimal]$tailCapex=$tailRevenue*$capexRatio[$j]
                [decimal]$tailWc=($tailRevenue-$tailPreviousRevenue)*$wcRate[$j]
                [decimal]$tailOther=$tailRevenue*$otherRatio[$j]
                [decimal]$tailNetInvestment=$tailCapex-$tailDa+$tailWc+$tailOther
                [decimal]$tailBorrow=$case.L*$tailNetInvestment
                [decimal]$tailOwnerCash=$tailNi+$tailDa-$tailCapex-$tailWc-$tailOther+$tailBorrow
                $tailDf*=(1+$r)
                $tailAt10+=$tailOwnerCash/$tailDf
                $tailDebt+=$tailBorrow
                $tailPreviousRevenue=$tailRevenue
            }
        }
    }

    [decimal]$tailPv0=$tailAt10/$df
    [decimal]$excess=if($case.Close){if($doCash){$correctedCloseExcess}else{$originalCloseExcess}}else{$noCloseExcess}
    [decimal]$ownership=if($case.Close){if($doDilution){$correctedOwnership}else{$originalOwnership}}else{1}
    [decimal]$unfloored=($pvExplicit+$tailPv0+$excess)*$ownership/$shares
    [decimal]$value=if($unfloored -lt 0){0}else{$unfloored}
    [pscustomobject]@{Rows=$rows;ExplicitPv=$pvExplicit;TailAt10=$tailAt10;GordonAt10=$gordonAt10;TailPv0=$tailPv0;Excess=$excess;Ownership=$ownership;Unfloored=$unfloored;Value=$value;MaxBalanceResidual=$maxBalanceResidual}
}

Write-Output ('Known decimal test: 100 x 1.1 x 1.1 = {0:F2}' -f ($known*$knownFactor))
Write-Output 'TTM baseline: FY2025 + 9M2026 - 9M2025'
foreach($key in $baseline.Keys) {
    $v=$baseline[$key];[decimal]$ttm=$v[0]+$v[1]-$v[2]
    Write-Output ('{0}|{1:F3}|{2:F3}|{3:F3}|{4:F3}' -f $key,$v[0],$v[1],$v[2],$ttm)
}
Write-Output ('Rate: {0:F6}+{1:F6}={2:F6}; valuation={3:yyyy-MM-dd}' -f $treasury,$erp,$r,$valuationDate)
Write-Output ('Close cash: cash consideration={0:F3}; Aireon debt={1:F3}; minimum={2:F3}; excess original={3:F3}; corrected upper bound={4:F3}' -f $cashConsideration,$aireonDebtToRepay,$minimumCloseCash,$originalCloseExcess,$correctedCloseExcess)
Write-Output ('Dilution: original txn shares={0:F6}; corrected common={1:F6}; corrected awards={2:F6}; corrected total={3:F6}; ownership {4:P6}->{5:P6}' -f $originalTxnShares,$correctedTxnCommonShares,$correctedTxnAwardShares,$correctedTxnShares,$originalOwnership,$correctedOwnership)
Write-Output ('Close period-1 interest: original={0:F6}; corrected={1:F6}' -f ($closeDebt*[decimal]0.035),($rocketDebt*[decimal]0.06+[decimal]1775*[decimal]0.0675*$partial))

$bundles=@()
[decimal]$weightedOriginal=0
[decimal]$weightedCorrected=0
$weightedEffects=[ordered]@{Cash=[decimal]0;Dilution=[decimal]0;Interest=[decimal]0;WC=[decimal]0;Tail=[decimal]0}
foreach($case in $cases) {
    $probabilitySum+=$case.Probability
    $original=Invoke-Recompute $case $false
    $corrected=Invoke-Recompute $case $true
    $cashOnly=Invoke-Recompute -case $case -Corrected $true -Corrections @('Cash')
    $cashDilution=Invoke-Recompute -case $case -Corrected $true -Corrections @('Cash','Dilution')
    $cashDilutionInterest=Invoke-Recompute -case $case -Corrected $true -Corrections @('Cash','Dilution','Interest')
    $cashDilutionInterestWc=Invoke-Recompute -case $case -Corrected $true -Corrections @('Cash','Dilution','Interest','WC')
    $noFade=if($case.Default){$null}else{Invoke-Recompute $case $false $true}
    $bundles += [pscustomobject]@{Case=$case;Original=$original;Corrected=$corrected;NoFade=$noFade}
    $weightedOriginal+=$case.Probability*$original.Value
    $weightedCorrected+=$case.Probability*$corrected.Value
    $effects=[ordered]@{
        Cash=$cashOnly.Value-$original.Value
        Dilution=$cashDilution.Value-$cashOnly.Value
        Interest=$cashDilutionInterest.Value-$cashDilution.Value
        WC=$cashDilutionInterestWc.Value-$cashDilutionInterest.Value
        Tail=$corrected.Value-$cashDilutionInterestWc.Value
    }
    foreach($effectName in $effects.Keys){$weightedEffects[$effectName]+=$case.Probability*$effects[$effectName]}
    Write-Output ''
    Write-Output ('{0}|prob={1:F2}|original={2:F6}|corrected={3:F6}|change={4:F6}|unfloored={5:F6}|explicitPV={6:F3}|tailPV0={7:F3}|excess={8:F3}|balanceResidual={9:E3}|noFadeOriginal={10}' -f $case.Id,$case.Probability,$original.Value,$corrected.Value,($corrected.Value-$original.Value),$corrected.Unfloored,$corrected.ExplicitPv,$corrected.TailPv0,$corrected.Excess,$corrected.MaxBalanceResidual,$(if($null -eq $noFade){'N/A'}else{$noFade.Value.ToString('F6')}))
    Write-Output ('Effects sequential|Cash={0:F6}|Dilution={1:F6}|Interest={2:F6}|WC={3:F6}|Tail={4:F6}' -f $effects.Cash,$effects.Dilution,$effects.Interest,$effects.WC,$effects.Tail)
    Write-Output ('P1 bridge|Revenue={0:F3}|NI={1:F3}|DA={2:F3}|Capex={3:F3}|WC={4:F3}|Other={5:F3}|Borrow={6:F3}|OwnerCash={7:F3}|Interest={8:F3}' -f $corrected.Rows[0].Revenue,$corrected.Rows[0].NI,$corrected.Rows[0].DA,$corrected.Rows[0].Capex,$corrected.Rows[0].WC,$corrected.Rows[0].Other,$corrected.Rows[0].Borrow,$corrected.Rows[0].OwnerCash,$corrected.Rows[0].Interest)
    if($case.Close -and $corrected.Rows.Count -gt 1){Write-Output ('WC timing|P1 original={0:F3} corrected={1:F3}|P2 original={2:F3} corrected={3:F3}' -f $original.Rows[0].WC,$corrected.Rows[0].WC,$original.Rows[1].WC,$corrected.Rows[1].WC)}
    if(-not $case.Default){Write-Output ('Terminal at P10|Gordon={0:F3}|exact debt-roll tail={1:F3}|difference={2:F3}' -f $corrected.GordonAt10,$corrected.TailAt10,($corrected.TailAt10-$corrected.GordonAt10))}
}

if([math]::Abs([double]($probabilitySum-1)) -gt 1e-9){throw "Probability sum failed: $probabilitySum"}
Write-Output ''
Write-Output ('Probability sum={0:F9}; weighted original={1:F6}; weighted corrected={2:F6}; change={3:F6}' -f $probabilitySum,$weightedOriginal,$weightedCorrected,($weightedCorrected-$weightedOriginal))
Write-Output ('Weighted effects sequential|Cash={0:F6}|Dilution={1:F6}|Interest={2:F6}|WC={3:F6}|Tail={4:F6}' -f $weightedEffects.Cash,$weightedEffects.Dilution,$weightedEffects.Interest,$weightedEffects.WC,$weightedEffects.Tail)
