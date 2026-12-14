param([ValidateSet('all','consensus','validation')][string]$Output='all')

# MarketScreener, Projected Income Statement (annual and quarterly).
# The annual dollar series matches the published S&P Global series. Quarterly
# aggregates are separately published through Q4 FY27. All amounts are USD millions.
$calendarSales = [decimal[]]@(4177,4336,4417)
$calendarIncome = [decimal[]]@(727.6,727.8,730.2)
$quarterSales = [decimal[]]@(1033,1078,0)
$quarterIncome = [decimal[]]@(152.6,169.7,0)
$remainingDays = [decimal]20
$quarterDays = [decimal]92
$names = [ordered]@{
    A='Durable Franchise'; B='Global Adoption'; C='Preference Erosion'
    D='Repeat Reorders'; E='Creditor Restructuring'
}

. (Join-Path $PSScriptRoot '03-refute-recompute.ps1') -Section schedules | Out-Null
$remainingQ4 = $remainingDays/$quarterDays
$quarterSales[2] = $quarterSales[1]*$calendarSales[2]/$calendarSales[1]
$quarterIncome[2] = $quarterIncome[1]*$calendarIncome[2]/$calendarIncome[1]
$survivingProbability = 1-$recomputed.E.Probability

if ($Output -in @('all','consensus')) {
    "December stubs use $remainingDays/$quarterDays of projected Q4 revenue and net income. Imputed FY28 Q4 revenue $(Fmt $quarterSales[2] 3) and NI $(Fmt $quarterIncome[2] 3)."
    '| Period | Series | Revenue | Net income | EPS |'
    '|---|---|---:|---:|---:|'
    $gaps = @()
    for ($index=0; $index -lt 2; $index++) {
        $period = $index+1
        $estimateSales = $calendarSales[$period]+$remainingQ4*($quarterSales[$index]-$quarterSales[$period])
        $estimateIncome = $calendarIncome[$period]+$remainingQ4*($quarterIncome[$index]-$quarterIncome[$period])
        $choice = $recomputed.A.Years[$index]
        $weightedSales = [decimal]0
        $weightedIncome = [decimal]0
        foreach ($caseId in @('A','B','C','D')) {
            $case = $recomputed[$caseId]
            $weightedSales += $case.Probability*$case.Years[$index].Revenue
            $weightedIncome += $case.Probability*$case.Years[$index].NI
        }
        "| P$period | Consensus, rebased | $(Fmt $estimateSales) | $(Fmt $estimateIncome) | $(Fmt ($estimateIncome/$shareCount)) |"
        "| P$period | Model, weighted contribution of A-D | $(Fmt $weightedSales) | $(Fmt $weightedIncome) | $(Fmt ($weightedIncome/$shareCount)) |"
        "| P$period | Model, conditional on going concern | $(Fmt ($weightedSales/$survivingProbability)) | $(Fmt ($weightedIncome/$survivingProbability)) | $(Fmt ($weightedIncome/$survivingProbability/$shareCount)) |"
        "| P$period | A, Durable Franchise | $(Fmt $choice.Revenue) | $(Fmt $choice.NI) | $(Fmt ($choice.NI/$shareCount)) |"
        $netMargin = $choice.NI/$choice.Revenue
        $scale = ($estimateSales-$choice.Revenue)*$netMargin
        $totalGap = $estimateIncome-$choice.NI
        $both = $totalGap-$scale
        if ([math]::Abs($totalGap-$scale-$both) -gt [decimal]0.000000001) { throw 'Gap does not reconcile.' }
        $gaps += "| P$period | $(Fmt $totalGap) | Not computable | $(Fmt $scale) | Not computable separately; basis plus margin $(Fmt $both) |"
    }
    ''
    '| Period | Net income gap | Basis | Scale | Margin |'
    '|---|---:|---|---:|---|'
    $gaps
}

if ($Output -in @('all','validation')) {
    $culture = [System.Globalization.CultureInfo]::InvariantCulture
    $outcomeRows = foreach ($id in $names.Keys) {
        $result = $recomputed[$id]
        $prob = $result.Probability.ToString('0.00',$culture)
        $value = $result.V.ToString('0.00',$culture)
        '  {"name": "'+$names[$id]+'", "probability": '+$prob+', "fair_value": '+$value+'}'
    }
    $json = "[`n"+($outcomeRows -join ",`n")+"`n]"
    $parsed = ConvertFrom-Json -InputObject $json
    if ($parsed.Count -ne $names.Count) { throw 'Unexpected number of outcomes.' }
    $probSum = [decimal]0
    $weighted = [decimal]0
    for ($index=0; $index -lt $parsed.Count; $index++) {
        $row = $parsed[$index]
        $checkId = @($names.Keys)[$index]
        $result = $recomputed[$checkId]
        if (($row.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'Unexpected outcome keys.' }
        $prob = [decimal]$row.probability
        $val = [decimal]$row.fair_value
        if ($row.name -ne $names[$checkId] -or $prob -ne $result.Probability -or $val -ne [decimal]::Round($result.V,2)) {
            throw 'The JSON differs from the checked table.'
        }
        if (($prob -ge [decimal]0.10 -and ($prob % [decimal]0.05) -ne 0) -or ($prob % [decimal]0.01) -ne 0) {
            throw 'Invalid probability increment.'
        }
        $probSum += $prob
        $weighted += $prob*$val
    }
    if ([math]::Abs($probSum-1) -gt [decimal]0.000000001 -or [decimal]::Round($weighted,2) -ne [decimal]::Round($fair,2)) {
        throw 'The printed results do not reproduce the weighted value.'
    }
    ''
    "Probabilities $probSum. Weighted value from table cents $(Fmt $weighted 6), or $(Fmt $weighted) per share."
    '```json'
    $json
    '```'
}
