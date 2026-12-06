$ErrorActionPreference = 'Stop'

# Opendoor Technologies Inc. (OPEN) refute-stage audit.
# Currency is USD millions unless stated. Share counts are millions.
# This script reads only the prior stage's stated outcome-driver arrays, then
# re-derives the financial statements, owner-cash bridge and DCF independently.

function AD([string]$x) { return [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
function AF([decimal]$x, [int]$n = 6) { return [math]::Round($x, $n) }

$decimalTest = (AD '2') + (AD '3')
if ($decimalTest -ne (AD '5')) { throw 'Decimal arithmetic self-test failed.' }

# Inputs rechecked from primary sources.
$auditTreasury = AD '0.0488'       # Treasury Daily Par Curve, 2026-11-09
$auditErp = AD '0.0441'            # Damodaran monthly implied ERP, 2026-11-01
$auditR = $auditTreasury + $auditErp
$auditShares = AD '961.776919'
$auditExcessAssets = AD '458'
$auditOperatingCash = AD '500'
$auditTaxRate = AD '0.24'
$auditOpeningNol = AD '3000'

# 2026-09-30 operating balance-sheet inputs.
$auditInventory0 = AD '2568'
$auditRestricted0 = AD '98'
$auditWarehouse0 = AD '2364'
$auditOtherNwc0 = AD '-42'
$auditFixed0 = AD '72'
$auditDebt0 = AD '698'
$auditNetInventory0 = $auditInventory0 + $auditRestricted0 - $auditWarehouse0
$auditIc0 = $auditOperatingCash + $auditNetInventory0 + $auditOtherNwc0 + $auditFixed0
$auditL = $auditDebt0 / $auditIc0
$auditRestrictedPct = $auditRestricted0 / $auditInventory0
$auditWarehousePct = $auditWarehouse0 / $auditInventory0

# Q3 interest-income run-rate yield: $8m x 4 / average total cash and restricted
# cash of $962m at 6/30 and $1,008m at 9/30. Applied only to operating cash.
$auditCashYield = ((AD '8') * (AD '4')) / (((AD '962') + (AD '1008')) / (AD '2'))
$auditOperatingCashInterest = $auditOperatingCash * $auditCashYield

# 2030 note timing within P4 (2029-11-10 through 2030-11-09): A matures
# 2030-05-15 and B matures 2030-08-15. Principal weights are $62m/$650m.
$auditAWeight = (AD '62') / (AD '712')
$auditBWeight = (AD '650') / (AD '712')
$auditCurrentDaysA = AD '186'
$auditCurrentDaysB = AD '278'
$auditDays = AD '365'
$auditCurrentFractionP4 = ($auditAWeight * $auditCurrentDaysA / $auditDays) + ($auditBWeight * $auditCurrentDaysB / $auditDays)
$auditNewFractionP4 = (AD '1') - $auditCurrentFractionP4
$auditCurrentParentRate = AD '0.0125'

# Recompute TTM baseline directly from FY2025 + 9M26 - 9M25.
function AuditTtm([decimal]$fy, [decimal]$cytd, [decimal]$pytd) { return $fy + $cytd - $pytd }
$auditTtmRevenue = AuditTtm (AD '4371') (AD '2625') (AD '3635')
$auditTtmNetIncome = AuditTtm (AD '-1300') (AD '-553') (AD '-204')
$auditTtmDa = AuditTtm (AD '44') (AD '24') (AD '33')
$auditTtmCapex = AuditTtm (AD '12') (AD '13') (AD '9')
$auditTtmSbc = AuditTtm (AD '159') (AD '347') (AD '54')
$auditWcFy = -((AD '0') + (AD '2') + (AD '1172') - (AD '9') - (AD '7') - (AD '2') - (AD '1'))
$auditWcCytd = -((AD '-24') + (AD '23') - (AD '10') - (AD '1703') + (AD '38') - (AD '26') + (AD '5') - (AD '1'))
$auditWcPytd = -((AD '0') - (AD '3') + (AD '1054') - (AD '15') + (AD '4') + (AD '6') - (AD '1'))
$auditTtmWc = AuditTtm $auditWcFy $auditWcCytd $auditWcPytd
$auditBorrowFy = (AD '75') - (AD '1176') + (AD '684') - (AD '1489')
$auditBorrowCytd = (AD '650') - (AD '135') + (AD '1766') - (AD '526')
$auditBorrowPytd = (AD '75') + (AD '684') - (AD '1268')
$auditTtmBorrow = AuditTtm $auditBorrowFy $auditBorrowCytd $auditBorrowPytd
$auditWarehouseBorrowFy = (AD '684') - (AD '1489')
$auditWarehouseBorrowCytd = (AD '1766') - (AD '526')
$auditWarehouseBorrowPytd = (AD '684') - (AD '1268')
$auditTtmWarehouseBorrow = AuditTtm $auditWarehouseBorrowFy $auditWarehouseBorrowCytd $auditWarehouseBorrowPytd
$auditTtmParentBorrow = $auditTtmBorrow - $auditTtmWarehouseBorrow
$auditTtmRecastWc = $auditTtmWc - $auditTtmWarehouseBorrow
$auditTtmOtherReinvestment = AD '10'
$auditTtmOwnerCash = $auditTtmNetIncome + $auditTtmDa - $auditTtmCapex - $auditTtmWc - $auditTtmOtherReinvestment + $auditTtmBorrow

# Load the stated model-driver arrays. No prior modeled row or valuation is used
# in the independent Build-AuditOutcome calculation below.
. .\03-model-dcf.ps1 | Out-Null

function Get-AuditParentRate {
    param([hashtable]$Cfg, [int]$Period, [bool]$CorrectP4Timing, [bool]$RefiYieldSensitivity)
    if ($Period -le 3) { return $auditCurrentParentRate }
    if ($RefiYieldSensitivity -and $Cfg.Id -in @('O1','O2','O3')) { $newRate = AD '0.0948' }
    else { $newRate = $Cfg.RefiRate }
    if ($Period -eq 4 -and $CorrectP4Timing) {
        return ($auditCurrentFractionP4 * $auditCurrentParentRate) + ($auditNewFractionP4 * $newRate)
    }
    return $newRate
}

function Build-AuditOutcome {
    param(
        [hashtable]$Cfg,
        [bool]$AddOperatingCashIncome = $false,
        [bool]$CorrectP4Timing = $false,
        [bool]$CorrectCapacityPlug = $false,
        [bool]$RefiYieldSensitivity = $false,
        [bool]$NoFade = $false
    )
    $rows = @()
    $openingGrossInventory = $auditInventory0
    $openingNetInventory = $auditNetInventory0
    $openingNwc = $auditOtherNwc0
    $openingFixed = $auditFixed0
    $openingDebt = $auditDebt0
    $nol = $auditOpeningNol
    $cumulativeInvestment = AD '0'

    for ($i=0; $i -lt 10; $i++) {
        $j = $i
        if ($NoFade -and $i -ge 7) { $j = 6 }
        $ownedRevenue = $Cfg.OwnedHomes[$i] * $homePriceK[$i] / (AD '1000')
        $feeRevenue = $Cfg.AssetLightTx[$i] * $Cfg.FeeK[$i] / (AD '1000')
        $revenue = $ownedRevenue + $feeRevenue
        $da = $revenue * $Cfg.DaRatio[$j]
        $capex = $revenue * $Cfg.CapexRatio[$j]
        if ($i -lt 3) { $sbc = $Cfg.SbcAmountFirst3[$i] } else { $sbc = $revenue * $Cfg.RecurringSbcRatio }
        $cashOperatingIncome = $revenue * $Cfg.CashOperatingMargin[$j]
        $ebit = $cashOperatingIncome - $sbc - $da
        $parentRate = Get-AuditParentRate $Cfg ($i+1) $CorrectP4Timing $RefiYieldSensitivity
        $parentInterest = $openingDebt * $parentRate
        if ($AddOperatingCashIncome) { $cashInterest = $auditOperatingCashInterest } else { $cashInterest = AD '0' }
        $pretax = $ebit + $cashInterest - $parentInterest
        if ($pretax -gt 0) {
            $maxUse = $pretax * (AD '0.80')
            if ($nol -lt $maxUse) { $nolUse = $nol } else { $nolUse = $maxUse }
            $tax = ($pretax - $nolUse) * $auditTaxRate
            $nol -= $nolUse
        } else {
            $tax = AD '0'
            $nol -= $pretax
        }
        $netIncome = $pretax - $tax

        $grossInventory = $ownedRevenue * $Cfg.InventoryRatio[$j]
        $restricted = $grossInventory * $auditRestrictedPct
        $warehouse = $grossInventory * $auditWarehousePct
        $netInventory = $grossInventory + $restricted - $warehouse
        $nwc = $revenue * $Cfg.NwcRatio[$j]
        $wcInvestment = $nwc - $openingNwc
        $inventoryInvestment = $netInventory - $openingNetInventory
        $fixed = $openingFixed + $capex - $da
        $netInvestment = $capex - $da + $wcInvestment + $inventoryInvestment
        $netBorrowing = $auditL * $netInvestment
        $debt = $openingDebt + $netBorrowing
        $ic = $auditOperatingCash + $netInventory + $nwc + $fixed
        $ownerCashPre = $netIncome + $da - $capex - $wcInvestment - $inventoryInvestment
        $ownerCash = $ownerCashPre + $netBorrowing
        $cumulativeInvestment += $netInvestment
        $balanceCheck = $ic - ($auditIc0 + $cumulativeInvestment)
        $totalTx = $Cfg.OwnedHomes[$i] + $Cfg.AssetLightTx[$i]
        $feeContribution = $feeRevenue * $Cfg.FeeContributionMargin[$j]

        $rows += [pscustomobject]@{
            Period=$i+1; Revenue=$revenue; OwnedRevenue=$ownedRevenue; FeeRevenue=$feeRevenue
            OwnedHomes=$Cfg.OwnedHomes[$i]; AssetLightTx=$Cfg.AssetLightTx[$i]
            TotalTransactions=$totalTx; AssetLightShare=$Cfg.AssetLightTx[$i]/$totalTx
            OwnedRiskShare=$Cfg.OwnedHomes[$i]/$totalTx; FeeContribution=$feeContribution
            CashOperatingIncome=$cashOperatingIncome; SBC=$sbc; DA=$da; EBIT=$ebit
            CashInterest=$cashInterest; ParentRate=$parentRate; ParentInterest=$parentInterest
            Pretax=$pretax; Tax=$tax; NetIncome=$netIncome; NOL=$nol
            Capex=$capex; WorkingCapitalInvestment=$wcInvestment
            InventoryInvestment=$inventoryInvestment; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCashPreFinancing=$ownerCashPre; OwnerCash=$ownerCash
            GrossInventory=$grossInventory; RestrictedCash=$restricted; Warehouse=$warehouse
            NetInventory=$netInventory; NWC=$nwc; FixedAssets=$fixed
            InvestedCapital=$ic; ParentDebt=$debt; BalanceCheck=$balanceCheck
        }
        $openingGrossInventory=$grossInventory
        $openingNetInventory=$netInventory
        $openingNwc=$nwc
        $openingFixed=$fixed
        $openingDebt=$debt
    }

    $last=$rows[9]
    $g=$Cfg.TerminalGrowth
    if ($NoFade) { $j=6 } else { $j=9 }
    $termRevenue=$last.Revenue*((AD '1')+$g)
    $termOwnedRevenue=$last.OwnedRevenue*((AD '1')+$g)
    $termDa=$termRevenue*$Cfg.DaRatio[$j]
    $termCapex=$termRevenue*$Cfg.CapexRatio[$j]
    $termSbc=$termRevenue*$Cfg.RecurringSbcRatio
    $termGrossInventory=$termOwnedRevenue*$Cfg.InventoryRatio[$j]
    $termNetInventory=$termGrossInventory*((AD '1')+$auditRestrictedPct-$auditWarehousePct)
    $termNwc=$termRevenue*$Cfg.NwcRatio[$j]
    $termWcInvestment=$termNwc-$last.NWC
    $termInventoryInvestment=$termNetInventory-$last.NetInventory
    $baseNetInvestment=$termCapex-$termDa+$termWcInvestment+$termInventoryInvestment

    if (-not $NoFade -and $Cfg.Id -ne 'O4') {
        $targetNopat=$Cfg.TerminalRoic*$last.InvestedCapital
        $requiredNetInvestment=$g*$last.InvestedCapital
        $capacityPlug=$requiredNetInvestment-$baseNetInvestment
        if ($capacityPlug -lt 0) { $capacityPlug=AD '0'; $requiredNetInvestment=$baseNetInvestment }
        if ($CorrectCapacityPlug -and $capacityPlug -gt 0) {
            $capacityPlug=AD '0'
            $requiredNetInvestment=$baseNetInvestment
            $targetNopat=$Cfg.TerminalRoic*$baseNetInvestment/$g
        }
        $termEbit=$targetNopat/((AD '1')-$auditTaxRate)
    } else {
        $termEbit=($termRevenue*$Cfg.CashOperatingMargin[$j])-$termSbc-$termDa
        $targetNopat=$termEbit*((AD '1')-$auditTaxRate)
        $requiredNetInvestment=$baseNetInvestment
        $capacityPlug=AD '0'
    }
    $termRate=Get-AuditParentRate $Cfg 11 $CorrectP4Timing $RefiYieldSensitivity
    $termParentInterest=$last.ParentDebt*$termRate
    if ($AddOperatingCashIncome) { $termCashInterest=$auditOperatingCashInterest } else { $termCashInterest=AD '0' }
    $termPretax=$termEbit+$termCashInterest-$termParentInterest
    if ($termPretax -gt 0) { $termTax=$termPretax*$auditTaxRate } else { $termTax=AD '0' }
    $termNetBorrowing=$auditL*$requiredNetInvestment
    $termOwnerCash=($termPretax-$termTax)-((AD '1')-$auditL)*$requiredNetInvestment
    $termIc=$last.InvestedCapital+$requiredNetInvestment
    $termDebt=$last.ParentDebt+$termNetBorrowing
    $termBalanceCheck=$termIc-($last.InvestedCapital+$requiredNetInvestment)
    $termReinvestmentRate=if($targetNopat -ne 0){$requiredNetInvestment/$targetNopat}else{AD '0'}
    $termRonic=if($termReinvestmentRate -ne 0){$g/$termReinvestmentRate}else{AD '0'}

    $terminal=[pscustomobject]@{
        Growth=$g; Revenue=$termRevenue; EBIT=$termEbit; NOPAT=$targetNopat
        Pretax=$termPretax; Tax=$termTax; CashInterest=$termCashInterest
        NetInvestment=$requiredNetInvestment; BaseNetInvestment=$baseNetInvestment
        CapacityPlug=$capacityPlug; NetBorrowing=$termNetBorrowing; OwnerCash=$termOwnerCash
        ParentRate=$termRate; ParentInterest=$termParentInterest
        InvestedCapital=$termIc; ParentDebt=$termDebt; BalanceCheck=$termBalanceCheck
        ReinvestmentRate=$termReinvestmentRate; RONIC=$termRonic
    }
    return [pscustomobject]@{Config=$Cfg; Rows=$rows; Terminal=$terminal}
}

function Get-AuditValue {
    param($Model, [bool]$FiniteNolTail=$false)
    $factor=AD '1'; $pvInterim=AD '0'
    foreach($row in $Model.Rows){
        $factor*=((AD '1')+$auditR)
        $pvInterim+=$row.OwnerCash/$factor
    }
    $t=$Model.Terminal
    if(-not $FiniteNolTail -or $t.Pretax -le 0){
        # Full-tax terminal; separate a constant operating-cash interest annuity.
        $constantAfterTax=$t.CashInterest*((AD '1')-$auditTaxRate)
        $growFlow=$t.OwnerCash-$constantAfterTax
        $tv10=($growFlow/($auditR-$t.Growth))+($constantAfterTax/$auditR)
        $explicitTailPv10=AD '0'; $nolYears=0; $nolEnd=$Model.Rows[9].NOL
    } else {
        # Explicit finite NOL shield, followed by a normal full-tax terminal.
        $nol=$Model.Rows[9].NOL
        $ic=$Model.Rows[9].InvestedCapital
        $debt=$Model.Rows[9].ParentDebt
        $nopat=$t.NOPAT
        $tailFactor=AD '1'; $explicitTailPv10=AD '0'; $nolYears=0
        $permanentNoTax=$false
        for($k=1; $k -le 200; $k++){
            $ebit=$nopat/((AD '1')-$auditTaxRate)
            $pretax=$ebit+$t.CashInterest-($debt*$t.ParentRate)
            if($pretax -gt 0){
                $maxUse=$pretax*(AD '0.80')
                if($nol -lt $maxUse){$use=$nol}else{$use=$maxUse}
                $tax=($pretax-$use)*$auditTaxRate
                $nol-=$use
            }else{$tax=AD '0';$nol-=$pretax}
            $netInvestment=$t.Growth*$ic
            $flow=($pretax-$tax)-((AD '1')-$auditL)*$netInvestment
            $tailFactor*=((AD '1')+$auditR)
            $explicitTailPv10+=$flow/$tailFactor
            $ic+=$netInvestment
            $debt+=$auditL*$netInvestment
            $nopat*=((AD '1')+$t.Growth)
            $nolYears=$k
            if($nol -le 0){break}
            $nextEbit=$nopat/((AD '1')-$auditTaxRate)
            $nextGrowPretax=$nextEbit-($debt*$t.ParentRate)
            if(($nextGrowPretax+$t.CashInterest) -le 0 -and $nextGrowPretax -le 0){
                # Pretax income has turned negative and the growing component is
                # negative, so the NOL can never be exhausted. Capitalize the
                # no-tax common flow from the next year.
                $nextNetInvestment=$t.Growth*$ic
                $nextGrowFlow=$nextGrowPretax-(((AD '1')-$auditL)*$nextNetInvestment)
                $tailRemainder=(($nextGrowFlow/($auditR-$t.Growth))+($t.CashInterest/$auditR))/$tailFactor
                $permanentNoTax=$true
                break
            }
        }
        if(-not $permanentNoTax){
            if($nol -gt 0){throw "NOL did not exhaust within tail for $($Model.Config.Id)"}
            # First fully taxed year after exhaustion.
            $ebit=$nopat/((AD '1')-$auditTaxRate)
            $debtInterest=$debt*$t.ParentRate
            $netInvestment=$t.Growth*$ic
            $constantAfterTax=$t.CashInterest*((AD '1')-$auditTaxRate)
            $growFlow=(($ebit-$debtInterest)*((AD '1')-$auditTaxRate))-(((AD '1')-$auditL)*$netInvestment)
            $tailRemainder=(($growFlow/($auditR-$t.Growth))+($constantAfterTax/$auditR))/$tailFactor
        }
        $tv10=$explicitTailPv10+$tailRemainder
        $nolEnd=$nol
    }
    $pvTerminal=$tv10/$factor
    $unfloored=$auditExcessAssets+$pvInterim+$pvTerminal
    if($unfloored -lt 0){$equity=AD '0'}else{$equity=$unfloored}
    return [pscustomobject]@{
        PVInterim=$pvInterim; TV10=$tv10; PVTerminal=$pvTerminal
        Unfloored=$unfloored; Equity=$equity; PerShare=$equity/$auditShares
        UnflooredPerShare=$unfloored/$auditShares; NolTailYears=$nolYears
        ExplicitTailPv10=$explicitTailPv10; NolEnd=$nolEnd
    }
}

function Get-AuditBundle {
    param([hashtable]$Cfg,[bool]$Cash=$false,[bool]$Timing=$false,[bool]$Capacity=$false,[bool]$RefiSensitivity=$false,[bool]$FiniteNol=$false,[bool]$NoFade=$false)
    $m=Build-AuditOutcome $Cfg $Cash $Timing $Capacity $RefiSensitivity $NoFade
    $v=Get-AuditValue $m $FiniteNol
    return [pscustomobject]@{Model=$m;Value=$v}
}

$audit=@{}
foreach($cfg in $outcomes){
    $audit[$cfg.Id]=[pscustomobject]@{
        Base=Get-AuditBundle $cfg
        Nol=Get-AuditBundle $cfg $false $false $false $false $true
        Cash=Get-AuditBundle $cfg $true
        CashNol=Get-AuditBundle $cfg $true $false $false $false $true
        Timing=Get-AuditBundle $cfg $false $true
        CashTimingNol=Get-AuditBundle $cfg $true $true $false $false $true
        Capacity=Get-AuditBundle $cfg $false $false $true
        RefiSensitivity=Get-AuditBundle $cfg $false $true $false $true
        Corrected=Get-AuditBundle $cfg $true $true $true $false $true
        NoFade=Get-AuditBundle $cfg $false $false $false $false $false $true
    }
}

# O5 independent event-mechanism recomputation.
$auditO5Funding=@((AD '450'),(AD '300'),(AD '100'))
$auditO5Factor=AD '1';$auditO5Pv=AD '0'
foreach($flow in $auditO5Funding){$auditO5Factor*=((AD '1')+$auditR);$auditO5Pv-=($flow/$auditO5Factor)}
$auditO5Unfloored=$auditExcessAssets+$auditO5Pv
$auditO5Value=if($auditO5Unfloored -gt 0){$auditO5Unfloored/$auditShares}else{AD '0'}

$auditProbabilitySum=($outcomes|ForEach-Object{$_.Probability}|Measure-Object -Sum).Sum+(AD '0.12')
$auditWeightedBase=AD '0';$auditWeightedSeq1=AD '0';$auditWeightedSeq2=AD '0';$auditWeightedSeq3=AD '0';$auditWeightedCorrected=AD '0';$auditWeightedNoFade=AD '0'
foreach($cfg in $outcomes){
    $auditWeightedBase+=$cfg.Probability*$audit[$cfg.Id].Base.Value.PerShare
    $auditWeightedSeq1+=$cfg.Probability*$audit[$cfg.Id].Nol.Value.PerShare
    $auditWeightedSeq2+=$cfg.Probability*$audit[$cfg.Id].CashNol.Value.PerShare
    $auditWeightedSeq3+=$cfg.Probability*$audit[$cfg.Id].CashTimingNol.Value.PerShare
    $auditWeightedCorrected+=$cfg.Probability*$audit[$cfg.Id].Corrected.Value.PerShare
    $auditWeightedNoFade+=$cfg.Probability*$audit[$cfg.Id].NoFade.Value.PerShare
}
$auditWeightedBase+=(AD '0.12')*$auditO5Value
$auditWeightedSeq1+=(AD '0.12')*$auditO5Value
$auditWeightedSeq2+=(AD '0.12')*$auditO5Value
$auditWeightedSeq3+=(AD '0.12')*$auditO5Value
$auditWeightedCorrected+=(AD '0.12')*$auditO5Value
$auditWeightedNoFade+=(AD '0.12')*$auditO5Value

"DECIMAL_TEST=$decimalTest"
"RATE=$auditR TREASURY=$auditTreasury ERP=$auditErp PROBABILITY_SUM=$auditProbabilitySum"
"TTM|REV=$auditTtmRevenue|NI=$auditTtmNetIncome|DA=$auditTtmDa|CAPEX=$auditTtmCapex|WC=$auditTtmWc|SBC=$auditTtmSbc|BORROW=$auditTtmBorrow|OTHER=$auditTtmOtherReinvestment|OWNER_CASH=$auditTtmOwnerCash"
"TTM_RECAST|WAREHOUSE_BORROW=$auditTtmWarehouseBorrow|PARENT_BORROW=$auditTtmParentBorrow|NET_OPERATING_WC=$auditTtmRecastWc|OWNER_CASH=$($auditTtmNetIncome+$auditTtmDa-$auditTtmCapex-$auditTtmRecastWc-$auditTtmOtherReinvestment+$auditTtmParentBorrow)"
"OPENING|NET_INVENTORY=$auditNetInventory0|IC=$auditIc0|DEBT=$auditDebt0|L=$auditL"
"CASH_YIELD=$auditCashYield OPERATING_CASH_INTEREST=$auditOperatingCashInterest"
"P4_CURRENT_FRACTION=$auditCurrentFractionP4 P4_NEW_FRACTION=$auditNewFractionP4"

foreach($cfg in $outcomes){
    $a=$audit[$cfg.Id]
    $orig=$models[$cfg.Id].Value.PerShare
    $base=$a.Base.Value.PerShare
    $corrected=$a.Corrected.Value.PerShare
    $rNol=$a.Nol.Value.PerShare-$base
    $rCash=$a.CashNol.Value.PerShare-$a.Nol.Value.PerShare
    $rTiming=$a.CashTimingNol.Value.PerShare-$a.CashNol.Value.PerShare
    $rCapacity=$a.Corrected.Value.PerShare-$a.CashTimingNol.Value.PerShare
    $rRefi=$a.RefiSensitivity.Value.PerShare-$a.Timing.Value.PerShare
    $last=$a.Corrected.Model.Rows[9]
    $p8to10Pre=($a.Corrected.Model.Rows[7..9]|Measure-Object OwnerCashPreFinancing -Sum).Sum
    $p8to10Policy=($a.Corrected.Model.Rows[7..9]|Measure-Object OwnerCash -Sum).Sum
    $maxBalance=($a.Corrected.Model.Rows|ForEach-Object{[math]::Abs([double]$_.BalanceCheck)}|Measure-Object -Maximum).Maximum
    "OUTCOME=$($cfg.Id)|ORIGINAL=$orig|BASE_RECOMPUTE=$base|CORRECTED=$corrected|UNFLOORED=$($a.Corrected.Value.UnflooredPerShare)"
    "EFFECTS|NOL=$rNol|CASH=$rCash|P4_TIMING=$rTiming|CAPACITY=$rCapacity|REFI_9_48_SENS=$rRefi"
    "TAIL|P10_NOL=$($last.NOL)|NOL_YEARS=$($a.Corrected.Value.NolTailYears)|TV10=$($a.Corrected.Value.TV10)|PV_TV=$($a.Corrected.Value.PVTerminal)"
    "CHECKS|MAX_BALANCE=$maxBalance|TERM_BALANCE=$($a.Corrected.Model.Terminal.BalanceCheck)|P8_10_PRE=$p8to10Pre|P8_10_POLICY=$p8to10Policy|P10_ASSET_SHARE=$($last.AssetLightShare)|P10_OWNED_SHARE=$($last.OwnedRiskShare)|P10_TX=$($last.TotalTransactions)|P10_FEE_CONTR=$($last.FeeContribution)"
    "TERMINAL|BASE_NET_INV=$($a.Corrected.Model.Terminal.BaseNetInvestment)|CAPACITY_PLUG=$($a.Corrected.Model.Terminal.CapacityPlug)|NET_INV=$($a.Corrected.Model.Terminal.NetInvestment)|NOPAT=$($a.Corrected.Model.Terminal.NOPAT)|RONIC=$($a.Corrected.Model.Terminal.RONIC)|OCF_FULL_TAX=$($a.Corrected.Model.Terminal.OwnerCash)"
    "NO_FADE|AUDIT=$($a.NoFade.Value.PerShare)|MODEL=$($models[$cfg.Id].ValueNoFade.PerShare)"
}
"O5|PV_FUNDING=$auditO5Pv|UNFLOORED=$auditO5Unfloored|VALUE=$auditO5Value"
"WEIGHTED|BASE=$auditWeightedBase|SEQ1_NOL=$auditWeightedSeq1|SEQ2_CASH=$auditWeightedSeq2|SEQ3_TIMING=$auditWeightedSeq3|CORRECTED=$auditWeightedCorrected|NO_FADE=$auditWeightedNoFade"
