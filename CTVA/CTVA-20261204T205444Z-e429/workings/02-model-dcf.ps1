param([switch]$WriteSchedules)
$ErrorActionPreference = 'Stop'

# USD millions except per share, rates, and dates. Monetary arithmetic is decimal.
$treasury = [decimal]'0.0508'
$erp = [decimal]'0.0462'
$r = $treasury + $erp
$shares = [decimal]668.523
$base = @{
    Growth = [decimal]0.024; Adoption = [decimal]1; Price = [decimal]0
    Productivity = [decimal]0.007; TerminalCost = [decimal]0
    Nwc = [decimal]0.49; CropCapex = [decimal]0.033
    Tax = [decimal]0.245; Pension = [decimal]789; Pfas = [decimal]1750
    SeedShare = [decimal]0.25; SustainingCash = [decimal]1200
    Dip = [decimal]0.13; Interest = [decimal]0.062; Enlist = [decimal]650
    BreakthroughReturn = [decimal]0.113; RecombinedReturn = [decimal]0.109
}
$bounds = [ordered]@{
    Growth = [decimal[]](0.018, 0.030); Adoption = [decimal[]](0.70, 1.40)
    Price = [decimal[]](-0.004, 0.006); Productivity = [decimal[]](0.003, 0.012)
    TerminalCost = [decimal[]](-0.017, 0.016); Nwc = [decimal[]](0.43, 0.555)
    CropCapex = [decimal[]](0.029, 0.040); Tax = [decimal[]](0.210, 0.295)
    Pension = [decimal[]](590, 870); Pfas = [decimal[]](650, 3600)
    SeedShare = [decimal[]](0.10, 0.50); SustainingCash = [decimal[]](850, 1525)
    Dip = [decimal[]](0.096, 0.17); Interest = [decimal[]](0.055, 0.078)
    Enlist = [decimal[]](400, 825); BreakthroughReturn = [decimal[]](0.101, 0.136)
    RecombinedReturn = [decimal[]](0.100, 0.133)
}
$openingSource = @{
    Cash = [decimal]1798; Securities = [decimal]1; AR = [decimal]4106
    Inv = [decimal]2661; AP = [decimal]2514; Deferred = [decimal]67
    PPE = [decimal]1729; Intangible = [decimal]978; Goodwill = [decimal]5152
    Prepays = [decimal]200; Debt = [decimal]1004; Preferred = [decimal]239
}
$fy26Sales = [decimal]7410
$ytd26Sales = [decimal]5357
$q4Ebitda = [decimal]169.5
$q4DA = [decimal]105
$q4Interest = [decimal]16
$q4Taxes = [decimal]16
$q4Capex = [decimal]65
$q4LegacyPension = [decimal]28
$dividendPerShare = [decimal]0.05
$dividendAccrual = $dividendPerShare * [decimal]667.323
$insurance = [decimal]39
$decTargets = [decimal[]](4300, 2550, 2600, 280)
$quarterElapsed = [decimal]65 / 92
$quarterStub = [decimal]27 / 92
$fy27Q4Share = [decimal]0.275
$cropFactors = [decimal[]](0, 1, 1, 0, 0.92, 0.96, 0.99, 1, 1, 1, 1)
$cohortMix = [decimal[]](0.42, 0.43, 0.08, 0.07)
$regionWeights = [decimal[]](0.36, 0.21, 0.31, 0.12)
$regionAreaChange = [decimal[]](0.002, 0.003, 0.012, 0.007)
$usesGrowth = [decimal[]](-0.006, 0.002, 0, 0)
$cohortCashUnitCost = [decimal[]](0.628, 0.485, 0.450, 0.470)
$phaseFade = [decimal[]](0, 0, 0, 0, 0, 0, 0, 0, 0.33, 0.67, 1)
$credit = [decimal[]](0, 16, 12, 8, 4, 0, 0, 0, 0, 0, 0)
$legacyCash = [decimal[]](0, 52, 52, 50, 46, 43, 42, 40, 38, 37, 35, 25, 25, 25, 25, 25, 16, 16, 16, 16, 16, 10, 10, 10, 10, 10)
$pensionFractions = [decimal[]](0, .08, .08, .08, .08, .08, .07, .07, .07, .07, .07, .05, .05, .05, .05, .05)
$stressWeights = [decimal[]](0, .02, .09, .20, .18, .14, .11, .09, .07, .06, .04)
$enlistLoss = [decimal[]](0, 0, 0, 1.10, 1.06, 1.00, .98, .96, .94, .92, .90)
$cases = [ordered]@{
 A = @{ Name='Portfolio Renewal'; P=[decimal]0.45; EarlyPrice=[decimal[]](-.009,.015,.014,.012); LatePrice=[decimal[]](.003,.019,.016,.016); EarlyAdopt=[decimal[]](-.008,.048,.075,.067); LateAdopt=[decimal[]](-.006,.024,.050,.034); CashCogs=.583; Selling=.162; RD=.063; License=38; Capital=0; Risk=0 }
 B = @{ Name='Platform Breakthrough'; P=[decimal]0.20; EarlyPrice=[decimal[]](-.009,.027,.025,.021); LatePrice=[decimal[]](.003,.027,.024,.022); EarlyAdopt=[decimal[]](-.008,.070,.110,.098); LateAdopt=[decimal[]](-.004,.052,.084,.066); CashCogs=.557; Selling=.156; RD=.071; License=77; Capital=.005; Risk=0 }
 C = @{ Name='Generic Substitution'; P=[decimal]0.15; EarlyPrice=[decimal[]](-.034,-.010,.005,.003); LatePrice=[decimal[]](-.010,.005,.012,.009); EarlyAdopt=[decimal[]](-.026,.018,.043,.026); LateAdopt=[decimal[]](-.016,.005,.035,.020); CashCogs=.628; Selling=.164; RD=.057; License=20; Capital=-.003; Risk=.025 }
 D = @{ Name='Legacy Encumbrance'; P=[decimal]0.10; EarlyPrice=[decimal[]](-.011,.013,.012,.010); LatePrice=[decimal[]](.003,.017,.015,.015); EarlyAdopt=[decimal[]](-.010,.033,.058,.049); LateAdopt=[decimal[]](-.008,.018,.040,.026); CashCogs=.590; Selling=.165; RD=.061; License=27; Capital=-.001; Risk=.025 }
 E = @{ Name='Court-Ordered Recombination'; P=[decimal]0.04; EarlyPrice=[decimal[]](-.009,.015,.014,.012); LatePrice=[decimal[]](.003,.019,.016,.016); EarlyAdopt=[decimal[]](-.008,.048,.075,.067); LateAdopt=[decimal[]](-.006,.024,.050,.034); CashCogs=.583; Selling=.162; RD=.063; License=38; Capital=0; Risk=0 }
 F = @{ Name='Creditor Restructuring'; P=[decimal]0.01 }
 G = @{ Name='Registration Loss'; P=[decimal]0.05; EarlyPrice=[decimal[]](-.009,.015,.014,.012); LatePrice=[decimal[]](.003,.019,.016,.016); EarlyAdopt=[decimal[]](-.008,.048,.075,.067); LateAdopt=[decimal[]](-.006,.024,.050,.034); CashCogs=.593; Selling=.165; RD=.064; License=45; Capital=0; Risk=.005 }
}
$seedRestoreYear = 4
$seedSales26 = [decimal]10200
$seedLicense26 = [decimal]408
$seedSupplyElimination = [decimal]60
$seedTax = [decimal]0.25
$seedDebtAtRestore = [decimal]4000
$seedInterest = [decimal]0.054
$seedAR = [decimal]3356
$seedInventory = [decimal]2817
$seedAP = [decimal]1910
$seedDeferred = [decimal]373
$seedPPE = [decimal]2454
$seedIntangible = [decimal]6867
$seedGoodwill = [decimal]5264
$seedOpeningOperatingCash = [decimal]650

function DebtInvestment([decimal]$Debt, [decimal]$Investment, [decimal]$Share) {
    $change = $Share * $Investment
    if (($Debt + $change) -lt 0) { return -$Debt }
    return $change
}

function Get-Opening($A) {
    $S = $openingSource
    $ar = $S.AR + ($decTargets[0] - $S.AR) * $quarterElapsed
    $inv = $S.Inv + ($decTargets[1] - $S.Inv) * $quarterElapsed
    $ap = $S.AP + ($decTargets[2] - $S.AP) * $quarterElapsed
    $defer = $S.Deferred + ($decTargets[3] - $S.Deferred) * $quarterElapsed
    $wcRelease = ($S.AR + $S.Inv - $S.AP - $S.Deferred) - ($ar + $inv - $ap - $defer)
    $stubCash = ($q4Ebitda - $q4Interest - $q4Taxes - $q4Capex - $q4LegacyPension) * $quarterElapsed
    $grossCash = $S.Cash + $wcRelease + $stubCash + $insurance - $dividendAccrual
    $fixed = $S.PPE + ($q4Capex - [decimal]66) * $quarterElapsed
    $intangible = $S.Intangible - [decimal]39 * $quarterElapsed
    $denom = $A.SustainingCash + $S.AR + $S.Inv - $S.AP - $S.Deferred + $S.PPE + $S.Intangible + $S.Goodwill + $S.Prepays
    return [pscustomobject]@{
        AR=$ar; Inv=$inv; AP=$ap; Deferred=$defer; WCRelease=$wcRelease
        Cash=$A.SustainingCash; CashBridge=$stubCash; GrossCash=$grossCash
        PPE=$fixed; Intangible=$intangible; Goodwill=$S.Goodwill; Prepays=$S.Prepays
        Debt=$S.Debt; Capital=$denom; L=($S.Debt / $denom)
        Excess=($grossCash + $S.Securities - $A.SustainingCash)
    }
}

function Get-CropRevenue($C, $A, $Id) {
    $qtr = $fy26Sales - $ytd26Sales
    $cohorts = [decimal[]]::new(4)
    $units = [decimal[]]::new(4)
    $prices = [decimal[]]::new(4)
    $regionalAreas = [decimal[]](1,1,1,1)
    $history = [System.Collections.Generic.List[object]]::new()
    for ($j=0; $j -lt 4; $j++) {
        $cohorts[$j] = $fy26Sales * $cohortMix[$j]
        $units[$j] = $cohorts[$j]
        $prices[$j] = 1
    }
    $priorUnshocked = $fy26Sales
    for ($t=1; $t -le 10; $t++) {
        $oldArea = [decimal]0
        $newArea = [decimal]0
        for ($j=0; $j -lt 4; $j++) {
            $oldArea += $regionWeights[$j] * $regionalAreas[$j]
            $regionalAreas[$j] *= (1 + $regionAreaChange[$j])
            $newArea += $regionWeights[$j] * $regionalAreas[$j]
        }
        $areaFactor = $newArea / $oldArea
        $gross = [decimal]0
        $portfolio = [decimal[]]::new(4)
        for ($j=0; $j -lt 4; $j++) {
            if ($t -le 5) {
                $priceGrowth = $C.EarlyPrice[$j]
                $adopt = $C.EarlyAdopt[$j]
            } else {
                $priceGrowth = $C.LatePrice[$j]
                $adopt = $C.LateAdopt[$j]
            }
            if ($t -eq 1 -and $Id -eq 'B') {
                $adopt = $cases.A.EarlyAdopt[$j]
                $priceGrowth = $cases.A.EarlyPrice[$j]
            }
            if ($j -gt 0 -and $t -gt 1) {
                $adopt *= $A.Adoption
                $priceGrowth += $A.Price
            }
            # Product mix converges toward market growth after commercial ramps mature.
            $fade = $phaseFade[$t] * [decimal]0.95
            $steadyPrice = [decimal]0.018
            $steadyAdoption = [decimal]0.003
            if ($Id -eq 'B') { $steadyAdoption = [decimal]0.010 }
            if ($Id -eq 'C' -and $j -eq 0) { $steadyPrice = [decimal]0.008 }
            $priceGrowth = $priceGrowth * (1 - $fade) + $steadyPrice * $fade
            $adopt = $adopt * (1 - $fade) + $steadyAdoption * $fade
            $units[$j] *= $areaFactor * (1 + $usesGrowth[$j]) * (1 + $adopt)
            $prices[$j] *= (1 + $priceGrowth)
            $portfolio[$j] = $units[$j] * $prices[$j]
            $gross += $portfolio[$j]
        }

        $salesFactor = $cropFactors[$t]
        $priceCycle = [decimal]1
        if ($t -eq 3) {
            $salesFactor = $priorUnshocked * (1 - $A.Dip) / $gross
            $priceCycle = [decimal]0.96
        }
        if ($t -eq 4) { $priceCycle = [decimal]0.975 }
        if ($t -eq 5) { $priceCycle = [decimal]0.99 }
        if ($t -eq 6) { $priceCycle = [decimal]0.997 }
        $channel = $salesFactor / $priceCycle
        $adjustment = [decimal]0
        if ($t -eq 1) { $adjustment = $quarterStub * ($qtr - $gross * $fy27Q4Share) }
        $loss = [decimal]0
        if ($Id -eq 'G') { $loss = $A.Enlist * $enlistLoss[$t] }
        $sales = $gross * $salesFactor + $adjustment - $loss
        $booked = [decimal[]]::new(4)
        $equivUnits = [decimal[]]::new(4)
        for ($j=0; $j -lt 4; $j++) {
            $booked[$j] = $portfolio[$j] * ($sales + $loss) / $gross
            if ($j -eq 1) { $booked[$j] -= $loss }
            $equivUnits[$j] = $booked[$j] / ($prices[$j] * $priceCycle)
        }
        $history.Add([pscustomobject]@{
            Sales=$sales; Cohorts=$booked; Units=$equivUnits; Area=$newArea
            Channel=$channel; CyclePrice=$priceCycle; FiscalFY=$gross; RegistrationLoss=$loss
        })
        if ($t -eq 1) { $priorUnshocked = $sales } else { $priorUnshocked = $gross }
    }
    return ,$history.ToArray()
}

function Get-SeedPath($A, [decimal]$lenderShare, [bool]$freeze) {
    $history = [System.Collections.Generic.List[object]]::new()
    $ppe = $seedPPE
    $intang = $seedIntangible
    $debt = $seedDebtAtRestore
    $wc = $seedOpeningOperatingCash + $seedAR + $seedInventory - $seedAP - $seedDeferred
    $book = $wc + $ppe + $intang + $seedGoodwill - $debt
    $seedMix = [decimal[]](.71,.19,.10)
    $yieldPrices = [decimal[]](1,1,1)
    $units = [decimal[]]::new(3)
    for ($j=0; $j -lt 3; $j++) { $units[$j] = ($seedSales26 - $seedLicense26) * $seedMix[$j] }
    $licenseArea = [decimal]1
    $licensePrice = [decimal]1
    $p7 = $null
    for ($t=1; $t -le 10; $t++) {
        $sales = [decimal]0
        for ($j=0; $j -lt 3; $j++) {
            $useGrowth = [decimal[]](.013,.012,.016)
            $price = [decimal[]](.023,.020,.017)
            if ($t -ge 8) { $price[$j] -= [decimal]0.007 }
            $units[$j] *= 1 + $useGrowth[$j]
            $yieldPrices[$j] *= 1 + $price[$j]
            $sales += $units[$j] * $yieldPrices[$j]
        }
        if ($t -le 7) { $licenseArea *= [decimal]'1.045' }
        else { $licenseArea *= [decimal]'1.02' }
        $licensePrice *= [decimal]'1.018'
        $licenseRevenue = $seedLicense26 * $licenseArea * $licensePrice
        $sales += $licenseRevenue
        if ($t -lt $seedRestoreYear) { $history.Add($null); continue }
        if ($t -eq 4 -or $t -eq 5) { $sales *= [decimal]0.98; $licenseRevenue *= [decimal]0.98 }
        $cashCogs = ($sales - $licenseRevenue) * [decimal]0.525 + $licenseRevenue * [decimal]'0.10'
        $selling = $sales * [decimal]0.131
        $rd = $sales * [decimal]0.084
        $sbc = $sales * [decimal]0.004
        $capex = $sales * [decimal]0.032
        $dep = $ppe * [decimal]0.127
        $amort = $intang * [decimal]0.081
        $other = $sales * [decimal]0.003
        $ar = $sales * [decimal]0.323
        $inv = $sales * [decimal]0.257
        $ap = $sales * [decimal]0.183
        $defer = $sales * [decimal]0.042
        $cash = $sales * [decimal]0.063
        if ($freeze -and $t -gt 7) {
            $capex = $sales * $p7.Capex / $p7.Sales
            $dep = $sales * $p7.Dep / $p7.Sales
            $amort = $sales * $p7.Amort / $p7.Sales
        }
        $newWc = $cash + $ar + $inv - $ap - $defer
        $wcDelta = $newWc - $wc
        $da = $dep + $amort
        $ebit = $sales - $cashCogs - $selling - $rd - $sbc - $da
        if ($freeze -and $t -gt 7) {
            $frozenEbit = $sales * $p7.Ebit / $p7.Sales
            $cashCogs += $ebit - $frozenEbit
            $ebit = $frozenEbit
        }
        $interest = $seedInterest * $debt
        $tax = ($ebit - $interest) * $seedTax
        $ni = $ebit - $interest - $tax
        $borrowing = DebtInvestment $debt ($capex - $da + $wcDelta + $other) $lenderShare
        $debt += $borrowing
        $ppe += $capex - $dep
        $intang += $other - $amort
        $wc = $newWc
        $asset = $cash + $ar + $inv + $ppe + $intang + $seedGoodwill
        $liab = $ap + $defer + $debt
        $ordinaryCash = $ni + $da - $capex - $wcDelta - $other + $borrowing
        $book += $ni - $ordinaryCash
        if ([Math]::Abs([decimal]($asset-$liab-$book)) -gt [decimal]'0.0000001') {
            throw "Seed operating balance sheet fails at period $t"
        }
        $line = [pscustomobject]@{
            Sales=$sales; LicenseSales=$licenseRevenue; COGS=($cashCogs + $dep); RD=$rd; Selling=$selling; SBC=$sbc
            Ebit=$ebit; Dep=$dep; Amort=$amort; DA=$da; Interest=$interest; Tax=$tax; NI=$ni
            Capex=$capex; WcDelta=$wcDelta; Other=$other; Borrow=$borrowing; Debt=$debt
            Cash=$cash; AR=$ar; Inv=$inv; AP=$ap; Deferred=$defer; PPE=$ppe; Intang=$intang
            Asset=$asset; Liab=$liab; BookEquity=$book; EquityCash=$ordinaryCash
        }
        if ($t -eq 7) { $p7 = $line }
        $history.Add($line)
    }
    return ,$history.ToArray()
}

function Get-Case([string]$Id, $A, [decimal]$Discount, [bool]$ZeroBorrow, [bool]$Freeze) {
    $C = $cases[$Id]
    $O = Get-Opening $A
    $L = $O.L
    if ($ZeroBorrow) { $L = [decimal]0 }
    $rows = [System.Collections.Generic.List[object]]::new()
    if ($Id -eq 'F') {
        $proceeds = $O.GrossCash + $O.AR * [decimal]0.65 + $O.Inv * [decimal]0.35 +
            $O.PPE * [decimal]0.45 + $O.Intangible * [decimal]0.25 + [decimal]200
        $claims = $O.AP + $O.Deferred + [decimal]900 + $O.Debt + $A.Pension +
            $openingSource.Preferred + [decimal]575 + [decimal]2500 + [decimal]300
        $unfloored = ($proceeds - $claims) / (1 + $Discount) / (1 + $Discount) / $shares
        return [pscustomobject]@{ Id=$Id; P=$C.P; Value=[Math]::Max($unfloored,[decimal]0); Raw=$unfloored; Proceeds=$proceeds; Claims=$claims; Rows=@() }
    }
    $rev = Get-CropRevenue $C $A $Id
    $seed = $null
    if ($Id -eq 'E') { $seed = Get-SeedPath $A $L $Freeze }
    $ppe=$O.PPE; $intang=$O.Intangible; $advance=$O.Prepays; $debt=$O.Debt
    $wc = $O.Cash + $O.AR + $O.Inv - $O.AP - $O.Deferred
    $discountDivisor = [decimal]1
    $pvFlows = [decimal]0
    $regularLiab = [decimal]0
    foreach ($pmt in $legacyCash) { $regularLiab += $pmt }
    if ($Id -eq 'D') { $regularLiab += $A.Pfas }
    $pensionLiab = $A.Pension
    $capitalEquity = $wc + $ppe + $intang + $advance + $O.Goodwill - $debt - $pensionLiab - $regularLiab - $openingSource.Preferred
    $costIndex = [decimal]1
    $fixedSite = [decimal]390
    $fixedSga = [decimal]285
    $priorSales = $fy26Sales
    $p7 = $null
    for ($t=1; $t -le 10; $t++) {
        $discountDivisor *= 1 + $Discount
        $line = $rev[$t-1]
        $sales = $line.Sales
        $fade = $phaseFade[$t]
        $cashVarCost = [decimal]0
        $costIndex *= 1 + [decimal]0.020 - $A.Productivity
        for ($j=0; $j -lt 4; $j++) { $cashVarCost += $line.Units[$j] * $cohortCashUnitCost[$j] * $costIndex }
        $fixedSite *= 1 + [decimal]0.024 - $A.Productivity
        $fixedSga *= [decimal]1.018
        $cashCogs = $cashVarCost + $fixedSite
        $mature = [decimal]$C.CashCogs + $A.TerminalCost
        $cashCogs = $cashCogs * (1 - $fade) + $sales * $mature * $fade
        $selling = ($sales * [decimal]0.122 + $fixedSga) * (1 - $fade) + $sales * [decimal]$C.Selling * $fade
        $rd = ($sales * [decimal]0.025 + [decimal]272 * (1 + [decimal]0.021 * $t)) * (1 - $fade) + $sales * [decimal]$C.RD * $fade
        $sbc = $sales * [decimal]0.005
        $capexRate = $A.CropCapex + [decimal]$C.Capital
        $capex = $sales * $capexRate
        if ($t -lt 5) { $capex = $capex * [decimal]0.76 + [decimal]55 }
        $dep = $ppe * [decimal]0.144
        $amort = $intang * [decimal]0.168
        $purchase = [decimal]$C.License * (1 + [decimal]0.02 * ($t - 1))
        $prepayUse = [decimal]0
        if ($t -ge 3 -and $t -le 7) { $prepayUse = $openingSource.Prepays / 5 }
        $release = [decimal]0
        if ($t -eq 3) { $release = [decimal]0.020 }
        $coreRatio = $A.Nwc + [decimal]$C.Risk - $release
        if ($t -le 4) { $coreRatio += [decimal]0.035 - [decimal]0.006 * ($t-1) }
        $arRatio = [decimal]0.543 - [decimal]0.012 * $fade + [decimal]$C.Risk
        $invRatio = [decimal]0.347 - [decimal]0.020 * $fade
        $defRatio = [decimal]0.032 + [decimal]0.005 * $fade
        $cash = $O.Cash * $sales / $fy26Sales

        if ($Freeze -and $t -gt 7) {
            $cashCogs = $sales * $p7.CashCogs / $p7.Sales
            $selling = $sales * $p7.Selling / $p7.Sales
            $rd = $sales * $p7.RD / $p7.Sales
            $capex = $sales * $p7.Capex / $p7.Sales
            $dep = $sales * $p7.Dep / $p7.Sales
            $amort = $sales * $p7.Amort / $p7.Sales
            $coreRatio = $p7.CoreRatio
            $arRatio = $p7.AR / $p7.Sales
            $invRatio = $p7.Inv / $p7.Sales
            $defRatio = $p7.Deferred / $p7.Sales
        }
        $ar = $sales * $arRatio
        $inventory = $sales * $invRatio
        $deferred = $sales * $defRatio
        $ap = $ar + $inventory - $deferred - $sales * $coreRatio
        $newWC = $cash + $ar + $inventory - $ap - $deferred
        $wcChange = $newWC - $wc
        $da = $dep + $amort
        $restructuring = [decimal]18 + $sales * [decimal]0.0014
        if ($Freeze -and $t -gt 7) { $restructuring = $sales * $p7.Restructuring / $p7.Sales }
        if ($t -eq 1) {
            $ordinaryEbit = $sales - $cashCogs - $selling - $rd - $sbc - $da - $restructuring
            $stubSales = ($fy26Sales - $ytd26Sales) * $quarterStub
            $stubEbit = ($q4Ebitda - $q4DA) * $quarterStub
            $cashCogs += $stubSales * $ordinaryEbit / $sales - $stubEbit
        }
        if ($Id -eq 'G' -and $t -eq 3) { $restructuring += 45 }
        $ebit = $sales - $cashCogs - $selling - $rd - $sbc - $da - $restructuring
        $interest = $debt * $A.Interest
        $incomeTax = ($ebit - $interest) * $A.Tax - $credit[$t]
        $preferredDividend = [decimal]9.9785
        $ni = $ebit - $interest - $incomeTax - $preferredDividend
        $other = $purchase - $prepayUse
        $netInv = $capex - $da + $wcChange + $other
        $newBorrow = DebtInvestment $debt $netInv $L
        $legacy = $legacyCash[$t]
        if ($Id -eq 'D') { $legacy += $A.Pfas * $stressWeights[$t] }
        $pensionGross = $A.Pension * $pensionFractions[$t]
        $pensionTaxShield = $pensionGross * $A.Tax
        $pensionNet = $pensionGross - $pensionTaxShield
        $operatingOwnerCash = $ni - $netInv + $newBorrow
        $ownerCash = $operatingOwnerCash - $legacy - $pensionNet
        $ppe += $capex - $dep
        $intang += $purchase - $amort
        $advance -= $prepayUse
        $debt += $newBorrow
        $pensionLiab -= $pensionGross
        $regularLiab -= $legacy
        $wc = $newWC
        $capitalEquity += $ni + $pensionTaxShield - $ownerCash
        $grossAssets = $cash + $ar + $inventory + $ppe + $intang + $advance + $O.Goodwill
        $grossLiabilities = $ap + $deferred + $debt + $pensionLiab + $regularLiab + $openingSource.Preferred
        $residual = $grossAssets - $grossLiabilities - $capitalEquity
        if ([Math]::Abs([decimal]$residual) -gt [decimal]0.0000001) { throw "Operating balance sheet fails: $Id $t $residual" }
        $s = $null
        $seedTotal = [decimal]0; $seedEbit = [decimal]0; $seedNi = [decimal]0; $seedOwner = [decimal]0
        $seedOwnership = [decimal]0
        $elimination = [decimal]0
        if ($Id -eq 'E' -and $t -ge $seedRestoreYear) {
            $s = $seed[$t-1]
            $seedOwnership = $A.SeedShare
            $seedTotal = $s.Sales
            $seedEbit = $s.Ebit
            $seedNi = $s.NI
            $seedOwner = $s.EquityCash * $seedOwnership
            $elimination = $seedSupplyElimination * $sales / $rev[$seedRestoreYear-1].Sales
        }
        $integrationCharge = [decimal]0
        if ($Id -eq 'E' -and $t -eq $seedRestoreYear) { $integrationCharge = [decimal]250 }
        $equityFlow = $ownerCash + $seedOwner - $integrationCharge
        $pvFlows += $equityFlow / $discountDivisor
        $row = [pscustomobject]@{
            Id=$Id; Year=$t; Sales=$sales; LegacySales=$line.Cohorts[0]; ProtectedSales=$line.Cohorts[1]
            BioSales=$line.Cohorts[2]; TreatSales=$line.Cohorts[3]
            SeedSales=$seedTotal; Intercompany=$elimination; TotalSales=($sales+$seedTotal-$elimination); SeedEbit=$seedEbit; Seed=$s
            Margin=(($ebit + $seedEbit) / ($sales + $seedTotal-$elimination)); Growth=($sales/$priorSales - 1)
            COGS=($cashCogs+$dep); Selling=$selling; RD=$rd; SBC=$sbc; Restructuring=$restructuring
            Ebit=$ebit; Interest=$interest; Tax=$incomeTax; NI=$ni; Common=($ni+$seedNi*$seedOwnership)
            Capex=$capex; Dep=$dep; Amort=$amort; DA=$da; WcDelta=$wcChange; Other=$other
            NetInvestment=$netInv; Borrow=$newBorrow; NormalCash=$operatingOwnerCash
            LegacyCash=$legacy; PensionCash=$pensionNet; RemedyCost=$integrationCharge
            OwnerCash=$equityFlow; PV=($equityFlow/$discountDivisor)
            CashCogs=$cashCogs; CoreRatio=$coreRatio; GeoArea=$line.Area; Channel=$line.Channel
            Debt=$debt; Cash=$cash; AR=$ar; Inv=$inventory; AP=$ap; Deferred=$deferred
            PPE=$ppe; Intang=$intang; Prepays=$advance; Goodwill=$O.Goodwill; NWC=$newWC
            Assets=$grossAssets; Liabs=$grossLiabilities; BookEquity=$capitalEquity
            PensionLiab=$pensionLiab; LegacyLiab=$regularLiab; BalanceError=$residual
        }
        $rows.Add($row)
        if ($t -eq 7) { $p7 = $row }
        $priorSales = $sales
    }
    $last = $rows[9]
    $g = $A.Growth
    $return = $Discount
    if ($Id -eq 'B') { $return = $A.BreakthroughReturn }
    if ($Id -eq 'E') { $return = $A.RecombinedReturn }
    $termEbit = $last.Ebit * (1 + $g)
    $termInt = $last.Debt * $A.Interest
    $termNopat = $termEbit * (1 - $A.Tax)
    $termNI = ($termEbit - $termInt) * (1 - $A.Tax) - [decimal]9.9785
    if ($Id -eq 'E') {
        $termNopat += $last.Seed.Ebit * (1 + $g) * (1 - $seedTax) * $A.SeedShare
        $termNI += ($last.Seed.Ebit * (1 + $g) - $last.Seed.Debt * $seedInterest) * (1 - $seedTax) * $A.SeedShare
    }
    $termInvestment = $g / $return * $termNopat
    $termBorrow = $L * $termInvestment
    $termFlow = $termNI - $termInvestment + $termBorrow
    $termVal = $termFlow / ($Discount - $g)
    $tail = [decimal]0
    $tailFactor = [decimal]1
    for ($t=11; $t -lt $legacyCash.Length; $t++) {
        $tailFactor *= 1 + $Discount
        $tailPayment = $legacyCash[$t]
        if ($t -lt $pensionFractions.Length) {
            $tailPayment += $pensionFractions[$t] * $A.Pension * (1 - $A.Tax)
        }
        $tail += $tailPayment / $tailFactor
    }
    $pvTerminal = ($termVal - $tail) / $discountDivisor
    $raw = ($pvFlows + $pvTerminal + $O.Excess) / $shares
    $value = [Math]::Max([decimal]$raw, [decimal]0)
    return [pscustomobject]@{
        Id=$Id; P=$C.P; Value=$value; Raw=$raw; TermReturn=$return; TermRate=($g/$return)
        TermNopat=$termNopat; TermNI=$termNI; TermInvest=$termInvestment; TermBorrow=$termBorrow
        TermFlow=$termFlow; TermValue=$termVal; Tail=$tail; PVYears=$pvFlows; PVTerm=$pvTerminal
        Excess=$O.Excess; Rows=$rows.ToArray()
    }
}

function Get-Model($A, [decimal]$Discount, [bool]$ZeroBorrow=$false, [bool]$Freeze=$false) {
    $results = [ordered]@{}
    $weighted = [decimal]0
    $pSum = [decimal]0
    foreach ($id in $cases.Keys) {
        $case = Get-Case $id $A $Discount $ZeroBorrow $Freeze
        $results[$id] = $case
        $weighted += $case.P * $case.Value
        $pSum += $case.P
    }
    if ($pSum -ne [decimal]1) { throw "Probabilities add to $pSum" }
    return [pscustomobject]@{ Weighted=$weighted; Cases=$results }
}

[decimal]$test = 100
for ($t=0; $t -lt 2; $t++) { $test *= [decimal]'1.10' }
if ($test -ne [decimal]121 -or $r -ne [decimal]'0.0970') { throw "Known decimal check failed: $test at $r." }

$opening = Get-Opening $base
$main = Get-Model $base $r
$lower = Get-Model $base ($r - [decimal]0.01)
$upper = Get-Model $base ($r + [decimal]0.01)
$noDebt = Get-Model $base $r $true
$noFade = Get-Model $base $r $false $true

'OPENING:'
$opening | ConvertTo-Json -Compress
'VALUATION:'
'Id,P,Value,Raw,PVYears,PVTerm,TermValue,Tail,TerminalNI,TerminalNOPAT,TerminalInvest,TerminalBorrow,TerminalFCFE,R,Reinvestment,Minus100,Plus100,NoBorrow,PreFade'
foreach ($id in $cases.Keys) {
    $m = $main.Cases[$id]
    if ($id -eq 'F') { "F,0.01,0,$($m.Raw),Proceeds=$($m.Proceeds),Claims=$($m.Claims),Sensitivities=0"; continue }
    '{0},{1},{2:F4},{3:F4},{4:F2},{5:F2},{6:F2},{7:F2},{8:F2},{9:F2},{10:F2},{11:F2},{12:F2},{13:F5},{14:F5},{15:F4},{16:F4},{17:F4},{18:F4}' -f $id,$m.P,$m.Value,$m.Raw,$m.PVYears,$m.PVTerm,$m.TermValue,$m.Tail,$m.TermNI,$m.TermNopat,$m.TermInvest,$m.TermBorrow,$m.TermFlow,$m.TermReturn,$m.TermRate,$lower.Cases[$id].Value,$upper.Cases[$id].Value,$noDebt.Cases[$id].Value,$noFade.Cases[$id].Value
}
'WEIGHTED: base={0:F5} minus100={1:F5} plus100={2:F5} noBorrow={3:F5} noFade={4:F5}' -f $main.Weighted,$lower.Weighted,$upper.Weighted,$noDebt.Weighted,$noFade.Weighted
'SIZE CHECKS:'
foreach ($id in $cases.Keys) {
    $m = $main.Cases[$id]
    if ($id -eq 'F') { continue }
    $p1=$m.Rows[0]; $p2=$m.Rows[1]; $p3=$m.Rows[2]; $p5=$m.Rows[4]; $p9=$m.Rows[8]; $p10=$m.Rows[9]
    '{0} P1={1:F0} P2={2:F0} P3={3:F0} P5={4:F0} P10={5:F0} P10 growth={6:P2} P10 EBIT={7:P2}' -f $id,$p1.TotalSales,$p2.TotalSales,$p3.TotalSales,$p5.TotalSales,$p10.TotalSales,($p10.TotalSales/$p9.TotalSales - 1),$p10.Margin
}

'ALL ONE-AT-A-TIME TESTS:'
$ranges = foreach ($key in $bounds.Keys) {
    $values = $bounds[$key]
    $lowInput = $base.Clone()
    $highInput = $base.Clone()
    $lowInput[$key] = $values[0]
    $highInput[$key] = $values[1]
    $lo = (Get-Model $lowInput $r).Weighted
    $hi = (Get-Model $highInput $r).Weighted
    [pscustomobject]@{ Name=$key; Low=$values[0]; High=$values[1]; LowValue=$lo; HighValue=$hi; Span=[Math]::Abs([decimal]($hi-$lo)) }
}
$ranges | Sort-Object Span -Descending | Format-Table -AutoSize | Out-String -Width 150

if ($WriteSchedules) {
    $lines = [System.Collections.Generic.List[string]]::new()
    $records = foreach ($id in $cases.Keys) {
        if ($id -eq 'F') { continue }
        foreach ($row in $main.Cases[$id].Rows) {
            $columns = [ordered]@{}
            foreach ($field in $row.PSObject.Properties) {
                if ($field.Name -ne 'Seed') { $columns[$field.Name] = $field.Value }
            }
            foreach ($column in 'LicenseSales','COGS','RD','Selling','SBC','Interest','Tax','NI','DA','Capex','WcDelta','Other','Borrow','Debt','Cash','AR','Inv','AP','Deferred','PPE','Intang','Asset','Liab','BookEquity','EquityCash') {
                $columns["Seed$column"] = $null
                if ($null -ne $row.Seed) { $columns["Seed$column"] = $row.Seed.$column }
            }
            [pscustomobject]$columns
        }
    }
    $records | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
    $ranges | Sort-Object Span -Descending | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-ranges.csv')

    foreach ($id in $cases.Keys) {
        if ($id -eq 'F') { continue }
        $m=$main.Cases[$id]
        $lines.Add("### $id - $($cases[$id].Name)")
        $lines.Add('')
        $lines.Add('| P | Crop | Seed | Revenue | EBIT | EBIT % | NI common | D&A | Capex | WC inv. | Other inv. | Net debt | Claims and remedy | Owner cash | PV |')
        $lines.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
        foreach ($z in $m.Rows) {
            $seedDa = $seedCapex = $seedWc = $seedOther = $seedBorrow = [decimal]0
            if ($null -ne $z.Seed) {
                $seedDa = $z.Seed.DA*$base.SeedShare; $seedCapex = $z.Seed.Capex*$base.SeedShare
                $seedWc = $z.Seed.WcDelta*$base.SeedShare; $seedOther = $z.Seed.Other*$base.SeedShare
                $seedBorrow = $z.Seed.Borrow*$base.SeedShare
            }
            $lines.Add(('| {0} | {1:N0} | {2:N0} | {3:N0} | {4:N0} | {5:P1} | {6:N0} | {7:N0} | {8:N0} | {9:N0} | {10:N0} | {11:N0} | {12:N0} | {13:N0} | {14:N0} |' -f $z.Year,($z.Sales-$z.Intercompany),$z.SeedSales,$z.TotalSales,($z.Ebit+$z.SeedEbit),$z.Margin,$z.Common,($z.DA+$seedDa),($z.Capex+$seedCapex),($z.WcDelta+$seedWc),($z.Other+$seedOther),($z.Borrow+$seedBorrow),($z.LegacyCash+$z.PensionCash+$z.RemedyCost),$z.OwnerCash,$z.PV))
        }
        $lines.Add('')
    }
    $lines | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md')
}

