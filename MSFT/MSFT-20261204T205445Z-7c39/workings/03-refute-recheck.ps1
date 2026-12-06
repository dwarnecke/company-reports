$ErrorActionPreference = 'Stop'
# Reproduce the corrected values after outside review with the original model functions.
$modelFile = Join-Path $PSScriptRoot '02-model-dcf.ps1'
$split = (Get-Content -LiteralPath $modelFile -Raw) -split '(?m)^if \(\[math\]::Abs\(\(\[decimal\]121', 2
if ($split.Count -ne 2) { throw 'Could not isolate model declarations' }
. ([scriptblock]::Create($split[0]))
$quotedPortfolio = [decimal]2.665
$quarters[0][0] = [decimal]24.129*[decimal]1.495
$quarters[0][1] = [decimal]62.8-$quarters[0][0]
$quarters[0][8] = [decimal]4.481*[decimal]0.65
$quarters[0][7] = [decimal]5.958*[decimal]1.06
$quarters[0][6] = [decimal]16.15-$quarters[0][8]-$quarters[0][7]
$discountRate = [decimal]0.0508+[decimal]0.0462
$results = foreach ($key in $probabilities.Keys) { Model-Case $key $base $discountRate }
$audit = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$names = [ordered]@{A='Integrated Platform';B='Workplace Franchise';C='Cloud Specialist';D='Modular Market';E='Financial Restructuring'}
$weightCheck = [decimal]0
$reportedWeight = [decimal]0
$jsonObjects = foreach ($result in $results) {
    $p = [decimal]$probabilities[$result.ID]
    $source = $audit | Where-Object ID -eq $result.ID
    if ([math]::Abs($result.Value-[decimal]$source.Final) -gt [decimal]0.000000001) { throw "Value mismatch $($result.ID)" }
    if ($p -ge [decimal]0.10 -and $p % [decimal]0.05 -ne 0) { throw "Probability increment: $p" }
    if ($p -lt [decimal]0.10 -and $p % [decimal]0.01 -ne 0) { throw "Probability increment: $p" }
    $weightCheck += $p
    $rounded = [decimal]::Round($result.Value,2)
    $reportedWeight += $rounded*$p
    $confirmedName = $names[$result.ID]
    $numberCulture = [cultureinfo]::InvariantCulture
    '  {"name": "' + $confirmedName + '", "probability": ' + $p.ToString('0.00',$numberCulture) + ', "fair_value": ' + $rounded.ToString('0.00',$numberCulture) + '}'
}
$jsonText = '['+[environment]::NewLine+($jsonObjects -join (','+[environment]::NewLine))+[environment]::NewLine+']'
$parsed = (ConvertFrom-Json -InputObject $jsonText)
if ($parsed.Count -ne 5 -or [math]::Abs($weightCheck-1) -gt [decimal]0.000000001) { throw 'Outcome count or weight mismatch' }
foreach ($obj in $parsed) {
    if (($obj.psobject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'JSON fields' }
    $key = ($names.GetEnumerator() | Where-Object Value -eq $obj.name).Key
    $item = $results | Where-Object ID -eq $key
    if ([decimal]$obj.fair_value -ne [decimal]::Round($item.Value,2)) { throw 'JSON value mismatch' }
}
$jsonText | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json')
'Weighted from final printed outcomes: {0:F4} -> {1:F2}' -f $reportedWeight,[decimal]::Round($reportedWeight,2)
$jsonText
# Compare changed annual schedules to prior schedules at full precision and expose the signed amendments.
$priorSchedule = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv')
$deltaSchedule = foreach ($row in $results.Years) {
    if ($null -eq $row) { continue }
    $old = $priorSchedule | Where-Object { $_.ID -eq $row.ID -and $_.Year -eq $row.Year }
    [pscustomobject]@{
        Case=$row.ID; Period=$row.Year; SalesChange=$row.Sales-[decimal]$old.Sales
        EBITChange=$row.EBIT-[decimal]$old.EBIT; NIChange=$row.NI-[decimal]$old.NI
        ReinvestmentChange=$row.Reinvestment-[decimal]$old.Reinvestment
        OwnerCFChange=$row.OwnerCF-[decimal]$old.OwnerCF
        OperatingAssetsChange=$row.NetOperatingAssets-[decimal]$old.NetOperatingAssets
        DebtChange=$row.Debt-[decimal]$old.Debt; OperatingEquityChange=$row.Equity-[decimal]$old.Equity
    }
}
$deltaSchedule | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-delta-schedules.csv')
$results.Years | Where-Object { $_.Year -in @(1,2,5,7,10) } | Select-Object ID,Year,
    @{n='Sales';e={'{0:F3}' -f $_.Sales}},@{n='NI';e={'{0:F3}' -f $_.NI}},@{n='OCF';e={'{0:F3}' -f $_.OwnerCF}} |
    Format-Table | Out-String -Width 160 | Write-Output
# November 4 proceeds from cover table, after underwriting and before the estimated expenses.
$tranches = @(0.9992,1.99768,0.999,3.2435325,3.2455475,2.491075,3.97836,1.98648,3.98076,1.99028)
$totalNet = [decimal]0
foreach ($item in $tranches) { $totalNet += [decimal]$item }
'Bonds: pre-expense cash {0:F6}, net {1:F6}, change in carrying amount {2:F3}.' -f $totalNet,($totalNet-[decimal]0.0347),([decimal]60.358-[decimal]35.481)

# Outside data only below this line. From MarketScreener financial calendar quarterly and annual tables.
# Eight reported consensus rows, Dec 2026 to Sep 2028. Columns: sales, EBIT, EBT, net income.
$consensusQuarter = @(
    @(96.702,45.294,45.198,36.247), @(99.261,45.897,45.912,36.854),
    @(107.465,48.452,48.446,38.732), @(110.856,52.591,52.294,42.290),
    @(116.238,54.359,54.417,44.151), @(118.925,55.052,55.074,44.737),
    @(128.426,58.899,58.897,47.783), @(134.474,62.031,62.197,51.859)
)
$year29 = @(585.530,274.390,274.078,218.828)
$december28Estimated = [decimal[]]::new(4)
for ($j=0; $j -lt 4; $j++) {
    $share = [decimal]$consensusQuarter[4][$j]/([decimal]$consensusQuarter[4][$j]+[decimal]$consensusQuarter[5][$j]+[decimal]$consensusQuarter[6][$j])
    $december28Estimated[$j] = ([decimal]$year29[$j]-[decimal]$consensusQuarter[7][$j])*$share
}
$consensusQuarter += ,$december28Estimated
$comparison = for ($year=1; $year -le 2; $year++) {
    $slices = @(([decimal]27/92),1,1,1,([decimal]65/92))
    $roll = [decimal[]]::new(4)
    for ($ix=0; $ix -lt 5; $ix++) {
        for ($j=0; $j -lt 4; $j++) {
            $roll[$j] += [decimal]$slices[$ix]*[decimal]$consensusQuarter[4*($year-1)+$ix][$j]
        }
    }
    $a = $results[0].Years[$year-1]
    $weightedSales = [decimal]0
    $weightedIncome = [decimal]0
    foreach ($result in $results) {
        if ($result.ID -eq 'E') { continue }
        $weightedSales += $probabilities[$result.ID]*$result.Years[$year-1].Sales
        $weightedIncome += $probabilities[$result.ID]*$result.Years[$year-1].NI
    }
    $continuingWeight = 1-$probabilities['E']
    $scale = ($roll[0]-$a.Sales)*$a.NI/$a.Sales
    $totalGap = $roll[3]-$a.NI
    # This bridge isolates disclosed aggregate non-operating results. An undisclosed
    # component beyond this proxy remains in the residual and cannot be isolated.
    $providerAfterTaxNonOp = ($roll[2]-$roll[1])*$roll[3]/$roll[2]
    $modelAfterTaxNonOp = -$a.Interest*(1-$a.TaxRate)
    $observedBasis = $providerAfterTaxNonOp-$modelAfterTaxNonOp
    [pscustomobject]@{
        P=$year; ConsensusRevenue=$roll[0]; ConsensusEBIT=$roll[1]; ConsensusEBT=$roll[2]
        ConsensusNI=$roll[3]; ConsensusEPS=$roll[3]/$shares
        ARevenue=$a.Sales; ANI=$a.NI; AEPS=$a.NI/$shares
        ConditionalRevenue=$weightedSales/$continuingWeight; ConditionalNI=$weightedIncome/$continuingWeight
        ConditionalEPS=$weightedIncome/$continuingWeight/$shares
        GoingConcernContributionRevenue=$weightedSales; GoingConcernContributionNI=$weightedIncome
        NetIncomeGap=$totalGap; ProviderAfterTaxNonOperating=$providerAfterTaxNonOp
        ModelAfterTaxNonOperating=$modelAfterTaxNonOp; ObservableBasis=$observedBasis
        Scale=$scale; Residual=$totalGap-$observedBasis-$scale
    }
}
$comparison | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$comparison | Format-List | Out-String -Width 200 | Write-Output
'Assumed December 2028 quarter from same-vendor FY29 / FY29Q1 and prior-year seasonal proportions (sales EBIT EBT NI):'
$december28Estimated | ForEach-Object { '{0:F3}' -f $_ }


