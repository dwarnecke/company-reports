param([switch]$Tables,[switch]$Compact,[switch]$Ranges,[switch]$Initial)

$ErrorActionPreference = 'Stop'
# USD millions except per-share, MW, rates and year fractions.
[decimal]$treasury = 0.0484
[decimal]$erp = 0.0462
$baseRate = $treasury + $erp
[decimal]$shares = 364.894246
$valuationDate = [datetime]'2026-12-15'
[decimal]$listedNonoperatingAsset = 7.8
# Latest filed balances and estimated cut-off bridge.
$aug = @{
    FaceDebt = 6721.605; FinanceLease = 45.947; CommonEquity = 1602.472
    # Series E-1, Series G and Macquarie noncontrolling preferred.
    PreferredAndProjectNci = 2192.175; OtherNci = 5.684
    PPandE = 6330.411; FinancedROU = 109.887; EquipmentUtilityAdvances = 560.523
    Cash = 2949.909; Restricted = 728.0
    Fy25DebtBook = 688.156; Fy25FinLease = 147.055; Fy25EquityAndPreferred = 633.725
    Fy26DebtBook = 4975.938; Fy26FinLease = 58.316; Fy26EquityAndPreferred = 3743.577
}
$cutoff = @{
    DebtIssued = 1490; DebtChanges = 0; CapexSinceAug = 2050; DepSinceAug = 125
    ExistingConstructionAndReserveCash = 2100; OtherOperatingAssets = 260
    OperatingCash = 55; NetOperatingWorkingCapital = 20
    Preferred = 2070; ParentPreferred = 86.3; NciOpening = 158.684
    CloudPrepayment = 328.2; CloudDeploymentCash = 245; JVOpening = 220
}
[decimal]$latestDebt = [decimal]$aug.FaceDebt + [decimal]$aug.FinanceLease
[decimal]$latestIC = $latestDebt + [decimal]$aug.CommonEquity + [decimal]$aug.PreferredAndProjectNci + [decimal]$aug.OtherNci - $listedNonoperatingAsset
$leverage = $latestDebt / $latestIC

# Key inputs are editable in this file or by the one-at-a-time sensitivity scanner.
$inputs = [ordered]@{
  Growth = 0.030; SignedRent = 1.000; NewRent = 1.57; InitialCompletion = 1.000
  BuildCost = 11.8; SiteCost = 0.155; TerminalSiteCost = 0.180
  ExpansionMW = 1.00; RefiRate = 0.076; CorpSBC = 0.013
  DepRate = 0.040; Maintain = 0.86; Nwc = 0.038; Tax = 0.245
  Nol = 250; ReserveCash = 2100; PrefExitPremium = 300; RecoveryAssets = 8350
  CloudRate = 19.4; CloudCashCost = 0.48; CloudCapital = 1.00; JVDistributable = 0.16; RecoveryParent = 165
}
# Direct ChronoScale cloud IT capacity and equipment additions, excluding the Odessa JV.
$cloudMW = @(24,46,49,46,42,39,37,36,36,36,36,36,36,36,36,36,36,36,36,36)
$cloudEquipmentCapex = @(880,240,170,310,330,220,195,190,190,195,200,205,210,215,220,225,230,235,240,245)
$cloudDepreciation = @(113,239,257,252,248,235,226,218,211,207,205,205,205,205,205,207,209,211,213,215)
$jvVolumeFraction = @(0.62,0.98,1,1,1,0.94,0.78,0.66,0.61,0.59,0.58,0.58,0.58,0.58,0.58,0.58,0.58,0.58,0.58,0.58)
$cloudPrepayOutstanding = @(222,132,55,0)
# Signed lease cohorts. Start dates are cash-billing estimates. Delta I = DF1.
# Each tuple: name, MW, normal first rent, delayed-case first rent, opening cash rent in $m/MW.
$cohorts = @(
 @('PF1 A',100,'2025-11-01','2025-11-01',1.63), @('PF1 B',75,'2026-07-01','2026-07-01',1.63),
 @('PF1 C',75,'2026-10-15','2026-10-15',1.63), @('PF1 D',150,'2027-06-01','2027-07-01',1.63),
 @('PF2 A',25,'2026-12-01','2026-12-01',1.48), @('PF2 B',75,'2027-02-01','2027-03-01',1.48),
 @('PF2 C',100,'2027-06-01','2027-08-01',1.48),
 @('PF3 A',150,'2027-11-15','2028-10-01',1.61), @('PF3 B',150,'2028-10-01','2040-01-01',1.61),
 @('DF1 A',150,'2027-09-15','2029-02-01',1.61), @('DF1 B',150,'2028-05-15','2032-11-01',1.61),
 @('DF2',210,'2028-06-15','2028-09-01',1.62),
 @('New A',75,'2028-06-15','2031-10-01',1.79), @('New B',75,'2028-10-15','2040-01-01',1.79)
)
$plans = [ordered]@{
  A = @{ Horizon=20; Prob=0.25; Fade=10; FY27Fit=320; FY27BuildShare=0.52; Add=@(0,120,420,650,870,380,330,300,270,240,220,210,200,190,180,170,160,155,150,145)
        Fit=@(640,650,520,480,430,390,360,340,320,300,285,275,265,255,250,245,240,235,230,225)
        Build=@(5750,5800,5500,7000,6750); Reserve=@(1.15,0.65,0.35,0.24,0.22); SiteShock=@(0,0,0,0,0) }
  B = @{ Horizon=10; Prob=0.40; Fade=6; FY27Fit=320; FY27BuildShare=0.54; Add=@(0,0,105,120,125,115,110,100,94,94)
        Fit=@(640,610,345,165,110,110,105,100,100,100)
        Build=@(5400,4420,1800,1470,1380); Reserve=@(1.15,0.65,0.30,0.22,0.19); SiteShock=@(0,0,0,0,0) }
  C = @{ Horizon=10; Prob=0.15; Fade=7; FY27Fit=320; FY27BuildShare=0.56; Add=@(0,0,15,52,104,113,112,106,86,82)
        Fit=@(640,570,325,160,115,115,105,100,100,100)
        Build=@(5200,4200,1290,1080,1330); Reserve=@(1.15,0.75,0.48,0.38,0.24); SiteShock=@(0,75,100,75,30) }
  D = @{ Horizon=10; Prob=0.15; Fade=7; FY27Fit=270; FY27BuildShare=0.56; Add=@(0,0,0,0,50,80,70,68,65,60)
        Fit=@(500,420,220,145,100,100,100,100,100,100)
        Build=@(3350,2180,1870,1480,1100); Reserve=@(1.05,0.50,0.32,0.22,0.19); SiteShock=@(110,145,90,55,30) }
 E = @{ Prob=0.05 }
}
# Pre-registered ranges.  Factor ranges reference the public anchor or the bridge.
$checks = [ordered]@{
 SignedRent=@(0.93,1.08); NewRent=@(1.25,1.97); InitialCompletion=@(0.88,1.08)
 BuildCost=@(10.8,14.0); SiteCost=@(0.115,0.20); TerminalSiteCost=@(0.14,0.23)
 ExpansionMW=@(0.64,1.27); RefiRate=@(0.066,0.0925); DepRate=@(0.032,0.053)
 Maintain=@(0.18,0.62); CorpSBC=@(0.009,0.024); Nwc=@(0.015,0.085)
 Tax=@(0.21,0.273); Nol=@(0,440.7); ReserveCash=@(1250,2900)
 PrefExitPremium=@(0,650); Growth=@(0.022,0.040); RecoveryAssets=@(6500,10400)
 CloudRate=@(15,23.5); CloudCashCost=@(0.39,0.58); CloudCapital=@(0.75,1.30); JVDistributable=@(0.04,0.23); RecoveryParent=@(55,1050)
}
if (([decimal]121/([decimal]1.1*[decimal]1.1)) -ne [decimal]100) { throw 'Discount self-test failed' }

function Get-BillingDays([datetime]$From, [datetime]$To, [datetime]$Start) {
    if ($Start -ge $To) { return [decimal]0 }
    if ($Start -le $From) { return [decimal]($To-$From).Days }
    return [decimal]($To-$Start).Days
}

function Get-Value([string]$Id, [decimal]$Rate, [hashtable]$Change, [switch]$NoBorrow, [switch]$Freeze) {
    $m = @{}
    foreach ($k in $inputs.Keys) { $m[$k] = [decimal]$inputs[$k] }
    if (-not $Initial) {
        $m.BuildCost = [decimal]12.15
        $m.NewRent = [decimal]1.60
        $m.DepRate = [decimal]0.0465
        $m.Maintain = [decimal]0.32
    }
    foreach ($k in $Change.Keys) { $m[$k] = [decimal]$Change[$k] }
    $plan = $plans[$Id]
    if ($Id -eq 'E') {
        # Net stressed enterprise realizations before financing claims.
        $projectAfterDebt = $m.RecoveryAssets - 650 - 510 - 7685
        $projectResidual = [decimal][math]::Max([decimal]0,($projectAfterDebt-2350))
        $guaranteeCall = [decimal][math]::Min([decimal]350,[decimal][math]::Max([decimal]0,(-$projectAfterDebt)))
        $rawResidual = $projectResidual + $m.RecoveryParent + $listedNonoperatingAsset - 625 - 76 - $guaranteeCall
        $perShare = $rawResidual / (1+$Rate) / (1+$Rate) / $shares
        return [pscustomobject]@{Id=$Id; Value=[decimal][math]::Max([decimal]0,$perShare); Raw=$perShare; Recovery=$rawResidual; Rows=@()}
    }
    $debt = $latestDebt + [decimal]$cutoff.DebtIssued + [decimal]$cutoff.DebtChanges
    $ppe = [decimal]$aug.PPandE+[decimal]$aug.FinancedROU+[decimal]$aug.EquipmentUtilityAdvances+[decimal]$cutoff.CapexSinceAug-[decimal]$cutoff.DepSinceAug
    $wc = [decimal]$cutoff.NetOperatingWorkingCapital-[decimal]$cutoff.CloudPrepayment
    $reserve = $m.ReserveCash
    $jvCarry = [decimal]$cutoff.JVOpening
    $other = [decimal]$cutoff.OtherOperatingAssets+[decimal]$cutoff.OperatingCash+$reserve+[decimal]$cutoff.CloudDeploymentCash+$jvCarry
    $projectPref = [decimal]$cutoff.Preferred
    $parentPref = [decimal]$cutoff.ParentPreferred
    $minority = [decimal]$cutoff.NciOpening
    $equity = $ppe + $wc + $other - $debt - $projectPref - $parentPref - $minority
    $nol = $m.Nol
    [decimal]$interestCarryforward = 0
    [decimal]$factor = 1
    [decimal]$pv = 0
    [decimal]$endExtra = 0
    $rows = @(for ($i=1; $i -le $plan.Horizon; $i++) {
        $from = $valuationDate.AddYears($i-1)
        $to = $valuationDate.AddYears($i)
        $days = [decimal]($to-$from).Days
        $addMW = [decimal]$plan.Add[$i-1] * $m.ExpansionMW
        $mid = $from.AddDays([int]($days/2))
        $ambitionRent = ($endExtra + $addMW * (Get-BillingDays $from $to $mid) / $days) * ($m.NewRent + [decimal]0.022*($i-1))
        $extraAverage = $endExtra + $addMW * (Get-BillingDays $from $to $mid) / $days
        $endExtra += $addMW
        [decimal]$signed = 0
        [decimal]$averageMW = $extraAverage
        [decimal]$endMW = $endExtra
        [decimal]$fy27Base = 0
        $fyEnd = [datetime]'2027-06-01'
        foreach ($phase in $cohorts) {
            $name,$capacity,$ordinary,$delayed,$ratePerMW = $phase
            $start = [datetime]$ordinary
            if ($Id -eq 'D') { $start = [datetime]$delayed }
            if ($start -gt $valuationDate -and $m.InitialCompletion -ne 1) {
                $start = $start.AddDays([int](([decimal]1-$m.InitialCompletion)*730))
            }
            $online = Get-BillingDays $from $to $start
            $billFactor = [decimal]1
            $rateFactor = [decimal]1
            if ($Id -eq 'C' -and $name.StartsWith('PF1')) {
                $billFactor = [decimal](@(1,0.83,0.62,0.74,0.85,0.94,0.97,1,1,1)[$i-1])
                $rateFactor = [decimal](@(1,0.89,0.81,0.82,0.85,0.88,0.90,0.91,0.92,0.93)[$i-1])
            }
            $cohortMW = [decimal]$capacity*$billFactor
            if ($i -gt 13) {
                $leaseYears = 15
                if ($name.StartsWith('New')) { $leaseYears = 18 }
                $expiry = $start.AddYears($leaseYears)
                if ($expiry -ge $from -and $expiry -lt $to) { $cohortMW *= [decimal]0.90 }
                elseif ($expiry -lt $from) { $cohortMW *= [decimal]0.97 }
            }
            $unitRent = [decimal]$ratePerMW*$m.SignedRent*$rateFactor
            # Flat/1% current schedule becomes 1.8% nominal on contract renewals in A.
            $markup = [decimal]1+[decimal]0.009*($i-1)
            if ($i -gt 10) { $markup += [decimal]0.010*($i-10) }
            $signed += $cohortMW*$online/$days*$unitRent*$markup
            $averageMW += $cohortMW*$online/$days
            if ($start -lt $to) { $endMW += $cohortMW }
            if ($i -eq 1) { $fy27Base += $cohortMW*(Get-BillingDays $from $fyEnd $start)/$days*$unitRent }
        }
        $rent = $signed+$ambitionRent
        $legacyKwh = [decimal]286 * [decimal]8760 * [decimal]0.90
        $legacyUtil = [decimal](@(1,.96,.92,.87,.85,.82,.79,.76,.73,.70)[[math]::Min(9,$i-1)])
        if ($i -gt 10) { $legacyUtil = [decimal]0.70 }
        $legacy = $legacyKwh*$legacyUtil*[decimal]0.068/1000
        if (($Id -eq 'C' -or $Id -eq 'D') -and $i -le 5) { $legacy *= [decimal]0.95 }
        $cloud = [decimal]78+[decimal]$cloudMW[$i-1]*$m.CloudRate
        $jvGross = [decimal]1250*[decimal]$jvVolumeFraction[$i-1]
        $jvIncome = [decimal]0.50*[decimal]0.11*$jvGross
        $jvCash = [decimal]0.50*$m.JVDistributable*$jvGross
        [decimal]$jvContribution = 0
        if ($i -eq 1) { $jvContribution = 170 }
        if ($jvCarry+$jvContribution+$jvIncome-$jvCash -lt 0) {
            $jvIncome = $jvCash-$jvCarry-$jvContribution
        }
        $jvCarry += $jvContribution+$jvIncome-$jvCash
        $fit = [decimal]$plan.Fit[$i-1]
        $recoveries = $rent*[decimal]0.053
        $hpc = $rent+$fit+$recoveries
        $revenue = $hpc+$legacy+$cloud
        # Property cost convergence, and costs that remain while space is dark or late.
        $fadeWeight = [decimal]0
        if ($i -gt $plan.Fade) { $fadeWeight = [decimal]($i-$plan.Fade)/[decimal]($plan.Horizon-$plan.Fade) }
        $siteRate = $m.SiteCost + ($m.TerminalSiteCost-$m.SiteCost)*$fadeWeight
        $siteShock = [decimal]0
        if ($i -le $plan.SiteShock.Count) { $siteShock = [decimal]$plan.SiteShock[$i-1] }
        $propertyCost = $rent*$siteRate+$siteShock
        $fitAndRecoveryCost = $fit*[decimal]0.95+$recoveries*[decimal]0.98
        $legacyCost = $legacy*([decimal]0.62+[decimal]0.07*([decimal]1-$legacyUtil))
        $cloudCost = $cloud*$m.CloudCashCost
        $corp = [decimal]95 + $revenue*[decimal]0.019
        $sbc = [decimal]30 + [decimal]55/([decimal]1+$i) + $revenue*$m.CorpSBC
        $landlordDep = ($averageMW*$m.BuildCost*$m.DepRate)+[decimal]20
        $cloudDep = [decimal]$cloudDepreciation[$i-1]*$m.CloudCapital
        $dep = $landlordDep+$cloudDep
        $ebit = $revenue-$propertyCost-$fitAndRecoveryCost-$legacyCost-$cloudCost-$corp-$sbc-$dep
        # New phases need less physical replacement. Through-life ratio approaches the
        # mature level as early systems age. The range shifts both levels by the same amount.
        $ageWeight = [decimal]([math]::Min(1,($i-1)/[decimal]14))
        if ($Initial) { $ageWeight = 0 }
        $maintenanceCapex = ($m.Maintain+[decimal]0.25*$ageWeight)*$landlordDep
        $deltaMW = [decimal]$plan.Add[$i-1]*$m.ExpansionMW
        if ($i -lt $plan.Add.Count) { $deltaMW = ([decimal]0.42*[decimal]$plan.Add[$i-1]+[decimal]0.58*[decimal]$plan.Add[$i])*$m.ExpansionMW }
        $buildCapex = $deltaMW*$m.BuildCost
        if ($i -le $plan.Build.Count) {
            # Plan includes signed completion and speculative additions only where authorized by the scenario.
            $baselineAdd = [decimal]$plan.Add[$i-1]
            if ($i -lt $plan.Add.Count) { $baselineAdd = [decimal]0.42*[decimal]$plan.Add[$i-1]+[decimal]0.58*[decimal]$plan.Add[$i] }
            $buildCapex = ([decimal]$plan.Build[$i-1]-$baselineAdd*[decimal]11.8)*$m.BuildCost/[decimal]11.8+$deltaMW*$m.BuildCost
        } elseif ($Id -eq 'D' -and $i -le 8) {
            $buildCapex += ([decimal](@(1250,860,750)[$i-6]))*$m.BuildCost/[decimal]11.8
        }
        $cloudCapex = [decimal]$cloudEquipmentCapex[$i-1]*$m.CloudCapital
        $capex = $buildCapex+$maintenanceCapex+$cloudCapex
        $nextWC = $m.Nwc*$revenue
        if ($i -le $cloudPrepayOutstanding.Count) { $nextWC -= [decimal]$cloudPrepayOutstanding[$i-1] }
        $working = $nextWC-$wc
        $nextReserve = $rent*[decimal]0.055
        if ($i -le $plan.Reserve.Count) { $nextReserve = [decimal]1000*[decimal]$plan.Reserve[$i-1] }
        # D's failed escrow is redeemed with the released cash and the nonescrow shortfall is funded.
        $redemption = [decimal]0
        if ($Id -eq 'D' -and $i -eq 1) { $redemption = [decimal]1490 }
        $nextOther = [decimal]210+$revenue*[decimal]0.044+$nextReserve+$jvCarry
        if ($i -eq 1) { $nextOther += [decimal]55 }
        $otherInv = $nextOther-$other
        # Late refurbishment and incremental efficiency investment converge to the
        # competitive steady-state capital needed to sustain growth. Hold this economic
        # planning benchmark fixed when changing just the discount rate.
        [decimal]$steadyCapexAdjustment = 0
        if ($fadeWeight -gt 0 -and -not $Freeze) {
            $steadyInvestment = $m.Growth/$baseRate*$ebit*(1-$m.Tax)
            $physicalInvestment = $capex-$dep+$working+$otherInv
            $steadyCapexAdjustment = ($steadyInvestment-$physicalInvestment)*$fadeWeight*$fadeWeight
            $capex += $steadyCapexAdjustment
        }
        if ($i -eq $plan.Fade) {
            $fadeMargin = $ebit/$revenue
            $fadeDep = $dep/$revenue
            $fadeCapex = $capex/$revenue
            $fadeWC = $nextWC/$revenue
        }
        if ($Freeze -and $i -gt $plan.Fade) {
            $ebit = $revenue*$fadeMargin
            $dep = $revenue*$fadeDep
            $capex = $revenue*$fadeCapex
            $nextWC = $revenue*$fadeWC
            $working = $nextWC-$wc
        }
        $netInv = $capex-$dep+$working+$otherInv
        [decimal]$netDebt = 0
        if (-not $NoBorrow) {
            # In D, a mandatory redemption removes that vintage entirely. No concurrent
            # replacement proceeds are assumed against its released escrow.
            # The equity-accounted affiliate funds separately. Its earnings, distributions,
            # and direct sponsor contribution do not support modeled debt at the group.
            $lendableNet = $netInv-$jvContribution-$jvIncome+$jvCash
            if ($redemption -gt 0) { $lendableNet += $reserve - $nextReserve }
            $netDebt = $leverage*$lendableNet
        }
        $netDebt -= $redemption
        $debtRate = [decimal]0.0775
        if ($i -ge 5) { $debtRate = $m.RefiRate }
        if (($Id -eq 'C' -or $Id -eq 'D') -and $i -ge 2 -and $i -le 7) { $debtRate += [decimal]0.0075 }
        $interest = $debt*$debtRate
        $ebt = $ebit-$interest
        $interestLimit = [decimal]0.30*[decimal][math]::Max([decimal]0,($ebit+$dep))
        $interestForTax = [decimal][math]::Min(($interest+$interestCarryforward),$interestLimit)
        $interestCarryforward += $interest-$interestForTax
        $taxable = [decimal][math]::Max([decimal]0,($ebit-$interestForTax))
        $use = [decimal][math]::Min($nol,$taxable*[decimal]0.8)
        $nol -= $use
        $tax = ($taxable-$use)*$m.Tax
        $netIncome = $ebt-$tax+$jvIncome
        [decimal]$projectDividend = 0
        [decimal]$pik = 0
        [decimal]$prefRepurchase = 0
        [decimal]$commonExitPremium = 0
        if ($projectPref -gt 0) {
            $projectDividend = $projectPref*[decimal]0.1275
            if ($i -le 5) { $pik = $projectDividend }
            if ($i -eq 6) {
                $prefRepurchase = $projectPref
                $commonExitPremium = $m.PrefExitPremium
            }
        }
        $minorityEarnings = [decimal]0.15*(([decimal][math]::Max([decimal]0,($cloud-$cloudCost-$cloudDep-$cloud*[decimal]0.055))*(1-$m.Tax))+$jvIncome)
        if ($i -le 6) {
            $eligible = [decimal]0.43*($rent-$propertyCost-$dep-$interest)
            $minorityEarnings += [decimal]0.15*[decimal][math]::Max([decimal]0,$eligible-$projectDividend)
        }
        $parentDividend = $parentPref*[decimal]0.09
        [decimal]$parentRedemption = 0
        if ($i -eq 1) { $parentRedemption = [decimal]14.75 }
        if ($i -eq 3) { $parentRedemption = $parentPref }
        $niCommon = $netIncome-$projectDividend-$parentDividend-$minorityEarnings
        $prefFunding = $pik-$prefRepurchase-$parentRedemption-$commonExitPremium
        $owner = $niCommon-$netInv+$netDebt+$prefFunding
        $factor *= 1+$Rate
        $pv += $owner/$factor
        $ppe += $capex-$dep
        $wc = $nextWC
        $other = $nextOther
        $reserve = $nextReserve
        $debt += $netDebt
        $projectPref += $pik-$prefRepurchase
        $parentPref -= $parentRedemption
        # The attached project common is included with the redeemable claim. ChronoScale's
        # minority remains. The premium on the attached project common reduces common book.
        $equity += $niCommon-$owner-$commonExitPremium
        $capital = $ppe+$wc+$other
        $errorBalance = $capital-$debt-$projectPref-$parentPref-$minority-$equity
        if ($errorBalance -gt [decimal]0.000001 -or $errorBalance -lt [decimal]-0.000001) {
            throw "Balance mismatch in $Id year $i : $errorBalance"
        }
        $stubRevenue = [decimal]0
        $stubCapex = [decimal]0
        if ($i -eq 1) {
            $stubRevenue = $fy27Base*[decimal]1.053+[decimal]$plan.FY27Fit+$legacy*[decimal]($fyEnd-$from).Days/$days+$cloud*[decimal]0.34
            $stubCapex = $buildCapex*[decimal]$plan.FY27BuildShare+$maintenanceCapex*[decimal]($fyEnd-$from).Days/$days+$cloudCapex*[decimal]0.62
        }
        [pscustomobject]@{ Period=$i; AvgMW=$averageMW; EndMW=$endMW; FY27Stub=$fy27Base; StubRevenue=$stubRevenue; StubCapex=$stubCapex; Rent=$rent; Fit=$fit; Recovery=$recoveries
           Legacy=$legacy; Cloud=$cloud; Revenue=$revenue; SiteOpex=$propertyCost; AncillaryCost=$fitAndRecoveryCost; LegacyOpex=$legacyCost
           CloudOpex=$cloudCost; Corp=$corp; SBC=$sbc; Dep=$dep; Ebit=$ebit; Margin=$ebit/$revenue; Interest=$interest
           Tax=$tax; NI=$netIncome; NCI=$minorityEarnings; PrefCharge=$projectDividend+$parentDividend; Common=$niCommon
           BuildCapex=$buildCapex; Maintenance=$maintenanceCapex; CloudCapex=$cloudCapex; SteadyCapexAdjustment=$steadyCapexAdjustment; JVIncome=$jvIncome; JVCash=$jvCash; Capex=$capex; WCInv=$working; OtherInv=$otherInv; NetInv=$netInv
           NetDebt=$netDebt; PrefFlow=$prefFunding; OCF=$owner; PV=$owner/$factor; PPandE=$ppe; WC=$wc; Other=$other
           IC=$capital; Debt=$debt; Pref=$projectPref+$parentPref; Minority=$minority; Equity=$equity; Check=$errorBalance; RemainingNOL=$nol }
    })
    $last = $rows[-1]
    $g = $m.Growth
    $terminalEBIT = $last.Ebit*(1+$g)
    $terminalNopat = $terminalEBIT*(1-$m.Tax)
    $terminalInterest = $last.Debt*$m.RefiRate
    $terminalTaxShield = [decimal][math]::Min($terminalInterest,[decimal]0.30*($terminalEBIT+$last.Dep*(1+$g)))
    $terminalTax = [decimal][math]::Max([decimal]0,($terminalEBIT-$terminalTaxShield))*$m.Tax
    $terminalNetIncome = $terminalEBIT-$terminalInterest-$terminalTax+($last.JVCash-$last.NCI)*(1+$g)
    $terminalReinvest = $g/$Rate*$terminalNopat
    if ($Freeze) {
        $terminalReinvest = ($last.Capex-$last.Dep)*(1+$g)+$last.WC*$g+$last.Other*$g
    }
    [decimal]$terminalBorrow = $leverage*$terminalReinvest
    if ($NoBorrow) { $terminalBorrow = 0 }
    $terminalOCF = $terminalNetIncome-$terminalReinvest+$terminalBorrow
    $pvTV = $terminalOCF/($Rate-$g)/$factor
    $raw = ($pv+$pvTV+$listedNonoperatingAsset)/$shares
    [pscustomobject]@{ Id=$Id; Value=[decimal][math]::Max([decimal]0,$raw); Raw=$raw; PVExplicit=$pv; PVTerminal=$pvTV;
       TerminalEBIT=$terminalEBIT; TerminalInterest=$terminalInterest; TerminalNI=$terminalNetIncome; Nopat=$terminalNopat
       TerminalReinvestment=$terminalReinvest; TerminalBorrow=$terminalBorrow; TerminalOCF=$terminalOCF; Rows=$rows }
}

function Write-Matrix([string]$Title, $Rows, [string[]]$Columns) {
    $Title
    '| '+($Columns -join ' | ')+' |'
    '| '+((@('---:')*$Columns.Count) -join ' | ')+' |'
    foreach ($row in $Rows) {
        $parts = foreach ($name in $Columns) {
            $item = $row.$name
            if ($name -eq 'Margin') { '{0:P1}' -f $item }
            elseif ($name -eq 'Period') { [string]$item }
            else { '{0:F0}' -f $item }
        }
        '| '+($parts -join ' | ')+' |'
    }
    ''
}
function Get-Weighted([hashtable]$Change) {
    [decimal]$total=0
    foreach ($id in $plans.Keys) { $total += (Get-Value $id $baseRate $Change).Value*[decimal]$plans[$id].Prob }
    return $total
}

$r1 = Get-Weighted @{}
'Rate {0:F4} | L {1:P6} | latest invested capital {2:F3} | Weighted {3:F4}' -f $baseRate,$leverage,$latestIC,$r1
$historicalIC25 = [decimal]$aug.Fy25DebtBook+[decimal]$aug.Fy25FinLease+[decimal]$aug.Fy25EquityAndPreferred
$historicalIC26 = [decimal]$aug.Fy26DebtBook+[decimal]$aug.Fy26FinLease+[decimal]$aug.Fy26EquityAndPreferred
$historicalRoic = [decimal]-236.462/(($historicalIC25+$historicalIC26)/2)
'Historical FY26 operating return {0:P3}; FY25 and FY26 funding bases {1:F3} and {2:F3}' -f $historicalRoic,$historicalIC25,$historicalIC26
foreach ($id in $plans.Keys) {
    $b = Get-Value $id $baseRate @{}
    $lo = Get-Value $id ($baseRate-[decimal]0.01) @{}
    $hi = Get-Value $id ($baseRate+[decimal]0.01) @{}
    $unlever = Get-Value $id $baseRate @{} -NoBorrow
    $frozen = Get-Value $id $baseRate @{} -Freeze
    'Value {0} | floored {1:F4} | raw {2:F4} | r-1 {3:F4} | r+1 {4:F4} | no new debt {5:F4} | freeze {6:F4}' -f $id,$b.Value,$b.Raw,$lo.Value,$hi.Value,$unlever.Value,$frozen.Value
    'Raw sensitivity {0} | {1:F4} | {2:F4} | {3:F4} | {4:F4}' -f $id,$lo.Raw,$hi.Raw,$unlever.Raw,$frozen.Raw
    if ($id -eq 'E') { 'Recovery residual {0:F1}' -f $b.Recovery; continue }
    $row5=$b.Rows[4]; $row10=$b.Rows[9]; $last=$b.Rows[-1]; $prev=$b.Rows[-2]
    'Path {0} | FY27 Stub {1:F2} | P5 {2:F2} | P10 {3:F2} | P{4} EBIT margin {5:P2} | growth {6:P2} | PV explicit {7:F1} | PV TV {8:F1} | Terminal EBIT {9:F1} | Terminal Interest {10:F1} | NOPAT {11:F1} | TNI {12:F1} | NIvest {13:F1} | TBorrow {14:F1} | TOCF {15:F1}' -f $id,$b.Rows[0].FY27Stub,$row5.Revenue,$row10.Revenue,$last.Period,$last.Margin,($last.Revenue/$prev.Revenue-1),$b.PVExplicit,$b.PVTerminal,$b.TerminalEBIT,$b.TerminalInterest,$b.Nopat,$b.TerminalNI,$b.TerminalReinvestment,$b.TerminalBorrow,$b.TerminalOCF
    $first = $b.Rows[0]
    'P1 split {0} | FY27/FY28 stub revenue {1:F2}/{2:F2} | FY27/FY28 stub capex {3:F2}/{4:F2} | FY27/FY28 stub rent {5:F2}/{6:F2}' -f $id,$first.StubRevenue,($first.Revenue-$first.StubRevenue),$first.StubCapex,($first.Capex-$first.StubCapex),$first.FY27Stub,($first.Rent-$first.FY27Stub)
    if ($Tables) {
        Write-Matrix "### $id revenue and operating income" $b.Rows @('Period','AvgMW','EndMW','Rent','Fit','Recovery','Legacy','Cloud','Revenue','SiteOpex','AncillaryCost','LegacyOpex','CloudOpex','Corp','SBC','Dep','Ebit','Margin')
        Write-Matrix "### $id equity cash flows" $b.Rows @('Period','Interest','Tax','NI','NCI','PrefCharge','Common','BuildCapex','Maintenance','CloudCapex','SteadyCapexAdjustment','JVIncome','JVCash','WCInv','OtherInv','NetDebt','PrefFlow','OCF','PV')
        Write-Matrix "### $id operating balance sheet" $b.Rows @('Period','PPandE','WC','Other','IC','Debt','Pref','Minority','Equity','Check')
    }
    if ($Compact) {
        '| P | IT MW average | Rent / fit-out / recovery / legacy / cloud | Revenue | D&A | SBC | EBIT / margin | Interest / tax | Net to common |'
        '|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $b.Rows) {
            '| {0} | {1:F0} | {2:F0} / {3:F0} / {4:F0} / {5:F0} / {6:F0} | {7:F0} | {8:F0} | {9:F0} | {10:F0} / {11:P1} | {12:F0} / {13:F0} | {14:F0} |' -f $row.Period,$row.AvgMW,$row.Rent,$row.Fit,$row.Recovery,$row.Legacy,$row.Cloud,$row.Revenue,$row.Dep,$row.SBC,$row.Ebit,$row.Margin,$row.Interest,$row.Tax,$row.Common
        }
        ''
        '| P | Capex / WC / other investment | Net debt / preferred flow | Owner CF / PV | End PP&E / WC / other | End debt / preferred and minority / common book |'
        '|---:|---:|---:|---:|---:|---:|'
        foreach ($row in $b.Rows) {
            '| {0} | {1:F0} / {2:F0} / {3:F0} | {4:F0} / {5:F0} | {6:F0} / {7:F0} | {8:F0} / {9:F0} / {10:F0} | {11:F0} / {12:F0} / {13:F0} |' -f $row.Period,$row.Capex,$row.WCInv,$row.OtherInv,$row.NetDebt,$row.PrefFlow,$row.OCF,$row.PV,$row.PPandE,$row.WC,$row.Other,$row.Debt,($row.Pref+$row.Minority),$row.Equity
        }
        ''
    }
}
if ($Ranges) {
    $effects = foreach ($name in $checks.Keys) {
        $l,$h = $checks[$name]
        $vLow = Get-Weighted @{$name=$l}
        $vHigh = Get-Weighted @{$name=$h}
        [pscustomobject]@{Input=$name; Low=$l; High=$h; WeightedLow=$vLow; WeightedHigh=$vHigh; Span=[math]::Abs([decimal]($vHigh-$vLow))}
    }
    foreach ($effect in ($effects | Sort-Object -Property Span -Descending)) {
        '{0} | {1} .. {2} | {3:F4} .. {4:F4} | span {5:F4}' -f $effect.Input,$effect.Low,$effect.High,$effect.WeightedLow,$effect.WeightedHigh,$effect.Span
    }
}
