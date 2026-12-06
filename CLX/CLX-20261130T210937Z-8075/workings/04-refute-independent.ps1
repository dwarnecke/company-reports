$ErrorActionPreference = 'Stop'

# Independently transcribed filing data and published model drivers. USD millions.
[decimal]$riskFree = .0493
[decimal]$premium = .0441
[decimal]$rate = $riskFree + $premium
[decimal]$tax = .24
[decimal]$fedTax = .21
[decimal]$operatingCash = 180
[decimal]$ordinaryDividend = 121.147396 * [decimal]1.25
[decimal]$shareCount = [decimal]121.147396 + [decimal]122.027 -
    ([decimal]120.926454 + [decimal]120.938184) / 2
[decimal]$seniorDebtSeptember = 1175 + 1 + 3982 + 16 + 62
[decimal]$cashSeptember = 184
[decimal]$bookSeptember = 121
[decimal]$creditAsset = 26
[decimal]$legacyAssets = (1944 + 959) + (510 - 73 - 26 + 384)
[decimal]$legacyLiabilities = 412 - 62 + 16 + 89 + 347
[decimal]$origPrincipal = $seniorDebtSeptember
[decimal]$borrowShare = $origPrincipal / ($origPrincipal + $bookSeptember + $ordinaryDividend - ($cashSeptember - $operatingCash))
[decimal]$covenant = 4
[decimal]$intangibleTaxBasis = 716 + 487 + 569
[decimal]$fullGojoBookAmort = [decimal]547/20 + [decimal]22/15 + [decimal]22/7
[decimal[]]$credits = 5,5,5,4,3,2,2,0,0,0
[decimal[]]$finiteAmort = 52.36,43.92,34,34,32.33,29.17,27.58,26.58,25.58,24.58
[decimal[]]$weights = .25,.45,.25,.05

# FY26, FY25, FY24, Sep26, Sep25. WC is source-signed cash-flow change.
$statements = @(
    @{ Sales=6720; Gross=2844; Admin=1066; Ads=749; Research=116; Ebt=791; PayInterest=130; EarnInterest=8; Adj=1030; Ni=601; Parent=587; DA=247; Capex=207; WC=151,-71,2,38; Sbc=48; Cfo=612; Acq=2104; Glad=476 }
    @{ Sales=7104; Gross=3213; Admin=1124; Ads=770; Research=121; Ebt=1078; PayInterest=88; EarnInterest=9; Adj=1316; Ni=824; Parent=810; DA=219; Capex=220; WC=-145,63,-9,-124; Sbc=81; Cfo=981; Acq=0; Glad=0 }
    @{ Sales=7093; Gross=3048; Admin=1167; Ads=832; Research=126; Ebt=398; PayInterest=90; EarnInterest=23; Adj=1045; Ni=292; Parent=280; DA=235; Capex=212; WC=-34,55,25,-140; Sbc=74; Cfo=695; Acq=0; Glad=0 }
    @{ Sales=1905; Gross=770; Admin=290; Ads=190; Research=29; Ebt=207; PayInterest=52; EarnInterest=1; Adj=284; Ni=173; Parent=170; DA=74; Capex=38; WC=42,-4,-44,-68; Sbc=9; Cfo=143; Acq=0; Glad=0 }
    @{ Sales=1429; Gross=596; Admin=277; Ads=166; Research=28; Ebt=107; PayInterest=23; EarnInterest=2; Adj=160; Ni=82; Parent=80; DA=56; Capex=36; WC=118,-55,-41,-40; Sbc=10; Cfo=93; Acq=0; Glad=0 }
)

# Each row uses legacy Health, GOJO, Household, Lifestyle and International in that order.
[decimal[]]$baseQ2 = 643,0,419,321,294
[decimal[]]$baseQ3 = 629,0,482,277,285
[decimal[]]$baseQ4 = 649,211,524,280,281
[decimal[]]$cleanQ1 = 688,220,417,279,281
[decimal[]]$changesQ2 = -2,0,-3.5,-.5,1
[decimal[]]$costQ2 = 41.2,15.3,10,1.55

$inputs = [ordered]@{
    A = @{
        g=.026; R=.19; Q3=1.75,217,-2.5,2.5,2; Q4=2.75,224,.75,3,2.5
        Q3Cost=42.3,15.1,10,1.55; Q4Cost=43.1,14.8,10.1,1.55
        K2V=1.5,5.8,.5,1.3,1.6; K5V=1.5,4.7,.7,1.1,1.7; K10V=1,2.1,.6,.9,1.5
        K2P=1.6,1.7,1.2,1.4,1.5; K5P=1.6,1.8,1.4,1.5,1.7; K10P=1.7,1.8,1.5,1.6,1.6
        K2C=42.7,15,10,1.55; K5C=44.2,14.4,10.1,1.6; K10C=43.7,14.5,10.1,1.6
        Cap=3.35,3.50,3.60; Physical=2.98,3,3.05,3.05; Trade=3.10,3.25,3.50,3.40
        Integration=15,8; Interest=4.1,4.4,4.6,4.75,4.85,5,5.1,5.2,5.25,5.3; Paydown=5
    }
    B = @{
        g=.02; R=.17; Q3=1.25,213,-3,2,2; Q4=2,218,0,2.5,2.2
        Q3Cost=42.1,15.2,10,1.55; Q4Cost=42.8,14.9,10.2,1.55
        K2V=1.4,2.3,.3,1,1.2; K5V=1.3,1.8,.5,.8,1.3; K10V=.8,1.2,.5,.7,1.1
        K2P=1.5,1.4,1.2,1.3,1.5; K5P=1.5,1.5,1.3,1.4,1.5; K10P=1.5,1.5,1.4,1.4,1.5
        K2C=42.3,15.1,10.1,1.55; K5C=43.6,14.35,10.3,1.55; K10C=43,14.5,10.3,1.55
        Cap=3.15,3.20,3.30; Physical=2.95,2.95,3,2.9; Trade=2.9,2.95,3.15,3.1
        Integration=13,5; Interest=4.1,4.5,4.7,4.85,4.95,5.1,5.2,5.3,5.35,5.4; Paydown=5
    }
    C = @{
        g=.0075; R=$null; Q3=-.8,207,-7.5,-1.5,1.75; Q4=-1.25,211,-5.5,-1.5,1.5
        Q3Cost=41,15.6,10.3,1.55; Q4Cost=41.1,15.5,10.5,1.55
        K2V=-1.9,.7,-3.7,-2.3,.5; K5V=-.7,.4,-1.3,-.7,.8; K10V=.1,.6,-.3,.1,1
        K2P=1.1,1.2,.4,.8,1.4; K5P=1.3,1.2,.9,1.1,1.5; K10P=1.5,1.3,1.2,1.4,1.6
        K2C=40.3,15.5,10.5,1.5; K5C=39.9,15.1,10.5,1.45; K10C=40.1,15,10.4,1.45
        Cap=3.05,3,2.9; Physical=2.95,2.95,2.9,2.85; Trade=3.1,3.05,2.95,2.95
        Integration=15,6; Interest=4.25,4.9,5.2,5.4,5.55,5.65,5.7,5.75,5.8,5.8; Paydown=0
    }
}

function Sum-Decimal([decimal[]]$Amounts) {
    [decimal]$result = 0
    foreach ($amount in $Amounts) { $result += $amount }
    $result
}

function Assert-Close([decimal]$Difference, [string]$Label) {
    if ([math]::Abs($Difference) -gt [decimal]0.0000001) {
        throw "$Label difference: $Difference"
    }
}

[decimal]$testFactor = 1
$testFactor /= [decimal]1.10
$testFactor /= [decimal]1.10
Assert-Close ($testFactor * 121 - 100) 'two-year discount check'
Assert-Close ((Sum-Decimal $weights) - 1) 'probability sum'

function Read-NormalizedHistory($History) {
    $row = $History.Clone()
    $row.WcInvestment = -(Sum-Decimal $History.WC)
    $row.OperatingSubtotal = $row.Gross - $row.Admin - $row.Ads - $row.Research
    $row.Ebit = $row.Ebt + $row.PayInterest - $row.EarnInterest
    $row.CfoCapex = $row.Cfo - $row.Capex
    $row.BeforeGlad = $row.CfoCapex + $row.Glad
    $row.Remove('WC')
    $row
}

$history = @($statements | ForEach-Object { Read-NormalizedHistory $_ })
$ltm = @{}
foreach ($line in $history[0].Keys) {
    $ltm[$line] = [decimal]$history[0][$line] - [decimal]$history[4][$line] + [decimal]$history[3][$line]
}
'Filed FY2026 and derived LTM'
[pscustomobject]$history[0] | Format-List | Out-String
[pscustomobject]$ltm | Format-List | Out-String
foreach ($i in 1,2) {
    "Filed FY$(2026-$i) reconstructed"
    [pscustomobject]$history[$i] | Format-List | Out-String
}

function Interpolate([decimal[]]$First, [decimal[]]$Middle, [decimal[]]$Last, [int]$Year) {
    for ($col = 0; $col -lt $First.Count; $col++) {
        if ($Year -le 5) { $First[$col] + ($Middle[$col] - $First[$col]) * ([decimal]($Year - 2)/3) }
        else { $Middle[$col] + ($Last[$col] - $Middle[$col]) * ([decimal]($Year - 5)/5) }
    }
}

function Update-Units([decimal[]]$Amounts, [decimal[]]$First, [decimal[]]$Second) {
    for ($col = 0; $col -lt 5; $col++) {
        $Amounts[$col] * (100 + $First[$col]) * (100 + $Second[$col]) / 10000
    }
}

function Fiscal-Sales([decimal[]]$Amounts, [decimal[]]$Changes, [decimal]$Gojo) {
    $result = @(Update-Units $Amounts $Changes @(0,0,0,0,0))
    $result[1] = $Gojo
    $result
}

function Margin-Rate([decimal[]]$Ratio) {
    ($Ratio[0] - $Ratio[1] - $Ratio[2] - $Ratio[3]) / 100
}

$q2Amounts = @(Fiscal-Sales $baseQ2 $changesQ2 211)
[decimal]$annualQ2Sales = Sum-Decimal $q2Amounts
[decimal]$q2Operating = $annualQ2Sales * (Margin-Rate $costQ2)
[decimal]$stubSales = $annualQ2Sales * 2/3
[decimal]$stubPhysicalDa = $stubSales * [decimal]0.0295
[decimal]$stubIntangibleDa = [decimal]80/9
[decimal]$stubCapex = $stubSales * [decimal]0.031
[decimal]$stubIntegration = [decimal]8/3
[decimal]$stubNi = ($q2Operating*2/3 - $origPrincipal*[decimal]0.0405/6) * (1-$tax) - [decimal]2.5
[decimal]$wcAtValuation = (745+774+228-1689+16) + $ordinaryDividend - 10
[decimal]$preBorrow = $cashSeptember + $stubNi + $stubPhysicalDa + $stubIntangibleDa - $stubCapex + 10 - $stubIntegration - $ordinaryDividend
[decimal]$openingDebt = $origPrincipal + [math]::Max([decimal]0, $operatingCash-$preBorrow)
[decimal]$excess = [math]::Max([decimal]0, $preBorrow-$operatingCash)
[decimal]$openingFixed = 1482 + 73 + $stubCapex - $stubPhysicalDa
[decimal]$openingFinite = (988 - 959 + 593) - $stubIntangibleDa
[decimal]$openingEquity = $bookSeptember + $stubNi - $stubIntegration - $excess

function Fiscal-Bridge($p) {
    [decimal[]]$q3Amounts = Fiscal-Sales $baseQ3 $p.Q3 $p.Q3[1]
    [decimal[]]$q4Amounts = Fiscal-Sales $baseQ4 $p.Q4 $p.Q4[1]
    [decimal[]]$q1next = Update-Units $cleanQ1 $p.K2V $p.K2P
    [decimal[]]$q2next = Update-Units $q2Amounts $p.K2V $p.K2P
    [decimal[]]$revenue = for ($col = 0; $col -lt 5; $col++) {
        ($q2Amounts[$col] + 2*$q2next[$col])/3 + $q3Amounts[$col] + $q4Amounts[$col] + $q1next[$col]
    }
    [decimal]$q3sales = Sum-Decimal $q3Amounts
    [decimal]$q4sales = Sum-Decimal $q4Amounts
    [decimal[]]$weightedSales = ($annualQ2Sales/3),$q3sales,$q4sales,(Sum-Decimal $q1next),((Sum-Decimal $q2next)*2/3)
    $q1NextCosts = @(([decimal]$p.K2C[0]-.3),([decimal]$p.K2C[1]+.2),$p.K2C[2],$p.K2C[3])
    $q2NextCosts = @(([decimal]$p.K2C[0]-.6),([decimal]$p.K2C[1]+.1),$p.K2C[2],$p.K2C[3])
    $costBlocks = @($costQ2,$p.Q3Cost,$p.Q4Cost,$q1NextCosts,$q2NextCosts)
    [decimal[]]$expense = for ($line = 0; $line -lt 4; $line++) {
        [decimal]$aggregate = 0
        for ($block = 0; $block -lt 5; $block++) {
            $aggregate += $weightedSales[$block] * [decimal]$costBlocks[$block][$line]/100
        }
        $aggregate
    }
    [decimal]$remainingFiscalEbit = $q2Operating + $q3sales*(Margin-Rate $p.Q3Cost) + $q4sales*(Margin-Rate $p.Q4Cost)
    [decimal]$publishedQ1ModelEbit = [decimal]1905 * (Margin-Rate @(40.9,14.4,9.974,1.522))
    [decimal]$filedQ1AdjustedEbit = 207+52-1+26
    Assert-Close ((Sum-Decimal $revenue)-(Sum-Decimal $weightedSales)) 'first-period segment/contribution sales'
    [pscustomobject]@{
        Revenue=$revenue
        Expense=$expense
        FY27Sales=1905 + $annualQ2Sales + $q3sales + $q4sales
        FY27ModelEps=(($remainingFiscalEbit + $publishedQ1ModelEbit - 208)*[decimal]0.77 - 15)/$shareCount
        FY27CorrectedEps=(($remainingFiscalEbit + $filedQ1AdjustedEbit - 208)*[decimal]0.77 - 15)/$shareCount
    }
}

function Audit-PresentValue($p, [decimal]$Discount, [switch]$NoNewBorrowing, [switch]$PreFade) {
    $partial = Fiscal-Bridge $p
    $salesByPeriod = [ordered]@{ '1' = $partial.Revenue }
    for ($year = 2; $year -le 10; $year++) {
        $vol = @(Interpolate $p.K2V $p.K5V $p.K10V $year)
        $price = @(Interpolate $p.K2P $p.K5P $p.K10P $year)
        $salesByPeriod[[string]$year] = @(Update-Units $salesByPeriod[[string]($year-1)] $vol $price)
    }
    [decimal]$adjustedReturn = $rate
    [decimal]$returnForTv = $Discount
    if ($null -ne $p.R) { $adjustedReturn = $p.R; $returnForTv = $p.R }
    [decimal]$g = $p.g
    [decimal]$cashRatio = $operatingCash / (Sum-Decimal $partial.Revenue)
    [decimal]$endSales = Sum-Decimal $salesByPeriod['10']
    [decimal]$normalCapex = (($g/$adjustedReturn)*(Margin-Rate $p.K10C)*(1-$tax)) +
        [decimal]$p.Physical[3]/100 + $finiteAmort[9]/$endSales -
        ($cashRatio + [decimal]$p.Trade[3]/100)*$g/(1+$g)

    [decimal]$debt = $openingDebt
    [decimal]$prevCash = $operatingCash
    [decimal]$prevTrade = $wcAtValuation
    [decimal]$fixed = $openingFixed
    [decimal]$intangibles = $openingFinite
    [decimal]$creditRemaining = $creditAsset
    [decimal]$deferred = 0
    [decimal]$equity = $openingEquity
    [decimal]$factor = 1
    [decimal]$explicit = 0
    [decimal]$year5DaFraction = 0
    [decimal]$leadNciBase = $partial.Revenue[4]
    $forecast = for ($year = 1; $year -le 10; $year++) {
        $idx = $year-1
        $segments = $salesByPeriod[[string]$year]
        [decimal]$sales = Sum-Decimal $segments
        [decimal]$goingDepreciation = $finiteAmort[$idx]
        [decimal]$tradeRate = [decimal]$p.Trade[0]/100
        [decimal]$capexRate = [decimal]$p.Cap[0]/100
        [decimal]$depreciationRate = [decimal]$p.Physical[0]/100
        if ($year -eq 1) {
            $gross = $partial.Expense[0]
            $operatingIncome = $gross - $partial.Expense[1] - $partial.Expense[2] - $partial.Expense[3]
        } else {
            $ratioYear = $year
            if ($PreFade -and $year -gt 5) { $ratioYear = 5 }
            $lineRates = @(Interpolate $p.K2C $p.K5C $p.K10C $ratioYear)
            $gross = $sales * $lineRates[0]/100
            $operatingIncome = $sales * (Margin-Rate $lineRates)
            $capexRate = (Interpolate @($p.Cap[1]) @($p.Cap[2]) @($normalCapex*100) $ratioYear)/100
            $depreciationRate = (Interpolate @($p.Physical[1]) @($p.Physical[2]) @($p.Physical[3]) $ratioYear)/100
            $tradeRate = (Interpolate @($p.Trade[1]) @($p.Trade[2]) @($p.Trade[3]) $ratioYear)/100
        }
        [decimal]$physicalDep = $sales * $depreciationRate
        if ($PreFade -and $year -gt 5) { $physicalDep = $sales*$year5DaFraction-$goingDepreciation }
        [decimal]$da = $physicalDep + $goingDepreciation
        if ($year -eq 5) { $year5DaFraction = $da/$sales }
        [decimal]$capex = $sales*$capexRate
        [decimal]$cash = $sales*$cashRatio
        [decimal]$trade = $sales*$tradeRate
        [decimal]$wc = ($cash-$prevCash) + ($trade-$prevTrade)
        [decimal]$integration = 0
        if ($year -le 2) { $integration = $p.Integration[$idx] }
        [decimal]$netInvestment = $capex + $wc + $integration - $da

        [decimal]$coupon = [decimal]$p.Interest[$idx]/100
        [decimal]$interest = $coupon*$debt
        [decimal]$nci = 15*$segments[4]/$leadNciBase
        [decimal]$bookIncome = ($operatingIncome-$interest)*(1-$tax)-$nci
        [decimal]$bookGojo = $fullGojoBookAmort
        if ($year -eq 7) { $bookGojo -= ([decimal]22/7)*([decimal]8/12) }
        if ($year -gt 7) { $bookGojo -= [decimal]22/7 }
        [decimal]$acceleratedTax = ($intangibleTaxBasis/15-$bookGojo)*$fedTax
        [decimal]$income = $bookIncome + $credits[$idx] + $acceleratedTax
        [decimal]$ownerBeforeDebt = $income-$netInvestment
        [decimal]$room = [math]::Max([decimal]0,($operatingIncome+$da)/($coupon*$covenant)-$debt)
        [decimal]$borrow = [math]::Min($netInvestment*$borrowShare,$room)
        if ($year -le $p.Paydown) {
            [decimal]$available = [math]::Max([decimal]0,$ownerBeforeDebt - 4*$ordinaryDividend)
            [decimal]$deleverage = [math]::Max([decimal]0,$debt-$cash-[decimal]2.5*($operatingIncome+$da))
            [decimal]$paydown = [math]::Min($available,$deleverage)
            if ($paydown -gt 0) { $borrow = [math]::Min($borrow,-$paydown) }
        }
        if ($NoNewBorrowing) { $borrow = [math]::Min($borrow,[decimal]0) }
        $borrow = [math]::Max($borrow,-$debt)
        [decimal]$owner = $income+$da-$capex-$wc-$integration+$borrow
        Assert-Close ($owner-$ownerBeforeDebt-$borrow) "owner cash flow in $year"
        $factor *= [decimal]1/(1+$Discount)
        $explicit += $owner*$factor

        $debt += $borrow
        $fixed += $capex-$physicalDep
        $intangibles -= $goingDepreciation
        $deferred += $acceleratedTax
        $creditRemaining -= $credits[$idx]
        $equity += $bookIncome-$integration-$owner
        [decimal]$currentOperatingAsset = $sales*[decimal]0.129+($sales-$gross)*[decimal]0.183
        [decimal]$tradePayable = $currentOperatingAsset-$trade
        [decimal]$assets = $cash + $currentOperatingAsset+$fixed+$intangibles+$creditRemaining+$legacyAssets
        [decimal]$liabilities = $tradePayable+$legacyLiabilities+$deferred+$debt
        Assert-Close ($assets-$liabilities-$equity) "balance sheet in $year"
        $prevTrade = $trade
        $prevCash = $cash
        [pscustomobject]@{
            P=$year; Sales=$sales; EBIT=$operatingIncome; NI=$income; DA=$da; Capex=$capex; WC=$wc; Other=$integration
            NetBorrow=$borrow; FCFE=$owner; DF=$factor; Assets=$assets; Liabilities=$liabilities; Equity=$equity
            Interest=$interest; Coverage=($operatingIncome+$da)/$interest; NetLeverage=($debt-$cash)/($operatingIncome+$da)
            Gross=$gross; NCI=$nci; Debt=$debt; Rate=$coupon
        }
    }
    $last = $forecast[-1]
    [decimal]$finalNopat = $last.EBIT * (1+$g)*(1-$tax)
    [decimal]$finalNI = $finalNopat - $last.Debt*$last.Rate*(1-$tax) - $last.NCI*(1+$g)
    [decimal]$terminalInvestment = $g/$returnForTv*$finalNopat
    [decimal]$terminalBorrowing = 0
    if (-not $NoNewBorrowing) { $terminalBorrowing=$borrowShare*$terminalInvestment }
    [decimal]$cash11 = $finalNI - $terminalInvestment + $terminalBorrowing
    [decimal]$terminalPv = $factor*$cash11/($Discount-$g)
    [decimal]$value = ($explicit+$terminalPv+$excess)/$shareCount
    $result = [pscustomobject]@{
        Schedule=$forecast; ExplicitPv=$explicit; TerminalPv=$terminalPv; Unfloored=$value; Floor=[math]::Max([decimal]0,$value)
        Cash11=$cash11; Investment11=$terminalInvestment; Nopat11=$finalNopat; Borrowing11=$terminalBorrowing
        Growth10=$last.Sales/$forecast[-2].Sales-1; G=$g; R=$returnForTv
        Fiscal2027Sales=$partial.FY27Sales; FY27OldEps=$partial.FY27ModelEps; FY27AuditedEps=$partial.FY27CorrectedEps
        TerminalDebtInterestRunRate=($terminalBorrowing/$g)*$last.Rate
        TerminalLongRunCoverage=($last.EBIT+$last.DA)*(1+$g)/([decimal]1)
        CoverageFirstBelow4=$null
        RollingDebtVsGordonPerShare=[decimal]0
    }
    if ($terminalBorrowing -gt 0) {
        $result.TerminalLongRunCoverage /= $result.TerminalDebtInterestRunRate
        # Diagnostic only. The specified valuation still uses the period-11 Gordon formula.
        [decimal]$normalizedDebt = $terminalBorrowing/$g
        [decimal]$openingInterestBenefit = ($normalizedDebt-$last.Debt)*$last.Rate*(1-$tax)
        $result.RollingDebtVsGordonPerShare = $factor*$openingInterestBenefit*
            ([decimal]1/$Discount-[decimal]1/($Discount-$g))/$shareCount
        [decimal]$debtForward = $last.Debt
        [decimal]$borrowingForward = $terminalBorrowing
        [decimal]$ebitdaForward = ($last.EBIT+$last.DA)*(1+$g)
        for ($year = 11; $year -le 150; $year++) {
            if ($ebitdaForward/($debtForward*$last.Rate) -lt $covenant) {
                $result.CoverageFirstBelow4 = $year
                break
            }
            $debtForward += $borrowingForward
            $borrowingForward *= 1+$g
            $ebitdaForward *= 1+$g
        }
    }
    $result
}

[decimal]$weighted = 0
$modeled = @(102.6883753085825,87.0660556111791,49.6021925550804)
$idx = 0
"r=$rate odds=$(Sum-Decimal $weights) shareCount=$shareCount L=$borrowShare openingDebt=$openingDebt excess=$excess"
[decimal]$sharePhysicalGap = [decimal]122.027-([decimal]120.926454+[decimal]120.938184)/2
"Quarter diluted less quarter-end physical-count midpoint (million): $sharePhysicalGap"
foreach ($id in $inputs.Keys) {
    $case = $inputs[$id]
    $base = Audit-PresentValue $case $rate
    Assert-Close ($base.Floor-[decimal]$modeled[$idx]) "$id published base"
    $minus = Audit-PresentValue $case ($rate-.01)
    $plus = Audit-PresentValue $case ($rate+.01)
    $no = Audit-PresentValue $case $rate -NoNewBorrowing
    $frozen = Audit-PresentValue $case $rate -PreFade
    "Case $id"
    $balanceColumns = 'P','Sales','EBIT','NI','DA','Capex','WC','NetBorrow','FCFE','DF','Assets','Liabilities','Equity','Coverage'
    $balanceColumns -join ' | '
    foreach ($row in $base.Schedule) {
        $line = foreach ($col in $balanceColumns) { '{0:0.0000}' -f $row.$col }
        $line -join ' | '
    }
    $base | Select-Object -Property * -ExcludeProperty Schedule | Format-List | Out-String
    $y2 = $base.Schedule[1]
    $y5 = $base.Schedule[4]
    "$id incremental EBIT per added sales, P2 to P5: $(($y5.EBIT-$y2.EBIT)/($y5.Sales-$y2.Sales))"
    "$id period-1 sales relative to annualized September quarter: $($base.Schedule[0].Sales/(4*$statements[3].Sales)-1)"
    "$id EPS comparison original=$($base.FY27OldEps) independent=$($base.FY27AuditedEps)"
    "$id sensitivities: $($minus.Floor) $($plus.Floor) $($no.Floor) $($frozen.Floor)"
    $weighted += $base.Floor*$weights[$idx]
    $idx++
}

[decimal]$unflooredDistress = (700*[decimal]6.5 - ($openingDebt+100) - 180 - 160 + $excess)
[decimal]$dFactor = [decimal]1/(1+$rate)
$dFactor *= [decimal]1/(1+$rate)
[decimal]$dRaw = $unflooredDistress*$dFactor/$shareCount
[decimal]$dFloored = [math]::Max([decimal]0,$dRaw)
$weighted += $weights[3]*$dFloored
"D gross residual=$unflooredDistress PV/share=$dRaw floored=$dFloored"
"Probability-weighted: $weighted"

