$ErrorActionPreference = 'Stop'

# All monetary amounts are USD millions. Every rate is a decimal.
$r = [decimal]0.0918
$g = [decimal]0.025
$taxRate = [decimal]0.26
$interestRatio = [decimal]496.3 / [decimal]17283.7
$shares = [decimal]1707.971417
$excessAssets = [decimal]0
$debtClaims = [decimal]9294
$minimumCash = [decimal]300
$startNwc = [decimal]2600.9
$startPpe = [decimal]1155.8
$startOtherAssets = [decimal]27389.5
$startInvestedCapital = $startNwc + $startPpe + $startOtherAssets + $minimumCash
$periodEnds = @('2027-10-29','2028-10-29','2029-10-29','2030-10-29','2031-10-29','2032-10-29','2033-10-29','2034-10-29','2035-10-29','2036-10-29')
$amortization = @([decimal]1150,[decimal]1050,[decimal]950,[decimal]850,[decimal]750,[decimal]650,[decimal]550,[decimal]450,[decimal]350,[decimal]250)

$startSegments = @{
    Roof = [decimal]10604
    Lbm = [decimal]2380
    Install = [decimal]3109.316
    Specialty = [decimal]2674.124
}

function New-Driver($price, $volume, $acq) {
    return [pscustomobject]@{ Price=$price; Volume=$volume; Acq=$acq }
}

function Get-DiscountFactor([decimal]$rate, [int]$period) {
    $f = [decimal]1
    if ($period -gt 0) {
        1..$period | ForEach-Object { $f = $f * ([decimal]1 + $rate) }
    }
    return $f
}

function Run-Outcome($cfg) {
    $segmentValues = @{
        Roof = $startSegments.Roof
        Lbm = $startSegments.Lbm
        Install = $startSegments.Install
        Specialty = $startSegments.Specialty
    }
    # TopBuild closed on July 1, 2026; this test memo treats acquisitions completed
    # on or after that date as post-July-1 acquired revenue.
    $acquiredRevenue = $startSegments.Install + $startSegments.Specialty
    $prevRevenue = $startSegments.Roof + $startSegments.Lbm + $startSegments.Install + $startSegments.Specialty
    $prevNwc = $startNwc
    $prevPpe = $startPpe
    $prevOtherAssets = $startOtherAssets
    $ownerFunding = [decimal]0
    $df = [decimal]1
    $rows = @()
    $segmentRows = @()

    0..9 | ForEach-Object {
        $i = $_
        $organicIncrement = [decimal]0
        $newAcquiredRevenue = [decimal]0
        $newSegmentValues = @{}
        foreach ($segment in @('Roof','Lbm','Install','Specialty')) {
            $old = [decimal]$segmentValues[$segment]
            $drv = $cfg.Drivers[$segment][$i]
            $organicIncrement = $organicIncrement + ($old * ($drv.Price + $drv.Volume))
            $newAcquiredRevenue = $newAcquiredRevenue + ($old * $drv.Acq)
            $newSegmentValues[$segment] = $old * ([decimal]1 + $drv.Price + $drv.Volume + $drv.Acq)
        }
        $organicRate = $organicIncrement / $prevRevenue
        $acquiredRevenue = $acquiredRevenue * ([decimal]1 + $organicRate) + $newAcquiredRevenue
        $segmentValues = $newSegmentValues
        $revenue = [decimal]0
        foreach ($segment in @('Roof','Lbm','Install','Specialty')) { $revenue = $revenue + [decimal]$segmentValues[$segment] }
        $revenueGrowth = ($revenue / $prevRevenue) - [decimal]1
        $grossProfit = $revenue * $cfg.GrossMargin[$i]
        $ebitda = $revenue * $cfg.EbitdaMargin[$i]
        $sbc = $revenue * $cfg.SbcRatio[$i]
        $depreciation = $revenue * [decimal]0.0125
        $amort = $amortization[$i]
        $da = $depreciation + $amort
        $operatingExpenseBeforeDa = $grossProfit - $ebitda
        $ebit = $ebitda - $da
        $interest = $revenue * $interestRatio
        $pretax = $ebit - $interest
        $cashTax = [decimal]0
        if ($pretax -gt 0) { $cashTax = $pretax * $taxRate }
        $netIncome = $pretax - $cashTax
        $capex = $revenue * $cfg.CapexRatio[$i]
        $nwc = $revenue * $cfg.NwcRatio[$i]
        $wcInvestment = $nwc - $prevNwc
        $otherReinvestment = $newAcquiredRevenue * $cfg.AcquisitionSalesMultiple + ($revenue * $cfg.RemediationRatio[$i])
        $ownerCash = $netIncome + $da - $capex - $wcInvestment - $otherReinvestment
        $ownerMargin = $ownerCash / $revenue
        if ($ownerCash -lt 0) {
            $ownerFunding = $ownerFunding * ([decimal]1 + $r) - $ownerCash
        } else {
            $ownerFunding = $ownerFunding * ([decimal]1 + $r)
        }
        $netPpe = $prevPpe + $capex - $depreciation
        $otherAssets = $prevOtherAssets + $otherReinvestment - $amort - $cfg.Impairment[$i]
        if ($otherAssets -lt 0) { $otherAssets = [decimal]0 }
        $investedCapital = $nwc + $netPpe + $otherAssets + $minimumCash
        $df = $df * ([decimal]1 + $r)
        $pv = $ownerCash / $df
        $claimCoverage = [decimal]0
        if ($ownerCash -ne 0) { $claimCoverage = $debtClaims / $ownerCash }
        $rows += [pscustomobject]@{
            ID=$cfg.ID; Period=$i+1; End=$periodEnds[$i]; Revenue=$revenue; Growth=$revenueGrowth;
            GrossMargin=$cfg.GrossMargin[$i]; EBITDA=$ebitda; EbitdaMargin=$cfg.EbitdaMargin[$i];
            SBC=$sbc; DA=$da; EBIT=$ebit; Interest=$interest; Tax=$cashTax; NetIncome=$netIncome;
            Capex=$capex; NWC=$nwc; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment;
            OwnerCash=$ownerCash; OwnerMargin=$ownerMargin; NetPPE=$netPpe; OtherAssets=$otherAssets;
            InvestedCapital=$investedCapital; DebtClaims=$debtClaims; OwnerFunding=$ownerFunding;
            AcquiredRevenue=$acquiredRevenue; AcquiredShare=$acquiredRevenue/$revenue;
            ClaimsToOwnerCash=$claimCoverage; DiscountFactor=$df; PV=$pv
        }
        $segmentRows += [pscustomobject]@{
            ID=$cfg.ID; Period=$i+1; End=$periodEnds[$i]; Roof=$segmentValues.Roof; LBM=$segmentValues.Lbm;
            Install=$segmentValues.Install; Specialty=$segmentValues.Specialty; Total=$revenue;
            PriceContribution=($organicIncrement - (($cfg.Drivers.Roof[$i].Volume*$prevRevenue)*[decimal]0));
            NewAcquiredRevenue=$newAcquiredRevenue
        }
        $prevRevenue = $revenue
        $prevNwc = $nwc
        $prevPpe = $netPpe
        $prevOtherAssets = $otherAssets
    }

    $pvExplicit = [decimal]0
    foreach ($row in $rows) { $pvExplicit = $pvExplicit + $row.PV }
    $terminal = $null
    $pvTerminal = [decimal]0
    if (-not $cfg.Restructuring) {
        $last = $rows[9]
        $revenue11 = $last.Revenue * ([decimal]1 + $g)
        $ebitda11 = $revenue11 * $cfg.EbitdaMargin[9]
        $daRatio10 = $last.DA / $last.Revenue
        $da11 = $revenue11 * $daRatio10
        $ebit11 = $ebitda11 - $da11
        $interest11 = $revenue11 * $interestRatio
        $pretax11 = $ebit11 - $interest11
        $tax11 = [decimal]0
        if ($pretax11 -gt 0) { $tax11 = $pretax11 * $taxRate }
        $netIncome11 = $pretax11 - $tax11
        $capex11 = $revenue11 * $cfg.CapexRatio[9]
        $nwc11 = $revenue11 * $cfg.NwcRatio[9]
        $wcInvestment11 = $nwc11 - $last.NWC
        $requiredNetReinvestment = $netIncome11 * $g / $r
        $otherReinvestment11 = $requiredNetReinvestment - ($capex11 - $da11) - $wcInvestment11
        $ownerCash11 = $netIncome11 - $requiredNetReinvestment
        $terminalValue = $ownerCash11 / ($r - $g)
        $pvTerminal = $terminalValue / $last.DiscountFactor
        $reinvestmentRate = $requiredNetReinvestment / $netIncome11
        $ni12 = $netIncome11 * ([decimal]1 + $g)
        $balanceSheetRonic = ($ni12 - $netIncome11) / $requiredNetReinvestment
        $terminal = [pscustomobject]@{
            Revenue=$revenue11; EbitdaMargin=$cfg.EbitdaMargin[9]; DA=$da11; Capex=$capex11;
            NWC=$nwc11; WCInvestment=$wcInvestment11; NetIncome=$netIncome11;
            NetReinvestment=$requiredNetReinvestment; OtherReinvestment=$otherReinvestment11;
            OwnerCash=$ownerCash11; ReinvestmentRate=$reinvestmentRate; ImpliedRONIC=$g/$reinvestmentRate;
            BalanceSheetRONIC=$balanceSheetRonic; TerminalValue=$terminalValue; PVTerminal=$pvTerminal
        }
    } else {
        # The representative restructuring event occurs at the end of P5. Only P1-P4
        # owner receipts and the P5 common recovery are valued; later operating rows are diagnostics only.
        $pvExplicit = [decimal]0
        foreach ($row in $rows | Where-Object { $_.Period -le 4 }) { $pvExplicit = $pvExplicit + $row.PV }
        $recovery = [decimal]0
        $recoveryPv = $recovery / (Get-DiscountFactor $r 5)
        $pvExplicit = $pvExplicit + $recoveryPv
        $terminal = [pscustomobject]@{ Recovery=$recovery; RecoveryPV=$recoveryPv; EventPeriod=5 }
    }
    $unflooredEquity = $pvExplicit + $pvTerminal + $excessAssets
    $equity = $unflooredEquity
    if ($equity -lt 0) { $equity = [decimal]0 }
    $perShare = $equity / $shares
    $unflooredPerShare = $unflooredEquity / $shares

    $rateSens = @()
    foreach ($rate in @(($r-[decimal]0.01),$r,($r+[decimal]0.01))) {
        $pvFlows = [decimal]0
        if ($cfg.Restructuring) {
            foreach ($row in $rows | Where-Object { $_.Period -le 4 }) { $pvFlows = $pvFlows + ($row.OwnerCash / (Get-DiscountFactor $rate $row.Period)) }
        } else {
            foreach ($row in $rows) { $pvFlows = $pvFlows + ($row.OwnerCash / (Get-DiscountFactor $rate $row.Period)) }
            $pvFlows = $pvFlows + ($terminal.TerminalValue / (Get-DiscountFactor $rate 10))
        }
        if ($pvFlows -lt 0) { $sensEquity = [decimal]0 } else { $sensEquity = $pvFlows }
        $rateSens += [pscustomobject]@{ Rate=$rate; PerShare=$sensEquity/$shares; Unfloored=$pvFlows/$shares }
    }

    return [pscustomobject]@{
        ID=$cfg.ID; Name=$cfg.Name; Probability=$cfg.Probability; Rows=$rows; SegmentRows=$segmentRows;
        Terminal=$terminal; PVExplicit=$pvExplicit; PVTerminal=$pvTerminal; UnflooredEquity=$unflooredEquity;
        Equity=$equity; UnflooredPerShare=$unflooredPerShare; PerShare=$perShare; RateSensitivity=$rateSens;
        Config=$cfg; StartInvestedCapital=$startInvestedCapital
    }
}

function Run-PreFadeSensitivity($result, [int]$preFadeYear) {
    $idx = $preFadeYear - 1
    $baseRows = $result.Rows
    $rowFade = $baseRows[$idx]
    $growth = $rowFade.Growth
    $ebitdaMargin = $rowFade.EbitdaMargin
    $daRatio = $rowFade.DA / $rowFade.Revenue
    $capexRatio = $rowFade.Capex / $rowFade.Revenue
    $nwcRatio = $rowFade.NWC / $rowFade.Revenue
    $otherRatio = $rowFade.OtherReinvestment / $rowFade.Revenue
    $pv = [decimal]0
    $prevRevenue = [decimal]0
    $prevNwc = $startNwc
    $lastOwnerCash = [decimal]0
    1..10 | ForEach-Object {
        $p = $_
        if ($p -le $preFadeYear) {
            $row = $baseRows[$p-1]
            $revenue = $row.Revenue; $ownerCash = $row.OwnerCash; $nwc = $row.NWC
        } else {
            if ($p -eq ($preFadeYear+1)) { $prevRevenue = $rowFade.Revenue; $prevNwc = $rowFade.NWC }
            $revenue = $prevRevenue * ([decimal]1 + $growth)
            $ebitda = $revenue * $ebitdaMargin
            $da = $revenue * $daRatio
            $pretax = $ebitda - $da - ($revenue * $interestRatio)
            $tax = [decimal]0; if ($pretax -gt 0) { $tax = $pretax * $taxRate }
            $ni = $pretax - $tax
            $capex = $revenue * $capexRatio
            $nwc = $revenue * $nwcRatio
            $wcInv = $nwc - $prevNwc
            $other = $revenue * $otherRatio
            $ownerCash = $ni + $da - $capex - $wcInv - $other
        }
        $pv = $pv + ($ownerCash / (Get-DiscountFactor $r $p))
        $prevRevenue = $revenue; $prevNwc = $nwc; $lastOwnerCash = $ownerCash
    }
    $revenue11 = $prevRevenue * ([decimal]1 + $g)
    $ebitda11 = $revenue11 * $ebitdaMargin
    $da11 = $revenue11 * $daRatio
    $pretax11 = $ebitda11 - $da11 - ($revenue11 * $interestRatio)
    $tax11 = [decimal]0; if ($pretax11 -gt 0) { $tax11 = $pretax11 * $taxRate }
    $ni11 = $pretax11 - $tax11
    $netReinvestment11 = $ni11 * $g / $r
    $ownerCash11 = $ni11 - $netReinvestment11
    $tv = $ownerCash11 / ($r - $g)
    $pv = $pv + ($tv / (Get-DiscountFactor $r 10))
    if ($pv -lt 0) { return [decimal]0 }
    return $pv / $shares
}

function DArr($values) { return @($values | ForEach-Object { [decimal]$_ }) }

# Outcome 1: technology proof, integration benefits, then an explicit fade because no structural moat was found.
$o1Drivers = @{
    Roof=@(
        (New-Driver .025 .015 0),(New-Driver .025 .030 .005),(New-Driver .025 .035 .005),(New-Driver .025 .030 0),(New-Driver .020 .030 0),
        (New-Driver .020 .025 0),(New-Driver .020 .020 0),(New-Driver .020 .015 0),(New-Driver .020 .015 0),(New-Driver .020 .015 0))
    Lbm=@(
        (New-Driver .020 .020 0),(New-Driver .020 .030 .010),(New-Driver .020 .035 .010),(New-Driver .020 .030 0),(New-Driver .020 .030 0),
        (New-Driver .020 .025 0),(New-Driver .020 .020 0),(New-Driver .020 .015 0),(New-Driver .020 .015 0),(New-Driver .020 .015 0))
    Install=@(
        (New-Driver .025 .025 0),(New-Driver .025 .030 .010),(New-Driver .025 .035 .010),(New-Driver .025 .035 0),(New-Driver .020 .030 0),
        (New-Driver .020 .030 0),(New-Driver .020 .025 0),(New-Driver .020 .020 0),(New-Driver .020 .020 0),(New-Driver .020 .020 0))
    Specialty=@(
        (New-Driver .020 .030 0),(New-Driver .020 .030 .010),(New-Driver .020 .040 .010),(New-Driver .020 .040 0),(New-Driver .020 .040 0),
        (New-Driver .020 .030 0),(New-Driver .020 .030 0),(New-Driver .020 .025 0),(New-Driver .020 .020 0),(New-Driver .020 .020 0))
}
$o1 = [pscustomobject]@{
    ID='O1'; Name='Platform Compounding'; Probability=[decimal]0.25; Drivers=$o1Drivers;
    GrossMargin=(DArr @(0.258,0.263,0.268,0.273,0.278,0.280,0.278,0.275,0.270,0.265));
    EbitdaMargin=(DArr @(0.108,0.125,0.142,0.160,0.165,0.162,0.158,0.153,0.147,0.140));
    CapexRatio=(DArr @(0.015,0.015,0.015,0.015,0.015,0.0145,0.014,0.0135,0.013,0.013));
    NwcRatio=(DArr @(0.135,0.130,0.125,0.120,0.115,0.112,0.110,0.108,0.105,0.102));
    SbcRatio=(DArr @(0.008,0.0075,0.007,0.0065,0.006,0.006,0.0055,0.0055,0.005,0.005));
    RemediationRatio=(DArr @(0,0,0,0,0,0,0,0,0,0)); Impairment=(DArr @(0,0,0,0,0,0,0,0,0,0));
    AcquisitionSalesMultiple=[decimal]1; Restructuring=$false; PreFadeYear=5
}

# Outcome 2: residual path; modest price/volume, small tuck-ins, and little durable margin gain.
$o2Drivers = @{
    Roof=@((New-Driver .025 0 0),(New-Driver .020 .010 0),(New-Driver .020 .020 0),(New-Driver .020 .010 0),(New-Driver .020 .010 0),(New-Driver .020 .008 0),(New-Driver .020 .007 0),(New-Driver .020 .006 0),(New-Driver .020 .005 0),(New-Driver .020 .005 0))
    Lbm=@((New-Driver .020 -.010 0),(New-Driver .020 .010 .005),(New-Driver .020 .020 .005),(New-Driver .020 .010 .005),(New-Driver .020 .010 .005),(New-Driver .020 .008 0),(New-Driver .020 .007 0),(New-Driver .020 .006 0),(New-Driver .020 .005 0),(New-Driver .020 .005 0))
    Install=@((New-Driver .020 -.010 0),(New-Driver .020 .010 .005),(New-Driver .020 .020 .005),(New-Driver .020 .010 .005),(New-Driver .020 .010 .005),(New-Driver .020 .008 0),(New-Driver .020 .007 0),(New-Driver .020 .006 0),(New-Driver .020 .005 0),(New-Driver .020 .005 0))
    Specialty=@((New-Driver .020 0 0),(New-Driver .020 .010 .005),(New-Driver .020 .020 .005),(New-Driver .020 .010 .005),(New-Driver .020 .010 .005),(New-Driver .020 .008 0),(New-Driver .020 .007 0),(New-Driver .020 .006 0),(New-Driver .020 .005 0),(New-Driver .020 .005 0))
}
$o2 = [pscustomobject]@{
    ID='O2'; Name='Conventional Operation'; Probability=[decimal]0.45; Drivers=$o2Drivers;
    GrossMargin=(DArr @(0.255,0.256,0.257,0.257,0.257,0.256,0.256,0.255,0.255,0.255));
    EbitdaMargin=(DArr @(0.105,0.107,0.109,0.110,0.110,0.109,0.108,0.107,0.105,0.103));
    CapexRatio=(DArr @(0.013,0.0125,0.012,0.012,0.012,0.012,0.012,0.012,0.012,0.012));
    NwcRatio=(DArr @(0.138,0.137,0.136,0.135,0.135,0.134,0.133,0.132,0.131,0.130));
    SbcRatio=(DArr @(0.008,0.0075,0.007,0.0065,0.006,0.006,0.0055,0.0055,0.005,0.005));
    RemediationRatio=(DArr @(0,0,0,0,0,0,0,0,0,0)); Impairment=(DArr @(0,0,0,0,0,0,0,0,0,0));
    AcquisitionSalesMultiple=[decimal]1; Restructuring=$false; PreFadeYear=5
}

# Outcome 3: disclosed rollback/reorganization in P2, impairments and remediation; solvent but weak.
$o3Drivers = @{
    Roof=@((New-Driver .010 -.050 0),(New-Driver .010 -.040 0),(New-Driver .010 -.020 0),(New-Driver .020 0 0),(New-Driver .020 .010 0),(New-Driver .020 .010 0),(New-Driver .020 .010 0),(New-Driver .020 .005 0),(New-Driver .020 .005 0),(New-Driver .020 .005 0))
    Lbm=@((New-Driver .010 -.070 0),(New-Driver .010 -.050 0),(New-Driver .010 -.030 0),(New-Driver .020 -.010 0),(New-Driver .020 0 0),(New-Driver .020 .010 0),(New-Driver .020 .010 0),(New-Driver .020 .005 0),(New-Driver .020 .005 0),(New-Driver .020 .005 0))
    Install=@((New-Driver .010 -.070 0),(New-Driver .010 -.050 0),(New-Driver .010 -.030 0),(New-Driver .020 -.010 0),(New-Driver .020 0 0),(New-Driver .020 .010 0),(New-Driver .020 .010 0),(New-Driver .020 .005 0),(New-Driver .020 .005 0),(New-Driver .020 .005 0))
    Specialty=@((New-Driver .010 -.060 0),(New-Driver .010 -.040 0),(New-Driver .010 -.020 0),(New-Driver .020 0 0),(New-Driver .020 .010 0),(New-Driver .020 .010 0),(New-Driver .020 .010 0),(New-Driver .020 .005 0),(New-Driver .020 .005 0),(New-Driver .020 .005 0))
}
$o3 = [pscustomobject]@{
    ID='O3'; Name='Integration Retrenchment'; Probability=[decimal]0.23; Drivers=$o3Drivers;
    GrossMargin=(DArr @(0.240,0.235,0.230,0.235,0.240,0.245,0.245,0.245,0.245,0.245));
    EbitdaMargin=(DArr @(0.060,0.050,0.040,0.050,0.060,0.070,0.075,0.080,0.080,0.082));
    CapexRatio=(DArr @(0.008,0.007,0.007,0.008,0.009,0.010,0.010,0.010,0.010,0.010));
    NwcRatio=(DArr @(0.145,0.150,0.155,0.150,0.148,0.146,0.145,0.143,0.142,0.140));
    SbcRatio=(DArr @(0.010,0.010,0.010,0.009,0.008,0.007,0.006,0.006,0.006,0.006));
    RemediationRatio=(DArr @(0.015,0.020,0.020,0.015,0.010,0.005,0,0,0,0));
    Impairment=(DArr @(0,0,3000,0,2000,0,0,0,0,0)); AcquisitionSalesMultiple=[decimal]1;
    Restructuring=$false; PreFadeYear=8
}

# Outcome 4: severe demand/integration failure, negative owner cash and an insolvency event in P5.
$o4Drivers = @{
    Roof=@((New-Driver .010 -.070 0),(New-Driver .010 -.060 0),(New-Driver .010 -.040 0),(New-Driver .010 -.020 0),(New-Driver .010 -.020 0),(New-Driver .010 0 0),(New-Driver .010 0 0),(New-Driver .010 0 0),(New-Driver .010 0 0),(New-Driver .010 0 0))
    Lbm=@((New-Driver .010 -.090 0),(New-Driver .010 -.070 0),(New-Driver .010 -.050 0),(New-Driver .010 -.030 0),(New-Driver .010 -.030 0),(New-Driver .010 0 0),(New-Driver .010 0 0),(New-Driver .010 0 0),(New-Driver .010 0 0),(New-Driver .010 0 0))
    Install=@((New-Driver .010 -.090 0),(New-Driver .010 -.070 0),(New-Driver .010 -.050 0),(New-Driver .010 -.030 0),(New-Driver .010 -.030 0),(New-Driver .010 0 0),(New-Driver .010 0 0),(New-Driver .010 0 0),(New-Driver .010 0 0),(New-Driver .010 0 0))
    Specialty=@((New-Driver .010 -.090 0),(New-Driver .010 -.070 0),(New-Driver .010 -.050 0),(New-Driver .010 -.030 0),(New-Driver .010 -.030 0),(New-Driver .010 0 0),(New-Driver .010 0 0),(New-Driver .010 0 0),(New-Driver .010 0 0),(New-Driver .010 0 0))
}
$o4 = [pscustomobject]@{
    ID='O4'; Name='Capital Restructuring'; Probability=[decimal]0.07; Drivers=$o4Drivers;
    GrossMargin=(DArr @(0.235,0.225,0.215,0.205,0.195,0.195,0.195,0.195,0.195,0.195));
    EbitdaMargin=(DArr @(0.040,0.030,0.020,0.010,0,0,0,0,0,0));
    CapexRatio=(DArr @(0.007,0.006,0.005,0.005,0.004,0.004,0.004,0.004,0.004,0.004));
    NwcRatio=(DArr @(0.150,0.160,0.170,0.180,0.190,0.190,0.190,0.190,0.190,0.190));
    SbcRatio=(DArr @(0.012,0.012,0.012,0.012,0.012,0.012,0.012,0.012,0.012,0.012));
    RemediationRatio=(DArr @(0.025,0.030,0.035,0.040,0.040,0,0,0,0,0));
    Impairment=(DArr @(0,0,5000,0,8000,0,0,0,0,0)); AcquisitionSalesMultiple=[decimal]1;
    Restructuring=$true; PreFadeYear=0
}

$results = @((Run-Outcome $o1),(Run-Outcome $o2),(Run-Outcome $o3),(Run-Outcome $o4))
foreach ($result in $results) {
    if (-not $result.Config.Restructuring) {
        $result | Add-Member -NotePropertyName PreFadePerShare -NotePropertyValue (Run-PreFadeSensitivity $result $result.Config.PreFadeYear)
    } else {
        $result | Add-Member -NotePropertyName PreFadePerShare -NotePropertyValue ([decimal]0)
    }
}

# Calculation audit output.
"KNOWN TEST: 10/4=$([decimal]10/[decimal]4); 1.1^3=$(Get-DiscountFactor ([decimal]0.10) 3)"
"RATE: Treasury .0498 + ERP .0420 = $([decimal]0.0498+[decimal]0.0420)"
"START INVESTED CAPITAL: $startInvestedCapital"
foreach ($result in $results) {
    "RESULT $($result.ID) $($result.Name): PV explicit=$($result.PVExplicit); PV terminal=$($result.PVTerminal); unfloored equity=$($result.UnflooredEquity); per share=$($result.PerShare); unfloored/share=$($result.UnflooredPerShare); prefade/share=$($result.PreFadePerShare)"
    if (-not $result.Config.Restructuring) {
        "TERMINAL $($result.ID): rev=$($result.Terminal.Revenue); NI=$($result.Terminal.NetIncome); reinvest=$($result.Terminal.NetReinvestment); owner cash=$($result.Terminal.OwnerCash); reinvest rate=$($result.Terminal.ReinvestmentRate); RONIC=$($result.Terminal.ImpliedRONIC); BS RONIC=$($result.Terminal.BalanceSheetRONIC); TV=$($result.Terminal.TerminalValue)"
    }
    "RATE SENS $($result.ID): " + (($result.RateSensitivity | ForEach-Object { "$($_.Rate)=$($_.PerShare)" }) -join '; ')
    $result.Rows | Select-Object ID,Period,End,Revenue,Growth,EbitdaMargin,EBITDA,DA,NetIncome,Capex,WCInvestment,OtherReinvestment,OwnerCash,OwnerMargin,NWC,NetPPE,OtherAssets,InvestedCapital,OwnerFunding,AcquiredShare,ClaimsToOwnerCash,DiscountFactor,PV | Format-Table -AutoSize
}

# Export exact decimals for later rendering/reproduction.
$results | ForEach-Object { $_.Rows } | Export-Csv -NoTypeInformation -Path '.\model_schedule.csv'
$results | ForEach-Object { $_.SegmentRows } | Export-Csv -NoTypeInformation -Path '.\model_segments.csv'
$results | ForEach-Object {
    [pscustomobject]@{ID=$_.ID;Name=$_.Name;Probability=$_.Probability;PVExplicit=$_.PVExplicit;PVTerminal=$_.PVTerminal;UnflooredEquity=$_.UnflooredEquity;Equity=$_.Equity;PerShare=$_.PerShare;UnflooredPerShare=$_.UnflooredPerShare;PreFadePerShare=$_.PreFadePerShare}
} | Export-Csv -NoTypeInformation -Path '.\model_values.csv'
$results | Where-Object { -not $_.Config.Restructuring } | ForEach-Object {
    [pscustomobject]@{ID=$_.ID;Revenue=$_.Terminal.Revenue;EbitdaMargin=$_.Terminal.EbitdaMargin;DA=$_.Terminal.DA;Capex=$_.Terminal.Capex;NWC=$_.Terminal.NWC;WCInvestment=$_.Terminal.WCInvestment;NetIncome=$_.Terminal.NetIncome;NetReinvestment=$_.Terminal.NetReinvestment;OtherReinvestment=$_.Terminal.OtherReinvestment;OwnerCash=$_.Terminal.OwnerCash;ReinvestmentRate=$_.Terminal.ReinvestmentRate;ImpliedRONIC=$_.Terminal.ImpliedRONIC;BalanceSheetRONIC=$_.Terminal.BalanceSheetRONIC;TerminalValue=$_.Terminal.TerminalValue;PVTerminal=$_.Terminal.PVTerminal}
} | Export-Csv -NoTypeInformation -Path '.\model_terminal.csv'

$scenarioValue = [decimal]0
foreach ($result in $results) { $scenarioValue = $scenarioValue + ($result.Probability * $result.PerShare) }
"SCENARIO VALUE PER SHARE=$scenarioValue"
