$ErrorActionPreference = 'Stop'

# Independent refutation recomputation for lululemon. USD millions except
# percentages and per-share values. Inputs are restated from the cited filings
# and the published model driver tables; no modeled schedule is imported.

Write-Output "Arithmetic control: $([decimal]1 + [decimal]2)"

[decimal]$treasury10Y = 0.0510
[decimal]$impliedERP = 0.0441
[decimal]$r = $treasury10Y + $impliedERP
[decimal]$shares = 110.731025
[decimal]$excessAssets = 181.837

# Filing-derived TTM baseline: FY2025 + H1 FY2026 - H1 FY2025.
$fy = [ordered]@{ Revenue=[decimal]11102.600; NI=[decimal]1579.183; DA=[decimal]496.228; Capex=[decimal]680.802; WC=[decimal]25.261; Other=[decimal]70.351 }
$cy = [ordered]@{ Revenue=[decimal]4887.234; NI=[decimal]524.271; DA=[decimal]277.667; Capex=[decimal]277.056; WC=[decimal]129.817; Other=[decimal]40.626 }
$py = [ordered]@{ Revenue=[decimal]4895.879; NI=[decimal]685.477; DA=[decimal]234.244; Capex=[decimal]330.161; WC=[decimal]377.031; Other=[decimal]33.330 }
$ttm = [ordered]@{}
foreach ($key in $fy.Keys) { $ttm[$key] = $fy[$key] + $cy[$key] - $py[$key] }
$ttmOwnerCash = $ttm.NI + $ttm.DA - $ttm.Capex - $ttm.WC - $ttm.Other

# Correct August 2 operating invested capital. Current working capital already
# deducts current lease liabilities; therefore only non-current lease liabilities
# are netted against the ROU asset outside working capital.
[decimal]$operatingCash = 1000.000
[decimal]$nwcExCash = 754.199
[decimal]$netPPE = 2046.363
[decimal]$rouAsset = 1947.077
[decimal]$currentLeaseLiability = 366.649
[decimal]$nonCurrentLeaseLiability = 1774.478
[decimal]$goodwillIntangibles = 188.370
[decimal]$otherNoncurrentNet = 24.537 + 332.644 - 56.987 - 60.288
[decimal]$reportedModelIC = $operatingCash + $nwcExCash + $netPPE +
    ($rouAsset - $currentLeaseLiability - $nonCurrentLeaseLiability) +
    $goodwillIntangibles + $otherNoncurrentNet
[decimal]$correctIC = $operatingCash + $nwcExCash + $netPPE +
    ($rouAsset - $nonCurrentLeaseLiability) + $goodwillIntangibles + $otherNoncurrentNet
[decimal]$estimatedPreValuationNetInvestment = 210 - 160 + 40 + 20
[decimal]$correctOpeningIC = $correctIC + $estimatedPreValuationNetInvestment

function Decimals([object[]]$items) {
    $result = @()
    foreach ($item in $items) { $result += [decimal]$item }
    return ,$result
}

function New-Case {
    param(
        [string]$ID, [string]$Name, [decimal]$Probability, [decimal]$TerminalGrowth,
        [object[]]$AmericasGrowth, [object[]]$ChinaGrowth, [object[]]$ROWGrowth,
        [object[]]$OperatingMargin, [object[]]$TaxRate, [object[]]$DA,
        [object[]]$Capex, [object[]]$WC, [object[]]$Other
    )
    [pscustomobject]@{
        ID=$ID; Name=$Name; Probability=$Probability; TerminalGrowth=$TerminalGrowth
        AmericasGrowth=Decimals $AmericasGrowth; ChinaGrowth=Decimals $ChinaGrowth
        ROWGrowth=Decimals $ROWGrowth; OperatingMargin=Decimals $OperatingMargin
        TaxRate=Decimals $TaxRate; DA=Decimals $DA; Capex=Decimals $Capex
        WC=Decimals $WC; Other=Decimals $Other
    }
}

$cases = @(
    New-Case -ID O1 -Name 'Product Renewal' -Probability 0.24 -TerminalGrowth 0.0300 `
        -AmericasGrowth @(-0.08,0.03,0.06,0.07,0.06,0.05,0.045,0.04,0.033,0.03) `
        -ChinaGrowth @(0.08,0.10,0.10,0.09,0.08,0.07,0.06,0.05,0.04,0.035) `
        -ROWGrowth @(0.07,0.09,0.09,0.08,0.07,0.06,0.05,0.045,0.04,0.035) `
        -OperatingMargin @(0.135,0.165,0.190,0.210,0.220,0.225,0.225,0.223,0.221,0.220) `
        -TaxRate @(0.300,0.300,0.298,0.297,0.296,0.295,0.295,0.295,0.295,0.295) `
        -DA @(0.052,0.050,0.048,0.046,0.044,0.043,0.042,0.042,0.042,0.042) `
        -Capex @(0.065,0.062,0.059,0.057,0.056,0.057,0.059,0.061,0.062,0.063) `
        -WC @(0.005,0.005,0.005,0.005,0.005,0.005,0.0045,0.004,0.004,0.004) `
        -Other @(0.005,0.005,0.005,0.005,0.005,0.0045,0.004,0.004,0.004,0.004)

    New-Case -ID O2 -Name 'Global Rebalance' -Probability 0.36 -TerminalGrowth 0.0275 `
        -AmericasGrowth @(-0.11,-0.01,0,0.01,0.02,0.025,0.025,0.025,0.025,0.025) `
        -ChinaGrowth @(0.07,0.08,0.08,0.07,0.06,0.05,0.045,0.04,0.035,0.03) `
        -ROWGrowth @(0.06,0.07,0.07,0.06,0.05,0.045,0.04,0.035,0.03,0.03) `
        -OperatingMargin @(0.125,0.140,0.155,0.165,0.170,0.175,0.178,0.178,0.1775,0.1775) `
        -TaxRate @(0.300,0.300,0.299,0.298,0.297,0.296,0.295,0.295,0.295,0.295) `
        -DA @(0.053,0.052,0.051,0.050,0.049,0.048,0.047,0.047,0.047,0.047) `
        -Capex @(0.062,0.061,0.060,0.058,0.058,0.059,0.060,0.062,0.064,0.065) `
        -WC @(0.005,0.005,0.005,0.005,0.005,0.005,0.0045,0.004,0.004,0.004) `
        -Other @(0.005,0.005,0.005,0.005,0.005,0.0045,0.004,0.004,0.004,0.004)

    New-Case -ID O3 -Name 'Managed Contraction' -Probability 0.28 -TerminalGrowth 0.0200 `
        -AmericasGrowth @(-0.18,-0.06,-0.04,-0.02,0,0.01,0.015,0.02,0.02,0.02) `
        -ChinaGrowth @(0,-0.03,-0.01,0.01,0.02,0.025,0.025,0.025,0.02,0.02) `
        -ROWGrowth @(-0.02,-0.04,-0.02,0,0.01,0.02,0.025,0.025,0.02,0.02) `
        -OperatingMargin @(0.105,0.100,0.105,0.115,0.120,0.125,0.1285,0.1285,0.1285,0.1285) `
        -TaxRate @(0.300,0.300,0.300,0.300,0.300,0.300,0.300,0.300,0.300,0.300) `
        -DA @(0.055,0.055,0.054,0.053,0.052,0.051,0.050,0.050,0.050,0.050) `
        -Capex @(0.048,0.040,0.035,0.035,0.038,0.043,0.048,0.054,0.060,0.063) `
        -WC @(-0.010,-0.005,0,0.001,0.002,0.003,0.003,0.003,0.003,0.003) `
        -Other @(0.008,0.010,0.008,0.005,0.003,0.003,0.003,0.003,0.003,0.003)

    New-Case -ID O4 -Name 'Brand Unwind' -Probability 0.12 -TerminalGrowth 0.0200 `
        -AmericasGrowth @(-0.28,-0.12,-0.10,-0.08,-0.06,-0.04,-0.02,0,0.01,0.02) `
        -ChinaGrowth @(-0.12,-0.10,-0.08,-0.06,-0.05,-0.03,-0.01,0,0.01,0.02) `
        -ROWGrowth @(-0.12,-0.10,-0.08,-0.06,-0.05,-0.03,-0.01,0,0.01,0.02) `
        -OperatingMargin @(0.040,0.010,-0.010,0,0.020,0.035,0.045,0.050,0.050,0.050) `
        -TaxRate @(0.300,0.300,0.300,0.300,0.300,0.300,0.300,0.300,0.300,0.300) `
        -DA @(0.060,0.060,0.060,0.058,0.057,0.056,0.055,0.055,0.055,0.055) `
        -Capex @(0.035,0.025,0.020,0.020,0.025,0.035,0.045,0.052,0.057,0.060) `
        -WC @(-0.020,-0.010,0,0.002,0.003,0.003,0.003,0.002,0.002,0.002) `
        -Other @(0.015,0.020,0.015,0.008,0.005,0.004,0.003,0.003,0.003,0.003)
)

$segmentStart = [ordered]@{ Americas=[decimal]7652.251; China=[decimal]1879.290; ROW=[decimal]1562.414 }

function Present-Value {
    param([object[]]$CashFlows, [decimal]$TerminalCash, [decimal]$Growth)
    [decimal]$df = 1
    [decimal]$pv = 0
    foreach ($cashFlow in $CashFlows) {
        $df *= (1 + $r)
        $pv += ([decimal]$cashFlow / $df)
    }
    $pvTerminal = ($TerminalCash / ($r - $Growth)) / $df
    [pscustomobject]@{ PVExplicit=$pv; PVTerminal=$pvTerminal; Total=$pv+$pvTerminal+$excessAssets; DF10=$df }
}

function Recompute-Case {
    param($Case)
    [decimal]$americas = $segmentStart.Americas
    [decimal]$china = $segmentStart.China
    [decimal]$rowRevenue = $segmentStart.ROW
    [decimal]$ic = $correctOpeningIC
    $rows = @()
    for ($i=0; $i -lt 10; $i++) {
        $americas *= (1 + $Case.AmericasGrowth[$i])
        $china *= (1 + $Case.ChinaGrowth[$i])
        $rowRevenue *= (1 + $Case.ROWGrowth[$i])
        [decimal]$revenue = $americas + $china + $rowRevenue
        [decimal]$nopat = $revenue * $Case.OperatingMargin[$i] * (1 - $Case.TaxRate[$i])
        [decimal]$da = $revenue * $Case.DA[$i]
        [decimal]$capex = $revenue * $Case.Capex[$i]
        [decimal]$wc = $revenue * $Case.WC[$i]
        [decimal]$other = $revenue * $Case.Other[$i]
        [decimal]$netInvestment = $capex - $da + $wc + $other
        [decimal]$ownerCash = $nopat - $netInvestment
        $ic += $netInvestment
        $rows += [pscustomobject]@{
            Period=$i+1; Revenue=$revenue; NOPAT=$nopat; DA=$da; Capex=$capex
            WC=$wc; Other=$other; NetInvestment=$netInvestment; OwnerCash=$ownerCash; IC=$ic
        }
    }
    $last = $rows[-1]
    [decimal]$terminalRevenue = $last.Revenue * (1 + $Case.TerminalGrowth)
    [decimal]$terminalNOPAT = $terminalRevenue * $Case.OperatingMargin[9] * (1 - $Case.TaxRate[9])
    [decimal]$terminalNetInvestment = $terminalRevenue * ($Case.Capex[9] - $Case.DA[9] + $Case.WC[9] + $Case.Other[9])
    [decimal]$terminalCash = $terminalNOPAT - $terminalNetInvestment
    $base = Present-Value -CashFlows $rows.OwnerCash -TerminalCash $terminalCash -Growth $Case.TerminalGrowth

    # Correction for O1/O2: absent a qualifying terminal moat, cap the standard
    # g/reinvestment-rate return on new capital at r. Explicit years are unchanged.
    [decimal]$correctedTerminalNetInvestment = $terminalNetInvestment
    if ($Case.ID -eq 'O1' -or $Case.ID -eq 'O2') {
        $correctedTerminalNetInvestment = $terminalNOPAT * $Case.TerminalGrowth / $r
    }
    [decimal]$correctedTerminalCash = $terminalNOPAT - $correctedTerminalNetInvestment
    $corrected = Present-Value -CashFlows $rows.OwnerCash -TerminalCash $correctedTerminalCash -Growth $Case.TerminalGrowth

    # Correct full no-fade sensitivity: hold the period-5 consolidated growth
    # and operating/reinvestment ratios through periods 6-10 and perpetuity.
    [decimal]$year5Growth = ($rows[4].Revenue / $rows[3].Revenue) - 1
    $noFadeCash = @()
    [decimal]$noFadeRevenue = 0
    for ($i=0; $i -lt 10; $i++) {
        if ($i -lt 5) {
            $noFadeRevenue = $rows[$i].Revenue
            $noFadeCash += $rows[$i].OwnerCash
        } else {
            $noFadeRevenue *= (1 + $year5Growth)
            [decimal]$marginCash = $Case.OperatingMargin[4] * (1 - $Case.TaxRate[4]) +
                $Case.DA[4] - $Case.Capex[4] - $Case.WC[4] - $Case.Other[4]
            $noFadeCash += $noFadeRevenue * $marginCash
        }
    }
    [decimal]$noFadeTerminalRevenue = $noFadeRevenue * (1 + $year5Growth)
    [decimal]$noFadeCashMargin = $Case.OperatingMargin[4] * (1 - $Case.TaxRate[4]) +
        $Case.DA[4] - $Case.Capex[4] - $Case.WC[4] - $Case.Other[4]
    [decimal]$noFadeTerminalCash = $noFadeTerminalRevenue * $noFadeCashMargin
    $noFade = Present-Value -CashFlows $noFadeCash -TerminalCash $noFadeTerminalCash -Growth $year5Growth

    # Total operating-capital roll-forward must equal opening IC plus cumulative investment.
    [decimal]$sumInvestment = 0
    foreach ($entry in $rows) { $sumInvestment += $entry.NetInvestment }
    if ($rows[-1].IC -ne ($correctOpeningIC + $sumInvestment)) { throw "$($Case.ID) IC roll-forward failed" }

    [pscustomobject]@{
        ID=$Case.ID; Name=$Case.Name; Probability=$Case.Probability; Rows=$rows
        BasePerShare=$base.Total/$shares; CorrectedPerShare=$corrected.Total/$shares
        BasePVExplicit=$base.PVExplicit; BasePVTerminal=$base.PVTerminal
        CorrectedPVTerminal=$corrected.PVTerminal
        TerminalRevenue=$terminalRevenue; TerminalNOPAT=$terminalNOPAT
        TerminalNetInvestment=$terminalNetInvestment
        CorrectedTerminalNetInvestment=$correctedTerminalNetInvestment
        CorrectedTerminalCash=$correctedTerminalCash
        CorrectedImpliedRONIC=$Case.TerminalGrowth/($correctedTerminalNetInvestment/$terminalNOPAT)
        Year5Growth=$year5Growth; FullNoFadePerShare=$noFade.Total/$shares
        EndIC=$rows[-1].IC; ICSumCheck=$correctOpeningIC+$sumInvestment
    }
}

$results = @()
foreach ($case in $cases) { $results += Recompute-Case $case }

$reportedNoFade = [ordered]@{
    O1=[decimal]224.09280997218118613643431567
    O2=[decimal]138.46019313862824119440910502
    O3=[decimal]92.68746583146412090910908553
    O4=[decimal]26.687389309325128077904983167
}

[decimal]$probabilitySum = 0
[decimal]$weightedBase = 0
[decimal]$weightedCorrected = 0
[decimal]$weightedNoFade = 0
foreach ($result in $results) {
    $probabilitySum += $result.Probability
    $weightedBase += $result.Probability * $result.BasePerShare
    $weightedCorrected += $result.Probability * $result.CorrectedPerShare
    $weightedNoFade += $result.Probability * $result.FullNoFadePerShare
}
if ($probabilitySum -ne [decimal]1) { throw "Probability total is $probabilitySum" }

Write-Output 'TTM baseline'
[pscustomobject]@{
    Revenue=$ttm.Revenue; NetIncome=$ttm.NI; DA=$ttm.DA; Capex=$ttm.Capex
    WCInvestment=$ttm.WC; OtherReinvestment=$ttm.Other; OwnerCash=$ttmOwnerCash
} | Format-List

Write-Output 'Rate and invested-capital controls'
[pscustomobject]@{
    Treasury=$treasury10Y; ERP=$impliedERP; R=$r
    ModelReportedIC=$reportedModelIC; CorrectIC=$correctIC
    DoubleCount=$correctIC-$reportedModelIC; CorrectOpeningIC=$correctOpeningIC
    TTMNIOverCorrectOpeningIC=$ttm.NI/$correctOpeningIC
} | Format-List

Write-Output 'Independent outcome recomputation and corrections'
$results | Select-Object ID,BasePerShare,CorrectedPerShare,BasePVExplicit,BasePVTerminal,
    CorrectedPVTerminal,TerminalNOPAT,TerminalNetInvestment,CorrectedTerminalNetInvestment,
    CorrectedTerminalCash,CorrectedImpliedRONIC,Year5Growth,FullNoFadePerShare,EndIC,ICSumCheck | Format-List

Write-Output 'Period-1 independent controls'
foreach ($result in $results) {
    $p1 = $result.Rows[0]
    [pscustomobject]@{
        ID=$result.ID; Revenue=$p1.Revenue
        OperatingMargin=($cases | Where-Object ID -eq $result.ID).OperatingMargin[0]
        NetIncome=$p1.NOPAT; DA=$p1.DA; Capex=$p1.Capex
        WCInvestment=$p1.WC; OtherInvestment=$p1.Other; OwnerCash=$p1.OwnerCash
    } | Format-List
}

Write-Output 'No-fade sensitivity correction'
foreach ($result in $results) {
    [pscustomobject]@{
        ID=$result.ID; ReportedSensitivity=$reportedNoFade[$result.ID]
        FullYear5RatiosHeld=$result.FullNoFadePerShare
        SensitivityChange=$result.FullNoFadePerShare-$reportedNoFade[$result.ID]
    } | Format-List
}

Write-Output 'Weighted controls'
[pscustomobject]@{
    ProbabilitySum=$probabilitySum; WeightedBase=$weightedBase
    WeightedCorrected=$weightedCorrected; WeightedChange=$weightedCorrected-$weightedBase
    WeightedFullNoFade=$weightedNoFade
    ExcessTaxReservePerShare=([decimal]89.1/$shares)
} | Format-List
