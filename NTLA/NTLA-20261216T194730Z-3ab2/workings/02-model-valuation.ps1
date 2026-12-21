param(
    [ValidateSet('report','objects','cases','compact')][string]$Mode = 'report',
    [hashtable]$Override = @{},
    [switch]$Initial,
    [switch]$SkipSensitivities
)
$ErrorActionPreference = 'Stop'

# Dollar amounts are USD millions. All financial calculations are decimal.
$treasury = [decimal]0.0484    # 2026-12-15 nominal par 10-year
$erp = [decimal]0.0462         # Damodaran 2026-12-01 trailing 12 months, adjusted payout
$rate = $treasury + $erp
$shares = [decimal]152.813941
$reserve = [decimal]50
$reported = @{
    cash=614.807; stock=7.982; privateInvestment=3.515; equity=613.089; faceDebt=75; bookDebt=73.731
    receivables=7.499; inventory=0; otherCurrent=24.741; payables=12.553; accruals=46.774
    ppe=13.919; rou=212.489; lease=156.413; collateral=15.404; otherAssets=2.204; financingAssets=1.7
    priorOperatingCash=200.459; currentOperatingCash=285.889; priorCapex=1.888; currentCapex=2.776
    q3Da=1.9; fiscal2026YtdTaxLossProxy=319.389
}
$inputs = @{
    growth=0.025; cmUnits=1.00; cmPrice=1.00; haeUnits=1.00; haePrice=1.00; pnUnits=1.00; pnPrice=1.00
    cogsShift=0.00; rdScale=1.00; salesScale=1.00; arDays=55; capexMix=0.024; equipmentLife=4
    launchUnits=1.00; attrTiming=0.00; operatingTax=0.05; federalNolShare=1.00; stateAttributeShare=0.65
    minCash=50; privateRecovery=0.50; cashBridgeExtra=10; refinanceCoupon=0.1015
    growTrialSpend=0.038; initialWindBurn=260; windLease=85; windRights=25
    windClosure=75; windCollection=12; rightsRoyalty=0.20; rightsSettlement=45; partnerShare=0.25
    renewRightsScale=1.00; pnTransitionSupport=30
}
$finalChanges = @{ cmUnits=0.84; haeUnits=0.90; cmPrice=0.9333333333333333333333333333 }
if (-not $Initial) { foreach ($key in $finalChanges.Keys) { $inputs[$key] = $finalChanges[$key] } }
foreach ($key in $Override.Keys) {
    if (-not $inputs.ContainsKey($key)) { throw "Unknown model input $key" }
    $inputs[$key] = $Override[$key]
}
$reserve = [decimal]$inputs.minCash
$federalRate = [decimal]0.21
$stateRate = [decimal]$inputs.operatingTax
$statutory = $stateRate + ((1 - $stateRate) * $federalRate)
$loanCoupon = [decimal]0.1015 # 4.00% modeled one-month SOFR plus the 6.15% contract spread
$initialFee = [decimal]0.0475
$prepaymentPremium = [decimal]0.03
$bridgeQuarterDays = [decimal]92
$bridgeDays = [decimal]77
$calendarStubDays = [decimal]15
$bridgeFraction = $bridgeDays / $bridgeQuarterDays
$stubFraction = $calendarStubDays / $bridgeQuarterDays
$nextYearFraction = 1 - ($calendarStubDays / [decimal]365)
$stubQ4 = @{ Revenue=[decimal]6; Rd=[decimal]86; Ga=[decimal]51; Sbc=[decimal]15; TaxLoss=[decimal]127.5; Capex=[decimal]1.5; Da=[decimal]1.9 }
$federalNol = [decimal]1671.3
$pre2018Nol = [decimal]36.9
$stateNol = [decimal]1678
$federalCredit = [decimal]175.5
$stateCredit = [decimal]86.4
$history = @{
    '2024'=@{ Equity=871.956; Cash=@(189.182,412.333,260.215); Portfolio=@(4.390,22.481) }
    '2025'=@{ Equity=671.394; Cash=@(155.464,294.420,155.250); Portfolio=@(11.034,11.424) }
}
$fy2025Ebit = [decimal]-440.990
$ttmEbit = [decimal]-434.327
$probabilities = [ordered]@{ A=[decimal]0.30; B=[decimal]0.15; C=[decimal]0.25; D=[decimal]0.10; E=[decimal]0.05; F=[decimal]0.05; G=[decimal]0.10 }
$names = @{ A='Dual Franchises'; B='Neuropathy Adjunct'; C='HAE Franchise'; D='Cardiac Pivot'; E='Neuropathy Specialist'; F='Rights Constrained'; G='Capital Wind-down' }
$researchEndpoints = @{ A=@(1971,3135); B=@(1035,885); C=@(810,525); D=@(644.5,2255); E=@(180,280); F=@(170,250) }

# Index is period minus one. The first cost entries are full-calendar-2027 planning rates.
$zero = @(0,0,0,0,0,0,0,0,0,0)
$haeUnits = @(95,360,670,935,900,820,750,690,683,700)
$haePrice = @(0.99,1.02,0.98,0.94,0.90,0.86,0.82,0.78,0.75,0.75)
$cmPrice = @(0,0,0,0.54,0.52,0.49,0.47,0.46,0.45,0.45)
$pnPrice = @(0,0,0,0.47,0.45,0.43,0.42,0.41,0.40,0.40)
$directHaeRd = @(49,46,41,35,30,27,25,24,23,24)
$fieldHae = @(62,70,73,76,74,70,67,65,64,65)
$cmResearch = @(79,90,95,68,60,54,48,44,44,45)
$pnResearch = @(24,29,32,28,24,22,20,20,20,21)
$cmDual = @(0,0,0,550,1800,2950,3880,4500,4900,5000)
$pnDual = @(0,0,0,210,500,640,740,820,875,900)
$cmPivot = @(0,0,0,150,850,1900,2900,3650,4150,4300)
$pnPivot = @(0,0,0,150,450,590,675,740,780,800)
$haeRights = @(0,0,70,135,200,235,255,275,292,300)
$haeRightsPrice = @(0,0,0.71,0.68,0.65,0.64,0.62,0.61,0.60,0.60)
$haeAdds = @(385,415,440,465,490,510,535,560,585,620)
$cmAdds = @(3800,4200,4650,5200,5800,6350,6900,7400,7800,8200)
$pnAdds = @(500,560,650,725,800,875,950,1020,1100,1180)
$acquiredRights = @{
    A=@(0,0,0,0,0,0,0,55,95,135); B=@(0,0,0,0,0,0,0,12,24,37); C=@(0,0,0,0,0,0,0,7,13,24)
    D=@(0,0,0,0,0,0,0,32,65,92); E=@(0,0,0,0,0,0,0,0,3,4); F=@(0,0,0,0,0,0,0,0,3,6)
}
$rightsLife = [decimal]10

$paths = @{
    A=@{
        HU=$haeUnits; HP=$haePrice; CU=$cmDual; PU=$pnDual; Licensed=$zero
        Hrd=$directHaeRd; Crd=$cmResearch; Prd=$pnResearch; HF=$fieldHae
        AF=@(0,0,18,35,48,57,62,64,66,68); Research=@(187,173,159,150,150,154,159,163,167,171)
        Corp=@(130,132,133,135,138,143,148,152,156,160); Sbc=@(64,67,70,73,76,80,83,86,89,91)
        Collab=@(25,23,18,7,0,0,0,0,0,0); EarlyCapex=@(10,12,12,12,11,10,9,8,8,8)
        Approved=$true; Freeze=7
    }
    B=@{
        HU=$haeUnits; HP=$haePrice; CU=$zero; PU=$pnDual; Licensed=$zero
        Hrd=$directHaeRd; Crd=@(79,82,56,10,0,0,0,0,0,0); Prd=$pnResearch; HF=$fieldHae
        AF=@(0,0,10,23,30,29,28,28,28,29); Research=@(187,170,145,112,96,87,81,78,77,79)
        Corp=@(130,130,125,110,97,92,90,88,88,90); Sbc=@(64,64,60,53,47,43,42,41,41,42)
        Collab=@(25,23,14,5,0,0,0,0,0,0); EarlyCapex=@(10,10,8,8,7,6,5,5,5,5)
        Approved=$true; Freeze=5
    }
    C=@{
        HU=$haeUnits; HP=$haePrice; CU=$zero; PU=$zero; Licensed=$zero
        Hrd=$directHaeRd; Crd=@(73,58,10,0,0,0,0,0,0,0); Prd=@(24,19,5,0,0,0,0,0,0,0); HF=$fieldHae
        AF=$zero; Research=@(181,157,105,73,61,56,54,54,54,55)
        Corp=@(130,126,113,95,83,78,75,73,73,74); Sbc=@(64,60,51,44,39,36,36,36,36,37)
        Collab=@(24,18,5,0,0,0,0,0,0,0); EarlyCapex=@(9,9,6,5,4,4,4,4,4,4)
        Approved=$true; Freeze=5
    }
    D=@{
        HU=$zero; HP=$haePrice; CU=$cmPivot; PU=$pnPivot; Licensed=$zero
        Hrd=@(34,12,3,0,0,0,0,0,0,0); Crd=$cmResearch; Prd=$pnResearch; HF=@(48,17,0,0,0,0,0,0,0,0)
        AF=@(0,0,16,30,43,52,57,61,63,65); Research=@(176,155,132,124,121,128,137,143,149,153)
        Corp=@(126,105,96,99,103,109,115,121,125,128); Sbc=@(60,55,49,50,52,55,58,61,64,66)
        Collab=@(25,23,18,7,0,0,0,0,0,0); EarlyCapex=@(8,7,7,8,9,9,8,8,8,8)
        Approved=$false; Freeze=7
    }
    E=@{
        HU=$zero; HP=$haePrice; CU=$zero; PU=@(0,0,0,125,400,475,552,610,680,700); Licensed=$zero
        Hrd=@(30,7,0,0,0,0,0,0,0,0); Crd=@(70,31,4,0,0,0,0,0,0,0); Prd=@(24,25,27,22,18,17,16,15,15,15)
        HF=@(45,10,0,0,0,0,0,0,0,0); AF=@(0,0,8,13,15,16,17,18,18,19)
        Research=@(170,84,49,42,30,28,27,26,26,27); Corp=@(125,76,55,53,45,42,41,40,40,41)
        Sbc=@(58,49,39,30,25,22,22,22,22,23); Collab=@(23,20,12,5,0,0,0,0,0,0)
        EarlyCapex=@(7,6,5,4,4,3,3,3,3,3); Approved=$false; Freeze=7
    }
    F=@{
        HU=$haeRights; HP=$haeRightsPrice; CU=$zero; PU=$zero; Licensed=@(0,0,65,130,200,245,285,320,338,350)
        Hrd=@(38,32,22,13,11,10,10,10,10,10); Crd=@(69,25,4,0,0,0,0,0,0,0); Prd=@(23,10,0,0,0,0,0,0,0,0)
        HF=@(52,37,25,24,24,25,25,25,25,26); AF=$zero
        Research=@(173,113,56,33,25,24,24,24,24,25); Corp=@(126,94,66,50,43,41,41,42,42,43)
        Sbc=@(59,48,34,27,24,23,23,23,23,24); Collab=@(23,42,4,0,0,0,0,0,0,0)
        EarlyCapex=@(8,6,5,4,4,3,3,3,3,3); Approved=$false; Freeze=7
    }
}
$haeCogs = @(0.30,0.22,0.18,0.17,0.17,0.18,0.20,0.22,0.23,0.24)
$attrCogs = @(0.31,0.26,0.23,0.21,0.18,0.18,0.19,0.21,0.22,0.23)
$leaseCash = @(32.530,25.461,26.221,27.005,27.8,28.6,29.5,30.4,31.3,32.3)
$leaseAdds = @(20,0,0,0,0,0,12,0,0,16)
$leaseAccrual = [decimal]32
$leaseDiscount = [decimal]0.09
$leaseStubCash = [decimal]2.245 * $stubFraction
$leaseBridgeCash = [decimal]2.245 * $bridgeFraction
$q3CashUse = [decimal]$reported.currentOperatingCash - [decimal]$reported.priorOperatingCash
$q3Capex = [decimal]$reported.currentCapex - [decimal]$reported.priorCapex
$cashBridge = ($q3CashUse + $q3Capex + [decimal]$inputs.cashBridgeExtra) * $bridgeFraction
$liquidToday = [decimal]$reported.cash - $cashBridge
$otherExcess = [decimal]$reported.stock + [decimal]$reported.privateInvestment * [decimal]$inputs.privateRecovery
$excess = $liquidToday - $reserve + $otherExcess
$invested = [decimal]$reported.equity + [decimal]$reported.bookDebt - [decimal]$reported.cash - [decimal]$reported.stock - [decimal]$reported.privateInvestment - [decimal]$reported.financingAssets + $reserve
$leverage = [decimal]$reported.bookDebt / $invested
$startInterest = [decimal]$reported.lease * $leaseDiscount * $bridgeDays / 365
$startLease = [decimal]$reported.lease + $startInterest - $leaseBridgeCash
$startRou = [decimal]$reported.rou + $startInterest - ($leaseAccrual * $bridgeDays / 365)
$startPpe = [decimal]$reported.ppe + ($stubQ4.Capex - $stubQ4.Da) * $bridgeFraction
$startWC = [decimal]$reported.receivables + [decimal]$reported.inventory + [decimal]$reported.otherCurrent - [decimal]$reported.payables - [decimal]$reported.accruals
$restricted = [decimal]$reported.collateral
$otherOperating = [decimal]$reported.otherAssets - [decimal]$reported.financingAssets
$startTaxLoss = [decimal]$reported.fiscal2026YtdTaxLossProxy + $stubQ4.TaxLoss * $bridgeFraction
$historicCapital = foreach ($year in @('2024','2025')) {
    $item = $history[$year]
    [decimal]$item.Equity + $reserve - [decimal]$item.Cash[0] - [decimal]$item.Cash[1] - [decimal]$item.Cash[2] - [decimal]$item.Portfolio[0] - [decimal]$item.Portfolio[1]
}
$historicalRoic = $fy2025Ebit / (($historicCapital[0] + $historicCapital[1]) / 2)

function Get-Present([decimal]$value, [decimal]$discount, [int]$period) {
    $factor = [decimal]1
    for ($index = 1; $index -le $period; $index++) { $factor *= 1 + $discount }
    return $value / $factor
}

function Get-Positive([decimal]$value) { return [Math]::Max([decimal]0,$value) }

function Get-TaxLedger {
    return @{
        Old=($pre2018Nol * [decimal]$inputs.federalNolShare)
        Fed=(($federalNol - $pre2018Nol) * [decimal]$inputs.federalNolShare + $startTaxLoss)
        State=(($stateNol + $startTaxLoss) * [decimal]$inputs.stateAttributeShare)
        FCred=($federalCredit * [decimal]$inputs.federalNolShare)
        SCred=($stateCredit * [decimal]$inputs.stateAttributeShare)
    }
}

function Get-CashTax($ledger, [decimal]$profit, [decimal]$operatingIncome, [int]$year) {
    if ($year -ge 2035) { $ledger.Old = [decimal]0 }
    if ($year -ge 2045) { $ledger.State = [decimal]0; $ledger.FCred = [decimal]0; $ledger.SCred = [decimal]0 }
    if ($profit -le 0) {
        # Opening-debt interest in loss years creates no modeled incremental tax attribute.
        $newLoss = Get-Positive (-$operatingIncome)
        $ledger.Fed += $newLoss
        if ($year -lt 2045) { $ledger.State += $newLoss * [decimal]$inputs.stateAttributeShare }
        return [decimal]0
    }
    $stateUse = [Math]::Min([decimal]$ledger.State,$profit)
    $ledger.State -= $stateUse
    $taxState = ($profit - $stateUse) * $stateRate
    $stateCreditUse = [Math]::Min([decimal]$ledger.SCred,([Math]::Min($taxState,[decimal]0.025) + (Get-Positive ($taxState - [decimal]0.025)) * [decimal]0.75))
    $ledger.SCred -= $stateCreditUse
    $taxState -= $stateCreditUse
    $fedProfit = $profit - $taxState
    $oldUse = [Math]::Min([decimal]$ledger.Old,$fedProfit)
    $ledger.Old -= $oldUse
    $fedProfit -= $oldUse
    $fedUse = [Math]::Min([decimal]$ledger.Fed,($fedProfit * [decimal]0.80))
    $ledger.Fed -= $fedUse
    $taxFederal = ($fedProfit - $fedUse) * $federalRate
    $federalCreditUse = [Math]::Min([decimal]$ledger.FCred,([Math]::Min($taxFederal,[decimal]0.025) + (Get-Positive ($taxFederal - [decimal]0.025)) * [decimal]0.75))
    $ledger.FCred -= $federalCreditUse
    return $taxState + $taxFederal - $federalCreditUse
}

function Get-AttrUnits($series,[int]$index) {
    $units = [decimal]$series[$index]
    if ($index -eq 0 -or $index -ge 7) { return $units }
    $timing = [decimal]$inputs.attrTiming
    if ($timing -ge 0) {
        return $units * (1 - $timing) + [decimal]$series[$index - 1] * $timing
    }
    return $units * (1 + $timing) - [decimal]$series[$index + 1] * $timing
}

function Get-WindDown([decimal]$discount) {
    $debtPayoff = [decimal]$reported.faceDebt * (1 + $initialFee + $prepaymentPremium)
    $remaining = $liquidToday + $otherExcess + [decimal]$inputs.windRights + [decimal]$inputs.windCollection - [decimal]$inputs.initialWindBurn - [decimal]$inputs.windClosure - [decimal]$inputs.windLease - $debtPayoff
    $pv = Get-Present $remaining $discount 2
    return [pscustomobject]@{ Id='G'; Rows=@(); Gross=$pv / $shares; Price=(Get-Positive $pv) / $shares; Total=$pv; Recovery=$remaining; DebtPayoff=$debtPayoff; ExplicitPV=0; TerminalPV=0; TaxTailPV=0; Excess=0 }
}

function Get-RemainingPool([decimal]$previous,[decimal]$exits,[decimal]$newlyEligible,[decimal]$treated) {
    $remaining = $previous * (1 - $exits) + $newlyEligible - $treated
    if ($remaining -lt 0) { throw 'Projected infusions exceed the eligible untreated pool.' }
    return $remaining
}

function Get-Case([string]$id,[decimal]$discount,[bool]$noBorrow,[bool]$freeze) {
    if ($id -eq 'G') { return Get-WindDown $discount }
    $path = $paths[$id]
    $growth = [decimal]$inputs.growth
    if ($growth -ge $discount) { throw 'Discount rate must exceed perpetual growth.' }
    $book = Get-TaxLedger
    $rows = [System.Collections.Generic.List[object]]::new()
    $debt = [decimal]$reported.faceDebt
    $debtWithExit = $debt
    $previousPpe = $startPpe
    $previousWC = $startWC
    $previousLease = $startLease
    $previousRou = $startRou
    $previousRights = [decimal]0
    $remainingHae = [decimal]10500
    $remainingCm = [decimal]20000
    $remainingPn = [decimal]4800
    $previousReserve = $reserve
    $equity = $reserve + $startWC + $startPpe + $startRou + $restricted + $otherOperating - $startLease - $debt
    $explicit = [decimal]0
    $discountFactor = [decimal]1
    $previousSales = [decimal]0
    for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        $year = 2027 + $i
        $hu = [decimal]$path.HU[$i] * [decimal]$inputs.haeUnits
        if ($i -eq 0) { $hu *= [decimal]$inputs.launchUnits }
        if ($i -eq 1) { $hu *= 1 + ([decimal]$inputs.launchUnits - 1) * [decimal]0.4 }
        $cu = (Get-AttrUnits $path.CU $i) * [decimal]$inputs.cmUnits
        $pu = (Get-AttrUnits $path.PU $i) * [decimal]$inputs.pnUnits
        $hp = [decimal]$path.HP[$i] * [decimal]$inputs.haePrice
        $cp = [decimal]$cmPrice[$i] * [decimal]$inputs.cmPrice
        $pp = [decimal]$pnPrice[$i] * [decimal]$inputs.pnPrice
        $licensedSales = [decimal]$path.Licensed[$i] * [decimal]$inputs.haePrice * [decimal]$inputs.haeUnits
        $licensedUnits = [decimal]0
        if ($licensedSales -gt 0) { $licensedUnits = $licensedSales / $hp }
        $remainingHae = Get-RemainingPool $remainingHae ([decimal]0.025) ([decimal]$haeAdds[$i]) ($hu + $licensedUnits)
        $remainingCm = Get-RemainingPool $remainingCm ([decimal]0.13) ([decimal]$cmAdds[$i]) $cu
        $remainingPn = Get-RemainingPool $remainingPn ([decimal]0.08) ([decimal]$pnAdds[$i]) $pu
        $hae = $hu * $hp
        $cm = $cu * $cp
        $pn = $pu * $pp
        $license = $licensedSales * [decimal]$inputs.rightsRoyalty
        $collab = [decimal]$path.Collab[$i]
        $haeDev = [decimal]$path.Hrd[$i]
        $attrDev = [decimal]$path.Crd[$i] + [decimal]$path.Prd[$i]
        $commonDev = [decimal]$path.Research[$i]
        $corp = [decimal]$path.Corp[$i]
        $haeField = [decimal]$path.HF[$i]
        $attrField = [decimal]$path.AF[$i]
        $sbc = [decimal]$path.Sbc[$i]
        $fixedCapex = [decimal]$path.EarlyCapex[$i]
        if ($i -eq 0) {
            # Revenue units are paid infusions after launch within P1. No FY2026 product sales.
            $collab = $collab * $nextYearFraction + $stubQ4.Revenue * $stubFraction
            $rdTotal = $haeDev + $attrDev + $commonDev
            $gaTotal = $corp + $haeField + $attrField
            $haeDev = $haeDev * $nextYearFraction + $stubQ4.Rd * $stubFraction * $haeDev / $rdTotal
            $attrDev = $attrDev * $nextYearFraction + $stubQ4.Rd * $stubFraction * $attrDev / $rdTotal
            $commonDev = $commonDev * $nextYearFraction + $stubQ4.Rd * $stubFraction * $commonDev / $rdTotal
            $corp = $corp * $nextYearFraction + $stubQ4.Ga * $stubFraction * $corp / $gaTotal
            $haeField = $haeField * $nextYearFraction + $stubQ4.Ga * $stubFraction * $haeField / $gaTotal
            $attrField = $attrField * $nextYearFraction + $stubQ4.Ga * $stubFraction * $attrField / $gaTotal
            $sbc = $sbc * $nextYearFraction + $stubQ4.Sbc * $stubFraction
            $fixedCapex = $fixedCapex * $nextYearFraction + $stubQ4.Capex * $stubFraction
        }
        $attr = $cm + $pn
        $direct = $hae + $attr
        if ($attr -gt 0) { $collab = [decimal]0 }
        if ($id -eq 'E' -and $period -eq 3) { $collab += [decimal]$inputs.pnTransitionSupport }
        $sales = $direct + $license + $collab
        $royaltyRate = [decimal]0.04
        $haeCost = $hu * [decimal]$path.HP[$i] * ([decimal]$haeCogs[$i] + [decimal]$inputs.cogsShift - $royaltyRate) + $royaltyRate * $hae
        $attrCost = ($cu * [decimal]$cmPrice[$i] + $pu * [decimal]$pnPrice[$i]) * ([decimal]$attrCogs[$i] + [decimal]$inputs.cogsShift - $royaltyRate) + $royaltyRate * $attr
        $inbound = [decimal]0
        $settlement = [decimal]0
        if ($id -eq 'F') {
            $inbound = $hae * [decimal]0.08 + $license * [decimal]0.15
            if ($i -eq 1) { $settlement = [decimal]$inputs.rightsSettlement }
        }
        if ($id -eq 'E' -and $period -eq 2) { $settlement = [decimal]28 }
        $rightsPurch = [decimal]$acquiredRights[$id][$i] * [decimal]$inputs.renewRightsScale
        $rightsDa = ($previousRights + $rightsPurch / 2) / $rightsLife
        $rights = $previousRights + $rightsPurch - $rightsDa
        $cogs = $haeCost + $attrCost + $inbound + $rightsDa
        $lifecycle = [decimal]$inputs.growTrialSpend * $direct * [decimal]$i / 9
        $research = ($haeDev + $attrDev + $commonDev + $lifecycle) * [decimal]$inputs.rdScale
        $haeSelling = ($haeField + $hae * [decimal]0.065) * [decimal]$inputs.salesScale
        $attrSelling = ($attrField + $attr * [decimal]0.10) * [decimal]$inputs.salesScale
        $sga = $corp + $haeSelling + $attrSelling
        $commercialShare = [decimal]$inputs.partnerShare * ($attr - $attrCost - $attrSelling - (($attrDev + [decimal]$inputs.growTrialSpend * $attr * [decimal]$i / 9) * [decimal]$inputs.rdScale))
        if ($attr -eq 0) { $commercialShare = [decimal]0 }
        # The collaboration line already reflects prelaunch development reimbursements.
        $ebit = $sales - $cogs - $research - $sga - $commercialShare - $settlement
        $ar = $direct * [decimal]$inputs.arDays / 365 + ($collab + $license) * [decimal]0.20
        $inventory = ($haeCost + $attrCost) * [decimal]100 / 365
        $prepaid = [decimal]18 + $direct * [decimal]0.005
        $ap = ($haeCost + $attrCost + $haeDev + $attrDev) * [decimal]50 / 365
        $accrued = ($research + $sga) * [decimal]45 / 365 + $direct * [decimal]0.026
        $wc = $ar + $inventory + $prepaid - $ap - $accrued
        $capex = $fixedCapex + $direct * [decimal]$inputs.capexMix
        $ownedDa = ($previousPpe + $capex / 2) / [decimal]$inputs.equipmentLife
        if ($i -eq 0) { $ownedDa = $ownedDa * $nextYearFraction + $stubQ4.Da * $stubFraction }
        if ($freeze -and $period -gt $path.Freeze) {
            $reference = $rows[$path.Freeze - 1]
            $level = $sales / $reference.Sales
            $ebit = $reference.Ebit * $level
            $capex = $reference.Capex * $level
            $rightsDa = $reference.RightsDa * $level
            $rights = $previousRights + $rightsPurch - $rightsDa
            $ownedDa = $reference.OwnedDa * $level
            $ar = $reference.Ar * $level
            $inventory = $reference.Inventory * $level
            $prepaid = $reference.Prepaid * $level
            $ap = $reference.Ap * $level
            $accrued = $reference.Accrued * $level
            $wc = $ar + $inventory + $prepaid - $ap - $accrued
        }
        $ownedDa = [Math]::Min($ownedDa,($previousPpe + $capex))
        $da = $ownedDa + $rightsDa
        $ppe = $previousPpe + $capex - $ownedDa
        $leasePaid = [decimal]$leaseCash[$i]
        if ($i -eq 0) { $leasePaid = $leasePaid * $nextYearFraction + $leaseStubCash }
        $leaseImputed = $previousLease * $leaseDiscount
        $leaseAdd = [decimal]$leaseAdds[$i]
        $lease = $previousLease + $leaseAdd + $leaseImputed - $leasePaid
        $rou = $previousRou + $leaseAdd + $leaseImputed - $leaseAccrual
        if ($lease -lt 0 -or $rou -lt 0) { throw "Negative lease balance in $id period $period" }
        $leaseInv = ($rou - $lease) - ($previousRou - $previousLease)
        $liquidityReserve = $reserve
        if (-not $path.Approved -and $period -ge 2 -and $period -lt 5) {
            $liquidityReserve = [Math]::Max($reserve,[decimal]$reported.faceDebt)
        }
        $otherInv = $leaseInv + $rightsPurch + $liquidityReserve - $previousReserve
        $changeWc = $wc - $previousWC
        $netInvest = $capex - $da + $changeWc + $otherInv
        $beginDebt = $debt
        $borrow = [decimal]0
        $fees = [decimal]0
        if ($period -lt 4) {
            $undrawn = [decimal]225
            if ($debt -gt [decimal]$reported.faceDebt) { $undrawn -= [decimal]75 }
            $fees = $undrawn * [decimal]0.005
            if ($period -eq 3) { $fees *= [decimal]105 / 365 }
        }
        if ($period -eq 1 -and $path.Approved -and -not $noBorrow) { $borrow = [decimal]75 }
        $coupon = $loanCoupon
        if ($period -gt 5) { $coupon = [decimal]$inputs.refinanceCoupon }
        if ($period -eq 5) { $fees += $debtWithExit * $initialFee + $debt * [decimal]0.015 }
        $interest = $beginDebt * $coupon + $fees
        $debt += $borrow
        if ($period -lt 5) { $debtWithExit = $debt }
        $ebt = $ebit - $interest
        $tax = Get-CashTax $book $ebt $ebit $year
        $ni = $ebt - $tax
        $flow = $ni - $netInvest + $borrow
        $equity += $ni - $flow
        $assets = $liquidityReserve + $ar + $inventory + $prepaid + $ppe + $rou + $rights + $restricted + $otherOperating
        $liabilities = $ap + $accrued + $lease + $debt
        $balanceResidual = $assets - $liabilities - $equity
        if ([Math]::Abs($balanceResidual) -gt [decimal]0.0000001) { throw "Nonbalancing schedule $id period $period ($balanceResidual)" }
        $discountFactor *= 1 + $discount
        $pv = $flow / $discountFactor
        $explicit += $pv
        $salesGrowth = $null
        if ($previousSales -gt 0) { $salesGrowth = $sales / $previousSales - 1 }
        $rows.Add([pscustomobject]@{
            P=$period; Year=$year; HUnits=$hu; HPrice=$hp; Hae=$hae; CUnits=$cu; CPrice=$cp; Cm=$cm; PUnits=$pu; PPrice=$pp; Pn=$pn
            HaePool=$remainingHae; CmPool=$remainingCm; PnPool=$remainingPn; LicensedUnits=$licensedUnits
            License=$license; Collab=$collab; Sales=$sales; Growth=$salesGrowth; Cogs=$cogs; Rd=$research; Sga=$sga; Share=$commercialShare
            Settlement=$settlement; Sbc=$sbc; Ebit=$ebit; Margin=$ebit/$sales; Interest=$interest; Tax=$tax; Ni=$ni
            Ar=$ar; Inventory=$inventory; Prepaid=$prepaid; Ap=$ap; Accrued=$accrued; WC=$wc; Ppe=$ppe; Rou=$rou; Lease=$lease; Rights=$rights
            Assets=$assets; Liabilities=$liabilities; Equity=$equity; Residual=$balanceResidual; Reserve=$liquidityReserve; Debt=$debt
            FedNol=$book.Old+$book.Fed; StateNol=$book.State; FCredit=$book.FCred; SCredit=$book.SCred
            Da=$da; OwnedDa=$ownedDa; RightsDa=$rightsDa; RightsPurch=$rightsPurch; Capex=$capex; WcInv=$changeWc; LeaseInv=$leaseInv; OtherInv=$otherInv; NetInv=$netInvest; Borrow=$borrow; Flow=$flow; Pv=$pv
        })
        $previousPpe = $ppe
        $previousWC = $wc
        $previousLease = $lease
        $previousRou = $rou
        $previousRights = $rights
        $previousReserve = $liquidityReserve
        $previousSales = $sales
    }
    $last = $rows[9]
    $returnOnNewCapital = $discount
    $terminalSales = $last.Sales * (1 + $growth)
    $terminalEbit = $last.Ebit * (1 + $growth)
    $terminalInterest = $debt * [decimal]$inputs.refinanceCoupon
    $terminalNopat = $terminalEbit * (1 - $statutory)
    $terminalNi = ($terminalEbit - $terminalInterest) * (1 - $statutory)
    $reinvest = ($growth / $returnOnNewCapital) * $terminalNopat
    $terminalDebt = $leverage * $reinvest
    if ($noBorrow) { $terminalDebt = [decimal]0 }
    $terminalFlow = $terminalNi - $reinvest + $terminalDebt
    $terminal = $terminalFlow / ($discount - $growth)
    $pvTerminal = $terminal / $discountFactor
    # Value temporary tax attributes after P10 as a dated stream, outside the perpetuity.
    $taxTail = [decimal]0
    $tailEbit = $terminalEbit
    $tailInterest = $terminalInterest
    for ($period = 11; $period -le 90; $period++) {
        if (($book.Old + $book.Fed + $book.State + $book.FCred + $book.SCred) -le [decimal]0.000001) { break }
        $discountFactor *= 1 + $discount
        $ebt = $tailEbit - $tailInterest
        $standardTax = (Get-Positive $ebt) * $statutory
        $actualTax = Get-CashTax $book $ebt $tailEbit (2026 + $period)
        $taxTail += (Get-Positive ($standardTax - $actualTax)) / $discountFactor
        $tailEbit *= 1 + $growth
        $tailInterest *= 1 + $growth
    }
    $total = $explicit + $pvTerminal + $taxTail + $excess
    return [pscustomobject]@{
        Id=$id; Rows=$rows; Gross=$total / $shares; Price=(Get-Positive $total) / $shares; Total=$total; ExplicitPV=$explicit
        Excess=$excess; TerminalPV=$pvTerminal; TaxTailPV=$taxTail; R=$returnOnNewCapital; TerminalSales=$terminalSales
        TerminalEbit=$terminalEbit; TerminalNopat=$terminalNopat; TerminalNi=$terminalNi; TerminalInterest=$terminalInterest
        Reinvest=$reinvest; ReinvestRatio=$growth/$returnOnNewCapital; TerminalDebt=$terminalDebt; TerminalFlow=$terminalFlow
        Terminal=$terminal; Freeze=$path.Freeze; P5Variance=$rows[4].Sales / [decimal]$researchEndpoints[$id][0] - 1
        P10Variance=$rows[9].Sales / [decimal]$researchEndpoints[$id][1] - 1
    }
}

if ((Get-Present 121 ([decimal]0.10) 2) -ne 100 -or ([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3) {
    throw 'Known case failed: 121 discounted for two periods at 10% must equal 100.'
}
$caseList = @{}
$weighted = [decimal]0
$weightSum = [decimal]0
foreach ($id in $probabilities.Keys) {
    $caseList[$id] = Get-Case $id $rate $false $false
    $weighted += $caseList[$id].Price * $probabilities[$id]
    $weightSum += $probabilities[$id]
}
if ($weightSum -ne 1) { throw 'Probabilities must sum to one.' }
if ($Mode -eq 'cases') { return $caseList }

$sensitivities = @{}
if (-not $SkipSensitivities) {
    foreach ($id in $probabilities.Keys) {
        $sensitivities[$id] = @(
            (Get-Case $id ($rate - [decimal]0.01) $false $false).Price,
            (Get-Case $id ($rate + [decimal]0.01) $false $false).Price,
            (Get-Case $id $rate $true $false).Price,
            (Get-Case $id $rate $false $true).Price
        )
    }
}
if ($Mode -eq 'objects') {
    return [pscustomobject]@{ Rate=$rate; G=$inputs.growth; Shares=$shares; Excess=$excess; Invested=$invested; Leverage=$leverage
        Liquid=$liquidToday; Bridge=$cashBridge; StartTaxLoss=$startTaxLoss; StartPpe=$startPpe; StartWC=$startWC
        StartRou=$startRou; StartLease=$startLease; Q3Capex=$q3Capex; Statutory=$statutory; Weighted=$weighted
        HistoricCapital=$historicCapital; HistoricalRoic=$historicalRoic; TtmSnapshotRoic=$ttmEbit/$invested
        Cases=$caseList; Sensitivities=$sensitivities; Probabilities=$probabilities; Names=$names; Inputs=$inputs }
}

if ($Mode -eq 'compact') {
    '| ID | P5 rev | P10 rev | P10 growth | Pre-fade margin | P10 margin | P10 net investment | P11 EBIT | P11 NOPAT | P11 NI | P11 investment | P11 borrow | P11 owner CF | PV explicit | PV terminal | PV tax tail | Unfloored/share |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($id in @('A','B','C','D','E','F')) {
        $case = $caseList[$id]
        $last = $case.Rows[9]
        '| {0} | {1:N1} | {2:N1} | {3:P1} | {4:P1} | {5:P1} | {6:N1} | {7:N1} | {8:N1} | {9:N1} | {10:N1} | {11:N1} | {12:N1} | {13:N1} | {14:N1} | {15:N1} | {16:N3} |' -f $id,$case.Rows[4].Sales,$last.Sales,$last.Growth,$case.Rows[$case.Freeze-1].Margin,$last.Margin,$last.NetInv,$case.TerminalEbit,$case.TerminalNopat,$case.TerminalNi,$case.Reinvest,$case.TerminalDebt,$case.TerminalFlow,$case.ExplicitPV,$case.TerminalPV,$case.TaxTailPV,$case.Gross
    }
    foreach ($id in @('A','B','C','D','E','F')) {
        ''
        '### {0} {1}' -f $id,$names[$id]
        ''
        '| P | HAE / CM / PN / other | Revenue | COGS / R&D / G&A / share + exit | EBIT (margin) | Interest / tax / NI | D&A / capex / dWC / other | Borrow / owner CF / PV | WC / PP&E + IP / net lease / debt | Assets / liabilities / equity |'
        '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $caseList[$id].Rows) {
            '| {0} | {1:N0}/{2:N0}/{3:N0}/{4:N0} | {5:N0} | {6:N0}/{7:N0}/{8:N0}/{9:N0} | {10:N0} ({11:P0}) | {12:N0}/{13:N0}/{14:N0} | {15:N0}/{16:N0}/{17:N0}/{18:N0} | {19:N0}/{20:N0}/{21:N0} | {22:N0}/{23:N0}/{24:N0}/{25:N0} | {26:N0}/{27:N0}/{28:N0} |' -f $row.P,$row.Hae,$row.Cm,$row.Pn,($row.Collab+$row.License),$row.Sales,$row.Cogs,$row.Rd,$row.Sga,($row.Share+$row.Settlement),$row.Ebit,$row.Margin,$row.Interest,$row.Tax,$row.Ni,$row.Da,$row.Capex,$row.WcInv,$row.OtherInv,$row.Borrow,$row.Flow,$row.Pv,$row.WC,($row.Ppe+$row.Rights),($row.Rou-$row.Lease),$row.Debt,$row.Assets,$row.Liabilities,$row.Equity
        }
    }
    return
}

'Known check passed: 121 at 10% for two periods discounts to 100.'
'r={0:P2}, g={1:P2}, shares={2:N6}m, excess={3:N3}m, IC={4:N3}m, L={5:P4}, weighted={6:N4}' -f $rate, $inputs.growth, $shares, $excess, $invested, $leverage, $weighted
foreach ($id in $probabilities.Keys) {
    $case = $caseList[$id]
    ''
    '### {0} {1}' -f $id,$names[$id]
    ''
    'Per share {0:N4}, unfloored {1:N4}. PV of explicit flows {2:N2}, PV terminal {3:N2}, finite tax PV {4:N2}.' -f $case.Price,$case.Gross,$case.ExplicitPV,$case.TerminalPV,$case.TaxTailPV
    if ($id -eq 'G') { 'Undiscounted recovery {0:N2}, debt payoff {1:N2}.' -f $case.Recovery,$case.DebtPayoff; continue }
    ''
    '| P | HAE | CM | PN | Royalty | Collab | Sales | Cost of sales | R&D | G&A | Partner | EBIT | Interest and fees | Tax | NI |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $case.Rows) {
        '| {0} | {1:N1} | {2:N1} | {3:N1} | {4:N1} | {5:N1} | {6:N1} | {7:N1} | {8:N1} | {9:N1} | {10:N1} | {11:N1} | {12:N1} | {13:N1} | {14:N1} |' -f $row.P,$row.Hae,$row.Cm,$row.Pn,$row.License,$row.Collab,$row.Sales,$row.Cogs,$row.Rd,$row.Sga,$row.Share,$row.Ebit,$row.Interest,$row.Tax,$row.Ni
    }
    ''
    '| P | D&A | Capex | WC investment | Other investment | Borrowing | Owner cash flow | PV |'
    '|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $case.Rows) {
        '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} |' -f $row.P,$row.Da,$row.Capex,$row.WcInv,$row.OtherInv,$row.Borrow,$row.Flow,$row.Pv
    }
    ''
    '| P | AR | Inventory | Prepaids | Payables | Accrued | PP&E | Bought IP | ROU | Lease | Assets | Liabilities | Op equity | Debt | Check |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $case.Rows) {
        '| {0} | {1:N2} | {2:N2} | {3:N2} | {4:N2} | {5:N2} | {6:N2} | {7:N2} | {8:N2} | {9:N2} | {10:N2} | {11:N2} | {12:N2} | {13:N2} | {14:N6} |' -f $row.P,$row.Ar,$row.Inventory,$row.Prepaid,$row.Ap,$row.Accrued,$row.Ppe,$row.Rights,$row.Rou,$row.Lease,$row.Assets,$row.Liabilities,$row.Equity,$row.Debt,$row.Residual
    }
    ''
    'P11 sales {0:N3}, EBIT {1:N3}, NOPAT {2:N3}, NI {3:N3}, investment {4:N3}, borrowing {5:N3}, owner CF {6:N3}, TV {7:N3}.' -f $case.TerminalSales,$case.TerminalEbit,$case.TerminalNopat,$case.TerminalNi,$case.Reinvest,$case.TerminalDebt,$case.TerminalFlow,$case.Terminal
}
if (-not $SkipSensitivities) {
    ''
    '| ID | Rate -100bp | Rate +100bp | No new borrowing | Pre-fade ratios |'
    '|---|---:|---:|---:|---:|'
    foreach ($id in $probabilities.Keys) {
        $s = $sensitivities[$id]
        '| {0} | {1:N4} | {2:N4} | {3:N4} | {4:N4} |' -f $id,$s[0],$s[1],$s[2],$s[3]
    }
}
