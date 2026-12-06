$ErrorActionPreference = 'Stop'

# USD billions throughout, except rates, days, dates and dollars per share.
$valuationDate = [datetime]'2026-11-30'
$treasury = 0.0493d
$erp = 0.0441d
$rate = $treasury + $erp
$shares = 24.186d
$daysInYear = 365d
$lastQuarterStart = [datetime]'2026-07-26'
$lastQuarterEnd = [datetime]'2026-10-25'
$fiscal2027End = [datetime]'2027-01-31'
$fiscal2028Q4Start = [datetime]'2027-10-31'
$fiscal2028End = [datetime]'2028-01-30'
$q3Days = [decimal]($lastQuarterEnd - $lastQuarterStart).Days
$q4Days = [decimal]($fiscal2027End - $lastQuarterEnd).Days
$elapsed = [decimal]($valuationDate - $lastQuarterEnd).Days
$nextQ4Days = [decimal]($fiscal2028End - $fiscal2028Q4Start).Days
$nextQ4Included = [decimal]($valuationDate.AddYears(1) - $fiscal2028Q4Start).Days
$refinancingRate = 0.055d
$minimumCashToRunSales = 0.026d
$graphicGM = 0.56d
$runRateGrowthWeight = 0.40d
$freezeYear = 5
$taxBenefits = @(0.050d, 0.040d, 0.030d, 0d, 0d, 0d, 0d, 0d, 0d, 0d)
$graphicsGrowth = @(0.10d, 0.075d, 0.06d, 0.055d, 0.05d, 0.045d, 0.04d, 0.0375d, 0.035d)
$taxRates = @(0.175d, 0.18d, 0.185d, 0.19d, 0.195d, 0.20d, 0.20d, 0.20d, 0.20d, 0.20d)
$exportTaxRates = @(0.18d, 0.19d, 0.20d, 0.205d, 0.21d, 0.21d, 0.21d, 0.21d, 0.21d, 0.21d)

# FY27 Q3 supplement. $0.986 of accrued Groq consideration and $1.7 of
# indefinitely reinvested foreign earnings are latest detailed proxies from Q2.
$filed = @{
    Revenue = 115.844d; GrossProfit = 86.676d; Cash = 29.089d; OperatingCash = 12.000d
    GovDebt = 20.952d; Convertible = 3.471d; CurrentEquity = 44.219d
    LockedEquity = 4.669d; PrivateAssets = 65.528d; TrappedCash = 1.700d
    AR = 81.033d; Inventory = 39.724d; Prepaid = 3.506d; AP = 21.074d; Accrued = 33.287d
    PPE = 19.227d; Goodwill = 26.451d; Intangibles = 4.056d; DTA = 11.383d; OtherAssets = 17.166d
    LeaseAsset = 6.383d; LeaseLiability = 5.777d; LongOpLiability = 13.013d
    Debt = 32.371d; SellerClaim = 0.986d; Equity = 266.666d; TotalAssets = 372.188d
    Q3Buybacks = 22.122d; FY27NineMonthSales = 293.681d
}
$haircuts = @{ Convertible = 0.20d; CurrentEquity = 0.10d; LockedEquity = 0.20d; PrivateAssets = 0.40d }

# Full Q4 FY27 anchor. Revenue, gross margin, operating expense and capex from commentary.
$q4 = @{
    Compute = 120d; Graphics = 10d; GrossMargin = 0.715d; RD = 8.9d; SGA = 2.1d
    Dep = 1.45d; Capex = 6d; Other = 0.8d; Tax = 0.175d
    ARDays = 64d; InvDays = 120d; APDays = 68d
}
# Balance targets use closing annualized run rate. Current accrued liabilities
# exclude the opening seller claim, which is reserved in the equity bridge.
$prepaidRatio = 0.008d
$accruedRatio = 0.070d
$leaseScale = 0.0125d

# Historical capex/NI bases and invested-capital inputs. Debt uses carrying amount.
$historical = @(
    @{ Year = 'FY24'; Revenue = 60.922d; EBIT = 32.972d; Pretax = 33.818d; CashTax = 6.549d; Tax = 0.120d
       Equity = 42.978d; Debt = 9.709d; Cash = 7.280d; Market = 18.704d; Private = 1.321d; Seller = 0d },
    @{ Year = 'FY25'; Revenue = 130.497d; EBIT = 81.453d; Pretax = 84.026d; CashTax = 15.118d; Tax = 0.133d
       Equity = 79.327d; Debt = 8.463d; Cash = 8.589d; Market = 34.621d; Private = 3.387d; Seller = 0d },
    @{ Year = 'FY26'; Revenue = 215.938d; EBIT = 130.387d; Pretax = 141.450d; CashTax = 20.288d; Tax = 0.151d
       Equity = 157.293d; Debt = 8.468d; Cash = 10.605d; Market = 51.951d; Private = 22.251d; Seller = 3.921d }
)

# FY25 peer filings, consolidated balance sheets and operating income.
# Use a common 21% tax rate to avoid discrete tax comparability issues.
$peerTax = 0.21d
$benchmarks = @(
    @{ Name = 'Broadcom'; EBIT = 25.484d; Sales = @(51.574d, 63.887d); Equity = @(67.678d, 81.292d)
       Debt = @(67.566d, 65.136d); CashAndMarketable = @(9.348d, 16.178d) },
    @{ Name = 'Arista'; EBIT = 3.8561d; Sales = @(7.0031d, 9.0057d); Equity = @(9.9948d, 12.3705d)
       Debt = @(0d, 0d); CashAndMarketable = @(8.3035d, 10.7430d) }
)
$oldNotes = @(
    @{Year=2028; Face=1.25d; Coupon=0.0155d}, @{Year=2028; Face=3.50d; Coupon=0.0425d},
    @{Year=2029; Face=3.50d; Coupon=0.0435d}, @{Year=2030; Face=1.50d; Coupon=0.0285d},
    @{Year=2031; Face=1.25d; Coupon=0.0200d}, @{Year=2031; Face=4.00d; Coupon=0.0450d},
    @{Year=2033; Face=3.50d; Coupon=0.0475d}, @{Year=2036; Face=4.00d; Coupon=0.0495d},
    @{Year=2040; Face=1.00d; Coupon=0.0350d}, @{Year=2046; Face=3.00d; Coupon=0.0555d},
    @{Year=2050; Face=2.00d; Coupon=0.0350d}, @{Year=2056; Face=3.50d; Coupon=0.05625d},
    @{Year=2060; Face=0.50d; Coupon=0.0370d}
)
$probability = [ordered]@{ A = 0.50d; B = 0.20d; C = 0.10d; D = 0.10d; E = 0.09d; F = 0.01d }

# Quarters are full FY28. Deploy and Content are years 2-10; other arrays are
# periods 1-10. Index 0 for cost/capex uses the FY28 portion of period 1.
$cases = [ordered]@{
 A = @{
    Name = 'Integrated Platform'; G = 0.035d; R = 0.24d
    C28 = @(147d,164d,184d,199d); G28 = @(11d,11.5d,12d,12.5d)
    Deploy = @(0.25d,0.17d,0.14d,0.11d,0.09d,0.07d,0.055d,0.045d,0.037d)
    Content = @(0.06d,0.05d,0.04d,0.03d,0.02d,0.015d,0.01d,0.005d,0.003d)
    ComputeGM = @(0.736d,0.741d,0.740d,0.730d,0.719d,0.709d,0.699d,0.690d,0.683d,0.675d)
    RD = @(0.070d,0.075d,0.081d,0.087d,0.092d,0.095d,0.098d,0.100d,0.101d,0.102d)
    SGA = @(0.017d,0.018d,0.019d,0.020d,0.021d,0.022d,0.023d,0.024d,0.025d,0.025d)
    Cap = @(0.034d,0.036d,0.038d,0.040d,0.042d,0.043d,0.044d,0.044d,0.044d,0.044d)
    Dep = @(0.013d,0.016d,0.019d,0.022d,0.024d,0.026d,0.028d,0.029d,0.030d,0.031d)
    AR = @(63d,62d,60d,58d,56d,55d,54d,53d,52d,52d)
    Inv = @(119d,115d,111d,108d,105d,103d,102d,101d,100d,100d)
    AP = @(68d,68d,68d,67d,67d,66d,66d,66d,66d,66d)
    Other = 0.008d; Tax = $taxRates; Loss = @(0d,0d,0d,0d,0d,0d,0d,0d,0d,0d)
 }
 B = @{
    Name = 'Custom Silicon'; G = 0.030d; R = 0.20d
    C28 = @(142d,154d,168d,181d); G28 = @(11d,11.5d,12d,12.5d)
    Deploy = @(0.19d,0.13d,0.10d,0.08d,0.065d,0.055d,0.045d,0.040d,0.035d)
    Content = @(0.04d,0.02d,0.01d,0d,-0.005d,0d,0d,0d,0d)
    ComputeGM = @(0.728d,0.732d,0.718d,0.698d,0.676d,0.660d,0.649d,0.641d,0.634d,0.628d)
    RD = @(0.073d,0.080d,0.087d,0.095d,0.101d,0.107d,0.109d,0.110d,0.111d,0.112d)
    SGA = @(0.017d,0.018d,0.019d,0.020d,0.022d,0.023d,0.024d,0.025d,0.026d,0.026d)
    Cap = @(0.034d,0.036d,0.038d,0.040d,0.040d,0.039d,0.038d,0.038d,0.038d,0.038d)
    Dep = @(0.013d,0.016d,0.020d,0.023d,0.025d,0.027d,0.028d,0.028d,0.028d,0.028d)
    AR = @(64d,64d,63d,62d,60d,59d,58d,57d,56d,55d)
    Inv = @(120d,119d,117d,114d,111d,109d,107d,105d,104d,103d)
    AP = @(68d,68d,68d,67d,67d,66d,66d,65d,65d,65d)
    Other = 0.007d; Tax = $taxRates; Loss = @(0d,0d,0d,0d,0d,0d,0d,0d,0d,0d)
 }
 C = @{
    Name = 'Portable Workloads'; G = 0.020d; R = 0d
    C28 = @(140d,151d,161d,169d); G28 = @(11d,11.5d,12d,12.5d)
    Deploy = @(0.16d,0.10d,0.07d,0.05d,0.04d,0.035d,0.03d,0.028d,0.025d)
    Content = @(0.02d,0d,-0.02d,-0.03d,-0.02d,-0.01d,-0.005d,0d,0d)
    ComputeGM = @(0.720d,0.721d,0.705d,0.680d,0.650d,0.615d,0.584d,0.552d,0.530d,0.515d)
    RD = @(0.076d,0.085d,0.094d,0.105d,0.113d,0.120d,0.123d,0.123d,0.122d,0.122d)
    SGA = @(0.018d,0.020d,0.022d,0.023d,0.025d,0.026d,0.026d,0.026d,0.025d,0.025d)
    Cap = @(0.034d,0.035d,0.037d,0.038d,0.037d,0.036d,0.035d,0.035d,0.035d,0.035d)
    Dep = @(0.013d,0.016d,0.020d,0.023d,0.026d,0.027d,0.028d,0.028d,0.028d,0.028d)
    AR = @(64d,65d,65d,64d,63d,62d,61d,60d,59d,58d)
    Inv = @(121d,121d,120d,118d,116d,114d,112d,110d,108d,106d)
    AP = @(67d,67d,66d,66d,65d,65d,64d,64d,64d,64d)
    Other = 0.006d; Tax = $taxRates; Loss = @(0d,0d,0d,0d,0d,0d,0d,0d,0d,0d)
 }
 D = @{
    Name = 'Project Credit Losses'; G = 0.030d; R = 0.18d
    C28 = @(135d,140d,145d,148d); G28 = @(10.5d,11d,11.5d,12d)
    Deploy = @(0.04d,-0.12d,-0.05d,0.08d,0.08d,0.07d,0.05d,0.04d,0.035d)
    Content = @(0.03d,-0.03d,-0.03d,0.01d,0.01d,0.01d,0.01d,0.005d,0.0025d)
    ComputeGM = @(0.712d,0.680d,0.630d,0.615d,0.638d,0.650d,0.660d,0.661d,0.656d,0.651d)
    RD = @(0.077d,0.085d,0.107d,0.115d,0.111d,0.108d,0.106d,0.105d,0.105d,0.104d)
    SGA = @(0.018d,0.021d,0.026d,0.028d,0.026d,0.025d,0.025d,0.025d,0.025d,0.025d)
    Cap = @(0.031d,0.030d,0.027d,0.026d,0.029d,0.032d,0.034d,0.035d,0.036d,0.037d)
    Dep = @(0.013d,0.017d,0.021d,0.024d,0.025d,0.025d,0.026d,0.027d,0.028d,0.028d)
    AR = @(70d,78d,94d,92d,80d,73d,68d,64d,60d,58d)
    Inv = @(132d,140d,156d,148d,131d,119d,115d,110d,106d,104d)
    AP = @(66d,65d,64d,64d,65d,65d,65d,65d,65d,65d)
    Other = 0.005d; Tax = $taxRates; Loss = @(0d,2d,8d,13d,8d,4d,1d,0d,0d,0d)
 }
 E = @{
    Name = 'Restricted Market Access'; G = 0.0275d; R = 0.18d
    C28 = @(137d,147d,154d,161d); G28 = @(10.5d,11d,11.5d,12d)
    Deploy = @(0.08d,0.03d,0.04d,0.05d,0.05d,0.045d,0.04d,0.034d,0.030d)
    Content = @(0.02d,-0.03d,-0.02d,0d,0d,0d,0d,0d,0d)
    ComputeGM = @(0.716d,0.698d,0.682d,0.656d,0.643d,0.634d,0.626d,0.622d,0.620d,0.617d)
    RD = @(0.075d,0.081d,0.092d,0.102d,0.108d,0.109d,0.110d,0.110d,0.109d,0.109d)
    SGA = @(0.020d,0.024d,0.029d,0.032d,0.033d,0.033d,0.032d,0.032d,0.032d,0.032d)
    Cap = @(0.033d,0.034d,0.035d,0.036d,0.036d,0.036d,0.036d,0.036d,0.036d,0.036d)
    Dep = @(0.013d,0.016d,0.020d,0.023d,0.025d,0.026d,0.027d,0.027d,0.027d,0.027d)
    AR = @(64d,67d,69d,68d,65d,63d,62d,61d,60d,59d)
    Inv = @(120d,124d,126d,125d,119d,114d,111d,109d,108d,107d)
    AP = @(67d,67d,66d,66d,65d,65d,65d,65d,65d,65d)
    Other = 0.006d; Tax = $exportTaxRates; Loss = @(0d,1d,4d,2d,0d,0d,0d,0d,0d,0d)
 }
}
$distressedAssets = @(30d,35d,27d,12d,31d)
$distressedClaims = @(32.5d,62d,65d,5d)
$distressedRecoveryPeriod = 4

function Sum-Decimal($Values) {
    [decimal]$sum = 0d
    foreach ($value in $Values) { $sum += [decimal]$value }
    return $sum
}

function Get-WorkingCapital([decimal]$Run, [decimal]$GrossMargin, [decimal]$ARDays, [decimal]$InvDays, [decimal]$APDays) {
    $cogs = $Run * (1d - $GrossMargin)
    return @{
        Cash = $minimumCashToRunSales * $Run
        AR = $Run * $ARDays / $daysInYear
        Inv = $cogs * $InvDays / $daysInYear
        Prepaid = $Run * $prepaidRatio
        AP = $cogs * $APDays / $daysInYear
        Accrued = $Run * $accruedRatio
    }
}

function Get-WorkingCapitalTotal($WC) {
    return $WC.Cash + $WC.AR + $WC.Inv + $WC.Prepaid - $WC.AP - $WC.Accrued
}

function Get-Interest([decimal]$OpeningDebt, [int]$OpeningYear) {
    # Carry all notes at face in the coupon calculation. Opening debt is at
    # carrying value, so scale the old-note coupon discount by carrying / face.
    [decimal]$interest = $OpeningDebt * $refinancingRate
    foreach ($note in $oldNotes) {
        if ($note.Year -gt $OpeningYear) {
            $interest += ($note.Coupon - $refinancingRate) * $note.Face * $filed.Debt / $originalFace
        }
    }
    return $interest
}

function Get-Balance($WC, [decimal]$Productive, [decimal]$DTA, [decimal]$LeaseAsset, [decimal]$LeaseLiability, [decimal]$Debt) {
    $assets = $WC.Cash + $WC.AR + $WC.Inv + $WC.Prepaid + $Productive + $DTA + $LeaseAsset
    $opLiabilities = $WC.AP + $WC.Accrued + $LeaseLiability + $filed.LongOpLiability
    $invested = $assets - $opLiabilities
    return @{ Assets = $assets; OpLiabilities = $opLiabilities; IC = $invested; Equity = $invested - $Debt }
}

if ((100d * 1.10d * 1.10d) -ne 121d -or (Sum-Decimal $probability.Values) -ne 1d) {
    throw 'Decimal or probability check failed.'
}

$originalFace = Sum-Decimal ($oldNotes | ForEach-Object { $_.Face })
$lastRun = 4d * $filed.Revenue
$lastWC = @{
    Cash = $filed.OperatingCash; AR = $filed.AR; Inv = $filed.Inventory; Prepaid = $filed.Prepaid
    AP = $filed.AP; Accrued = $filed.Accrued - $filed.SellerClaim
}
$lastProductive = $filed.PPE + $filed.Goodwill + $filed.Intangibles + $filed.OtherAssets - $filed.LockedEquity
$lastBS = Get-Balance $lastWC $lastProductive $filed.DTA $filed.LeaseAsset $filed.LeaseLiability $filed.Debt
$unadjustedNonOp = $filed.Cash - $filed.OperatingCash + $filed.GovDebt + $filed.Convertible +
    $filed.CurrentEquity + $filed.LockedEquity + $filed.PrivateAssets
if (($lastBS.Assets + $unadjustedNonOp) -ne $filed.TotalAssets -or
    ($lastBS.Equity + $unadjustedNonOp - $filed.SellerClaim) -ne $filed.Equity) {
    throw 'October balance does not reconcile to the furnished balance sheet.'
}
$leverage = $filed.Debt / $lastBS.IC

$q4Sales = $q4.Compute + $q4.Graphics
$q4Run = $q4Sales * 364d / $q4Days
$elapsedShare = $elapsed / $q4Days
$remaining = 1d - $elapsedShare
$q4EndWC = Get-WorkingCapital $q4Run $q4.GrossMargin $q4.ARDays $q4.InvDays $q4.APDays
$openingWC = @{}
foreach ($key in $lastWC.Keys) {
    $openingWC[$key] = $lastWC[$key] + $elapsedShare * ($q4EndWC[$key] - $lastWC[$key])
}
$stubWC = (Get-WorkingCapitalTotal $openingWC) - (Get-WorkingCapitalTotal $lastWC)
$openingRun = $lastRun + $elapsedShare * ($q4Run - $lastRun)
$stubLeaseAddition = $leaseScale * ($openingRun - $lastRun)
$openingLeaseAsset = $filed.LeaseAsset + $stubLeaseAddition
$openingLeaseLiability = $filed.LeaseLiability + $stubLeaseAddition
$openingProductive = $lastProductive + $elapsedShare * ($q4.Capex - $q4.Dep + $q4.Other)
$openingDebt = $filed.Debt
$openingBS = Get-Balance $openingWC $openingProductive $filed.DTA $openingLeaseAsset $openingLeaseLiability $openingDebt
$stubInterest = (Get-Interest $openingDebt 2026) * $elapsed / $daysInYear
$stubNI = (($q4Sales * $q4.GrossMargin - $q4.RD - $q4.SGA) * $elapsedShare - $stubInterest) * (1d - $q4.Tax)
$stubOCF = $stubNI + $elapsedShare * ($q4.Dep - $q4.Capex - $q4.Other) - $stubWC
$stubBuybacks = $filed.Q3Buybacks * $elapsed / $q3Days
$excessAtOctober = $filed.Cash - $filed.OperatingCash - $filed.TrappedCash +
    $filed.GovDebt + $filed.Convertible * (1d - $haircuts.Convertible) +
    $filed.CurrentEquity * (1d - $haircuts.CurrentEquity) + $filed.LockedEquity * (1d - $haircuts.LockedEquity) +
    $filed.PrivateAssets * (1d - $haircuts.PrivateAssets) - $filed.SellerClaim
$excess = $excessAtOctober + $stubOCF - $stubBuybacks

function Invoke-Operations($Case, [bool]$SelfFunded, $BaseFrozenRows) {
    $debt = $openingDebt
    $wc = $openingWC
    $run = $openingRun
    $balance = $openingBS
    $productive = $openingProductive
    $dta = $filed.DTA
    $leaseAsset = $openingLeaseAsset
    $leaseLiability = $openingLeaseLiability
    $cadence = @()
    $p1FY28Compute = (Sum-Decimal ($Case.C28[0..2])) + $Case.C28[3] * $nextQ4Included / $nextQ4Days
    $p1FY28Graphics = (Sum-Decimal ($Case.G28[0..2])) + $Case.G28[3] * $nextQ4Included / $nextQ4Days
    $p1FY28Revenue = $p1FY28Compute + $p1FY28Graphics
    $p1FY28GM = ($p1FY28Compute * $Case.ComputeGM[0] + $p1FY28Graphics * $graphicGM) / $p1FY28Revenue

    for ($i = 0; $i -lt 10; $i++) {
        $year = $i + 1
        if ($i -eq 0) {
            $compute = $q4.Compute * $remaining + $p1FY28Compute
            $graphics = $q4.Graphics * $remaining + $p1FY28Graphics
            $rev = $compute + $graphics
            $gross = $q4Sales * $q4.GrossMargin * $remaining + $p1FY28Revenue * $p1FY28GM
            $research = $q4.RD * $remaining + $p1FY28Revenue * $Case.RD[0]
            $sga = $q4.SGA * $remaining + $p1FY28Revenue * $Case.SGA[0]
            $capex = $q4.Capex * $remaining + $p1FY28Revenue * $Case.Cap[0]
            $dep = $q4.Dep * $remaining + $p1FY28Revenue * $Case.Dep[0]
            $otherOrganic = $q4.Other * $remaining + $p1FY28Revenue * $Case.Other
            $closingRun = 4d * ($Case.C28[3] + $Case.G28[3])
            $closingGM = ($Case.C28[3] * $Case.ComputeGM[0] + $Case.G28[3] * $graphicGM) * 4d / $closingRun
            $growth = 0d
            $taxRate = ($q4Sales * $remaining * $q4.Tax + $p1FY28Revenue * $Case.Tax[0]) / $rev
        } else {
            $compute *= (1d + $Case.Deploy[$i-1]) * (1d + $Case.Content[$i-1])
            $graphics *= 1d + $graphicsGrowth[$i-1]
            $rev = $compute + $graphics
            $growth = $rev / $cadence[$i-1].Revenue - 1d
            $gross = $compute * $Case.ComputeGM[$i] + $graphics * $graphicGM
            $research = $rev * $Case.RD[$i]
            $sga = $rev * $Case.SGA[$i]
            $capex = $rev * $Case.Cap[$i]
            $dep = $rev * $Case.Dep[$i]
            $otherOrganic = $rev * $Case.Other
            $closingRun = $rev * (1d + $runRateGrowthWeight * $growth)
            $closingGM = $gross / $rev
            $taxRate = $Case.Tax[$i]
        }
        $arDays = $Case.AR[$i]
        $invDays = $Case.Inv[$i]
        $apDays = $Case.AP[$i]
        $frozen = $null
        if ($null -ne $BaseFrozenRows -and $year -gt $freezeYear) {
            $frozen = $BaseFrozenRows[$freezeYear - 1]
            $gross = $rev * $frozen.GM
            $research = $rev * $frozen.RDRatio
            $sga = $rev * $frozen.SGARatio
            $capex = $rev * $frozen.CapRatio
            $dep = $rev * $frozen.DepRatio
            $closingGM = $frozen.GM
            $arDays = $frozen.ARDays
            $invDays = $frozen.InvDays
            $apDays = $frozen.APDays
        }
        $ebit = $gross - $research - $sga
        $nopat = $ebit * (1d - $taxRate)
        $interest = Get-Interest $debt ($valuationDate.Year + $i)
        $tax = ($ebit - $interest) * $taxRate
        $ni = $ebit - $interest - $tax - $Case.Loss[$i]
        $nextWC = Get-WorkingCapital $closingRun $closingGM $arDays $invDays $apDays
        $credit = $taxBenefits[$i]
        $dta -= $credit
        $wcInvestment = (Get-WorkingCapitalTotal $nextWC) - (Get-WorkingCapitalTotal $wc) - $credit

        # During periods 6-10 fund normalized extra productive capacity.
        # The marginal return sets the target total cash reinvestment at maturity.
        $otherExtra = 0d
        if ($year -gt $freezeYear) {
            if ($null -ne $frozen) {
                $otherExtra = $BaseFrozenRows[$i].OtherExtraRatio * $rev
            } else {
                $economicReturn = $Case.R
                if ($economicReturn -eq 0d) { $economicReturn = $rate }
                $terminalInvestment = $Case.G / $economicReturn * $nopat
                $gap = $terminalInvestment - ($capex - $dep + $wcInvestment + $otherOrganic)
                $otherExtra = [Math]::Max(0d, $gap) * ($year - $freezeYear) / (10d - $freezeYear)
            }
        }
        $other = $otherOrganic + $otherExtra
        $netInvestment = $capex - $dep + $wcInvestment + $other
        $netDebt = $leverage * $netInvestment
        if ($SelfFunded) { $netDebt = 0d }
        $cashFlow = $ni - $netInvestment + $netDebt

        $debt += $netDebt
        $productive += $capex - $dep + $other
        $leaseChange = $leaseScale * ($closingRun - $run)
        $leaseAsset += $leaseChange
        $leaseLiability += $leaseChange
        $nextBalance = Get-Balance $nextWC $productive $dta $leaseAsset $leaseLiability $debt
        $equityBridgeError = $nextBalance.Equity - ($balance.Equity + $ni - $cashFlow)
        $capitalBridgeError = $nextBalance.IC - ($balance.IC + $netInvestment)
        if ([Math]::Abs($equityBridgeError) -gt 0.00000000001d -or [Math]::Abs($capitalBridgeError) -gt 0.00000000001d -or
            $debt -lt 0d -or $productive -lt 0d) {
            throw "Balance or cash flow failed to reconcile in $($Case.Name), period $year."
        }
        $cadence += [pscustomobject]@{
            Year = $year; Date = $valuationDate.AddYears($year); Compute = $compute; Graphics = $graphics
            Revenue = $rev; Growth = $growth; Gross = $gross; GM = $gross / $rev
            RD = $research; RDRatio = $research / $rev; SGA = $sga; SGARatio = $sga / $rev
            EBIT = $ebit; Margin = $ebit / $rev; NOPAT = $nopat; Interest = $interest
            Tax = $tax; CashTax = $tax - $credit; TaxRate = $taxRate; Loss = $Case.Loss[$i]; NI = $ni
            Capex = $capex; CapRatio = $capex / $rev; Dep = $dep; DepRatio = $dep / $rev
            WC = $nextWC; WCInvestment = $wcInvestment; Other = $other; OtherExtraRatio = $otherExtra / $rev
            NetInvestment = $netInvestment; NetDebt = $netDebt; OCF = $cashFlow; Debt = $debt
            BS = $nextBalance; Productive = $productive; DTA = $dta
            LeaseAsset = $leaseAsset; LeaseLiability = $leaseLiability; Run = $closingRun
            ARDays = $arDays; InvDays = $invDays; APDays = $apDays
        }
        $wc = $nextWC
        $run = $closingRun
        $balance = $nextBalance
    }
    return $cadence
}

function Get-DCF($Case, $Rows, [decimal]$DiscountRate, [bool]$SelfFunded) {
    $factor = 1d
    $annualPV = 0d
    foreach ($row in $Rows) {
        $factor *= 1d + $DiscountRate
        $annualPV += $row.OCF / $factor
    }
    $last = $Rows[-1]
    $growth = $Case.G
    $economicReturn = $Case.R
    if ($economicReturn -eq 0d) { $economicReturn = $DiscountRate }
    if ($growth -ge $DiscountRate -or [Math]::Abs($last.Growth - $growth) -gt 0.02d) {
        throw "Terminal growth check failed for $($Case.Name)."
    }
    $rev11 = $last.Revenue * (1d + $growth)
    $ebit11 = $last.EBIT * (1d + $growth)
    $interest11 = Get-Interest $last.Debt $last.Date.Year
    $nopat11 = $ebit11 * (1d - $last.TaxRate)
    $ni11 = ($ebit11 - $interest11) * (1d - $last.TaxRate)
    $reinvestShare = $growth / $economicReturn
    $investment11 = $reinvestShare * $nopat11
    $debt11 = $leverage * $investment11
    if ($SelfFunded) { $debt11 = 0d }
    $ocf11 = $ni11 - $investment11 + $debt11
    $terminal = $ocf11 / ($DiscountRate - $growth)
    $terminalPV = $terminal / $factor
    $raw = ($annualPV + $terminalPV + $excess) / $shares
    # Hold mature modeled run-rate ratios for capex, D&A and working capital.
    $capex11 = $rev11 * $last.CapRatio
    $dep11 = $rev11 * $last.DepRatio
    $wc11 = (Get-WorkingCapitalTotal $last.WC) * $growth
    $other11 = $investment11 - ($capex11 - $dep11 + $wc11)
    return @{
        AnnualPV = $annualPV; TerminalPV = $terminalPV; Terminal = $terminal
        Raw = $raw; Floored = [Math]::Max(0d, $raw); R = $economicReturn; Share = $reinvestShare
        Rev11 = $rev11; EBIT11 = $ebit11; NOPAT11 = $nopat11; Interest11 = $interest11; NI11 = $ni11
        Investment11 = $investment11; Debt11 = $debt11; OCF11 = $ocf11
        Capex11 = $capex11; Dep11 = $dep11; WC11 = $wc11; Other11 = $other11
    }
}

'RATE {0:P2} | IC {1:F3} | L {2:F6} | Excess {3:F3} | FACE {4:F3}' -f $rate,$lastBS.IC,$leverage,$excess,$originalFace
'October raw excess assets {0:F3}; October adjusted {1:F3}; stub NI {2:F3}; WC use {3:F3}; stub owner cash {4:F3}; buybacks {5:F3}' -f $unadjustedNonOp,$excessAtOctober,$stubNI,$stubWC,$stubOCF,$stubBuybacks
'October op assets {0:F3}, op liabilities {1:F3}, debt {2:F3}, op equity {3:F3}; November op assets {4:F3}, op liabilities {5:F3}, debt {6:F3}, op equity {7:F3}' -f $lastBS.Assets,$lastBS.OpLiabilities,$filed.Debt,$lastBS.Equity,$openingBS.Assets,$openingBS.OpLiabilities,$openingDebt,$openingBS.Equity
'November cash {0:F3}, AR {1:F3}, inventory {2:F3}, prepaid {3:F3}, AP {4:F3}, accrual {5:F3}, productive {6:F3}, DTA {7:F3}, ROU {8:F3}, long lease {9:F3}' -f $openingWC.Cash,$openingWC.AR,$openingWC.Inv,$openingWC.Prepaid,$openingWC.AP,$openingWC.Accrued,$openingProductive,$filed.DTA,$openingLeaseAsset,$openingLeaseLiability
'Q4 guide remaining sales {0:F3}; FY27 revenue guidance base {1:F3}; opening annual interest {2:F3}' -f ($q4Sales*$remaining),($filed.FY27NineMonthSales+$q4Sales),(Get-Interest $openingDebt 2026)

$previous = $null
foreach ($period in $historical) {
    $ic = $period.Equity + $period.Debt - $period.Cash - $period.Market - $period.Private +
        $period.Seller + $minimumCashToRunSales * $period.Revenue
    $cashTax = $period.CashTax / $period.Pretax
    'Historic {0}: IC {1:F3}, cash tax {2:P2}, GAAP tax {3:P2}' -f $period.Year,$ic,$cashTax,$period.Tax
    if ($null -ne $previous) {
        $roic = $period.EBIT * (1d - $period.Tax) / (($ic + $previous) / 2d)
        'Historic {0} average-capital ROIC {1:P2}' -f $period.Year,$roic
    }
    $previous = $ic
}
foreach ($bench in $benchmarks) {
    $ic0 = $bench.Equity[0] + $bench.Debt[0] - $bench.CashAndMarketable[0] + $minimumCashToRunSales * $bench.Sales[0]
    $ic1 = $bench.Equity[1] + $bench.Debt[1] - $bench.CashAndMarketable[1] + $minimumCashToRunSales * $bench.Sales[1]
    $benchReturn = $bench.EBIT * (1d - $peerTax) / (($ic0 + $ic1) / 2d)
    'Peer {0} IC FY24 {1:F3} and FY25 {2:F3}, FY25 normalized-tax ROIC {3:P2}' -f $bench.Name,$ic0,$ic1,$benchReturn
}

$weighted = 0d
$weightedMinus = 0d
$weightedPlus = 0d
$weightedNoNew = 0d
$weightedFreeze = 0d
foreach ($id in $cases.Keys) {
    $case = $cases[$id]
    $rows = Invoke-Operations $case $false $null
    $noNewRows = Invoke-Operations $case $true $null
    $frozenRows = Invoke-Operations $case $false $rows
    $base = Get-DCF $case $rows $rate $false
    $minus = Get-DCF $case $rows ($rate - 0.01d) $false
    $plus = Get-DCF $case $rows ($rate + 0.01d) $false
    $noNew = Get-DCF $case $noNewRows $rate $true
    $freeze = Get-DCF $case $frozenRows $rate $false
    $weighted += $probability[$id] * $base.Floored
    $weightedMinus += $probability[$id] * $minus.Floored
    $weightedPlus += $probability[$id] * $plus.Floored
    $weightedNoNew += $probability[$id] * $noNew.Floored
    $weightedFreeze += $probability[$id] * $freeze.Floored

    ''
    '{0} {1} | probability {2:F2} | PV explicit {3:F3} | PV terminal {4:F3} | TV {5:F3} | raw {6:F4} | floored {7:F4} | -100 {8:F4} | +100 {9:F4} | No new {10:F4} | Freeze {11:F4}' -f $id,$case.Name,$probability[$id],$base.AnnualPV,$base.TerminalPV,$base.Terminal,$base.Raw,$base.Floored,$minus.Floored,$plus.Floored,$noNew.Floored,$freeze.Floored
    'Q28C {0:F3}, Q28G {1:F3}, FY28 growth over FY27 Q4 midpoint {2:P2}, P1 FY28 stub {3:F3}' -f (Sum-Decimal $case.C28),(Sum-Decimal $case.G28),(((Sum-Decimal $case.C28)+(Sum-Decimal $case.G28))/($filed.FY27NineMonthSales+$q4Sales)-1d),($rows[0].Revenue-$q4Sales*$remaining)
    'Terminal | g {0:P2} | R {1:P2} | reinvest share {2:P4} | Revenue {3:F3} | EBIT {4:F3} | NOPAT {5:F3} | interest {6:F3} | NI {7:F3} | NIv {8:F3} | borrow {9:F3} | owner CF {10:F3} | capex {11:F3} | Dep {12:F3} | WC {13:F3} | other {14:F3}' -f $case.G,$base.R,$base.Share,$base.Rev11,$base.EBIT11,$base.NOPAT11,$base.Interest11,$base.NI11,$base.Investment11,$base.Debt11,$base.OCF11,$base.Capex11,$base.Dep11,$base.WC11,$base.Other11
    $ten = $rows[-1]
    'P10 | GM {0:P2} | R&D {1:P2} | SG&A {2:P2} | margin {3:P2} | capex {4:P2} | DA {5:P2} | wc/run {6:P2} | IC {7:F3} | other {8:F3}; P5 GM {9:P2} EBIT {10:P2}; P5 capex {11:P2} DA {12:P2}; P5 WC days {13}/{14}/{15}' -f $ten.GM,$ten.RDRatio,$ten.SGARatio,$ten.Margin,$ten.CapRatio,$ten.DepRatio,((Get-WorkingCapitalTotal $ten.WC)/$ten.Run),$ten.BS.IC,$ten.Other,$rows[4].GM,$rows[4].Margin,$rows[4].CapRatio,$rows[4].DepRatio,$rows[4].ARDays,$rows[4].InvDays,$rows[4].APDays
    'P | C&N | Graphics | Sales | Growth% | Gross% | R&D | SG&A | EBIT | EBIT% | Interest | Tax | Loss | Net income'
    foreach ($x in $rows) {
        '| {0} | {1:F1} | {2:F1} | {3:F1} | {4:F1} | {5:F1} | {6:F1} | {7:F1} | {8:F1} | {9:F1} | {10:F1} | {11:F1} | {12:F1} | {13:F1} |' -f $x.Year,$x.Compute,$x.Graphics,$x.Revenue,($x.Growth*100d),($x.GM*100d),$x.RD,$x.SGA,$x.EBIT,($x.Margin*100d),$x.Interest,$x.Tax,$x.Loss,$x.NI
    }
    'P | D&A | Capex | WC use | Other | Net inv | New debt | Owner CF | Op assets | Op liabilities | Debt | Op equity'
    foreach ($x in $rows) {
        '| {0} | {1:F1} | {2:F1} | {3:F1} | {4:F1} | {5:F1} | {6:F1} | {7:F1} | {8:F1} | {9:F1} | {10:F1} | {11:F1} |' -f $x.Year,$x.Dep,$x.Capex,$x.WCInvestment,$x.Other,$x.NetInvestment,$x.NetDebt,$x.OCF,$x.BS.Assets,$x.BS.OpLiabilities,$x.Debt,$x.BS.Equity
    }
    'P | Cash floor | AR | Inventory | Prepaid | AP | Accrued | Operating long productive | Deferred tax asset | ROU | Long rent liability | Total IC'
    foreach ($x in $rows) {
        '| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} |' -f $x.Year,$x.WC.Cash,$x.WC.AR,$x.WC.Inv,$x.WC.Prepaid,$x.WC.AP,$x.WC.Accrued,$x.Productive,$x.DTA,$x.LeaseAsset,$x.LeaseLiability,$x.BS.IC
    }
}
$grossRecovery = Sum-Decimal $distressedAssets
$claims = Sum-Decimal $distressedClaims
$recovery = $grossRecovery - $claims
$recoveryFactor = 1d
for ($year = 0; $year -lt $distressedRecoveryPeriod; $year++) { $recoveryFactor *= 1d + $rate }
$rawRecoveryPerShare = $recovery / $recoveryFactor / $shares
$flooredRecoveryPerShare = [Math]::Max(0d, $rawRecoveryPerShare)
$weighted += $probability.F * $flooredRecoveryPerShare
$weightedNoNew += $probability.F * $flooredRecoveryPerShare
$weightedFreeze += $probability.F * $flooredRecoveryPerShare
foreach ($testRate in @(($rate - 0.01d), ($rate + 0.01d))) {
    $distressFactor = 1d
    for ($year = 0; $year -lt $distressedRecoveryPeriod; $year++) { $distressFactor *= 1d + $testRate }
    $flooredDistress = [Math]::Max(0d, ($recovery / $distressFactor / $shares))
    if ($testRate -lt $rate) { $weightedMinus += $probability.F * $flooredDistress }
    else { $weightedPlus += $probability.F * $flooredDistress }
}
'F assets {0:F3}, claims {1:F3}, deficit {2:F3}, raw per-share at recovery {3:F4}, raw present value per share {4:F4}, floored present value {5:F4}' -f $grossRecovery,$claims,$recovery,($recovery/$shares),$rawRecoveryPerShare,$flooredRecoveryPerShare
'WEIGHTED {0:F5}, -100 {1:F5}, +100 {2:F5}, no new {3:F5}, freeze {4:F5}' -f $weighted,$weightedMinus,$weightedPlus,$weightedNoNew,$weightedFreeze

