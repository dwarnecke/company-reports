param([switch]$Full)
$ErrorActionPreference = 'Stop'

# USD millions and millions of shares. Scenario ratios below are percentages.
$treasury = 0.0493d
$erp = 0.0441d
$shares = 392.746774d
$probabilityD = 0.05d
$valuationYear = 2026
$taxRate = 0.245d
$taxCredits = @(12d, 10d, 8d, 5d, 5d, 0d, 0d, 0d, 0d, 0d)
$cashTaxes = @(153d, 272.5d, 428.2d)
$pretaxBeforeWarrantMarks = @((533.7d + 157.9d), (765.4d + 449.2d), 1741.9d)
$reserveRatio = 0.02d
$trappedCash = 100d
$dividendPayable = 38.5060421d
$restrictedCash = 70.3d
$septemberCash = 3512.9d
$shortInvestments = 198.8d
$privateInvestments = 33.1d
$principal = @(850d, 600d, 500d, 500d, 500d, 5.2d)
$coupon = @(0.04125d, 0.04850d, 0.05650d, 0.05800d, 0.05950d, 0.026d)
$preExistingEarnout = @(239.6d, 29.1d)
$uigCash = 1450d
$uigIntangibles = 290d
$uigQ4Sales = 100d
$euUigMix = 0.15d
$nineMonthSales = @(6874d, 2012.9d, 1349.7d)
$q4Sales = 4413d
$q4Mix = @(0.68d, 0.19d, 0.13d)
$q4AdjustedEbit = 1138d
$q4IntangibleAmort = 65.3d
$q4Depreciation = 37d
$q4Software = 2d
$fyCapexWithSoftware = 587.5d
$nineMonthCapexWithSoftware = 430.3d
$fyAdjustedFcf = 2700d
$nineMonthCfo = 2660.6d
$stubActualFraction = 2d / 3d
$decemberFraction = 1d / 3d
$nextJanNovFraction = 0.90d
$septTradeAssets = @(4379.7d, 3288.4d, 743.5d)
$septTradeLiabilities = @(3244.7d, 1196.3d, 145.8d)
$septDeposits = 4120.5d
$septPpe = 1324.6d
$septGoodwill = 2279.6d
$septIntangibles = 1736.1d
$septOtherAssets = @(415.1d, 171.9d, 123.9d)
$septOtherLiabilities = @(88.7d, 339.7d, 248.5d, 448.5d)
$bookDebt = 2928.5d
$bookEquity = 5502d
$laterSoftwareRate = 0.0008d
$historicalCapital = @(
  @{ Year=2023; Debt=2940.9d; Equity=2014.9d; Cash=780.4d; Short=0d; EBIT=872.2d },
  @{ Year=2024; Debt=2928.2d; Equity=2434.3d; Cash=1227.6d; Short=0d; EBIT=1367.4d },
  @{ Year=2025; Debt=2913.0d; Equity=3941.3d; Cash=1728.4d; Short=99.5d; EBIT=1829.7d }
)
$tranePriorCapital = @{ Debt=4770.3d; Equity=7486.9d; Cash=1590.1d }
$traneCapital = @{ Debt=4615.1d; Equity=8600.9d; Cash=1763.3d; EBIT=3967.4d }
$revolverCovenant = 4d

# The first regional growth inputs apply to legacy fiscal 2027. Later inputs are anniversary-year growth.
# Gross margin includes factory depreciation. SG&A and engineering include SBC; its memorandum ratio is below.
# Split deferred revenue from trade working capital to reflect customer deposits.
$scenarios = @(
  [pscustomobject]@{ ID='A'; Name='Service Advantage'; Probability=0.55d; G=0.0275d; R=0.15d; Uig27=625d; UigEarn1=450d; UigEarn2=500d; FundingRate=0.0575d; PreFade=5;
    Americas=@(29d,23d,18d,14d,11d,8.5d,7d,5.5d,4.5d,3.5d); Asia=@(22d,19d,16d,13d,10d,8.5d,7d,5.5d,4.5d,3.5d); Emea=@(20d,19d,16d,13d,10d,8d,6.5d,5d,4d,3d);
    Gross=@(39.3d,40.0d,40.4d,40.5d,40.4d,40.2d,39.9d,39.7d,39.5d,39.4d); Sga=@(11.0d,10.8d,10.7d,10.7d,10.7d,10.9d,11.0d,11.1d,11.2d,11.3d); Engineering=@(4.0d,3.9d,3.8d,3.8d,3.8d,3.9d,4.0d,4.0d,4.0d,4.0d); Other=@(0.4d,0.4d,0.4d,0.4d,0.4d,0.4d,0.4d,0.4d,0.4d,0.4d);
    Capex=@(5.0d,5.0d,4.8d,4.6d,4.5d,4.4d,4.4d,4.4d,4.4d,4.4d); Dep=@(1.3d,1.45d,1.6d,1.75d,1.85d,1.95d,2.0d,2.05d,2.1d,2.1d); Trade=@(29d,28.5d,28d,27.5d,27d,26d,25d,24.5d,24d,23.5d); Deposits=@(25.5d,24d,22.5d,21d,20d,19d,18d,17d,16d,15.5d) },
  [pscustomobject]@{ ID='B'; Name='Open Sourcing'; Probability=0.25d; G=0.025d; R=$null; Uig27=550d; UigEarn1=275d; UigEarn2=225d; FundingRate=0.060d; PreFade=1;
    Americas=@(23d,15d,11d,8d,6.5d,5.5d,4.5d,4d,3.5d,3d); Asia=@(18d,14d,11d,8d,6.5d,5.5d,4.5d,4d,3.5d,3d); Emea=@(16d,13d,10d,7.5d,6d,5d,4.5d,4d,3.5d,3d);
    Gross=@(38.0d,37.2d,36.4d,35.8d,35.3d,34.9d,34.7d,34.5d,34.4d,34.3d); Sga=@(11.5d,11.6d,11.8d,12.0d,12.1d,12.1d,12.2d,12.3d,12.4d,12.5d); Engineering=@(4.1d,4.2d,4.2d,4.2d,4.2d,4.1d,4.1d,4.1d,4.1d,4.1d); Other=@(0.5d,0.5d,0.5d,0.5d,0.5d,0.5d,0.5d,0.5d,0.5d,0.5d);
    Capex=@(4.6d,4.5d,4.4d,4.3d,4.2d,4.2d,4.2d,4.2d,4.2d,4.2d); Dep=@(1.3d,1.45d,1.55d,1.65d,1.75d,1.85d,1.9d,1.95d,2.0d,2.0d); Trade=@(29d,28.5d,27.5d,26.5d,25.5d,25d,24.5d,24d,23.5d,23d); Deposits=@(23d,20.5d,18d,16d,14.5d,13d,12d,11d,10d,9d) },
  [pscustomobject]@{ ID='C'; Name='Investment Reset'; Probability=0.15d; G=0.0225d; R=$null; Uig27=475d; UigEarn1=75d; UigEarn2=0d; FundingRate=0.0675d; PreFade=6;
    Americas=@(15d,-13d,-7d,0d,4d,5d,4.5d,4d,3d,2.7d); Asia=@(13d,-7d,-4d,1d,4d,4.5d,4d,3.5d,3d,2.7d); Emea=@(12d,-8d,-3d,1d,3.5d,4d,4d,3.5d,3d,2.7d);
    Gross=@(36.7d,31.5d,30.5d,32.5d,34.5d,35.5d,36.0d,36.5d,36.7d,36.8d); Sga=@(12.1d,14.1d,14.5d,14.0d,13.5d,13.1d,13.0d,12.9d,12.9d,12.9d); Engineering=@(4.3d,4.6d,4.5d,4.4d,4.3d,4.2d,4.1d,4.0d,4.0d,4.0d); Other=@(0.6d,1.0d,0.9d,0.7d,0.6d,0.5d,0.5d,0.5d,0.5d,0.5d);
    Capex=@(4.1d,3.0d,2.6d,2.7d,3.0d,3.3d,3.5d,3.7d,3.9d,4.0d); Dep=@(1.4d,1.6d,1.8d,1.9d,1.9d,1.9d,1.9d,1.9d,1.9d,1.9d); Trade=@(31d,34d,31d,28d,26d,25d,24.8d,24.6d,24.5d,24.5d); Deposits=@(20d,13d,10d,10d,11d,11.5d,12d,12.5d,13d,13d) }
)
$amortSchedule = @(300d,280d,260d,240d,220d,190d,160d,135d,105d,80d)
$sbcRatio = 0.0045d
$distress = @{ Years=3; AR=0.65d; Inventory=0.35d; Ppe=0.40d; IpAndGoodwill=0.25d; OtherOpAssets=0.25d; Deposits=0.65d; LongOpClaims=0.50d; Admin=450d; Cash=500d; PriorAndUigClaim=350d }

function Sum-Decimal($Values) {
    [decimal]$sum = 0d
    foreach ($value in $Values) { $sum += [decimal]$value }
    return $sum
}

function Get-Interest([decimal]$Debt, [decimal]$FundingRate, [int]$Period) {
    $interest = $Debt * $FundingRate
    $coreRemaining = [Math]::Min($Debt, $openingDebt)
    for ($index = 0; $index -lt $principal.Count; $index++) {
        $rate = $coupon[$index]
        if (($index -eq 0 -and $Period -ge 3) -or ($index -eq 1 -and $Period -ge 11) -or ($index -eq 5 -and $Period -ge 5)) {
            $rate = $FundingRate
        }
        if ($index -eq 0 -and $Period -eq 2) { $rate += ($FundingRate - $rate) * 15d / 366d }
        if ($index -eq 1 -and $Period -eq 10) { $rate += ($FundingRate - $rate) * 260d / 365d }
        $interest += $coreRemaining * $principal[$index] / $openingDebt * ($rate - $FundingRate)
    }
    return $interest
}

if ((121d / (1.10d * 1.10d)) -ne 100d -or (0.1d + 0.2d) -ne 0.3d) { throw 'Decimal arithmetic check failed.' }
$r = $treasury + $erp
$openingDebt = Sum-Decimal $principal
$fy26Sales = (Sum-Decimal $nineMonthSales) + $q4Sales
$minCash = $reserveRatio * $fy26Sales
$oldEarnout = Sum-Decimal $preExistingEarnout
$septTradeOther = $septTradeAssets[2] - $restrictedCash
$septOperatingCa = $septTradeAssets[0] + $septTradeAssets[1] + $septTradeOther + $minCash
$septOperatingCl = (Sum-Decimal $septTradeLiabilities) - $preExistingEarnout[0] - $septOtherLiabilities[0]
$septTradeNet = $septOperatingCa - $septOperatingCl
$otherOperatingAssets = (Sum-Decimal $septOtherAssets) - $privateInvestments
$otherOperatingLiabilities = (Sum-Decimal $septOtherLiabilities) - $preExistingEarnout[1]
$otherOperatingNet = $otherOperatingAssets - $otherOperatingLiabilities
$septIc = $septTradeNet - $septDeposits + $septPpe + $septGoodwill + $septIntangibles + $otherOperatingNet
$septFundingIc = $bookEquity + $bookDebt + $oldEarnout + $minCash - $septemberCash - $shortInvestments - $restrictedCash - $privateInvestments
if ([Math]::Abs($septIc - $septFundingIc) -gt 0.25d) { throw 'September operating and funding capital do not reconcile.' }
$leverage = $bookDebt / $septIc
$q4FreeCash = $fyAdjustedFcf - ($nineMonthCfo - $nineMonthCapexWithSoftware)
$q4Int = (Get-Interest $openingDebt 0.0575d 1) / 4d
$q4GrossInterestIncome = 15d
$q4Ebit = $q4AdjustedEbit - $q4IntangibleAmort
$q4NetIncome = ($q4Ebit - $q4Int + $q4GrossInterestIncome) * (1d - $taxRate)
$q4CapexWithSoftware = $fyCapexWithSoftware - $nineMonthCapexWithSoftware
$q4Da = $q4Depreciation + $q4IntangibleAmort
$q4WcUse = $q4NetIncome + $q4Da - $q4CapexWithSoftware - $q4FreeCash
$newCash = $septemberCash + $shortInvestments + $q4FreeCash * $stubActualFraction - $uigCash
$excess = $newCash - $minCash - $trappedCash - $dividendPayable + $privateInvestments
$openingTrade = $septTradeNet + $q4WcUse * $stubActualFraction
$openingPpe = $septPpe + ($q4CapexWithSoftware - $q4Software - $q4Depreciation) * $stubActualFraction
$openingIntangibles = $septIntangibles + ($q4Software - $q4IntangibleAmort) * $stubActualFraction + $uigIntangibles
$operatingSales26 = @(0d,0d,0d)
for ($region = 0; $region -lt 3; $region++) { $operatingSales26[$region] = $nineMonthSales[$region] + $q4Sales * $q4Mix[$region] }
$uigRegional = @( (1d - $euUigMix), 0d, $euUigMix )

function Invoke-Valuation($Case, [decimal]$Discount, [decimal]$FundingShare, [switch]$HoldRatios) {
    $forecast = @()
    $regionGrowth = @($Case.Americas, $Case.Asia, $Case.Emea)
    $priorSales = @($operatingSales26)
    $debt = $openingDebt
    $earnout = $oldEarnout + $Case.UigEarn1 + $Case.UigEarn2
    $ppe = $openingPpe
    $intangibles = $openingIntangibles
    $goodwill = $septGoodwill + $uigCash - $uigIntangibles + $Case.UigEarn1 + $Case.UigEarn2
    $priorWc = $openingTrade - $septDeposits
    $openingNoa = $priorWc + $ppe + $intangibles + $goodwill + $otherOperatingNet
    $equity = $openingNoa - $debt - $earnout
    $discountFactor = 1d
    $pv = 0d
    $peakLeverage = 0d
    for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        $currentSales = @(0d,0d,0d)
        for ($region = 0; $region -lt 3; $region++) {
            $growth = $regionGrowth[$region][$i] / 100d
            $currentSales[$region] = $priorSales[$region] * (1d + $growth)
            if ($period -eq 1) {
                $fy27 = ($priorSales[$region] - $uigQ4Sales * $uigRegional[$region]) * (1d + $growth) + $Case.Uig27 * $uigRegional[$region]
                $currentSales[$region] = $fy27 * $nextJanNovFraction + $q4Sales * $q4Mix[$region] * $decemberFraction
            }
        }
        $sales = Sum-Decimal $currentSales
        $growth = $sales / (Sum-Decimal $priorSales) - 1d
        $marginIndex = $i
        if ($HoldRatios -and $period -gt $Case.PreFade) { $marginIndex = $Case.PreFade - 1 }
        $gross = $sales * $Case.Gross[$i] / 100d
        $sga = $sales * $Case.Sga[$i] / 100d
        $engineering = $sales * $Case.Engineering[$i] / 100d
        $other = $sales * $Case.Other[$i] / 100d
        $software = $sales * $laterSoftwareRate
        $amort = [Math]::Min($amortSchedule[$i], $intangibles + $software)
        $ebit = $gross - $sga - $engineering - $other - $amort
        $depreciation = $sales * $Case.Dep[$marginIndex] / 100d
        $capex = $sales * $Case.Capex[$marginIndex] / 100d
        if ($period -eq 1) {
            # Forecast driver percentages apply to Jan-Nov. Blend the Q4 guidance stub for December.
            $decemberSales = $q4Sales * $decemberFraction
            $janNovSales = $sales - $decemberSales
            $janNovOperatingBeforeAmort = $janNovSales * ($Case.Gross[$i] - $Case.Sga[$i] - $Case.Engineering[$i] - $Case.Other[$i]) / 100d
            $amort = $amort * $nextJanNovFraction + $q4IntangibleAmort * $decemberFraction
            $ebit = $janNovOperatingBeforeAmort + $q4AdjustedEbit * $decemberFraction - $amort
            $gross = $ebit + $sga + $engineering + $other + $amort
            $depreciation = $janNovSales * $Case.Dep[$i] / 100d + $q4Depreciation * $decemberFraction
            $capex = $janNovSales * $Case.Capex[$i] / 100d + ($q4CapexWithSoftware - $q4Software) * $decemberFraction
            $software = $janNovSales * $laterSoftwareRate + $q4Software * $decemberFraction
        }
        $da = $depreciation + $amort
        if ($HoldRatios -and $period -gt $Case.PreFade) {
            $reference = $forecast[$Case.PreFade - 1]
            $da = $reference.DA / $reference.Revenue * $sales
            $depreciation = $da - $amort
            $capex = $reference.Capex / $reference.Revenue * $sales
            $ebit = $reference.Margin * $sales
            $gross = $ebit + $sga + $engineering + $other + $amort
        }
        $trade = $sales * $Case.Trade[$marginIndex] / 100d
        $deposits = $sales * $Case.Deposits[$marginIndex] / 100d
        $wc = $trade - $deposits
        $wcInvestment = $wc - $priorWc
        $payments = 0d
        if ($period -eq 1) { $payments = $preExistingEarnout[0] + $Case.UigEarn1 }
        if ($period -eq 2) { $payments = $preExistingEarnout[1] + $Case.UigEarn2 }
        $investment = $capex - $da + $wcInvestment + $software + $payments
        $netBorrowing = [Math]::Max(-$debt, $FundingShare * $investment)
        $interest = Get-Interest $debt $Case.FundingRate $period
        $pretax = $ebit - $interest
        $tax = $pretax * $taxRate - $taxCredits[$i]
        $netIncome = $pretax - $tax
        $fcfe = $netIncome - $investment + $netBorrowing
        $discountFactor *= 1d + $Discount
        $pv += $fcfe / $discountFactor
        $ppe += $capex - $depreciation
        $intangibles += $software - $amort
        $earnout -= $payments
        $debt += $netBorrowing
        $debtCheck = ($debt - $sales * $reserveRatio) / ($ebit + $da)
        $peakLeverage = [Math]::Max($peakLeverage, $debtCheck)
        $equity += $netIncome - $fcfe
        $noa = $wc + $ppe + $intangibles + $goodwill + $otherOperatingNet
        if ([Math]::Abs($noa - $debt - $earnout - $equity) -gt 0.000001d -or $ppe -lt 0d -or $intangibles -lt 0d) { throw "Invalid balance sheet $($Case.ID) period $period" }
        $forecast += [pscustomobject]@{ Period=$period; End="$($valuationYear+$period)-11-30"; Americas=$currentSales[0]; APAC=$currentSales[1]; EMEA=$currentSales[2]; Revenue=$sales; Growth=$growth; Gross=$gross; SGA=$sga; RnD=$engineering; OtherOp=$other; SBC=$sales*$sbcRatio; Amort=$amort; EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest; Tax=$tax; NetIncome=$netIncome; DA=$da; Capex=$capex; DeltaWC=$wcInvestment; Software=$software; EarnCash=$payments; Reinvestment=$investment; Borrow=$netBorrowing; FCFE=$fcfe; PV=$fcfe/$discountFactor; Trade=$trade; Deposits=$deposits; WC=$wc; PPE=$ppe; Intangibles=$intangibles; Goodwill=$goodwill; NetOtherOp=$otherOperatingNet; NOA=$noa; Debt=$debt; EarnLiab=$earnout; OpEquity=$equity }
        $priorSales = $currentSales
        $priorWc = $wc
    }
    $returnOnCapital = $Case.R
    if ($null -eq $returnOnCapital) { $returnOnCapital = $Discount }
    $final = $forecast[9]
    $terminalEbit = $final.EBIT * (1d + $Case.G)
    $terminalNopat = $terminalEbit * (1d - $taxRate)
    $terminalInterest = Get-Interest $debt $Case.FundingRate 11
    $terminalIncome = ($terminalEbit - $terminalInterest) * (1d - $taxRate)
    $terminalReinvestment = $Case.G / $returnOnCapital * $terminalNopat
    $terminalBorrow = $FundingShare * $terminalReinvestment
    $terminalFcfe = $terminalIncome - $terminalReinvestment + $terminalBorrow
    $terminalValue = $terminalFcfe / ($Discount - $Case.G)
    $pvTerminal = $terminalValue / $discountFactor
    $unfloored = ($pv + $pvTerminal + $excess) / $shares
    $terminalReinvestmentAtRatios = ($final.Capex - $final.DA + $final.Software) * (1d + $Case.G) + $final.WC * $Case.G
    if ([Math]::Abs($final.Growth - $Case.G) -gt 0.02d) { throw 'Terminal growth transition exceeds two percentage points.' }
    if ($peakLeverage -gt $revolverCovenant) { throw "Funding exceeds leverage screen in $($Case.ID)." }
    return [pscustomobject]@{ ID=$Case.ID; Forecast=$forecast; OpeningNoa=$openingNoa; Discount=$Discount; R=$returnOnCapital; G=$Case.G; Plowback=$Case.G/$returnOnCapital; TerminalSales=$final.Revenue*(1d+$Case.G); TerminalEbit=$terminalEbit; TerminalNopat=$terminalNopat; TerminalInterest=$terminalInterest; TerminalNI=$terminalIncome; TerminalReinvest=$terminalReinvestment; TerminalReinvestmentAtRatios=$terminalReinvestmentAtRatios; TerminalBorrow=$terminalBorrow; TerminalFCFE=$terminalFcfe; TerminalValue=$terminalValue; PVFCFE=$pv; PVTerminal=$pvTerminal; PeakLeverage=$peakLeverage; Unfloored=$unfloored; Value=[Math]::Max(0d,$unfloored) }
}

function Write-Table($Rows, $Names, [int]$Precision) {
    ($Names -join '|')
    foreach ($row in $Rows) {
        $cells = foreach ($name in $Names) {
            if ($row.$name -is [decimal]) { $row.$name.ToString("F$Precision", [cultureinfo]::InvariantCulture) }
            else { $row.$name }
        }
        $cells -join '|'
    }
}

$pool = $distress.Cash + $septTradeAssets[0] * $distress.AR + $septTradeAssets[1] * $distress.Inventory + $openingPpe * $distress.Ppe + ($openingIntangibles + $septGoodwill + $uigCash - $uigIntangibles) * $distress.IpAndGoodwill + ($septTradeOther + $otherOperatingAssets) * $distress.OtherOpAssets
$remainingLongOperatingClaims = $otherOperatingLiabilities - $septOtherLiabilities[0] - $septOtherLiabilities[1]
$claims = $openingDebt + $septOperatingCl + $septDeposits * $distress.Deposits + $septOtherLiabilities[0] + $septOtherLiabilities[1] + $remainingLongOperatingClaims * $distress.LongOpClaims + $distress.PriorAndUigClaim + $distress.Admin
$distressDiscount = 1d
for ($i = 0; $i -lt $distress.Years; $i++) { $distressDiscount *= 1d + $r }
$rawD = ($pool - $claims) / $distressDiscount / $shares
$valueD = [Math]::Max(0d, $rawD)
$total = $probabilityD * $valueD
'OPEN | r={0:F6} | shares={1:F6} | cash after stub={2:F4} | operating cash={3:F4} | excess={4:F4} | debt={5:F4} | September IC={6:F4} | L={7:F9}' -f $r,$shares,$newCash,$minCash,$excess,$openingDebt,$septIc,$leverage
'STUB | FY26 sales={0:F4} | Q4 cash={1:F4} | Q4 EBIT={2:F4} | Q4 NI incl cash income={3:F4} | Q4 capex and software={4:F4} | Q4 WC use={5:F4} | Nov net WC={6:F4} | Nov PP&E={7:F4} | Nov intang={8:F4} | net other={9:F4}' -f $fy26Sales,$q4FreeCash,$q4Ebit,$q4NetIncome,$q4CapexWithSoftware,$q4WcUse,($openingTrade-$septDeposits),$openingPpe,$openingIntangibles,$otherOperatingNet
'FY26 segment sales | ' + ($operatingSales26 -join '|')
$previousCapital = $null
foreach ($year in $historicalCapital) {
    $capital = $year.Debt + $year.Equity - $year.Cash - $year.Short
    if ($null -ne $previousCapital) {
        $average = ($previousCapital + $capital) / 2d
        'Historical ROIC | {0} | end IC {1:F1} | average IC {2:F1} | NOPAT {3:F3} | ROIC {4:P2}' -f $year.Year,$capital,$average,($year.EBIT*(1d-$taxRate)),($year.EBIT*(1d-$taxRate)/$average)
    } else {
        'Historical ROIC | {0} | end IC {1:F1}' -f $year.Year,$capital
    }
    $previousCapital = $capital
}
$traneAverage = ($traneCapital.Debt+$traneCapital.Equity-$traneCapital.Cash+$tranePriorCapital.Debt+$tranePriorCapital.Equity-$tranePriorCapital.Cash)/2d
'Trane benchmark | average IC {0:F1} | NOPAT {1:F3} | ROIC {2:P2}' -f $traneAverage,($traneCapital.EBIT*(1d-$taxRate)),($traneCapital.EBIT*(1d-$taxRate)/$traneAverage)
'Historical cash tax rates, 2023-25, warrant adjusted | {0:P2} | {1:P2} | {2:P2}' -f ($cashTaxes[0]/$pretaxBeforeWarrantMarks[0]),($cashTaxes[1]/$pretaxBeforeWarrantMarks[1]),($cashTaxes[2]/$pretaxBeforeWarrantMarks[2])
'D | Proceeds={0:F2} | claims={1:F2} | unfloored={2:F4} | value={3:F4}' -f $pool,$claims,$rawD,$valueD
foreach ($case in $scenarios) {
    $base = Invoke-Valuation $case $r $leverage
    $minus = Invoke-Valuation $case ($r - 0.01d) $leverage
    $plus = Invoke-Valuation $case ($r + 0.01d) $leverage
    $noBorrow = Invoke-Valuation $case $r 0d
    $hold = Invoke-Valuation $case $r $leverage -HoldRatios
    $total += $case.Probability * $base.Value
    "$($case.ID) | $($case.Name)"
    Write-Table @($base) @('OpeningNoa','R','G','Plowback','TerminalSales','TerminalEbit','TerminalNopat','TerminalInterest','TerminalNI','TerminalReinvest','TerminalReinvestmentAtRatios','TerminalBorrow','TerminalFCFE','TerminalValue','PVFCFE','PVTerminal','PeakLeverage','Unfloored','Value') 4
    'Sensitivity | {0:F4} | {1:F4} | {2:F4} | {3:F4}' -f $minus.Value,$plus.Value,$noBorrow.Value,$hold.Value
    if ($Full) {
        Write-Table $base.Forecast @('End','Americas','APAC','EMEA','Revenue','Growth','Gross','SGA','RnD','OtherOp','SBC','Amort','EBIT','Margin','Interest','Tax','NetIncome') 3
        Write-Table $base.Forecast @('End','DA','Capex','DeltaWC','Software','EarnCash','Reinvestment','Borrow','FCFE','PV') 1
        Write-Table $base.Forecast @('End','Trade','Deposits','WC','PPE','Intangibles','NOA','Debt','EarnLiab','OpEquity') 1
        'End|Sales growth %|GM %|EBIT margin %'
        foreach ($row in $base.Forecast) {
            '{0}|{1:F2}|{2:F2}|{3:F2}' -f $row.End,(100d*$row.Growth),(100d*$row.Gross/$row.Revenue),(100d*$row.Margin)
        }
    }
}
if ((Sum-Decimal $scenarios.Probability) + $probabilityD -ne 1d) { throw 'Scenario probabilities must sum to one.' }
'Probability-weighted value per share | {0:F4}' -f $total
