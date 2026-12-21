param([switch]$WriteSchedules)
$ErrorActionPreference = 'Stop'

# December 16, 2026. Amounts in USDm, share counts in millions, rates as fractions.
$Treasury = [decimal]0.0484
$ERP = [decimal]0.0462
$Rate = $Treasury + $ERP
$Shares = [decimal]106.285321
$Inflation = [decimal]0.02
$TaxRate = [decimal]0.23
$MinCash = [decimal]75
$SeptemberCash = [decimal]619.558
$TrappedCash = [decimal]162.030
$SeptemberGrossDebt = [decimal]2037.751
$SeptemberJVPrincipal = [decimal]676.751
$SeptemberCommonBook = [decimal]2245.874
$LegacyOwnership = [decimal]0.75
$SeptemberAttributableDebt = $SeptemberGrossDebt - (1 - $LegacyOwnership) * $SeptemberJVPrincipal
$SeptemberExcess = $SeptemberCash - $TrappedCash - $MinCash
$L = $SeptemberAttributableDebt / ($SeptemberAttributableDebt + $SeptemberCommonBook - $SeptemberExcess)
$Escrow = [decimal]200
$FourthQuarterCashOperations = [decimal]125
$FourthQuarterGrossCapex = [decimal]350
$FourthQuarterPartnerContributions = [decimal]90
$FourthQuarterDraw = [decimal]40
$DaysBeforeDate = [decimal]77
$DaysInQuarter = [decimal]92
$StubDays = $DaysInQuarter - $DaysBeforeDate
$EagleActiveDays = [decimal]304
$ToDate = $DaysBeforeDate / $DaysInQuarter
$Excess = $SeptemberExcess + $ToDate * ($FourthQuarterCashOperations - $FourthQuarterGrossCapex + $FourthQuarterPartnerContributions) + $FourthQuarterDraw - $Escrow
$OpeningCorporateDebt = $SeptemberGrossDebt - $SeptemberJVPrincipal + $FourthQuarterDraw
$OpeningJV = $SeptemberJVPrincipal
$OpeningPPE = [decimal]2647.462 + [decimal]1148.247 - [decimal]0.25 * [decimal]1035.342 + $ToDate * ($FourthQuarterGrossCapex - $FourthQuarterPartnerContributions - [decimal]55)
$OpeningWorking = [decimal]-45
$OperatingOther = [decimal]-245
$OldCcusClaim = [decimal]45.1
$PreferredFace = [decimal]300
$PreferredDividend = [decimal]30
$PreferredEquivalent = [decimal]300
$OpeningCcusCredit = [decimal]5
$PreferredPreTaxEquivalent = $PreferredEquivalent
$RecoveryEBITDA = [decimal]495
$RecoveryMultiple = [decimal]3.50
$RecoveryFriction = [decimal]0.10
$RecoveryCash = [decimal]75
$RecoverySecured = [decimal]675
$RecoveryUnsecured = [decimal]1850
$ResearchSize = @{ A=@(1990,2200); B=@(1600,1620); C=@(2420,2700); D=@(2540,3090); E=@(1440,1570) }

# Paths use 2026 dollars for the commodity and unit-cost assumptions. Combined volumes in Bcfe/d.
$GasDeck = @{
    A = @(2.95, 5.25, 1.90, 2.90, 3.50, 3.70, 3.60, 3.45, 3.50, 3.50)
    B = @(2.75, 4.55, 1.60, 2.30, 2.55, 2.65, 2.55, 2.50, 2.55, 2.55)
    C = @(3.10, 6.50, 2.35, 3.80, 4.60, 4.85, 4.70, 4.50, 4.60, 4.60)
}
$Volumes = @{
    A = @(1.30, 1.31, 1.20, 1.25, 1.30, 1.33, 1.36, 1.38, 1.39, 1.394)
    B = @(1.29, 1.29, 1.13, 1.15, 1.17, 1.18, 1.18, 1.18, 1.18, 1.183)
    C = @(1.30, 1.33, 1.22, 1.30, 1.35, 1.41, 1.45, 1.47, 1.48, 1.484)
    E = @(1.04, 1.04, .91, .95, .98, 1.00, 1.01, 1.02, 1.02, 1.022)
}
$OilMixPath = @(.084, .085, .082, .079, .075, .073, .072, .072, .072, .072)
$NglMixPath = @(.215, .220, .218, .222, .225, .228, .230, .230, .230, .230)
$UpstreamActivity = @(1.00, 1.01, .62, .85, .98, 1.02, 1.02, 1.01, 1.00, 1.00)
$WTICycle = @(-2, 11, -15, -4, 0, 1, 0, -1, 0, 0)
$LegacyGeneration = @(8.45, 9.0, 7.55, 8.15, 8.65, 8.75, 8.70, 8.65, 8.65, 8.65)
$PowerScarcity = @(0, 6, -6, -2, 0, 2, 1, 0, 0, 0)
$PowerExistingCashContracts = @(98, 52, 25, 12, 0, 0, 0, 0, 0, 0)
$PowerExistingOffset = @(27, 14, 7, 3, 0, 0, 0, 0, 0, 0)
$NewPowerGigawatts = @(0, 0, 0, .39, 1.20, 1.48, 1.62, 1.80, 1.80, 1.80)
$NewPowerCapexWeights = @(100, 450, 720, 650, 355, 210, 160, 66, 38, 38)
$NewPowerGrossRealPrice = @(75, 75, 75, 75, 75, 76, 77, 78, 76, 74)
$BaseMktGross = @(105, 103, 83, 90, 96, 98, 100, 101, 101, 101)
$CreditCash = @(14, 16, 17, 18, 19, 20, 20, 20, 18, 16)
$LegacyRevolverRepays = @(0, 165, 0, 100, 85, 35, 25, 0, 0, 0)
$TaxTiming = @(50, 60, 20, 22, 10, 0, 0, 0, 0, 0)
$GasSwapQuantity = @(98.958854, 104.095323, 35.587500)
$GasSwapPrice = @(3.99, 3.78, 3.60)
$GasCollar2027 = [decimal]37.662319
$Prob = [ordered]@{ A=[decimal]0.40; B=[decimal]0.20; C=[decimal]0.15; D=[decimal]0.15; E=[decimal]0.05; F=[decimal]0.05 }

# Base values and one-at-a-time evidence bounds. All amounts on a consistent basis.
# Before primary-source follow-up, record what would move each estimate.
$Assumptions = [ordered]@{
    GasShift      = @(0, -.40, .50, 'Higher: basin-level well economics need more expensive supply; lower: contracted takeaway and core drilling clear at less.');
    WTI           = @(65, 54, 78, 'Higher: reinvestment requires higher marginal WTI; lower: productivity and inventories permit lower sustained price.');
    Gathering     = @(.78, .62, .87, 'Higher: tariff, fuel and low utilization; lower: enforceable lower gathers or owned-system throughput.');
    LegacyCapex   = @(248, 200, 305, 'Higher: faster legacy decline and replacement costs; lower: proved low-decline production or repeatable refracs.');
    EagleCapex    = @(225, 180, 295, 'Higher: fast decline, tight spacing or high D&C costs; lower: sustained volumes on a cheaper one-rig program.');
    PowerReceipt  = @(55, 36, 81, 'Higher: durable capacity payments or realized contribution from availability; lower: oversupply and competing reserves.');
    BorrowRate    = @(.081, .070, .100, 'Higher: actual recent high-yield borrower terms or bridge step-ups; lower: executable term-out with stronger collateral or spread.');
    PowerCapex    = @(1, .84, 1.32, 'Higher: comparable EPC, turbine and grid scope costs more; lower: fixed price scopes, existing shared site or rebates.');
    PowerPrice    = @(1, .86, 1.16, 'Higher: actual long-term price including fuel and capacity; lower: competing firm supply bids or contractual ceilings.');
    TerminalG     = @(.0225, .015, .030, 'Higher: lasting real outlet growth with economic reserves; lower: slow replacement, decline or policy substitution.');
    CashNOL       = @(230, 150, 300, 'Higher: reported unused cash-tax attributes and room to use; lower: intervening utilization or limitation.');
    WorkingRatio  = @(-.023, -.040, .018, 'Higher: more collateral, slower collections or less float; lower: evidence of lasting vendor/prepayment funding.');
    CloseUses     = @(1835, 1650, 1900, 'Higher: less seller cash accretion and more fees; lower: PSA effective-date credits reduce entitlement.');
    CloseDebt     = @(1175, 950, 1400, 'Higher: drawable committed bridge or term debt; lower: lenders require cash or capital replacement.');
    Basis         = @(.63, .43, .77, 'Higher: constrained route and firm tolls; lower: more sales at delivered Gulf indices and flexible transport.');
    ExistingHeat  = @(6.95, 6.70, 7.40, 'Higher: part-load, starts and hotter operation; lower: plant and comparable field heat-rate evidence.');
    OilMixScale   = @(1, .78, 1.23, 'Higher: longer-lived oil inventory and sustained oil-directed completions; lower: liquids decay or adverse well mix.');
    OpenCash      = @(0, -65, 65, 'Higher: advances and other uses were delayed or earnings stronger; lower: faster payments and trapped cash.');
    Depletion     = @(.84, .72, .99, 'Higher: faster amortization after allocating purchase price; lower: greater economic proved reserve tonnes per dollar.');
    PreferredCost = @(300, 270, 375, 'Higher: cap or collar shifts value to preferred or delays conversion; lower: effective settlement below par.');
    PowerExit     = @(70, 0, 140, 'Higher: refundable covered costs; lower: BKV retains equipment or obligations absorbed beyond caps.');
    MarketingTake = @(.165, .12, .20, 'Higher: sustained gross resale spread; lower: competitive compression or principal purchases carry little spread.');
    CcusReal      = @(1, .65, 1.30, 'Higher: contracted tonnes and clean tax transfer; lower: lower uptime, leakage or transfer discount.');
    BreakRefund   = @(150, 0, 200, 'Higher: termination provision returns deposit; lower: financing breach forfeits it.');
    NglReal       = @(.32, .25, .36, 'Higher: product mix and net Mont Belvieu realization; lower: ethane rejection or weak netbacks.');
    Upkeep        = @(1, .85, 1.15, 'Higher: workovers, closure and recurring compliance; lower: lower sustained costs on experienced acreage.');
    EagleLift     = @(.24, .13, .34, 'Higher: seller lease expenses and more workovers; lower: cheaper operations after the transfer.');
    VolumeScale   = @(1, .92, 1.075, 'Higher: reserves convert and new-well results persist; lower: ageing inventory, failed wells or faster decline.');
    LegacyDispatch= @(1, .88, 1.07, 'Higher: operating performance and hours in merit; lower: outages or reserve competition.');
    ProjectUse    = @(.70, .62, .79, 'Higher: bankable minimum take and uptime; lower: lower load commitments or merchant curtailment.');
}

function Blend([decimal]$stub, [decimal]$runRate) {
    ($stub * $StubDays + $runRate * (365 - $StubDays)) / 365
}

function Calculate([string]$ID, [hashtable]$InputValues, [decimal]$Discount, [string]$Mode = 'Base') {
    if ($ID -eq 'F') {
        $waterfall = $RecoveryEBITDA * $RecoveryMultiple * (1 - $RecoveryFriction) + $RecoveryCash - $RecoverySecured - $RecoveryUnsecured
        return [pscustomobject]@{ ID=$ID; Value=[decimal]0; Raw=$waterfall/$Shares; PV=[decimal]0; TerminalPV=[decimal]0; Rows=@() }
    }
    $deal = $ID -ne 'E'
    $newPower = $ID -eq 'D'
    $gasID = if ($ID -in 'B','C') { $ID } else { 'A' }
    $volumeID = if ($ID -eq 'D') { 'A' } else { $ID }
    $g = $InputValues.TerminalG
    $funding = if ($Mode -eq 'NoBorrow') { [decimal]0 } else { $L }
    $corporateDebt = $OpeningCorporateDebt
    $oldPowerDebt = $OpeningJV
    $projectDebt = [decimal]0
    $preferred = [decimal]0
    $ppe = $OpeningPPE
    $escrowAsset = $Escrow
    $working = $OpeningWorking
    $commonBook = $ppe + $working + $MinCash + $OperatingOther + $escrowAsset - $corporateDebt - $LegacyOwnership * $oldPowerDebt - $OldCcusClaim
    $claim = $OldCcusClaim
    $credit = $OpeningCcusCredit
    $nol = $InputValues.CashNOL
    $deductionBank = [decimal]42
    $unitIndex = [decimal]1
    $discountFactor = [decimal]1
    $pv = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()
    $prevSales = [decimal]0

    for ($i=0; $i -lt 10; $i++) {
        $year = $i + 1
        $unitIndex *= 1 + $Inflation
        $discountFactor /= 1 + $Discount
        $dayCount = [decimal]([DateTime]::new(2027 + $i,12,16) - [DateTime]::new(2026 + $i,12,16)).Days
        $hh = ([decimal]$GasDeck[$gasID][$i] + $InputValues.GasShift) * $unitIndex
        $wti = ($InputValues.WTI + [decimal]$WTICycle[$i]) * $unitIndex
        $vol = [decimal]$Volumes[$volumeID][$i] * $InputValues.VolumeScale
        $oilMix = [decimal]0.008
        $nglMix = [decimal]0.182
        if ($deal) { $oilMix = [decimal]$OilMixPath[$i] * $InputValues.OilMixScale; $nglMix = [decimal]$NglMixPath[$i] }
        if ($ID -eq 'B' -and $i -ge 2) { $oilMix += [decimal]0.010 }
        $gas = $vol * (1 - $oilMix - $nglMix) * $dayCount
        $oil = $vol * $oilMix * $dayCount / 6
        $ngls = $vol * $nglMix * $dayCount / 6
        $generation = [decimal]$LegacyGeneration[$i] * $InputValues.LegacyDispatch
        $mktRev = [decimal]$BaseMktGross[$i] * $unitIndex
        $ownedMidstream = (15 + [decimal]0.35 * $i) * $unitIndex
        $ccs = [decimal]$CreditCash[$i] * $unitIndex * $InputValues.CcusReal
        if ($i -eq 0) {
            $gas = Blend ([decimal]1.020 * [decimal]0.81 * 365) $gas
            $oil = Blend ([decimal]1.020 * [decimal]0.008 * 365 / 6) $oil
            $ngls = Blend ([decimal]1.020 * [decimal]0.182 * 365 / 6) $ngls
            if ($deal) {
                $daysBeforeClose = 365 - $StubDays - $EagleActiveDays
                $gas -= $daysBeforeClose * [decimal]0.278 * [decimal]0.31
                $oil -= $daysBeforeClose * [decimal]0.278 * [decimal]0.37 / 6
                $ngls -= $daysBeforeClose * [decimal]0.278 * [decimal]0.32 / 6
            }
            $hh = Blend ([decimal]3.35) $hh
            $wti = Blend ([decimal]70) $wti
            $generation = Blend ([decimal]8.2) $generation
        }
        $mcfe = $gas + 6 * ($oil + $ngls)
        $gasBasis = $InputValues.Basis * $unitIndex
        if ($i -eq 0) { $gasBasis = Blend ([decimal]0.75) $gasBasis }
        $gasPrice = $hh * [decimal]1.037 - $gasBasis
        $gasRev = $gas * $gasPrice
        $oilRev = $oil * ($wti - 3 * $unitIndex)
        $nglRev = $ngls * ($wti * $InputValues.NglReal - [decimal]0.60 * $unitIndex)
        $hedge = [decimal]0
        if ($i -lt 3) {
            $hedge = [decimal]$GasSwapQuantity[$i] * ([decimal]$GasSwapPrice[$i] - $hh)
            if ($i -eq 0) {
                $hedge += $GasCollar2027 * ([math]::Max([decimal]0,[decimal]3.57-$hh) - [math]::Max([decimal]0,$hh-[decimal]4.00))
                $hedge *= (365 - $StubDays) / 365
            }
            if ($deal -and $i -lt 2) {
                $hedge += [decimal](4.2,3.2)[$i] * (67 - $wti) + [decimal](31,22)[$i] * (3.50 - $hh)
            }
        }
        $upRevenue = $gasRev + $oilRev + $nglRev + $ownedMidstream + $mktRev
        $lease = $mcfe * [decimal]0.50 * $unitIndex * $InputValues.Upkeep
        if ($deal) {
            $eagleShare = if ($i -eq 0) { [decimal]0.278 * $EagleActiveDays / $mcfe } else { [decimal]0.20 }
            $lease += $mcfe * $eagleShare * $InputValues.EagleLift * $unitIndex
        }
        $gather = $mcfe * $InputValues.Gathering * $unitIndex
        $prodTax = ($gasRev + $oilRev + $nglRev) * [decimal]0.062
        $mktCost = $mktRev * (1 - $InputValues.MarketingTake)
        $midstreamCost = $ownedMidstream * [decimal]0.37
        $upAdmin = (57 + [decimal]0.055 * $mcfe) * $unitIndex
        $accretion = 18 * $unitIndex
        $upDA = $mcfe * $InputValues.Depletion * $unitIndex
        if (!$deal) { $upDA *= [decimal]0.80 }
        $abandon = 10 * $unitIndex * $InputValues.Upkeep
        $upEBIT = $upRevenue + $hedge - $lease - $gather - $prodTax - $mktCost - $midstreamCost - $upAdmin - $upDA - $accretion

        $powerGas = $hh - [decimal]0.10 * $unitIndex
        $powerPrice = (32 + [decimal]$PowerScarcity[$i]) * $unitIndex + 5 * ($powerGas - 3 * $unitIndex)
        $physicalPower = $generation * $powerPrice + $InputValues.PowerReceipt * $unitIndex
        $powerHedge = [decimal]$PowerExistingCashContracts[$i] * $unitIndex
        $oldFuel = $generation * $InputValues.ExistingHeat * $powerGas
        $oldPurchases = ($generation * 4 + [decimal]$PowerExistingOffset[$i]) * $unitIndex
        $oldOther = (66 + [decimal]2.2 * $generation) * $unitIndex
        $oldDA = 42 * $unitIndex
        $oldEBIT = $physicalPower + $powerHedge - $oldFuel - $oldPurchases - $oldOther - $oldDA
        $newSales = [decimal]0; $newEBIT = [decimal]0; $newDA = [decimal]0; $newCap = [decimal]0; $newTWh = [decimal]0
        if ($newPower) {
            $gw = [decimal]$NewPowerGigawatts[$i]
            $newTWh = $gw * [decimal]8.76 * $InputValues.ProjectUse
            # Gross fuel normalization on contract accounting, with the base capacity rate unchanged.
            $newSales = $newTWh * ([decimal]$NewPowerGrossRealPrice[$i] * $unitIndex * $InputValues.PowerPrice + [decimal]7.05 * ($powerGas - [decimal]3.40 * $unitIndex))
            $newDA = $gw * 79 * $unitIndex * $InputValues.PowerCapex
            $newEBIT = $newSales - $newTWh * ([decimal]7.05 * $powerGas + 6 * $unitIndex) - $gw * 34 * $unitIndex - $newDA
            $newCap = [decimal]$NewPowerCapexWeights[$i] * $unitIndex * $InputValues.PowerCapex
        }
        $central = 46 * $unitIndex
        $sbc = 21 * $unitIndex
        $ccsOperating = (7 + [decimal]0.30 * $ccs / $unitIndex) * $unitIndex
        $otherDA = 10 * $unitIndex
        $otherEBIT = $ccs - $central - $sbc - $ccsOperating - $otherDA
        $consolidatedSales = $upRevenue + $physicalPower + $newSales + $ccs

        $corporateInterest = $corporateDebt * $InputValues.BorrowRate
        if ($i -eq 0) {
            $corporateInterest = [decimal]72
            if ($deal -and $Mode -ne 'NoBorrow') { $corporateInterest += $InputValues.CloseDebt * $InputValues.BorrowRate * $EagleActiveDays / 365 }
        }
        if ($i -in 1,2,3,4) { $corporateInterest -= 575 * ($InputValues.BorrowRate - [decimal]0.01625) * [decimal](0,1,1,1,.83)[$i] }
        if ($i -in 1,2,3) { $corporateInterest -= 500 * ($InputValues.BorrowRate - [decimal]0.075) * [decimal](0,1,1,.79)[$i] }
        $powerInterest = $oldPowerDebt * [decimal]0.077 + $projectDebt * [decimal]0.072
        $incomePowerPreTax = $oldEBIT + $newEBIT - $powerInterest
        $interest = $corporateInterest + $LegacyOwnership * $powerInterest
        $commonEBIT = $upEBIT + $otherEBIT + $LegacyOwnership * ($oldEBIT + $newEBIT)

        $legacyCap = $InputValues.LegacyCapex * [decimal]$UpstreamActivity[$i] * $unitIndex
        $eagleCap = [decimal]0
        if ($deal) { $eagleCap = $InputValues.EagleCapex * [decimal]$UpstreamActivity[$i] * $unitIndex }
        if ($ID -eq 'B' -and $i -ge 2) { $legacyCap *= [decimal]0.79; $eagleCap *= [decimal]0.81 }
        if ($ID -eq 'C' -and $i -ge 3) { $legacyCap *= [decimal]1.10; $eagleCap *= [decimal]1.06 }
        if ($i -eq 0) {
            $legacyCap = Blend (4 * [decimal]75) $legacyCap
            $eagleCap *= $EagleActiveDays / 365
        }
        $oldCap = (14 + [decimal](2,15,0,5,10,15,0,8,8,8)[$i]) * $unitIndex
        $otherCap = (15 + [decimal](4,4,0,5,5,3,3,2,2,2)[$i]) * $unitIndex
        $cashCap = $legacyCap + $eagleCap + $LegacyOwnership * ($oldCap + $newCap) + $otherCap
        if ($i -eq 0 -and !$newPower) { $cashCap += [decimal]32 }
        $workingRevenue = $upRevenue + $ccs + $LegacyOwnership * ($physicalPower + $newSales)
        $da = $upDA + $otherDA + $LegacyOwnership * ($oldDA + $newDA)
        $workingNext = $workingRevenue * $InputValues.WorkingRatio

        # The project equipment budget is committed in steps. Its debt is limited to 55% of new build cost.
        $newPowerDraw = [decimal]0
        if ($newPower -and $Mode -ne 'NoBorrow' -and $i -in 1,2,3,4,5,6,7) { $newPowerDraw = $newCap * [decimal]0.55 }
        $newPowerRepay = [decimal]0
        if ($i -ge 4) { $newPowerRepay = $projectDebt * [decimal]0.035 }
        $newPowerDelta = $newPowerDraw - $newPowerRepay
        $oldPowerDelta = -[decimal]10
        $dealDraw = [decimal]0
        $dealCash = [decimal]0
        $release = [decimal]0
        $closeExpense = [decimal]0
        $prefFlow = [decimal]0
        $prefDiv = [decimal]0
        if ($i -eq 0) {
            if ($deal) {
                $dealCash = $InputValues.CloseUses
                $closeExpense = [decimal]22
                if ($Mode -ne 'NoBorrow') { $dealDraw = $InputValues.CloseDebt }
                $prefFlow = $PreferredFace
            } else { $release = $InputValues.BreakRefund; $prefFlow = $PreferredFace }
        }
        $saleProceeds = [decimal]0
        if ($i -eq 2 -and $ID -eq 'B') { $saleProceeds = [decimal]160 }
        if ($i -eq 1) { $prefFlow = -$InputValues.PreferredCost; $prefDiv = $PreferredDividend }
        $creditChange = [decimal]0
        if ($i -eq 1 -and !$newPower) { $creditChange = $InputValues.PowerExit }
        $assetRelease = $creditChange

        # Fade unit-cost cash flows to cycle-average incremental reinvestment in P8-P10.
        $nopat = $commonEBIT * (1 - $TaxRate)
        if ($i -ge 7) {
            $fade = [decimal]($i - 6) / 3
            $normalizedCap = $da + [math]::Max([decimal]0,$nopat) * $g / $Rate + $accretion - $abandon - ($workingNext - $working)
            $cashCap += $fade * ($normalizedCap - $cashCap)
        }
        if ($Mode -eq 'PreFade' -and $i -ge 6) {
            $freeze = $rows[5]
            $commonEBIT = $freeze.EBIT / $freeze.Sales * $consolidatedSales
            $da = $freeze.DA / $freeze.Sales * $consolidatedSales
            $cashCap = $freeze.Capex / $freeze.Sales * $consolidatedSales
            $workingNext = $freeze.NWC / $freeze.Sales * $consolidatedSales
        }
        $workingDelta = $workingNext - $working
        $recurrentOther = $abandon - $accretion
        $netOrganic = $cashCap - $da + $workingDelta + $recurrentOther - $LegacyOwnership * $newCap
        $repay = [decimal]$LegacyRevolverRepays[$i]
        if ($ID -eq 'B') { $repay *= [decimal]0.55 }
        if ($ID -eq 'E') { $repay *= [decimal]0.40 }
        $corpDelta = $funding * $netOrganic + $dealDraw - $repay - $saleProceeds
        if ($Mode -eq 'NoBorrow') { $corpDelta = -$repay - $saleProceeds }
        $netBorrow = $corpDelta + $LegacyOwnership * ($oldPowerDelta + $newPowerDelta)

        $cashTaxBase = $commonEBIT - $interest - $ccs - [decimal]$TaxTiming[$i] - $closeExpense
        $shieldUse = [decimal]0
        if ($cashTaxBase -gt 0 -and $deductionBank -gt 0) {
            $shieldUse = [math]::Min($deductionBank,$cashTaxBase * [decimal]0.20)
            $deductionBank -= $shieldUse
        }
        $taxable = $cashTaxBase - $shieldUse
        $nolUse = [math]::Min($nol,[math]::Max([decimal]0,$taxable) * [decimal]0.80)
        $nol = $nol - $nolUse + [math]::Max([decimal]0,-$taxable)
        $cashTax = [math]::Max([decimal]0,$taxable - $nolUse) * [decimal]0.21 + [math]::Max([decimal]0,$cashTaxBase) * [decimal]0.02
        $creditUsed = [math]::Min($credit,$cashTax * [decimal]0.50)
        $credit -= $creditUsed
        $cashTax -= $creditUsed
        $bookTax = [math]::Max([decimal]0,$commonEBIT - $interest - $ccs) * $TaxRate
        $commonNI = $commonEBIT - $interest - $cashTax - $prefDiv
        $bookNI = $commonEBIT - $interest - $bookTax - $prefDiv
        # Accretion is removed through other investment and replaced with cash abandonment.
        $otherInvestment = $recurrentOther + $dealCash + $closeExpense - $release - $creditChange - $saleProceeds
        $claimRepayment = if ($i -eq 4) { $claim } else { [decimal]0 }
        $ownerCF = $commonNI + $da - $cashCap - $workingDelta - $otherInvestment + $netBorrow + $prefFlow - $claimRepayment
        $pv += $ownerCF * $discountFactor

        $corpBookNI = $commonNI - $closeExpense
        if ($i -eq 0 -and !$deal) { $corpBookNI -= $Escrow - $release }
        $ppe += $cashCap - $da + $dealCash - $assetRelease - $saleProceeds
        if ($i -eq 0) {
            if ($deal) { $ppe += $escrowAsset }
            $escrowAsset = 0
        }
        $OperatingOtherPeriod = $OperatingOther
        if ($i -gt 0) { $OperatingOtherPeriod = $rows[$i-1].OtherBS }
        $OperatingOtherPeriod += $recurrentOther
        $corporateDebt += $corpDelta
        $oldPowerDebt += $oldPowerDelta
        $projectDebt += $newPowerDelta
        $commonDebt = $corporateDebt + $LegacyOwnership * ($oldPowerDebt + $projectDebt)
        # The cash-equivalent settlement premium or discount belongs to the legacy common share cohort.
        if ($i -eq 1) { $corpBookNI += $PreferredFace - $InputValues.PreferredCost; $preferred = 0 } else { $preferred += $prefFlow }
        $claim -= $claimRepayment
        $commonBook += $corpBookNI - $ownerCF
        $working = $workingNext
        $assets = $ppe + $working + $MinCash + $OperatingOtherPeriod + $escrowAsset
        $balanceDiff = $assets - $commonDebt - $claim - $preferred - $commonBook
        if ([math]::Abs($balanceDiff) -gt [decimal]0.000001) { throw "$ID P$year balance-sheet residual $balanceDiff" }
        $grossEBIT = $upEBIT + $otherEBIT + $oldEBIT + $newEBIT
        if ($Mode -eq 'PreFade' -and $i -ge 6) { $grossEBIT = $rows[5].GrossEBIT / $rows[5].Sales * $consolidatedSales }
        $growth = if ($prevSales -eq 0) { [decimal]0 } else { $consolidatedSales / $prevSales - 1 }
        $prevSales = $consolidatedSales
        $rows.Add([pscustomobject]@{
            Period=$year; HH=$hh; Gas=$gas; Oil=$oil; NGL=$ngls; MWh=$generation; NewMWh=$newTWh; Index=$unitIndex;
            GasSales=$gasRev; OilSales=$oilRev; NglSales=$nglRev; MidMkt=($ownedMidstream+$mktRev); ExistingPower=$physicalPower; NewPower=$newSales; CCUS=$ccs; Sales=$consolidatedSales; Growth=$growth;
            UpCashCost=($lease+$gather+$prodTax+$mktCost+$midstreamCost+$upAdmin); Fuel=$oldFuel; SBC=$sbc; Hedge=($hedge+$powerHedge-$oldPurchases+($generation*4*$unitIndex)); GrossEBIT=$grossEBIT; Margin=$grossEBIT/$consolidatedSales; EBIT=$commonEBIT;
            Interest=$interest; CashTax=$cashTax; BookTax=$bookTax; CommonNI=$commonNI; BookNI=$bookNI; DA=$da; Capex=$cashCap; UpCapex=($legacyCap+$eagleCap); ProjectCapex=$newCap; WC=$workingDelta; Other=$otherInvestment;
            Borrow=$netBorrow; ClaimFlow=($prefFlow-$claimRepayment); OCF=$ownerCF; PV=$ownerCF*$discountFactor; PPE=$ppe; NWC=$working; OtherBS=$OperatingOtherPeriod; Assets=$assets; Debt=$commonDebt; Claim=$claim; Pref=$preferred; CommonBook=$commonBook; Balance=$balanceDiff;
        })
    }

    $last = $rows[9]
    $terminalEBIT = $last.EBIT * (1 + $g)
    $terminalNOPAT = $terminalEBIT * (1 - $TaxRate)
    $terminalInterest = $corporateDebt * $InputValues.BorrowRate + $LegacyOwnership * ($oldPowerDebt * [decimal]0.077 + $projectDebt * [decimal]0.072)
    $terminalNI = ($terminalEBIT - $terminalInterest) * (1 - $TaxRate) + $last.CCUS * (1 + $g) * $TaxRate
    $investment = $terminalNOPAT * $g / $Discount
    if ($Mode -eq 'PreFade') {
        $investment = ($last.Capex - $last.DA) * (1 + $g) + $last.NWC * $g + ($abandon - $accretion) * (1 + $g)
    }
    $terminalOCF = $terminalNI - $investment + $funding * $investment
    $terminal = $terminalOCF / ($Discount - $g)
    $terminalPV = $terminal * $discountFactor
    $equity = $pv + $terminalPV + $Excess + $InputValues.OpenCash
    $raw = $equity / $Shares
    [pscustomobject]@{ ID=$ID; Rows=$rows; PV=$pv; TerminalPV=$terminalPV; Raw=$raw; Value=[math]::Max([decimal]0,$raw); TerminalEBIT=$terminalEBIT; NOPAT=$terminalNOPAT; TerminalNI=$terminalNI; TerminalInterest=$terminalInterest; TerminalInvestment=$investment; TerminalOCF=$terminalOCF; TerminalValue=$terminal; TerminalBorrow=$funding*$investment }
}

function Set-Inputs([string]$Key='', [int]$Index=0) {
    $values = @{}
    foreach ($item in $Assumptions.Keys) { $values[$item] = [decimal]$Assumptions[$item][0] }
    if ($Key) { $values[$Key] = [decimal]$Assumptions[$Key][$Index] }
    return $values
}

function Weighted-Value([hashtable]$Inputs) {
    $sum = [decimal]0
    foreach ($id in $Prob.Keys) { $sum += (Calculate $id $Inputs $Rate).Value * $Prob[$id] }
    $sum
}

# First verify a known two-period discount computation and the probability sum.
if ([decimal]121 / ([decimal]1.10 * [decimal]1.10) -ne 100) { throw 'Known decimal discount check failed.' }
$check = [decimal]0
foreach ($weight in $Prob.Values) { $check += $weight }
if ($check -ne 1) { throw 'Probability sum failed.' }
$Inputs = Set-Inputs
'Rate {0:P2}; dilution {1:F6}; L {2:P6}; excess {3:F6}; opening PPE {4:F6}; opening attributable debt {5:F6}' -f $Rate,$Shares,$L,$Excess,$OpeningPPE,($OpeningCorporateDebt+$LegacyOwnership*$OpeningJV)
$summary = foreach ($scenario in $Prob.Keys) {
    $result = Calculate $scenario $Inputs $Rate
    if ($WriteSchedules -and $result.Rows.Count) { $result.Rows | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot "02-model-schedule-$scenario.csv") }
    $size5 = if ($result.Rows.Count) { $result.Rows[4].Sales } else { 0 }
    $size10 = if ($result.Rows.Count) { $result.Rows[9].Sales } else { 0 }
    [pscustomobject]@{
        ID=$scenario; Prob=$Prob[$scenario]; Value=$result.Value; Raw=$result.Raw; PV=$result.PV; TVPV=$result.TerminalPV; P5=$size5; P10=$size10;
        Down=(Calculate $scenario $Inputs ($Rate-[decimal]0.01)).Value; Up=(Calculate $scenario $Inputs ($Rate+[decimal]0.01)).Value;
        NoBorrow=(Calculate $scenario $Inputs $Rate 'NoBorrow').Value; PreFade=(Calculate $scenario $Inputs $Rate 'PreFade').Value;
        TermNI=$result.TerminalNI; TermInterest=$result.TerminalInterest; TermNOPAT=$result.NOPAT; TermInvest=$result.TerminalInvestment; TermBorrow=$result.TerminalBorrow; TermOCF=$result.TerminalOCF; TV=$result.TerminalValue;
    }
}
foreach ($s in $summary) {
    if ($s.ID -eq 'F') { continue }
    $normal = Calculate $s.ID $Inputs $Rate
    $realP5 = $normal.Rows[4].Sales / $normal.Rows[4].Index
    $realP10 = $normal.Rows[9].Sales / $normal.Rows[9].Index
    $gap5 = $realP5 / $ResearchSize[$s.ID][0] - 1
    $gap10 = $realP10 / $ResearchSize[$s.ID][1] - 1
    if ([math]::Abs($gap5) -gt [decimal]0.25 -or [math]::Abs($gap10) -gt [decimal]0.25) { throw "Research size reconciliation failed for $($s.ID)." }
    '{0} real P5={1:F1} ({2:P1} vs research); real P10={3:F1} ({4:P1}), P10 growth={5:P2}' -f $s.ID,$realP5,$gap5,$realP10,$gap10,$normal.Rows[9].Growth
}
foreach ($s in $summary) { '{0} p={1:F2}, base={2:F4}, raw={3:F4}, PV={4:F2}, TVPV={5:F2}, P5={6:F1}, P10={7:F1}, down={8:F4}, up={9:F4}, noBorrow={10:F4}, preFade={11:F4}, termNI={12:F2}, termInt={13:F2}, termNOPAT={14:F2}, termInv={15:F2}, termBor={16:F2}, termOCF={17:F2}, TV={18:F2}' -f $s.ID,$s.Prob,$s.Value,$s.Raw,$s.PV,$s.TVPV,$s.P5,$s.P10,$s.Down,$s.Up,$s.NoBorrow,$s.PreFade,$s.TermNI,$s.TermInterest,$s.TermNOPAT,$s.TermInvest,$s.TermBorrow,$s.TermOCF,$s.TV }
'Probability-weighted base: {0:F6}' -f (Weighted-Value $Inputs)
$tests = foreach ($key in $Assumptions.Keys) {
    $lo = Weighted-Value (Set-Inputs $key 1)
    $hi = Weighted-Value (Set-Inputs $key 2)
    [pscustomobject]@{ Assumption=$key; Base=$Assumptions[$key][0]; Low=$Assumptions[$key][1]; High=$Assumptions[$key][2]; ValueAtLow=$lo; ValueAtHigh=$hi; Swing=[math]::Abs($hi-$lo); EvidenceToSeek=$Assumptions[$key][3] }
}
$tests | Sort-Object Swing -Descending | Format-Table Assumption,Base,Low,High,@{N='ValueLow';E={'{0:F4}'-f $_.ValueAtLow}},@{N='ValueHigh';E={'{0:F4}'-f $_.ValueAtHigh}},@{N='Swing';E={'{0:F4}'-f $_.Swing}} -AutoSize
if ($WriteSchedules) {
    $summary | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-valuation.csv')
    $tests | Sort-Object Swing -Descending | Export-Csv -NoTypeInformation -Path (Join-Path $PSScriptRoot '02-model-evidence-ranges.csv')
}



