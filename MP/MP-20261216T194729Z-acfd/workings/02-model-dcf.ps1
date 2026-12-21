param([string]$OutputFolder = $PSScriptRoot)
$ErrorActionPreference = 'Stop'
# USD millions, million shares, kt and USD/kg. End-of-period flows.
$Treasury = [decimal]0.0484
$ERP = [decimal]0.0462
$Discount = $Treasury + $ERP
$Shares = [decimal]180.420821
$SepLiquidity = [decimal]1337.911
$SepDebtFace = [decimal]1043.140
$SepDebtBook = [decimal]936.253 + [decimal]30.340
$SepCommonBook = [decimal]1950.099
$SepPreferredBook = [decimal]413.611
$SepUpfrontPPA = [decimal]176.759
$SepReserve = [decimal]500
$SepIC = $SepCommonBook + $SepPreferredBook + $SepDebtBook - ($SepLiquidity - $SepReserve) - $SepUpfrontPPA
$L = $SepDebtBook / $SepIC
$DaysThroughValuation = [decimal]77 / [decimal]92
$DecemberTail = [decimal]15 / [decimal]92
$NextFiscalWeight = [decimal]350 / [decimal]365
$NOL0 = [decimal]450
$StateNOL0 = [decimal]110
$Preferred0 = [decimal]435.580 * (1 + [decimal]0.07 * [decimal]77 / [decimal]365)
$PreferredRate = [decimal]0.07
$FedTax = [decimal]0.21
$StateTax = [decimal]0.045
$Inputs = [ordered]@{
    MaterialsCost = [decimal]40
    MagnetConversion = [decimal]38
    MagnetPremium = [decimal](-8)
    NdPrAdjustment = [decimal]0
    BuildSpend = [decimal]1
    Full10XSales = [decimal]6
    InventoryDays = [decimal]115
    NormalRefi = [decimal]0.065
    NOL = $NOL0
    Growth = [decimal]0.0225
    NewCapitalReturn = [decimal]0.115
    HeavySales = [decimal]1
    Q4NetCapex = [decimal]136.25
    StubCashOperations = [decimal]12
    PpaEligibility = [decimal]0.94
    StateTaxRate = $StateTax
    SBCScale = [decimal]1
}
$Ranges = [ordered]@{
    MaterialsCost = @(32,55)
    MagnetConversion = @(28,54)
    MagnetPremium = @(-20,10)
    NdPrAdjustment = @(-20,22)
    BuildSpend = @(0.91,1.34)
    Full10XSales = @(4.5,7)
    InventoryDays = @(85,165)
    NormalRefi = @(0.0575,0.09)
    NOL = @(310,515)
    Growth = @(0.015,0.03)
    NewCapitalReturn = @(0.105,0.14)
    HeavySales = @(0.63,1.32)
    Q4NetCapex = @(86.25,186.25)
    StubCashOperations = @(-12,35)
    PpaEligibility = @(0.78,1)
    StateTaxRate = @(0.025,0.070)
    SBCScale = @(0.75,1.25)
}
# External NdPr, Independence group and 10X are saleable tonnes. Heavy includes specialty sales.
$MainOxide = @(4.62,4.8,4.15,3.50,3.30,3.43,3.49,3.51,3.51,3.50)
$MainInd = @(0.40,1.45,2.10,2.30,2.40,2.45,2.50,2.55,2.55,2.50)
$MainX = @(0,0,0.8,2.8,4.8,5.35,5.65,5.85,5.95,6)
$MainHeavy = @(43,64,73,75,100,108,117,125,132,135)
$MainCap = @(580,525,320,190,150,147,147,151,157,165)
$Cases = [ordered]@{
    A = @{Name='Managed Diversification'; P=.45; Price=105; Mag=@(95,95,95,95,95,96,97,98,99,100); Ox=$MainOxide; Ind=$MainInd; X=$MainX; Heavy=$MainHeavy; Cap=$MainCap; Moat=$true}
    B = @{Name='Abundant Feedstock'; P=.15; Price=70; Mag=@(95,88,83,81,82,83,84,84,85,85); Ox=$MainOxide; Ind=$MainInd; X=$MainX; Heavy=@(43,59,62,65,85,90,95,100,103,105); Cap=$MainCap; Moat=$false}
    C = @{Name='Restricted Supply'; P=.15; Price=145; Mag=@(95,106,111,110,112,114,116,118,119,120); Ox=$MainOxide; Ind=$MainInd; X=$MainX; Heavy=@(43,75,89,91,128,140,150,158,165,170); Cap=$MainCap; Moat=$true}
    D = @{Name='Commercial Replication'; P=.10; Price=105; Mag=@(95,95,95,95,95,96,97,98,99,100); Ox=@(4.62,4.8,4.15,3.50,3,3.05,3.15,3.25,3.40,3.40); Ind=@(.40,1.45,2.1,2.3,3.2,4.35,5.65,7.25,8.9,9); X=$MainX; Heavy=@(43,64,73,75,110,120,135,150,162,165); Cap=@(580,525,340,270,360,375,340,255,220,233); Moat=$false}
    E = @{Name='Federal Withdrawal'; P=.08; Price=105; Mag=@(95,92,92,91,92,93,94,95,95,95); Ox=@(4.62,4.65,4.45,3.75,4,4.15,4.30,4.5,4.80,4.8); Ind=@(.40,.75,1,1.1,1.3,1.5,1.65,1.8,2.16,2.20); X=@(0,0,0,0,0,0,0,0,0,0); Heavy=@(43,45,48,47,56,58,59,61,64,65); Cap=@(520,220,112,89,83,83,88,92,96,99); Moat=$true}
    F = @{Name='Industrial Bottleneck'; P=.05; Price=105; Mag=@(95,95,92,93,95,95,95,95,95,95); Ox=@(4.62,4.8,4.55,3.85,4.5,4.65,4.8,5,5.05,5.10); Ind=@(.40,1.30,1.58,1.55,1.80,2.15,2.45,2.72,2.95,3.0); X=@(0,0,0,0,0,0,0,0,0,0); Heavy=@(43,64,73,69,85,90,92,95,98,100); Cap=@(580,500,290,139,112,110,111,117,125,130); Moat=$true}
    G = @{Name='Balance Sheet Restructuring'; P=.02}
}
$CycleFactors = @(1,1,.70,.44,1,1,1,1,1,1)
$OtherCycle = @(1,1,.90,.82,1,1,1,1,1,1)
$StartCosts = @(41,49,39,27,16,12,10,9,8,8)
$CashSBC = @(46,49,49,48,47,47,47,47,47,47)
$Grants = @(14,10,8,5,0,0,0,0,0,0)
$CommercialAdvances = @(0,0,0,40,100,135,110,80,50,35)
function MaxD([decimal]$a,[decimal]$b) { if ($a -ge $b) { $a } else { $b } }
function MinD([decimal]$a,[decimal]$b) { if ($a -le $b) { $a } else { $b } }
function Factor([decimal]$base,[int]$n) {
    $answer = [decimal]1
    for ($i = 0; $i -lt $n; $i++) { $answer *= $base }
    $answer
}
if ((Factor 1.1 2) -ne [decimal]1.21) { throw 'Decimal compound test failed' }
if (($Cases.Values | ForEach-Object {[decimal]$_.P} | Measure-Object -Sum).Sum -ne 1) { throw 'Probability check failed' }

function PreferredClaim([decimal]$Price,[decimal]$Rate) {
    # Principal remains in debt cash flows. This values only conversion intrinsic.
    $noteOption = [decimal]39.683215 * (MaxD 0 ($Price - [decimal]21.74))
    $capOffset = [decimal]34.4 * (MinD ([decimal]9.32) (MaxD 0 ($Price - [decimal]21.74)))
    $notesPV = ($noteOption - $capOffset) / (Factor (1 + $Rate) 4)
    $warrantPV = [decimal]11.201659 * (MaxD 0 ($Price - [decimal]30.03))
    $straightPreference = $Preferred0 * $PreferredRate / $Rate
    $prefOption = MaxD 0 ([decimal]13.320013 * $Price - $straightPreference)
    $notesPV + $warrantPV + $prefOption
}

function Get-FloorAdjustment([decimal]$Floor,[decimal]$Standalone,[bool]$UpsideShare) {
    if ($Standalone -le $Floor) { return ($Floor - $Standalone) }
    if (-not $UpsideShare) { return [decimal]0 }
    $excess = $Standalone - $Floor
    -(MinD $excess 30) - (MaxD 0 ($excess - 30)) / [decimal]2
}

function Get-Opening($in) {
    $q4CashOperating = $in.StubCashOperations
    $equipPaid = [decimal]1.4 * $DaysThroughValuation
    $cash = $SepLiquidity + ($q4CashOperating - $in.Q4NetCapex) * $DaysThroughValuation - $equipPaid
    $operatingOtherAR = [decimal]19.962
    $grantAR = [decimal]56.057
    $constructionAP = [decimal]61.470
    $startPPE = [decimal]1757.949 - $constructionAP + ($in.Q4NetCapex - [decimal]25.3) * $DaysThroughValuation
    @{
        Excess=$cash-$SepReserve; Debt=$SepDebtFace-$equipPaid; PPE=$startPPE
        AR=[decimal]64.074; Inventory=[decimal]293.171 + [decimal]18 * $DaysThroughValuation
        Payable=[decimal]128.364; Deferred=[decimal]120.425 - [decimal]13 * $DaysThroughValuation
        Prepaid=[decimal]19.082 + $operatingOtherAR
        PpaAR=[decimal]8*$DaysThroughValuation; GrantAR=$grantAR
        Other=[decimal]4; Reserve=$SepReserve
    }
}

function Invoke-Case([string]$id,$in,[decimal]$r,[bool]$noNewDebt,[bool]$holdRatios) {
    $case = $Cases[$id]
    $opening = Get-Opening $in
    if ($id -eq 'G') {
        # By resolution: cash left after stress burn, assets sold net of customer liabilities.
        $pool = [decimal]340 + [decimal]555 + [decimal]130 + [decimal]45
        $claims = $opening.Debt + $Preferred0 + [decimal]145
        $shortfall = ($pool-$claims) / (Factor (1+$r) 4)
        return [pscustomobject]@{ID=$id; Value=(MaxD 0 ($shortfall/$Shares)); Raw=$shortfall/$Shares; CashPV=0; TVPV=0; RunOffPV=0; BeginningExcess=0; Rows=@(); Term=$null; ClaimPV=0}
    }
    $reserve = $opening.Reserve
    $wc = $reserve + $opening.AR + $opening.Inventory + $opening.Prepaid + $opening.PpaAR + $opening.GrantAR - $opening.Payable - $opening.Deferred
    $ppe = $opening.PPE
    $other = $opening.Other
    $debt = $opening.Debt
    $equity = $ppe + $wc + $other - $debt - $Preferred0
    $fNOL = [decimal]$in.NOL
    $sNOL = $StateNOL0
    $credit = [decimal]8
    $taxRate = $FedTax + $in.StateTaxRate
    $df = [decimal]1
    $pv = [decimal]0
    $priorRevenue = [decimal]0
    $frozen = $null
    $rows = [System.Collections.Generic.List[object]]::new()
    $borrowingShare = $L
    if ($noNewDebt) { $borrowingShare = [decimal]0 }

    for ($j = 0; $j -lt 10; $j++) {
        $year = $j + 1
        $inf = Factor 1.02 $year
        $cycle = [decimal]$CycleFactors[$j]
        $normalOxide = [decimal]$case.Price + $in.NdPrAdjustment
        if ($j -eq 0) { $normalOxide = [decimal]100 }
        $oxidePrice = $normalOxide * $cycle * $inf
        $ind = [decimal]$case.Ind[$j]
        $x = [decimal]$case.X[$j] * $in.Full10XSales / [decimal]6
        $ox = [decimal]$case.Ox[$j]
        $oxideMade = MinD ([decimal]6.75) ($ox + [decimal]0.36 * ($ind + $x))
        $productionForSchedule = $oxideMade
        if ($year -eq 1) { $productionForSchedule = [decimal]5.10*$NextFiscalWeight + $DecemberTail }
        $heavy = [decimal]$case.Heavy[$j] * $in.HeavySales * [decimal]$OtherCycle[$j] * $inf
        $precursor = [decimal]0
        if ($year -eq 1) { $precursor = [decimal]49 }
        if ($year -eq 2) { $precursor = [decimal]24 }

        $magnetPrice = ([decimal]$case.Mag[$j] + $in.MagnetPremium + [decimal]0.36 * ($normalOxide * ($cycle-1))) * $inf
        $matUnit = ([decimal]$in.MaterialsCost + (MaxD 0 (11 - 3*$j))) * $inf
        $magUnit = ([decimal]$in.MagnetConversion + (MaxD 0 (11 - 3*$j))) * $inf
        $materialFixed = ([decimal]47 + $oxideMade * [decimal]1.2) * $inf
        if ($id -eq 'B' -and $year -ge 6) {
            # Access to low-cost concentrate and recycled feed is intrinsic to this price regime.
            $matUnit -= (MinD 6 ($year-5)*2)*$inf
        }
        $magnetFixed = ([decimal]39 + $x * [decimal]4.4 + (MaxD 0 ($ind - 3)) * 4) * $inf
        $magnetFeed = MaxD 0 (([decimal]0.36 * ($ind + $x) + $ox) - $oxideMade)
        $segM = $oxidePrice * $ox + $heavy
        $segX = ($ind+$x) * $magnetPrice + $precursor
        $materialsCost = $oxideMade*$matUnit + $materialFixed + $heavy*[decimal]0.56 + $precursor*[decimal]0.33
        $magnetCost = ($ind+$x)*$magUnit + $magnetFixed + $magnetFeed*$oxidePrice + $precursor*[decimal]0.49

        $ppa = [decimal]0
        if ($year -lt 10 -and ($id -ne 'E' -or $year -le 2)) {
            $eligible = ($ox + [decimal]0.36*($ind+$x) - $magnetFeed) * $in.PpaEligibility
            $spread = [decimal]110 - $oxidePrice
            if ($spread -ge 0) { $ppa = $eligible*$spread }
            elseif ($year -ge 6 -and $id -in @('A','B','C','D')) { $ppa = $eligible*$spread*[decimal]0.30 }
        }
        if ($year -eq 10 -and $id -ne 'E') {
            # Last 15 covered calendar days in December 2035.
            $spread = [decimal]110 - $oxidePrice
            if ($spread -gt 0) { $ppa = $oxideMade * $in.PpaEligibility * $spread * [decimal]15 / [decimal]365 }
            elseif ($id -in @('A','B','C','D')) { $ppa = $oxideMade * $in.PpaEligibility * $spread * [decimal]0.30 * [decimal]15 / [decimal]365 }
        }
        $floor = [decimal]0
        $topUp = [decimal]0
        $xEBITDA = [decimal]0
        if ($x -gt 0) {
            $rampFraction = switch ($year) { 3 {[decimal]0.20} 4 {[decimal]0.52} 5 {[decimal]0.82} default {[decimal]1} }
            $floor = [decimal]140 * (Factor 1.02 ($year+1)) * $rampFraction
            $xEBITDA = $x * ($magnetPrice - $magUnit - [decimal]0.36*$oxidePrice - [decimal]2*$inf) - $x * [decimal]4.4 * $inf
            $topUp = Get-FloorAdjustment $floor $xEBITDA ($year -ge 6)
        }
        $corp = ([decimal]38 + ($ind+$x)*[decimal]1.5) * $inf
        $sbc = [decimal]$CashSBC[$j] * $in.SBCScale * $inf
        $start = [decimal]$StartCosts[$j] * $inf
        if ($id -eq 'E' -and $year -eq 3) { $start += [decimal]75 }
        if ($id -eq 'F' -and $year -eq 4) { $start += [decimal]68 }
        $capReal = [decimal]$case.Cap[$j]
        $sustaining = [decimal]48 + $oxideMade*[decimal]6 + ($ind+$x)*[decimal]5
        $cap = ($sustaining + (MaxD 0 ($capReal-$sustaining))*$in.BuildSpend) * $inf
        if ($year -le 3) { $cap -= [decimal]10 }
        $dda = [decimal]0.061*$ppe + [decimal]20*$inf
        $credit45 = [decimal]0
        if ($year -le 7) {
            $credit45 = MinD 38 ($materialsCost*[decimal]0.075)
            if ($year -ge 5) { $credit45 *= [decimal](8 - $year)/[decimal]4 }
        }
        if ($year -eq 8) { $credit45 = (MinD 38 ($materialsCost*[decimal]0.075)) * [decimal]0.25 * [decimal]15/[decimal]365 }
        if ($year -eq 1) {
            $segM = $segM*$NextFiscalWeight + [decimal]109*$DecemberTail
            $segX = $segX*$NextFiscalWeight + [decimal]22*$DecemberTail
            $materialsCost = $materialsCost*$NextFiscalWeight + [decimal]78*$DecemberTail
            $magnetCost = $magnetCost*$NextFiscalWeight + [decimal]17*$DecemberTail
            $ppa = $ppa*$NextFiscalWeight + [decimal]8*$DecemberTail
            $corp = $corp*$NextFiscalWeight + [decimal]11*$DecemberTail
            $sbc = $sbc*$NextFiscalWeight + [decimal]11*$DecemberTail
            $start = $start*$NextFiscalWeight + [decimal]13*$DecemberTail
            $credit45 = $credit45*$NextFiscalWeight + [decimal]8*$DecemberTail
            $cap = $cap*$NextFiscalWeight + $in.Q4NetCapex*$DecemberTail
            $dda = $dda*$NextFiscalWeight + [decimal]25.3*$DecemberTail
        }
        $rev = $segM+$segX
        $merchantEbit = $rev-$materialsCost-$magnetCost-$corp-$sbc-$start-$dda
        $ebit = $merchantEbit + $ppa + $topUp + $credit45
        $tradeAR = $rev*[decimal]39/[decimal]365
        $inventory = ($materialsCost+$magnetCost)*$in.InventoryDays/[decimal]365 + (MaxD 58 (136 - 13*$j))*$inf
        $payables = ($materialsCost+$magnetCost)*[decimal]64/[decimal]365
        $netPrepaids = [decimal]24*$inf
        $deferred = [decimal](@(140,121,91,58,40,36,36,36,36,36)[$j])
        if ($id -eq 'D') { $deferred += [decimal]$CommercialAdvances[$j] }
        if ($id -in @('E','F') -and $year -gt 2) { $deferred = MinD 55 $deferred }
        $ppaReceivable = (MaxD 0 $ppa)*[decimal]0.25
        $grantReceivable = MaxD 0 ([decimal]56.057 - $year*[decimal]11.25)
        $reserve = [decimal]150
        $nextWC = $reserve + $tradeAR + $inventory + $netPrepaids + $ppaReceivable + $grantReceivable - $payables - $deferred
        if ($year -eq 8) {
            $frozen = @{Margin=$merchantEbit/$rev; Cap=$cap/$rev; DDA=$dda/$rev; WC=($nextWC-$reserve)/$rev}
        }
        if ($year -gt 8 -and $holdRatios) {
            $merchantEbit = $frozen.Margin*$rev
            $ebit = $merchantEbit + $ppa + $topUp + $credit45
            $cap = $frozen.Cap*$rev
            $dda = $frozen.DDA*$rev
            $newTradeAR = $tradeAR + ($reserve+$frozen.WC*$rev-$nextWC)
            $tradeAR = $newTradeAR
            $nextWC = $reserve+$frozen.WC*$rev
        }
        $deltaWC = $nextWC - $wc
        $otherSpend = [decimal]4*$inf - [decimal]$Grants[$j]
        $netInv = $cap-$dda+$deltaWC+$otherSpend
        $fixedDebt = MinD $debt ([decimal]150 + (MaxD 0 ([decimal]29.16-6*$j)))
        $firstRate = [decimal]0.03
        if ($year -eq 4) { $firstRate = ([decimal]0.03 * 74 + $in.NormalRefi * 291)/365 }
        if ($year -gt 4) { $firstRate = $in.NormalRefi }
        $refiExtra = [decimal]0
        if ($id -in @('E','F') -and $year -ge 4) { $refiExtra = [decimal]0.0125 }
        $interest = $fixedDebt*[decimal]0.056 + ($debt-$fixedDebt)*($firstRate+$refiExtra)
        $borrowing = $borrowingShare * $netInv
        if ($borrowing -gt 0) {
            # Post-trigger leverage and interest coverage are gross approximations to lender definitions.
            $ebitda = $ebit + $dda + $sbc
            $creditRoom = MinD (MaxD 0 (4*$ebitda-$debt)) (MaxD 0 (($ebitda/3-$interest)/($in.NormalRefi+$refiExtra)))
            $borrowing = MinD $borrowing $creditRoom
        }
        $borrowing = MaxD (-$debt) $borrowing

        $pretax = $ebit - $interest
        $tax = [decimal]0
        if ($pretax -lt 0) { $fNOL -= $pretax; $sNOL -= $pretax }
        else {
            $used = MinD $fNOL ($pretax*[decimal]0.80)
            $usedState = MinD $sNOL ($pretax*[decimal]0.80)
            $fNOL -= $used
            $sNOL -= $usedState
            $tax = ($pretax-$used)*$FedTax + ($pretax-$usedState)*$in.StateTaxRate
            $useCredit = MinD $credit $tax
            $credit -= $useCredit
            $tax -= $useCredit
        }
        # Economic common-income reserve for the PIK claim, treated as paid current in this operating BS.
        $prefCharge = $Preferred0*$PreferredRate
        $commonNI = $pretax - $tax - $prefCharge
        $cash = $commonNI + $dda - $cap - $deltaWC - $otherSpend + $borrowing
        $df /= (1+$r)
        $pv += $cash*$df
        $ppe += $cap-$dda
        $wc = $nextWC
        $other += $otherSpend
        $debt += $borrowing
        $equity += $commonNI-$cash
        $operatingAssets = $ppe+$wc+$other
        $check = $operatingAssets-$debt-$Preferred0-$equity
        if ($check -gt [decimal]0.000001 -or $check -lt [decimal](-0.000001)) { throw "Balance failed for $id/$year" }
        $row = [pscustomobject]@{
            ID=$id; P=$year; End=("2036-12-16"); OxideKt=$ox; ProducedKt=$productionForSchedule; MagnetKt=$ind+$x; XKt=$x; OxidePrice=$oxidePrice; MagnetPrice=$magnetPrice
            Materials=$segM; Magnetics=$segX; Revenue=$rev; MaterialsCost=$materialsCost; MagnetCost=$magnetCost
            GroupCost=$corp+$sbc+$start; SBC=$sbc; PPA=$ppa; XSupport=$topUp; XThreshold=$floor; XPlantEBITDA=$xEBITDA; Credit45X=$credit45
            MerchantEBIT=$merchantEbit; EBIT=$ebit; Margin=$ebit/$rev; Interest=$interest; Pretax=$pretax; Taxes=$tax; PreferredCharge=$prefCharge; NICommon=$commonNI
            DDA=$dda; Capex=$cap; DeltaWC=$deltaWC; OtherSpend=$otherSpend; Borrowing=$borrowing; OwnerCF=$cash; PV=$cash*$df
            AR=$tradeAR; Inventory=$inventory; Payables=$payables; DeferredRevenue=$deferred; PpaAR=$ppaReceivable; GrantAR=$grantReceivable; PrepaidOther=$netPrepaids; OperatingCash=$reserve
            WC=$wc; PPE=$ppe; OtherOperating=$other; OperatingCapital=$operatingAssets; Debt=$debt; Preferred=$Preferred0; CommonBook=$equity; BalanceCheck=$check
            NOL=$fNOL; Growth=0
        }
        $row.End = ('{0}-12-16' -f (2026+$year))
        if ($priorRevenue -gt 0) { $row.Growth = $rev/$priorRevenue-1 }
        $priorRevenue=$rev
        $rows.Add($row)
    }
    $p10 = $rows[9]
    $p11sales = $p10.Revenue*(1+$in.Growth)
    $p11ebit = $p10.MerchantEBIT*(1+$in.Growth)
    $p11nopat = $p11ebit*(1-$TaxRate)
    $returnOnCapital = $r
    if ($case.Moat) { $returnOnCapital = $in.NewCapitalReturn }
    $p11inv = $in.Growth/$returnOnCapital*$p11nopat
    $p11dda = $p10.DDA*(1+$in.Growth)
    $p11wc = ($p10.WC-$p10.OperatingCash)*$in.Growth
    $p11other = $p10.OtherSpend*(1+$in.Growth)
    $p11cap = $p11inv + $p11dda - $p11wc - $p11other
    if ($holdRatios) {
        $p11cap = $frozen.Cap*$p11sales
        $p11dda = $frozen.DDA*$p11sales
        $p11wc = $frozen.WC*($p11sales-$p10.Revenue)
        $p11inv = $p11cap-$p11dda+$p11wc+$p11other
    }
    $p11interest = (MinD 150 $debt)*[decimal]0.0538 + (MaxD 0 ($debt-150))*($in.NormalRefi+$refiExtra)
    $p11ni = ($p11ebit-$p11interest)*(1-$TaxRate)-$Preferred0*$PreferredRate
    $p11flow = $p11ni-$p11inv*(1-$borrowingShare)
    $terminalPV = $p11flow/($r-$in.Growth)*$df
    $runOffPV = [decimal]0
    if ($p10.XKt -gt 0) {
        # Assume late-2028 commercial operation. End of 2038 is roughly period 12.
        $futureDF=$df
        for ($t=1; $t -le 2; $t++) {
            $futureDF /= (1+$r)
            $adj = Get-FloorAdjustment ($p10.XThreshold*(Factor 1.02 $t)) ($p10.XPlantEBITDA*(Factor (1+$in.Growth) $t)) $true
            $runOffPV += $adj*(1-$TaxRate)*$futureDF
        }
    }
    $preClaims = $pv + $terminalPV + $runOffPV + $opening.Excess
    $raw = $preClaims/$Shares
    if ($raw -gt 0) {
        $lo = [decimal]0
        $hi = $raw
        for ($i=0; $i -lt 55; $i++) {
            $mid = ($lo+$hi)/2
            $claim = PreferredClaim $mid $r
            if ($mid*$Shares+$claim -gt $preClaims) { $hi=$mid } else { $lo=$mid }
        }
        $raw=($lo+$hi)/2
    }
    $claimPV=$preClaims-$raw*$Shares
    $term=[pscustomobject]@{ID=$id; Revenue=$p11sales; EBIT=$p11ebit; NOPAT=$p11nopat; R=$returnOnCapital; ReinvestRate=$p11inv/$p11nopat; NetInvestment=$p11inv; DDA=$p11dda; Capex=$p11cap; DeltaWC=$p11wc; OtherSpend=$p11other; NI=$p11ni; Interest=$p11interest; NetBorrowing=$p11inv*$borrowingShare; OwnerCF=$p11flow; PV=$terminalPV; HoldMargin=$frozen.Margin; HoldCap=$frozen.Cap; HoldDDA=$frozen.DDA; HoldWC=$frozen.WC}
    [pscustomobject]@{ID=$id; Value=(MaxD 0 $raw); Raw=$raw; CashPV=$pv; TVPV=$terminalPV; RunOffPV=$runOffPV; BeginningExcess=$opening.Excess; Rows=$rows.ToArray(); Term=$term; ClaimPV=$claimPV}
}

function Get-Weighted($in,[decimal]$rate,[bool]$noDebt,[bool]$hold) {
    $value=[decimal]0
    foreach ($id in $Cases.Keys) {
        $result=Invoke-Case $id $in $rate $noDebt $hold
        $value += $result.Value*[decimal]$Cases[$id].P
    }
    $value
}

$base = [ordered]@{}
$sensitivity = foreach ($id in $Cases.Keys) {
    $base[$id] = Invoke-Case $id $Inputs $Discount $false $false
    [pscustomobject]@{
        ID=$id; Name=$Cases[$id].Name; Prob=$Cases[$id].P; Base=$base[$id].Value; Raw=$base[$id].Raw
        Minus100=(Invoke-Case $id $Inputs ($Discount-[decimal]0.01) $false $false).Value
        Plus100=(Invoke-Case $id $Inputs ($Discount+[decimal]0.01) $false $false).Value
        NoBorrow=(Invoke-Case $id $Inputs $Discount $true $false).Value
        Freeze=(Invoke-Case $id $Inputs $Discount $false $true).Value
        ForecastPV=$base[$id].CashPV; TerminalPV=$base[$id].TVPV; RunOffPV=$base[$id].RunOffPV; Excess=$base[$id].BeginningExcess; OptionClaimsPV=$base[$id].ClaimPV
    }
}
$screen = foreach ($key in $Ranges.Keys) {
    $copy = [ordered]@{}
    foreach ($i in $Inputs.Keys) { $copy[$i]=$Inputs[$i] }
    $copy[$key] = [decimal]$Ranges[$key][0]
    $low = Get-Weighted $copy $Discount $false $false
    $copy[$key] = [decimal]$Ranges[$key][1]
    $high = Get-Weighted $copy $Discount $false $false
    $width = MaxD ($high-$low) ($low-$high)
    [pscustomobject]@{Assumption=$key; Base=$Inputs[$key]; LowInput=$Ranges[$key][0]; HighInput=$Ranges[$key][1]; ValueAtLow=$low; ValueAtHigh=$high; Width=$width}
}
$annual = foreach ($id in $Cases.Keys) { $base[$id].Rows }
$terminals = foreach ($id in $Cases.Keys) { if ($base[$id].Term) { $base[$id].Term } }
$sensitivity | Export-Csv (Join-Path $OutputFolder '02-model-values.csv') -NoTypeInformation
$screen | Sort-Object Width -Descending | Export-Csv (Join-Path $OutputFolder '02-model-evidence-screen.csv') -NoTypeInformation
$annual | Export-Csv (Join-Path $OutputFolder '02-model-annual.csv') -NoTypeInformation
$terminals | Export-Csv (Join-Path $OutputFolder '02-model-terminal.csv') -NoTypeInformation
"r=$Discount; g=$($Inputs.Growth); invested capital=$SepIC; L=$L; shares=$Shares; excess=$((Get-Opening $Inputs).Excess)"
$sensitivity | Format-Table ID,Prob,Base,Raw,Minus100,Plus100,NoBorrow,Freeze
$screen | Sort-Object Width -Descending | Format-Table Assumption,Base,LowInput,HighInput,ValueAtLow,ValueAtHigh
"Weighted per share: $(Get-Weighted $Inputs $Discount $false $false)"
