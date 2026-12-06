$ErrorActionPreference = 'Stop'

# SNDK stage 03 model. All monetary amounts are USD millions except per-share values.
# Inputs are stated here so later stages can change one assumption and rerun the model.

function Dec([string]$x) {
    return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture)
}

function Pct([decimal]$x) {
    return ('{0:N2}%' -f ($x * [decimal]100))
}

function Num([decimal]$x) {
    return ('{0:N1}' -f $x)
}

function Arr([string]$csv) {
    return @($csv.Split(',') | ForEach-Object { Dec $_.Trim() })
}

# Required common constants.
$Treasury10Y = Dec '0.0515'       # 2026-11-13 Daily Treasury Par Yield Curve Rate
$ImpliedERP = Dec '0.0441'        # 2026-11-01 Damodaran TTM adjusted-payout ERP
$R = $Treasury10Y + $ImpliedERP
$G = Dec '0.0200'                 # 2% nominal terminal growth: 2% inflation, zero real growth judgment
$Shares = Dec '151'               # pre-split diluted shares, millions
$ExcessLiquid = Dec '2109'
$Nanya = Dec '2289'
$ExcessAssets = $ExcessLiquid + $Nanya
$OpeningDebt = Dec '0'
$OpeningEquity = Dec '18134'
$OpeningInvestedCapital = $OpeningEquity + $OpeningDebt - $ExcessAssets
$L = $OpeningDebt / $OpeningInvestedCapital
$NormalizedTTMNI = Dec '18101'    # 19,422 reported TTM NI less full 1,321 Nanya gain
$NormalizedTTMReturnCheck = $NormalizedTTMNI / $OpeningInvestedCapital
$Q1JVGrossCapex = Dec '324'
$Q1JVExternalFunding = Dec '44'
$Q1JVDepreciationFunding = Dec '132'
$Q1JVCashFunding = Dec '148'

# Opening operating-balance-sheet decomposition at 2026-10-02.
$OpeningNWC = (Dec '6585') + (Dec '3016') + (Dec '574') - (Dec '736') - (Dec '549') - (Dec '329') - (Dec '447') - (Dec '1529')
$OpeningPPE = Dec '705'
$OpeningOtherOperatingCapital = $OpeningInvestedCapital - $OpeningNWC - $OpeningPPE

# Latest-quarter annualized end-market revenue run rates.
$RunRate = @{
    DC = Dec '19208'      # 4 * 4,802
    Edge = Dec '23328'    # 4 * 5,832
    Consumer = Dec '1588' # 4 * 397
}

# Period 1 timing: 47/91 of guided Q2 remains after 2026-11-15; 44/91 of FY28 Q2
# falls before 2027-11-15. The two stubs plus Q3, Q4 and FY28 Q1 equal four quarters.
$Q2RemainingFraction = (Dec '47') / (Dec '91')
$FY28Q2StubFraction = (Dec '44') / (Dec '91')
$Q2Midpoint = Dec '12400'

$Outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='HBF Platform'; Probability=Dec '0.10'
        Components=Arr '12400,11780,12369,13235,13900'
        VolDC=Arr '0.12,0.20,0.25,0.25,0.15,0.10,0.08,0.06,0.04,0.035'
        PxDC=Arr  '0.00,0.00,0.03,0.05,0.02,0.00,-0.01,-0.01,-0.01,-0.01'
        VolEdge=Arr '0.17,0.15,0.15,0.12,0.08,0.06,0.05,0.04,0.03,0.03'
        PxEdge=Arr  '-0.03,0.01,0.01,0.01,0.00,-0.01,-0.01,-0.01,-0.01,-0.01'
        VolConsumer=Arr '-0.05,0.05,0.03,0.02,0.02,0.02,0.02,0.02,0.02,0.02'
        PxConsumer=Arr  '-0.10,0.00,-0.01,-0.01,-0.01,-0.01,-0.01,-0.01,-0.01,-0.01'
        GM=Arr '0.825,0.82,0.81,0.80,0.76,0.70,0.63,0.60,0.42,0.35'
        Opex=Arr '0.06,0.05,0.05,0.05,0.055,0.06,0.065,0.07,0.075,0.08'
        Tax=Arr '0.143,0.15,0.16,0.17,0.18,0.19,0.20,0.21,0.21,0.21'
        SBC=Arr '0.013,0.013,0.012,0.012,0.012,0.012,0.013,0.014,0.015,0.015'
        DA=Arr '0.008,0.01,0.01,0.01,0.012,0.015,0.018,0.02,0.022,0.023'
        Capex=Arr '0.006,0.015,0.015,0.015,0.018,0.02,0.022,0.025,0.028,0.03'
        WC=Arr '0.05,0.03,0.03,0.03,0.025,0.02,0.015,0.012,0.008,0.006'
        Other=Arr '0.11,0.135,0.135,0.135,0.12,0.10,0.08,0.05,0.05,0.045'
    },
    [pscustomobject]@{
        ID='O2'; Name='Contracted Reset'; Probability=Dec '0.40'
        Components=Arr '12400,11780,12369,13150,13700'
        VolDC=Arr '0.10,0.20,0.18,0.18,0.10,0.08,0.06,0.05,0.04,0.035'
        PxDC=Arr  '0.00,0.00,0.00,0.00,-0.01,-0.01,-0.01,-0.01,-0.01,-0.01'
        VolEdge=Arr '0.16,0.15,0.15,0.15,0.08,0.06,0.05,0.04,0.03,0.03'
        PxEdge=Arr  '-0.03,0.00,0.00,0.00,-0.01,-0.01,-0.01,-0.01,-0.01,-0.01'
        VolConsumer=Arr '-0.05,0.05,0.03,0.03,0.02,0.02,0.02,0.02,0.02,0.02'
        PxConsumer=Arr  '-0.10,0.00,0.00,0.00,-0.01,-0.01,-0.01,-0.01,-0.01,-0.01'
        GM=Arr '0.82,0.79,0.79,0.79,0.74,0.68,0.60,0.55,0.40,0.33'
        Opex=Arr '0.063,0.06,0.06,0.06,0.06,0.065,0.07,0.075,0.08,0.08'
        Tax=Arr '0.143,0.15,0.16,0.17,0.18,0.19,0.20,0.21,0.21,0.21'
        SBC=Arr '0.013,0.013,0.012,0.012,0.012,0.012,0.013,0.014,0.015,0.015'
        DA=Arr '0.008,0.01,0.01,0.01,0.012,0.015,0.018,0.02,0.022,0.023'
        Capex=Arr '0.006,0.01,0.01,0.01,0.015,0.02,0.024,0.027,0.03,0.032'
        WC=Arr '0.05,0.03,0.03,0.03,0.025,0.02,0.015,0.012,0.008,0.006'
        Other=Arr '0.10,0.115,0.115,0.115,0.10,0.08,0.07,0.055,0.045,0.04'
    },
    [pscustomobject]@{
        ID='O3'; Name='Capacity Rebalance'; Probability=Dec '0.35'
        Components=Arr '12400,11160,10826,10718,10700'
        VolDC=Arr '0.08,0.12,0.15,0.15,0.10,0.08,0.06,0.05,0.04,0.035'
        PxDC=Arr  '-0.10,-0.04,-0.05,-0.05,-0.06,-0.05,-0.04,-0.03,-0.02,-0.015'
        VolEdge=Arr '0.05,0.10,0.12,0.12,0.08,0.06,0.05,0.04,0.03,0.03'
        PxEdge=Arr  '-0.10,-0.04,-0.05,-0.05,-0.06,-0.05,-0.04,-0.03,-0.02,-0.015'
        VolConsumer=Arr '-0.10,0.05,0.05,0.05,0.03,0.03,0.025,0.025,0.02,0.02'
        PxConsumer=Arr  '-0.15,-0.05,-0.05,-0.05,-0.05,-0.04,-0.03,-0.02,-0.015,-0.01'
        GM=Arr '0.62,0.565,0.565,0.565,0.50,0.43,0.36,0.30,0.27,0.25'
        Opex=Arr '0.07,0.07,0.07,0.07,0.075,0.075,0.075,0.08,0.08,0.08'
        Tax=Arr '0.15,0.192,0.192,0.192,0.20,0.21,0.21,0.21,0.21,0.21'
        SBC=Arr '0.014,0.014,0.014,0.014,0.014,0.014,0.015,0.015,0.015,0.015'
        DA=Arr '0.01,0.015,0.015,0.015,0.018,0.02,0.023,0.025,0.026,0.026'
        Capex=Arr '0.007,0.02,0.02,0.02,0.022,0.025,0.028,0.03,0.032,0.033'
        WC=Arr '0.03,0.03,0.03,0.03,0.02,0.015,0.01,0.008,0.007,0.006'
        Other=Arr '0.08,0.115,0.115,0.115,0.09,0.07,0.055,0.04,0.035,0.03'
    },
    [pscustomobject]@{
        ID='O4'; Name='Contract Unwind'; Probability=Dec '0.10'
        Components=Arr '12400,8000,6500,6000,5600'
        VolDC=Arr '-0.10,-0.05,0.15,0.15,0.10,0.08,0.06,0.05,0.04,0.035'
        PxDC=Arr  '-0.20,-0.10,0.05,0.03,0.00,-0.01,-0.01,-0.01,-0.01,-0.01'
        VolEdge=Arr '-0.15,-0.05,0.15,0.15,0.10,0.08,0.06,0.05,0.04,0.03'
        PxEdge=Arr  '-0.20,-0.10,0.05,0.03,0.00,-0.01,-0.01,-0.01,-0.01,-0.01'
        VolConsumer=Arr '-0.15,-0.05,0.10,0.10,0.06,0.05,0.04,0.03,0.025,0.02'
        PxConsumer=Arr  '-0.15,-0.05,0.02,0.02,0.00,-0.01,-0.01,-0.01,-0.01,-0.01'
        GM=Arr '0.18,0.05,0.12,0.20,0.25,0.27,0.25,0.23,0.20,0.18'
        Opex=Arr '0.09,0.07,0.07,0.07,0.07,0.07,0.075,0.075,0.08,0.08'
        Tax=Arr '0.10,0.00,0.05,0.10,0.15,0.18,0.20,0.21,0.21,0.21'
        SBC=Arr '0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015'
        DA=Arr '0.015,0.02,0.02,0.02,0.022,0.023,0.025,0.026,0.027,0.028'
        Capex=Arr '0.015,0.02,0.02,0.02,0.023,0.025,0.028,0.03,0.032,0.033'
        WC=Arr '-0.04,-0.04,0.00,0.005,0.008,0.008,0.007,0.006,0.005,0.004'
        Other=Arr '0.045,0.045,0.05,0.05,0.05,0.045,0.04,0.035,0.03,0.025'
    },
    [pscustomobject]@{
        ID='O5'; Name='Execution Fracture'; Probability=Dec '0.05'
        Components=Arr '12400,10000,8500,7500,7500'
        VolDC=Arr '-0.15,-0.05,0.10,0.12,0.10,0.08,0.06,0.04,0.03,0.03'
        PxDC=Arr  '-0.10,-0.05,0.03,0.03,0.01,0.00,-0.01,-0.01,-0.01,-0.01'
        VolEdge=Arr '-0.20,-0.05,0.10,0.12,0.10,0.08,0.06,0.04,0.03,0.03'
        PxEdge=Arr  '-0.05,-0.05,0.03,0.03,0.01,0.00,-0.01,-0.01,-0.01,-0.01'
        VolConsumer=Arr '-0.15,-0.05,0.08,0.10,0.08,0.06,0.05,0.04,0.03,0.02'
        PxConsumer=Arr  '-0.10,-0.05,0.02,0.02,0.00,0.00,-0.01,-0.01,-0.01,-0.01'
        GM=Arr '0.25,0.133,0.20,0.28,0.32,0.34,0.32,0.28,0.24,0.22'
        Opex=Arr '0.10,0.075,0.075,0.075,0.075,0.075,0.075,0.08,0.08,0.08'
        Tax=Arr '0.15,0.14,0.15,0.18,0.19,0.20,0.21,0.21,0.21,0.21'
        SBC=Arr '0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015,0.015'
        DA=Arr '0.015,0.02,0.02,0.02,0.022,0.023,0.025,0.026,0.027,0.028'
        Capex=Arr '0.02,0.02,0.022,0.024,0.025,0.027,0.03,0.032,0.034,0.035'
        WC=Arr '-0.02,-0.02,0.005,0.01,0.01,0.01,0.008,0.007,0.006,0.005'
        Other=Arr '0.045,0.045,0.055,0.06,0.06,0.055,0.05,0.045,0.04,0.035'
    }
)

function Get-Period1Total($o) {
    return ($o.Components[0] * $Q2RemainingFraction) + $o.Components[1] + $o.Components[2] + $o.Components[3] + ($o.Components[4] * $FY28Q2StubFraction)
}

function Get-EquityValue([object[]]$rows, [decimal]$terminalOwnerCash, [decimal]$rate) {
    $factor = Dec '1'
    $pvExplicit = Dec '0'
    foreach ($row in $rows) {
        $factor = $factor * ((Dec '1') + $rate)
        $pvExplicit += $row.OwnerCash / $factor
    }
    $terminalValue = $terminalOwnerCash / ($rate - $G)
    $pvTerminal = $terminalValue / $factor
    $unfloored = $pvExplicit + $pvTerminal + $ExcessAssets
    $floored = if ($unfloored -lt (Dec '0')) { Dec '0' } else { $unfloored }
    return [pscustomobject]@{PVExplicit=$pvExplicit; TerminalValue=$terminalValue; PVTerminal=$pvTerminal; Unfloored=$unfloored; Floored=$floored; PerShare=$floored/$Shares}
}

function Build-Outcome($o) {
    $rows = @()
    $p1Total = Get-Period1Total $o

    $rawDC = $RunRate.DC * ((Dec '1') + $o.VolDC[0]) * ((Dec '1') + $o.PxDC[0])
    $rawEdge = $RunRate.Edge * ((Dec '1') + $o.VolEdge[0]) * ((Dec '1') + $o.PxEdge[0])
    $rawConsumer = $RunRate.Consumer * ((Dec '1') + $o.VolConsumer[0]) * ((Dec '1') + $o.PxConsumer[0])
    $calibration = $p1Total / ($rawDC + $rawEdge + $rawConsumer)

    $dc = $rawDC * $calibration
    $edge = $rawEdge * $calibration
    $consumer = $rawConsumer * $calibration
    $nwc = $OpeningNWC
    $ppe = $OpeningPPE
    $otherCapital = $OpeningOtherOperatingCapital
    $debt = $OpeningDebt
    $discountFactor = Dec '1'

    for ($i=0; $i -lt 10; $i++) {
        if ($i -gt 0) {
            $dc = $dc * ((Dec '1') + $o.VolDC[$i]) * ((Dec '1') + $o.PxDC[$i])
            $edge = $edge * ((Dec '1') + $o.VolEdge[$i]) * ((Dec '1') + $o.PxEdge[$i])
            $consumer = $consumer * ((Dec '1') + $o.VolConsumer[$i]) * ((Dec '1') + $o.PxConsumer[$i])
        }
        $revenue = $dc + $edge + $consumer
        $grossProfit = $revenue * $o.GM[$i]
        $opex = $revenue * $o.Opex[$i]
        $operatingIncome = $grossProfit - $opex
        $interest = $debt * (Dec '0')
        $pretax = $operatingIncome - $interest
        $taxExpense = $pretax * $o.Tax[$i]
        $netIncome = $pretax - $taxExpense
        $sbc = $revenue * $o.SBC[$i]
        $da = $revenue * $o.DA[$i]
        $capex = $revenue * $o.Capex[$i]
        $wcInvestment = $revenue * $o.WC[$i]
        $otherReinvestment = $revenue * $o.Other[$i]
        $netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        $netBorrowing = $L * $netInvestment
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        $discountFactor = $discountFactor * ((Dec '1') + $R)
        $pvOwnerCash = $ownerCash / $discountFactor
        $debtClose = $debt + $netBorrowing
        $nwc += $wcInvestment
        $ppe += $capex - $da
        $otherCapital += $otherReinvestment
        $investedCapital = $nwc + $ppe + $otherCapital
        $period = $i + 1
        $endDate = (Get-Date '2026-11-15').AddYears($period).ToString('yyyy-MM-dd')
        $priorRevenue = if ($i -eq 0) { $RunRate.DC + $RunRate.Edge + $RunRate.Consumer } else { $rows[$i-1].Revenue }
        $rows += [pscustomobject]@{
            T=$period; EndDate=$endDate; DC=$dc; Edge=$edge; Consumer=$consumer; Revenue=$revenue
            RevenueGrowth=($revenue/$priorRevenue)-(Dec '1'); GM=$o.GM[$i]; OpexMargin=$o.Opex[$i]
            GrossProfit=$grossProfit; Opex=$opex; OperatingIncome=$operatingIncome; Interest=$interest
            TaxRate=$o.Tax[$i]; TaxExpense=$taxExpense; NetIncome=$netIncome; SBC=$sbc
            DA=$da; Capex=$capex; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash
            OwnerCashMargin=$ownerCash/$revenue; DiscountFactor=$discountFactor; PVOwnerCash=$pvOwnerCash
            Debt=$debtClose; NWC=$nwc; PPE=$ppe
            OtherCapital=$otherCapital; InvestedCapital=$investedCapital
        }
        $debt = $debtClose
    }

    $last = $rows[9]
    $terminalRevenue = $last.Revenue * ((Dec '1') + $G)
    $terminalGross = $terminalRevenue * $o.GM[9]
    $terminalOpex = $terminalRevenue * $o.Opex[9]
    $terminalOperatingIncome = $terminalGross - $terminalOpex
    $terminalTax = $terminalOperatingIncome * $o.Tax[9]
    $terminalNI = $terminalOperatingIncome - $terminalTax
    $terminalDA = $terminalRevenue * $o.DA[9]
    $terminalCapex = $terminalRevenue * $o.Capex[9]
    $terminalNWC = $last.NWC * ((Dec '1') + $G)
    $terminalWCInvestment = $terminalNWC - $last.NWC
    $terminalOther = $terminalRevenue * $o.Other[9]
    $terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWCInvestment + $terminalOther
    $terminalNetBorrowing = $L * $terminalNetInvestment
    $terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWCInvestment - $terminalOther + $terminalNetBorrowing
    $terminalIC = $last.InvestedCapital + $terminalNetInvestment
    $terminalReinvestmentRate = $terminalNetInvestment / $terminalNI
    $terminalRONC = $G / $terminalReinvestmentRate
    $terminalRONCBS = ($terminalNI - $last.NetIncome) / $terminalNetInvestment
    $terminalROIC = $terminalNI / (($last.InvestedCapital + $terminalIC)/(Dec '2'))

    # Pre-fade sensitivity: explicit years stay unchanged; terminal ratios are held at period 8.
    $pf = 7
    $pfOpIncome = $terminalRevenue * ($o.GM[$pf] - $o.Opex[$pf])
    $pfNI = $pfOpIncome * ((Dec '1') - $o.Tax[$pf])
    $pfDA = $terminalRevenue * $o.DA[$pf]
    $pfCapex = $terminalRevenue * $o.Capex[$pf]
    $pfWC = $terminalRevenue * $o.WC[$pf]
    $pfOther = $terminalRevenue * $o.Other[$pf]
    $pfOwnerCash = $pfNI + $pfDA - $pfCapex - $pfWC - $pfOther

    $value = Get-EquityValue $rows $terminalOwnerCash $R
    $lowRate = Get-EquityValue $rows $terminalOwnerCash ($R - (Dec '0.01'))
    $highRate = Get-EquityValue $rows $terminalOwnerCash ($R + (Dec '0.01'))
    $preFadeValue = Get-EquityValue $rows $pfOwnerCash $R

    return [pscustomobject]@{
        Outcome=$o; Rows=$rows; P1Total=$p1Total; P1Calibration=$calibration
        Terminal=[pscustomobject]@{
            Revenue=$terminalRevenue; GM=$o.GM[9]; OpexMargin=$o.Opex[9]; NetIncome=$terminalNI
            DA=$terminalDA; Capex=$terminalCapex; NWC=$terminalNWC; WCInvestment=$terminalWCInvestment
            Other=$terminalOther; NetInvestment=$terminalNetInvestment; OwnerCash=$terminalOwnerCash
            ReinvestmentRate=$terminalReinvestmentRate; RONC=$terminalRONC; RONCBS=$terminalRONCBS
            InvestedCapital=$terminalIC; ROIC=$terminalROIC; PreFadeOwnerCash=$pfOwnerCash
        }
        Value=$value; LowRate=$lowRate; HighRate=$highRate; PreFadeValue=$preFadeValue
    }
}

# Known-value tests before any model output.
$testFactor = Dec '1'
1..3 | ForEach-Object { $testFactor = $testFactor * ((Dec '1') + (Dec '0.10')) }
if (((Dec '100')/(Dec '4')) -ne (Dec '25')) { throw 'Decimal division test failed.' }
if ($testFactor -ne (Dec '1.331')) { throw 'Repeated decimal discount-factor test failed.' }
if ($R -ne (Dec '0.0956')) { throw 'Rate addition test failed.' }

$Results = @($Outcomes | ForEach-Object { Build-Outcome $_ })
$probSum = ($Outcomes | ForEach-Object {$_.Probability} | Measure-Object -Sum).Sum
if ($probSum -ne (Dec '1')) { throw "Probabilities do not sum to one: $probSum" }

Write-Output 'KNOWN TESTS: PASS (100/4=25; 1.1^3=1.331; 0.0515+0.0441=0.0956)'
Write-Output ("CONSTANTS|Treasury={0}|ERP={1}|r={2}|g={3}|shares={4}|excess={5}|opening equity={6}|debt={7}|invested capital={8}|L={9}" -f (Pct $Treasury10Y),(Pct $ImpliedERP),(Pct $R),(Pct $G),(Num $Shares),(Num $ExcessAssets),(Num $OpeningEquity),(Num $OpeningDebt),(Num $OpeningInvestedCapital),(Pct $L))
Write-Output ("OPENING_BS|NWC={0}|PPE={1}|other operating capital={2}|IC={3}" -f (Num $OpeningNWC),(Num $OpeningPPE),(Num $OpeningOtherOperatingCapital),(Num $OpeningInvestedCapital))
Write-Output ("HISTORICAL_RETURN_CHECK|normalized TTM NI={0}|opening IC={1}|NI/IC={2}" -f (Num $NormalizedTTMNI),(Num $OpeningInvestedCapital),(Pct $NormalizedTTMReturnCheck))
Write-Output ("JV_FUNDING|gross capex={0}|external={1} ({2})|wafer depreciation={3} ({4})|Sandisk cash={5} ({6})" -f (Num $Q1JVGrossCapex),(Num $Q1JVExternalFunding),(Pct ($Q1JVExternalFunding/$Q1JVGrossCapex)),(Num $Q1JVDepreciationFunding),(Pct ($Q1JVDepreciationFunding/$Q1JVGrossCapex)),(Num $Q1JVCashFunding),(Pct ($Q1JVCashFunding/$Q1JVGrossCapex)))
Write-Output ("TIMING|Q2 remaining={0}|FY28Q2 stub={1}|sum={2}" -f (Pct $Q2RemainingFraction),(Pct $FY28Q2StubFraction),(Pct ($Q2RemainingFraction+$FY28Q2StubFraction)))
Write-Output 'P1_COMPARISON|outcome|forecast revenue|vs Q2 guide annualized|vs Q1 run rate|forecast op margin|Q2 guide op margin|Q1 op margin|forecast PPE capex|Q1 PPE capex annualized|forecast DA|Q1 DA annualized|forecast tax|Q1 tax'
$guideAnnualRevenue = $Q2Midpoint * (Dec '4')
$guideOpMargin = (($Q2Midpoint * (Dec '0.849')) - (Dec '711')) / $Q2Midpoint
$q1RevenueRunRate = Dec '44124'
$q1OpMargin = (Dec '8780') / (Dec '11031')
$q1PPECapexRunRate = Dec '216'
$q1DARunRate = Dec '172'
$q1TaxRate = (Dec '1218') / (Dec '9319')
foreach ($result in $Results) {
    $row = $result.Rows[0]
    Write-Output ("P1C|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}" -f $result.Outcome.ID,(Num $row.Revenue),(Pct (($row.Revenue/$guideAnnualRevenue)-(Dec '1'))),(Pct (($row.Revenue/$q1RevenueRunRate)-(Dec '1'))),(Pct ($row.OperatingIncome/$row.Revenue)),(Pct $guideOpMargin),(Pct $q1OpMargin),(Num $row.Capex),(Num $q1PPECapexRunRate),(Num $row.DA),(Num $q1DARunRate),(Pct $row.TaxRate),(Pct $q1TaxRate))
}

foreach ($result in $Results) {
    $o = $result.Outcome
    Write-Output ''
    Write-Output ("OUTCOME|{0}|{1}|prob={2}|P1={3}|calibration={4}" -f $o.ID,$o.Name,(Pct $o.Probability),(Num $result.P1Total),(Pct ($result.P1Calibration-(Dec '1'))))
    Write-Output 'P1_COMPONENTS|Q2 full guide|Q2 future stub|FY27 Q3|FY27 Q4|FY28 Q1|FY28 Q2 full|FY28 Q2 stub|P1 total'
    Write-Output ("P1_COMPONENTS_VALUES|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}" -f (Num $o.Components[0]),(Num ($o.Components[0]*$Q2RemainingFraction)),(Num $o.Components[1]),(Num $o.Components[2]),(Num $o.Components[3]),(Num $o.Components[4]),(Num ($o.Components[4]*$FY28Q2StubFraction)),(Num $result.P1Total))
    Write-Output 'ASSUMPTIONS|t|DC vol|DC price|Edge vol|Edge price|Consumer vol|Consumer price|GM|Opex|Tax|SBC|DA|Capex|WC inv|Other reinv'
    for ($i=0; $i -lt 10; $i++) {
        Write-Output ("A|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}" -f ($i+1),(Pct $o.VolDC[$i]),(Pct $o.PxDC[$i]),(Pct $o.VolEdge[$i]),(Pct $o.PxEdge[$i]),(Pct $o.VolConsumer[$i]),(Pct $o.PxConsumer[$i]),(Pct $o.GM[$i]),(Pct $o.Opex[$i]),(Pct $o.Tax[$i]),(Pct $o.SBC[$i]),(Pct $o.DA[$i]),(Pct $o.Capex[$i]),(Pct $o.WC[$i]),(Pct $o.Other[$i]))
    }
    Write-Output 'SEGMENTS|t|end|DC|Edge|Consumer|Total|growth'
    foreach ($row in $result.Rows) {
        Write-Output ("S|{0}|{1}|{2}|{3}|{4}|{5}|{6}" -f $row.T,$row.EndDate,(Num $row.DC),(Num $row.Edge),(Num $row.Consumer),(Num $row.Revenue),(Pct $row.RevenueGrowth))
    }
    Write-Output 'INCOME_OCF|t|revenue|gross profit|opex incl SBC|op income|interest|tax|net income|SBC memo|DA|capex|WC inv|other reinv|net borrowing|owner cash|OCF margin|discount factor|PV owner cash'
    foreach ($row in $result.Rows) {
        Write-Output ("I|{0}|{1}|{2}|{3}|{4}|{5}|{6}|{7}|{8}|{9}|{10}|{11}|{12}|{13}|{14}|{15}|{16:N6}|{17}" -f $row.T,(Num $row.Revenue),(Num $row.GrossProfit),(Num $row.Opex),(Num $row.OperatingIncome),(Num $row.Interest),(Num $row.TaxExpense),(Num $row.NetIncome),(Num $row.SBC),(Num $row.DA),(Num $row.Capex),(Num $row.WCInvestment),(Num $row.OtherReinvestment),(Num $row.NetBorrowing),(Num $row.OwnerCash),(Pct $row.OwnerCashMargin),$row.DiscountFactor,(Num $row.PVOwnerCash))
    }
    Write-Output 'OPERATING_BS|t|NWC|net PPE|other operating capital|invested capital|debt'
    foreach ($row in $result.Rows) {
        Write-Output ("B|{0}|{1}|{2}|{3}|{4}|{5}" -f $row.T,(Num $row.NWC),(Num $row.PPE),(Num $row.OtherCapital),(Num $row.InvestedCapital),(Num $row.Debt))
    }
    $t = $result.Terminal
    Write-Output ("TERMINAL|revenue={0}|GM={1}|op margin={2}|NI={3}|DA={4}|capex={5}|NWC={6}|WC inv={7}|other={8}|net investment={9}|owner cash={10}|reinvest rate={11}|RONC={12}|RONC BS={13}|IC={14}|ROIC={15}" -f (Num $t.Revenue),(Pct $t.GM),(Pct ($t.GM-$t.OpexMargin)),(Num $t.NetIncome),(Num $t.DA),(Num $t.Capex),(Num $t.NWC),(Num $t.WCInvestment),(Num $t.Other),(Num $t.NetInvestment),(Num $t.OwnerCash),(Pct $t.ReinvestmentRate),(Pct $t.RONC),(Pct $t.RONCBS),(Num $t.InvestedCapital),(Pct $t.ROIC))
    Write-Output ("VALUE|PV explicit={0}|TV10={1}|PV TV={2}|excess={3}|unfloored equity={4}|per share={5}|r-100bp={6}|r+100bp={7}|pre-fade={8}|zero-borrow={9}" -f (Num $result.Value.PVExplicit),(Num $result.Value.TerminalValue),(Num $result.Value.PVTerminal),(Num $ExcessAssets),(Num $result.Value.Unfloored),('{0:N2}' -f $result.Value.PerShare),('{0:N2}' -f $result.LowRate.PerShare),('{0:N2}' -f $result.HighRate.PerShare),('{0:N2}' -f $result.PreFadeValue.PerShare),('{0:N2}' -f $result.Value.PerShare))
}

$weighted = Dec '0'
foreach ($result in $Results) { $weighted += $result.Outcome.Probability * $result.Value.PerShare }
Write-Output ''
Write-Output ("WEIGHTED|{0:N2}" -f $weighted)
foreach ($result in $Results) {
    Write-Output ("OUTCOME_TABLE|{0}|{1}|{2}|{3:N2}" -f $result.Outcome.ID,$result.Outcome.Name,(Pct $result.Outcome.Probability),$result.Value.PerShare)
}
