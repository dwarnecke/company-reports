# StandardAero (SARO) model-stage DCF
# Valuation date: 2026-11-15. USD millions except per-share values and ratios.
# All core arithmetic uses [decimal]. No intermediate rounding is used for values.

$ErrorActionPreference = 'Stop'

# Arithmetic test required by policy.
$arithmeticTest = (([decimal]100 + [decimal]20) / [decimal]2)
if ($arithmeticTest -ne [decimal]60) { throw 'Decimal arithmetic smoke test failed.' }

# Common constants.
$valuationDate = [datetime]'2026-11-15'
$treasury10Y = [decimal]0.0515     # 2026-11-13 Treasury nominal 10-year par yield
$impliedERP = [decimal]0.0441      # 2026-11-01 Damodaran TTM adjusted-payout ERP
$r = $treasury10Y + $impliedERP
$shares = [decimal]328.498879
$excessAssets = [decimal]91.329
$openingDebt = [decimal]2499.233
$openingInvestedCapital = [decimal]5109.067
$openingNWC = [decimal]1669.515
$openingLongOperatingAssets = $openingInvestedCapital - $openingNWC
$L = $openingDebt / $openingInvestedCapital
$taxRate = [decimal]0.24
$sbcPct = [decimal]0.003                 # TTM SBC/revenue was 0.297%; retained in owner earnings
$normalizedOtherRecurringPct = [decimal]0.002 # recurrent integration/other adjusted items; not added back

# Period-1 construction from the remaining 46 days of Q4 2026 plus 319 days of 2027.
$remainingQ4Fraction = [decimal]46 / [decimal]92
$first2027Fraction = [decimal]319 / [decimal]365
$fy2026EngineGuidanceMid = [decimal]5820.000
$fy2026CRSGuidanceMid = [decimal]765.000
$ytd2026Engine = [decimal]4220.985
$ytd2026CRS = [decimal]563.014
$q4EngineGuidanceMid = $fy2026EngineGuidanceMid - $ytd2026Engine
$q4CRSGuidanceMid = $fy2026CRSGuidanceMid - $ytd2026CRS

$interestRates = @(
    [decimal]0.057, [decimal]0.057, [decimal]0.057,
    [decimal]0.060, [decimal]0.060, [decimal]0.060, [decimal]0.060,
    [decimal]0.060, [decimal]0.060, [decimal]0.060
)

function D([string]$value) { return [decimal]$value }

function New-Scenario {
    param(
        [string]$ID, [string]$Name, [decimal]$Probability, [decimal]$TerminalGrowth,
        [decimal]$FY27EngineGrowth, [decimal]$FY27CRSGrowth,
        [decimal[]]$EngineGrowth, [decimal[]]$CRSGrowth,
        [decimal[]]$EngineMargin, [decimal[]]$CRSMargin, [decimal[]]$CorporatePct,
        [decimal[]]$DAPct, [decimal[]]$CapexPct, [decimal[]]$NWCPct,
        [decimal[]]$OtherReinvestmentPct
    )
    foreach ($a in @($EngineGrowth,$CRSGrowth)) { if ($a.Count -ne 9) { throw "$ID growth arrays must have 9 values" } }
    foreach ($a in @($EngineMargin,$CRSMargin,$CorporatePct,$DAPct,$CapexPct,$NWCPct,$OtherReinvestmentPct)) {
        if ($a.Count -ne 10) { throw "$ID ratio arrays must have 10 values" }
    }
    return [pscustomobject]@{
        ID=$ID; Name=$Name; Probability=$Probability; TerminalGrowth=$TerminalGrowth
        FY27EngineGrowth=$FY27EngineGrowth; FY27CRSGrowth=$FY27CRSGrowth
        EngineGrowth=$EngineGrowth; CRSGrowth=$CRSGrowth
        EngineMargin=$EngineMargin; CRSMargin=$CRSMargin; CorporatePct=$CorporatePct
        DAPct=$DAPct; CapexPct=$CapexPct; NWCPct=$NWCPct
        OtherReinvestmentPct=$OtherReinvestmentPct
    }
}

$scenarios = @(
    (New-Scenario -ID 'O1' -Name 'Platform flywheel' -Probability (D '0.28') -TerminalGrowth (D '0.025') `
        -FY27EngineGrowth (D '0.105') -FY27CRSGrowth (D '0.120') `
        -EngineGrowth @((D '0.095'),(D '0.085'),(D '0.075'),(D '0.065'),(D '0.055'),(D '0.047'),(D '0.040'),(D '0.034'),(D '0.030')) `
        -CRSGrowth @((D '0.110'),(D '0.100'),(D '0.090'),(D '0.080'),(D '0.070'),(D '0.060'),(D '0.050'),(D '0.040'),(D '0.035')) `
        -EngineMargin @((D '0.150'),(D '0.153'),(D '0.156'),(D '0.159'),(D '0.162'),(D '0.157'),(D '0.151'),(D '0.144'),(D '0.137'),(D '0.130')) `
        -CRSMargin @((D '0.275'),(D '0.282'),(D '0.290'),(D '0.295'),(D '0.300'),(D '0.282'),(D '0.265'),(D '0.247'),(D '0.230'),(D '0.210')) `
        -CorporatePct @((D '0.0165'),(D '0.0164'),(D '0.0163'),(D '0.0162'),(D '0.0160'),(D '0.0159'),(D '0.0158'),(D '0.0156'),(D '0.0153'),(D '0.0150')) `
        -DAPct @((D '0.031'),(D '0.0305'),(D '0.030'),(D '0.0295'),(D '0.029'),(D '0.028'),(D '0.027'),(D '0.0265'),(D '0.026'),(D '0.025')) `
        -CapexPct @((D '0.017'),(D '0.018'),(D '0.019'),(D '0.019'),(D '0.018'),(D '0.018'),(D '0.018'),(D '0.0175'),(D '0.017'),(D '0.017')) `
        -NWCPct @((D '0.250'),(D '0.245'),(D '0.240'),(D '0.235'),(D '0.230'),(D '0.225'),(D '0.218'),(D '0.212'),(D '0.205'),(D '0.200')) `
        -OtherReinvestmentPct @((D '0.012'),(D '0.012'),(D '0.013'),(D '0.014'),(D '0.015'),(D '0.018'),(D '0.022'),(D '0.025'),(D '0.028'),(D '0.030'))),

    (New-Scenario -ID 'O2' -Name 'Diversified conversion' -Probability (D '0.40') -TerminalGrowth (D '0.025') `
        -FY27EngineGrowth (D '0.070') -FY27CRSGrowth (D '0.080') `
        -EngineGrowth @((D '0.070'),(D '0.065'),(D '0.060'),(D '0.055'),(D '0.050'),(D '0.045'),(D '0.040'),(D '0.035'),(D '0.030')) `
        -CRSGrowth @((D '0.080'),(D '0.075'),(D '0.070'),(D '0.060'),(D '0.055'),(D '0.050'),(D '0.045'),(D '0.040'),(D '0.033')) `
        -EngineMargin @((D '0.145'),(D '0.147'),(D '0.149'),(D '0.151'),(D '0.152'),(D '0.147'),(D '0.141'),(D '0.135'),(D '0.130'),(D '0.125')) `
        -CRSMargin @((D '0.265'),(D '0.270'),(D '0.273'),(D '0.275'),(D '0.275'),(D '0.260'),(D '0.245'),(D '0.230'),(D '0.215'),(D '0.200')) `
        -CorporatePct @((D '0.0165'),(D '0.0164'),(D '0.0163'),(D '0.0162'),(D '0.0160'),(D '0.0160'),(D '0.0160'),(D '0.0160'),(D '0.0160'),(D '0.0160')) `
        -DAPct @((D '0.031'),(D '0.0305'),(D '0.030'),(D '0.0295'),(D '0.029'),(D '0.0285'),(D '0.028'),(D '0.0275'),(D '0.027'),(D '0.026')) `
        -CapexPct @((D '0.016'),(D '0.0165'),(D '0.017'),(D '0.017'),(D '0.017'),(D '0.017'),(D '0.017'),(D '0.017'),(D '0.017'),(D '0.017')) `
        -NWCPct @((D '0.260'),(D '0.255'),(D '0.250'),(D '0.245'),(D '0.240'),(D '0.236'),(D '0.232'),(D '0.228'),(D '0.224'),(D '0.220')) `
        -OtherReinvestmentPct @((D '0.010'),(D '0.011'),(D '0.012'),(D '0.013'),(D '0.014'),(D '0.017'),(D '0.020'),(D '0.022'),(D '0.024'),(D '0.025'))),

    (New-Scenario -ID 'O3' -Name 'Reinvestment treadmill' -Probability (D '0.21') -TerminalGrowth (D '0.025') `
        -FY27EngineGrowth (D '0.090') -FY27CRSGrowth (D '0.100') `
        -EngineGrowth @((D '0.085'),(D '0.080'),(D '0.070'),(D '0.060'),(D '0.055'),(D '0.050'),(D '0.045'),(D '0.040'),(D '0.032')) `
        -CRSGrowth @((D '0.090'),(D '0.085'),(D '0.075'),(D '0.065'),(D '0.058'),(D '0.052'),(D '0.047'),(D '0.040'),(D '0.034')) `
        -EngineMargin @((D '0.140'),(D '0.142'),(D '0.144'),(D '0.145'),(D '0.145'),(D '0.140'),(D '0.135'),(D '0.130'),(D '0.125'),(D '0.120')) `
        -CRSMargin @((D '0.255'),(D '0.258'),(D '0.260'),(D '0.260'),(D '0.260'),(D '0.245'),(D '0.230'),(D '0.215'),(D '0.200'),(D '0.190')) `
        -CorporatePct @((D '0.017'),(D '0.017'),(D '0.017'),(D '0.017'),(D '0.017'),(D '0.0172'),(D '0.0174'),(D '0.0176'),(D '0.0178'),(D '0.018')) `
        -DAPct @((D '0.031'),(D '0.0308'),(D '0.0305'),(D '0.030'),(D '0.0295'),(D '0.029'),(D '0.0285'),(D '0.028'),(D '0.0275'),(D '0.027')) `
        -CapexPct @((D '0.018'),(D '0.0185'),(D '0.019'),(D '0.019'),(D '0.019'),(D '0.019'),(D '0.0185'),(D '0.018'),(D '0.018'),(D '0.018')) `
        -NWCPct @((D '0.280'),(D '0.282'),(D '0.283'),(D '0.283'),(D '0.282'),(D '0.280'),(D '0.278'),(D '0.275'),(D '0.272'),(D '0.270')) `
        -OtherReinvestmentPct @((D '0.018'),(D '0.019'),(D '0.020'),(D '0.021'),(D '0.022'),(D '0.023'),(D '0.024'),(D '0.025'),(D '0.025'),(D '0.025'))),

    (New-Scenario -ID 'O4' -Name 'OEM squeeze' -Probability (D '0.09') -TerminalGrowth (D '0.015') `
        -FY27EngineGrowth (D '-0.020') -FY27CRSGrowth (D '-0.040') `
        -EngineGrowth @((D '-0.020'),(D '-0.010'),(D '0.000'),(D '0.010'),(D '0.015'),(D '0.020'),(D '0.020'),(D '0.020'),(D '0.017')) `
        -CRSGrowth @((D '-0.040'),(D '-0.020'),(D '0.000'),(D '0.010'),(D '0.015'),(D '0.020'),(D '0.022'),(D '0.022'),(D '0.018')) `
        -EngineMargin @((D '0.120'),(D '0.117'),(D '0.114'),(D '0.110'),(D '0.108'),(D '0.104'),(D '0.100'),(D '0.096'),(D '0.093'),(D '0.090')) `
        -CRSMargin @((D '0.220'),(D '0.215'),(D '0.210'),(D '0.205'),(D '0.200'),(D '0.190'),(D '0.180'),(D '0.170'),(D '0.160'),(D '0.150')) `
        -CorporatePct @((D '0.019'),(D '0.019'),(D '0.019'),(D '0.0192'),(D '0.0194'),(D '0.0196'),(D '0.0198'),(D '0.020'),(D '0.020'),(D '0.020')) `
        -DAPct @((D '0.032'),(D '0.032'),(D '0.032'),(D '0.0318'),(D '0.0315'),(D '0.0312'),(D '0.031'),(D '0.0305'),(D '0.030'),(D '0.030')) `
        -CapexPct @((D '0.013'),(D '0.013'),(D '0.013'),(D '0.0135'),(D '0.014'),(D '0.014'),(D '0.0145'),(D '0.015'),(D '0.015'),(D '0.015')) `
        -NWCPct @((D '0.270'),(D '0.270'),(D '0.268'),(D '0.265'),(D '0.263'),(D '0.260'),(D '0.258'),(D '0.255'),(D '0.252'),(D '0.250')) `
        -OtherReinvestmentPct @((D '0.005'),(D '0.005'),(D '0.005'),(D '0.006'),(D '0.006'),(D '0.006'),(D '0.007'),(D '0.007'),(D '0.008'),(D '0.008')))
)

function Get-OperatingForecast {
    param([pscustomobject]$Scenario, [bool]$PreFadeSensitivity=$false)

    $engineRevenue = @()
    $crsRevenue = @()
    $engineRevenue += (($q4EngineGuidanceMid * $remainingQ4Fraction) + ($fy2026EngineGuidanceMid * ([decimal]1 + $Scenario.FY27EngineGrowth) * $first2027Fraction))
    $crsRevenue += (($q4CRSGuidanceMid * $remainingQ4Fraction) + ($fy2026CRSGuidanceMid * ([decimal]1 + $Scenario.FY27CRSGrowth) * $first2027Fraction))
    for ($i=1; $i -lt 10; $i++) {
        $engineRevenue += ($engineRevenue[$i-1] * ([decimal]1 + $Scenario.EngineGrowth[$i-1]))
        $crsRevenue += ($crsRevenue[$i-1] * ([decimal]1 + $Scenario.CRSGrowth[$i-1]))
    }

    $operating = @()
    for ($i=0; $i -lt 10; $i++) {
        $ratioIndex = $i
        if ($PreFadeSensitivity -and $i -ge 5) { $ratioIndex = 4 }
        $revenue = $engineRevenue[$i] + $crsRevenue[$i]
        $segmentEBITDA = ($engineRevenue[$i] * $Scenario.EngineMargin[$ratioIndex]) + ($crsRevenue[$i] * $Scenario.CRSMargin[$ratioIndex])
        $corporate = $revenue * $Scenario.CorporatePct[$ratioIndex]
        # Segment margins and corporate cost are reported on an adjusted basis. Deduct SBC and a
        # normalized recurring share of integration/other adjustments so owner earnings retain them.
        $sbc = $revenue * $sbcPct
        $normalizedOtherRecurring = $revenue * $normalizedOtherRecurringPct
        $ebitda = $segmentEBITDA - $corporate - $sbc - $normalizedOtherRecurring
        $da = $revenue * $Scenario.DAPct[$ratioIndex]
        $ebit = $ebitda - $da
        $nopat = $ebit * ([decimal]1 - $taxRate)
        $operating += [pscustomobject]@{
            Period=$i+1; EndDate=$valuationDate.AddYears($i+1); EngineRevenue=$engineRevenue[$i]; CRSRevenue=$crsRevenue[$i]
            Revenue=$revenue; EngineMargin=$Scenario.EngineMargin[$ratioIndex]; CRSMargin=$Scenario.CRSMargin[$ratioIndex]
            CorporatePct=$Scenario.CorporatePct[$ratioIndex]; SBC=$sbc; NormalizedOtherRecurring=$normalizedOtherRecurring
            EBITDA=$ebitda; DA=$da; EBIT=$ebit; NOPAT=$nopat
            CapexPct=$Scenario.CapexPct[$ratioIndex]; NWCPct=$Scenario.NWCPct[$ratioIndex]
            OtherReinvestmentPct=$Scenario.OtherReinvestmentPct[$ratioIndex]
        }
    }
    return ,$operating
}

function Build-Schedule {
    param([pscustomobject]$Scenario, [bool]$ZeroNetBorrowing=$false, [bool]$PreFadeSensitivity=$false)

    $operating = Get-OperatingForecast -Scenario $Scenario -PreFadeSensitivity $PreFadeSensitivity
    # Prevent unsupported terminal excess returns: by P10, operating invested capital is at least NOPAT/r.
    $targetIC10 = $operating[9].NOPAT / $r

    $rows = @()
    $debt = $openingDebt
    $nwc = $openingNWC
    $longAssets = $openingLongOperatingAssets
    $investedCapital = $openingInvestedCapital
    $df = [decimal]1
    $pvOwnerCash = [decimal]0
    $pvOwnerCashZeroBorrow = [decimal]0

    for ($i=0; $i -lt 10; $i++) {
        $op = $operating[$i]
        $openingDebtForInterest = $debt
        $interest = $openingDebtForInterest * $interestRates[$i]
        $pretax = $op.EBIT - $interest
        $tax = if ($pretax -gt 0) { $pretax * $taxRate } else { [decimal]0 }
        $netIncome = $pretax - $tax
        $capex = $op.Revenue * $op.CapexPct
        $endingNWC = $op.Revenue * $op.NWCPct
        $wcInvestment = $endingNWC - $nwc
        $baseOther = $op.Revenue * $op.OtherReinvestmentPct

        # In years 6-10, add reinvestment where necessary to fade balance-sheet ROIC to no more than r.
        $other = $baseOther
        if ($i -ge 5) {
            $targetPathIC = $rows[4].InvestedCapital + (($targetIC10 - $rows[4].InvestedCapital) * ([decimal]($i - 4) / [decimal]5))
            $requiredOther = $targetPathIC - $investedCapital - ($capex - $op.DA + $wcInvestment)
            if ($requiredOther -gt $other) { $other = $requiredOther }
        }
        $netInvestment = $capex - $op.DA + $wcInvestment + $other
        $netBorrowing = if ($ZeroNetBorrowing) { [decimal]0 } else { $L * $netInvestment }
        $ownerCashPreFinancing = $netIncome + $op.DA - $capex - $wcInvestment - $other
        $ownerCash = $ownerCashPreFinancing + $netBorrowing

        $longAssets = $longAssets + $capex - $op.DA + $other
        $nwc = $endingNWC
        $investedCapital = $nwc + $longAssets
        $debt = $debt + $netBorrowing

        $df = $df * ([decimal]1 + $r)
        $discountedOwnerCash = $ownerCash / $df
        $discountedPreFinancing = $ownerCashPreFinancing / $df
        $pvOwnerCash += $discountedOwnerCash
        $pvOwnerCashZeroBorrow += $discountedPreFinancing

        $rows += [pscustomobject]@{
            Period=$op.Period; EndDate=$op.EndDate; EngineRevenue=$op.EngineRevenue; EngineMargin=$op.EngineMargin
            CRSRevenue=$op.CRSRevenue; CRSMargin=$op.CRSMargin; Revenue=$op.Revenue
            SBC=$op.SBC; NormalizedOtherRecurring=$op.NormalizedOtherRecurring
            EBITDA=$op.EBITDA; EBITDAMargin=$op.EBITDA/$op.Revenue; DA=$op.DA; EBIT=$op.EBIT; Interest=$interest; Tax=$tax; NetIncome=$netIncome
            Capex=$capex; WCInvestment=$wcInvestment; OtherReinvestment=$other; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCashPreFinancing=$ownerCashPreFinancing; OwnerCash=$ownerCash; NWC=$nwc; LongOperatingAssets=$longAssets
            InvestedCapital=$investedCapital; Debt=$debt; DiscountFactor=$df; DiscountedOwnerCash=$discountedOwnerCash
        }
    }

    # Terminal year (one year beyond P10) uses P10 ratios and terminal growth.
    $p10op = $operating[9]
    $p10 = $rows[9]
    $termEngineRevenue = $p10op.EngineRevenue * ([decimal]1 + $Scenario.TerminalGrowth)
    $termCRSRevenue = $p10op.CRSRevenue * ([decimal]1 + $Scenario.TerminalGrowth)
    $termRevenue = $termEngineRevenue + $termCRSRevenue
    $termSegmentEBITDA = ($termEngineRevenue * $p10op.EngineMargin) + ($termCRSRevenue * $p10op.CRSMargin)
    $termCorporate = $termRevenue * $p10op.CorporatePct
    $termSBC = $termRevenue * $sbcPct
    $termNormalizedOtherRecurring = $termRevenue * $normalizedOtherRecurringPct
    $termEBITDA = $termSegmentEBITDA - $termCorporate - $termSBC - $termNormalizedOtherRecurring
    $termDA = $termRevenue * ($p10op.DA / $p10op.Revenue)
    $termEBIT = $termEBITDA - $termDA
    $termNOPAT = $termEBIT * ([decimal]1 - $taxRate)
    $termInterest = $p10.Debt * $interestRates[9]
    $termPretax = $termEBIT - $termInterest
    $termTax = if ($termPretax -gt 0) { $termPretax * $taxRate } else { [decimal]0 }
    $termNetIncome = $termPretax - $termTax
    $termCapex = $termRevenue * $p10op.CapexPct
    $termNWC = $termRevenue * $p10op.NWCPct
    $termWCInvestment = $termNWC - $p10.NWC
    $requiredTermNetInvestment = ($termNOPAT * $Scenario.TerminalGrowth) / $r
    $termOther = $requiredTermNetInvestment - ($termCapex - $termDA + $termWCInvestment)
    if ($termOther -lt 0) { $termOther = [decimal]0 }
    $termNetInvestment = $termCapex - $termDA + $termWCInvestment + $termOther
    $termNetBorrowing = if ($ZeroNetBorrowing) { [decimal]0 } else { $L * $termNetInvestment }
    $termOwnerCashPreFinancing = $termNetIncome + $termDA - $termCapex - $termWCInvestment - $termOther
    $termOwnerCash = $termOwnerCashPreFinancing + $termNetBorrowing
    $termEndingIC = $p10.InvestedCapital + $termNetInvestment
    $termReinvestmentRate = if ($termNOPAT -ne 0) { $termNetInvestment / $termNOPAT } else { [decimal]0 }
    $termRONIC = if ($termReinvestmentRate -ne 0) { $Scenario.TerminalGrowth / $termReinvestmentRate } else { [decimal]0 }
    $termBalanceROIC = if ($termEndingIC -ne 0) { $termNOPAT / $termEndingIC } else { [decimal]0 }

    $terminalValue = $termOwnerCash / ($r - $Scenario.TerminalGrowth)
    $terminalValueZeroBorrow = $termOwnerCashPreFinancing / ($r - $Scenario.TerminalGrowth)
    $pvTerminal = $terminalValue / $p10.DiscountFactor
    $pvTerminalZeroBorrow = $terminalValueZeroBorrow / $p10.DiscountFactor
    $equityValueUnfloored = $pvOwnerCash + $pvTerminal + $excessAssets
    $equityValue = if ($equityValueUnfloored -gt 0) { $equityValueUnfloored } else { [decimal]0 }
    $equityValueZeroBorrowUnfloored = $pvOwnerCashZeroBorrow + $pvTerminalZeroBorrow + $excessAssets
    $equityValueZeroBorrow = if ($equityValueZeroBorrowUnfloored -gt 0) { $equityValueZeroBorrowUnfloored } else { [decimal]0 }

    return [pscustomobject]@{
        Scenario=$Scenario; Rows=$rows; Terminal=[pscustomobject]@{
            Revenue=$termRevenue; EBITDA=$termEBITDA; EBITDAMargin=$termEBITDA/$termRevenue; SBC=$termSBC
            NormalizedOtherRecurring=$termNormalizedOtherRecurring; DA=$termDA; Capex=$termCapex
            NWC=$termNWC; WCInvestment=$termWCInvestment; OtherReinvestment=$termOther; NetInvestment=$termNetInvestment
            NetBorrowing=$termNetBorrowing; NOPAT=$termNOPAT; NetIncome=$termNetIncome; OwnerCashPreFinancing=$termOwnerCashPreFinancing
            OwnerCash=$termOwnerCash; EndingInvestedCapital=$termEndingIC; ReinvestmentRate=$termReinvestmentRate
            RONIC=$termRONIC; BalanceROIC=$termBalanceROIC; Growth=$Scenario.TerminalGrowth
        }
        PVExplicit=$pvOwnerCash; PVTerminal=$pvTerminal; EquityValueUnfloored=$equityValueUnfloored; EquityValue=$equityValue
        PerShare=$equityValue/$shares; PVExplicitZeroBorrow=$pvOwnerCashZeroBorrow; PVTerminalZeroBorrow=$pvTerminalZeroBorrow
        EquityValueZeroBorrowUnfloored=$equityValueZeroBorrowUnfloored; EquityValueZeroBorrow=$equityValueZeroBorrow
        PerShareZeroBorrow=$equityValueZeroBorrow/$shares
    }
}

function Get-ValueAtRate {
    param([pscustomobject]$Model, [decimal]$DiscountRate, [bool]$ZeroBorrow=$false)
    $df=[decimal]1; $pv=[decimal]0
    foreach ($row in $Model.Rows) {
        $df = $df * ([decimal]1 + $DiscountRate)
        $cf = if ($ZeroBorrow) { $row.OwnerCashPreFinancing } else { $row.OwnerCash }
        $pv += $cf / $df
    }
    $termCF = if ($ZeroBorrow) { $Model.Terminal.OwnerCashPreFinancing } else { $Model.Terminal.OwnerCash }
    $tv = $termCF / ($DiscountRate - $Model.Scenario.TerminalGrowth)
    $value = $pv + ($tv / $df) + $excessAssets
    if ($value -lt 0) { $value = [decimal]0 }
    return $value / $shares
}

$models = @{}
$zeroBorrowModels = @{}
$prefadeModels = @{}
foreach ($scenario in $scenarios) {
    $models[$scenario.ID] = Build-Schedule -Scenario $scenario
    $zeroBorrowModels[$scenario.ID] = Build-Schedule -Scenario $scenario -ZeroNetBorrowing $true
    $prefadeModels[$scenario.ID] = Build-Schedule -Scenario $scenario -PreFadeSensitivity $true
}

# O5 debt restructuring: pre-event operating receipts through the 2029 refinancing window,
# no new borrowing, no common recovery. Excess assets are available once and then consumed.
$o5Revenue = @((D '6168'),(D '5242.8'),(D '4456.38'))
$o5EBITDAMargin = @((D '0.070'),(D '0.025'),(D '-0.020'))
$o5DAPct = @((D '0.033'),(D '0.034'),(D '0.035'))
$o5CapexPct = @((D '0.008'),(D '0.006'),(D '0.004'))
$o5WCCashFlow = @((D '220'),(D '0'),(D '-100')) # growth funding, then only a partial distress release
$o5Other = @((D '30'),(D '10'),(D '0'))
$o5Debt = $openingDebt
$o5Rows=@(); $o5df=[decimal]1; $o5pv=[decimal]0
for ($i=0; $i -lt 3; $i++) {
    $ebitda=$o5Revenue[$i]*$o5EBITDAMargin[$i]
    $da=$o5Revenue[$i]*$o5DAPct[$i]
    $ebit=$ebitda-$da
    $interest=$o5Debt*$interestRates[$i]
    $pretax=$ebit-$interest
    $tax=[decimal]0
    $ni=$pretax
    $capex=$o5Revenue[$i]*$o5CapexPct[$i]
    $ownerCash=$ni+$da-$capex-$o5WCCashFlow[$i]-$o5Other[$i]
    $o5df=$o5df*([decimal]1+$r)
    $discounted=$ownerCash/$o5df
    $o5pv+=$discounted
    $o5Rows += [pscustomobject]@{Period=$i+1;EndDate=$valuationDate.AddYears($i+1);Revenue=$o5Revenue[$i];EBITDA=$ebitda;DA=$da;EBIT=$ebit;Interest=$interest;Tax=$tax;NetIncome=$ni;Capex=$capex;WCInvestment=$o5WCCashFlow[$i];OtherReinvestment=$o5Other[$i];NetBorrowing=[decimal]0;OwnerCash=$ownerCash;DiscountedOwnerCash=$discounted;Debt=$o5Debt}
}
$o5Recovery=[decimal]0
$o5Unfloored=$o5pv+$excessAssets+$o5Recovery
$o5EquityValue=if($o5Unfloored -gt 0){$o5Unfloored}else{[decimal]0}
$o5PerShare=$o5EquityValue/$shares

# Results and verification.
$summary=@()
foreach($scenario in $scenarios){
    $m=$models[$scenario.ID]
    $summary += [pscustomobject]@{
        ID=$scenario.ID; Name=$scenario.Name; Probability=$scenario.Probability; PerShare=$m.PerShare
        PVExplicit=$m.PVExplicit; PVTerminal=$m.PVTerminal; ExcessAssets=$excessAssets
        EquityValueUnfloored=$m.EquityValueUnfloored; EquityValue=$m.EquityValue
        PerShareZeroBorrow=$zeroBorrowModels[$scenario.ID].PerShare; PerShareRateMinus100bp=(Get-ValueAtRate -Model $m -DiscountRate ($r-(D '0.01')))
        PVExplicitZeroBorrow=$zeroBorrowModels[$scenario.ID].PVExplicit
        PVTerminalZeroBorrow=$zeroBorrowModels[$scenario.ID].PVTerminal
        PerShareRatePlus100bp=(Get-ValueAtRate -Model $m -DiscountRate ($r+(D '0.01')))
        PreFadePerShare=$prefadeModels[$scenario.ID].PerShare
        TerminalRONIC=$m.Terminal.RONIC; TerminalBalanceROIC=$m.Terminal.BalanceROIC
    }
}
$summary += [pscustomobject]@{ID='O5';Name='Debt restructuring';Probability=(D '0.02');PerShare=$o5PerShare
    PVExplicit=$o5pv;PVTerminal=$o5Recovery;ExcessAssets=$excessAssets;EquityValueUnfloored=$o5Unfloored;EquityValue=$o5EquityValue
    PerShareZeroBorrow=$o5PerShare;PVExplicitZeroBorrow=$o5pv;PVTerminalZeroBorrow=$o5Recovery
    PerShareRateMinus100bp=$o5PerShare;PerShareRatePlus100bp=$o5PerShare;PreFadePerShare=$o5PerShare;TerminalRONIC=[decimal]0;TerminalBalanceROIC=[decimal]0}
$probabilitySum=($summary|Measure-Object Probability -Sum).Sum
if([math]::Abs([double]($probabilitySum-(D '1'))) -gt 0.000000001){throw "Probabilities sum to $probabilitySum"}
$weightedPerShare=[decimal]0
foreach($item in $summary){$weightedPerShare += $item.Probability*$item.PerShare}

# Machine-readable audit outputs. These are regenerated on every run.
$summary | Export-Csv -LiteralPath '.\03-model-summary.csv' -NoTypeInformation
foreach($scenario in $scenarios){
    $models[$scenario.ID].Rows | Export-Csv -LiteralPath ('.\03-model-{0}-schedule.csv' -f $scenario.ID.ToLower()) -NoTypeInformation
    $models[$scenario.ID].Terminal | Export-Csv -LiteralPath ('.\03-model-{0}-terminal.csv' -f $scenario.ID.ToLower()) -NoTypeInformation
}
$o5Rows | Export-Csv -LiteralPath '.\03-model-o5-schedule.csv' -NoTypeInformation

Write-Output ("Arithmetic test: {0:N3}" -f $arithmeticTest)
Write-Output ("r = {0:N4} + {1:N4} = {2:N4} ({3:N2}%)" -f $treasury10Y,$impliedERP,$r,($r*100))
Write-Output ("L = {0:N6} / {1:N6} = {2:N9} ({3:N3}%)" -f $openingDebt,$openingInvestedCapital,$L,($L*100))
Write-Output ("Probability sum: {0:N9}; weighted per-share value: {1:N4}" -f $probabilitySum,$weightedPerShare)
Write-Output ''
$summary | Format-Table ID,Name,Probability,PerShare,PerShareZeroBorrow,PerShareRateMinus100bp,PerShareRatePlus100bp,PreFadePerShare,TerminalRONIC,TerminalBalanceROIC -AutoSize
Write-Output ''
foreach($scenario in $scenarios){
    Write-Output ("--- {0} {1} ---" -f $scenario.ID,$scenario.Name)
    $models[$scenario.ID].Rows | Select-Object Period,@{N='End';E={$_.EndDate.ToString('yyyy-MM-dd')}},Revenue,SBC,NormalizedOtherRecurring,EBITDA,DA,EBIT,Interest,Tax,NetIncome,Capex,WCInvestment,OtherReinvestment,NetBorrowing,OwnerCash,NWC,InvestedCapital,Debt,DiscountedOwnerCash | Format-Table -AutoSize
    $models[$scenario.ID].Terminal | Format-List
}
Write-Output '--- O5 Debt restructuring ---'
$o5Rows | Format-Table -AutoSize
Write-Output ("O5 PV pre-event owner cash={0:N3}; recovery={1:N3}; excess assets={2:N3}; unfloored equity={3:N3}; floored per share={4:N4}" -f $o5pv,$o5Recovery,$excessAssets,$o5Unfloored,$o5PerShare)
