$ErrorActionPreference = 'Stop'

# All monetary inputs are USD millions. Rates are decimal fractions.
$valuationDate = [datetime]'2026-11-30'
$fiscalClose = [datetime]'2026-10-25'
$guidedQuarterEnd = [datetime]'2027-01-31'
$nextFiscalClose = [datetime]'2027-10-31'
$treasury = 0.0493d
$erp = 0.0441d
$discountRate = $treasury + $erp
$shares = 798d
$basicDividendShares = 793d
$dividendPerShare = 0.53d
$minimumCash = 1500d
$restrictedCash = 57d
$refinanceStubRate = 0.045d
$preFadeYear = 3
$nextFiscalQ1Days = 91d
$probabilities = [ordered]@{ A = 0.55d; B = 0.20d; C = 0.15d; D = 0.09d; E = 0.01d }

# FY26 Form 8-K Exhibit 99.1. FY24 and FY25 Form 10-K FY25 pp. 47, 49 and 52 / Note 8.
$reported = @{ Revenue = 34446d; Cash = 7239d; ShortInv = 2100d; LongInv = 4756d; Debt = 6532d; Equity = 26106d; Assets = 45400d
    AR = 8998d; Inventory = 6889d; Accrued = 6696d; Contract = 3585d; PPE = 5854d; Goodwill = 3875d; Intangibles = 339d
    OtherAssets = 5350d; OtherLiab = 2481d; EBIT = 11087d; Settlement = 253d; Restructuring = 8d; Pretax = 11537d; ETRProvision = 1449d
    CashTax = 932d; TaxRefunds = 35d; Interest = 274d }
$history = @(
    @{ Year=2024; Revenue=27176d; CashInv=12258d; Debt=6259d; Equity=19001d; Dividend=327d; EBIT=7867d; Adj=0d; Pretax=8152d; ETRProvision=975d; CashTax=957d; TaxRefunds=15d }
    @{ Year=2025; Revenue=28368d; CashInv=12900d; Debt=6555d; Equity=20415d; Dividend=365d; EBIT=8289d; Adj=222d; Pretax=9271d; ETRProvision=2273d; CashTax=1504d; TaxRefunds=90d }
)
$historyOperatingTax = 0.15d
$memoSbcRatio = 0.02d

# Q1 FY27 guide: segment revenue. Gross margins and operating expenses convert guidance to a
# normalized income statement with regular SBC and asset amortization. Q1 working balances are estimates.
$guide = @{ S = 8700d; G = 2000d; O = 400d; GM = @(0.557d,0.353d,0.195d); RD = 1232d; Selling = 258d; GA = 230d
    Tax = 0.13d; Capex = 800d; DA = 160d; Acq = 65d; ARChange = 600d; InventoryChange = 350d; AccruedChange = 210d; ContractChange = 150d; CashChange = 120d }
# 48D receivable included in reported other assets. Collection timing is judgment.
$refunds = @(0d,1000d,200d,0d,0d,0d,0d,0d,0d,0d)
# Continued balance sheet values netted as operating. Historic 2026 capital cash flows inform near-term ratios.
# Case profiles are [period 1 after Q1, period 3, period 10]; Period 2 closes 55% of the initial gap.
# Costs rows: equipment/AGS/Other gross margin, then RD, selling, G&A as shares of sales.
# WC rows: receivables, inventory, payables/accruals (ex-dividend), customer contract liabilities as shares of sales.
$profiles = [ordered]@{
 A = @{
    S=@(9050d,9250d,9400d,9550d); G=@(1930d,2020d,2100d,2150d); O=@(350d,350d,400d,400d)
    Vol=@(0.105d,0.073d,0.055d,0.032d,0.027d,0.022d,0.019d,0.016d,0.015d); Mix=@(0.028d,0.022d,0.018d,0.015d,0.013d,0.012d,0.011d,0.010d,0.009d)
    Base=@(0.089d,0.071d,0.061d,0.053d,0.044d,0.039d,0.032d,0.026d,0.020d); PerTool=@(0.035d,0.035d,0.030d,0.026d,0.022d,0.018d,0.016d,0.014d,0.012d)
    Other=@(0.04d,0.03d,0.025d,0.02d,0.02d,0.02d,0.02d,0.02d,0.02d)
    GrossS=@(0.557d,0.566d,0.545d); GrossG=@(0.355d,0.371d,0.360d); GrossO=@(0.190d,0.200d,0.190d)
    RD=@(0.107d,0.106d,0.109d); Selling=@(0.024d,0.0225d,0.025d); GA=@(0.0215d,0.0195d,0.0205d)
    AR=@(0.231d,0.225d,0.212d); Inventory=@(0.175d,0.172d,0.162d); Accrued=@(0.175d,0.175d,0.175d); Contract=@(0.077d,0.076d,0.074d)
    Tax=@(0.135d,0.148d,0.165d); DA=@(0.016d,0.0175d,0.018d); Capex=@(0.076d,0.082d); Acq=0.0030d; Interest=0.045d; Growth=0.0225d; R=$discountRate
 }
 B = @{
    S=@(9250d,9700d,10000d,10350d); G=@(1980d,2100d,2200d,2260d); O=@(350d,350d,400d,400d)
    Vol=@(0.150d,0.130d,0.095d,0.078d,0.058d,0.047d,0.034d,0.026d,0.022d); Mix=@(0.045d,0.040d,0.035d,0.030d,0.025d,0.020d,0.018d,0.015d,0.013d)
    Base=@(0.105d,0.108d,0.097d,0.087d,0.071d,0.059d,0.047d,0.036d,0.027d); PerTool=@(0.055d,0.053d,0.050d,0.045d,0.038d,0.030d,0.024d,0.019d,0.015d)
    Other=@(0.05d,0.04d,0.035d,0.03d,0.03d,0.025d,0.025d,0.025d,0.025d)
    GrossS=@(0.563d,0.591d,0.582d); GrossG=@(0.357d,0.390d,0.400d); GrossO=@(0.190d,0.205d,0.200d)
    RD=@(0.107d,0.105d,0.113d); Selling=@(0.024d,0.022d,0.0225d); GA=@(0.0215d,0.0185d,0.0195d)
    AR=@(0.235d,0.231d,0.213d); Inventory=@(0.178d,0.176d,0.166d); Accrued=@(0.175d,0.177d,0.175d); Contract=@(0.078d,0.080d,0.078d)
    Tax=@(0.132d,0.145d,0.160d); DA=@(0.0165d,0.019d,0.020d); Capex=@(0.085d,0.090d); Acq=0.0055d; Interest=0.045d; Growth=0.030d; R=0.18d
 }
 C = @{
    S=@(8700d,8580d,8520d,8480d); G=@(1930d,1970d,2000d,2020d); O=@(350d,350d,400d,400d)
    Vol=@(0.032d,0.005d,-0.020d,-0.012d,0.004d,0.012d,0.014d,0.012d,0.010d); Mix=@(0.005d,-0.010d,-0.012d,-0.006d,0d,0.004d,0.006d,0.007d,0.008d)
    Base=@(0.065d,0.047d,0.030d,0.016d,0.010d,0.008d,0.009d,0.010d,0.010d); PerTool=@(0.024d,0.018d,0.011d,0.008d,0.006d,0.007d,0.008d,0.009d,0.010d)
    Other=@(0.01d,0.005d,0d,0d,0.01d,0.015d,0.018d,0.018d,0.018d)
    GrossS=@(0.550d,0.521d,0.493d); GrossG=@(0.352d,0.345d,0.339d); GrossO=@(0.190d,0.178d,0.180d)
    RD=@(0.111d,0.119d,0.120d); Selling=@(0.0245d,0.027d,0.0275d); GA=@(0.0215d,0.024d,0.0235d)
    AR=@(0.236d,0.238d,0.217d); Inventory=@(0.181d,0.189d,0.168d); Accrued=@(0.173d,0.170d,0.174d); Contract=@(0.075d,0.070d,0.071d)
    Tax=@(0.142d,0.152d,0.170d); DA=@(0.0165d,0.0185d,0.018d); Capex=@(0.071d,0.064d); Acq=0.0024d; Interest=0.0485d; Growth=0.018d; R=$discountRate
 }
 D = @{
    S=@(8000d,7750d,7900d,8000d); G=@(1830d,1860d,1900d,1940d); O=@(340d,340d,370d,380d)
    Vol=@(-0.012d,0.032d,0.060d,0.051d,0.034d,0.027d,0.019d,0.015d,0.012d); Mix=@(0.002d,0.008d,0.014d,0.014d,0.011d,0.010d,0.008d,0.007d,0.007d)
    Base=@(0.010d,0.032d,0.045d,0.046d,0.036d,0.028d,0.023d,0.017d,0.014d); PerTool=@(0.016d,0.018d,0.021d,0.022d,0.019d,0.015d,0.012d,0.010d,0.009d)
    Other=@(-0.05d,0.01d,0.02d,0.02d,0.018d,0.018d,0.018d,0.018d,0.018d)
    GrossS=@(0.545d,0.519d,0.533d); GrossG=@(0.347d,0.339d,0.348d); GrossO=@(0.180d,0.170d,0.180d)
    RD=@(0.111d,0.116d,0.112d); Selling=@(0.025d,0.027d,0.026d); GA=@(0.023d,0.0245d,0.024d)
    AR=@(0.252d,0.241d,0.219d); Inventory=@(0.199d,0.198d,0.174d); Accrued=@(0.173d,0.167d,0.174d); Contract=@(0.074d,0.067d,0.071d)
    Tax=@(0.150d,0.168d,0.185d); DA=@(0.0165d,0.0195d,0.0185d); Capex=@(0.068d,0.062d); Acq=0.0020d; Interest=0.0515d; Growth=0.018d; R=$discountRate
 }
}
# Period-2 stressed recovery. Liquid funds below include remaining short/long investments.
$distress = @{ Period=2; Cash=1500d; AR=0.55d; Inventory=0.25d; PPE=0.35d; Other=0.18d; SeniorAndPaper=6600d; Customer=0.75d; Admin=650d }

function Get-DiscountFactor([decimal]$Rate, [int]$Periods) {
    $factor = 1d
    for ($period=0; $period -lt $Periods; $period++) { $factor *= (1d + $Rate) }
    return $factor
}
if (121d / (Get-DiscountFactor 0.10d 2) -ne 100d) { throw 'Decimal known calculation failed.' }

function Get-Rate($anchors, [int]$year) {
    if ($year -eq 1) { return $anchors[0] }
    if ($year -eq 2) { return $anchors[0] + 0.55d * ($anchors[1]-$anchors[0]) }
    return $anchors[1] + (([decimal]$year-3d)/7d) * ($anchors[2]-$anchors[1])
}
function Assert-Tie([decimal]$amount, [string]$name) {
    if ($amount -gt 0.000001d -or $amount -lt -0.000001d) { throw ('{0} does not balance: {1}' -f $name,$amount) }
}
function Get-OperatingCapital($bs) {
    return $bs.MinCash+$bs.AR+$bs.Inventory+$bs.Plant+$bs.OtherAssets-$bs.Accrued-$bs.Contract-$bs.OtherLiab
}
function Get-EquityFloor([decimal]$amount) {
    if ($amount -lt 0d) { return 0d }
    return $amount
}
function Write-Row([string]$type, $fields) {
    $parts = foreach ($field in $fields) {
        if ($field -is [decimal]) { '{0:F2}' -f $field } else { [string]$field }
    }
    Write-Output ($type + '|' + ($parts -join '|'))
}

$dividend = $basicDividendShares*$dividendPerShare
$minimumRatio = $minimumCash/$reported.Revenue
$reportedCashInv = $reported.Cash+$reported.ShortInv+$reported.LongInv
$reportedExcess = $reportedCashInv-$minimumCash-$dividend
$latest = @{ MinCash=$minimumCash; AR=$reported.AR; Inventory=$reported.Inventory; Accrued=$reported.Accrued-$dividend; Contract=$reported.Contract
    Plant=$reported.PPE+$reported.Goodwill+$reported.Intangibles; OtherAssets=$reported.OtherAssets; OtherLiab=$reported.OtherLiab
    Debt=$reported.Debt; Equity=$reported.Equity-$reportedExcess }
$latestCapital = Get-OperatingCapital $latest
$leverage = $latest.Debt/$latestCapital
Assert-Tie ($latestCapital-$latest.Debt-$latest.Equity) 'FY26 operating capital'
Assert-Tie ($reportedCashInv+$reported.AR+$reported.Inventory+$latest.Plant+$reported.OtherAssets-$reported.Assets) 'FY26 reported assets'

$q1Days = [decimal]($guidedQuarterEnd-$fiscalClose).Days
$elapsed = [decimal]($valuationDate-$fiscalClose).Days
$afterCutoffDays = [decimal]($valuationDate.AddYears(1)-$nextFiscalClose).Days
$elapsedShare = $elapsed/$q1Days
$q1Remainder = 1d-$elapsedShare
$nextQ1Share = $afterCutoffDays/$nextFiscalQ1Days
$q1Revenue = $guide.S+$guide.G+$guide.O
$q1Gross = $guide.S*$guide.GM[0]+$guide.G*$guide.GM[1]+$guide.O*$guide.GM[2]
$q1Ebit = $q1Gross-$guide.RD-$guide.Selling-$guide.GA
$stubInterest = $latest.Debt*$refinanceStubRate*$elapsed/365d
$stubNI = ($q1Ebit*$elapsedShare-$stubInterest)*(1d-$guide.Tax)
$stubWork = ($guide.ARChange+$guide.InventoryChange-$guide.AccruedChange-$guide.ContractChange)*$elapsedShare
$stubCashNeed = $guide.CashChange*$elapsedShare
$stubInvestment = ($guide.Capex-$guide.DA+$guide.Acq)*$elapsedShare+$stubWork+$stubCashNeed
$stubCash = $stubNI-$stubInvestment
$excessAssets = $reportedExcess+$stubCash
$opening = $latest.Clone()
$opening.MinCash += $stubCashNeed
$opening.AR += $guide.ARChange*$elapsedShare
$opening.Inventory += $guide.InventoryChange*$elapsedShare
$opening.Accrued += $guide.AccruedChange*$elapsedShare
$opening.Contract += $guide.ContractChange*$elapsedShare
$opening.Plant += ($guide.Capex-$guide.DA+$guide.Acq)*$elapsedShare
$opening.Equity += $stubInvestment
Assert-Tie ((Get-OperatingCapital $opening)-$opening.Debt-$opening.Equity) 'November operating capital'
$baseInterest = $reported.Interest/($history[-1].Debt)
$actual2026 = $reported.Clone()
$actual2026.Year=2026
$actual2026.CashInv=$reportedCashInv
$actual2026.Dividend=$dividend
$actual2026.Adj=$reported.Settlement+$reported.Restructuring
$observations = $history + @($actual2026)
$previousCapital = 0d

Write-Row 'CONST' @(($discountRate*100d),($treasury*100d),($erp*100d),($shares),($reportedExcess),($excessAssets),($latestCapital),($leverage*100d),($minimumRatio*100d),($baseInterest*100d))
Write-Row 'STUB' @(($elapsed),($q1Days),($afterCutoffDays),($nextFiscalQ1Days),($q1Revenue),($q1Gross),($q1Ebit),($stubInterest),($stubNI),($stubWork),($stubCashNeed),($stubInvestment),($stubCash),($dividend),($restrictedCash))
Write-Row 'OPEN' @(($opening.MinCash),($opening.AR),($opening.Inventory),($opening.Plant),($opening.OtherAssets),($opening.Accrued),($opening.Contract),($opening.OtherLiab),($opening.Debt),($opening.Equity))
foreach ($row in $observations) {
    $capital = $row.Equity+$row.Debt-$row.CashInv+$minimumRatio*$row.Revenue+$row.Dividend
    $average = $capital
    if ($previousCapital -gt 0d) { $average=($previousCapital+$capital)/2d }
    $nopat = ($row.EBIT+$row.Adj)*(1d-$historyOperatingTax)
    Write-Row 'HIST' @(($row.Year),($capital),($average),($nopat),($nopat/$average*100d),($row.ETRProvision/$row.Pretax*100d),(($row.CashTax-$row.TaxRefunds)/$row.Pretax*100d))
    $previousCapital=$capital
}

function Get-Case($case, [decimal]$rate, [bool]$noBorrow, [bool]$freeze, [bool]$emit) {
    $rows = [System.Collections.Generic.List[hashtable]]::new()
    $start = @{ S=$guide.S*$q1Remainder; G=$guide.G*$q1Remainder; O=$guide.O*$q1Remainder }
    $afterGuide = @{}
    foreach ($segment in @('S','G','O')) {
        $afterGuide[$segment]=$case[$segment][0]+$case[$segment][1]+$case[$segment][2]+$case[$segment][3]*$nextQ1Share
        $start[$segment]+=$afterGuide[$segment]
    }
    $postRevenue = $afterGuide.S+$afterGuide.G+$afterGuide.O
    $segmentSales = $start.Clone()
    $previousRevenue = 0d
    for ($year=1; $year -le 10; $year++) {
        if ($year -gt 1) {
            $i=$year-2
            $segmentSales.S *= (1d+$case.Vol[$i])*(1d+$case.Mix[$i])
            $segmentSales.G *= (1d+$case.Base[$i])*(1d+$case.PerTool[$i])
            $segmentSales.O *= (1d+$case.Other[$i])
        }
        $revenue=$segmentSales.S+$segmentSales.G+$segmentSales.O
        $row=@{ Year=$year; Date=$valuationDate.AddYears($year).ToString('yyyy-MM-dd'); S=$segmentSales.S; G=$segmentSales.G; O=$segmentSales.O; Revenue=$revenue }
        $gross=0d
        if ($year -eq 1) {
            $gross = $q1Gross*$q1Remainder + $afterGuide.S*$case.GrossS[0] + $afterGuide.G*$case.GrossG[0] + $afterGuide.O*$case.GrossO[0]
            foreach ($cost in @('RD','Selling','GA')) { $row[$cost] = $guide[$cost]*$q1Remainder + $postRevenue*$case[$cost][0] }
            $row.DA = $guide.DA*$q1Remainder+$postRevenue*$case.DA[0]
        } else {
            $gross = $segmentSales.S*(Get-Rate $case.GrossS $year) + $segmentSales.G*(Get-Rate $case.GrossG $year) + $segmentSales.O*(Get-Rate $case.GrossO $year)
            foreach ($cost in @('RD','Selling','GA')) { $row[$cost] = $revenue*(Get-Rate $case[$cost] $year) }
            $row.DA = $revenue*(Get-Rate $case.DA $year)
        }
        $row.Gross=$gross
        $row.EBIT=$gross-$row.RD-$row.Selling-$row.GA
        $row.TaxRate=Get-Rate $case.Tax $year
        $row.Growth='stub'
        if ($previousRevenue -gt 0d) { $row.Growth = 100d*($revenue/$previousRevenue-1d) }
        $previousRevenue=$revenue
        $rows.Add($row)
    }

    # Solve year-10 gross capex to make continued expense/balance ratios consistent with the
    # prescribed year-11 net investment. No immediate reset in economically required reinvestment.
    $last = $rows[9]
    $g = $case.Growth
    $R = $case.R
    # A changed discount rate moves R only where the rule sets it equal to r.
    if ($case.R -eq $discountRate) { $R = $rate }
    $lastMargin = $last.EBIT/$last.Revenue
    $terminalWC = $case.AR[2]+$case.Inventory[2]-$case.Accrued[2]-$case.Contract[2]
    $capexTerminal = $case.DA[2] + ($g/$case.R)*$lastMargin*(1d-$case.Tax[2]) - $case.Acq - ($terminalWC+$minimumRatio)*$g/(1d+$g)
    $capexAnchors = @($case.Capex[0],$case.Capex[1],$capexTerminal)
    $bs=$opening.Clone()
    $pv=0d
    foreach ($row in $rows) {
        $year=$row.Year
        $revenue=$row.Revenue
        $wcYear=$year
        if ($freeze -and $year -gt $preFadeYear) {
            $wcYear=$preFadeYear
            $base=$rows[$preFadeYear-1]
            $scale=$revenue/$base.Revenue
            foreach ($line in @('Gross','RD','Selling','GA','EBIT','DA')) { $row[$line]=$base[$line]*$scale }
        }
        $end=$bs.Clone()
        foreach ($account in @('AR','Inventory','Accrued','Contract')) {
            $end[$account]=$revenue*(Get-Rate $case[$account] $wcYear)
        }
        $end.MinCash=$revenue*$minimumRatio
        $row.WC=($end.AR-$bs.AR)+($end.Inventory-$bs.Inventory)-($end.Accrued-$bs.Accrued)-($end.Contract-$bs.Contract)
        $row.Capex=$revenue*(Get-Rate $capexAnchors $wcYear)
        $row.Acq=$revenue*$case.Acq
        if ($year -eq 1) {
            $row.Capex=$guide.Capex*$q1Remainder+$postRevenue*$case.Capex[0]
            $row.Acq=$guide.Acq*$q1Remainder+$postRevenue*$case.Acq
        }
        $row.Refund=$refunds[$year-1]
        $row.Other=$row.Acq+$end.MinCash-$bs.MinCash-$row.Refund
        $row.Investment=$row.Capex-$row.DA+$row.WC+$row.Other
        $row.Borrow=0d
        if (-not $noBorrow) { $row.Borrow=$leverage*$row.Investment }
        $row.Interest=$bs.Debt*$case.Interest
        $row.Pretax=$row.EBIT-$row.Interest
        $row.Tax=$row.Pretax*$row.TaxRate
        $row.NI=$row.Pretax-$row.Tax
        $row.MemoSbc=$row.Revenue*$memoSbcRatio
        $row.FCFE=$row.NI-$row.Investment+$row.Borrow
        $row.PV=$row.FCFE/(Get-DiscountFactor $rate $year)
        $pv+=$row.PV
        $end.Plant+=$row.Capex-$row.DA+$row.Acq
        $end.OtherAssets-=$row.Refund
        $end.Debt+=$row.Borrow
        $end.Equity+=$row.NI-$row.FCFE
        Assert-Tie ((Get-OperatingCapital $end)-$end.Debt-$end.Equity) "$year operating balance sheet"
        $row.BS=$end
        $bs=$end
        if ($emit) {
            Write-Row 'OP' @(($year),($row.Date),($row.S),($row.G),($row.O),($revenue),($row.Growth),($row.Gross),($row.RD),($row.Selling),($row.GA),($row.EBIT),($row.EBIT/$revenue*100d),($row.Interest),($row.Tax),($row.NI),($row.MemoSbc))
            Write-Row 'CF' @(($year),($row.DA),($row.Capex),($row.WC),($row.Other),($row.Investment),($row.Borrow),($row.FCFE),($row.PV),($row.Acq),($row.Refund))
            Write-Row 'BS' @(($year),($bs.MinCash),($bs.AR),($bs.Inventory),($bs.Plant),($bs.OtherAssets),($bs.Accrued),($bs.Contract),($bs.OtherLiab),($bs.Debt),($bs.Equity),((Get-OperatingCapital $bs)))
        }
    }
    $last = $rows[9]
    $growthGap = $last.Growth-100d*$g
    if ($growthGap -gt 2d -or $growthGap -lt -2d) { throw 'Period-10 growth does not converge.' }
    $revenue11=$last.Revenue*(1d+$g)
    $ebit11=$last.EBIT*(1d+$g)
    $nopat11=$ebit11*(1d-$last.TaxRate)
    $interest11=$bs.Debt*$case.Interest
    $net11=($ebit11-$interest11)*(1d-$last.TaxRate)
    $investment11=($g/$R)*$nopat11
    $borrow11=0d
    if (-not $noBorrow) { $borrow11=$leverage*$investment11 }
    $cash11=$net11-$investment11+$borrow11
    $tv=$cash11/($rate-$g)
    $pvt=$tv/(Get-DiscountFactor $rate 10)
    $raw=($pv+$pvt+$excessAssets)/$shares
    if ($emit) {
        $explicit11=($last.Capex-$last.DA)*(1d+$g)+($bs.AR+$bs.Inventory-$bs.Accrued-$bs.Contract+$bs.MinCash)*$g+$case.Acq*$revenue11
        Assert-Tie ($investment11-$explicit11) 'year-11 investment ratio continuation'
        $anchor=$rows[$preFadeYear-1]
        Write-Row 'RATIOS' @(($anchor.EBIT/$anchor.Revenue*100d),($anchor.Capex/$anchor.Revenue*100d),($anchor.DA/$anchor.Revenue*100d),(($anchor.BS.AR+$anchor.BS.Inventory-$anchor.BS.Accrued-$anchor.BS.Contract)/$anchor.Revenue*100d),($last.EBIT/$last.Revenue*100d),($capexTerminal*100d),($terminalWC*100d),($last.TaxRate*100d))
        Write-Row 'TV' @(($g*100d),($R*100d),($g/$R*100d),($revenue11),($ebit11),($nopat11),($interest11),($net11),($investment11),($borrow11),($cash11),($tv),($pv),($pvt),($raw),((Get-EquityFloor $raw)))
    }
    return $raw
}

$baseValues = @{}
foreach ($entry in $profiles.GetEnumerator()) {
    $case=$entry.Value
    Write-Output ('CASE|' + $entry.Key)
    $baseLines=@(Get-Case $case $discountRate $false $false $true)
    $base=$baseLines[-1]
    $baseLines[0..($baseLines.Count-2)] | Write-Output
    $baseValues[$entry.Key]=Get-EquityFloor $base
    $down=Get-Case $case ($discountRate-0.01d) $false $false $false
    $up=Get-Case $case ($discountRate+0.01d) $false $false $false
    $without=Get-Case $case $discountRate $true $false $false
    $frozen=Get-Case $case $discountRate $false $true $false
    Write-Row 'SENS' @(($entry.Key),((Get-EquityFloor $down)),((Get-EquityFloor $up)),((Get-EquityFloor $without)),((Get-EquityFloor $frozen)))
}

$recoveryAssets=$distress.Cash+$distress.AR*$opening.AR+$distress.Inventory*$opening.Inventory+$distress.PPE*$reported.PPE+$distress.Other*$reported.OtherAssets
$recoveryClaims=$distress.SeniorAndPaper+$reported.Accrued+$distress.Customer*$reported.Contract+$reported.OtherLiab+$distress.Admin
$recoverySurplus=$recoveryAssets-$recoveryClaims
$distressRaw=$recoverySurplus/(Get-DiscountFactor $discountRate $distress.Period)/$shares
$baseValues.E=Get-EquityFloor $distressRaw
Write-Row 'DISTRESS' @(($distress.Period),($recoveryAssets),($recoveryClaims),($recoverySurplus),($distressRaw),($baseValues.E))
$weighted=0d
$probSum=0d
foreach ($entry in $probabilities.GetEnumerator()) {
    $weighted+=$entry.Value*$baseValues[$entry.Key]
    $probSum+=$entry.Value
    Write-Row 'OUTCOME' @(($entry.Key),($entry.Value),($baseValues[$entry.Key]))
}
Assert-Tie ($probSum-1d) 'probabilities'
Write-Row 'WEIGHTED' @(($probSum),($weighted))

