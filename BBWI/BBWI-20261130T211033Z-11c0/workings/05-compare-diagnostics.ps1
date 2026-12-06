$ErrorActionPreference = 'Stop'

# Compare only. Reuse the audited forecasts and keep the approved model files unchanged.
. (Join-Path $PSScriptRoot '04-refute-recompute.ps1') | Out-Null

# MarketScreener Forecast Income Statement, observed 2026-11-30.
# The period label on the site is the January ending year. These are issuer fiscal labels.
$published = [ordered]@{
    FY26Q4  = @{Sales=[decimal]2655; NI=[decimal]312}
    FY27YTD = @{Sales=@(1375,1521,1598); NI=@(64.4,60.28,46.63)}
    FY27Q4  = @{Sales=[decimal]2701; NI=[decimal]341.4}
    FY28YTD = @{Sales=@(1387,1553,1643); NI=@(84.25,71.65,57.4)}
    FY28FY  = @{Sales=[decimal]7370; NI=[decimal]594.3}
}
$publishedNI26 = [decimal]607.7
$publishedNI27 = [decimal]526.6
$publishedSales26 = [decimal]7123
$publishedSales27 = [decimal]7211
$reportedNI26YTD = [decimal]339
$reportedSales26YTD = [decimal]4469

# Published valuation-method inputs. Use only in the numerical method bridges below.
$simplyWallDiscount = [decimal]0.1106
$simplyWallLongRun = [decimal]0.0391
$fundamentalyticsWACC = [decimal]0.085
$fundamentalyticsG = [decimal]0.025
$mchWACC = [decimal]0.085
$mchExitMultiple = [decimal]8
$mchGrowth = [decimal]0.025
$mchNetDebt = [decimal]3900
$mchRoundedShares = [decimal]210
$mchPeerPE = [decimal]14.3
$slateDiscount = [decimal]0.089
$slateDividendDiscount = [decimal]0.0994
# The common-share alternative is a valuation-convention diagnostic using the 10-Q cover count.
$reportedBasicShares = [decimal]197.824759
$excludeExcess = [decimal]0

$closeFY28 = Date-OfClose 2029
$startFY28Q4 = $fy27Close.AddDays(274)
$p2Finish = $valuation.AddYears(2)
$p2NewQ4PrefixDays = ($p2Finish-$startFY28Q4).Days+1
$fy28Q4Days = ($closeFY28-$startFY28Q4).Days+1
Check (Total @((($fy27Close-$finish).Days),273,$p2NewQ4PrefixDays)) (($p2Finish-$finish).Days) 'P2 calendar'
Check (([decimal]121)/(DiscountFactor ([decimal]0.10) 2)) 100 'Known compare discount'

# Preserve the audited 30 November days at 34% of a 13-week quarter. Ordinary days
# before November get equal daily weight. The last quarter includes the 53rd week.
$prefix26 = $novemberHistoryShare
$prefix27 = $novemberHistoryShare+[decimal]($trueStubDays-30)/[decimal]$fy27Q4Days
$prefix28 = ($novemberHistoryShare*[decimal]91+[decimal]($p2NewQ4PrefixDays-30))/[decimal]$fy28Q4Days

$rebase = [ordered]@{}
foreach ($line in @('Sales','NI')) {
    $q4FY28 = [decimal]$published.FY28FY[$line]-(Total $published.FY28YTD[$line])
    $p1 = (1-$prefix26)*[decimal]$published.FY26Q4[$line]+(Total $published.FY27YTD[$line])+
        $prefix27*[decimal]$published.FY27Q4[$line]
    $p2 = (1-$prefix27)*[decimal]$published.FY27Q4[$line]+(Total $published.FY28YTD[$line])+$prefix28*$q4FY28
    $rebase[$line] = @($p1,$p2,$q4FY28)
}

$approved = [ordered]@{}
$gcWeight = [decimal]0
$baseValue = [decimal]0
$adjustedExcess = $extraAssets-(Known-FacilityFees ($valuation.AddDays(-30)) $valuation)*(1-$holidayTax)
foreach ($key in $caseInputs.Keys) {
    $deal = $caseInputs[$key]
    $estimate = Estimate $deal $rate $true $true $false $false $true
    $approved[$key] = $estimate
    $gcWeight += [decimal]$deal.P
    $baseValue += [decimal]$deal.P*$estimate.Value
}
Check ($gcWeight+$pE) 1 'Outcome weights'
Check $baseValue ([decimal]35.4867267039953248) 'Refute valuation'
$weightedP1EPS = [decimal]0
foreach ($key in $caseInputs.Keys) {
    $weightedP1EPS += [decimal]$caseInputs[$key].P*$approved[$key].Rows[0].NI/$shares
}

"Fiscal 2028 includes $(($closeFY28-$fy27Close).Days) days, Q4 $fy28Q4Days days, of which $p2NewQ4PrefixDays are in P2."
"FY26/27/28 Q4 prefixes to November 30: $prefix26 / $prefix27 / $prefix28."
"FY28 Q4 residual sales and NI: $($rebase.Sales[2]) / $($rebase.NI[2])."
"MarketScreener fiscal 2026 quarterly minus annual sales and NI: $($reportedSales26YTD+$published.FY26Q4.Sales-$publishedSales26) / $($reportedNI26YTD+$published.FY26Q4.NI-$publishedNI26)."
"MarketScreener fiscal 2027 quarterly minus annual sales and NI: $((Total $published.FY27YTD.Sales)+$published.FY27Q4.Sales-$publishedSales27) / $((Total $published.FY27YTD.NI)+$published.FY27Q4.NI-$publishedNI27)."
for ($slot=0; $slot -lt 2; $slot++) {
    $weightedSales = [decimal]0
    $weightedNI = [decimal]0
    foreach ($key in $caseInputs.Keys) {
        $row = $approved[$key].Rows[$slot]
        $weightedSales += [decimal]$caseInputs[$key].P*$row.Sales
        $weightedNI += [decimal]$caseInputs[$key].P*$row.NI
    }
    $c = $approved.C.Rows[$slot]
    $salesGap = [decimal]$rebase.Sales[$slot]-$c.Sales
    $niGap = [decimal]$rebase.NI[$slot]-$c.NI
    $scale = $salesGap*$c.NI/$c.Sales
    "P$($slot+1) revenue | net income | EPS"
    'Rebased consensus: '+(Display @($rebase.Sales[$slot],$rebase.NI[$slot],([decimal]$rebase.NI[$slot]/$shares)))
    'Weighted A-D contribution: '+(Display @($weightedSales,$weightedNI,($weightedNI/$shares)))
    'Probability-weighted conditional on going concern: '+(Display @(($weightedSales/$gcWeight),($weightedNI/$gcWeight),($weightedNI/$gcWeight/$shares)))
    'Most likely case C: '+(Display @($c.Sales,$c.NI,($c.NI/$shares)))
    'Sales difference, NI difference, scale, unexplained basis and margin: '+(Display @($salesGap,$niGap,$scale,($niGap-$scale)))
}

function Cash-ToFirm($Row,[int]$Period) {
    $operatingTax = $tax*$Row.EBIT
    if ($Period -eq 1) {
        $fy26Contribution = $holidaySales*$holidayMargin*(1-$novemberHistoryShare)
        $operatingTax += $fy26Contribution*($holidayTax-$tax)
    }
    $Row.EBIT-$operatingTax+$Row.DA-$Row.Capex-$Row.WC
}
function Terminal-EquityCash($Reference,[hashtable]$Case,[decimal]$G) {
    $last = $Reference.Rows[9]
    $ebit = $last.EBIT*(1+$G)
    $terminalD = $last.DA*(1+$G)
    $nopat = $ebit*(1-$tax)
    $investment = $nopat*$G/$Reference.R
    $interest = Coupon-Cost $last.Debt ([decimal]$Case.Refi) ($valuation.AddYears(10)) ($valuation.AddYears(11)) $true
    $headroom = [math]::Max([decimal]0,$creditCap*($ebit+$terminalD)-$last.Debt)
    $debt = [math]::Min($investment*$L,[math]::Min($headroom,$last.Debt*$G))
    ($ebit-$interest)*(1-$tax)-$investment+$debt
}

function Equity-Diagnostic([decimal]$Discount,[decimal]$Excess,[decimal]$Denominator,$CommonG=$null,[switch]$CarryYear10) {
    $result = [decimal]0
    foreach ($key in $caseInputs.Keys) {
        $built = $approved[$key]
        $cash = $built.P11Owner
        $g = $built.G
        if ($null -ne $CommonG) {
            $g = [decimal]$CommonG
            $cash = Terminal-EquityCash $built $caseInputs[$key] $g
        }
        if ($CarryYear10) { $cash=$built.Rows[9].Owner*(1+$g) }
        $pv = [decimal]0
        for ($year=1; $year -le 10; $year++) {
            $pv += $built.Rows[$year-1].Owner/(DiscountFactor $Discount $year)
        }
        if ($g -ge $Discount) { throw 'Inadmissible growth in equity bridge.' }
        $terminalPV = $cash/(($Discount-$g)*(DiscountFactor $Discount 10))
        $value = [math]::Max([decimal]0,($pv+$terminalPV+$Excess)/$Denominator)
        $result += [decimal]$caseInputs[$key].P*$value
    }
    $result
}

function Firm-Diagnostic([decimal]$Discount,[int]$Years,[switch]$NoMoat,$CommonG=$null,$ExitMultiple=$null,$NetClaims=$null,[decimal]$Denominator=$shares) {
    if ($null -eq $NetClaims) { $NetClaims=$openingDebt+$nci-$adjustedExcess }
    $result = [decimal]0
    foreach ($key in $caseInputs.Keys) {
        $built = $approved[$key]
        $pv = [decimal]0
        for ($year=1; $year -le $Years; $year++) {
            $pv += (Cash-ToFirm $built.Rows[$year-1] $year)/(DiscountFactor $Discount $year)
        }
        $closing = $built.Rows[$Years-1]
        if ($null -ne $ExitMultiple) {
            $terminal = (Cash-ToFirm $closing $Years)*[decimal]$ExitMultiple
        } else {
            $g = $built.G
            if ($null -ne $CommonG) { $g=[decimal]$CommonG }
            if ($g -ge $Discount) { throw 'Inadmissible growth in firm bridge.' }
            $incrementalReturn = $built.R
            if ($NoMoat) { $incrementalReturn=$Discount }
            $nopat = $closing.EBIT*(1+$g)*(1-$tax)
            $terminal = $nopat*(1-$g/$incrementalReturn)/($Discount-$g)
        }
        $value = [math]::Max([decimal]0,($pv+$terminal/(DiscountFactor $Discount $Years)-$NetClaims)/$Denominator)
        $result += [decimal]$caseInputs[$key].P*$value
    }
    $result
}
function Bridge-Line([string]$Label,[decimal]$Old,[decimal]$New) {
    $Label+' | '+(Display @($Old,$New,($New-$Old)) '0.000000')
}

$equityStart = Equity-Diagnostic $rate $adjustedExcess $shares
Check $equityStart $baseValue 'Bridge opening value'
$firmStart = Firm-Diagnostic $rate 10
$morningNoMoat = Firm-Diagnostic $rate 10 -NoMoat
$firmWithOutsideRate = Firm-Diagnostic $fundamentalyticsWACC 10
$firmShorter = Firm-Diagnostic $fundamentalyticsWACC 5
$fundamentalyticsGrowth = Firm-Diagnostic $fundamentalyticsWACC 5 -CommonG $fundamentalyticsG
$mchFive = Firm-Diagnostic $mchWACC 5
$mchExit = Firm-Diagnostic $mchWACC 5 -ExitMultiple $mchExitMultiple
$mchExitDebt = Firm-Diagnostic $mchWACC 5 -ExitMultiple $mchExitMultiple -NetClaims $mchNetDebt
$mchExitShares = Firm-Diagnostic $mchWACC 5 -ExitMultiple $mchExitMultiple -NetClaims $mchNetDebt -Denominator $mchRoundedShares
$mchGordon = Firm-Diagnostic $mchWACC 5 -CommonG $mchGrowth
$mchGordonDebt = Firm-Diagnostic $mchWACC 5 -CommonG $mchGrowth -NetClaims $mchNetDebt
$mchGordonShares = Firm-Diagnostic $mchWACC 5 -CommonG $mchGrowth -NetClaims $mchNetDebt -Denominator $mchRoundedShares
$wallRate = Equity-Diagnostic $simplyWallDiscount $adjustedExcess $shares
$wallGrowth = Equity-Diagnostic $simplyWallDiscount $adjustedExcess $shares -CommonG $simplyWallLongRun
$wallTerminal = Equity-Diagnostic $simplyWallDiscount $adjustedExcess $shares -CommonG $simplyWallLongRun -CarryYear10
$wallExcludeExcess = Equity-Diagnostic $simplyWallDiscount $excludeExcess $shares -CommonG $simplyWallLongRun -CarryYear10
$wallBasic = Equity-Diagnostic $simplyWallDiscount $excludeExcess $reportedBasicShares -CommonG $simplyWallLongRun -CarryYear10
$slateRate = Equity-Diagnostic $slateDiscount $adjustedExcess $shares
$slateDividendRate = Equity-Diagnostic $slateDividendDiscount $adjustedExcess $shares

"Simply Wall St public year-ten cash flow uses forecast 359.4, implying terminal value under its bond-rate rule $([decimal]359.4*(1+$simplyWallLongRun)/($simplyWallDiscount-$simplyWallLongRun))."

'Bridge output: step | prior value | next value | marginal effect.'
Bridge-Line 'Shared FCFF/enterprise bridge, numerical rate retained' $equityStart $firmStart
Bridge-Line 'Morningstar no terminal excess return' $firmStart $morningNoMoat
Bridge-Line 'Fundamentalytics and MCH 8.50 percent WACC' $firmStart $firmWithOutsideRate
Bridge-Line 'Fundamentalytics and MCH explicit five-year horizon' $firmWithOutsideRate $firmShorter
Bridge-Line 'Fundamentalytics 2.50 percent terminal growth proxy' $firmShorter $fundamentalyticsGrowth
Bridge-Line 'MCH 8.0 times year-five firm cash flow exit value' $mchFive $mchExit
Bridge-Line 'MCH exit-multiple published net debt' $mchExit $mchExitDebt
Bridge-Line 'MCH exit-multiple published rounded share count' $mchExitDebt $mchExitShares
Bridge-Line 'MCH Gordon 2.50 percent terminal growth proxy' $mchFive $mchGordon
Bridge-Line 'MCH Gordon published net debt' $mchGordon $mchGordonDebt
Bridge-Line 'MCH Gordon published rounded share count' $mchGordonDebt $mchGordonShares
Bridge-Line 'MCH 14.3 times model P1 EPS proxy for forward earnings' $equityStart ($mchPeerPE*$weightedP1EPS)
Bridge-Line 'Simply Wall St 11.06 percent cost of equity' $equityStart $wallRate
Bridge-Line 'Simply Wall St 3.91 percent terminal bond-rate growth proxy' $wallRate $wallGrowth
Bridge-Line 'Simply Wall St terminal cash flow extends year ten' $wallGrowth $wallTerminal
Bridge-Line 'Simply Wall St no separately added excess assets' $wallTerminal $wallExcludeExcess
Bridge-Line 'Simply Wall St basic-share convention using issuer count proxy' $wallExcludeExcess $wallBasic
Bridge-Line 'Slate Finch numerical discount rate at 8.90 percent' $equityStart $slateRate
Bridge-Line 'Slate Finch dividend-discount rate only at 9.94 percent' $equityStart $slateDividendRate
