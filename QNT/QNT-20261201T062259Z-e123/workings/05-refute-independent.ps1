param([switch]$Full)
$ErrorActionPreference = 'Stop'

# Historical source observations, USD millions. 424B4 F-7, F-9 to F-10 and 10-Q pp. 3-7.
$fy25 = [decimal[]]@(30.931,-199.295,-192.561,29.775,65.077,0,10,-160.273,165.421,2.900)
$nine25 = [decimal[]]@(23.908,-133.841,-139.442,22.442,61.021,0,0,-96.859,117.822,9.900)
$nine26 = [decimal[]]@(22.285,-764.992,-850.964,27.868,64.705,484.699,0,-229.912,519.433,111.815)
$fy24 = [decimal[]]@(22.979,-152.754,-144.071,32.225,13.982,0.363,0,-120.910,122.242,0.700)
$labels = @('Revenue','EBIT','Net income','DA','Capex','SBC','Cash license investment','CFO','R&D','Warrant loss')
$cashWC = @(@(-0.258,-0.098,-6.762,-5.431,1.155,0,11.746),@(1.769,0.424,-1.064,5.718,0.076,0,7.052),@(1.804,0.224,-20.836,4.864,-1.126,0,12.481),@(-3.773,-0.469,-9.306,-5.140,-0.002,-0.086,0.631))
$otherCFO = @(@(-1.161,0.585,5.773),@(0.926,0.084,4.330),@(-16.100,-0.253,4.330),@(-0.399,0,0))
$ipoComp = [decimal]431.651
$cashSep, $equitySep, $reserve = [decimal[]]@(1936.114,2919.836,100)
$financeLiabilities = [decimal[]]@(4.607,55.345,3.974)
$plant, $intangibles, $goodwill, $rou, $leaseObligation = [decimal[]]@(162.598,101.027,771.506,30.171,31.995)
$opCurrentAssets = [decimal[]]@(3.254,0.336,8.057,39.894,20.373,11.546)
$payables, $accruals, $otherOpLiabilities, $currentOpLease = [decimal[]]@(19.478,60.475,0.605,2.858)
$sixMonthOperatingUse, $sixMonthCapex, $sixMonthDA = [decimal[]]@(129.085,39.177,18.460)
$shareInputs = [decimal[]]@(45.555575,220.260482,-2.369528,0.189452,5.584728,0.122791)
$treasury, $erp, $debtRate = [decimal[]]@(0.0493,0.0462,0.09)
$usFraction, $usTaxRate, $ukTaxRate, $initialUKNOL = [decimal[]]@(0.75,0.24,0.25,200)
$usUse, $ukUse, $taxFloor = [decimal[]]@(0.80,0.50,0.35)
$guidance = [decimal[]]@(31,34)
$q4Budgets = [decimal[]]@(103,14.5,21,37,27,10,0.4)
$fy27Budgets = [decimal[]]@(425,64,93,141,118,44,1.6)
$fy27Revenue = [decimal[]]@(54.5,18,2.5)
$firstMargins = [decimal[]]@(0.42,0.30,0.68)
$firstWC, $leaseEndP1 = [decimal[]]@(0.15,5.773)
$reinforcePrice = [decimal]3.25
$pricePhase = [decimal[]]@(0,0,0.10,0.25,0.45,0.70,0.90,1,1)
$priorProtectedReturn = [decimal]0.14
# R1. Zero instructs the engine to use the run's discount rate on new capital.
$verifiedProtectedReturn = [decimal]0
$cadenceEBIT, $cadenceDebt, $cadenceEquity, $cadenceCash = [decimal[]]@(1492.042,2480.150,5474.181,3001.317)
$stage04 = [ordered]@{ R = 2.822; C = 0; U = 1.485; P = 3.269; F = 0 }
$stage04Weighted = [decimal]1.8195623811382272263192670737

# Previous-stage stated driver inputs. Neither prior valuation engine is called.
$scenarios = [ordered]@{
    R = @{
        Name = 'Research Supplier'; Probability = [decimal]0.45; Growth = [decimal]0.030
        Weigh5 = [decimal]120; Weigh10 = [decimal]200; OtherRatio = [decimal]0.010
        AccessUnits = @(41, 45, 50, 55, 61, 66, 70, 74, 77)
        AccessPrice = @(1.40, 1.42, 1.45, 1.47, 1.50, 1.52, 1.53, 1.54, 1.55)
        Systems = @(1, 1, 2, 2, 2, 2, 2, 2, 2)
        SystemPrice = @(16, 16, 16, 16, 17, 17, 18, 18, 18)
        SoftwareUnits = @(9, 13, 17, 22, 26, 29, 32, 35, 38)
        SoftwarePrice = @(0.45, 0.47, 0.50, 0.51, 0.52, 0.52, 0.53, 0.54, 0.55)
        AccessMargin = @(0.46, 0.48, 0.50, 0.52, 0.54, 0.55, 0.56, 0.55, 0.55)
        SystemMargin = @(0.30, 0.31, 0.32, 0.33, 0.35, 0.36, 0.37, 0.36, 0.35)
        SoftwareMargin = @(0.70, 0.71, 0.72, 0.73, 0.74, 0.75, 0.75, 0.75, 0.75)
        Research = @(245, 122, 72, 51, 48, 45, 43, 43, 43)
        Selling = @(37, 24, 17, 14, 14, 14, 14, 14, 14)
        Admin = @(44, 30, 23, 20, 19, 19, 19, 20, 20)
        SBC = @(90, 58, 37, 23, 18, 17, 17, 18, 18)
        Capex = @(85, 49, 25, 22, 22, 24, 26, 27, 28)
        DA = @(48, 44, 36, 30, 26, 24, 24, 25, 26)
        WCRatio = @(0.145, 0.140, 0.135, 0.130, 0.120, 0.115, 0.110, 0.115, 0.120)
    }
    C = @{
        Name = 'Competitive Utility'; Probability = [decimal]0.20; Growth = [decimal]0.030
        Weigh5 = [decimal]300; Weigh10 = [decimal]1200; OtherRatio = [decimal]0.010
        AccessUnits = @(52, 70, 94, 120, 151, 183, 215, 245, 254)
        AccessPrice = @(1.55, 1.62, 1.72, 1.80, 1.88, 1.97, 2.03, 2.06, 2.07)
        Systems = @(2, 3, 4, 5, 7, 8, 9, 10, 10)
        SystemPrice = @(18, 19, 20, 21, 22, 23, 24, 24, 24)
        SoftwareUnits = @(12, 20, 36, 51, 70, 90, 115, 140, 152)
        SoftwarePrice = @(0.55, 0.60, 0.65, 0.70, 0.73, 0.75, 0.77, 0.79, 0.80)
        AccessMargin = @(0.45, 0.48, 0.52, 0.56, 0.60, 0.63, 0.64, 0.62, 0.61)
        SystemMargin = @(0.29, 0.30, 0.33, 0.36, 0.40, 0.42, 0.42, 0.40, 0.38)
        SoftwareMargin = @(0.68, 0.70, 0.73, 0.75, 0.77, 0.79, 0.80, 0.79, 0.78)
        Research = @(500, 490, 430, 360, 310, 277, 254, 249, 249)
        Selling = @(80, 91, 93, 90, 89, 86, 85, 85, 84)
        Admin = @(105, 110, 105, 100, 96, 86, 80, 77, 76)
        SBC = @(148, 146, 131, 113, 102, 99, 96, 96, 95)
        Capex = @(147, 175, 194, 173, 145, 127, 110, 99, 94)
        DA = @(57, 79, 108, 127, 130, 120, 108, 95, 87)
        WCRatio = @(0.155, 0.165, 0.172, 0.171, 0.165, 0.158, 0.145, 0.148, 0.150)
    }
    U = @{
        Name = 'Protected Platform'; Probability = [decimal]0.15; Growth = [decimal]0.040
        Weigh5 = [decimal]600; Weigh10 = [decimal]4200; OtherRatio = [decimal]0.016
        AccessUnits = @(60, 92, 130, 167, 215, 263, 310, 367, 380)
        AccessPrice = @(1.60, 1.85, 2.20, 2.55, 2.90, 3.30, 3.65, 3.80, 3.85)
        Systems = @(2, 4, 5, 7, 10, 13, 16, 19, 19)
        SystemPrice = @(18, 21, 24, 27, 29, 31, 32, 33, 34)
        SoftwareUnits = @(18, 30, 48, 70, 105, 140, 185, 229, 240)
        SoftwarePrice = @(0.60, 0.70, 0.85, 1.00, 1.15, 1.30, 1.45, 1.60, 1.65)
        AccessMargin = @(0.49, 0.54, 0.59, 0.64, 0.68, 0.71, 0.72, 0.70, 0.68)
        SystemMargin = @(0.32, 0.36, 0.40, 0.44, 0.47, 0.49, 0.50, 0.48, 0.46)
        SoftwareMargin = @(0.72, 0.76, 0.80, 0.82, 0.83, 0.85, 0.86, 0.85, 0.83)
        Research = @(530, 580, 610, 600, 565, 515, 480, 500, 520)
        Selling = @(92, 122, 153, 179, 203, 213, 228, 240, 255)
        Admin = @(112, 138, 157, 171, 177, 177, 179, 190, 198)
        SBC = @(169, 192, 207, 215, 220, 223, 228, 231, 235)
        Capex = @(158, 208, 255, 292, 317, 342, 350, 335, 306)
        DA = @(58, 85, 112, 150, 184, 213, 226, 231, 225)
        WCRatio = @(0.160, 0.170, 0.180, 0.190, 0.190, 0.185, 0.170, 0.175, 0.180)
    }
    P = @{
        Name = 'Software Pivot'; Probability = [decimal]0.10; Growth = [decimal]0.025
        Weigh5 = [decimal]60; Weigh10 = [decimal]120; OtherRatio = [decimal]0.040
        AccessUnits = @(25, 20, 15, 14, 14, 15, 16, 16, 16)
        AccessPrice = @(1.30, 1.20, 1.00, 0.95, 0.93, 0.95, 0.95, 0.96, 0.97)
        Systems = @(1, 1, 0, 0, 0, 0, 0, 0, 0)
        SystemPrice = @(16, 16, 0, 0, 0, 0, 0, 0, 0)
        SoftwareUnits = @(11, 17, 29, 44, 60, 75, 86, 98, 101)
        SoftwarePrice = @(0.52, 0.54, 0.60, 0.66, 0.71, 0.75, 0.77, 0.80, 0.81)
        AccessMargin = @(0.42, 0.41, 0.44, 0.48, 0.51, 0.53, 0.55, 0.55, 0.55)
        SystemMargin = @(0.25, 0.25, 0, 0, 0, 0, 0, 0, 0)
        SoftwareMargin = @(0.66, 0.69, 0.71, 0.73, 0.75, 0.77, 0.78, 0.77, 0.76)
        Research = @(185, 78, 32, 28, 26, 25, 26, 27, 28)
        Selling = @(31, 21, 12, 11, 10, 11, 11, 12, 13)
        Admin = @(40, 28, 19, 16, 15, 15, 15, 16, 16)
        SBC = @(70, 37, 21, 13, 12, 12, 12, 13, 14)
        Capex = @(46, 24, 14, 9, 8, 8, 8, 8, 8)
        DA = @(41, 35, 28, 21, 16, 13, 12, 11, 10)
        WCRatio = @(0.140, 0.125, 0.110, 0.100, 0.090, 0.085, 0.080, 0.080, 0.080)
    }
}
$failure = @{ Name = 'Financial Failure'; Probability = [decimal]0.10; Year = 4
    Cash = [decimal]50; OtherProceeds = [decimal]30; FinancingClaims = [decimal]60
    OperatingClaimsAndCosts = [decimal]40 }

function Sum-Money([decimal[]]$Values) {
    $result = [decimal]0
    foreach ($value in $Values) { $result += $value }
    return $result
}

$testDiscount = [decimal]1
foreach ($year in 1..2) { $testDiscount /= [decimal]1.25 }
if (100 * $testDiscount -ne 64) { throw 'Discount factor check failed.' }
$ttm = [ordered]@{}
for ($i = 0; $i -lt $labels.Count; $i++) {
    $ttm[$labels[$i]] = $fy25[$i] + $nine26[$i] - $nine25[$i]
    Write-Output "TTM $($labels[$i]) = $($ttm[$labels[$i]])"
}
$ttmWCUse = (Sum-Money $cashWC[1]) - (Sum-Money $cashWC[0]) - (Sum-Money $cashWC[2])
$ttmBroadUse = $ttmWCUse + (Sum-Money $otherCFO[1]) - (Sum-Money $otherCFO[0]) - (Sum-Money $otherCFO[2])
$ttmNormalizedNI = $ttm['Net income'] + $ipoComp + $ttm['Warrant loss']
$ttmAfterInvestment = $ttm.CFO - $ttm.Capex - $ttm['Cash license investment']
Write-Output "TTM core and broad WC use=$ttmWCUse, $ttmBroadUse; normalized EBIT=$($ttm.EBIT + $ipoComp); NI=$ttmNormalizedNI; cash after investments=$ttmAfterInvestment"

$rate = $treasury + $erp
$diluted = Sum-Money $shareInputs
$openingDebt = Sum-Money $financeLiabilities
$operatingFixed = $reserve + $goodwill + $rou - $leaseObligation
$sepCore = (Sum-Money $opCurrentAssets) - ($payables + $accruals + $otherOpLiabilities - $currentOpLease - $financeLiabilities[0] - $financeLiabilities[2])
$sepCapital = $operatingFixed + $sepCore + $plant + $intangibles
if ($sepCapital -ne $equitySep + $openingDebt - ($cashSep - $reserve)) { throw 'September balance sheet did not reconcile.' }
$leverage = $openingDebt / $sepCapital
$elapsed = [decimal]2 / 3
$cashDraw = (-$nine26[7] - $sixMonthOperatingUse + $nine26[4] - $sixMonthCapex) * $elapsed
$valueCash = $cashSep - $cashDraw - $reserve
$datePlant = $plant + $intangibles + ($nine26[4] - $sixMonthCapex - $nine26[3] + $sixMonthDA) * $elapsed
$dateEquity = $operatingFixed + $sepCore + $datePlant - $openingDebt
$taxRate = $usFraction * $usTaxRate + (1 - $usFraction) * $ukTaxRate
$cadenceROIC = $cadenceEBIT * (1 - $taxRate) / ($cadenceEquity + $cadenceDebt - $cadenceCash)
Write-Output "r=$rate, share count=$diluted, excess cash=$valueCash, September invested capital=$sepCapital, leverage=$leverage."
Write-Output "September NWC=$sepCore, December net depreciable assets=$datePlant, December opening equity=$dateEquity, Cadence return=$cadenceROIC."

$q4Revenue = (($guidance[0] + $guidance[1]) / 2) - $nine26[0]
$decFraction = [decimal]1 / 3
$fyFraction = [decimal]11 / 12
$firstParts = @(($q4Revenue * $decFraction + $fy27Revenue[0] * $fyFraction),$fy27Revenue[1],($fy27Revenue[2] * $fyFraction))
$firstCosts = for ($i = 0; $i -lt $q4Budgets.Count; $i++) { $q4Budgets[$i] * $decFraction + $fy27Budgets[$i] * $fyFraction }
Write-Output "Q4 revenue midpoint=$q4Revenue; P1 revenue by stream=$($firstParts -join '/')."

function Tax-Ledger([decimal]$Profit,[decimal]$Bank,[decimal]$Rate,[decimal]$Limit) {
    if ($Profit -le 0) { return @{ Tax = [decimal]0; Balance = $Bank - $Profit } }
    $used = [math]::Min($Bank,$Profit * $Limit)
    return @{ Tax = ($Profit - $used) * $Rate; Balance = $Bank - $used }
}

function Get-FiniteTaxPV {
    param([decimal]$UsBase,[decimal]$UkBase,[decimal]$UsBank,[decimal]$UkBank,[decimal]$Growth,
        [decimal]$Discount,[decimal]$Factor)
    $pv = [decimal]0
    for ($year = 11; $year -le 210; $year++) {
        if (!(($UsBank -gt 0 -and $UsBase -gt 0) -or ($UkBank -gt 0 -and $UkBase -gt 0))) { return $pv }
        $Factor /= 1 + $Discount
        $us = Tax-Ledger $UsBase $UsBank $usTaxRate $usUse
        $uk = Tax-Ledger $UkBase $UkBank $ukTaxRate $ukUse
        $UsBank = $us.Balance
        $UkBank = $uk.Balance
        $before = [math]::Max([decimal]0,$UsBase) * $usTaxRate + [math]::Max([decimal]0,$UkBase) * $ukTaxRate
        $pv += ([math]::Max($before,$taxFloor) - [math]::Max(($us.Tax + $uk.Tax),$taxFloor)) * $Factor
        $UsBase *= 1 + $Growth
        $UkBase *= 1 + $Growth
    }
    throw 'Finite loss-shield runoff did not complete.'
}

function Calculate-Path {
    param([string]$Id,[decimal]$Discount,[decimal]$DebtShare,[decimal]$ProtectedReturn,[switch]$Freeze)
    $d = $scenarios[$Id]
    $flow = [System.Collections.Generic.List[object]]::new()
    $usBank = [decimal]0
    $ukBank = $initialUKNOL
    $debt = $openingDebt
    $equity = $dateEquity
    $assetBook = $datePlant
    $wc = $sepCore
    $pvFactor = [decimal]1
    $ownerPV = [decimal]0
    $cumulative = [decimal]0
    $peakFunding = [decimal]0
    $maxBalanceGap = [decimal]0
    foreach ($year in 1..10) {
        $k = $year - 2
        if ($year -eq 1) {
            $access,$systems,$software = $firstParts
            $accessMargin,$systemMargin,$softwareMargin = $firstMargins
            $research,$sales,$admin,$sbc,$capex,$da,$other = $firstCosts
            $wcRatio = $firstWC
            $extraWC = $leaseEndP1
        } else {
            $accessMargin = [decimal]$d.AccessMargin[$k]
            $unitPrice = [decimal]$d.AccessPrice[$k]
            if ($Id -eq 'U') {
                $directUnitCost = $unitPrice * (1 - $accessMargin)
                $unitPrice -= ([decimal]$d.AccessPrice[8] - $reinforcePrice) * $pricePhase[$k]
                $accessMargin = ($unitPrice - $directUnitCost) / $unitPrice
            }
            $access = $unitPrice * [decimal]$d.AccessUnits[$k]
            $systems = [decimal]$d.Systems[$k] * [decimal]$d.SystemPrice[$k]
            $software = [decimal]$d.SoftwareUnits[$k] * [decimal]$d.SoftwarePrice[$k]
            $systemMargin = [decimal]$d.SystemMargin[$k]
            $softwareMargin = [decimal]$d.SoftwareMargin[$k]
            $research = [decimal]$d.Research[$k]
            $sales = [decimal]$d.Selling[$k]
            $admin = [decimal]$d.Admin[$k]
            $sbc = [decimal]$d.SBC[$k]
            $capex = [decimal]$d.Capex[$k]
            $da = [decimal]$d.DA[$k]
            $wcRatio = [decimal]$d.WCRatio[$k]
            $extraWC = [decimal]0
            $other = ($access + $systems + $software) * $d.OtherRatio
        }
        $revenue = $access + $systems + $software
        $direct = $access * (1 - $accessMargin) + $systems * (1 - $systemMargin) + $software * (1 - $softwareMargin)
        $ebit = $revenue - $direct - ($research + $sales + $admin)
        if ($Freeze -and $year -ge 9) {
            $anchor = $flow[7]
            $scale = $revenue / $anchor.Revenue
            $ebit = $anchor.EBIT * $scale
            $capex = $anchor.Capex * $scale
            $da = $anchor.DA * $scale
            $wcRatio = $anchor.WCShare
        }
        $interest = $debt * $debtRate
        $us = Tax-Ledger ($ebit * $usFraction - $interest) $usBank $usTaxRate $usUse
        $uk = Tax-Ledger ($ebit * (1 - $usFraction)) $ukBank $ukTaxRate $ukUse
        $usBank = $us.Balance
        $ukBank = $uk.Balance
        $tax = [math]::Max($taxFloor,($us.Tax + $uk.Tax))
        $ni = $ebit - $interest - $tax

        $nextWC = $revenue * $wcRatio + $extraWC
        $wcUse = $nextWC - $wc
        $investment = $capex + $wcUse + $other - $da
        $borrowing = $DebtShare * $investment
        $cf = $ni + $da - $capex - $wcUse - $other + $borrowing
        $debt += $borrowing
        $assetBook += $capex + $other - $da
        $wc = $nextWC
        $equity += $ni - $cf
        $capital = $operatingFixed + $assetBook + $wc
        $gap = [math]::Abs($capital - ($debt + $equity))
        $maxBalanceGap = [math]::Max($maxBalanceGap,$gap)
        if ($gap -gt [decimal]0.000001 -or $assetBook -lt 0 -or $debt -lt 0) { throw "Balance sheet failed for $Id P$year." }

        $pvFactor /= 1 + $Discount
        $ownerPV += $cf * $pvFactor
        $cumulative += $cf
        $peakFunding = [math]::Max($peakFunding,-$cumulative)
        $flow.Add([pscustomobject]@{
            Year=$year; Revenue=$revenue; Access=$access; Systems=$systems; Software=$software; Gross=$revenue-$direct
            RnD=$research; Sales=$sales; Admin=$admin; SBC=$sbc; EBIT=$ebit; NI=$ni; Interest=$interest; Tax=$tax
            DA=$da; Capex=$capex; WC=$wc; WCShare=$wcRatio; WCUse=$wcUse; Other=$other; Investment=$investment
            Borrowing=$borrowing; OwnerCash=$cf; Assets=$assetBook; Capital=$capital; Debt=$debt; Equity=$equity
            DiscountFactor=$pvFactor
        })
    }
    $last = $flow[9]
    $growth = [decimal]$d.Growth
    $marginalReturn = $Discount
    if ($Id -eq 'U' -and $ProtectedReturn -gt 0) { $marginalReturn = $ProtectedReturn }
    $ebit11 = $last.EBIT * (1 + $growth)
    $nopat11 = $ebit11 * (1 - $taxRate)
    $interest11 = $debt * $debtRate
    $ni11 = $nopat11 - $interest11 * (1 - $usTaxRate)
    $inv11 = $nopat11 * $growth / $marginalReturn
    $borrow11 = $inv11 * $DebtShare
    $capex11 = $inv11 + ($last.DA - $last.Other) * (1 + $growth) - $last.WC * $growth
    $cf11 = $ni11 - $inv11 + $borrow11
    $tv = $cf11 / ($Discount - $growth)
    $taxPV = Get-FiniteTaxPV ($usFraction * $ebit11 - $interest11) ((1 - $usFraction) * $ebit11) $usBank $ukBank $growth $Discount $pvFactor
    $raw = ($ownerPV + $tv * $pvFactor + $taxPV + $valueCash) / $diluted
    return [pscustomobject]@{
        Rows=$flow; Year5=$flow[4].Revenue; Year10=$last.Revenue; Margin8=$flow[7].EBIT/$flow[7].Revenue
        Margin10=$last.EBIT/$last.Revenue; Growth10=$last.Revenue/$flow[8].Revenue-1; Growth=$growth
        Return=$marginalReturn; NOPAT11=$nopat11; NI11=$ni11; Reinvest11=$inv11; Capex11=$capex11
        Borrow11=$borrow11; CF11=$cf11; TV=$tv; PVTV=$tv*$pvFactor; PVExplicit=$ownerPV; PVTax=$taxPV
        USNOL=$usBank; UKNOL=$ukBank; Raw=$raw; Floored=[math]::Max([decimal]0,$raw); Peak=$peakFunding; Gap=$maxBalanceGap
    }
}

$failureProceeds = $failure.Cash + $failure.OtherProceeds - $failure.FinancingClaims - $failure.OperatingClaimsAndCosts
$distressPV = $failureProceeds / $diluted
foreach ($year in 1..$failure.Year) { $distressPV /= (1 + $rate) }
$failureEquity = [math]::Max([decimal]0,$distressPV)
$probability = $failure.Probability
$before = $failure.Probability * $failureEquity
$after = $before
foreach ($id in $scenarios.Keys) {
    $p = $scenarios[$id].Probability
    $probability += $p
    $original = Calculate-Path $id $rate $leverage $priorProtectedReturn
    if ([math]::Abs($original.Floored - [decimal]$stage04[$id]) -gt [decimal]0.0005) { throw "Did not reproduce stage 04 outcome $id." }
    $current = Calculate-Path $id $rate $leverage $verifiedProtectedReturn
    $low = Calculate-Path $id ($rate - [decimal]0.01) $leverage $verifiedProtectedReturn
    $high = Calculate-Path $id ($rate + [decimal]0.01) $leverage $verifiedProtectedReturn
    $noDebt = Calculate-Path $id $rate 0 $verifiedProtectedReturn
    $frozen = Calculate-Path $id $rate $leverage $verifiedProtectedReturn -Freeze
    $before += $original.Floored * $p
    $after += $current.Floored * $p
    Write-Output ''
    Write-Output "$id probability=$p; original and corrected=$($original.Floored), $($current.Floored); raw=$($current.Raw); weighted delta=$(($current.Floored-$original.Floored)*$p)"
    Write-Output ('P5/P10 revenue {0:N3}/{1:N3} gaps {2:P2}/{3:P2}; P8/P10 EBIT margins {4:P2}/{5:P2}; P10 growth {6:P2}' -f $current.Year5,$current.Year10,($current.Year5/$scenarios[$id].Weigh5-1),($current.Year10/$scenarios[$id].Weigh10-1),$current.Margin8,$current.Margin10,$current.Growth10)
    Write-Output ('P11 g/R {0:P2}/{1:P2}; NOPAT {2:N3}, NI {3:N3}, invest {4:N3}, capex {5:N3}, borrow {6:N3}, owner cash {7:N3}' -f $current.Growth,$current.Return,$current.NOPAT11,$current.NI11,$current.Reinvest11,$current.Capex11,$current.Borrow11,$current.CF11)
    Write-Output ('Explicit PV {0:N3}, terminal {1:N3}, terminal PV {2:N3}, finite tax PV {3:N3}; NOLs US/UK {4:N3}/{5:N3}; peak funding {6:N3}; BS max gap {7}' -f $current.PVExplicit,$current.TV,$current.PVTV,$current.PVTax,$current.USNOL,$current.UKNOL,$current.Peak,$current.Gap)
    Write-Output ('Sensitivity raw {0:N3}/{1:N3}/{2:N3}/{3:N3}; floored {4:N3}/{5:N3}/{6:N3}/{7:N3}' -f $low.Raw,$high.Raw,$noDebt.Raw,$frozen.Raw,$low.Floored,$high.Floored,$noDebt.Floored,$frozen.Floored)
    Write-Output ('Annual owner cash P1-P10 USDm ' + (($current.Rows | ForEach-Object { '{0:F3}' -f $_.OwnerCash }) -join ' | '))
    Write-Output ('Weighted contribution {0:F6}; raw without loss-shield PV {1:F6}; owner cash need beyond excess cash {2:F3}' -f ($p * $current.Floored),($current.Raw - $current.PVTax / $diluted),[math]::Max([decimal]0,($current.Peak-$valueCash)))
    $p9 = $current.Rows[8]
    $p10 = $current.Rows[9]
    Write-Output ('P10 P&L and capital revenue/gross/R&D/sales/admin/SBC/EBIT/capex/DA/NWC {0:N3}/{1:N3}/{2:N3}/{3:N3}/{4:N3}/{5:N3}/{6:N3}/{7:N3}/{8:N3}/{9:N3}; incremental gross and EBIT margins {10:P2}/{11:P2}' -f $p10.Revenue,$p10.Gross,$p10.RnD,$p10.Sales,$p10.Admin,$p10.SBC,$p10.EBIT,$p10.Capex,$p10.DA,$p10.WC,(($p10.Gross-$p9.Gross)/($p10.Revenue-$p9.Revenue)),(($p10.EBIT-$p9.EBIT)/($p10.Revenue-$p9.Revenue)))
    if ($Full) { $current.Rows | ConvertTo-Csv -NoTypeInformation }
    elseif ($id -eq 'R') { $current.Rows[0] | ConvertTo-Csv -NoTypeInformation }
}
if ($probability -ne 1 -or [math]::Abs($before - $stage04Weighted) -gt [decimal]0.00000001) { throw 'Probability or weighted control failed.' }
Write-Output "F probability=$($failure.Probability); nominal recovery=$failureProceeds, before floor=$distressPV, floor=$failureEquity."
Write-Output "Probability sum=$probability, before weighted=$before, after weighted=$after, change=$($after-$before)."


