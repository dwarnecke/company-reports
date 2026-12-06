param([switch]$SummariesOnly)

# USD millions, millions of shares, kilotonnes, and USD thousands per tonne.
$treasury = [decimal]0.0493
$premium = [decimal]0.0441
$g = [decimal]0.02
$moatReturn = [decimal]0.11
$shares = [decimal]173.1
$exarShare = [decimal]0.448
$buildCashShare = [decimal]0.49
$ppgShare = [decimal]0.33 * [decimal]0.80
$parentMinimumCash = [decimal]35
$exarMinimumCash = [decimal]30
$parentSepCash = [decimal]312.332
$repurchase = [decimal]198.400
$repurchaseInterest = [decimal]0.943
$exarReceipt = [decimal]13.692
$oldNotes = [decimal]258.750
$oldNotesRemaining = [decimal]58.750
$oldCoupon = [decimal]0.0175
$parentNote = [decimal]180
$parentCoupon = [decimal]0.04
$parentRefiCoupon = [decimal]0.08
$exarDebtGross = [decimal]357.570
$repoPrincipal = [decimal]112.5
$repoCollateral = [decimal]111.6
$exarSepNonCurrentAssets = [decimal]1374.536
$exarSepOtherCurrentAssets = [decimal]398.514
$exarSepOtherCurrentLiabilities = [decimal]59.505
$exarSepOtherLongLiabilities = [decimal]175.002
$parentLongAssets = [decimal]0.670 + [decimal]1.400
$parentCurrentAssets = [decimal]57.461 + [decimal]0.748
$parentCurrentLiabilities = [decimal]60.002 + [decimal]6.196
$parentLongLiabilities = [decimal]0.247
$ppgLegacyAssets = [decimal]532.049 - [decimal]0.944 - [decimal]50.988
$exarNoteSep = [decimal]845.291
$larNoteSep = [decimal]295.995
$jemseNote = [decimal]8.674
$exarCapitalCredit = [decimal]0 # Unverified timing and 2026 carrying split, excluded.
$exarDebtRate = [decimal]0.07
$ppgDebtRate = [decimal]0.08
$legacyLoanRate = [decimal]0.086
$dividendWithholding = [decimal]0.07
$rigiWithholding = [decimal]0.035
$stage1Tax = [decimal]0.35
$expansionTax = [decimal]0.25
$exarExtraFacility = [decimal]134
$ppgDebtShare = [decimal]0.30
$ppgDebtFacility = [decimal]330
$ppgLenderTermStart = 8
$ppgAmortization = [decimal]0.10
$partnerConcession = [decimal]0.18
$distressGoingConcernCostCut = [decimal]10
$partnerOverheadCut = [decimal]3
$legacyResidualRealization = [decimal]0.65
$noNewBorrowing = 'NoBorrow'
$ratioFreeze = 'Freeze'

$q4Production = [decimal]9.50
$knownNineMonthProduction = [decimal]28.49
$decemberPrice = [decimal]13000 / 1000
$januaryToNovemberPrice = [decimal]13800 / 1000
$januaryToNovemberTonnes = [decimal]35.9
$decemberC2 = [decimal]6.85
$januaryToNovemberC2 = [decimal]6.95
$decemberTonnes = $q4Production / 3
$firstTonnes = $decemberTonnes + $januaryToNovemberTonnes
$firstPrice = ($decemberTonnes * $decemberPrice + $januaryToNovemberTonnes * $januaryToNovemberPrice) / $firstTonnes
$firstC2 = ($decemberTonnes * $decemberC2 + $januaryToNovemberTonnes * $januaryToNovemberC2) / $firstTonnes
$prices = [decimal[]]@($firstPrice,14,14.7,15.2,15.45,15.5,15.5,15.6,15.912,16.23024)
$baseTonnes = [decimal[]]@($firstTonnes,39.5,40,40,40,40,40,40,40,40)
$impairedTonnes = [decimal[]]@($firstTonnes,34,31,31,32,32,32,32,32,32)
$baseC2 = [decimal[]]@($firstC2,7.00,7.03,7.08,7.13,7.27,7.42,7.60,7.752,7.90704)
$impairExtraC2 = [decimal[]]@(0,0.5,0.8,0.9,0.8,0.76,0.70,0.70,0.714,0.72828)
$stage2Tonnes = [decimal[]]@(0,3,9,16,30,40,44,45,45,45)
$stage2C2 = [decimal[]]@(0,8.6,7.8,7.3,6.85,6.65,6.72,6.9,7.038,7.17876)
$ppgTonnes = [decimal[]]@(0,0,0,0,0,15,34,45,49,49)
$ppgC2 = [decimal[]]@(0,0,0,0,0,8.9,7.5,7.1,7.242,7.38684)
$baseDA = [decimal[]]@(61,57,53,49,47,45,44,43,42,42.84)
$baseCapex = [decimal[]]@(26,28,27,28,29,30,33,36,42,0)
$stage2BuildCapex = [decimal[]]@(60,150,185,255,265,100,0,0,0,0)
$stage2SustainingPerKt = [decimal]0.60
$stage2DAPerKt = [decimal]0.75
$ppgBuildCapex = [decimal[]]@(5,75,250,375,300,95,0,0,0,0)
$ppgDAPerKt = [decimal]0.70
$ppgSustainingPerKt = [decimal]0.41
$ppgPreRevenueWorkingCapital = [decimal[]]@(0,0,0,10,25,0,0,0,0,0)
$smallWorks = [decimal[]]@(8,7,0,0,0,0,0,0,0,0)
$impairCapex = [decimal[]]@(0,12,15,12,9,6,6,5,5,0)
$baseWorkFixed = [decimal]180
$baseWorkVariable = [decimal[]]@(0.25,0.25,0.25,0.25,0.25,0.25,0.245,0.24,0.235,0.235)
$growthWorkVariable = [decimal]0.24
$parentSBC = [decimal]14
$parentCashOverhead = [decimal]22.7
$parentDA = [decimal]0.30
$discontinuedPpgStudySpend = [decimal]1.5
$exarStage2EarlyOpex = [decimal[]]@(3,4,3,2,1,0,0,0,0,0)
$larDatedClaims = [decimal[]]@(0,0,1.557,31.426,31.597,41.261,52.814,44.218,93.122,0)
$earlyLoanSweep = [decimal]0.30

$probabilities = [ordered]@{A=[decimal]0.35; B=[decimal]0.35; C=[decimal]0.15; D=[decimal]0.05; E=[decimal]0.05; F=[decimal]0.05}
$distressCash = [decimal]75
$distressLoanRecovery = [decimal]0.15
$distressExarBasis = [decimal]144.428
$distressExarRecovery = [decimal]0.12
$distressPpgRecovery = [decimal]0.10
$distressGuarantee = [decimal]55
$distressCosts = [decimal]12

# Audited and interim ROIC evidence. These project book capital proxies exclude cash.
$historicExarEbit = [decimal[]]@(-2.055,1.532,296.025)
$historicExarOpCapital = [decimal[]]@(1619.312,1601.608,1538.543)
$historicalParentTrailingOperatingCost = [decimal]39.466
$sqmEbit = [decimal]1063.060
$sqmTax = [decimal]0.27
$sqmEquity = [decimal[]]@(5198.067,8053.879)
$sqmNetFinancialDebt = [decimal[]]@(2303.673,1944.677)
$exarYtdTaxExpense = [decimal]83.219
$exarYtdNetIncome = [decimal]113.061

function Get-Factor([decimal]$rate, [int]$period) {
    $factor = [decimal]1
    for ($n = 0; $n -lt $period; $n++) { $factor *= 1 + $rate }
    return $factor
}

if ((Get-Factor ([decimal]0.10) 2) -ne [decimal]1.21 -or ([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3) {
    throw 'Decimal calculation check failed.'
}

$r = $treasury + $premium
$parentLatestCash = $parentSepCash - $repurchase - $repurchaseInterest + $exarReceipt
$reservedOldCoupon = $oldNotesRemaining * $oldCoupon / 2
$excess = $parentLatestCash - $parentMinimumCash - $oldNotesRemaining - $reservedOldCoupon
$parentOpeningWc = $parentCurrentAssets - $parentCurrentLiabilities
$exarOpeningWc = $exarSepOtherCurrentAssets - $exarSepOtherCurrentLiabilities + $repoCollateral - $repoPrincipal
$exarOpeningDebt = $exarDebtGross - $repoPrincipal
$openingLongAssets = $parentLongAssets + $exarShare * $exarSepNonCurrentAssets + $ppgLegacyAssets
$operatingCash = $parentMinimumCash + $exarShare * $exarMinimumCash
$fixedOperatingLiabilities = $parentLongLiabilities + $exarShare * $exarSepOtherLongLiabilities
$openingOperatingCapital = $openingLongAssets + $parentOpeningWc + $exarShare * $exarOpeningWc + $operatingCash - $fixedOperatingLiabilities
$latestFinancingDebt = $oldNotes + $parentNote + $exarShare * $exarOpeningDebt
$L = $latestFinancingDebt / $openingOperatingCapital
$larOpeningNote = $larNoteSep - $exarReceipt
$legacyOwnership = $larNoteSep / $exarNoteSep
$exarOpeningLegacyLoan = $larOpeningNote / $legacyOwnership
$legacyNetOwnership = $legacyOwnership - $exarShare

function Invoke-Outcome([string]$Id, [decimal]$Rate, [string]$Test) {
    $build = $Id -in 'B','C'
    $salta = $Id -eq 'C'
    $impair = $Id -eq 'D'
    $partner = $Id -eq 'E'
    $return = $Rate
    if (!$impair) { $return = $moatReturn }
    $marginalLeverage = $L
    if ($Test -eq $noNewBorrowing) { $marginalLeverage = [decimal]0 }
    $previousExarWc = $exarOpeningWc
    $previousPpgWc = [decimal]0
    $exarDebt = $exarOpeningDebt
    $ppgDebt = [decimal]0
    $exarLegacy = $exarOpeningLegacyLoan
    $jemse = $jemseNote
    $legacyDue = [decimal]0
    $buildFundingAsset = [decimal]0
    $longAssets = $openingLongAssets
    $previousRevenue = [decimal]0
    $equity = $openingOperatingCapital + $exarLegacy * $legacyNetOwnership + $jemse - $parentNote - $exarShare * $exarDebt
    $pvExplicit = [decimal]0
    $rows = @()
    for ($i = 0; $i -lt 10; $i++) {
        $p = $i + 1
        $inflation = Get-Factor $g $i
        $v1 = $baseTonnes[$i]
        $cost1 = $baseC2[$i]
        $baseExtra = $smallWorks[$i]
        if ($build) { $baseExtra = [decimal]0 }
        if ($impair) {
            $v1 = $impairedTonnes[$i]
            $cost1 += $impairExtraC2[$i]
            $baseExtra = $impairCapex[$i]
        }
        $d1 = $baseDA[$i] * $v1 / $baseTonnes[$i]
        $c1 = $baseCapex[$i] + $baseExtra
        $v2 = [decimal]0; $d2 = [decimal]0; $c2 = [decimal]0; $e2 = [decimal]0; $cost2 = [decimal]0
        if ($build) {
            $v2 = $stage2Tonnes[$i]
            $d2 = $v2 * $stage2DAPerKt * $inflation
            $c2 = $stage2BuildCapex[$i] + $v2 * $stage2SustainingPerKt * $inflation
            $cost2 = $v2 * $stage2C2[$i] + $exarStage2EarlyOpex[$i]
            $e2 = $v2 * $prices[$i] - $cost2 - $d2
        }
        $v3 = [decimal]0; $d3 = [decimal]0; $c3 = [decimal]0; $w3 = [decimal]0; $e3 = [decimal]0; $cost3 = [decimal]0
        if ($salta) {
            $v3 = $ppgTonnes[$i]
            $d3 = $v3 * $ppgDAPerKt * $inflation
            $c3 = $ppgBuildCapex[$i] + $v3 * $ppgSustainingPerKt * $inflation
            $w3 = $v3 * $prices[$i] * $growthWorkVariable + $ppgPreRevenueWorkingCapital[$i]
            $cost3 = $v3 * $ppgC2[$i]
            $e3 = $v3 * $prices[$i] - $cost3 - $d3
        }
        $rev1 = $v1 * $prices[$i]; $rev2 = $v2 * $prices[$i]; $rev3 = $v3 * $prices[$i]
        $revenue = $exarShare * ($rev1 + $rev2) + $ppgShare * $rev3
        $e1 = $rev1 - $v1 * $cost1 - $d1
        $sbc = $parentSBC * $inflation
        $parentDep = $parentDA * $inflation
        $corp = ($parentCashOverhead + $parentDA) * $inflation + $sbc
        if (!$salta) { $corp += $discontinuedPpgStudySpend * $inflation }
        if ($impair -and $p -ge 3) { $corp -= $distressGoingConcernCostCut * $inflation }
        if ($partner -and $p -ge 3) { $corp -= $partnerOverheadCut * $inflation }
        $wExar = $baseWorkFixed * $inflation + $rev1 * $baseWorkVariable[$i] + $rev2 * $growthWorkVariable
        $dwExar = $wExar - $previousExarWc
        $dwPpg = $w3 - $previousPpgWc
        $operatingIncome = $exarShare * ($e1 + $e2) + $ppgShare * $e3 - $corp
        $da = $exarShare * ($d1+$d2) + $ppgShare * $d3 + $parentDep
        $wc = $exarShare * $wExar + $ppgShare * $w3 + $parentOpeningWc
        $dwc = $exarShare * $dwExar + $ppgShare * $dwPpg
        $nopat = $exarShare * ($e1 - [Math]::Max([decimal]0,$e1)*$stage1Tax + $e2 - [Math]::Max([decimal]0,$e2)*$expansionTax) + $ppgShare * ($e3 - [Math]::Max([decimal]0,$e3)*$expansionTax) - $corp

        # Match net year-10 reinvestment to the terminal capital productivity assumption.
        if ($p -eq 10) {
            $targetCapex = $da + $nopat * $g / $return - $dwc
            $c1 = [Math]::Max([decimal]0, ($targetCapex - $exarShare*$c2 - $ppgShare*$c3 - $parentDep) / $exarShare)
        }

        if ($Test -eq $ratioFreeze -and $p -gt 8) {
            $multiple = $revenue / $freezeRevenue
            $d1=$freezeD1*$multiple; $d2=$freezeD2*$multiple; $d3=$freezeD3*$multiple; $parentDep=$freezeCorpD*$multiple
            $c1=$freezeC1*$multiple; $c2=$freezeC2*$multiple; $c3=$freezeC3*$multiple
            $e1=$freezeE1*$multiple; $e2=$freezeE2*$multiple; $e3=$freezeE3*$multiple; $corp=$freezeCorp*$multiple
            $wExar=$freezeWExar*$multiple; $w3=$freezeWPpg*$multiple
            $dwExar=$wExar-$previousExarWc; $dwPpg=$w3-$previousPpgWc
            $operatingIncome=$freezeOperatingIncome*$multiple; $da=$freezeDA*$multiple
            $wc=$exarShare*$wExar+$ppgShare*$w3+$parentOpeningWc
            $dwc=$exarShare*$dwExar+$ppgShare*$dwPpg
            $nopat=$freezeNopat*$multiple
        }
        if ($p -eq 8) {
            $freezeRevenue=$revenue; $freezeD1=$d1; $freezeD2=$d2; $freezeD3=$d3; $freezeCorpD=$parentDep
            $freezeC1=$c1; $freezeC2=$c2; $freezeC3=$c3; $freezeE1=$e1; $freezeE2=$e2; $freezeE3=$e3; $freezeCorp=$corp
            $freezeWExar=$wExar; $freezeWPpg=$w3; $freezeOperatingIncome=$operatingIncome; $freezeDA=$da; $freezeNopat=$nopat
        }

        $intExar = $exarDebt * $exarDebtRate
        $intPpg = $ppgDebt * $ppgDebtRate
        $parentRate = $parentCoupon
        if ($p -ge 7) { $parentRate = $parentRefiCoupon }
        $intParent = $parentNote * $parentRate
        $intLegacy = $exarLegacy * $legacyLoanRate
        $tax1 = [Math]::Max([decimal]0,$e1-$intExar-$intLegacy)*$stage1Tax
        $tax2 = [Math]::Max([decimal]0,$e2)*$expansionTax
        $tax3 = [Math]::Max([decimal]0,$e3-$intPpg)*$expansionTax
        $capex = $exarShare * ($c1+$c2) + $ppgShare * $c3 + $parentDep
        $exarNetInvestment = $c1+$c2-$d1-$d2+$dwExar
        $ppgNetInvestment = $c3-$d3+$dwPpg
        $drawExar = [decimal]0; $drawPpg = [decimal]0
        if ($Test -ne $noNewBorrowing) {
            $headroom = [Math]::Max([decimal]0, $exarOpeningDebt+$exarExtraFacility-$exarDebt)
            if ($impair -or $partner) { $headroom = [decimal]0 }
            $drawExar = [Math]::Min($headroom, $exarNetInvestment * $marginalLeverage)
            $drawExar = [Math]::Max(-$exarDebt, $drawExar)
            if ($salta -and $p -le 6) {
                $drawPpg = [Math]::Min($ppgDebtFacility-$ppgDebt, $ppgDebtShare * [Math]::Max([decimal]0,$ppgNetInvestment))
            }
        }
        if ($salta -and $p -ge $ppgLenderTermStart -and $Test -ne $noNewBorrowing) {
            $drawPpg = -$ppgDebt * $ppgAmortization
        }
        $cashForLegacy = [Math]::Max([decimal]0,$e1+$e2-$intExar-$tax1-$tax2-$exarNetInvestment+$drawExar)
        $paidInterest = [Math]::Min($cashForLegacy, $intLegacy)
        $afterInterest = $cashForLegacy - $paidInterest
        $legacyDue += $larDatedClaims[$i] * $larOpeningNote / $larNoteSep / $legacyOwnership
        $legacyPrincipal = [Math]::Min($exarLegacy, [Math]::Min($afterInterest,[Math]::Max($legacyDue,$earlyLoanSweep*$afterInterest)))
        $legacyDue = [Math]::Max([decimal]0,$legacyDue-$legacyPrincipal)
        $nextLegacy = $exarLegacy + $intLegacy - $paidInterest - $legacyPrincipal
        $jemsePaid = [decimal]0
        if ($p -ge 4) {
            $jemsePaid = [Math]::Min($jemse,[decimal]1.5)
            if ($impair -or $partner) {
                $jemsePaid = [decimal]0
                if ($p -ge 7) { $jemsePaid = [Math]::Min($jemse,[decimal]0.75) }
            }
        }
        $jemse -= $jemsePaid
        $extraBuildFunding = [decimal]0
        if ($build) { $extraBuildFunding = ($buildCashShare-$exarShare)*$stage2BuildCapex[$i] }
        $buildFundingAsset += $extraBuildFunding
        $otherInvestment = ($nextLegacy-$exarLegacy)*$legacyNetOwnership-$jemsePaid+$extraBuildFunding
        $argTax = $exarShare * ($tax1+$tax2) + $ppgShare*$tax3
        $exarWithholding=$dividendWithholding; $ppgWithholding=$dividendWithholding
        if ($build -and $p -ge 8) { $exarWithholding -= ($dividendWithholding-$rigiWithholding)*$rev2/($rev1+$rev2) }
        if ($salta -and $p -ge 9) { $ppgWithholding=$rigiWithholding }
        $withholding = $exarWithholding*$exarShare*[Math]::Max([decimal]0,$afterInterest-$legacyPrincipal) + $ppgWithholding*$ppgShare*[Math]::Max([decimal]0,$e3-$tax3-$intPpg-$ppgNetInvestment+$drawPpg)
        $concession = [decimal]0
        if ($partner -and $p -ge 3) {
            $concession = $partnerConcession * $exarShare * [Math]::Max([decimal]0,$e1-$intExar-$tax1)
        }
        $externalInterest = $intParent+$exarShare*$intExar+$ppgShare*$intPpg
        $netIncome = $operatingIncome - $externalInterest - $argTax - $withholding + $intLegacy*$legacyNetOwnership - $concession
        $netBorrowing = $exarShare*$drawExar+$ppgShare*$drawPpg
        $netInvestment = $capex-$da+$dwc+$otherInvestment
        $ownerCash = $netIncome-$netInvestment+$netBorrowing
        $discounted = $ownerCash/(Get-Factor $Rate $p)
        $pvExplicit += $discounted
        $equity += $netIncome-$ownerCash
        $longAssets += $capex-$da
        $exarDebt += $drawExar; $ppgDebt += $drawPpg; $exarLegacy=$nextLegacy
        $fixedDebt = $parentNote+$exarShare*$exarDebt+$ppgShare*$ppgDebt
        $netFinancialAsset = $exarLegacy*$legacyNetOwnership+$jemse+$buildFundingAsset
        $bookCapital = $longAssets+$wc+$operatingCash-$fixedOperatingLiabilities+$netFinancialAsset
        if ([Math]::Abs($bookCapital-$fixedDebt-$equity) -gt [decimal]0.0000001) { throw "Unbalanced $Id period $p" }
        $growth = [decimal]0
        if ($p -gt 1) { $growth = $revenue/$previousRevenue-1 }
        $rows += [pscustomobject]@{P=$p; T1=$v1; T2=$v2; T3=$v3; Rev1=$rev1; Rev2=$rev2; Rev3=$rev3; Rev=$revenue; Growth=$growth; EBIT=$operatingIncome; Margin=$operatingIncome/$revenue; NOPAT=$nopat; SBC=$sbc; Interest=$externalInterest; Tax=$argTax+$withholding; LegacyInterest=$intLegacy*$legacyNetOwnership; Concession=$concession; NI=$netIncome; DA=$da; Capex=$capex; DWC=$dwc; Other=$otherInvestment; Borrow=$netBorrowing; FCFE=$ownerCash; PV=$discounted; Long=$longAssets; WC=$wc; Financial=$netFinancialAsset; IC=$bookCapital; Debt=$fixedDebt; Equity=$equity}
        $previousRevenue=$revenue; $previousExarWc=$wExar; $previousPpgWc=$w3
    }

    $tE1 = $e1*(1+$g); $tE2 = $e2*(1+$g); $tE3 = $e3*(1+$g)
    $tCorp = $corp*(1+$g)
    $tNopat = $nopat*(1+$g)
    $tExarInterest = $exarDebt*$exarDebtRate; $tPpgInterest=$ppgDebt*$ppgDebtRate
    $tTax1=[Math]::Max([decimal]0,$tE1-$tExarInterest)*$stage1Tax
    $tTax2=[Math]::Max([decimal]0,$tE2)*$expansionTax
    $tTax3=[Math]::Max([decimal]0,$tE3-$tPpgInterest)*$expansionTax
    $tExar = $exarShare*($tE1+$tE2-$tExarInterest-$tTax1-$tTax2)
    $tPpg = $ppgShare*($tE3-$tPpgInterest-$tTax3)
    $terminalInvestment = $g/$return*$tNopat
    if ($Test -eq $ratioFreeze) {
        $terminalInvestment = ($capex-$da)*(1+$g)+($wc-$parentOpeningWc)*$g
    }
    $terminalExarInvestment = $terminalInvestment * ($exarShare*($rev1+$rev2))/$revenue
    $terminalPpgInvestment = $terminalInvestment-$terminalExarInvestment
    $tWithholding=$exarWithholding*[Math]::Max([decimal]0,$tExar-[Math]::Max([decimal]0,$terminalExarInvestment)) + $ppgWithholding*[Math]::Max([decimal]0,$tPpg-[Math]::Max([decimal]0,$terminalPpgInvestment))
    $tConcession=[decimal]0
    if ($partner) { $tConcession = $partnerConcession*[Math]::Max([decimal]0,$tExar) }
    $terminalNI=$tExar+$tPpg-$tCorp-$intParent-$tWithholding-$tConcession
    $terminalCash=$terminalNI-$terminalInvestment+$marginalLeverage*$terminalInvestment
    $terminalValue=$terminalCash/($Rate-$g)
    $residualLegacy=$legacyResidualRealization*($exarLegacy*$legacyNetOwnership)
    $terminalPV=$terminalValue/(Get-Factor $Rate 10)
    $legacyPV=$residualLegacy/(Get-Factor $Rate 10)
    $unfloored=$pvExplicit+$terminalPV+$legacyPV+$excess+$exarCapitalCredit
    return [pscustomobject]@{Id=$Id; Rows=$rows; R=$return; TerminalNI=$terminalNI; TerminalNopat=$tNopat; Reinvestment=$terminalInvestment; ReinvestShare=$terminalInvestment/$tNopat; TerminalCash=$terminalCash; TerminalValue=$terminalValue; TerminalPV=$terminalPV; LegacyPV=$legacyPV; ExplicitPV=$pvExplicit; Equity=$unfloored; PerShare=[Math]::Max([decimal]0,$unfloored)/$shares; RawShare=$unfloored/$shares}
}

'CONSTANTS r={0} L={1} latestDebt={2:F3} operatingIC={3:F3} shares={4} excess={5:F3} couponReserved={6:F3} minCash={7:F3} fixedOL={8:F3} openingLong={9:F3} openingWC={10:F3} ' -f $r,$L,$latestFinancingDebt,$openingOperatingCapital,$shares,$excess,$reservedOldCoupon,$operatingCash,$fixedOperatingLiabilities,$openingLongAssets,($parentOpeningWc+$exarShare*$exarOpeningWc)
'P1: FY26 production proxy={0:F3}; P1 tonnes={1:F3}; P1 price={2:F5}; P1 C2={3:F5}; Parent post-events cash={4:F3}; exarNotes={5:F3}; larNotes={6:F3}; opening net financial asset={7:F3}; opening equity={8:F3}' -f ($q4Production+$knownNineMonthProduction),$firstTonnes,$firstPrice,$firstC2,$parentLatestCash,$exarOpeningLegacyLoan,$larOpeningNote,($exarOpeningLegacyLoan*$legacyNetOwnership+$jemseNote),($openingOperatingCapital+$exarOpeningLegacyLoan*$legacyNetOwnership+$jemseNote-$parentNote-$exarShare*$exarOpeningDebt)
$roic24=$historicExarEbit[0]*(1-$stage1Tax)/$historicExarOpCapital[0]
$roic25=$historicExarEbit[1]*(1-$stage1Tax)/(($historicExarOpCapital[0]+$historicExarOpCapital[1])/2)
$roicTTM=$historicExarEbit[2]*(1-$stage1Tax)/(($historicExarOpCapital[1]+$historicExarOpCapital[2])/2)
$groupTrailingRoic=($exarShare*$historicExarEbit[2]*(1-$stage1Tax)-$historicalParentTrailingOperatingCost)/$openingOperatingCapital
$sqmRoic=$sqmEbit*(1-$sqmTax)/(($sqmEquity[0]+$sqmEquity[1]+$sqmNetFinancialDebt[0]+$sqmNetFinancialDebt[1])/2)
'ROIC: Exar FY24={0:P2}; FY25={1:P2}; TTM={2:P2}; LAR TTM closing capital proxy={3:P2}; SQM FY25={4:P2}; Exar 9M 2026 effective tax={5:P2}' -f $roic24,$roic25,$roicTTM,$groupTrailingRoic,$sqmRoic,($exarYtdTaxExpense/($exarYtdTaxExpense+$exarYtdNetIncome))

$weighted = [decimal]0
foreach ($Id in 'A','B','C','D','E') {
    $base = Invoke-Outcome $Id $r 'Base'
    $down = Invoke-Outcome $Id ($r-[decimal]0.01) 'Base'
    $up = Invoke-Outcome $Id ($r+[decimal]0.01) 'Base'
    $unlevered = Invoke-Outcome $Id $r $noNewBorrowing
    $frozen = Invoke-Outcome $Id $r $ratioFreeze
    $weighted += $base.PerShare * $probabilities[$Id]
    'RESULT {0}: R={1:N4}; NI11={2:F3}; NOPAT11={3:F3}; reinvest={4:F3} ({5:P2}); FCFE11={6:F3}; TV={7:F3}; PV(TV)={8:F3}; PV(legacy)={9:F3}; PV(1-10)={10:F3}; rawEq={11:F3}; raw/share={12:F4}; value/share={13:F4}; r-100={14:F4}; r+100={15:F4}; noBorrow={16:F4}; frozen={17:F4}; yr10growth={18:P2}' -f $Id,$base.R,$base.TerminalNI,$base.TerminalNopat,$base.Reinvestment,$base.ReinvestShare,$base.TerminalCash,$base.TerminalValue,$base.TerminalPV,$base.LegacyPV,$base.ExplicitPV,$base.Equity,$base.RawShare,$base.PerShare,$down.PerShare,$up.PerShare,$unlevered.PerShare,$frozen.PerShare,$base.Rows[9].Growth
    if (!$SummariesOnly) {
        'P|t1/t2/t3 kt|lookthrough sales|EBIT|margin|net income|D&A|capex|deltaWC|other|net debt draw|FCFE|long assets|WC|net fin assets|capital|fin debt|equity'
        foreach ($x in $base.Rows) {
            '{0}|{1:F2}/{2:F2}/{3:F2}|{4:F1}|{5:F1}|{6:P1}|{7:F1}|{8:F1}|{9:F1}|{10:F1}|{11:F1}|{12:F1}|{13:F1}|{14:F1}|{15:F1}|{16:F1}|{17:F1}|{18:F1}|{19:F1}' -f $x.P,$x.T1,$x.T2,$x.T3,$x.Rev,$x.EBIT,$x.Margin,$x.NI,$x.DA,$x.Capex,$x.DWC,$x.Other,$x.Borrow,$x.FCFE,$x.Long,$x.WC,$x.Financial,$x.IC,$x.Debt,$x.Equity
        }
        'Interest, taxes including withholding, SBC, legacy interest adjustment, concession and discounted cash by year'
        foreach ($x in $base.Rows) {
            '{0}|{1:F2}|{2:F2}|{3:F2}|{4:F2}|{5:F2}|{6:F2}' -f $x.P,$x.Interest,$x.Tax,$x.SBC,$x.LegacyInterest,$x.Concession,$x.PV
        }
    }
}

$distressAssets = $distressCash+$distressLoanRecovery*$larOpeningNote+$distressExarBasis*$distressExarRecovery+$ppgLegacyAssets*$distressPpgRecovery
$distressClaims = $parentNote+$oldNotesRemaining+$distressGuarantee+$distressCosts
$distressNet = $distressAssets-$distressClaims
$distressRaw = $distressNet/(1+$r)/$shares
$distressFloored = [Math]::Max([decimal]0,$distressRaw)
$weighted += $distressFloored*$probabilities.F
'F assets={0:F3}; claims={1:F3}; residual={2:F3}; raw/share={3:F4}; floored/share={4:F4}; r-100 unfloored={5:F4}; r+100 unfloored={6:F4}' -f $distressAssets,$distressClaims,$distressNet,$distressRaw,$distressFloored,($distressNet/(1+$r-[decimal]0.01)/$shares),($distressNet/(1+$r+[decimal]0.01)/$shares)
'Probability weighted per share: {0:F5}' -f $weighted
