param([switch]$Compact)

$ErrorActionPreference = 'Stop'
$valuationDate = [datetime]'2026-12-01'
$treasury = [decimal]0.0506
$premium = [decimal]0.0462
$shares = [decimal]269.343500
$cashSep = [decimal]1936.114
$equitySep = [decimal]2919.836
$cashReserve = [decimal]100
$cashToSales = [decimal]0.02
$trappedCash = [decimal]0
$licenseDebt = [decimal]59.952
$accruedInterest = [decimal]3.974
$refinancingRate = [decimal]0.09
$ppeSep = [decimal]162.598
$intangibleSep = [decimal]101.027
$goodwill = [decimal]771.506
$leaseAsset = [decimal]30.171
$leaseLiability = [decimal]31.995
$currentLeaseLiability = [decimal]2.858
$currentLicenseLiability = [decimal]4.607
$customerLeaseOpening = [decimal]11.546
$coreAssets = [decimal[]]@(3.254, 0.336, 8.057, 39.894, 20.373)
$tradePayables = [decimal]19.478
$accruals = [decimal]60.475
$otherLiabilities = [decimal]0.605
$q3OperatingCashUse = [decimal]229.912 - [decimal]129.085
$q3Capex = [decimal]64.705 - [decimal]39.177
$q3DA = [decimal]27.868 - [decimal]18.460
$q4GuidanceLow = [decimal]31
$q4GuidanceHigh = [decimal]34
$nineMonthSales = [decimal]22.285
$q4 = @{ Software = [decimal]1.05; RD = [decimal]102; Sales = [decimal]16; GA = [decimal]22
    SBC = [decimal]37; Capex = [decimal]28; DA = [decimal]9.75; Other = [decimal]0.4 }
$fy27 = @{ Access = [decimal]56; Hardware = [decimal]18; Software = [decimal]3
    RD = [decimal]435; Sales = [decimal]66; GA = [decimal]88; SBC = [decimal]145
    Capex = [decimal]118; DA = [decimal]43; Other = [decimal]1.6 }
$p1Margins = [decimal[]]@(0.36, 0.30, 0.65)
$p1WcRatio = [decimal]0.15
$p1EndCustomerLease = [decimal]5.773
$p2EndCustomerLease = [decimal]1.444
$preDateExtraCashUse = [decimal]0
$usProfitShare = [decimal]0.75
$usTax = [decimal]0.24
$ukTax = [decimal]0.25
$usNolCap = [decimal]0.80
$ukNolCap = [decimal]0.50
$usLossCapture = [decimal]0.156
$openingUsNol = [decimal]0
$openingUkNol = [decimal]200
$minimumTax = [decimal]0.45
$protectedReturn = [decimal]0.14
$rateShock = [decimal]0.01
$ttmEBIT = [decimal]-830.446
$ipoSbc = [decimal]431.651
$fy24 = @{ EBIT = [decimal]-152.754; Equity = [decimal]998.633; Cash = [decimal]172.343; Financial = [decimal]35.500 }
$fy25 = @{ EBIT = [decimal]-199.295; Equity = [decimal]1687.593; Cash = [decimal]762.642; Financial = [decimal]98.352 }
$cadence = @{ EBIT = [decimal]1492.042; Equity = [decimal]5474.181; Debt = [decimal]2480.150; Cash = [decimal]3001.317 }
$failure = @{ Probability = [decimal]0.10; Year = 5; Cash = [decimal]50; Proceeds = [decimal]35
    Financing = [decimal]57; PriorityAndCosts = [decimal]45 }

# P2 onward. AU AP HU HP SU SP = access, dedicated hardware and software
# equivalents and realized USDm per equivalent. Software may attach to an
# access contract. The price columns exclude the separately modeled attach.
# AG HG SG = product gross margins. R&D, sales, G&A, SBC memo, capex and D&A
# are USDm. WC and Other are ratios to sales. Retire is noncash asset retirement.
$scenarios = [ordered]@{
    R = @{ Name = 'Research Supplier'; Probability = [decimal]0.45; G = [decimal]0.030; PreFade = 8; Weigh5 = 120; Weigh10 = 200; Rows = @'
47 1.12 2 14 10 .42   .40 .29 .65   251 40 52   91 82 48   .15 .008 0
52 1.05 2 15 18 .45   .43 .31 .67   135 28 34   58 48 44   .14 .008 0
55 1.00 3 14 22 .46   .45 .31 .69    78 19 24   40 28 36   .14 .008 25
60 .84  5 12 24 .40   .47 .32 .70    57 16 21   28 23 30   .13 .008 0
69 .83  5 13 30 .43   .50 .33 .71    49 15 20   22 23 27   .13 .008 0
80 .74  7 13 32 .46   .52 .34 .72    44 14 18   19 24 25   .12 .008 0
92 .68  8 13 38 .47   .55 .37 .74    41 14 16   18 27 24   .12 .008 0
103 .64 8 13.5 40 .47 .55 .37 .74    42 14 16   18 25 24   .12 .008 0
110 .62 8 14 44 .45   .55 .36 .74    42 14 16   18 24 24   .12 .008 0
'@ }
    C = @{ Name = 'Competitive Utility'; Probability = [decimal]0.20; G = [decimal]0.035; PreFade = 8; Weigh5 = 300; Weigh10 = 1200; Rows = @'
50 1.50 3 16 15 .60   .40 .29 .66   495 79 98    154 148 56   .15 .009 0
69 1.45 5 15.5 22 .62 .44 .31 .69   490 86 102   149 178 74   .16 .009 0
83 1.45 8 15 36 .65   .48 .34 .71   435 92 101   134 194 94   .17 .009 0
100 1.20 10 15 50 .60 .52 .36 .73   382 96 96    119 181 106  .17 .009 0
133 1.38 14 17 62 .62 .55 .38 .74   340 101 92   108 159 111  .16 .009 0
180 1.49 19 18 92 .66 .59 .41 .77   308 109 88   101 138 110  .16 .009 0
235 1.55 25 19 127 .70 .62 .43 .78  277 118 87    98 128 103  .15 .009 0
290 1.58 30 19.5 145 .75 .62 .42 .78 259 125 88   99 120 96   .15 .009 0
300 1.60 30 20 160 .75 .61 .40 .77  254 128 89   100 120 90   .15 .009 0
'@ }
    U = @{ Name = 'Protected Platform'; Probability = [decimal]0.15; G = [decimal]0.040; PreFade = 17; Weigh5 = 600; Weigh10 = 3600; Rows = @'
60 1.60 4 20 24 .60    .44 .32 .69   533 92 112    169 167 59    .16 .014 0
80 1.80 8 20 35 .65    .48 .35 .72   590 119 137   193 221 84    .17 .014 0
90 1.80 14 20 45 .70   .52 .39 .75   625 149 159   212 276 111   .18 .014 0
100 1.60 20 20 50 .80  .56 .42 .77   634 177 176   224 328 148   .18 .014 0
150 1.90 24 21 75 .90  .59 .44 .78   653 205 187   238 373 181   .18 .014 0
225 2.25 30 22 110 1.00 .62 .46 .80  667 238 204   253 413 216   .17 .014 0
305 2.85 37 23 160 1.20 .64 .47 .81  719 285 228   281 449 255   .17 .014 0
410 3.48 44 23.5 225 1.40 .66 .48 .82 800 338 261  310 480 287   .16 .014 0
480 4.00 50 24 300 1.60 .68 .49 .82  900 395 302   350 526 321   .16 .014 0
540 4.30 56 24.5 350 1.70 .68 .50 .83 1010 450 335 398 596 351  .16 .013 0
610 4.50 64 25.5 410 1.80 .69 .51 .83 1150 515 373 452 664 387  .16 .013 0
680 4.65 72 26.5 470 1.90 .70 .51 .84 1300 589 410 510 730 422  .16 .012 0
735 4.80 80 27.5 530 2.00 .70 .52 .84 1470 650 450 574 805 455  .16 .012 0
790 4.92 86 28.5 590 2.05 .70 .52 .84 1625 720 490 637 871 482  .15 .011 0
840 5.00 91 29.5 640 2.10 .70 .52 .84 1760 784 523 705 935 510  .15 .011 0
880 5.09 95 30.5 680 2.15 .70 .52 .84 1900 843 555 762 990 535  .15 .010 0
920 5.16 98 31.5 715 2.20 .69 .51 .83 2010 904 586 808 1030 550 .15 .010 0
950 5.26 100 32.5 750 2.26 .69 .50 .82 2130 963 619 860 1055 565 .15 .009 0
980 5.33 102 33 780 2.32 .68 .49 .81 2220 1010 650 905 1060 570 .15 .009 0
'@ }
    P = @{ Name = 'Software Pivot'; Probability = [decimal]0.10; G = [decimal]0.025; PreFade = 8; Weigh5 = 60; Weigh10 = 100; Rows = @'
25 1.05 1 16 30 .40    .39 .25 .63   177 30 42   68 44 41   .14 .028 80
20 .95 1 13 42 .46     .41 .26 .66    81 22 27   38 22 34   .13 .028 85
17 .80 0 0 62 .62      .42 0 .68      38 15 18   22 12 25   .12 .028 45
15 .56 0 0 86 .60      .43 0 .70      31 13 15   16  9 17   .11 .028 0
13 .55 0 0 105 .62     .45 0 .72      31 13 13   14  8 12   .10 .028 0
13 .50 0 0 128 .62     .47 0 .73      33 13 12   13  8  9   .09 .028 0
11 .50 0 0 143 .61     .49 0 .75      34 13 11   13  8  8   .08 .028 0
10 .50 0 0 153 .60     .50 0 .75      35 14 11   14  8  8   .08 .028 0
10 .48 0 0 160 .595    .50 0 .74      36 14 11   14  6  8   .08 .028 0
'@ }
}

$controlFactor = [decimal]1
foreach ($period in 1..2) { $controlFactor *= [decimal]1.25 }
if ([decimal]100 / $controlFactor -ne [decimal]64) { throw 'Decimal control failed.' }
$rate = $treasury + $premium
$openingDebt = $licenseDebt + $accruedInterest
$netLease = $leaseAsset - $leaseLiability
$netFixed = $goodwill + $netLease
$operatingLiabilities = $tradePayables + $accruals + $otherLiabilities - $currentLeaseLiability - $currentLicenseLiability - $accruedInterest
$coreWcOpening = -$operatingLiabilities
foreach ($asset in $coreAssets) { $coreWcOpening += $asset }
$capitalSep = $cashReserve + $netFixed + $ppeSep + $intangibleSep + $coreWcOpening + $customerLeaseOpening
if ($capitalSep -ne ($equitySep + $openingDebt - ($cashSep - $cashReserve))) { throw 'September capital did not reconcile.' }
$leverage = $openingDebt / $capitalSep
$twoMonthsOfQuarter = [decimal]2 / [decimal]3
$oneMonthOfQuarter = [decimal]1 / [decimal]3
$elevenMonths = [decimal]11 / [decimal]12
$cashAtDate = $cashSep - ($q3OperatingCashUse + $q3Capex) * $twoMonthsOfQuarter - $preDateExtraCashUse
$excessCash = $cashAtDate - $cashReserve - $trappedCash
$productiveOpening = $ppeSep + $intangibleSep + ($q3Capex - $q3DA) * $twoMonthsOfQuarter
$equityOpening = $cashReserve + $netFixed + $productiveOpening + $coreWcOpening + $customerLeaseOpening - $openingDebt
$taxNormal = $usProfitShare * $usTax + ([decimal]1 - $usProfitShare) * $ukTax
$q4Revenue = ($q4GuidanceLow + $q4GuidanceHigh) / [decimal]2 - $nineMonthSales
$periodOne = @{
    Access = ($q4Revenue - $q4.Software) * $oneMonthOfQuarter + $fy27.Access * $elevenMonths
    Hardware = $fy27.Hardware
    Software = $q4.Software * $oneMonthOfQuarter + $fy27.Software * $elevenMonths
    AG = $p1Margins[0]; HG = $p1Margins[1]; SG = $p1Margins[2]; Wc = $p1WcRatio
    Retire = [decimal]0; Lease = $p1EndCustomerLease
}
foreach ($line in 'RD', 'Sales', 'GA', 'SBC', 'Capex', 'DA', 'Other') {
    $periodOne[$line] = $q4[$line] * $oneMonthOfQuarter + $fy27[$line] * $elevenMonths
}

function Measure-Tax {
    param([decimal]$PretaxUS, [decimal]$PretaxUK, [decimal]$NolUS, [decimal]$NolUK)

    $appliedUS = [math]::Min($NolUS, [math]::Max([decimal]0, $PretaxUS * $usNolCap))
    $appliedUK = [math]::Min($NolUK, [math]::Max([decimal]0, $PretaxUK * $ukNolCap))
    $normal = [math]::Max([decimal]0, $PretaxUS) * $usTax + [math]::Max([decimal]0, $PretaxUK) * $ukTax
    $actual = $normal - $appliedUS * $usTax - $appliedUK * $ukTax
    return @{
        Tax = [math]::Max($minimumTax, $actual)
        Savings = [math]::Max($minimumTax, $normal) - [math]::Max($minimumTax, $actual)
        US = $NolUS - $appliedUS + [math]::Max([decimal]0, -$PretaxUS) * $usLossCapture
        UK = $NolUK - $appliedUK + [math]::Max([decimal]0, -$PretaxUK)
    }
}

function Get-Valuation {
    param([string]$Id, [decimal]$Disc, [decimal]$DebtShare, [switch]$Freeze)

    $case = $scenarios[$Id]
    $inputs = $case.Rows -split '\r?\n'
    $years = $inputs.Count + 1
    $g = $case.G
    $roc = $Disc
    if ($Id -eq 'U') { $roc = $protectedReturn }

    $rows = [System.Collections.Generic.List[object]]::new()
    $debt = $openingDebt
    $assets = $productiveOpening
    $equity = $equityOpening
    $priorWorking = $coreWcOpening + $customerLeaseOpening + $cashReserve
    $nolUS = $openingUsNol
    $nolUK = $openingUkNol
    $df = [decimal]1
    $pv = [decimal]0
    $cumulative = [decimal]0
    $peak = [decimal]0

    foreach ($year in 1..$years) {
        $p = $periodOne
        $driver = 'December 2026 plus January-November 2027'
        if ($year -ge 2) {
            $v = [decimal[]]($inputs[$year - 2] -split '\s+')
            if ($v.Count -ne 18) { throw "Incorrect input length for $Id P$year." }
            $p = @{ Access = $v[0] * $v[1]; Hardware = $v[2] * $v[3]; Software = $v[4] * $v[5]
                AG = $v[6]; HG = $v[7]; SG = $v[8]; RD = $v[9]; Sales = $v[10]; GA = $v[11]
                SBC = $v[12]; Capex = $v[13]; DA = $v[14]; Wc = $v[15]; Retire = $v[17]; Lease = [decimal]0 }
            $p.Other = ($p.Access + $p.Hardware + $p.Software) * $v[16]
            if ($year -eq 2) { $p.Lease = $p2EndCustomerLease }
            $driver = "$($v[0]) x $($v[1]); $($v[2]) x $($v[3]); $($v[4]) x $($v[5])"
        }
        $revenue = $p.Access + $p.Hardware + $p.Software
        $gross = $p.Access * $p.AG + $p.Hardware * $p.HG + $p.Software * $p.SG
        $ebit = $gross - $p.RD - $p.Sales - $p.GA
        $capex = $p.Capex
        $da = $p.DA
        $wcRatio = $p.Wc
        if ($Freeze -and $year -gt $case.PreFade) {
            $preFade = $rows[$case.PreFade - 1]
            $ebit = $revenue * $preFade.Margin
            $capex = $revenue * $preFade.Capex / $preFade.Revenue
            $da = $revenue * $preFade.DA / $preFade.Revenue
            $wcRatio = $preFade.WcRatio
        }

        $interest = $debt * $refinancingRate
        $tax = Measure-Tax ($ebit * $usProfitShare - $interest) ($ebit * ([decimal]1 - $usProfitShare)) $nolUS $nolUK
        $nolUS = $tax.US
        $nolUK = $tax.UK
        $ni = $ebit - $interest - $tax.Tax
        $gaapProxy = $ni - $p.Retire
        $operatingCash = [math]::Max($cashReserve, $cashToSales * $revenue)
        $tradeWc = $wcRatio * $revenue + $p.Lease
        $working = $operatingCash + $tradeWc
        if ($year -eq $years -and -not $Freeze) {
            # The final explicit capex ratio already reflects the sustainable
            # terminal investment required by the case's R and g at the base rate.
            $baseReturn = $rate
            if ($Id -eq 'U') { $baseReturn = $protectedReturn }
            $regularNopat = $ebit * ([decimal]1 - $taxNormal)
            $capex = $da - $p.Other + $regularNopat * $g / $baseReturn - $working * $g / ([decimal]1 + $g)
        }
        $wcInvestment = $working - $priorWorking
        $priorWorking = $working
        $investment = $capex - $da + $wcInvestment + $p.Other
        $netBorrowing = [math]::Max(-$debt, ($DebtShare * $investment))
        $ownerCash = $ni - $investment + $netBorrowing
        $debt += $netBorrowing
        $assets += $capex - $da + $p.Other - $p.Retire
        $equity += $gaapProxy - $ownerCash
        $capital = $assets + $netFixed + $working
        if ([math]::Abs([decimal]($capital - $equity - $debt)) -gt [decimal]0.000001 -or $assets -lt 0) {
            throw "Balance sheet failed for $Id P$year. Assets $assets, capital $capital, equity $equity, debt $debt."
        }
        $df *= [decimal]1 + $Disc
        $periodPV = $ownerCash / $df
        $pv += $periodPV
        $cumulative += $ownerCash
        $peak = [math]::Max($peak, -$cumulative)
        $rows.Add([pscustomobject]@{
            Y = $year; Driver = $driver; A = $p.Access; H = $p.Hardware; S = $p.Software; Revenue = $revenue
            AG = $p.AG; HG = $p.HG; SG = $p.SG
            Gross = $gross; RD = $p.RD; SM = $p.Sales; GA = $p.GA; SBC = $p.SBC; EBIT = $ebit
            Margin = $ebit / $revenue; Interest = $interest; Tax = $tax.Tax; NI = $ni; NIRecorded = $gaapProxy
            DA = $da; Capex = $capex; WCI = $wcInvestment; Other = $p.Other; Investment = $investment; NB = $netBorrowing
            FCFE = $ownerCash; PV = $periodPV; OpCash = $operatingCash; TradeWC = $tradeWc; WcRatio = $wcRatio
            NetAssets = $assets; Retire = $p.Retire; Capital = $capital; Debt = $debt; Equity = $equity
            NOLUS = $nolUS; NOLUK = $nolUK
        })
    }

    $last = $rows[$years - 1]
    $growth = [decimal]1 + $g
    $terminalRevenue = $last.Revenue * $growth
    $terminalEBIT = $last.EBIT * $growth
    $nopat = $terminalEBIT * ([decimal]1 - $taxNormal)
    $terminalDA = $last.DA * $growth
    $terminalOther = $last.Other * $growth
    $terminalWCI = ($last.OpCash + $last.TradeWC) * $g
    $terminalInvestment = $nopat * $g / $roc
    if ($Freeze) { $terminalInvestment = $last.Capex * $growth - $terminalDA + $terminalWCI + $terminalOther }
    $terminalCapex = $terminalInvestment + $terminalDA - $terminalWCI - $terminalOther
    $terminalNB = $terminalInvestment * $DebtShare
    $terminalInterest = $debt * $refinancingRate
    $terminalNI = $nopat - $terminalInterest * ([decimal]1 - $usTax)
    $terminalFCFE = $terminalNI - $terminalInvestment + $terminalNB
    $terminalValue = $terminalFCFE / ($Disc - $g)
    # The debt accumulated in the explicit balance sheet need not grow at g.
    # Its difference from steady-state debt is fixed in dollars. Correct the
    # Gordon value for the growth incorrectly attached to that fixed interest.
    $steadyOpeningDebt = $terminalNB / $g
    $afterTaxInterestGap = ($debt - $steadyOpeningDebt) * $refinancingRate * ([decimal]1 - $usTax)
    $debtTimingPV = $afterTaxInterestGap * ([decimal]1 / ($Disc - $g) - [decimal]1 / $Disc) / $df

    # The Gordon term uses full tax. Price only the finite unused loss relief
    # as an extra PV, using actual future opening debt and yearly loss limits.
    $taxPV = [decimal]0
    $futureDebt = $debt
    $futureNB = $terminalNB
    $futureEBIT = $terminalEBIT
    $taxDF = $df
    for ($extra = 0; $extra -lt 250 -and ($nolUS -gt 0 -or $nolUK -gt 0); $extra++) {
        $taxDF *= [decimal]1 + $Disc
        $tax = Measure-Tax ($futureEBIT * $usProfitShare - $futureDebt * $refinancingRate) ($futureEBIT * ([decimal]1 - $usProfitShare)) $nolUS $nolUK
        $nolUS = $tax.US
        $nolUK = $tax.UK
        $taxPV += $tax.Savings / $taxDF
        $futureDebt += $futureNB
        $futureNB *= $growth
        $futureEBIT *= $growth
    }
    if ($nolUS -gt 0 -or $nolUK -gt 0) { throw "End-state tax losses for $Id did not run off." }

    $raw = ($pv + $terminalValue / $df + $debtTimingPV + $taxPV + $excessCash) / $shares
    return [pscustomobject]@{
        Id = $Id; Years = $years; Rows = $rows; G = $g; ROC = $roc; ReinvestmentShare = $terminalInvestment / $nopat
        Nopat = $nopat; TRevenue = $terminalRevenue; TEBIT = $terminalEBIT; TInterest = $terminalInterest; TNI = $terminalNI
        TDA = $terminalDA; TCapex = $terminalCapex; TWCI = $terminalWCI; TOther = $terminalOther
        TInvestment = $terminalInvestment; TNB = $terminalNB; TFCFE = $terminalFCFE; TV = $terminalValue
        ExplicitPV = $pv; TerminalPV = $terminalValue / $df; DebtTiming = $debtTimingPV
        TaxPV = $taxPV; Raw = $raw; Value = [math]::Max([decimal]0, $raw); Peak = $peak
    }
}

function Format-Lines {
    param([object]$Result, [string[]]$Columns)

    Write-Output ('| ' + ($Columns -join ' | ') + ' |')
    Write-Output ('| ' + (($Columns | ForEach-Object { '---' }) -join ' | ') + ' |')
    foreach ($row in $Result.Rows) {
        $values = foreach ($column in $Columns) {
            $value = $row.$column
            if ($column -eq 'Margin') { '{0:F1}%' -f ($value * [decimal]100) }
            elseif ($value -is [decimal]) { '{0:F1}' -f $value }
            else { $value }
        }
        Write-Output ('| ' + ($values -join ' | ') + ' |')
    }
}

Write-Output "Decimal control: $([decimal]100 / $controlFactor)"
Write-Output "Rate $rate; September capital $capitalSep; debt $openingDebt; leverage $leverage; cash at date $cashAtDate; excess $excessCash."
Write-Output "Opening capital $($equityOpening + $openingDebt); equity $equityOpening; productive assets $productiveOpening; trade WC $($coreWcOpening + $customerLeaseOpening); fixed net $netFixed."
Write-Output "Q4 guidance bridge $q4Revenue. P1 inputs $($periodOne | ConvertTo-Json -Compress)."
foreach ($history in @($fy24, $fy25)) {
    $historicalCapital = $history.Equity + $history.Financial - $history.Cash + $cashReserve
    Write-Output "Historical operating income $($history.EBIT); capital $historicalCapital; ROIC $($history.EBIT / $historicalCapital)."
}
Write-Output "TTM reported ROIC $($ttmEBIT / $capitalSep); excluding IPO SBC $(($ttmEBIT + $ipoSbc) / $capitalSep)."
$cadenceCapital = $cadence.Equity + $cadence.Debt - $cadence.Cash
Write-Output "Cadence year-end ROIC proxy $($cadence.EBIT * ([decimal]1 - $taxNormal) / $cadenceCapital)."

$weighted = [decimal]0
$probabilities = $failure.Probability
foreach ($id in $scenarios.Keys) {
    $result = Get-Valuation $id $rate $leverage
    $low = Get-Valuation $id ($rate - $rateShock) $leverage
    $high = Get-Valuation $id ($rate + $rateShock) $leverage
    $noBorrow = Get-Valuation $id $rate ([decimal]0)
    $frozen = Get-Valuation $id $rate $leverage -Freeze
    $probability = $scenarios[$id].Probability
    $probabilities += $probability
    $weighted += $probability * $result.Value
    $p5 = $result.Rows[4].Revenue
    $p10 = $result.Rows[9].Revenue
    $lastRow = $result.Rows[$result.Years - 1]
    $precedingRow = $result.Rows[$result.Years - 2]
    Write-Output "`n$id summary $($result | Select-Object * -ExcludeProperty Rows | ConvertTo-Json -Compress)."
    Write-Output "P5 and P10 $p5, $p10. Final margin $($lastRow.Margin), last growth $($lastRow.Revenue / $precedingRow.Revenue - [decimal]1)."
    if ([math]::Abs([decimal]($p5 / [decimal]$scenarios[$id].Weigh5 - 1)) -gt [decimal]0.25 -or
        [math]::Abs([decimal]($p10 / [decimal]$scenarios[$id].Weigh10 - 1)) -gt [decimal]0.25) {
        throw "Size for $id must be reconciled to the weigh stage."
    }
    Write-Output "Sensitivities (floored/raw) $($low.Value)/$($low.Raw), $($high.Value)/$($high.Raw), $($noBorrow.Value)/$($noBorrow.Raw), $($frozen.Value)/$($frozen.Raw)."
    if (-not $Compact) {
        Format-Lines $result @('Y','Driver','A','H','S','Revenue','Gross','RD','SM','GA','SBC','EBIT','Margin')
        Format-Lines $result @('Y','Interest','Tax','NI','Retire','NIRecorded','DA','Capex','WCI','Other','Investment','NB','FCFE','PV')
        Format-Lines $result @('Y','OpCash','TradeWC','NetAssets','Capital','Debt','Equity','NOLUS','NOLUK')
    }
}
if ($probabilities -ne [decimal]1) { throw "Probabilities sum to $probabilities." }
$recovery = $failure.Cash + $failure.Proceeds - $failure.Financing - $failure.PriorityAndCosts
$recoveryFactor = [decimal]1
foreach ($period in 1..$failure.Year) { $recoveryFactor *= [decimal]1 + $rate }
Write-Output "F aggregate waterfall $recovery; unfloored share value $($recovery / $recoveryFactor / $shares); floored zero."
Write-Output "Probability-weighted cross-check $weighted."
