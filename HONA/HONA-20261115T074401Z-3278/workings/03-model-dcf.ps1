# HONA Stage 03 model. All monetary inputs and outputs are USD millions except per-share values.
# Observation date / valuation date: 2026-11-15.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Calculation-tool self-test requested by policy.
$known = [decimal]1 + [decimal]2
if ($known -ne [decimal]3) { throw 'Decimal arithmetic self-test failed.' }

# Common inputs.
[decimal]$treasury10y = 0.0515       # Treasury Daily Par Yield Curve, 2026-11-13.
[decimal]$impliedErp = 0.0441        # Damodaran monthly implied ERP, 2026-11-01, TTM adjusted payout.
[decimal]$r = $treasury10y + $impliedErp
[decimal]$g = 0.0300                 # Mature nominal terminal growth judgment.
[decimal]$shares = 317.7
[decimal]$excessAssets = 558
[decimal]$debtPrincipal0 = 16005     # Principal, used for interest and maturity economics, 2026-09-26.
[decimal]$debtCarrying0 = 15856      # Balance-sheet carrying amount including current maturity.
[decimal]$totalAssets = 23032
[decimal]$nonDebtLiabilities = 25521 - $debtCarrying0
[decimal]$investedCapital0 = $totalAssets - $excessAssets - $nonDebtLiabilities
[decimal]$L = $debtCarrying0 / $investedCapital0
[decimal]$workingCapital0 = 2324 + 4624 + 1462 - 2931 - 1612 - 1075

# Period-one construction: one-half of implied Q4 2026 plus 87.5% of FY2027.
[decimal]$adjusted2025RevenueBase = 17716
[decimal]$guidanceGrowthMid = 0.045
[decimal]$guided2026Revenue = $adjusted2025RevenueBase * (1 + $guidanceGrowthMid)
[decimal]$ytd2026Revenue = 13518
[decimal]$guidedQ42026Revenue = $guided2026Revenue - $ytd2026Revenue
[decimal]$remainingQ42026Fraction = [decimal]46/[decimal]92
[decimal]$fy2027ThroughValuationAnniversaryFraction = [decimal]319/[decimal]365
[decimal[]]$q3AnnualizedSegmentRevenue = @([decimal]7136, [decimal]6060, [decimal]5380)
[decimal]$q3AnnualizedRevenue = ($q3AnnualizedSegmentRevenue | Measure-Object -Sum).Sum
[decimal[]]$q3SegmentMix = @(
    $q3AnnualizedSegmentRevenue[0] / $q3AnnualizedRevenue
    $q3AnnualizedSegmentRevenue[1] / $q3AnnualizedRevenue
    $q3AnnualizedSegmentRevenue[2] / $q3AnnualizedRevenue
)

function D([double]$n) { return [decimal]$n }

function New-Scenario {
    param(
        [string]$Id,
        [string]$Name,
        [decimal]$Probability,
        [decimal[]]$EsGrowth,
        [decimal[]]$EpGrowth,
        [decimal[]]$CsGrowth,
        [decimal[]]$EsMargin,
        [decimal[]]$EpMargin,
        [decimal[]]$CsMargin,
        [decimal[]]$DaRatio,
        [decimal[]]$CapexRatio,
        [decimal[]]$WcRatio,
        [decimal[]]$OtherRatio
    )
    return [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability
        Growth=@($EsGrowth,$EpGrowth,$CsGrowth)
        Margin=@($EsMargin,$EpMargin,$CsMargin)
        DaRatio=$DaRatio; CapexRatio=$CapexRatio; WcRatio=$WcRatio; OtherRatio=$OtherRatio
    }
}

$O1 = New-Scenario 'O1' 'Platform compounding' (D 0.25) `
    @((D .08),(D .08),(D .075),(D .07),(D .065),(D .05),(D .045),(D .04),(D .035),(D .03)) `
    @((D .07),(D .08),(D .075),(D .07),(D .06),(D .05),(D .045),(D .04),(D .035),(D .03)) `
    @((D .09),(D .09),(D .08),(D .075),(D .065),(D .05),(D .045),(D .04),(D .035),(D .03)) `
    @((D .310),(D .313),(D .316),(D .319),(D .322),(D .324),(D .325),(D .325),(D .325),(D .325)) `
    @((D .170),(D .185),(D .200),(D .210),(D .220),(D .225),(D .230),(D .230),(D .230),(D .230)) `
    @((D .285),(D .290),(D .295),(D .300),(D .302),(D .303),(D .305),(D .305),(D .305),(D .305)) `
    @((D .027),(D .028),(D .029),(D .029),(D .028),(D .027),(D .026),(D .025),(D .025),(D .025)) `
    @((D .038),(D .040),(D .040),(D .038),(D .035),(D .033),(D .032),(D .032),(D .032),(D .032)) `
    @((D .160),(D .160),(D .155),(D .150),(D .145),(D .140),(D .135),(D .130),(D .130),(D .130)) `
    @((D .015),(D .012),(D .010),(D .008),(D .006),(D .005),(D .004),(D .004),(D .004),(D .004))

$O2 = New-Scenario 'O2' 'Installed-base conversion' (D 0.49) `
    @((D .06),(D .06),(D .055),(D .05),(D .045),(D .04),(D .035),(D .032),(D .03),(D .03)) `
    @((D .05),(D .055),(D .05),(D .045),(D .04),(D .035),(D .032),(D .03),(D .03),(D .03)) `
    @((D .06),(D .06),(D .055),(D .05),(D .045),(D .04),(D .035),(D .032),(D .03),(D .03)) `
    @((D .305),(D .306),(D .307),(D .308),(D .309),(D .310),(D .310),(D .310),(D .310),(D .310)) `
    @((D .165),(D .175),(D .185),(D .190),(D .195),(D .200),(D .200),(D .200),(D .200),(D .200)) `
    @((D .285),(D .286),(D .287),(D .288),(D .289),(D .290),(D .290),(D .290),(D .290),(D .290)) `
    @((D .026),(D .027),(D .027),(D .027),(D .026),(D .026),(D .025),(D .025),(D .025),(D .025)) `
    @((D .036),(D .038),(D .037),(D .035),(D .033),(D .031),(D .030),(D .030),(D .030),(D .030)) `
    @((D .160),(D .160),(D .158),(D .155),(D .150),(D .148),(D .145),(D .140),(D .140),(D .140)) `
    @((D .012),(D .010),(D .008),(D .007),(D .006),(D .005),(D .004),(D .004),(D .004),(D .004))

$O3 = New-Scenario 'O3' 'Supplier trap' (D 0.20) `
    @((D .03),(D .02),(D .02),(D .025),(D .03),(D .035),(D .035),(D .032),(D .03),(D .03)) `
    @((D .01),(D .00),(D .01),(D .02),(D .025),(D .03),(D .03),(D .03),(D .03),(D .03)) `
    @((D .02),(D .01),(D .015),(D .025),(D .03),(D .035),(D .035),(D .032),(D .03),(D .03)) `
    @((D .250),(D .245),(D .245),(D .250),(D .255),(D .260),(D .265),(D .270),(D .275),(D .280)) `
    @((D .080),(D .070),(D .080),(D .090),(D .100),(D .110),(D .120),(D .130),(D .140),(D .150)) `
    @((D .230),(D .225),(D .225),(D .230),(D .235),(D .240),(D .245),(D .250),(D .255),(D .260)) `
    @((D .027),(D .029),(D .030),(D .031),(D .031),(D .030),(D .029),(D .028),(D .027),(D .027)) `
    @((D .040),(D .043),(D .043),(D .041),(D .038),(D .035),(D .032),(D .030),(D .030),(D .030)) `
    @((D .180),(D .200),(D .210),(D .210),(D .200),(D .190),(D .180),(D .170),(D .170),(D .170)) `
    @((D .020),(D .020),(D .018),(D .015),(D .012),(D .010),(D .008),(D .007),(D .006),(D .006))

$O4 = New-Scenario 'O4' 'Franchise erosion' (D 0.05) `
    @((D -.02),(D -.02),(D -.01),(D .00),(D .00),(D .00),(D .00),(D .00),(D .00),(D .00)) `
    @((D -.03),(D -.03),(D -.02),(D -.01),(D .00),(D .00),(D .00),(D .00),(D .00),(D .00)) `
    @((D -.01),(D -.02),(D -.02),(D -.01),(D .00),(D .00),(D .00),(D .00),(D .00),(D .00)) `
    @((D .200),(D .190),(D .180),(D .170),(D .170),(D .175),(D .180),(D .185),(D .190),(D .190)) `
    @((D .030),(D .010),(D .000),(D .000),(D .010),(D .020),(D .030),(D .040),(D .050),(D .050)) `
    @((D .180),(D .170),(D .160),(D .150),(D .150),(D .155),(D .160),(D .165),(D .170),(D .170)) `
    @((D .028),(D .029),(D .030),(D .030),(D .029),(D .028),(D .027),(D .026),(D .025),(D .025)) `
    @((D .025),(D .022),(D .020),(D .020),(D .021),(D .022),(D .023),(D .024),(D .025),(D .025)) `
    @((D .150),(D .145),(D .140),(D .135),(D .130),(D .130),(D .130),(D .135),(D .140),(D .140)) `
    @((D .030),(D .025),(D .020),(D .015),(D .012),(D .010),(D .009),(D .008),(D .008),(D .008))

$scenarios = @($O1,$O2,$O3,$O4)

[decimal[]]$taxRates = @((D .190),(D .195),(D .200),(D .205),(D .210),(D .210),(D .210),(D .210),(D .210),(D .210))
[decimal[]]$interestRates = @((D .050),(D .050),(D .051),(D .052),(D .053),(D .054),(D .054),(D .054),(D .054),(D .054))
[decimal]$corporateRatio = .008
[decimal]$sbcRatio = .006
[decimal]$acquisitionAmortRatio = .006
[decimal]$environmentRatio = .005
[decimal]$nciRatio = .002

function Copy-DecimalArray([decimal[]]$a) { return [decimal[]]@($a) }

function Invoke-Model {
    param(
        [pscustomobject]$Scenario,
        [decimal]$DiscountRate = $r,
        [decimal]$BorrowingShare = $L,
        [switch]$PreFade
    )
    $growth = @((Copy-DecimalArray $Scenario.Growth[0]),(Copy-DecimalArray $Scenario.Growth[1]),(Copy-DecimalArray $Scenario.Growth[2]))
    $margin = @((Copy-DecimalArray $Scenario.Margin[0]),(Copy-DecimalArray $Scenario.Margin[1]),(Copy-DecimalArray $Scenario.Margin[2]))
    $daRatio = Copy-DecimalArray $Scenario.DaRatio
    $capexRatio = Copy-DecimalArray $Scenario.CapexRatio
    $wcRatio = Copy-DecimalArray $Scenario.WcRatio
    $otherRatio = Copy-DecimalArray $Scenario.OtherRatio
    if ($PreFade) {
        foreach ($i in 5..9) {
            foreach ($s in 0..2) { $growth[$s][$i] = $growth[$s][4]; $margin[$s][$i] = $margin[$s][4] }
            $daRatio[$i]=$daRatio[4]; $capexRatio[$i]=$capexRatio[4]; $wcRatio[$i]=$wcRatio[4]; $otherRatio[$i]=$otherRatio[4]
        }
    }

    [decimal[]]$segmentRevenue = @(0,0,0)
    foreach ($s in 0..2) {
        $q4Part = $remainingQ42026Fraction * $guidedQ42026Revenue * $q3SegmentMix[$s]
        $fy2027 = $q3AnnualizedSegmentRevenue[$s] * (1 + $growth[$s][0])
        $segmentRevenue[$s] = $q4Part + $fy2027ThroughValuationAnniversaryFraction * $fy2027
    }

    [decimal]$openingDebt = $debtPrincipal0
    [decimal]$openingWc = $workingCapital0
    [decimal]$openingIc = $investedCapital0
    [decimal]$discountFactor = 1
    [decimal]$pvFlows = 0
    $rows = @()

    foreach ($t in 1..10) {
        $i = $t - 1
        if ($t -gt 1) {
            foreach ($s in 0..2) { $segmentRevenue[$s] = $segmentRevenue[$s] * (1 + $growth[$s][$i]) }
        }
        [decimal]$revenue = $segmentRevenue[0] + $segmentRevenue[1] + $segmentRevenue[2]
        [decimal]$segmentProfit = 0
        foreach ($s in 0..2) { $segmentProfit += $segmentRevenue[$s] * $margin[$s][$i] }
        [decimal]$adjustedEbit = $segmentProfit - $corporateRatio * $revenue
        [decimal]$trademark = if ($t -le 5) { 225 } else { 0 }
        [decimal]$normalizedOperatingEbit = $adjustedEbit - ($sbcRatio + $acquisitionAmortRatio + $environmentRatio) * $revenue - $trademark
        [decimal]$interest = $openingDebt * $interestRates[$i]
        [decimal]$pretax = $normalizedOperatingEbit - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $taxRates[$i] } else { 0 }
        [decimal]$nci = $revenue * $nciRatio
        [decimal]$netIncomeCommon = $pretax - $tax - $nci
        [decimal]$da = $revenue * $daRatio[$i]
        [decimal]$capex = $revenue * $capexRatio[$i]
        [decimal]$endingWc = $revenue * $wcRatio[$i]
        [decimal]$wcInvestment = $endingWc - $openingWc
        [decimal]$otherReinvestment = $revenue * $otherRatio[$i]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $otherReinvestment
        [decimal]$netBorrowing = $BorrowingShare * $netInvestment
        [decimal]$ownerCash = $netIncomeCommon + $da - $capex - $wcInvestment - $otherReinvestment + $netBorrowing
        [decimal]$endingDebt = $openingDebt + $netBorrowing
        [decimal]$endingIc = $openingIc + $netInvestment
        $discountFactor = $discountFactor * (1 + $DiscountRate)
        [decimal]$pvOwnerCash = $ownerCash / $discountFactor
        $pvFlows += $pvOwnerCash
        $rows += [pscustomobject]@{
            Period=$t; EndDate=([datetime]'2026-11-15').AddYears($t).ToString('yyyy-MM-dd')
            ES=$segmentRevenue[0]; EPS=$segmentRevenue[1]; CS=$segmentRevenue[2]; Revenue=$revenue
            AdjEBIT=$adjustedEbit; NormOpEBIT=$normalizedOperatingEbit; Interest=$interest; Tax=$tax; NICommon=$netIncomeCommon
            DA=$da; Capex=$capex; WCInvestment=$wcInvestment; OtherReinvestment=$otherReinvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; EndWC=$endingWc; EndDebt=$endingDebt; EndIC=$endingIc; PVOwnerCash=$pvOwnerCash
        }
        $openingDebt=$endingDebt; $openingWc=$endingWc; $openingIc=$endingIc
    }

    # Terminal year is period 11, with period-10 margins and reinvestment ratios.
    # Franchise erosion has zero nominal terminal growth; the other operating outcomes use 3%.
    [decimal]$terminalGrowth = if ($Scenario.Id -eq 'O4') { 0 } else { $g }
    [decimal[]]$terminalSegmentRevenue = @(
        $segmentRevenue[0]*(1+$terminalGrowth)
        $segmentRevenue[1]*(1+$terminalGrowth)
        $segmentRevenue[2]*(1+$terminalGrowth)
    )
    [decimal]$terminalRevenue = ($terminalSegmentRevenue | Measure-Object -Sum).Sum
    [decimal]$terminalSegmentProfit = 0
    foreach ($s in 0..2) { $terminalSegmentProfit += $terminalSegmentRevenue[$s] * $margin[$s][9] }
    [decimal]$terminalAdjustedEbit = $terminalSegmentProfit - $corporateRatio * $terminalRevenue
    [decimal]$terminalNormOpEbit = $terminalAdjustedEbit - ($sbcRatio+$acquisitionAmortRatio+$environmentRatio)*$terminalRevenue
    [decimal]$terminalInterest = $openingDebt * $interestRates[9]
    [decimal]$terminalPretax = $terminalNormOpEbit - $terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $taxRates[9] } else { 0 }
    [decimal]$terminalNi = $terminalPretax - $terminalTax - $terminalRevenue*$nciRatio
    [decimal]$terminalDa = $terminalRevenue*$daRatio[9]
    [decimal]$terminalCapex = $terminalRevenue*$capexRatio[9]
    [decimal]$terminalWc = $terminalRevenue*$wcRatio[9]
    [decimal]$terminalWcInvestment = $terminalWc-$openingWc
    [decimal]$terminalOther = $terminalRevenue*$otherRatio[9]
    [decimal]$terminalNetInvestment = $terminalCapex-$terminalDa+$terminalWcInvestment+$terminalOther
    [decimal]$terminalNetBorrowing = $BorrowingShare*$terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNi+$terminalDa-$terminalCapex-$terminalWcInvestment-$terminalOther+$terminalNetBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($DiscountRate-$terminalGrowth)
    [decimal]$pvTerminal = $terminalValue/$discountFactor
    [decimal]$equityValue = $pvFlows+$pvTerminal+$excessAssets
    [decimal]$perShare = $equityValue/$shares
    [decimal]$terminalNopat = $terminalNormOpEbit*(1-$taxRates[9])
    [decimal]$reinvestmentRate = $terminalNetInvestment/$terminalNopat
    [decimal]$impliedRonic = if ($reinvestmentRate -ne 0) { $terminalGrowth/$reinvestmentRate } else { 0 }
    [decimal]$balanceSheetRonic = $terminalNopat/$openingIc

    return [pscustomobject]@{
        Scenario=$Scenario; Rows=$rows; DiscountRate=$DiscountRate; BorrowingShare=$BorrowingShare
        Terminal=[pscustomobject]@{Growth=$terminalGrowth; Revenue=$terminalRevenue; AdjEBIT=$terminalAdjustedEbit; NormOpEBIT=$terminalNormOpEbit; NICommon=$terminalNi; DA=$terminalDa; Capex=$terminalCapex; WCInvestment=$terminalWcInvestment; OtherReinvestment=$terminalOther; NetInvestment=$terminalNetInvestment; NetBorrowing=$terminalNetBorrowing; OwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; PVTerminal=$pvTerminal; NOPAT=$terminalNopat; ReinvestmentRate=$reinvestmentRate; ImpliedRONIC=$impliedRonic; BalanceSheetRONIC=$balanceSheetRonic}
        PVFlows=$pvFlows; EquityValue=$equityValue; PerShare=$perShare
    }
}

$results = @()
foreach ($s in $scenarios) {
    $base = Invoke-Model $s
    $noBorrowing = Invoke-Model $s -BorrowingShare 0
    $lowRate = Invoke-Model $s -DiscountRate ($r-(D .01))
    $highRate = Invoke-Model $s -DiscountRate ($r+(D .01))
    $prefade = Invoke-Model $s -PreFade
    $results += [pscustomobject]@{Scenario=$s; Base=$base; NoBorrowing=$noBorrowing; LowRate=$lowRate; HighRate=$highRate; PreFade=$prefade}
}

# O5: two-year pre-restructuring owner funding at the Weigh-stage -6.5% margin,
# zero common recovery; excess cash is consumed.
[decimal]$o5Df1 = 1+$r
[decimal]$o5Df2 = $o5Df1*(1+$r)
[decimal]$o5Revenue1 = 17500
[decimal]$o5Revenue2 = 15000
[decimal]$o5OwnerCash1 = $o5Revenue1 * (D -.065)
[decimal]$o5OwnerCash2 = $o5Revenue2 * (D -.065)
[decimal]$o5Pv1 = $o5OwnerCash1/$o5Df1
[decimal]$o5Pv2 = $o5OwnerCash2/$o5Df2
[decimal]$o5UnflooredEquity = $o5Pv1+$o5Pv2
[decimal]$o5UnflooredPerShare = $o5UnflooredEquity/$shares
[decimal]$o5PerShare = [math]::Max([double]0,[double]$o5UnflooredPerShare)

# Validation.
[decimal]$probabilitySum = (D .25)+(D .49)+(D .20)+(D .05)+(D .01)
if ([math]::Abs([double]($probabilitySum-1)) -gt 1e-9) { throw 'Probabilities do not sum to 1.' }

Write-Output "CONSTANTS"
[pscustomobject]@{Treasury10Y=$treasury10y; ERP=$impliedErp; Hurdle=$r; TerminalGrowth=$g; Shares=$shares; ExcessAssets=$excessAssets; DebtCarrying=$debtCarrying0; DebtPrincipal=$debtPrincipal0; InvestedCapital=$investedCapital0; L=$L; OpeningWC=$workingCapital0; Guided2026Revenue=$guided2026Revenue; GuidedQ42026Revenue=$guidedQ42026Revenue} | Format-List

Write-Output "VALUATION SUMMARY"
foreach ($x in $results) {
    [pscustomobject]@{ID=$x.Scenario.Id; Name=$x.Scenario.Name; Probability=$x.Scenario.Probability; PerShare=$x.Base.PerShare; NoBorrowingPerShare=$x.NoBorrowing.PerShare; RateMinus100bp=$x.LowRate.PerShare; RatePlus100bp=$x.HighRate.PerShare; PreFadePerShare=$x.PreFade.PerShare; EquityValue=$x.Base.EquityValue; PVExplicit=$x.Base.PVFlows; PVTerminal=$x.Base.Terminal.PVTerminal} | Format-List
}
[pscustomobject]@{ID='O5'; Name='Debt restructuring'; Probability=(D .01); Revenue1=$o5Revenue1; Revenue2=$o5Revenue2; OwnerCash1=$o5OwnerCash1; OwnerCash2=$o5OwnerCash2; PerShare=$o5PerShare; UnflooredPerShare=$o5UnflooredPerShare; UnflooredEquity=$o5UnflooredEquity; Year1PV=$o5Pv1; Year2PV=$o5Pv2} | Format-List

foreach ($x in $results) {
    Write-Output ("SCHEDULE {0} {1}" -f $x.Scenario.Id,$x.Scenario.Name)
    $x.Base.Rows | Select-Object Period,EndDate,ES,EPS,CS,Revenue,AdjEBIT,NormOpEBIT,Interest,Tax,NICommon,DA,Capex,WCInvestment,OtherReinvestment,NetInvestment,NetBorrowing,OwnerCash,EndDebt,EndIC,PVOwnerCash | Format-Table -AutoSize
    Write-Output ("TERMINAL {0}" -f $x.Scenario.Id)
    $x.Base.Terminal | Format-List
}

[decimal]$weightedValue = 0
foreach ($x in $results) { $weightedValue += $x.Scenario.Probability*$x.Base.PerShare }
$weightedValue += (D .01)*$o5PerShare
Write-Output "WEIGHTED VALUE"
[pscustomobject]@{ProbabilitySum=$probabilitySum; WeightedPerShare=$weightedValue; O5UnflooredPerShare=$o5UnflooredPerShare; O5FlooredPerShare=$o5PerShare} | Format-List
