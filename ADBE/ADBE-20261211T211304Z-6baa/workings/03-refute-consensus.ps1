$ErrorActionPreference = 'Stop'
[decimal]$shares = 0.385
$probabilities = @{A=[decimal]0.45; B=[decimal]0.25; C=[decimal]0.25; D=[decimal]0.04; E=[decimal]0.01}
$names = @{A='Workflow Renewal'; B='Agent Adoption'; C='Creative Displacement'; D='Suite Consolidation'; E='Financial Distress'}
[decimal[]]$sales = @(28.038,29.448)
[decimal[]]$earnings = @(7.998,8.456)
[decimal[]]$q1Sales = @(7.323,7.192,0)
[decimal[]]$q1Earnings = @(2.188,2.066,0)
[decimal]$week = 0.520
[decimal]$revenueRoll = $sales[1]/($sales[0]-$week)
$q1Sales[2] = $q1Sales[1]*$revenueRoll
$q1Earnings[2] = $q1Earnings[1]*$revenueRoll
$days = @(14,8,10)
$quarterDays = @(98,91,91)
$final = Import-Csv -LiteralPath "$PSScriptRoot/03-refute-corrected-annual.csv"
$preliminary = Import-Csv -LiteralPath "$PSScriptRoot/03-refute-annual.csv"
$finalValue = Import-Csv -LiteralPath "$PSScriptRoot/03-refute-corrected-valuation.csv"
$beforeValue = Import-Csv -LiteralPath "$PSScriptRoot/03-refute-valuation.csv"
[decimal[]]$taxRates = @(0.205,0.210,0.215)

if (100*([decimal]1.05*[decimal]1.05) -ne [decimal]110.25) { throw 'Known multiplication failed' }

$results = for ($i=0; $i -lt 2; $i++) {
    [decimal]$revenue = $sales[$i] - $q1Sales[$i]*$days[$i]/$quarterDays[$i] + $q1Sales[$i+1]*$days[$i+1]/$quarterDays[$i+1]
    [decimal]$income = $earnings[$i] - $q1Earnings[$i]*$days[$i]/$quarterDays[$i] + $q1Earnings[$i+1]*$days[$i+1]/$quarterDays[$i+1]
    [decimal]$weightedSales = 0
    [decimal]$weightedIncome = 0
    $comparison = $final | Where-Object P -eq ($i+1)
    $a = $comparison | Where-Object ID -eq A
    foreach ($row in $comparison) {
        $weightedSales += $probabilities[$row.ID]*[decimal]$row.Sales
        $weightedIncome += $probabilities[$row.ID]*[decimal]$row.NetIncome
    }
    [decimal]$gap = $income-[decimal]$a.NetIncome
    [decimal]$scale = ($revenue-[decimal]$a.Sales)*[decimal]$a.NetIncome/[decimal]$a.Sales
    [pscustomobject]@{
        Period=($i+1); ConsensusSales=$revenue; ConsensusIncome=$income; ConsensusEPS=$income/$shares
        WeightedSales=$weightedSales; WeightedIncome=$weightedIncome; WeightedEPS=$weightedIncome/$shares
        MostLikelySales=[decimal]$a.Sales; MostLikelyIncome=[decimal]$a.NetIncome; MostLikelyEPS=[decimal]$a.NetIncome/$shares
        Gap=$gap; Scale=$scale; UnallocatedBasisAndMargin=$gap-$scale
    }
}
$results | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath "$PSScriptRoot/03-refute-consensus.csv"
$results | Format-List
'FY29 Q1 stub based on projected quarterly revenue {0:F6} and net income {1:F6}' -f $q1Sales[2],$q1Earnings[2]

$changedRows = foreach ($after in $final) {
    $before = $preliminary | Where-Object { $_.ID -eq $after.ID -and $_.P -eq $after.P }
    if (([decimal]$after.Interest-[decimal]$before.Interest) -gt [decimal]0.00000001) {
        [pscustomobject]@{ID=$after.ID; P=$after.P; Interest=$after.Interest; Tax=$after.Tax; NetIncome=$after.NetIncome; OwnerCF=$after.Flow; PV=$after.PV}
    }
}
$changedRows | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath "$PSScriptRoot/03-refute-changed-lines.csv"
$changedRows | ForEach-Object { '| {0} | {1} | {2:F3} | {3:F3} | {4:F3} | {5:F3} | {6:F3} |' -f $_.ID,$_.P,[decimal]$_.Interest,[decimal]$_.Tax,[decimal]$_.NetIncome,[decimal]$_.OwnerCF,[decimal]$_.PV }

[decimal]$originalPrinted = 0
[decimal]$total = 0
[decimal]$probability = 0
$jsonRows = foreach ($id in 'A','B','C','D','E') {
    $old = $beforeValue | Where-Object ID -eq $id
    $new = $finalValue | Where-Object ID -eq $id
    [decimal]$value = 0
    if ($new) { $value = [math]::Round([decimal]$new.Value,2) }
    if ($old) {
        $originalPrinted += $probabilities[$id]*[math]::Round([decimal]$old.Value,2)
        [decimal]$discount = 1
        [decimal]$interestBridge = 0
        foreach ($baseYear in ($preliminary | Where-Object ID -eq $id)) {
            $newYear = $final | Where-Object { $_.ID -eq $id -and $_.P -eq $baseYear.P }
            $discount *= 1+[decimal]0.0955
            [decimal]$taxRate = $taxRates[[math]::Min(2,[int]$baseYear.P-1)]
            $interestBridge += ([decimal]$baseYear.Interest-[decimal]$newYear.Interest)*(1-$taxRate)/$discount
        }
        [decimal]$bridgeError = [decimal]$old.Value+$interestBridge/$shares-[decimal]$new.Value
        if ([math]::Abs($bridgeError) -gt [decimal]0.00000001) { throw "After-tax repricing bridge failed for $id" }
    }
    $total += $probabilities[$id]*$value
    $probability += $probabilities[$id]
    $culture = [Globalization.CultureInfo]::InvariantCulture
    '  {"name": "' + $names[$id] + '", "probability": ' + $probabilities[$id].ToString('0.00',$culture) + ', "fair_value": ' + $value.ToString('0.00',$culture) + '}'
}
$jsonText = '[' + "`n" + ($jsonRows -join ",`n") + "`n]"
$json = ConvertFrom-Json -InputObject $jsonText
[decimal]$checkedValue = 0
[decimal]$checkedProbability = 0
foreach ($row in $json) {
    if (($row.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'Unexpected JSON keys' }
    $checkedProbability += [decimal]$row.probability
    $checkedValue += [decimal]$row.probability*[decimal]$row.fair_value
}
if ($checkedProbability -ne 1 -or $checkedValue -ne $total -or $json.Count -ne 5) { throw 'Printed outcome mismatch' }
'Rounded prior table {0:F2}, rounded corrected table {1:F2}, displayed correction {2:F2}' -f $originalPrinted,$total,([math]::Round($total,2)-[math]::Round($originalPrinted,2))
$jsonText | Set-Content -LiteralPath "$PSScriptRoot/03-refute-outcomes-check.json" -Encoding UTF8
$jsonText
