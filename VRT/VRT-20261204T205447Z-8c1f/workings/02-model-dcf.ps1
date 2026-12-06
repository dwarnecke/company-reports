param(
    [switch]$WriteSchedules,
    [switch]$SkipTests,
    [switch]$SkipSensitivities,
    [switch]$Reanchor,
    [hashtable]$Overrides = @{}
)
$ErrorActionPreference = 'Stop'

# All money and share counts are billions. Rates are decimals.
[decimal]$treasury = 0.0508
[decimal]$erp = 0.0462
[decimal]$baseDiscount = $treasury + $erp
$valuationDate = [datetime]'2026-12-04'
[decimal]$shares = 0.392746774
[decimal]$quarterDays = 92
[decimal]$stubDays = 27
[decimal]$fiscal2027FourthQuarterWeight = 0.30
[decimal]$fourthQuarterSales = 4.413
[decimal]$quarterAdjustedEBIT = 1.138
[decimal]$quarterIntangAmort = 0.067
[decimal]$quarterRecurringAdjustments = 0.018
[decimal]$quarterDA = 0.103
[decimal]$quarterSBC = 0.021
[decimal]$quarterCapex = 0.5875 - 0.4303
[decimal]$quarterInterest = 0.1511625 / 4
[decimal]$quarterTax = 0.235
[decimal]$yearGuidanceFCF = 2.700
[decimal]$nineMonthFCF = 2.2303

# September Form 10-Q. Note 4 offerings and Note 11 expense categories.
[decimal[]]$recentProduct = @(2.5258, 0.6267, 0.4413)
[decimal[]]$recentService = @(0.4630, 0.1526, 0.1034)
[decimal[]]$ytdProduct = @(5.6678, 1.5702, 1.0534)
[decimal[]]$ytdService = @(1.2062, 0.4427, 0.2963)
[decimal[]]$ytdCOGS = @(4.0859, 1.4556, 0.7746)
[decimal[]]$ytdSalesStaff = @(0.3534, 0.1014, 0.0879)
[decimal[]]$ytdEngineering = @(0.2548, 0.0874, 0.0744)
[decimal[]]$ytdIT = @(0.0912, 0.0493, 0.0293)
[decimal[]]$ytdAdmin = @(0.1496, 0.0238, 0.0585)
[decimal[]]$serviceCOGS = @(0.55, 0.62, 0.57)
[decimal]$historicalDepreciationRate = 0.1067 / 10.2366
[decimal]$sbcRate = 0.005
[decimal[]]$p1Volume = @(0.32, 0.23, 0.26)
[decimal[]]$p1Content = @(0.034, 0.023, 0.027)
[decimal[]]$p1ServiceGrowth = @(0.16, 0.11, 0.12)
[decimal[]]$regionalVolumeShift = @(0.013, -0.009, -0.014)

# Operating reconstruction and claims, September 30 unless specifically marked.
[decimal]$cash = 3.5129
[decimal]$shortInvest = 0.1988
[decimal]$bookDebt = 2.9285
[decimal]$faceDebt = 2.9552
[decimal]$bookEquity = 5.5020
[decimal]$legacyEarnouts = 0.2687
[decimal]$nonOpInvestment = 0.0331
[decimal]$uigCash = 1.450
[decimal]$uigIdentifiableIntangibles = 0.650
[decimal]$openingAR = 4.3797
[decimal]$openingInventory = 3.2884
[decimal]$openingAP = 3.2447
[decimal]$openingAdvances = 4.1205
[decimal]$openingOtherWC = 0.7435 - 1.1963 + 0.2396
[decimal]$openingPPE = 1.3246
[decimal]$openingIntangible = 1.7361
[decimal]$cashWithholdingReserve = 0.050

$assumptions = @{
    Growth = [decimal]0.035
    Units = [decimal]1.00
    Manufacturing = [decimal]0.000
    RampCost = [decimal]0.0075
    HighDensityContent = [decimal]1.00
    ReturnA = [decimal]0.120
    Capex = [decimal]1.00
    TerminalAdvances = [decimal]0.000
    EarlyAdvances = [decimal]0.000
    TroughAdvances = [decimal]0.000
    Service = [decimal]0.000
    P1 = [decimal]1.00
    DebtCost = [decimal]0.053
    Tax = [decimal]0.245
    UIGEarnout = [decimal]0.550
    CashMinimum = [decimal]0.400
    PreDateCash = [decimal]1.00
    OtherReinvestment = [decimal]1.00
}
foreach ($key in $Overrides.Keys) {
    if (-not $assumptions.ContainsKey($key)) { throw "Unknown assumption $key." }
    $assumptions[$key] = [decimal]$Overrides[$key]
}

# Product volume growth, customer content/mix, contracted net price and retained share growth.
# The first period is computed separately using the fiscal-year bridge.
$outcomes = [ordered]@{
    A = @{
        Name='Integrated Deployment'; P=[decimal]0.30; Size5=31; Size10=52; Hold=10
        Volume=[decimal[]]@(0,.20,-.15,.27,.22,.12,.09,.075,.065,.065,.060,.056,.048,.043,.036,.032,.028,.025,.022,.020)
        Content=[decimal[]]@(0,.037,.010,.036,.038,.031,.028,.025,.023,.020,.020,.019,.017,.015,.014,.013,.012,.010,.009,.008)
        Price=[decimal[]]@(0,.013,-.018,.014,.012,.010,.010,.010,.010,.010,.010,.010,.010,.010,.010,.010,.010,.010,.010,.010)
        Win=[decimal[]]@(0,.005,0,.016,.011,.007,.004,.002,0,0,0,0,0,0,0,0,0,0,0,0)
        Competition=[decimal](-0.005); ServiceAttach=[decimal]0.010; Retire=[decimal]0.055; Capex=[decimal]0.033; Advances=[decimal]0.155; Extra=[decimal]0.008; LateCycle=@(13,14,15)
    }
    B = @{
        Name='Competitive Expansion'; P=[decimal]0.40; Size5=25; Size10=36; Hold=5
        Volume=[decimal[]]@(0,.16,-.15,.25,.16,.090,.070,.055,.038,.027)
        Content=[decimal[]]@(0,.025,.009,.024,.026,.021,.017,.014,.012,.010)
        Price=[decimal[]]@(0,.012,-.019,.010,.011,.010,.010,.010,.010,.010)
        Win=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        Competition=[decimal]0.004; ServiceAttach=[decimal]0.000; Retire=[decimal]0.062; Capex=[decimal]0.030; Advances=[decimal]0.145; Extra=[decimal]0.004; LateCycle=@()
    }
    C = @{
        Name='Power Bottleneck'; P=[decimal]0.15; Size5=18; Size10=24; Hold=5
        Volume=[decimal[]]@(0,.10,-.15,.080,.010,.055,.044,.039,.032,.028)
        Content=[decimal[]]@(0,.018,.007,.015,.016,.014,.013,.012,.010,.009)
        Price=[decimal[]]@(0,.014,-.015,.012,.010,.010,.010,.009,.009,.008)
        Win=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        Competition=[decimal]0.030; ServiceAttach=[decimal](-0.008); Retire=[decimal]0.069; Capex=[decimal]0.028; Advances=[decimal]0.117; Extra=[decimal]0.003; LateCycle=@()
    }
    D = @{
        Name='Open Procurement'; P=[decimal]0.09; Size5=17; Size10=21; Hold=5
        Volume=[decimal[]]@(0,.16,-.15,.25,.16,.090,.070,.055,.038,.027)
        Content=[decimal[]]@(0,.025,.009,.024,.026,.021,.017,.014,.012,.010)
        Price=[decimal[]]@(0,.004,-.030,.003,.002,.001,.001,.003,.006,.008)
        Win=[decimal[]]@(0,-.060,-.060,-.065,-.060,-.055,-.039,-.029,-.018,-.010)
        Competition=[decimal]0.075; ServiceAttach=[decimal](-0.031); Retire=[decimal]0.082; Capex=[decimal]0.026; Advances=[decimal]0.100; Extra=[decimal]0.002; LateCycle=@()
    }
    E = @{
        Name='Compute Retrenchment'; P=[decimal]0.05; Size5=16; Size10=20; Hold=5
        Volume=[decimal[]]@(0,.068,-.223,.026,.031,.030,.028,.028,.026,.025)
        Content=[decimal[]]@(0,.014,.004,.013,.012,.010,.009,.009,.008,.008)
        Price=[decimal[]]@(0,.006,-.030,.001,.005,.007,.008,.009,.009,.009)
        Win=[decimal[]]@(0,0,0,0,0,0,0,0,0,0)
        Competition=[decimal]0.058; ServiceAttach=[decimal](-0.013); Retire=[decimal]0.087; Capex=[decimal]0.027; Advances=[decimal]0.095; Extra=[decimal]0.002; LateCycle=@()
    }
}
[decimal]$failureProbability = 0.01
# Stress realization at restructuring, inclusive of recovered cash; senior claims plus wind-down.
[decimal[]]$failureAssets = @(0.90, 1.05, 0.50, 0.35, 0.25)
[decimal[]]$failureClaims = @(2.9552, 1.30, 0.45, 0.25)

# Evidence-supported stress ranges screened one at a time.
$ranges = [ordered]@{
    Growth=@(.025,.040); Units=@(.87,1.15); Manufacturing=@(-.030,.028)
    HighDensityContent=@(.40,1.60); ReturnA=@(.102,.148); Capex=@(.82,1.24)
    TerminalAdvances=@(-.040,.045); EarlyAdvances=@(-.055,.045); TroughAdvances=@(-.050,.030)
    Service=@(-.040,.035); P1=@(.94,1.08); DebtCost=@(.046,.067)
    RampCost=@(.000,.022); Tax=@(.218,.280); UIGEarnout=@(.200,.950); CashMinimum=@(.300,.650)
    PreDateCash=@(.78,1.18); OtherReinvestment=@(.50,1.65)
}
$sizeOffsets = @{
    A=[decimal[]]@(-0.07809984683990478515625,-0.03290169239044189453125)
    B=[decimal[]]@(-0.10983631610870361328125,-0.01512472629547119140625)
    C=[decimal[]]@(-0.10723707675933837890625,0.00076811313629150390625)
    D=[decimal[]]@(-0.14265081882476806640625,0.00475652217864990234375)
    E=[decimal[]]@(-0.06849181652069091796875,0.00694935321807861328125)
}
[decimal]$knownFactor = 1.10
if (121 / ($knownFactor * $knownFactor) -ne 100) { throw 'Decimal discount check failed.' }

function Get-Sum($items) {
    [decimal]$sum = 0
    foreach ($item in $items) { $sum += $item }
    return $sum
}

function Get-Opening($inputSet) {
    [decimal]$preDateFraction = ($quarterDays - $stubDays) / $quarterDays
    [decimal]$quarterEBIT = $quarterAdjustedEBIT - $quarterIntangAmort - $quarterRecurringAdjustments
    [decimal]$quarterNI = ($quarterEBIT - $quarterInterest) * (1 - $quarterTax)
    [decimal]$quarterCash = ($yearGuidanceFCF - $nineMonthFCF) * $inputSet.PreDateCash
    [decimal]$quarterWC = $quarterNI + $quarterSBC + $quarterDA - $quarterCapex - $quarterCash
    [decimal]$excessSeptember = $cash + $shortInvest - $inputSet.CashMinimum
    [decimal]$icSeptember = $bookEquity + $bookDebt + $legacyEarnouts - $excessSeptember - $nonOpInvestment
    [decimal]$ar = $openingAR + $preDateFraction * $quarterWC * 0.60
    [decimal]$inventory = $openingInventory + $preDateFraction * $quarterWC * 0.40
    [decimal]$wc = $ar + $inventory + $openingOtherWC + $inputSet.CashMinimum - $openingAP - $openingAdvances
    [decimal]$ppe = $openingPPE + $preDateFraction * ($quarterCapex - ($quarterDA - $quarterIntangAmort))
    [decimal]$intang = $openingIntangible - $preDateFraction * $quarterIntangAmort + $uigIdentifiableIntangibles
    [decimal]$ic = $icSeptember + $preDateFraction * ($quarterCapex - $quarterDA + $quarterWC) + $uigCash + $inputSet.UIGEarnout
    [decimal]$liquid = $cash + $shortInvest - $uigCash + $preDateFraction * $quarterCash
    return @{
        L = $bookDebt / $icSeptember; IC0=$ic; SeptemberIC=$icSeptember; AR=$ar; Inv=$inventory; WC=$wc; PPE=$ppe; Intang=$intang
        FixedOther = $ic - $wc - $ppe - $intang
        GrossExcess = $liquid - $inputSet.CashMinimum - $cashWithholdingReserve
        Excess = $liquid - $inputSet.CashMinimum - $cashWithholdingReserve - $legacyEarnouts - $inputSet.UIGEarnout
        QuarterNI=$quarterNI; QuarterCash=$quarterCash; QuarterWC=$quarterWC; QuarterEBIT=$quarterEBIT; Liquid=$liquid
    }
}

function Get-RevenuePath($case, $inputSet) {
    [decimal[]]$unit = @(0,0,0)
    [decimal[]]$price = @(1,1,1)
    [decimal[]]$service = @(0,0,0)
    [decimal[]]$quote = @(1,1,1)
    [decimal[]]$installed = @(0,0,0)
    [decimal[]]$priorMeanInstalled = @(0,0,0)
    [decimal]$recentTotal = (Get-Sum $recentProduct) + (Get-Sum $recentService)
    for ($year = 1; $year -le $case.Volume.Count; $year++) {
        [decimal[]]$products = @(0,0,0)
        [decimal[]]$services = @(0,0,0)
        [decimal]$fiscal2027Total = 0
        for ($region = 0; $region -lt 3; $region++) {
            if ($year -eq 1) {
                [decimal]$fiscal2026Product = $ytdProduct[$region] + $fourthQuarterSales * $recentProduct[$region] / $recentTotal
                [decimal]$fiscal2026Service = $ytdService[$region] + $fourthQuarterSales * $recentService[$region] / $recentTotal
                [decimal]$fiscal2027Product = $fiscal2026Product * (1 + $p1Volume[$region]) * (1 + $p1Content[$region]) * $inputSet.P1
                [decimal]$fiscal2027Service = $fiscal2026Service * (1 + $p1ServiceGrowth[$region])
                $fiscal2027Total += $fiscal2027Product + $fiscal2027Service
                [decimal]$stubWeight = $stubDays / $quarterDays
                [decimal]$includedFiscal27 = 1 - $stubWeight * $fiscal2027FourthQuarterWeight
                $unit[$region] = $fiscal2027Product * $includedFiscal27 + $fourthQuarterSales * $recentProduct[$region] / $recentTotal * $stubWeight
                $service[$region] = $fiscal2027Service * $includedFiscal27 + $fourthQuarterSales * $recentService[$region] / $recentTotal * $stubWeight
                $installed[$region] = $unit[$region] * 7.5
                $priorMeanInstalled[$region] = $installed[$region] - $unit[$region] / 3
            }
            else {
                [decimal]$mixRoom = (Get-Sum @(1, -([decimal]($year - 1) / $case.Volume.Count) ))
                [decimal]$geography = $regionalVolumeShift[$region] * $mixRoom
                [decimal]$volumeGrowth = $case.Volume[$year - 1]
                if ($year -gt 3) { $volumeGrowth *= $inputSet.Units }
                if ($case.LateCycle -contains $year) {
                    if ($year -eq $case.LateCycle[0]) { $volumeGrowth -= 0.20 }
                    else { $volumeGrowth += 0.094 }
                }
                [decimal]$anchor = 0
                if ($year -in @(4,5)) { $anchor = $case.AnchorEarly }
                if ($year -in @(6,7,8)) { $anchor = $case.AnchorLate }
                [decimal]$win = $case.Win[$year - 1] + $geography
                if ($case.Name -eq 'Open Procurement') { $win += $anchor }
                else { $volumeGrowth += $anchor }
                $quote[$region] *= 1 + $case.Price[$year - 1]
                $unit[$region] *= (1 + $volumeGrowth) * (1 + $win)
                [decimal]$contentFactor = $inputSet.HighDensityContent
                if ($case.Name -in @('Power Bottleneck','Compute Retrenchment')) { $contentFactor = 1 + ($contentFactor - 1) * 0.4 }
                $price[$region] *= (1 + $case.Content[$year - 1] * $contentFactor) * (1 + $case.Price[$year - 1])
                [decimal]$newInstalled = $installed[$region] * (1 - $case.Retire) + $unit[$region]
                [decimal]$newMean = ($installed[$region] + $newInstalled) / 2
                [decimal]$attach = ($case.ServiceAttach + $inputSet.Service) * $mixRoom
                $service[$region] *= ($newMean / $priorMeanInstalled[$region]) * (1 + 0.014 + $attach)
                $installed[$region] = $newInstalled
                $priorMeanInstalled[$region] = $newMean
            }
            $products[$region] = $unit[$region] * $price[$region]
            $services[$region] = $service[$region]
        }
        [pscustomobject]@{ Year=$year; Product=$products; Service=$services; Units=$unit.Clone(); Price=$price.Clone(); Quote=$quote.Clone()
            Revenue=(Get-Sum $products) + (Get-Sum $services); Fiscal2027=$fiscal2027Total }
    }
}

function Get-Value($id, $case, $inputSet, [decimal]$discount, [bool]$zeroBorrow, [bool]$holdRatios) {
    $opening = Get-Opening $inputSet
    [decimal]$debtShare = $opening.L
    if ($zeroBorrow) { $debtShare = 0 }
    [decimal]$terminalR = $discount
    if ($id -eq 'A') { $terminalR = $inputSet.ReturnA }
    [decimal]$g = $inputSet.Growth
    if ($g -ge $discount -or $g -gt $terminalR) { throw 'Invalid terminal growth or return.' }
    $path = @(Get-RevenuePath $case $inputSet)
    [decimal]$previousSales = 14.6496
    [decimal]$fixedOther = $opening.FixedOther
    [decimal]$priorWC = $opening.WC
    [decimal]$priorPPE = $opening.PPE
    [decimal]$priorIntang = $opening.Intang
    [decimal]$priorIC = $opening.IC0
    [decimal]$debt = $faceDebt
    [decimal]$equity = $priorIC - $debt
    [decimal]$factor = 1
    [decimal]$pv = 0
    $hold = $null
    $rows = foreach ($p in $path) {
        [int]$year = $p.Year
        [decimal]$sales = $p.Revenue
        [decimal]$fade = [decimal][Math]::Min([decimal]1, [decimal]($year - 1) / 8)
        [decimal]$competitiveFade = [decimal][Math]::Min([decimal]1, [decimal]($year - 1) / 6)
        [decimal]$maturePhase = [decimal][Math]::Max([decimal]0, [decimal]($year - ($path.Count - 4)) / 4)
        [decimal]$rampWeight = [Math]::Max([decimal]0, (4 - $year) / [decimal]3)
        [decimal]$cycleCost = 0
        [decimal]$cycleWC = 0
        if ($year -eq 3 -or ($case.LateCycle.Count -gt 0 -and $year -eq $case.LateCycle[0])) {
            $cycleCost = 0.018
            $cycleWC = 1
        }
        if ($year -eq 4 -or ($case.LateCycle.Count -gt 0 -and $year -eq $case.LateCycle[1])) {
            $cycleCost = 0.006
            $cycleWC = 0.40
        }
        [decimal]$capexRate = (0.043 * (1 - $fade) + $case.Capex * $fade) * $inputSet.Capex
        if ($capexRate -le 0 -or $case.Extra -le 0) { throw "Invalid spend assumption for $id." }
        [decimal]$capex = $sales * $capexRate
        if ($year -eq 1) {
            [decimal]$stubRevenue = $fourthQuarterSales * $stubDays / $quarterDays
            $capex = ($sales - $stubRevenue) * $capexRate + $quarterCapex * $stubDays / $quarterDays
        }
        [decimal]$capexPPE = $capex * 0.965
        [decimal]$dep = 0.115 * ($priorPPE + $capexPPE / 2)
        [decimal]$amort = [Math]::Min($priorIntang, [decimal]([Math]::Max([decimal](0.008 * $sales), [decimal](0.320 - 0.024 * ($year - 1)))))
        [decimal]$da = $dep + $amort
        [decimal]$interestRate = $inputSet.DebtCost
        if ($year -eq 1) { $interestRate = 0.1511625 / $faceDebt }
        [decimal]$interest = $debt * $interestRate

        [decimal]$productCost = 0
        [decimal]$fieldCost = 0
        [decimal]$salesCost = 0
        [decimal]$engineering = 0
        [decimal]$ITCost = 0
        [decimal]$adminCost = 0
        [decimal[]]$regionSales = @(0,0,0)
        [decimal[]]$regionEBIT = @(0,0,0)
        for ($region = 0; $region -lt 3; $region++) {
            [decimal]$observedSales = $ytdProduct[$region] + $ytdService[$region]
            [decimal]$observedCashProductCost = ($ytdCOGS[$region] - $ytdService[$region] * $serviceCOGS[$region] - $historicalDepreciationRate * $observedSales) / $ytdProduct[$region]
            [decimal]$localSales = $p.Product[$region] + $p.Service[$region]
            [decimal]$inputCostIndex = 1 + 0.60 * ($p.Quote[$region] - 1)
            [decimal]$costRate = $observedCashProductCost * $inputCostIndex / $p.Quote[$region] - 0.015 * $fade + $case.Competition * $competitiveFade + $cycleCost + $inputSet.RampCost * $rampWeight + $inputSet.Manufacturing * (0.15 + 0.85 * $fade)
            [decimal]$localProductCost = $p.Product[$region] * $costRate
            [decimal]$localFieldCost = $p.Service[$region] * ($serviceCOGS[$region] - 0.012 * $fade + 0.15 * $case.Competition * $competitiveFade + $cycleCost / 4)
            [decimal]$localSalesCost = $localSales * ($ytdSalesStaff[$region] / $observedSales - 0.004 * $fade)
            [decimal]$localEng = $localSales * ($ytdEngineering[$region] / $observedSales - 0.003 * $fade)
            [decimal]$localIT = $localSales * ($ytdIT[$region] / $observedSales - 0.003 * $fade)
            [decimal]$localAdmin = $localSales * ($ytdAdmin[$region] / $observedSales - $sbcRate - 0.002 * $fade)
            $regionSales[$region] = $localSales
            $regionEBIT[$region] = $localSales - $localProductCost - $localFieldCost - $localSalesCost - $localEng - $localIT - $localAdmin - $dep * $localSales / $sales
            $productCost += $localProductCost
            $fieldCost += $localFieldCost
            $salesCost += $localSalesCost
            $engineering += $localEng
            $ITCost += $localIT
            $adminCost += $localAdmin
        }
        [decimal]$corporate = $sales * (0.0185 - 0.003 * $fade + 0.0025 + 0.20 * $cycleCost)
        [decimal]$sbc = $sales * $sbcRate
        [decimal]$ebit = (Get-Sum $regionEBIT) - $corporate - $sbc - $amort
        if ($year -eq 1) {
            [decimal]$stubSales = $fourthQuarterSales * $stubDays / $quarterDays
            [decimal]$stubAdjustment = $stubSales * ($opening.QuarterEBIT / $fourthQuarterSales - $ebit / $sales)
            $ebit += $stubAdjustment
            $corporate -= $stubAdjustment
        }

        # Receivables, inventory, payables and advances are modeled separately.
        [decimal]$arRate = 0.302 - 0.025 * $fade + 0.012 * $cycleWC
        [decimal]$inventoryRate = 0.206 - 0.061 * $fade + 0.027 * $cycleWC
        [decimal]$apRate = 0.202 - 0.044 * $fade - 0.010 * $cycleWC
        [decimal]$advanceRate = (0.235 + $inputSet.EarlyAdvances) * (1 - $fade) + ($case.Advances + $inputSet.TerminalAdvances) * $fade - (0.056 - $inputSet.TroughAdvances) * $cycleWC
        [decimal]$operatingCashRate = 0.025
        [decimal]$otherWCRate = -0.022

        if ($holdRatios -and $year -gt $case.Hold) {
            $ebit = $sales * $hold.Margin
            $capex = $sales * $hold.Capex
            $capexPPE = $capex * 0.965
            $da = $sales * $hold.DA
            $amort = $sales * $hold.Amort
            $dep = $da - $amort
            $arRate = $hold.AR; $inventoryRate = $hold.Inv; $apRate = $hold.AP; $advanceRate = $hold.Advance
        }
        if ($year -eq $case.Hold) {
            $hold = @{Margin=$ebit / $sales; Capex=$capex / $sales; DA=$da / $sales; Amort=$amort / $sales
                AR=$arRate; Inv=$inventoryRate; AP=$apRate; Advance=$advanceRate}
        }
        [decimal]$ar = $sales * $arRate
        [decimal]$inventory = $sales * $inventoryRate
        [decimal]$ap = $sales * $apRate
        [decimal]$advance = $sales * $advanceRate
        [decimal]$operatingCash = $sales * $operatingCashRate
        [decimal]$otherWC = $sales * $otherWCRate
        [decimal]$wc = $ar + $inventory + $operatingCash + $otherWC - $ap - $advance
        [decimal]$changeWC = $wc - $priorWC
        [decimal]$taxRate = $inputSet.Tax
        [decimal]$taxBenefit = 0
        if ($year -eq 1) { $taxRate -= 0.010; $taxBenefit = 0.008 }
        if ($year -eq 2) { $taxRate -= 0.005; $taxBenefit = 0.004 }
        [decimal]$tax = [Math]::Max([decimal]0, ($ebit - $interest) * $taxRate - $taxBenefit)
        [decimal]$ni = $ebit - $interest - $tax

        # In the fade, install the net productive-asset investment implied by terminal R.
        [decimal]$matureWC = $wc * $g / (1 + $g)
        [decimal]$matureNetInvestment = ($g / $terminalR) * $ebit * (1 - $inputSet.Tax)
        [decimal]$matureOther = [Math]::Max([decimal]0, $matureNetInvestment - $capex + $da - $matureWC)
        [decimal]$other = $sales * $case.Extra * $inputSet.OtherReinvestment * (1 - $maturePhase) + $matureOther * $maturePhase
        [decimal]$netInvestment = $capex - $da + $changeWC + $other
        [decimal]$borrowing = $debtShare * $netInvestment
        if ($debt + $borrowing -lt 0) { $borrowing = -$debt }
        [decimal]$owner = $ni - $netInvestment + $borrowing
        $factor *= 1 + $discount
        $pv += $owner / $factor

        [decimal]$ppe = $priorPPE + $capexPPE - $dep
        [decimal]$intang = ($priorIntang - $amort) + ($capex - $capexPPE)
        $fixedOther += $other
        # The held-ratio stress renews amortizable capability from other growth spend.
        if ($holdRatios -and $intang -lt 0) {
            $fixedOther += $intang
            $intang = 0
        }
        if ($holdRatios -and $ppe -lt 0) {
            $fixedOther += $ppe
            $ppe = 0
        }
        [decimal]$ic = $wc + $ppe + $intang + $fixedOther
        $debt += $borrowing
        $equity += $ni - $owner
        if ([Math]::Abs($ic - $debt - $equity) -gt 0.0000001 -or [Math]::Abs($priorIC + $netInvestment - $ic) -gt 0.0000001) {
            throw "Unbalanced operating schedule for $id year $year."
        }
        if ($ppe -lt -0.0000001 -or $intang -lt -0.0000001) { throw "Negative fixed assets for $id year ${year}: PP&E $ppe, intangibles $intang." }

        [pscustomobject][ordered]@{
            ID=$id; P=$year; End=$valuationDate.AddYears($year).ToString('yyyy-MM-dd'); Amer=$regionSales[0]; APAC=$regionSales[1]; EMEA=$regionSales[2]; Sales=$sales
            SalesGrowth=$sales / $previousSales - 1; Prod=(Get-Sum $p.Product); Svc=(Get-Sum $p.Service); AmerUnits=$p.Units[0]; APACUnits=$p.Units[1]; EMEAUnits=$p.Units[2]
            AmerPrice=$p.Price[0]; APACPrice=$p.Price[1]; EMEAPrice=$p.Price[2]; Fiscal2027=$p.Fiscal2027
            AmerEBIT=$regionEBIT[0]; APACEBIT=$regionEBIT[1]; EMEAEBIT=$regionEBIT[2]; ProductCashCost=$productCost; FieldCost=$fieldCost
            Selling=$salesCost; Eng=$engineering; IT=$ITCost; Admin=$adminCost; Corporate=$corporate; SBC=$sbc
            Dep=$dep; Amort=$amort; EBIT=$ebit; Margin=$ebit / $sales; Interest=$interest; Tax=$tax; NI=$ni
            DA=$da; Capex=$capex; WCInvestment=$changeWC; Other=$other; NetInv=$netInvestment; Borrow=$borrowing; OCF=$owner; PV=$owner / $factor
            AR=$ar; Inventory=$inventory; AP=$ap; Advance=$advance; MinCash=$operatingCash; OtherWC=$otherWC; NWC=$wc
            PPE=$ppe; Intang=$intang; FixedOther=$fixedOther; IC=$ic; Debt=$debt; Equity=$equity; Imbalance=$ic-$debt-$equity
        }
        $previousSales = $sales
        $priorWC = $wc
        $priorPPE = $ppe
        $priorIntang = $intang
        $priorIC = $ic
    }

    $last = $rows[-1]
    [decimal]$termSales = $last.Sales * (1 + $g)
    [decimal]$termEBIT = $termSales * $last.Margin
    [decimal]$termNOPAT = $termEBIT * (1 - $inputSet.Tax)
    [decimal]$termInterest = $debt * $inputSet.DebtCost
    [decimal]$termNI = ($termEBIT - $termInterest) * (1 - $inputSet.Tax)
    [decimal]$termNetInv = ($g / $terminalR) * $termNOPAT
    [decimal]$termBorrow = $debtShare * $termNetInv
    [decimal]$termOCF = $termNI - $termNetInv + $termBorrow
    [decimal]$termPV = $termOCF / ($discount - $g) / $factor
    [decimal]$unfloored = ($pv + $termPV + $opening.Excess) / $shares
    return [pscustomobject][ordered]@{
        ID=$id; P=$case.P; Value=[Math]::Max([decimal]0,$unfloored); Unfloored=$unfloored; Opening=$opening; Rows=$rows
        Hold=$case.Hold; R=$terminalR; ReinvestmentRate=$g / $terminalR; P5=$rows[4].Sales; P10=$rows[9].Sales
        Horizon=$rows.Count; LastMargin=$last.Margin; LastGrowth=$last.SalesGrowth; PVCF=$pv; PVTerminal=$termPV
        TermSales=$termSales; TermEBIT=$termEBIT; TermNOPAT=$termNOPAT; TermInterest=$termInterest; TermNI=$termNI
        TermCapex=$last.Capex * (1 + $g); TermDA=$last.DA * (1 + $g); TermWC=$last.NWC * $g
        TermOther=$termNetInv - ($last.Capex - $last.DA) * (1 + $g) - $last.NWC * $g
        TermNIvest=$termNetInv; TermBorrow=$termBorrow; TermOCF=$termOCF
    }
}

function Get-Failure {
    $residual = (Get-Sum $failureAssets) - (Get-Sum $failureClaims)
    [decimal]$factor = 1
    for ($period = 1; $period -le 3; $period++) { $factor *= 1 + $baseDiscount }
    [decimal]$raw = $residual / $shares / $factor
    return [pscustomobject]@{ID='F'; P=$failureProbability; Value=[Math]::Max([decimal]0,$raw); Unfloored=$raw}
}

function Get-Weighted($inputSet) {
    [decimal]$total = 0
    foreach ($item in $outcomes.GetEnumerator()) {
        $v = Get-Value $item.Key $item.Value $inputSet $baseDiscount $false $false
        $total += $v.P * $v.Value
    }
    $f = Get-Failure
    return $total + $f.P * $f.Value
}

# Calibrate delivered volume to the research sizes. D uses awarded share, since its market matches B.
# Freeze the resulting offsets for the independent assumption tests.
$anchorInput = $assumptions.Clone()
$anchorInput.Units = [decimal]1
$anchorInput.P1 = [decimal]1
$anchorInput.HighDensityContent = [decimal]1
$anchorInput.Service = [decimal]0
$anchorResults = foreach ($item in $outcomes.GetEnumerator()) {
    $case = $item.Value
    if (-not $Reanchor) {
        $case.AnchorEarly = $sizeOffsets[$item.Key][0]
        $case.AnchorLate = $sizeOffsets[$item.Key][1]
        continue
    }
    $case.AnchorEarly = [decimal]0
    $case.AnchorLate = [decimal]0
    $first = @(Get-RevenuePath $case $anchorInput)
    foreach ($which in @('AnchorEarly','AnchorLate')) {
        $index = 4
        $target = $case.Size5
        if ($which -eq 'AnchorLate') { $index = 9; $target = $case.Size10 }
        [decimal]$low = -0.30
        [decimal]$high = 0.30
        for ($iteration = 0; $iteration -lt 22; $iteration++) {
            $case[$which] = ($low + $high) / 2
            $trial = @(Get-RevenuePath $case $anchorInput)
            if ($trial[$index].Revenue -lt $target) { $low = $case[$which] }
            else { $high = $case[$which] }
        }
        $case[$which] = ($low + $high) / 2
    }
    [pscustomobject]@{ID=$item.Key; DraftP5=$first[4].Revenue; DraftP10=$first[9].Revenue; Early=$case.AnchorEarly; Late=$case.AnchorLate}
}
$anchorResults | Format-Table -AutoSize

$results = foreach ($item in $outcomes.GetEnumerator()) {
    Get-Value $item.Key $item.Value $assumptions $baseDiscount $false $false
}
$failure = Get-Failure
[decimal]$probability = (Get-Sum $results.P) + $failure.P
if ($probability -ne 1) { throw 'Probabilities must sum to one.' }
if ($WriteSchedules -and $Overrides.Count -eq 0) {
    foreach ($result in $results) {
        $definition = $outcomes[$result.ID]
        if ([Math]::Abs($result.P5 / $definition.Size5 - 1) -gt 0.25 -or [Math]::Abs($result.P10 / $definition.Size10 - 1) -gt 0.25) {
            throw "Size anchor breached for $($result.ID)."
        }
    }
}
[decimal]$weighted = 0
foreach ($result in $results) { $weighted += $result.P * $result.Value }
$weighted += $failure.P * $failure.Value

$summary = $results | Select-Object ID,P,Value,Unfloored,P5,P10,Horizon,LastMargin,LastGrowth,R,ReinvestmentRate,PVCF,PVTerminal,TermSales,TermEBIT,TermNOPAT,TermInterest,TermNI,TermCapex,TermDA,TermWC,TermOther,TermNIvest,TermBorrow,TermOCF
$opening = Get-Opening $assumptions
"r=$baseDiscount; Treasury=$treasury; ERP=$erp; shares=$shares; g=$($assumptions.Growth); positive values are USD billions except shares and per-share."
$opening.GetEnumerator() | Sort-Object Name | Format-Table -AutoSize
$summary | Select-Object ID,P,Value,Unfloored,P5,P10,Horizon,LastMargin,LastGrowth | Format-Table -AutoSize
$failure | Format-List
"Probability-weighted value per share = $weighted"

if (-not $SkipSensitivities) {
$sensitivities = foreach ($item in $outcomes.GetEnumerator()) {
    $down = Get-Value $item.Key $item.Value $assumptions ($baseDiscount - 0.01) $false $false
    $up = Get-Value $item.Key $item.Value $assumptions ($baseDiscount + 0.01) $false $false
    $zero = Get-Value $item.Key $item.Value $assumptions $baseDiscount $true $false
    $hold = Get-Value $item.Key $item.Value $assumptions $baseDiscount $false $true
    [pscustomobject]@{ID=$item.Key; Minus100bp=$down.Value; Plus100bp=$up.Value; NoBorrow=$zero.Value; HoldRatios=$hold.Value; HoldPeriod=$hold.Hold}
}
$sensitivities += [pscustomobject]@{ID='F'; Minus100bp=$failure.Value; Plus100bp=$failure.Value; NoBorrow=$failure.Value; HoldRatios=$failure.Value; HoldPeriod=0}
$sensitivities | Format-Table -AutoSize
}

if (-not $SkipTests) {
    $tests = foreach ($test in $ranges.GetEnumerator()) {
        $lower = $assumptions.Clone()
        $upper = $assumptions.Clone()
        $lower[$test.Key] = [decimal]$test.Value[0]
        $upper[$test.Key] = [decimal]$test.Value[1]
        [decimal]$lowValue = Get-Weighted $lower
        [decimal]$highValue = Get-Weighted $upper
        [pscustomobject]@{Assumption=$test.Key; Base=$assumptions[$test.Key]; Low=$lower[$test.Key]; High=$upper[$test.Key]
            LowValue=$lowValue; HighValue=$highValue; Span=[Math]::Abs($highValue - $lowValue)}
    }
    $tests | Sort-Object Span -Descending | Format-Table -AutoSize
    if ($WriteSchedules) { $tests | Sort-Object Span -Descending | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-assumption-tests.csv') }
}
if ($WriteSchedules) {
    $results.Rows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-annual-schedules.csv')
    $summary | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
    if (-not $SkipSensitivities) { $sensitivities | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-sensitivities.csv') }
}



