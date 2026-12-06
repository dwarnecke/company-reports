# IREN refute-stage period-1 timing audit
# Units: USD millions. This is a comparator, not a replacement forecast.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$test = ([decimal]1.25 + [decimal]2.75) / [decimal]2
if ($test -ne [decimal]2) { throw 'Decimal arithmetic test failed' }

$valuationDate = [datetime]'2026-11-15'
$periodEnd = $valuationDate.AddYears(1)
$annualizedLatestQuarterRevenue = [decimal]228 * [decimal]4
$managementArrFloor = [decimal]4000
$janStart = [datetime]'2027-02-01' # target operational by January 31
$febStart = [datetime]'2027-03-01' # disclosed possible extension through February

function TimeWeightedRevenue([datetime]$startAtTarget) {
    $preDays = [decimal](($startAtTarget-$valuationDate).Days)
    $postDays = [decimal](($periodEnd-$startAtTarget).Days)
    [pscustomobject]@{
        PreDays=$preDays
        PostDays=$postDays
        Revenue=$annualizedLatestQuarterRevenue*$preDays/[decimal]365 +
            $managementArrFloor*$postDays/[decimal]365
    }
}

$jan = TimeWeightedRevenue $janStart
$feb = TimeWeightedRevenue $febStart
$modelRevenue = [ordered]@{O1=[decimal]4645;O2=[decimal]3842;O3=[decimal]3842;O4=[decimal]1520}
$modelCapex = [ordered]@{O1=[decimal]14000;O2=[decimal]9000;O3=[decimal]8000;O4=[decimal]5000}
$modelDa = [ordered]@{O1=[decimal]1858;O2=[decimal]1613.64;O3=[decimal]1613.64;O4=[decimal]1368}

"Decimal test=$test"
"Annualized latest-quarter revenue=$annualizedLatestQuarterRevenue"
"January-31 target timing: preDays=$($jan.PreDays) postDays=$($jan.PostDays) revenueFloorComparator=$([math]::Round($jan.Revenue,2))"
"February-extension timing: preDays=$($feb.PreDays) postDays=$($feb.PostDays) revenueFloorComparator=$([math]::Round($feb.Revenue,2))"
$table = foreach($id in $modelRevenue.Keys){
    [pscustomobject]@{
        ID=$id
        ModelRevenue=$modelRevenue[$id]
        VsJanComparatorPct=[math]::Round((($modelRevenue[$id]/$jan.Revenue)-1)*100,2)
        VsFebComparatorPct=[math]::Round((($modelRevenue[$id]/$feb.Revenue)-1)*100,2)
        ModelCapex=$modelCapex[$id]
        VsAnnualizedQ1CapexPct=[math]::Round((($modelCapex[$id]/([decimal]4824*4))-1)*100,2)
        ModelDA=$modelDa[$id]
        VsAnnualizedQ1DAPct=[math]::Round((($modelDa[$id]/([decimal]148*4))-1)*100,2)
    }
}
$table | Format-Table -AutoSize
