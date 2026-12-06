param([switch]$Schedule)
$ErrorActionPreference = 'Stop'

# Reported inputs in USD millions, entered from FY25 10-K and Sep-26 10-Q.
# Growth/cost judgments are read as CSV strings from the model, without running it.
$driverSource = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$sourceText = Get-Content -LiteralPath $driverSource -Raw
$inputs = @'
Line,FY25,Sep26YTD,Sep25YTD
Revenue,1037.589,899.428,754.721
Subscriptions,873.442,778.928,631.156
Ads,79.725,62.486,59.504
EnglishTest,42.006,31.280,31.723
IAP,40.479,23.328,30.928
Other,1.937,3.406,1.410
GrossProfit,749.457,654.968,543.588
EBIT,135.570,102.668,92.116
RD,306.323,282.917,226.767
NetIncome,414.065,103.783,372.111
DA,14.391,12.718,10.583
SBC,137.437,120.334,101.175
PPE,18.096,18.001,7.369
SoftwareIntangibles,9.303,8.718,6.484
AcquisitionCash,33.100,5.006,33.100
DeferredRevenueCash,123.321,17.362,68.844
ARCash,-33.904,20.771,4.434
DeferredCostCash,-22.501,-3.525,-14.408
PrepaidCash,-15.791,0.449,-11.734
PayablesCash,1.617,5.653,-2.813
AccrualCash,0.255,21.330,-5.190
OperatingCash,387.823,328.475,280.545
CashTax,14.405,3.552,11.722
AllowanceRelease,256.728,0,222.688
'@ | ConvertFrom-Csv

[decimal]$baseRate = [decimal]0.0493 + [decimal]0.0441
[decimal]$shares = 50.8
[decimal]$minimumCashRatio = 0.085
[decimal]$terminalTax = 0.25
[decimal]$nominalDeferredFee = 0.23
[decimal]$annualTaxShieldCeiling = 0.8
[int]$lastCreditYear = 19 # 2045, based on disclosed general business credit horizon.
[decimal]$securityAccrual = 1.9 # Sep26 10-Q Note 3, in prepaid assets, outside security fair-value table.
[decimal]$cashFairValue = [decimal]1482.597 - [decimal]1.400
[decimal]$q4DtaUsage = 6
[decimal]$q4BookTaxRate = 0.24
[decimal]$valuationTaxPool = ([decimal]203.605 - [decimal]0.242) * [decimal]0.75 - $q4DtaUsage * ([decimal]2 / 3)
[decimal]$debt = 0
[decimal]$leverage = 0
$caseInputs = [ordered]@{
    A = @{ Weight = [decimal]0.55; Growth = [decimal]0.0325; Roc = [decimal]0.17; AdsCost = [decimal]0.40; IapCost = [decimal]0.30 }
    B = @{ Weight = [decimal]0.15; Growth = [decimal]0.0375; Roc = [decimal]0.19; AdsCost = [decimal]0.40; IapCost = [decimal]0.31 }
    C = @{ Weight = [decimal]0.25; Growth = [decimal]0.02; Roc = $null; AdsCost = [decimal]0.42; IapCost = [decimal]0.32 }
    D = @{ Weight = [decimal]0.04; Growth = [decimal]0.03; Roc = [decimal]0.125; AdsCost = [decimal]0.40; IapCost = [decimal]0.35 }
    E = @{ Weight = [decimal]0.01; Recovery = [decimal]0 }
}

# Q4 disclosed forecast and model judgments for quarter-level attribution.
[decimal]$q4Sales = 322
[decimal]$q4Bookings = 382
[decimal]$q4GrossRate = 0.72
[decimal]$q4AdjustedEbitda = 84
[decimal]$fy26SbcRatio = 0.14
[decimal]$periodFY25Q4Sales = 282.868
$q4Products = [decimal[]]@(279, 23.5, 9.6, 8.5, 1.4)
$q4Estimate = @{
    DA = [decimal]4.6; Rare = [decimal]2.0; RD = [decimal]115.5; SM = [decimal]44.5
    Capex = [decimal]13.5; AssetIncome = [decimal]12.426; CashTax = [decimal]4; Withholding = [decimal]5
    ARMove = [decimal]15; PrepaidMove = [decimal]4; APMove = [decimal]2; AccruedMove = [decimal]5
    CashRepurchaseYtd = [decimal]76.455; ThroughOct = [decimal]82.0
}
$reportedClose = @{
    AR = [decimal]142.056; DC = [decimal]106.188; Prepaid = [decimal]29.582
    AP = [decimal]13.740; AccrualWithLease = [decimal]70.536; Deferred = [decimal]513.567
    PPE = [decimal]53.020; Intangible = [decimal]26.216; Goodwill = [decimal]40.341
    OtherAssets = [decimal]4.422; LeaseAsset = [decimal]73.359; CurrentLease = [decimal]7.204
    NoncurrentLease = [decimal]84.216; TaxReceivable = [decimal]0.618; TaxPayable = [decimal]2.265
}

# FY23, FY24, FY25 Form 10-K consolidated balance sheets and investment notes.
$history = @'
Year,Sales,EBIT,Equity,CashAndInvestments,Restricted,TaxReceivable,TaxPayable,Dta,Dtl,AccruedInterest
2022,369.495,0,542.078,608.180,0,0,1.069,0.633,0,0
2023,531.109,-13.259,655.501,747.610,2.735,0,0.792,0.766,0,0
2024,748.024,62.595,824.550,975.937,2.735,0.027,6.591,0.675,0.291,1.487
2025,1037.589,135.570,1347.006,1275.565,2.735,14.067,1.257,227.339,0.249,2.099
'@ | ConvertFrom-Csv

# Netflix FY25 10-K, statements of operations and balance sheet.
$peer2025 = [decimal[]]@(26615.488, 998.865, 13463.971, 9033.681, 28.678)
$peer2024 = [decimal[]]@(24743.567, 1784.453, 13798.351, 7804.733, 1779.006)
[decimal]$peerEBIT = 13326.603

$reportedModelValues = @{ A = [decimal]120.905517; B = [decimal]150.957196; C = [decimal]40.106030; D = [decimal]78.331148; E = [decimal]0 }
$reportedPreFadeValues = @{ A = [decimal]109.709635; B = [decimal]115.471978; C = [decimal]34.709887; D = [decimal]65.777826 }

function Read-DriverGrid([string]$Name) {
    $pattern = '(?ms)^\$' + [regex]::Escape($Name) + " = @'\r?\n(.*?)\r?\n'@ \| ConvertFrom-Csv"
    $match = [regex]::Match($sourceText, $pattern)
    if (!$match.Success) { throw "Missing assumption table $Name." }
    $match.Groups[1].Value | ConvertFrom-Csv
}

$firstYearGrid = @(Read-DriverGrid 'periodOneInputs')
$annualGrid = @(Read-DriverGrid 'pathInputs')

function Max-Decimal([decimal]$x, [decimal]$y) { if ($x -gt $y) { $x } else { $y } }
function Min-Decimal([decimal]$x, [decimal]$y) { if ($x -lt $y) { $x } else { $y } }
function Assert-Near([decimal]$x, [decimal]$y, [string]$Label) {
    if ([math]::Abs($x - $y) -gt [decimal]0.000001) { throw "$Label differs ($x vs $y)." }
}

Assert-Near ([decimal]121 / ([decimal]1.1 * [decimal]1.1)) 100 'Discount check'
[decimal]$probabilitySum = 0
foreach ($case in $caseInputs.Values) { $probabilitySum += $case.Weight }
Assert-Near $probabilitySum 1 'Probability sum'

$ttm = @{}
foreach ($row in $inputs) { $ttm[$row.Line] = [decimal]$row.FY25 + [decimal]$row.Sep26YTD - [decimal]$row.Sep25YTD }
$ttmWC = -($ttm.DeferredRevenueCash + $ttm.ARCash + $ttm.DeferredCostCash +
    $ttm.PrepaidCash + $ttm.PayablesCash + $ttm.AccrualCash)
$ttmCapex = $ttm.PPE + $ttm.SoftwareIntangibles
$ttmAfterRelease = $ttm.NetIncome - $ttm.AllowanceRelease
$ttmFcf = $ttm.OperatingCash - $ttmCapex
Assert-Near ($ttm.Subscriptions + $ttm.Ads + $ttm.EnglishTest + $ttm.IAP + $ttm.Other) $ttm.Revenue 'TTM product revenue'

$nineMonthSales = [decimal]($inputs | Where-Object Line -eq Revenue).Sep26YTD
$nineMonthSbc = [decimal]($inputs | Where-Object Line -eq SBC).Sep26YTD
$q4Sbc = ($nineMonthSales + $q4Sales) * $fy26SbcRatio - $nineMonthSbc
$q4OperatingProfit = $q4AdjustedEbitda - ($q4Sbc + $q4Estimate.DA + $q4Estimate.Rare)
$q4OperatingGAndA = $q4Sales * $q4GrossRate - $q4OperatingProfit - $q4Estimate.RD - $q4Estimate.SM
$q4Deferred = $q4Bookings - $q4Sales
$q4DC = $q4Deferred * $nominalDeferredFee
$q4CashWCSource = $q4Deferred + $q4Estimate.APMove + $q4Estimate.AccruedMove -
    ($q4DC + $q4Estimate.ARMove + $q4Estimate.PrepaidMove)
$q4ActualCashProxy = $q4OperatingProfit + $q4Estimate.AssetIncome + $q4Sbc + $q4Estimate.DA +
    $q4CashWCSource - $q4Estimate.CashTax - $q4Estimate.Capex - $q4Estimate.Withholding
$twothirds = [decimal]2 / 3
$q4CurrentTax = ($q4OperatingProfit + $q4Estimate.AssetIncome) * $q4BookTaxRate - $q4DtaUsage
$openNetTaxPayable = $reportedClose.TaxPayable - $reportedClose.TaxReceivable +
    ($q4CurrentTax - $q4Estimate.CashTax) * $twothirds
$priorRevenue = $nineMonthSales + ($q4Sales * 2 + $periodFY25Q4Sales) / 3
$opCashOpen = ($nineMonthSales + $q4Sales) * $minimumCashRatio
$baseExcess = $cashFairValue + $q4ActualCashProxy * $twothirds -
    ($q4Estimate.ThroughOct - $q4Estimate.CashRepurchaseYtd) - $opCashOpen
$openingCurrentAssets = $opCashOpen + $reportedClose.AR + $reportedClose.DC + $reportedClose.Prepaid +
    ($q4Estimate.ARMove + $q4DC + $q4Estimate.PrepaidMove) * $twothirds
$openingCurrentLiab = $reportedClose.AP + $reportedClose.AccrualWithLease - $reportedClose.CurrentLease +
    $reportedClose.Deferred + ($q4Estimate.APMove + $q4Estimate.AccruedMove + $q4Deferred) * $twothirds
$openingFixed = $reportedClose.PPE + $reportedClose.Intangible + $reportedClose.Goodwill +
    $reportedClose.OtherAssets + ($q4Estimate.Capex - $q4Estimate.DA) * $twothirds

function New-Projections([string]$ID, [bool]$CorrectStub, [bool]$Freeze) {
    $c = $caseInputs[$ID]
    $j = $firstYearGrid | Where-Object ID -eq $ID
    $rows = $annualGrid | Where-Object ID -eq $ID
    $prior = $null
    $hold = $null
    $periods = foreach ($line in $rows) {
        $year = [int]$line.Y
        $subCost = [decimal]$line.SubCost / 100
        $adjCost = [decimal]$line.AdjCost / 100
        if ($year -eq 1) {
            # Build eleven-month income separately and add the December quarter share.
            $remainingCore = [decimal]$j.Core9 * [decimal]$j.Price9 * 9 + [decimal]$j.CoreQ4 * [decimal]$j.PriceQ4 * 2
            $adj = [decimal]$j.Adj9 * [decimal]$j.AdjPrice9 * 9 + [decimal]$j.AdjQ4 * [decimal]$j.AdjPriceQ4 * 2
            $remainingAds = [decimal]$j.Ads9 + [decimal]$j.AdsQ4 * $twothirds
            $remainingTest = [decimal]$j.Test9 + [decimal]$j.TestQ4 * $twothirds
            $remainingIap = [decimal]$j.Iap9 + [decimal]$j.IapQ4 * $twothirds
            $remainingOther = [decimal]$j.Other9 + [decimal]$j.OtherQ4 * $twothirds
            $calendarSales = $remainingCore + $adj + $remainingAds + $remainingTest + $remainingIap + $remainingOther
            $core = $remainingCore + $q4Products[0] / 3
            $ads = $remainingAds + $q4Products[1] / 3
            $test = $remainingTest + $q4Products[2] / 3
            $iap = $remainingIap + $q4Products[3] / 3
            $other = $remainingOther + $q4Products[4] / 3
            $revenue = $calendarSales + $q4Sales / 3
            $gross = $calendarSales - ($remainingCore * $subCost + $adj * $adjCost + $remainingAds * $c.AdsCost +
                $remainingTest * [decimal]0.35 + $remainingIap * $c.IapCost + $remainingOther * [decimal]0.40) +
                $q4Sales * $q4GrossRate / 3
            $ebit = $gross - ($calendarSales * ([decimal]$line.RD + [decimal]$line.SM + [decimal]$line.GA) / 100 +
                ($q4Estimate.RD + $q4Estimate.SM + $q4OperatingGAndA) / 3)
            $capex = $calendarSales * [decimal]$line.Cap / 100 + $q4Estimate.Capex / 3
            $da = $calendarSales * [decimal]$line.DA / 100 + $q4Estimate.DA / 3
            $sbc = $calendarSales * [decimal]$line.SBC / 100 + $q4Sbc / 3
            $mnaBase = $revenue
            if ($CorrectStub) { $mnaBase = $calendarSales }
            $mna = $mnaBase * [decimal]$line.MNA / 100
            $growth = $revenue / $priorRevenue - 1
        } else {
            # Evolve revenue directly through volume and price indexes.
            $core = $prior.Core * ((100 + [decimal]$line.P) / 100) * ((100 + [decimal]$line.Price) / 100)
            $adj = [decimal]$line.Adj * [decimal]$line.AdjPrice * 12
            $ads = $prior.Ads * ((100 + [decimal]$line.AdVol) / 100) * ((100 + [decimal]$line.AdYield) / 100)
            $test = $prior.Test * ((100 + [decimal]$line.TestVol) / 100) * ((100 + [decimal]$line.TestPrice) / 100)
            $iap = $prior.Iap * (1 + [decimal]$line.Iap / 100)
            $other = $prior.Other * (1 + [decimal]$line.Other / 100)
            $revenue = $core + $adj + $ads + $test + $iap + $other
            $gross = $core * (1 - $subCost) + $adj * (1 - $adjCost) + $ads * (1 - $c.AdsCost) +
                $test * [decimal]0.65 + $iap * (1 - $c.IapCost) + $other * [decimal]0.60
            $ebit = $gross - $revenue * ([decimal]$line.RD + [decimal]$line.SM + [decimal]$line.GA) / 100
            $capex = $revenue * [decimal]$line.Cap / 100
            $da = $revenue * [decimal]$line.DA / 100
            $sbc = $revenue * [decimal]$line.SBC / 100
            $mna = $revenue * [decimal]$line.MNA / 100
            $growth = $revenue / $prior.Revenue - 1
        }
        Assert-Near ($core + $adj + $ads + $test + $iap + $other) $revenue "$ID year $year product revenue"
        $deferred = ($core + $adj) * [decimal]$line.Def / 100
        $currentAssets = [decimal]0.228 * $revenue + $nominalDeferredFee * $deferred
        $currentLiab = [decimal]0.062 * $revenue + $deferred
        if ($Freeze -and $year -gt 5) {
            $ratio = $revenue / $hold.Revenue
            $ebit = $hold.EBIT * $ratio
            $capex = $hold.Capex * $ratio
            $da = $hold.DA * $ratio
            $currentAssets = $hold.CurrentAssets * $ratio
            $currentLiab = $hold.CurrentLiab * $ratio
        }
        $prior = [pscustomobject]@{
            Year = $year; Core = $core; Adjacent = $adj; Ads = $ads; Test = $test; IAP = $iap; Other = $other
            Revenue = $revenue; Growth = $growth; Gross = $gross; EBIT = $ebit; SBC = $sbc
            Capex = $capex; DA = $da; Mna = $mna; CurrentAssets = $currentAssets; CurrentLiab = $currentLiab
            TaxLimit = [decimal]$line.Shield
        }
        if ($year -eq 5) { $hold = $prior }
        $prior
    }
    $periods
}

function Measure-Scenario([string]$ID, [decimal]$Rate, [bool]$Freeze, [int]$Revision) {
    if ($ID -eq 'E') { return [pscustomobject]@{ Value = $caseInputs.E.Recovery / $shares } }
    $case = $caseInputs[$ID]
    $path = @(New-Projections $ID ($Revision -ge 1) $Freeze)
    $last = $path[-1]
    $g = $case.Growth
    if ([math]::Abs([decimal]($last.Growth - $g)) -gt [decimal]0.02) { throw "$ID growth fade exceeds two percentage points." }
    $rateAbove = $case.Roc
    [decimal]$usedR = $Rate
    [decimal]$fadeR = $baseRate
    if ($null -ne $rateAbove) { $usedR = $rateAbove; $fadeR = $rateAbove }
    $nextRevenue = $last.Revenue * (1 + $g)
    $nextNopat = $last.EBIT * (1 + $g) * (1 - $terminalTax)
    $terminalNeed = $nextNopat * $g / $usedR
    $initialCarry = ($last.Capex - $last.DA + $last.Mna) * (1 + $g) + ($last.CurrentAssets - $last.CurrentLiab) * $g
    $transitionRatio = ($nextNopat * $g / $fadeR - $initialCarry) / $nextRevenue
    Assert-Near ($initialCarry + $nextRevenue * $transitionRatio) ($nextNopat * $g / $fadeR) "$ID terminal investment"
    $terminalCF = $nextNopat - $terminalNeed
    $terminal = $terminalCF / ($Rate - $g)

    $prevCA = $openingCurrentAssets
    $prevCL = $openingCurrentLiab
    $excess = $baseExcess
    if ($Revision -ge 2) { $prevCA -= $securityAccrual; $excess += $securityAccrual }
    if ($Revision -ge 3) { $prevCL += $openNetTaxPayable }
    $workingCapital = $prevCA - $prevCL
    $fixedAssets = $openingFixed
    $leaseAsset = $reportedClose.LeaseAsset
    $leaseDebt = $reportedClose.CurrentLease + $reportedClose.NoncurrentLease
    $taxPool = $valuationTaxPool
    $equity = $workingCapital + $fixedAssets + $leaseAsset + $taxPool - $leaseDebt - $debt
    [decimal]$discountDenom = 1
    [decimal]$presentFlows = 0
    $scheduleRows = foreach ($p in $path) {
        $year = $p.Year
        $discountDenom *= 1 + $Rate
        $wcEnd = $p.CurrentAssets - $p.CurrentLiab
        $wcUse = $wcEnd - $workingCapital
        $additionalInvestment = $p.Revenue * $transitionRatio * (Max-Decimal 0 ([decimal]($year - 5) / 5))
        $otherInvestment = $p.Mna + $additionalInvestment
        $taxRate = $terminalTax
        if ($year -le 2) { $taxRate = [decimal]0.24 }
        $bookTax = (Max-Decimal 0 $p.EBIT) * $taxRate
        $shield = Min-Decimal $p.TaxLimit (Min-Decimal $taxPool ($bookTax * $annualTaxShieldCeiling))
        $bookNI = $p.EBIT - $bookTax
        $ownerNI = $bookNI + $shield
        $cashFlow = $ownerNI + $p.DA - $p.Capex - $wcUse - $otherInvestment
        $presentFlows += $cashFlow / $discountDenom
        $equity += $bookNI - $cashFlow
        $fixedAssets += $p.Capex + $otherInvestment - $p.DA
        $leaseAsset += $leaseDebt * [decimal]0.0225
        $leaseDebt *= [decimal]1.0225
        $taxPool -= $shield
        $assets = $p.CurrentAssets + $fixedAssets + $leaseAsset + $taxPool
        $liabilities = $p.CurrentLiab + $leaseDebt + $debt
        Assert-Near $assets ($liabilities + $equity) "$ID year $year balance sheet"
        $workingCapital = $wcEnd
        [pscustomobject]@{
            ID = $ID; Year = $year; Sales = $p.Revenue; Growth = $p.Growth; EBIT = $p.EBIT; SBC = $p.SBC
            BookNI = $bookNI; OwnerNI = $ownerNI; DA = $p.DA; Capex = $p.Capex; WC = $wcUse
            OtherInv = $otherInvestment; OwnerCF = $cashFlow; PV = $cashFlow / $discountDenom
            Assets = $assets; Liabilities = $liabilities; Equity = $equity; EndDTA = $taxPool
        }
    }
    $pvOfTerminal = $terminal / $discountDenom
    [decimal]$pvOfRunoff = 0
    $steps = @()
    if ($Revision -ge 4 -and $taxPool -gt 0) {
        $runoffDiscount = $discountDenom
        $nominalTax = $nextNopat * $terminalTax / (1 - $terminalTax)
        $remainingTaxShield = $taxPool
        for ($year = 11; $year -le $lastCreditYear -and $remainingTaxShield -gt 0; $year++) {
            $runoffDiscount *= 1 + $Rate
            $shield = Min-Decimal $last.TaxLimit (Min-Decimal $remainingTaxShield ($nominalTax * $annualTaxShieldCeiling))
            $remainingTaxShield -= $shield
            $pvOfRunoff += $shield / $runoffDiscount
            $nominalTax *= 1 + $g
            $steps += $shield
        }
    }
    $unfloored = ($excess + $presentFlows + $pvOfTerminal + $pvOfRunoff) / $shares
    [pscustomobject]@{
        Value = Max-Decimal 0 $unfloored; Raw = $unfloored; Schedule = $scheduleRows
        P1 = $scheduleRows[0]; P10 = $scheduleRows[-1]; PVFlows = $presentFlows; PVTerminal = $pvOfTerminal
        Terminal = $terminal; Nopat11 = $nextNopat; NetInv11 = $terminalNeed; CF11 = $terminalCF
        TransitionRatio = $transitionRatio; Excess = $excess; TaxRunoffPV = $pvOfRunoff; Runoff = $steps
    }
}

'INDEPENDENT SEPTEMBER FINANCIAL BASELINE'
'Sales={0:F3}; gross={1:F3}; EBIT={2:F3}; net={3:F3}; net ex release={4:F3}; DA={5:F3}; SBC={6:F3}; capex={7:F3}; WC investment={8:F3}; acquisitions={9:F3}; cash tax={10:F3}; FCF={11:F3}' -f
    $ttm.Revenue, $ttm.GrossProfit, $ttm.EBIT, $ttm.NetIncome, $ttmAfterRelease, $ttm.DA, $ttm.SBC,
    $ttmCapex, $ttmWC, $ttm.AcquisitionCash, $ttm.CashTax, $ttmFcf
'TTM subscriptions / ads / DET / IAP / other = {0:F3} / {1:F3} / {2:F3} / {3:F3} / {4:F3}; R&D {5:F3}' -f
    $ttm.Subscriptions, $ttm.Ads, $ttm.EnglishTest, $ttm.IAP, $ttm.Other, $ttm.RD
'Rate {0:P2}; probabilities {1:F2}; Q4 EBIT {2:F5}; base excess assets {3:F6}; corrected excess assets {4:F6}; opening DTA {5:F6}; one dollar of excess assets per share {6:F6}' -f
    $baseRate, $probabilitySum, $q4OperatingProfit, $baseExcess, ($baseExcess + $securityAccrual), $valuationTaxPool, (1 / $shares)
'Q4 current tax {0:F6}; opening current tax payable net {1:F6}' -f $q4CurrentTax, $openNetTaxPayable

'SOURCE-CORRECTED HISTORICAL CAPITAL'
$previousCapital = $null
foreach ($h in $history) {
    $netTax = [decimal]$h.TaxReceivable - [decimal]$h.TaxPayable + [decimal]$h.Dta - [decimal]$h.Dtl
    $capital = [decimal]$h.Equity + [decimal]$h.Sales * $minimumCashRatio - [decimal]$h.CashAndInvestments -
        [decimal]$h.Restricted - [decimal]$h.AccruedInterest - $netTax
    if ($null -ne $previousCapital) {
        $average = ($capital + $previousCapital) / 2
        $nopat = [decimal]$h.EBIT * (1 - $terminalTax)
        '{0}: capital {1:F6}, average {2:F6}, NOPAT {3:F6}, ROIC {4:P4}' -f $h.Year, $capital, $average, $nopat, ($nopat / $average)
    } else { '{0}: capital {1:F6}' -f $h.Year, $capital }
    $previousCapital = $capital
}
$peerClose2025 = $peer2025[0] + $peer2025[1] + $peer2025[2] - $peer2025[3] - $peer2025[4]
$peerClose2024 = $peer2024[0] + $peer2024[1] + $peer2024[2] - $peer2024[3] - $peer2024[4]
'Netflix 2025 capital {0:F3}; 2024 capital {1:F3}; normalized simple ROIC {2:P4}' -f
    $peerClose2025, $peerClose2024, ($peerEBIT * (1 - $terminalTax) / (($peerClose2025 + $peerClose2024) / 2))

$weighted = [decimal[]]@(0, 0, 0, 0, 0)
foreach ($id in $caseInputs.Keys) {
    $versions = @()
    for ($revision = 0; $revision -le 4; $revision++) {
        $version = Measure-Scenario $id $baseRate $false $revision
        $versions += $version
        $weighted[$revision] += $version.Value * $caseInputs[$id].Weight
    }
    $base = $versions[0]
    $final = $versions[4]
    Assert-Near $base.Value $reportedModelValues[$id] "$id published model value"
    '{0} unmodified {1:F6} -> stub {2:F6} -> accrued interest {3:F6} -> current tax {4:F6} -> finite tax runoff {5:F6}' -f
        $id, $base.Value, $versions[1].Value, $versions[2].Value, $versions[3].Value, $final.Value
    if ($id -eq 'E') { continue }
    'P1 sales {0:F5}; EBIT {1:F5}; NI {2:F5}; capex {3:F5}; WC {4:F5}; other {5:F5}; owner CF {6:F5}; P10 margin {7:P4}; P10 DTA {8:F5}' -f
        $final.P1.Sales, $final.P1.EBIT, $final.P1.OwnerNI, $final.P1.Capex, $final.P1.WC,
        $final.P1.OtherInv, $final.P1.OwnerCF, ($final.P10.EBIT / $final.P10.Sales), $final.P10.EndDTA
    'NOPAT11 {0:F5}; net investment11 {1:F5}; owner CF11 {2:F5}; terminal {3:F5}; PV flows {4:F5}; PV terminal {5:F5}; PV runoff {6:F5}' -f
        $final.Nopat11, $final.NetInv11, $final.CF11, $final.Terminal, $final.PVFlows, $final.PVTerminal, $final.TaxRunoffPV
    if ($final.Runoff.Count -gt 0) { 'Finite cash tax benefits {0}' -f ($final.Runoff -join ', ') }
    'P1 to P10 incremental EBIT/revenue {0:P4}; revised P4 owner CF {1:F6}' -f
        (($final.P10.EBIT - $final.P1.EBIT) / ($final.P10.Sales - $final.P1.Sales)), $final.Schedule[3].OwnerCF
    $low = Measure-Scenario $id ($baseRate - [decimal]0.01) $false 4
    $high = Measure-Scenario $id ($baseRate + [decimal]0.01) $false 4
    $frozen = Measure-Scenario $id $baseRate $true 4
    $originalFrozen = Measure-Scenario $id $baseRate $true 0
    Assert-Near $originalFrozen.Value $reportedPreFadeValues[$id] "$id published pre-fade calculation"
    'Sensitivities {0:F6} | {1:F6} | {2:F6} | {3:F6}; unmodified pre-fade {4:F6}' -f
        $low.Value, $high.Value, $final.Value, $frozen.Value, $originalFrozen.Value
    if ($Schedule) { $final.Schedule | ConvertTo-Csv -NoTypeInformation }
}
'Weighted {0:F8} -> {1:F8} -> {2:F8} -> {3:F8} -> {4:F8}' -f $weighted[0], $weighted[1], $weighted[2], $weighted[3], $weighted[4]
'Marginal findings {0:+0.000000;-0.000000} | {1:+0.000000;-0.000000} | {2:+0.000000;-0.000000} | {3:+0.000000;-0.000000}' -f
    ($weighted[1] - $weighted[0]), ($weighted[2] - $weighted[1]), ($weighted[3] - $weighted[2]), ($weighted[4] - $weighted[3])
