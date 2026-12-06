$ErrorActionPreference = 'Stop'

# USD millions except per-share and per-mile amounts. Counts are in trucks.
$treasury = [decimal]0.0493
$erp = [decimal]0.0462
$shares = [decimal]2164.6161262307692307692307692
$fedTax = [decimal]0.21
$stateIncomeTax = [decimal]0.04
$texasFranchiseTax = [decimal]0.0075
$texasMarginCeiling = [decimal]0.70
$maxNolOffset = [decimal]0.80
$creditTaxFloor = [decimal]0.25
$creditExemption = [decimal]0.025
$camtRate = [decimal]0.15
$camtThreshold = [decimal]1000
$legacyNol = [decimal]2688
$legacyCredits = [decimal]248
$legacyTaxAvailability = [decimal]0.50
$prior2026LossAvailability = [decimal]0.75
$openingReserve = [decimal]100
$fundedDebt = [decimal]0
# Only operative if the funded-debt input is changed.
$interestRate = [decimal]0.1025

$sep = @{ Liquid = 1034; Restricted = 17; CurrentOpAssets = 27; CurrentOpLiab = 100; FixedOtherAssets = 42; FixedOtherLiab = 8; PPE = 189; Tech = 617; LeaseAsset = 81; LeaseLiab = 80 }
$q4 = @{ Days = 92; PastDays = 61; FutureDays = 31; CashUse = 250; Revenue = 3; Cost = 12; RD = 205; SGA = 50; SBC = 57; Capex = 58; PPE_DA = 7; OtherIncome = 10 }
$p1NextDays = [decimal]334 / [decimal]365
$nineMonthPretaxLoss = [decimal]727
# FY2024 and FY2025 operating asset and liability groups, already excluding restricted cash.
$fy24 = @{ NonCashCurrentAndOtherAssets = 58; PPE = 104; Tech = 617; LeaseAsset = 120; CurrentOpLiab = 89; LeaseLiab = 121; OtherLiab = 5 }
$fy25 = @{ NonCashCurrentAndOtherAssets = 65; PPE = 103; Tech = 617; LeaseAsset = 85; CurrentOpLiab = 100; LeaseLiab = 84; OtherLiab = 4; EBIT = -901 }
$historyPretaxLoss = @(796, 748, 816)

# Period 1 inputs below represent annualized Jan-Nov 2027 activity and are prorated.
# Periods 2-10 represent each full forecast year. Costs are inclusive of SBC.
# RoadCost and KitCost are USD per operated mile and include ordinary D&A.
# FixedCost is direct dispatch, standby, and field-service overhead.
# PropertyDA excludes operating lease expense. TechAmort is separately added to cost.
$cases = [ordered]@{
    A = @{
        Probability = 0.25; G = 0.025; MoatR = 0.1217; Impairment = 0; AssetRatio = 0.165; LiabilityRatio = 0.105
        Weigh5 = 3500; Weigh10 = 9200
        TTrucks = @(290,460,450,410,380,340,325,310,300,300); TMiles = @(178,192,197,200,202,205,205,205,205,205)
        TBilled = @(.80,.82,.84,.85,.86,.86,.86,.86,.86,.86); TPrice = @(1.98,2,2.02,2.04,2.06,2.08,2.09,2.10,2.11,2.12)
        DTrucks = @(130,1450,3900,7800,13200,20400,27800,35100,40500,41500); DMiles = @(194,205,213,218,224,228,232,235,238,240)
        DBilled = @(.84,.86,.87,.88,.89,.90,.90,.90,.90,.90); DPrice = @(.90,.91,.91,.90,.89,.89,.88,.87,.85,.85)
        RoadCost = @(1.52,1.47,1.43,1.40,1.37,1.35,1.34,1.34,1.35,1.36)
        KitCost = @(.72,.61,.52,.45,.39,.36,.34,.335,.34,.35)
        FixedCost = @(25,34,42,48,55,67,80,94,108,112)
        RD = @(850,875,910,945,980,1015,1055,1100,1150,1180); SGA = @(210,230,255,295,345,410,490,580,655,690)
        SBC = @(229,242,265,287,310,335,360,385,410,425)
        Capex = @(182,130,145,160,185,230,292,365,450,535)
        PropertyDA = @(43,66,80,98,119,139,162,187,211,235)
        TechAmort = @(2,10,30,65,95,125,140,110,40,0)
        Prepayments = @(24,22,20,18,15,12,10,8,6,5); PayrollAccrual = @(93,94,97,100,105,110,120,130,140,145)
        Reserve = @(100,100,100,100,100,100,100,100,100,100); LeaseLiability = @(80,83,86,90,93,97,102,106,110,112)
    }
    B = @{
        Probability = 0.35; G = 0.025; MoatR = 0; Impairment = 0; AssetRatio = 0.16; LiabilityRatio = 0.10
        Weigh5 = 760; Weigh10 = 3000
        TTrucks = @(240,395,420,375,340,310,290,270,260,260); TMiles = @(172,185,190,194,196,198,200,200,200,201)
        TBilled = @(.79,.81,.82,.83,.84,.84,.84,.84,.84,.84); TPrice = @(1.96,1.98,2,2.01,2.02,2.03,2.04,2.05,2.06,2.06)
        DTrucks = @(80,530,1220,2380,4030,6550,9050,11650,14350,14820); DMiles = @(186,195,200,205,210,213,215,217,219,220)
        DBilled = @(.82,.84,.85,.86,.87,.88,.88,.88,.88,.88); DPrice = @(.85,.84,.82,.79,.76,.74,.72,.71,.68,.68)
        RoadCost = @(1.55,1.50,1.47,1.44,1.42,1.40,1.39,1.40,1.42,1.43)
        KitCost = @(.75,.65,.55,.48,.41,.37,.34,.32,.315,.315)
        FixedCost = @(23,29,33,36,41,45,50,54,59,61)
        RD = @(800,730,625,540,490,455,450,465,485,500); SGA = @(195,182,168,154,151,153,160,172,186,191)
        SBC = @(217,203,179,154,137,122,116,119,124,127)
        Capex = @(148,110,98,91,90,100,119,138,154,166)
        PropertyDA = @(40,62,72,78,83,89,97,108,118,126)
        TechAmort = @(1,5,18,38,64,96,126,157,112,0)
        Prepayments = @(23,19,17,15,13,11,10,8,7,6); PayrollAccrual = @(88,77,66,61,57,56,56,56,58,60)
        Reserve = @(100,100,100,100,100,100,100,100,100,100); LeaseLiability = @(80,79,78,77,78,80,83,87,91,92)
    }
    C = @{
        Probability = 0.20; G = 0.020; MoatR = 0; Impairment = 500; AssetRatio = 0.115; LiabilityRatio = 0.075
        Weigh5 = 140; Weigh10 = 420
        TTrucks = @(145,225,320,455,560,700,840,970,1050,1068); TMiles = @(145,151,156,161,165,170,172,174,174,174)
        TBilled = @(.79,.80,.81,.82,.83,.84,.85,.85,.85,.85); TPrice = @(1.95,1.93,1.91,1.90,1.90,1.91,1.91,1.92,1.92,1.93)
        DTrucks = @(0,0,0,0,0,0,0,0,0,0); DMiles = @(0,0,0,0,0,0,0,0,0,0)
        DBilled = @(0,0,0,0,0,0,0,0,0,0); DPrice = @(0,0,0,0,0,0,0,0,0,0)
        RoadCost = @(1.57,1.48,1.40,1.32,1.28,1.26,1.25,1.25,1.25,1.27)
        KitCost = @(0,0,0,0,0,0,0,0,0,0); FixedCost = @(16,12,10,9,8,8,8,9,10,10)
        RD = @(425,130,55,34,26,24,24,25,26,27); SGA = @(138,49,31,23,20,20,21,23,25,26)
        SBC = @(143,45,20,12,10,9,9,9,10,10)
        Capex = @(74,24,23,24,24,29,31,34,34,35)
        PropertyDA = @(41,46,44,40,36,34,32,31,31,32)
        TechAmort = @(2,5,9,13,17,21,22,23,5,0)
        Prepayments = @(20,16,13,12,10,9,8,8,8,8); PayrollAccrual = @(66,42,31,26,22,20,20,21,22,22)
        Reserve = @(100,78,58,46,38,35,35,35,35,35); LeaseLiability = @(80,68,55,46,38,35,34,34,34,34)
    }
}
$distress = @{ Probability = 0.20; DistributionYear = 2; RunwayCashUse = 800; RestrictedRecovery = 10; OtherAssetRecovery = 30; PPERecovery = 65; IPRecovery = 35; OperatingClaims = 92; LeaseExit = 45; PurchaseExit = 32; WindDown = 50 }
$preFade = 8

if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3 -or
    ([decimal]121 / ([decimal]1.10 * [decimal]1.10)) -ne [decimal]100) {
    throw 'Decimal arithmetic check failed.'
}
Write-Output 'Decimal checks: 0.1 + 0.2 = 0.3 and 121 discounted twice at 10% = 100.'

function Lower([decimal]$a, [decimal]$b) { if ($a -lt $b) { $a } else { $b } }
function Higher([decimal]$a, [decimal]$b) { if ($a -gt $b) { $a } else { $b } }
function Rounded([decimal]$value, [string]$format = '0.00') { $value.ToString($format, [Globalization.CultureInfo]::InvariantCulture) }
function Discount([decimal]$rate, [int]$years) {
    $factor = [decimal]1
    for ($year = 1; $year -le $years; $year++) { $factor *= [decimal]1 + $rate }
    [decimal]1 / $factor
}
function HistoryCapital($row) {
    $openingReserve + [decimal]$row.NonCashCurrentAndOtherAssets + [decimal]$row.PPE + [decimal]$row.Tech + [decimal]$row.LeaseAsset -
        [decimal]$row.CurrentOpLiab - [decimal]$row.LeaseLiab - [decimal]$row.OtherLiab
}

$r = $treasury + $erp
$pastFraction = [decimal]$q4.PastDays / [decimal]$q4.Days
$futureFraction = [decimal]$q4.FutureDays / [decimal]$q4.Days
$valuationCash = [decimal]$sep.Liquid - [decimal]$q4.CashUse * $pastFraction
$excess = $valuationCash - $openingReserve
$openingPPE = [decimal]$sep.PPE + ([decimal]$q4.Capex - [decimal]$q4.PPE_DA) * $pastFraction
$openingWC = $openingReserve + [decimal]$sep.CurrentOpAssets - [decimal]$sep.CurrentOpLiab
$sepInvestedCapital = $openingWC + [decimal]$sep.PPE + [decimal]$sep.Tech + [decimal]$sep.LeaseAsset - [decimal]$sep.LeaseLiab + [decimal]$sep.FixedOtherAssets - [decimal]$sep.FixedOtherLiab
$openingCapital = $sepInvestedCapital + $openingPPE - [decimal]$sep.PPE
$l = $fundedDebt / $sepInvestedCapital
$prior2026PretaxLoss = $nineMonthPretaxLoss + $pastFraction * ([decimal]$q4.Cost + [decimal]$q4.RD + [decimal]$q4.SGA - [decimal]$q4.Revenue - [decimal]$q4.OtherIncome)
$historicalCapital24 = HistoryCapital $fy24
$historicalCapital25 = HistoryCapital $fy25
$historicalROIC = [decimal]$fy25.EBIT / (($historicalCapital24 + $historicalCapital25) / [decimal]2)

function Model($case, [decimal]$rate, [decimal]$debtShare, $freeze) {
    $ppe = $openingPPE
    $tech = [decimal]$sep.Tech
    $working = $openingWC
    $equity = $openingCapital - $fundedDebt
    $debt = $fundedDebt
    $oldNol = $legacyNol * $legacyTaxAvailability
    $newNol = $prior2026PretaxLoss * $prior2026LossAvailability
    $credits = $legacyCredits * $legacyTaxAvailability
    $fsNol = $prior2026PretaxLoss
    foreach ($loss in $historyPretaxLoss) { $fsNol += [decimal]$loss }
    $afsHistory = [Collections.Generic.List[decimal]]::new()
    $afsHistory.Add(-[decimal]$historyPretaxLoss[1])
    $afsHistory.Add(-[decimal]$historyPretaxLoss[2])
    $afsHistory.Add(-$prior2026PretaxLoss)
    $camtCredit = [decimal]0
    $camtApplicable = $false
    $previousRevenue = [decimal]0
    $pvTotal = [decimal]0
    $rows = [Collections.Generic.List[object]]::new()

    for ($i = 0; $i -lt 10; $i++) {
        $period = $i + 1
        $scale = [decimal]1
        if ($period -eq 1) { $scale = $p1NextDays }
        $tMiles = [decimal]$case.TTrucks[$i] * [decimal]$case.TMiles[$i] * $scale / [decimal]1000
        $dMiles = [decimal]$case.DTrucks[$i] * [decimal]$case.DMiles[$i] * $scale / [decimal]1000
        $tRevenue = $tMiles * [decimal]$case.TBilled[$i] * [decimal]$case.TPrice[$i]
        $dRevenue = $dMiles * [decimal]$case.DBilled[$i] * [decimal]$case.DPrice[$i]
        $cost = $tMiles * [decimal]$case.RoadCost[$i] + $dMiles * [decimal]$case.KitCost[$i] + [decimal]$case.FixedCost[$i] * $scale
        $rd = [decimal]$case.RD[$i] * $scale
        $sga = [decimal]$case.SGA[$i] * $scale
        $sbc = [decimal]$case.SBC[$i] * $scale
        $capex = [decimal]$case.Capex[$i] * $scale
        $propertyDA = [decimal]$case.PropertyDA[$i] * $scale
        $techDA = [decimal]$case.TechAmort[$i]
        $impairment = [decimal]0
        if ($period -eq 1) {
            $tRevenue += [decimal]$q4.Revenue * $futureFraction
            $cost += [decimal]$q4.Cost * $futureFraction
            $rd += [decimal]$q4.RD * $futureFraction
            $sga += [decimal]$q4.SGA * $futureFraction
            $sbc += [decimal]$q4.SBC * $futureFraction
            $capex += [decimal]$q4.Capex * $futureFraction
            $propertyDA += [decimal]$q4.PPE_DA * $futureFraction
            $impairment = [decimal]$case.Impairment
        }
        $revenue = $tRevenue + $dRevenue
        $cost += $techDA
        $minCash = [decimal]$case.Reserve[$i]
        $currentAssets = [decimal]$case.Prepayments[$i] + [decimal]$case.AssetRatio * $revenue
        $currentLiab = [decimal]$case.PayrollAccrual[$i] + [decimal]$case.LiabilityRatio * $revenue
        if ($null -ne $freeze -and $period -gt $preFade) {
            $cost = $freeze.Cost / $freeze.Revenue * $revenue
            $rd = $freeze.RD / $freeze.Revenue * $revenue
            $sga = $freeze.SGA / $freeze.Revenue * $revenue
            $sbc = $freeze.SBC / $freeze.Revenue * $revenue
            $capex = $freeze.Capex / $freeze.Revenue * $revenue
            $propertyDA = $freeze.DA / $freeze.Revenue * $revenue - $techDA
            $currentAssets = $freeze.WC / $freeze.Revenue * $revenue - $minCash + $currentLiab
        }
        $nextWC = $minCash + $currentAssets - $currentLiab
        $deltaWC = $nextWC - $working
        $interest = $debt * $interestRate
        $ebit = $revenue - $cost - $rd - $sga
        $gross = $revenue - $cost
        $pretax = $ebit - $interest
        # Judgment: historical acquired-tech amortization does not reduce taxable income.
        $regularTaxBase = $pretax + $techDA
        if ([decimal]$case.Impairment -gt 0) {
            $stateTax = $texasFranchiseTax * (Higher 0 (Lower ($revenue * $texasMarginCeiling) $gross))
        } else {
            $stateTax = $stateIncomeTax * (Higher 0 $regularTaxBase)
        }
        $regularTaxBase -= $stateTax
        if ($period -eq 10) { $oldNol = [decimal]0 }
        $nolUsed = [decimal]0
        $creditUsed = [decimal]0
        $federal = [decimal]0
        $afs = $pretax - $stateTax - $impairment
        $priorAfsAverage = ($afsHistory[$afsHistory.Count - 1] + $afsHistory[$afsHistory.Count - 2] + $afsHistory[$afsHistory.Count - 3]) / [decimal]3
        if ($priorAfsAverage -gt $camtThreshold) { $camtApplicable = $true }
        $tentativeMinTax = [decimal]0
        if ($afs -lt 0) {
            $fsNol -= $afs
        } else {
            $fsOffset = Lower $fsNol ($afs * $maxNolOffset)
            $fsNol -= $fsOffset
            if ($camtApplicable) { $tentativeMinTax = ($afs - $fsOffset) * $camtRate }
        }
        $afsHistory.Add($afs)
        if ($regularTaxBase -lt 0) {
            $newNol -= $regularTaxBase
        } else {
            $nolUsed = Lower ($oldNol + $newNol) ($regularTaxBase * $maxNolOffset)
            $oldUsed = Lower $oldNol $nolUsed
            $oldNol -= $oldUsed
            $newNol -= $nolUsed - $oldUsed
            $federal = ($regularTaxBase - $nolUsed) * $fedTax
            $creditLimit = Higher 0 ($federal - (Higher $tentativeMinTax ((Higher 0 ($federal - $creditExemption)) * $creditTaxFloor)))
            $creditUsed = Lower $credits $creditLimit
            $credits -= $creditUsed
            $federal -= $creditUsed
        }
        if ($tentativeMinTax -gt $federal) {
            $camtCredit += $tentativeMinTax - $federal
            $federal = $tentativeMinTax
        } elseif ($camtCredit -gt 0) {
            $priorCamtUsed = Lower $camtCredit ($federal - $tentativeMinTax)
            $camtCredit -= $priorCamtUsed
            $federal -= $priorCamtUsed
        }
        $tax = $stateTax + $federal
        $netIncome = $pretax - $tax
        $da = $propertyDA + $techDA
        $otherReinvest = [decimal]0
        $netInvestment = $capex - $da + $deltaWC + $otherReinvest
        $newBorrowing = Higher (-$debt) ($debtShare * $netInvestment)
        $ownerFlow = $netIncome - $netInvestment + $newBorrowing
        $debt += $newBorrowing
        $ppe += $capex - $propertyDA
        $tech -= $techDA + $impairment
        $working = $nextWC
        $leaseLiab = [decimal]$case.LeaseLiability[$i]
        $leaseAsset = $leaseLiab + [decimal]$sep.LeaseAsset - [decimal]$sep.LeaseLiab
        $assets = $minCash + $currentAssets + $ppe + $tech + $leaseAsset + [decimal]$sep.FixedOtherAssets
        $opLiab = $currentLiab + $leaseLiab + [decimal]$sep.FixedOtherLiab
        $equity += $netIncome - $impairment - $ownerFlow
        $balanceGap = $assets - $opLiab - $debt - $equity
        if ($balanceGap -gt [decimal]0.000001 -or $balanceGap -lt [decimal]-0.000001 -or $ppe -lt 0 -or $tech -lt 0) {
            throw "Unbalanced model at period $period, gap $balanceGap, PPE $ppe, tech $tech."
        }
        $growth = [decimal]0
        if ($period -gt 1) { $growth = $revenue / $previousRevenue - [decimal]1 }
        $previousRevenue = $revenue
        $discount = Discount $rate $period
        $pv = $ownerFlow * $discount
        $pvTotal += $pv
        $rows.Add([pscustomobject]@{
            P = $period; TR = $tRevenue; DR = $dRevenue; Revenue = $revenue; Growth = $growth; Cost = $cost; Gross = $gross
            RD = $rd; SGA = $sga; SBC = $sbc; EBIT = $ebit; Margin = $ebit / $revenue; Interest = $interest
            Tax = $tax; Fed = $federal; State = $stateTax; CAMT = $tentativeMinTax; NolUsed = $nolUsed; CreditUsed = $creditUsed
            NI = $netIncome; Impair = $impairment; BookNI = $netIncome - $impairment; DA = $da; Capex = $capex
            DeltaWC = $deltaWC; WC = $nextWC; OtherReinvest = $otherReinvest; NetInv = $netInvestment
            Borrow = $newBorrowing; Owner = $ownerFlow; DF = $discount; PV = $pv
            Cash = $minCash; OtherCA = $currentAssets; PPE = $ppe; Tech = $tech; ROU = $leaseAsset; Assets = $assets
            OtherCL = $currentLiab; Lease = $leaseLiab; OL = $opLiab; Debt = $debt; Equity = $equity
            NolEnd = $oldNol + $newNol; CreditsEnd = $credits; CamtCreditEnd = $camtCredit
        })
    }
    $last = $rows[9]
    $g = [decimal]$case.G
    $return = $rate
    if ([decimal]$case.MoatR -gt 0) { $return = [decimal]$case.MoatR }
    if ($g -ge $rate -or $g -ge $return) { throw 'Invalid terminal growth.' }
    $rev11 = $last.Revenue * ([decimal]1 + $g)
    $ebit11 = $last.Margin * $rev11
    $interest11 = $last.Debt * $interestRate
    if ([decimal]$case.Impairment -gt 0) {
        $state11 = $texasFranchiseTax * (Higher 0 (Lower ($rev11 * $texasMarginCeiling) ($last.Gross * ([decimal]1 + $g))))
    } else {
        $state11 = $stateIncomeTax * (Higher 0 $ebit11)
    }
    $nopat11 = $ebit11 - $state11 - $fedTax * (Higher 0 ($ebit11 - $state11))
    $net11 = $ebit11 - $interest11 - $state11 - $fedTax * (Higher 0 ($ebit11 - $interest11 - $state11))
    $netInv11 = $g / $return * $nopat11
    $borrow11 = $debtShare * $netInv11
    $flow11 = $net11 - $netInv11 + $borrow11
    $terminal = $flow11 / ($rate - $g)
    $pvTerminal = $terminal * $last.DF
    $raw = $pvTotal + $pvTerminal + $excess
    [pscustomobject]@{
        Rows = $rows; R = $return; G = $g; ReinvestRate = $g / $return; Rev11 = $rev11; EBIT11 = $ebit11
        NOPAT11 = $nopat11; NI11 = $net11; NetInv11 = $netInv11; Owner11 = $flow11; TV = $terminal
        PVFlows = $pvTotal; PVTV = $pvTerminal; Raw = $raw; RawPS = $raw / $shares; Price = (Higher 0 $raw) / $shares
    }
}

function PrintRows($rows, [string[]]$columns, [string[]]$percentColumns = @()) {
    Write-Output ('| ' + ($columns -join ' | ') + ' |')
    Write-Output ('| ' + ((@('---') * $columns.Count) -join ' | ') + ' |')
    foreach ($row in $rows) {
        $values = foreach ($column in $columns) {
            if ($column -eq 'P') { $row.P }
            elseif ($percentColumns -contains $column) { (Rounded ($row.$column * [decimal]100) '0.0') + '%' }
            elseif ($column -eq 'DF') { Rounded $row.$column '0.0000' }
            else { Rounded $row.$column '0.0' }
        }
        Write-Output ('| ' + ($values -join ' | ') + ' |')
    }
}

Write-Output "Rate $r; shares $shares; unrestricted at valuation $valuationCash; excess $excess; L $l."
Write-Output "October-November cash use $([decimal]$q4.CashUse * $pastFraction); open PPE $openingPPE; open WC $openingWC; September invested capital $sepInvestedCapital; open operating equity $openingCapital."
Write-Output "FY2024/2025 invested capital $historicalCapital24 / $historicalCapital25; FY2025 ROIC $historicalROIC."
Write-Output "Usable federal NOL at valuation $($legacyNol * $legacyTaxAvailability + $prior2026PretaxLoss * $prior2026LossAvailability); federal credits $($legacyCredits * $legacyTaxAvailability)."
$weighted = [decimal]0
$probabilityTotal = [decimal]$distress.Probability
foreach ($entry in $cases.GetEnumerator()) {
    $value = Model $entry.Value $r $l $null
    $down = Model $entry.Value ($r - [decimal]0.01) $l $null
    $up = Model $entry.Value ($r + [decimal]0.01) $l $null
    $noDebt = Model $entry.Value $r 0 $null
    $held = Model $entry.Value $r $l $value.Rows[$preFade - 1]
    Write-Output "CASE $($entry.Key)"
    PrintRows $value.Rows @('P','TR','DR','Revenue','Growth','Gross','RD','SGA','SBC','EBIT','Margin','Tax','NI') @('Growth','Margin')
    PrintRows $value.Rows @('P','DA','Capex','DeltaWC','NetInv','Owner','DF','PV','Fed','State','NolUsed','CreditUsed')
    PrintRows $value.Rows @('P','Cash','OtherCA','PPE','Tech','ROU','Assets','OtherCL','Lease','OL','Debt','Equity')
    Write-Output ("Weigh deltas P5/P10: " + (Rounded ($value.Rows[4].Revenue / [decimal]$entry.Value.Weigh5 - [decimal]1) '0.0000') + " / " + (Rounded ($value.Rows[9].Revenue / [decimal]$entry.Value.Weigh10 - [decimal]1) '0.0000'))
    foreach ($key in @('G','R','ReinvestRate','Rev11','EBIT11','NOPAT11','NI11','NetInv11','Owner11','TV','PVFlows','PVTV','Raw','RawPS','Price')) {
        Write-Output "$key $(Rounded $value.$key '0.0000')"
    }
    $last = $value.Rows[9]
    Write-Output "P10 remaining NOL $(Rounded $last.NolEnd); credits $(Rounded $last.CreditsEnd); prior CAMT credit $(Rounded $last.CamtCreditEnd); tentative CAMT $(Rounded $last.CAMT)."
    Write-Output "Rate down $(Rounded $down.Price '0.0000') raw $(Rounded $down.RawPS '0.0000'); rate up $(Rounded $up.Price '0.0000') raw $(Rounded $up.RawPS '0.0000'); no new debt $(Rounded $noDebt.Price '0.0000') raw $(Rounded $noDebt.RawPS '0.0000'); held $(Rounded $held.Price '0.0000') raw $(Rounded $held.RawPS '0.0000')."
    $weighted += [decimal]$entry.Value.Probability * $value.Price
    $probabilityTotal += [decimal]$entry.Value.Probability
}
$grossRecovery = $valuationCash - [decimal]$distress.RunwayCashUse + [decimal]$distress.RestrictedRecovery + [decimal]$distress.OtherAssetRecovery + [decimal]$distress.PPERecovery + [decimal]$distress.IPRecovery
$claims = [decimal]$distress.OperatingClaims + [decimal]$distress.LeaseExit + [decimal]$distress.PurchaseExit + [decimal]$distress.WindDown + $fundedDebt
$rawRecovery = $grossRecovery - $claims
$recoveryPV = $rawRecovery * (Discount $r $distress.DistributionYear)
Write-Output "CASE D gross recovery $(Rounded $grossRecovery); claims $(Rounded $claims); raw recovery $(Rounded $rawRecovery); raw PV $(Rounded $recoveryPV); raw PS $(Rounded ($recoveryPV / $shares) '0.0000'); floored PS $(Rounded ((Higher 0 $recoveryPV) / $shares) '0.0000')."
Write-Output "D lower/higher raw price $(Rounded ($rawRecovery * (Discount ($r - [decimal]0.01) $distress.DistributionYear) / $shares) '0.0000') / $(Rounded ($rawRecovery * (Discount ($r + [decimal]0.01) $distress.DistributionYear) / $shares) '0.0000')."
$weighted += [decimal]$distress.Probability * (Higher 0 $recoveryPV) / $shares
if ($probabilityTotal -ne [decimal]1) { throw 'Outcome probabilities must sum to one.' }
Write-Output "Weighted value per share $(Rounded $weighted '0.0000'); probability total $probabilityTotal."
