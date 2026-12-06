param([ValidateSet('Prior','Tax','Corrected','Flows','History','Changes')][string]$Mode='Corrected')
$ErrorActionPreference = 'Stop'

# Aurora FY2025 10-K consolidated financials and September 2026 10-Q.
# Each vector is FY2025, FY2024, FY2023, 9M2026, 9M2025, in USD millions.
$reported = [ordered]@{
    Revenue = @(3,0,0,6,2); Cogs = @(17,0,0,21,11); Rd = @(745,676,716,609,551)
    Sga = @(142,110,119,143,103); Ebit = @(-901,-786,-835,-767,-663)
    Net = @(-816,-748,-796,-727,-610); Dep = @(30,21,21,18,17)
    Capex = @(31,34,15,92,23); Sbc = @(188,144,160,160,140)
    AssetCashEffect = @(-9,-22,1,-2,-6); LiabilityCashEffect = @(67,-3,22,2,46)
    OperatingCash = @(-581,-611,-598,-554,-435)
    DerivativeChange = @(29,-24,-20,-4,12); PortfolioAndOther = @(56,62,59,44,41)
}
$treasury = [decimal]0.0493
$premium = [decimal]0.0462
$sharesA = [decimal]1730329427
$sharesB = [decimal]290118430
$awards = [decimal](109 + 77)
$liquidSept = [decimal](141 + 893)
$holdCash = [decimal]100
$bankCollateral = [decimal]17
$septEquipment = [decimal]189
$startIntangibles = [decimal]617
$septNetOtherOperating = [decimal](31 + 55 - 17 - 100 - 8)
$septLease = [decimal]80
$rouOverLease = [decimal]1
$minimumCashToSales = [decimal]0.02
$existingBorrowing = [decimal]0

# Management Q4 cash-use guidance and Stage 03 quarterly bridge judgments.
$stubSales = [decimal]1.5
$q4 = @{ Sales=3; Cost=12; Rd=208; Sga=51; Sbc=55; Da=9; Portfolio=9; Capex=65; Wc=-10; AwardTax=20 }
$q4Elapsed = [decimal]2/3
$monthsInP1 = [decimal]11/12
$plantOpeningRate = [decimal]0.22
$plantNewRate = [decimal]0.10
$directDepShare = [decimal]0.60
$opexAccrualRate = [decimal]0.07
$fadeYear = 7
$ipFullYears = 8
$ipLastWeight = [decimal]0.5

# FY2025 tax footnote and Stage 03 usability assumptions.
$tax = @{
    Federal=[decimal]0.21; State=[decimal]0.04; UseLimit=[decimal]0.8; Expiry=[decimal]0.15
    FederalCarry=[decimal]2688*.8d; StateCarry=[decimal]3142*.4d
    FederalCredit=[decimal]248*.5d; StateCredit=[decimal]63*.25d
    StateNewLossUse=[decimal]0.60; UsableRecentLoss=[decimal]0.75; CamtLoss=[decimal]2300
    CreditThreshold=[decimal]0.025; CamtRate=[decimal]0.15; CamtThreshold=[decimal]1000
}
$baseR = [decimal]0.14
$rateBump = [decimal]0.01
$prob = @{A=.15d; B=.35d; C=.20d; D=.30d}
$growth = @{A=.0325d; B=.0275d; C=.025d}
$firstActiveD = @{A=230; B=135; C=15}
$sgaRate = @{A=.055d; B=.065d; C=.045d}
$leaseTrigger = @{A=300; B=300; C=225}
$leasePerTruck = @{A=.03d; B=.03d; C=.08d}
$weighP5 = @{A=3600; B=1350; C=700}
$weighP10 = @{A=11000; B=4200; C=1200}
$paidScaling = @{A=210d/220; B=190d/200; C=1d}
$reportedRef = @{A=8.144051008436335956d; B=-.702560227736944682d; C=-.531110766824744039d; D=-.009976072203553591d}
$workout = @{ RemainingCash=100; PpeRecovery=.25d; IpSale=60; Payables=100; Lease=55; Purchase=30; WindDown=75; Year=2 }

# Raw previously stated drivers, excluding any model-generated schedules.
# Columns: active T trucks, ending D trucks, T and D paid miles per truck (000),
# rates T/D, variable cost T/D, fixed delivery, R&D before depreciation, fixed
# SG&A, cash capex, trade WC / sales, and SBC share of qualifying budgets.
$drivers = @{
A = @'
340 650 170 180 2.00 .86 2.18 1.10 27 840 200 150 .04 .21
450 2600 180 188 2.01 .89 1.96 .70 35 880 205 143 .05 .21
475 7800 185 195 2.03 .92 1.79 .53 44 930 205 140 .06 .20
475 15800 187 200 2.05 .94 1.66 .455 53 980 200 132 .065 .20
460 24800 190 205 2.07 .94 1.59 .415 62 1020 195 104 .065 .19
440 34000 190 210 2.10 .93 1.56 .394 70 1060 190 102 .067 .19
420 42000 190 215 2.12 .92 1.55 .382 77 1100 185 106 .068 .18
410 48000 190 218 2.14 .92 1.55 .376 83 1150 180 108 .070 .18
400 51000 190 220 2.16 .92 1.56 .374 86 1200 175 112 .070 .17
400 52800 190 220 2.18 .92 1.57 .373 89 1250 175 118 .070 .17
'@
B = @'
310 350 152 155 2.00 .80 2.24 1.14 26 780 187 124 .045 .21
375 1350 162 168 2.01 .81 2.04 .74 34 785 183 125 .05 .21
400 3700 170 178 2.03 .80 1.91 .55 42 800 178 119 .06 .20
375 7900 175 185 2.04 .78 1.80 .47 50 805 160 112 .07 .20
320 12500 178 190 2.05 .76 1.71 .43 55 810 146 99 .075 .19
265 17900 180 195 2.07 .74 1.68 .405 59 810 133 88 .077 .18
215 22600 180 198 2.09 .72 1.66 .390 62 815 120 83 .08 .18
180 26100 180 200 2.10 .71 1.66 .382 65 820 115 84 .08 .17
165 28500 180 200 2.12 .70 1.66 .375 67 830 112 86 .08 .17
165 29300 180 200 2.13 .69 1.67 .371 68 840 112 89 .08 .17
'@
C = @'
225 40 140 140 1.98 .80 2.21 1.17 24 590 160 99 .045 .21
470 140 145 150 2.05 .80 1.96 .81 24 410 120 105 .05 .20
720 310 150 155 2.06 .80 1.75 .66 24 260 100 108 .065 .19
1050 610 155 160 2.08 .79 1.60 .59 25 180 80 112 .075 .18
1550 800 160 165 2.11 .79 1.50 .54 25 150 68 113 .08 .17
2050 1010 165 170 2.13 .78 1.46 .51 26 142 59 112 .085 .16
2490 1190 169 172 2.15 .77 1.43 .49 26 144 54 111 .09 .15
2810 1330 171 175 2.17 .77 1.43 .48 27 146 51 105 .095 .15
2960 1390 171 175 2.19 .77 1.43 .475 28 148 51 100 .095 .14
3010 1440 171 175 2.20 .77 1.43 .47 28 150 52 98 .095 .14
'@
}

function Get-Discount([decimal]$rate,[int]$period) {
    $divisor = 1d
    for ($i=1; $i -le $period; $i++) { $divisor *= 1 + $rate }
    1 / $divisor
}
if ((Get-Discount .1d 2) * 121 -ne 100d) { throw 'Independent discount test failed.' }
if ($prob.A + $prob.B + $prob.C + $prob.D -ne 1d) { throw 'Probabilities do not total one.' }

function Get-HistoricalFlows {
    $base = [ordered]@{}
    foreach ($line in $reported.Keys) {
        $v = [decimal[]]$reported[$line]
        $base[$line] = $v[0] - $v[4] + $v[3]
    }
    $base['WcInvestment'] = -$base.AssetCashEffect - $base.LiabilityCashEffect
    $base['CashOperatingPlusCapex'] = $base.OperatingCash - $base.Capex
    $base['Gross'] = $base.Revenue - $base.Cogs
    $base['NormalizedOperatingNi'] = $base.Net - $base.DerivativeChange - $base.PortfolioAndOther
    $base['OwnerCfProxy'] = $base.NormalizedOperatingNi + $base.Dep - $base.Capex - $base.WcInvestment
    if ($base.Gross - $base.Rd - $base.Sga -ne $base.Ebit -or $base.Ebit -ne $base.NormalizedOperatingNi) {
        throw 'Reported LTM income does not reconcile.'
    }
    [pscustomobject]$base
}

$history = Get-HistoricalFlows
$costOfEquity = $treasury + $premium
$shareCount = ($sharesA+$sharesB)/1000000 + $awards
$q4OperatingIncome = [decimal]$q4.Sales-$q4.Cost-$q4.Rd-$q4.Sga
$q4AllCash = $q4OperatingIncome + $q4.Sbc + $q4.Da + $q4.Portfolio - $q4.Wc - $q4.Capex - $q4.AwardTax
$cashOutsideOperations = $liquidSept + $q4Elapsed * $q4AllCash - $holdCash
$investedSept = $holdCash + $bankCollateral + $septEquipment + $startIntangibles + $rouOverLease + $septNetOtherOperating
$debtShare = $existingBorrowing / $investedSept
if ($debtShare -ne 0) { throw 'Independent zero-debt case requires a zero opening balance.' }
$equipmentOpening = $septEquipment + $q4Elapsed * ($q4.Capex - $q4.Da)
$wcOpening = $septNetOtherOperating + $q4Elapsed * $q4.Wc
$openingNetAssets = $equipmentOpening + $startIntangibles + $holdCash + $bankCollateral + $rouOverLease + $wcOpening
$recentUsableLoss = (-$reported.Net[3] - $q4Elapsed * ($q4OperatingIncome + $q4.Portfolio)) * $tax.UsableRecentLoss

function New-FreightInputs([string]$id) {
    $previousEnd = 0d
    $p = 0
    foreach ($line in ($drivers[$id].Trim() -split '\r?\n')) {
        $p++
        $v = [decimal[]]($line -split ' +')
        $months = 1d
        $decSales = 0d
        $activeD = ($previousEnd + $v[1])/2
        if ($p -eq 1) {
            $months = $monthsInP1
            $decSales = $stubSales
            $activeD = $firstActiveD[$id]
        }
        $previousEnd = $v[1]
        $adjust = [math]::Min(1d, [decimal]($p-1)/6)
        $dMilesPerTruck = $v[3] * (1 + ($paidScaling[$id]-1)*$adjust)
        $milesT = $months*$v[0]*$v[2]/1000
        $milesD = $months*$activeD*$dMilesPerTruck/1000
        [pscustomobject]@{
            P=$p; Sales=$milesT*$v[4]+$milesD*$v[5]+$decSales; DSales=$milesD*$v[5]
            Direct=$milesT*$v[6]+$milesD*$v[7]+$months*$v[8]
            Rd=$months*$v[9]; Sga=$months*$v[10]+($milesT*$v[4]+$milesD*$v[5])*$sgaRate[$id]
            Capex=$months*$v[11]; WcRate=$v[12]; SbcRate=$v[13]; TTrucks=$v[0]; DTrucks=$activeD
            TAnnualMiles=$v[2]; DAnnualMiles=$dMilesPerTruck; TPrice=$v[4]; DPrice=$v[5]; DEnd=$v[1]
        }
    }
}

function Get-Ledger {
    @{
        Federal=$tax.FederalCarry+$recentUsableLoss; StateOld=$tax.StateCarry
        StateNew=$recentUsableLoss*$tax.StateNewLossUse; FCredit=$tax.FederalCredit
        SCredit=$tax.StateCredit; Fs=$tax.CamtLoss+$recentUsableLoss; CamtApplies=$false
        Afsincome=[System.Collections.Generic.List[decimal]]::new()
    }
}

function Get-Tax($ledger,[decimal]$income,[int]$p,[bool]$deductState) {
    if ($p -ge 3) { $ledger.StateOld *= 1-$tax.Expiry }
    if ($p -ge 6) { $ledger.SCredit *= 1-$tax.Expiry }
    if ($p -ge 4) {
        $past = ($ledger.Afsincome[$p-2]+$ledger.Afsincome[$p-3]+$ledger.Afsincome[$p-4])/3
        $ledger.CamtApplies = $ledger.CamtApplies -or ($past -gt $tax.CamtThreshold)
    }
    if ($income -le 0) {
        $ledger.Afsincome.Add($income)
        $ledger.Federal -= $income
        $ledger.StateNew -= $income*$tax.StateNewLossUse
        $ledger.Fs -= $income
        return 0d
    }
    $useOldState = [math]::Min($ledger.StateOld,$income*$tax.UseLimit)
    $useNewState = [math]::Min($ledger.StateNew,$income*$tax.UseLimit-$useOldState)
    $ledger.StateOld -= $useOldState
    $ledger.StateNew -= $useNewState
    $grossState = $tax.State*($income-$useOldState-$useNewState)
    $available = [math]::Min($ledger.SCredit,$grossState/2)
    $paidState = $grossState-$available
    $ledger.SCredit -= $available

    $taxable = $income
    if ($deductState) { $taxable -= $paidState }
    $ledger.Afsincome.Add($taxable)
    $fedLoss = [math]::Min($ledger.Federal,$taxable*$tax.UseLimit)
    $fsLoss = [math]::Min($ledger.Fs,$taxable*$tax.UseLimit)
    $ledger.Federal -= $fedLoss
    $ledger.Fs -= $fsLoss
    $federal = ($taxable-$fedLoss)*$tax.Federal
    if ($ledger.CamtApplies) { $federal = [math]::Max($federal,($taxable-$fsLoss)*$tax.CamtRate) }
    $creditCap = $federal-[math]::Max(0d,$federal-$tax.CreditThreshold)/4
    $usedCredit = [math]::Min($ledger.FCredit,$creditCap)
    $ledger.FCredit -= $usedCredit
    $paidState + $federal - $usedCredit
}

function Get-AnnualRoll([string]$id,[bool]$deductState,[bool]$lockFade) {
    $activity = @(New-FreightInputs $id)
    $ipSalesBase = 0d
    for ($i=0; $i -lt $ipFullYears; $i++) { $ipSalesBase += $activity[$i].Sales }
    $ipSalesBase += $activity[$ipFullYears].Sales*$ipLastWeight
    $ledger = Get-Ledger
    $equipment = $equipmentOpening
    $ip = $startIntangibles
    $otherWc = $wcOpening
    $cash = $holdCash
    $ownerEquity = $openingNetAssets
    $frozen = $null
    foreach ($activityRow in $activity) {
        $p = $activityRow.P
        $sales = $activityRow.Sales
        $rd = $activityRow.Rd
        $sga = $activityRow.Sga
        $direct = $activityRow.Direct
        $capex = $activityRow.Capex
        $sbc = ($rd+$sga)*$activityRow.SbcRate
        $plantDep = $equipment*$plantOpeningRate + $capex*$plantNewRate
        if ($p -eq 1) {
            $decDep = [decimal]$q4.Da/3
            $decCapex = [decimal]$q4.Capex/3
            $plantDep = $decDep + ($equipment+$decCapex-$decDep)*$monthsInP1*$plantOpeningRate + $capex*$plantNewRate
            $capex += $decCapex
            $direct += ([decimal]$q4.Cost-$directDepShare*$q4.Da)/3
            $rd += ([decimal]$q4.Rd-(1-$directDepShare)*$q4.Da)/3
            $sga += [decimal]$q4.Sga/3
            $sbc += [decimal]$q4.Sbc/3
        }
        $amort = 0d
        if ($p -le $ipFullYears) { $amort = $startIntangibles*$sales/$ipSalesBase }
        elseif ($p -eq $ipFullYears+1) { $amort = $ip }
        $nextWc = $sales*$activityRow.WcRate - ($rd+$sga)*$opexAccrualRate
        $nextCash = [math]::Max($holdCash,$sales*$minimumCashToSales)
        if ($lockFade -and $p -gt $fadeYear) {
            $capex = $sales*$frozen.CapRatio
            $plantDep = $sales*$frozen.DepRatio-$amort
            $nextWc = $sales*$frozen.WcRatio
        }
        $dep = $plantDep+$amort
        $cogs = $direct+$plantDep*$directDepShare+$amort
        $ebit = $sales-$direct-$rd-$sga-$dep
        if ($lockFade -and $p -gt $fadeYear) { $ebit = $sales*$frozen.Margin }
        $margin = $ebit/$sales
        if ($p -eq $fadeYear) {
            $frozen = @{CapRatio=$capex/$sales; DepRatio=$dep/$sales; WcRatio=$nextWc/$sales; Margin=$margin}
        }
        $currentTax = Get-Tax $ledger $ebit $p $deductState
        $ni = $ebit-$currentTax
        $wcInvestment = ($nextWc+$nextCash)-($otherWc+$cash)
        $cf = $ni+$dep-$capex-$wcInvestment
        $ownerEquity += $ni - $cf
        $equipment += $capex - $plantDep
        $ip -= $amort
        $otherWc = $nextWc
        $cash = $nextCash
        $lease = $septLease + [math]::Max(0d,$activityRow.TTrucks-$leaseTrigger[$id])*$leasePerTruck[$id]
        $assets = $equipment+$ip+$cash+$bankCollateral+$lease+$rouOverLease+[math]::Max($otherWc,0d)
        $liabilities = $lease+[math]::Max(-$otherWc,0d)
        $balance = $assets-$liabilities-$ownerEquity
        if ([math]::Abs($balance) -gt .000001d) { throw "Balance failed $id P$p." }
        if ($plantDep -lt 0 -or $equipment -lt 0) {
            throw "Negative fixed asset input $id P$p. Frozen: $lockFade. Plant D&A: $plantDep. Equipment: $equipment. Sales: $sales. Amortization: $amort."
        }
        [pscustomobject]@{
            ID=$id; P=$p; Sales=$sales; DSales=$activityRow.DSales; Cogs=$cogs; Rd=$rd+$plantDep*(1-$directDepShare)
            Sga=$sga; Sbc=$sbc; Ebit=$ebit; Margin=$margin; Tax=$currentTax; NI=$ni; CF=$cf
            DAndA=$dep; LegacyAmort=$amort; Capex=$capex; WcInvestment=$wcInvestment; Cash=$cash; WC=$otherWc
            Assets=$assets; Liab=$liabilities; Equity=$ownerEquity; Balance=$balance
            FederalNol=$ledger.Federal; StateNol=$ledger.StateOld+$ledger.StateNew
        }
    }
}

function Get-PresentValue([string]$id,$rows,[decimal]$rate,[bool]$deductState,[bool]$premiumAllowed) {
    $sum = 0d
    foreach ($row in $rows) { $sum += $row.CF * (Get-Discount $rate $row.P) }
    $incremental = $rate
    if ($id -eq 'A' -and $premiumAllowed) { $incremental = $baseR }
    $last = $rows[-1]
    $g = $growth[$id]
    $terminalTax = $tax.State+$tax.Federal
    if ($deductState) { $terminalTax -= $tax.State*$tax.Federal }
    if ($rate -le $g -or [math]::Abs($last.Sales/$rows[-2].Sales-1-$g) -gt .02d) { throw "Fade failed for $id." }
    $sales11 = $last.Sales*(1+$g)
    $nopat11 = $sales11*$last.Margin*(1-$terminalTax)
    $invest11 = $nopat11*$g/$incremental
    $owner11 = $nopat11-$invest11
    $terminal = $owner11/($rate-$g)
    $pvTerminal = $terminal*(Get-Discount $rate 10)
    $unfloored = ($sum+$pvTerminal+$cashOutsideOperations)/$shareCount
    $ratioInvestment = ($last.Capex-$last.DAndA)*(1+$g)+$last.WC*$g+[math]::Max($holdCash,$minimumCashToSales*$sales11)-$last.Cash
    [pscustomobject]@{
        Price=[math]::Max(0d,$unfloored); Unfloored=$unfloored; PVFlows=$sum; Sales11=$sales11
        Nopat11=$nopat11; R=$incremental; Growth=$g; Invest11=$invest11; RatioInvestment=$ratioInvestment
        Owner11=$owner11; Terminal=$terminal; PVTerminal=$pvTerminal; Equity=$unfloored*$shareCount
    }
}

function Invoke-Check([bool]$deductState,[bool]$premiumAllowed) {
    $weighted = 0d
    foreach ($id in 'A','B','C') {
        $rows = @(Get-AnnualRoll $id $deductState $false)
        $freeze = @(Get-AnnualRoll $id $deductState $true)
        $base = Get-PresentValue $id $rows $costOfEquity $deductState $premiumAllowed
        $lower = Get-PresentValue $id $rows ($costOfEquity-$rateBump) $deductState $premiumAllowed
        $upper = Get-PresentValue $id $rows ($costOfEquity+$rateBump) $deductState $premiumAllowed
        $locked = Get-PresentValue $id $freeze $costOfEquity $deductState $premiumAllowed
        $weighted += $prob[$id]*$base.Price
        $revenueInputs = @(New-FreightInputs $id)
        $annual27 = $rows[0].Sales-$stubSales+($revenueInputs[1].TTrucks*$revenueInputs[1].TAnnualMiles*$revenueInputs[1].TPrice +
                    $revenueInputs[0].DEnd*$revenueInputs[1].DAnnualMiles*$revenueInputs[1].DPrice)/12000
        $cum = 0d
        $peak = 0d
        $peakPeriod = 0
        $maxBalance = 0d
        foreach ($row in $rows) {
            $cum += $row.CF
            if (-$cum -gt $peak) { $peak=-$cum; $peakPeriod=$row.P }
            $maxBalance = [math]::Max($maxBalance, [math]::Abs($row.Balance))
        }
        if (-not $deductState -and $premiumAllowed -and [math]::Abs($base.Unfloored-$reportedRef[$id]) -gt .0000001d) {
            throw "Original $id refute mismatch."
        }
        [pscustomobject]@{
            ID=$id; Probability=$prob[$id]; Value=$base.Price; Raw=$base.Unfloored; Lower=$lower.Unfloored
            Upper=$upper.Unfloored; Frozen=$locked.Unfloored; NoDebt=$base.Unfloored; P1=$rows[0].Sales; FY27=$annual27
            P5=$rows[4].Sales; P5Gap=$rows[4].Sales/$weighP5[$id]-1
            P10=$rows[-1].Sales; P10Gap=$rows[-1].Sales/$weighP10[$id]-1
            Growth10=$rows[-1].Sales/$rows[-2].Sales-1; Margin10=$rows[-1].Margin
            IncrementalEbitMargin=($rows[-1].Ebit-$rows[-2].Ebit)/($rows[-1].Sales-$rows[-2].Sales)
            IncrementalEbitMarginExLegacy=($rows[-1].Ebit+$rows[-1].LegacyAmort-$rows[-2].Ebit-$rows[-2].LegacyAmort)/($rows[-1].Sales-$rows[-2].Sales)
            GrossMargin10=1-$rows[-1].Cogs/$rows[-1].Sales; RdRatio10=$rows[-1].Rd/$rows[-1].Sales
            Peak=$peak; PeakPeriod=$peakPeriod; PeakAboveExcess=$peak-$cashOutsideOperations
            FirstPositive=(($rows | Where-Object CF -gt 0 | Select-Object -First 1).P)
            MaxBalance=$maxBalance
            Sales11=$base.Sales11; Nopat11=$base.Nopat11; R=$base.R; Invest11=$base.Invest11
            RatioInvestment=$base.RatioInvestment; Owner11=$base.Owner11; PVFlows=$base.PVFlows; Terminal=$base.Terminal
            PVTerminal=$base.PVTerminal; Equity=$base.Equity; Rows=$rows
        }
    }
    $proceeds = $workout.RemainingCash+$bankCollateral+$equipmentOpening*$workout.PpeRecovery+$workout.IpSale
    $senior = $workout.Payables+$workout.Lease+$workout.Purchase+$workout.WindDown
    $raw = ($proceeds-$senior)*(Get-Discount $costOfEquity $workout.Year)/$shareCount
    if ([math]::Abs($raw-$reportedRef.D) -gt .0000001d) { throw 'Original D refute mismatch.' }
    [pscustomobject]@{ID='D'; Probability=$prob.D; Value=[math]::Max(0d,$raw); Raw=$raw; Proceeds=$proceeds; Claims=$senior}
    [pscustomobject]@{ID='Weighted'; Value=$weighted+[math]::Max(0d,$raw)*$prob.D}
}

if ($Mode -eq 'History') {
    $history
    [pscustomobject]@{
        Rate=$costOfEquity; Shares=$shareCount; Excess=$cashOutsideOperations; InvestedSept=$investedSept
        OpeningDebtShare=$debtShare; OpeningPpe=$equipmentOpening; OpeningWc=$wcOpening
        OpeningNetAssets=$openingNetAssets; Q4OperatingIncome=$q4OperatingIncome; Q4CashIncludingAward=$q4AllCash
    }
    return
}

$prior = @(Invoke-Check $false $true)
if ($Mode -eq 'Prior') { $prior; return }
$taxCorrected = @(Invoke-Check $true $true)
if ($Mode -eq 'Tax') { $taxCorrected; return }
$corrected = @(Invoke-Check $true $false)
if ($Mode -eq 'Changes') {
    for ($i=0; $i -lt $corrected.Count; $i++) {
        [pscustomobject]@{
            ID=$corrected[$i].ID; TaxEffect=$taxCorrected[$i].Value-$prior[$i].Value
            PremiumEffect=$corrected[$i].Value-$taxCorrected[$i].Value
            Before=$prior[$i].Value; After=$corrected[$i].Value
        }
    }
    return
}
if ($Mode -eq 'Flows') {
    foreach ($outcome in $corrected) { $outcome.Rows }
    return
}
$corrected


