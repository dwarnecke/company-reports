$ErrorActionPreference = 'Stop'

# Figures in USD millions, except shares (millions), pure ratios and dates.
# Treasury daily nominal par curve, 2026-11-30; Damodaran adjusted-payout ERP, 2026-11-01.
$treasury = [decimal]'0.0493'
$erp = [decimal]'0.0441'
$valuationDate = [datetime]'2026-11-30'
$fiscalEnd2026 = [datetime]'2027-01-03'
$quarterStart2026 = [datetime]'2026-09-27'
$fiscalEnd2027 = [datetime]'2028-01-02'
$quarterStart2027 = [datetime]'2027-10-03'
$shares = [decimal]'185.236126'
$basicShares = [decimal]'185.203126'

# September 2026 Gildan balance sheet, notes 5/7/9/13; MD&A 8.2/8.6.
$book = [ordered]@{
    Cash = 249.908d; Debt = 3980.813d; Swap = -3.900d
    Receivables = 1004.899d; SoldReceivables = 875.900d
    Inventory = 2068.292d; Prepaid = 215.628d; Payables = 1156.257d
    PPE = 1308.420d; Intangibles = 2983.727d; Goodwill = 857.264d
    OtherAssets = 88.676d; TaxReceivable = 3.094d; DeferredTaxAsset = 35.462d
    OtherLiabilities = 37.069d; TaxPayable = 27.415d; DeferredTaxLiability = 367.213d
    EmployeeBenefits = 103.621d; LeaseLiability = 309.027d; LeaseAssets = 222.187d
    AssetsForSale = 46.712d; HaaAssets = 769.499d; HaaLiabilities = 278.943d
    Equity = 3593.410d
}
$haaProceeds = [decimal]490
$haaRepayment = [decimal]500
$priorHolderDividendPerShare = [decimal]'0.249'
$minCash = [decimal]125
$trappedCash = [decimal]25
$propertyRealization = [decimal]'0.70'
$lenderLeverageCeiling = [decimal]'3.50'
$lenderCoverageFloor = [decimal]'3.00'
$cashChargeAddback = [decimal]'0.50'
$soldReceivablesFacilityCeiling = [decimal]1125
$fadeYear = 5

# Gildan Q3 release guidance and financial statements, continuing operations where available.
$nineMonthW = [decimal]'2056.215'
$nineMonthR = [decimal]'2158.852'
$guidanceLow = [decimal]5400
$guidanceHigh = [decimal]5500
$fy26AdjustedMargin = [decimal]'0.20'
$nineMonthAdjustedEBIT = [decimal]'915.4'
$nineMonthCapex = [decimal]'78.495'
$fy26CapexRatio = [decimal]'0.03'
$unrecognizedRefund = [decimal]18
$q4RetailMixRevenue = [decimal]'634.933'
$q4GrossW = [decimal]'0.305'
$q4GrossR = [decimal]'0.334'
$q4SbcRate = [decimal]'0.0075'
$q4RnDRate = [decimal]'0.0045'
$q4Factoring = [decimal]'0.0065'
$q4LeaseAdjustment = [decimal]'0.004'
$q4CashTransition = [decimal]35
$q4DARate = [decimal]'0.033'
$fiscal27Q4SalesShare = [decimal]'0.24'

# Judgment inputs. The first value in the growth and income/capex arrays is FY27;
# remaining values apply to November periods 2 through 10. Ratios are fractions.
$scenarios = [ordered]@{
    A = @{
        Name = 'Integrated Scale'; Odds = 0.60d; G = 0.0225d; R = 0.14d
        WVol = [decimal[]]@(0.025d,0.039d,0.034d,0.026d,0.020d,0.017d,0.015d,0.014d,0.013d,0.012d)
        WPx = [decimal[]]@(0.005d,0.010d,0.012d,0.012d,0.011d,0.011d,0.010d,0.010d,0.010d,0.010d)
        RVol = [decimal[]]@(0.030d,0.043d,0.037d,0.028d,0.023d,0.020d,0.018d,0.016d,0.014d,0.013d)
        RPx = [decimal[]]@(0.005d,0.011d,0.012d,0.012d,0.011d,0.011d,0.010d,0.010d,0.010d,0.010d)
        GW = [decimal[]]@(0.318d,0.344d,0.359d,0.367d,0.370d,0.369d,0.368d,0.366d,0.364d,0.363d)
        GR = [decimal[]]@(0.350d,0.361d,0.369d,0.374d,0.377d,0.376d,0.375d,0.374d,0.373d,0.372d)
        Fixed = [decimal[]]@(335,350,357,365,373,384,394,405,416,427)
        Variable = [decimal[]]@(0.087d,0.087d,0.087d,0.088d,0.089d,0.089d,0.090d,0.091d,0.092d,0.093d)
        RnD = 0.0045d; SBC = 0.0075d; Fees = 0.0065d; Rent = 0.0040d
        Transition = [decimal[]]@(45,28,12,5,0,0,0,0,0,0)
        Capex = [decimal[]]@(0.033d,0.040d,0.048d,0.051d,0.052d)
        DA = [decimal[]]@(0.033d,0.033d,0.0325d,0.032d,0.0315d,0.0312d,0.0309d,0.0306d,0.0303d,0.030d)
        GrossAR = [decimal[]]@(0.310d,0.304d,0.300d,0.297d,0.294d,0.291d,0.289d,0.288d,0.287d,0.285d)
        SoldAR = [decimal[]]@(0.145d,0.142d,0.140d,0.138d,0.136d,0.135d,0.133d,0.132d,0.131d,0.130d)
        Inventory = [decimal[]]@(0.375d,0.362d,0.350d,0.343d,0.338d,0.337d,0.336d,0.335d,0.335d,0.335d)
        AP = [decimal[]]@(0.208d,0.205d,0.202d,0.200d,0.197d,0.195d,0.193d,0.192d,0.191d,0.190d)
        Prepaid = 0.033d; Software = 0.0018d
        Tax = [decimal[]]@(0.170d,0.1775d,0.1825d,0.185d,0.185d,0.185d,0.185d,0.185d,0.185d,0.185d)
        DebtRate = [decimal[]]@(0.0525d,0.0535d,0.055d,0.055d,0.055d,0.055d,0.055d,0.055d,0.055d,0.055d)
    }
    B = @{
        Name = 'Retail Retrenchment'; Odds = 0.20d; G = 0.0200d; R = 0.125d
        WVol = [decimal[]]@(0.015d,0.022d,0.024d,0.021d,0.018d,0.016d,0.014d,0.013d,0.012d,0.011d)
        WPx = [decimal[]]@(0.005d,0.009d,0.010d,0.010d,0.010d,0.010d,0.010d,0.010d,0.010d,0.010d)
        RVol = [decimal[]]@(-0.070d,-0.040d,-0.016d,0.002d,0.013d,0.014d,0.013d,0.012d,0.010d,0.009d)
        RPx = [decimal[]]@(-0.010d,-0.008d,0.001d,0.005d,0.007d,0.008d,0.009d,0.009d,0.010d,0.010d)
        GW = [decimal[]]@(0.317d,0.338d,0.350d,0.356d,0.361d,0.360d,0.359d,0.358d,0.356d,0.355d)
        GR = [decimal[]]@(0.325d,0.319d,0.325d,0.333d,0.340d,0.340d,0.339d,0.339d,0.338d,0.337d)
        Fixed = [decimal[]]@(345,360,360,363,365,375,385,395,405,415)
        Variable = [decimal[]]@(0.092d,0.093d,0.093d,0.092d,0.091d,0.092d,0.093d,0.094d,0.094d,0.095d)
        RnD = 0.0045d; SBC = 0.0075d; Fees = 0.0068d; Rent = 0.0040d
        Transition = [decimal[]]@(75,70,45,25,15,8,0,0,0,0)
        Capex = [decimal[]]@(0.032d,0.038d,0.045d,0.047d,0.048d)
        DA = [decimal[]]@(0.034d,0.034d,0.0338d,0.0335d,0.0333d,0.0331d,0.0329d,0.0327d,0.0326d,0.0325d)
        GrossAR = [decimal[]]@(0.315d,0.310d,0.305d,0.303d,0.301d,0.299d,0.298d,0.297d,0.296d,0.295d)
        SoldAR = [decimal[]]@(0.145d,0.143d,0.140d,0.138d,0.136d,0.135d,0.133d,0.132d,0.131d,0.130d)
        Inventory = [decimal[]]@(0.385d,0.365d,0.348d,0.340d,0.336d,0.335d,0.334d,0.333d,0.332d,0.332d)
        AP = [decimal[]]@(0.205d,0.200d,0.197d,0.194d,0.192d,0.190d,0.189d,0.188d,0.187d,0.187d)
        Prepaid = 0.033d; Software = 0.0016d
        Tax = [decimal[]]@(0.180d,0.1875d,0.1925d,0.195d,0.195d,0.195d,0.195d,0.195d,0.195d,0.195d)
        DebtRate = [decimal[]]@(0.055d,0.0565d,0.058d,0.058d,0.059d,0.059d,0.059d,0.059d,0.059d,0.059d)
    }
    C = @{
        Name = 'Distributor Displacement'; Odds = 0.15d; G = 0.0175d; R = $null
        WVol = [decimal[]]@(-0.080d,-0.060d,-0.027d,-0.005d,0.008d,0.010d,0.010d,0.008d,0.007d,0.006d)
        WPx = [decimal[]]@(-0.020d,-0.015d,-0.004d,0.005d,0.007d,0.008d,0.008d,0.009d,0.009d,0.009d)
        RVol = [decimal[]]@(0.020d,0.022d,0.021d,0.019d,0.016d,0.014d,0.013d,0.012d,0.011d,0.010d)
        RPx = [decimal[]]@(0.0025d,0.007d,0.008d,0.009d,0.009d,0.009d,0.009d,0.009d,0.009d,0.009d)
        GW = [decimal[]]@(0.290d,0.275d,0.285d,0.306d,0.321d,0.320d,0.319d,0.318d,0.317d,0.316d)
        GR = [decimal[]]@(0.347d,0.347d,0.350d,0.354d,0.358d,0.357d,0.356d,0.355d,0.353d,0.352d)
        Fixed = [decimal[]]@(360,360,348,343,350,360,372,383,394,405)
        Variable = [decimal[]]@(0.093d,0.095d,0.095d,0.094d,0.093d,0.094d,0.095d,0.096d,0.096d,0.097d)
        RnD = 0.004d; SBC = 0.0075d; Fees = 0.0085d; Rent = 0.0045d
        Transition = [decimal[]]@(80,90,60,35,15,8,0,0,0,0)
        Capex = [decimal[]]@(0.028d,0.029d,0.034d,0.043d,0.046d)
        DA = [decimal[]]@(0.034d,0.0335d,0.032d,0.031d,0.030d,0.0302d,0.0304d,0.0306d,0.0308d,0.031d)
        GrossAR = [decimal[]]@(0.325d,0.326d,0.323d,0.320d,0.320d,0.319d,0.319d,0.318d,0.318d,0.318d)
        SoldAR = [decimal[]]@(0.120d,0.110d,0.105d,0.105d,0.106d,0.107d,0.108d,0.109d,0.109d,0.110d)
        Inventory = [decimal[]]@(0.393d,0.366d,0.343d,0.330d,0.322d,0.321d,0.320d,0.319d,0.318d,0.318d)
        AP = [decimal[]]@(0.193d,0.184d,0.181d,0.181d,0.182d,0.183d,0.184d,0.185d,0.185d,0.185d)
        Prepaid = 0.035d; Software = 0.0015d
        Tax = [decimal[]]@(0.190d,0.1975d,0.2025d,0.205d,0.205d,0.205d,0.205d,0.205d,0.205d,0.205d)
        DebtRate = [decimal[]]@(0.064d,0.066d,0.0665d,0.066d,0.065d,0.065d,0.064d,0.064d,0.064d,0.064d)
    }
}

# Distressed asset realization heuristics and priority-claim proxies.
$distressOdds = [decimal]'0.05'
$distressYears = 2
$distressRates = [ordered]@{
    Receivables=0.85d; Inventory=0.55d; Prepaid=0.10d; PPE=0.45d
    AssetsForSale=0.65d; Intangibles=0.25d; OtherAssets=0.15d
}
$distressLeaseClaim = [decimal]'0.40'
$distressCost = [decimal]150
$distressTaxAndOtherClaims = $book.TaxPayable + $book.OtherLiabilities

function Get-DiscountFactor([decimal]$rate, [int]$period) {
    $factor = [decimal]1
    $step = [decimal]1 / ([decimal]1 + $rate)
    for ($j = 1; $j -le $period; $j++) { $factor *= $step }
    $factor
}

if ((Get-DiscountFactor 0.25d 2) -ne 0.64d) { throw 'Check failed: 100 at 25% in two periods must be worth 64.' }

$rate = $treasury + $erp
$fy26 = ($guidanceLow + $guidanceHigh) / 2
$q4W = $fy26 - $nineMonthW - $nineMonthR - $q4RetailMixRevenue
$q4R = $q4RetailMixRevenue
$q4Revenue = $q4W + $q4R
$fy26W = $nineMonthW + $q4W
$fy26R = $nineMonthR + $q4R
$p1End = $valuationDate.AddYears(1)
$stubWeight = [decimal]($fiscalEnd2026 - $valuationDate).Days / [decimal]($fiscalEnd2026 - $quarterStart2026).Days
$fy27Weight = 1d - $fiscal27Q4SalesShare * [decimal]($fiscalEnd2027 - $p1End).Days / [decimal]($fiscalEnd2027 - $quarterStart2027).Days
$q4Gross = $q4W * $q4GrossW + $q4R * $q4GrossR
$q4CleanOperating = $fy26 * $fy26AdjustedMargin - $nineMonthAdjustedEBIT - $unrecognizedRefund
$q4Sbc = $q4Revenue * $q4SbcRate
$q4RnD = $q4Revenue * $q4RnDRate
$q4CoreSGA = $q4Gross - $q4CleanOperating - $q4Sbc - $q4RnD
$q4Capex = $fy26 * $fy26CapexRatio - $nineMonthCapex

$workingCapital = $book.Receivables + $book.Inventory + $book.Prepaid - $book.Payables
$otherAssets = $book.OtherAssets + $book.TaxReceivable + $book.DeferredTaxAsset
$otherLiabilities = $book.OtherLiabilities + $book.TaxPayable + $book.DeferredTaxLiability + $book.EmployeeBenefits
$grossOperatingAssets = $minCash + $book.Receivables + $book.Inventory + $book.Prepaid + $book.PPE + $book.Intangibles + $book.Goodwill + $otherAssets
$operatingCapital = $grossOperatingAssets - $book.Payables - $otherLiabilities
$capitalCheck = $book.Equity + $book.Debt - ($book.Cash - $minCash) - ($book.HaaAssets - $book.HaaLiabilities) - $book.AssetsForSale - ($book.LeaseAssets - $book.LeaseLiability)
if ([math]::Abs($operatingCapital - $capitalCheck) -gt 0.00001d) { throw 'Opening operating asset/debt-equity bridge does not reconcile.' }
$L = $book.Debt / $operatingCapital
$openingDebt = $book.Debt + $book.Swap - $haaRepayment
$priorDividend = $priorHolderDividendPerShare * $basicShares
$afterHaaCash = $book.Cash + $haaProceeds - $haaRepayment
$availableCash = $afterHaaCash - $priorDividend - $trappedCash
$excessCash = [math]::Max(0d, $availableCash - $minCash)
$propertyValue = $book.AssetsForSale * $propertyRealization
$excess = $excessCash + $propertyValue
$opCashRatio = $minCash / $fy26

function Get-OperatingPlan($case, [bool]$holdPreFade) {
    $rows = @()
    $previousSales = $fy26
    $lastW = $fy26W
    $lastR = $fy26R
    for ($i = 0; $i -lt 10; $i++) {
        $year = $i + 1
        $w = $lastW * (1d + $case.WVol[$i]) * (1d + $case.WPx[$i])
        $r = $lastR * (1d + $case.RVol[$i]) * (1d + $case.RPx[$i])
        $sales = $w + $r
        $gw = $w * $case.GW[$i]
        $gr = $r * $case.GR[$i]
        $core = $case.Fixed[$i] + $case.Variable[$i] * $sales
        $rnd = $sales * $case.RnD
        $sbc = $sales * $case.SBC
        $fees = $sales * $case.Fees
        $rent = $sales * $case.Rent
        $transition = $case.Transition[$i]
        $da = $sales * $case.DA[$i]
        $capRatio = 0d
        if ($year -le $fadeYear) { $capRatio = $case.Capex[$i] }
        if ($year -eq 1) {
            $capexFirst = $sales * $capRatio * $fy27Weight + $q4Capex * $stubWeight
            $w = $w * $fy27Weight + $q4W * $stubWeight
            $r = $r * $fy27Weight + $q4R * $stubWeight
            $sales = $w + $r
            $gw = $gw * $fy27Weight + ($q4W * $q4GrossW) * $stubWeight
            $gr = $gr * $fy27Weight + ($q4R * $q4GrossR) * $stubWeight
            $core = $core * $fy27Weight + $q4CoreSGA * $stubWeight
            $rnd = $rnd * $fy27Weight + $q4RnD * $stubWeight
            $sbc = $sbc * $fy27Weight + $q4Sbc * $stubWeight
            $fees = $fees * $fy27Weight + ($q4Revenue * $q4Factoring) * $stubWeight
            $rent = $rent * $fy27Weight + ($q4Revenue * $q4LeaseAdjustment) * $stubWeight
            $transition = $transition * $fy27Weight + $q4CashTransition * $stubWeight
            $da = $da * $fy27Weight + ($q4Revenue * $q4DARate) * $stubWeight
            $capRatio = $capexFirst / $sales
        }
        $grossAr = $sales * $case.GrossAR[$i]
        $soldAr = [math]::Min($sales * $case.SoldAR[$i], $soldReceivablesFacilityCeiling)
        $inv = $sales * $case.Inventory[$i]
        $ap = $sales * $case.AP[$i]
        $pre = $sales * $case.Prepaid
        if ($holdPreFade -and $year -gt $fadeYear) {
            $anchor = $rows[$fadeYear - 1]
            $scale = $sales / $anchor.Sales
            $gw = $anchor.GPW * $scale
            $gr = $anchor.GPR * $scale
            $core = $anchor.Core * $scale
            $rnd = $anchor.RnD * $scale
            $sbc = $anchor.SBC * $scale
            $fees = $anchor.Fees * $scale
            $rent = $anchor.Rent * $scale
            $transition = $anchor.Transition * $scale
            $da = $anchor.DA * $scale
            $capRatio = $anchor.CapexRatio
            $grossAr = $anchor.GrossAR * $scale
            $soldAr = $anchor.SoldAR * $scale
            $inv = $anchor.Inventory * $scale
            $ap = $anchor.AP * $scale
            $pre = $anchor.Prepaid * $scale
        }
        $e = $gw + $gr - $core - $rnd - $sbc - $fees - $rent - $transition
        $rows += [pscustomobject]@{
            Year=$year; Date=$valuationDate.AddYears($year).ToString('yyyy-MM-dd')
            W=$w; Retail=$r; Sales=$sales; Growth=$sales/$previousSales-1d
            GPW=$gw; GPR=$gr; Core=$core; RnD=$rnd; SBC=$sbc; Fees=$fees; Rent=$rent
            Transition=$transition; EBIT=$e; Margin=$e/$sales; DA=$da; CapexRatio=$capRatio
            GrossAR=$grossAr; SoldAR=$soldAr; AR=$grossAr-$soldAr; Inventory=$inv; AP=$ap
            Prepaid=$pre; WC=$grossAr-$soldAr+$inv+$pre-$ap; Cash=$sales*$opCashRatio
            TaxRate=$case.Tax[$i]; DebtRate=$case.DebtRate[$i]; SoftwareRate=$case.Software
        }
        $lastW = $w
        $lastR = $r
        $previousSales = $sales
    }
    if (!$holdPreFade) {
        $p10 = $rows[9]
        $terminalR = $case.R
        if ($null -eq $terminalR) { $terminalR = $rate }
        $sales11 = $p10.Sales * (1d + $case.G)
        $terminalNopat = $p10.EBIT * (1d + $case.G) * (1d - $p10.TaxRate)
        $neededNetInvestment = ($case.G / $terminalR) * $terminalNopat
        $steadyCapex = $p10.DA * (1d + $case.G) + $neededNetInvestment - ($p10.WC + $p10.Cash) * $case.G
        $capexAnchor = $rows[$fadeYear - 1].CapexRatio
        $terminalCapexRatio = $steadyCapex / $sales11
        for ($j = $fadeYear; $j -lt 10; $j++) {
            $weight = [decimal]($j + 1 - $fadeYear) / [decimal](10 - $fadeYear)
            $rows[$j].CapexRatio = $capexAnchor + $weight * ($terminalCapexRatio - $capexAnchor)
        }
    }
    $rows
}

function Get-Valuation($case, [decimal]$discountRate, [bool]$noNewBorrowing, [bool]$holdPreFade) {
    $plan = @(Get-OperatingPlan $case $holdPreFade)
    $debt = $openingDebt
    $wc = $workingCapital
    $cash = $minCash
    $ppe = $book.PPE
    $intangible = $book.Intangibles
    $equity = $operatingCapital - $openingDebt
    $presentCash = 0d
    $rows = @()
    foreach ($p in $plan) {
        $int = $debt * $p.DebtRate
        $ebt = $p.EBIT - $int
        $tax = [math]::Max(0d,$ebt) * $p.TaxRate
        $ni = $ebt - $tax
        $capex = $p.Sales * $p.CapexRatio
        $intangibleCapex = $p.Sales * $p.SoftwareRate
        $intangibleDA = 45d + $p.Sales * 0.002d
        $ppe += ($capex - $intangibleCapex) - ($p.DA - $intangibleDA)
        $intangible += $intangibleCapex - $intangibleDA
        $dWC = $p.WC - $wc
        $other = $p.Cash - $cash
        $netInvestment = $capex - $p.DA + $dWC + $other
        $unconstrained = $L * $netInvestment
        if ($noNewBorrowing) { $unconstrained = [math]::Min(0d,$unconstrained) }
        $creditEbitda = $p.EBIT + $p.DA + $cashChargeAddback * $p.Transition
        $grossLimit = [math]::Min($lenderLeverageCeiling * $creditEbitda + $p.Cash, $creditEbitda / ($lenderCoverageFloor * $p.DebtRate))
        $newDebt = [math]::Max(-$debt,[math]::Min($unconstrained,$grossLimit - $debt))
        $fcfe = $ni - $netInvestment + $newDebt
        $df = Get-DiscountFactor $discountRate $p.Year
        $pv = $fcfe * $df
        $closingDebt = $debt + $newDebt
        $equity += $ni - $fcfe
        $opAssets = $p.Cash + $p.AR + $p.Inventory + $p.Prepaid + $ppe + $intangible + $book.Goodwill + $otherAssets
        $opLiabilities = $p.AP + $otherLiabilities
        $ic = $opAssets - $opLiabilities
        $balanceError = $opAssets - $opLiabilities - $closingDebt - $equity
        if ([math]::Abs($balanceError) -gt 0.00001d) { throw "Operating balance sheet failed in period $($p.Year)." }
        $rows += [pscustomobject]@{
            Plan=$p; Gross=$p.GPW+$p.GPR; Interest=$int; EBT=$ebt; Tax=$tax; NI=$ni
            Capex=$capex; DWC=$dWC; Other=$other; Investment=$netInvestment
            OpeningDebt=$debt; NewDebt=$newDebt; ClosingDebt=$closingDebt
            DebtTrim=$unconstrained-$newDebt; CreditEBITDA=$creditEbitda; CreditNetMultiple=($closingDebt-$p.Cash)/$creditEbitda
            FCFE=$fcfe; DF=$df; PV=$pv; PPE=$ppe; Intangibles=$intangible
            OpAssets=$opAssets; OpLiabilities=$opLiabilities; IC=$ic; Equity=$equity; Error=$balanceError
        }
        $debt = $closingDebt
        $wc = $p.WC
        $cash = $p.Cash
        $presentCash += $pv
    }
    $last = $plan[9]
    $g = [decimal]$case.G
    $R = $case.R
    if ($null -eq $R) { $R = $discountRate }
    if ($g -ge $discountRate -or $g -ge $R) { throw 'Terminal growth exceeds the model bounds.' }
    $sales11 = $last.Sales * (1d + $g)
    $ebit11 = $last.EBIT * (1d + $g)
    $nopat11 = $ebit11 * (1d - $last.TaxRate)
    $interest11 = $debt * $last.DebtRate
    $ni11 = $ebit11 - $interest11 - [math]::Max(0d,$ebit11 - $interest11) * $last.TaxRate
    $reinvestmentShare = $g / $R
    $investment11 = $reinvestmentShare * $nopat11
    $debt11 = $L * $investment11
    if ($noNewBorrowing) { $debt11 = 0d }
    $fcfe11 = $ni11 - $investment11 + $debt11
    $tv = $fcfe11 / ($discountRate - $g)
    $pvTv = $tv * (Get-DiscountFactor $discountRate 10)
    $equityValue = $presentCash + $pvTv + $excess
    $ratioBasedInvestment = $last.CapexRatio*$sales11 - $last.DA*(1d+$g) + ($last.WC+$last.Cash)*$g
    [pscustomobject]@{
        Rows=$rows; R=$R; G=$g; ReinvestmentShare=$reinvestmentShare; Sales11=$sales11; EBIT11=$ebit11
        NOPAT11=$nopat11; Interest11=$interest11; NI11=$ni11; Investment11=$investment11; Borrow11=$debt11
        FCFE11=$fcfe11; TV=$tv; PVTv=$pvTv; PVExplicit=$presentCash; Equity=$equityValue
        RawPerShare=$equityValue/$shares; PerShare=[math]::Max(0d,$equityValue/$shares)
        RatioInvestment11=$ratioBasedInvestment; DebtGrowth11=$debt11/$debt
    }
}

$distressAssets = $availableCash
$distressRecoveries = @([pscustomobject]@{ Category='Available cash'; Book=$availableCash; Rate=1d; Realization=$availableCash })
foreach ($item in $distressRates.GetEnumerator()) {
    $recovery = $book[$item.Key] * $item.Value
    $distressAssets += $recovery
    $distressRecoveries += [pscustomobject]@{ Category=$item.Key; Book=$book[$item.Key]; Rate=$item.Value; Realization=$recovery }
}
$distressClaims = $openingDebt + $book.Payables + $book.EmployeeBenefits + $distressTaxAndOtherClaims + $book.LeaseLiability * $distressLeaseClaim + $distressCost
$distressResidual = $distressAssets - $distressClaims
$distressValue = [math]::Max(0d,$distressResidual) * (Get-DiscountFactor $rate $distressYears) / $shares
$weightedValue = $distressValue * $distressOdds
$totalOdds = $distressOdds

'OPENING|r|L|dated debt|post-HAA debt|filed cash|post-HAA cash|prior dividend|cash reserve|trapped reserve|cash excess|property value|excess total|operating capital|working capital'
'OPENING|{0:F6}|{1:F12}|{2:F3}|{3:F3}|{4:F3}|{5:F3}|{6:F6}|{7:F3}|{8:F3}|{9:F6}|{10:F6}|{11:F6}|{12:F3}|{13:F3}' -f $rate,$L,$book.Debt,$openingDebt,$book.Cash,$afterHaaCash,$priorDividend,$minCash,$trappedCash,$excessCash,$propertyValue,$excess,$operatingCapital,$workingCapital
'STUB|Q4 W|Q4 R|Q4 clean EBIT before finance/rent/transition|Q4 cash capex|stub weight|FY27 weight'
'STUB|{0:F3}|{1:F3}|{2:F3}|{3:F3}|{4:F8}|{5:F8}' -f $q4W,$q4R,$q4CleanOperating,$q4Capex,$stubWeight,$fy27Weight

foreach ($id in $scenarios.Keys) {
    $case = $scenarios[$id]
    $base = Get-Valuation $case $rate $false $false
    $down = Get-Valuation $case ($rate - 0.01d) $false $false
    $up = Get-Valuation $case ($rate + 0.01d) $false $false
    $noDebt = Get-Valuation $case $rate $true $false
    $held = Get-Valuation $case $rate $false $true
    if ([math]::Abs($base.Investment11 - $base.RatioInvestment11) -gt 0.001d) { throw "Terminal rolling balance sheet and R formula disagree for $id." }
    $weightedValue += $base.PerShare * $case.Odds
    $totalOdds += $case.Odds
    "CASE|$id|$($case.Name)"
    'P&L|n|W|R|Sales|Growth%|Gross|Core SGA|R&D|SBC|Factoring|Lease adjust|Transition|EBIT|EBIT%|Interest|EBT|Tax|NI'
    foreach ($v in $base.Rows) {
        $p = $v.Plan
        'P&L|{0}|{1:F1}|{2:F1}|{3:F1}|{4:F2}|{5:F1}|{6:F1}|{7:F1}|{8:F1}|{9:F1}|{10:F1}|{11:F1}|{12:F1}|{13:F2}|{14:F1}|{15:F1}|{16:F1}|{17:F1}' -f $p.Year,$p.W,$p.Retail,$p.Sales,($p.Growth*100d),$v.Gross,$p.Core,$p.RnD,$p.SBC,$p.Fees,$p.Rent,$p.Transition,$p.EBIT,($p.Margin*100d),$v.Interest,$v.EBT,$v.Tax,$v.NI
    }
    'FCFE|n|NI|DA|Capex|WC investment|Other|Net investment|Net debt issued|FCFE|DF|PV|Credit trim'
    foreach ($v in $base.Rows) {
        'FCFE|{0}|{1:F1}|{2:F1}|{3:F1}|{4:F1}|{5:F1}|{6:F1}|{7:F1}|{8:F1}|{9:F6}|{10:F1}|{11:F1}' -f $v.Plan.Year,$v.NI,$v.Plan.DA,$v.Capex,$v.DWC,$v.Other,$v.Investment,$v.NewDebt,$v.FCFE,$v.DF,$v.PV,$v.DebtTrim
    }
    'BS|n|Cash|AR gross|Sold AR|AR net|Inventory|Prepaid|PPE|Intangibles|Assets|AP|Liabs|IC|Debt|Equity|Check|Credit multiple'
    foreach ($v in $base.Rows) {
        $p = $v.Plan
        'BS|{0}|{1:F1}|{2:F1}|{3:F1}|{4:F1}|{5:F1}|{6:F1}|{7:F1}|{8:F1}|{9:F1}|{10:F1}|{11:F1}|{12:F1}|{13:F1}|{14:F1}|{15:F7}|{16:F2}' -f $p.Year,$p.Cash,$p.GrossAR,$p.SoldAR,$p.AR,$p.Inventory,$p.Prepaid,$v.PPE,$v.Intangibles,$v.OpAssets,$p.AP,$v.OpLiabilities,$v.IC,$v.ClosingDebt,$v.Equity,$v.Error,$v.CreditNetMultiple
    }
    'TERM|g|R|g/R|Sales|EBIT|NOPAT|Int|NI|Net Inv|Debt|FCFE|TV|PV TV|PV FCFE|Equity|Raw $/sh|Floored $/sh|Debt growth'
    'TERM|{0:F6}|{1:F6}|{2:F8}|{3:F3}|{4:F3}|{5:F3}|{6:F3}|{7:F3}|{8:F3}|{9:F3}|{10:F3}|{11:F3}|{12:F3}|{13:F3}|{14:F3}|{15:F6}|{16:F6}|{17:F8}' -f $base.G,$base.R,$base.ReinvestmentShare,$base.Sales11,$base.EBIT11,$base.NOPAT11,$base.Interest11,$base.NI11,$base.Investment11,$base.Borrow11,$base.FCFE11,$base.TV,$base.PVTv,$base.PVExplicit,$base.Equity,$base.RawPerShare,$base.PerShare,$base.DebtGrowth11
    'SENS|{0}|{1:F6}|{2:F6}|{3:F6}|{4:F6}' -f $id,$down.PerShare,$up.PerShare,$noDebt.PerShare,$held.PerShare
}

$distressRecoveries | Format-Table -AutoSize
'D|assets {0:F6}|claims {1:F6}|nominal residual {2:F6}|unfloored PV per share {3:F6}|floored PV per share {4:F6}' -f $distressAssets,$distressClaims,$distressResidual,($distressResidual*(Get-DiscountFactor $rate $distressYears)/$shares),$distressValue
if ($totalOdds -ne 1d) { throw 'Weights do not sum to one.' }
'WEIGHTED|{0:F6}' -f $weightedValue
