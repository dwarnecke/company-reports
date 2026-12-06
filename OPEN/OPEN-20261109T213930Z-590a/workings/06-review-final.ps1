$ErrorActionPreference = 'Stop'

# OPEN review-stage verification. Currency is USD millions except per-share data.
# The refute audit re-derives all schedules from the model-stage driver arrays;
# sourcing it here executes those calculations afresh before these independent
# table, sequence, partition, and JSON checks.
function ReviewDecimal([string]$x) { [decimal]::Parse($x, [Globalization.CultureInfo]::InvariantCulture) }
$decimalTest = (ReviewDecimal '2') + (ReviewDecimal '3')
if ($decimalTest -ne (ReviewDecimal '5')) { throw 'Decimal arithmetic self-test failed.' }

. .\04-refute-audit.ps1 | Out-Null

$stated = @{
    O1 = ReviewDecimal '1.5658126494531832850272576262'
    O2 = ReviewDecimal '2.4553846391353422548554563343'
    O3 = ReviewDecimal '0'
    O4 = ReviewDecimal '0'
    O5 = ReviewDecimal '0'
}
$probability = @{ O1=ReviewDecimal '0.16'; O2=ReviewDecimal '0.22'; O3=ReviewDecimal '0.29'; O4=ReviewDecimal '0.21'; O5=ReviewDecimal '0.12' }
$names = @{
    O1='Transaction Platform'; O2='Scaled Hybrid'; O3='Disciplined Niche'
    O4='Dilutive Churn'; O5='Formal Restructuring'
}
$descriptions = @{
    O1='Asset-light listing, marketplace, mortgage, title and escrow transactions become the majority while owned-home inventory becomes a minority use of capital.'
    O2='Owned-risk transactions remain the majority, volume at least doubles, and repeatable underwriting and cost economics make the hybrid business self-funding.'
    O3='Opendoor narrows risk and volume, releases inventory, and operates selected owned-risk and fee products around self-funding without proving platform or scaled-market-maker economics.'
    O4='The company remains a going concern but keeps expanding or churning capital at inadequate margins and depends on recurring securities issuance.'
    O5='A bankruptcy, liquidation, distressed exchange, or other qualifying restructuring impairs common equity and leaves common holders with zero recovery.'
}

$reviewValue = @{
    O1=$audit.O1.Corrected.Value.PerShare
    O2=$audit.O2.Corrected.Value.PerShare
    O3=$audit.O3.Corrected.Value.PerShare
    O4=$audit.O4.Corrected.Value.PerShare
    O5=$auditO5Value
}

# Values and changed schedules.
foreach ($id in @('O1','O2','O3','O4')) {
    $bundle = $audit[$id].Corrected
    foreach ($row in $bundle.Model.Rows) {
        $endDate = (Get-Date '2026-11-09').AddYears($row.Period).ToString('yyyy-MM-dd')
        "SCHEDULE|$id|P$($row.Period)|$endDate|REV=$($row.Revenue)|NI=$($row.NetIncome)|DA=$($row.DA)|CAPEX=$($row.Capex)|WC_INV=$($row.WorkingCapitalInvestment)|OTHER_REINV=$($row.InventoryInvestment)|NET_BORROW=$($row.NetBorrowing)|OWNER_CASH=$($row.OwnerCash)|DEBT=$($row.ParentDebt)|IC=$($row.InvestedCapital)|BAL=$($row.BalanceCheck)"
    }
    $t = $bundle.Model.Terminal
    $v = $bundle.Value
    "TERMINAL|$id|REV=$($t.Revenue)|EBIT=$($t.EBIT)|NOPAT=$($t.NOPAT)|NET_INV=$($t.NetInvestment)|NET_BORROW=$($t.NetBorrowing)|OWNER_CASH=$($t.OwnerCash)|RONIC=$($t.RONIC)|TV10=$($v.TV10)|PV_INTERIM=$($v.PVInterim)|PV_TV=$($v.PVTerminal)|UNFLOORED=$($v.Unfloored)|PER_SHARE=$($v.PerShare)"
    $delta = $reviewValue[$id] - $stated[$id]
    "VALUE_CHECK|$id|STATED=$($stated[$id])|RECOMPUTED=$($reviewValue[$id])|DELTA=$delta"
}
"EVENT|O5|MECHANISM=DIRECT_ZERO_COMMON_RECOVERY|PER_SHARE=$auditO5Value"
"VALUE_CHECK|O5|STATED=$($stated.O5)|RECOMPUTED=$auditO5Value|DELTA=$($auditO5Value-$stated.O5)"

# Applied-finding sequence. These are calculated sequentially, so their sum
# must reconcile the original weighted value to the corrected weighted value.
$weightedEffects = [ordered]@{
    R2=$auditWeightedSeq1-$auditWeightedBase
    R3=$auditWeightedSeq2-$auditWeightedSeq1
    R4=$auditWeightedSeq3-$auditWeightedSeq2
    R5=$auditWeightedCorrected-$auditWeightedSeq3
    R8=ReviewDecimal '0'
}
$effectSum = ReviewDecimal '0'
foreach ($key in $weightedEffects.Keys) { $effectSum += $weightedEffects[$key] }
$effectReconciliation = $auditWeightedBase + $effectSum - $auditWeightedCorrected
"EFFECT_RECON|BASE=$auditWeightedBase|R2=$($weightedEffects.R2)|R3=$($weightedEffects.R3)|R4=$($weightedEffects.R4)|R5=$($weightedEffects.R5)|R8=$($weightedEffects.R8)|CORRECTED=$auditWeightedCorrected|DELTA=$effectReconciliation"
$o4R3Unfloored = $audit.O4.CashNol.Value.UnflooredPerShare - $audit.O4.Nol.Value.UnflooredPerShare
$o4R4Unfloored = $audit.O4.CashTimingNol.Value.UnflooredPerShare - $audit.O4.CashNol.Value.UnflooredPerShare
$refuteText = Get-Content -Raw ..\04-refute.md
$hasR3O4ChangeLog = $refuteText -match '\| R3 \| O4 \|'
$hasR4O4ChangeLog = $refuteText -match '\| R4 \| O4 \|'
"CHANGE_LOG_AUDIT|R3_O4_PRESENT=$hasR3O4ChangeLog|R4_O4_PRESENT=$hasR4O4ChangeLog|R3_REPORTED_BEFORE=$($audit.O4.Nol.Value.PerShare)|R3_REPORTED_AFTER=$($audit.O4.CashNol.Value.PerShare)|R3_UNFLOORED_EFFECT=$o4R3Unfloored|R4_REPORTED_BEFORE=$($audit.O4.CashNol.Value.PerShare)|R4_REPORTED_AFTER=$($audit.O4.CashTimingNol.Value.PerShare)|R4_UNFLOORED_EFFECT=$o4R4Unfloored"

# Recheck the touched TTM classification and the DCF constants.
"BASELINE|REV=$auditTtmRevenue|NI=$auditTtmNetIncome|DA=$auditTtmDa|CAPEX=$auditTtmCapex|WC_REPORTED=$auditTtmWc|WAREHOUSE_BORROW=$auditTtmWarehouseBorrow|OPERATING_WC=$auditTtmRecastWc|PARENT_BORROW=$auditTtmParentBorrow|OWNER_CASH=$auditTtmOwnerCash"
"CONSTANTS|R=$auditR|SHARES=$auditShares|EXCESS=$auditExcessAssets|IC0=$auditIc0|DEBT0=$auditDebt0|L=$auditL|P4_CURRENT=$auditCurrentFractionP4|P4_NEW=$auditNewFractionP4|CASH_INTEREST=$auditOperatingCashInterest"

# Partition tests. The ordered test makes O5 absorbing; among surviving paths,
# each subsequent test runs only when the earlier test failed.
foreach ($id in @('O1','O2','O3','O4')) {
    $rows=$audit[$id].Corrected.Model.Rows
    $p9=$rows[8]; $p10=$rows[9]
    $pre810=($rows[7..9] | Measure-Object OwnerCashPreFinancing -Sum).Sum
    $o1=($p9.AssetLightShare -gt (ReviewDecimal '0.5')) -and ($p10.AssetLightShare -gt (ReviewDecimal '0.5')) -and ($p10.TotalTransactions -ge $rows[0].TotalTransactions) -and ($p10.FeeContribution -gt 0) -and ($pre810 -gt 0) -and ($p10.OwnerCash -gt 0)
    $o2=(-not $o1) -and ($p10.OwnedRiskShare -ge (ReviewDecimal '0.5')) -and ($p10.TotalTransactions -ge ((ReviewDecimal '2')*$rows[0].TotalTransactions)) -and ($pre810 -gt 0) -and ($p10.OwnerCash -gt 0)
    $o3=(-not $o1) -and (-not $o2) -and ($pre810 -ge 0) -and ($p10.OwnerCash -ge 0)
    $assigned=if($o1){'O1'}elseif($o2){'O2'}elseif($o3){'O3'}else{'O4'}
    "PARTITION|FORECAST=$id|ASSIGNED=$assigned|O1=$([int]$o1)|O2=$([int]$o2)|O3=$([int]$o3)|PRE810=$pre810|P10_OCF=$($p10.OwnerCash)"
    if ($assigned -ne $id) { throw "Partition test failed for $id; assigned $assigned" }
}
"PARTITION|FORECAST=O5|ASSIGNED=O5|ABSORBING=1"

# Final table, weighted value, and JSON structural/semantic validation.
$probabilitySum=ReviewDecimal '0'; $weighted=ReviewDecimal '0'; $jsonObjects=@()
foreach($id in @('O1','O2','O3','O4','O5')){
    $probabilitySum += $probability[$id]
    $weighted += $probability[$id]*$reviewValue[$id]
    $jsonObjects += [ordered]@{
        id=$id
        name=$names[$id]
        description=$descriptions[$id]
        probability=[decimal]$probability[$id]
        fair_value=[decimal]([math]::Round($reviewValue[$id],2))
    }
}
if ([math]::Abs([double]($probabilitySum-(ReviewDecimal '1'))) -gt 1e-9) { throw 'Probability sum failed.' }
$jsonText=$jsonObjects | ConvertTo-Json -Depth 4
$parsed=$jsonText | ConvertFrom-Json
if ($parsed.Count -ne 5) { throw 'JSON row count failed.' }
if (($parsed.id | Select-Object -Unique).Count -ne 5) { throw 'JSON IDs are not unique.' }
foreach($obj in $parsed){
    if ($obj.probability -isnot [ValueType] -or $obj.fair_value -isnot [ValueType]) { throw "JSON numeric type failed for $($obj.id)" }
    if ([decimal]$obj.probability -ne $probability[$obj.id]) { throw "JSON probability mismatch for $($obj.id)" }
    if ([decimal]$obj.fair_value -ne [decimal]([math]::Round($reviewValue[$obj.id],2))) { throw "JSON value mismatch for $($obj.id)" }
}
"FINAL_CHECK|PROBABILITY_SUM=$probabilitySum|WEIGHTED=$weighted|WEIGHTED_ROUNDED=$([math]::Round($weighted,2))|JSON_PARSE=PASS|UNIQUE_IDS=PASS|NUMERIC_TYPES=PASS|TABLE_MATCH=PASS"
"JSON=$jsonText"
