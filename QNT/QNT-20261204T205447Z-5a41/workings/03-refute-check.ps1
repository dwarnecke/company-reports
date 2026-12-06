param([switch]$Save)

$ErrorActionPreference = 'Stop'
$equivalentShares = [decimal]271.713028
$earlierModel = Import-Csv (Join-Path $PSScriptRoot '02-model-summary.csv')
$earlierRows = Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv')
$values = Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$rows = Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$changeLog = Import-Csv (Join-Path $PSScriptRoot '03-refute-changes.csv')
$epsilon = [decimal]0.000000001
$r = [decimal]0.097
$g = [decimal]0.03
$excess = [decimal]1771.0213369565217391304347826
$q4Weight = [decimal]27 / 92
$fy25Loss = [decimal]-192.561
$nineMonths25Loss = [decimal]-139.442
$nineMonths26Loss = [decimal]-850.964
$nineMonths26Parent = [decimal]-82.370

# MarketScreener, Projected Income Statement, annual and quarterly; USD millions.
$sales26Q4 = [decimal]10.58
$sales27 = [decimal]66.89
$sales27Q4 = [decimal]22.87
$sales28 = [decimal]275.70
$sales28Q1toQ3 = [decimal]33.12 + [decimal]46.95 + 73
$ni26Q4 = [decimal]-201.7
$ni26 = [decimal]-896.2
$ni27 = [decimal]-704.5
$ni27Q4 = [decimal]-172.1
$ni28 = [decimal]-613.1
$ni28Q1toQ3 = [decimal]-174.8 - [decimal]172.1 - [decimal]161.8

# Mirae Asset Securities, Quantum Industry, 03 November, tables 21-22. USD millions.
$miraeRevenue2030 = [decimal]1219.3
$miraeRevenue2031 = [decimal]1923.3
$miraeRevenue2035 = [decimal]8590.2
$miraeEquity = [decimal]13140

function Check([decimal]$a, [decimal]$b, [string]$label) {
    if ([math]::Abs($a-$b) -gt $epsilon) { throw "$label difference $($a-$b)" }
}

Check (([decimal]55.345+[decimal]4.607+[decimal]3.974)) 63.926 'Debt-like claims'
Check (([decimal]1936.114+[decimal]63.087+[decimal]263.625+[decimal]822.05)) 3084.876 'Filed assets'
Check (([decimal]101.114 + [decimal]63.926 + [decimal]2919.836)) 3084.876 'Filed funding'
Check (([decimal]45.555575+[decimal]220.260482+[decimal]0.189452+[decimal]5.584728+[decimal]0.122791)) $equivalentShares 'Economic units'
Check ($nineMonths26Loss+$fy25Loss-$nineMonths25Loss) -904.083 'Consolidated LTM loss'
Check ($nineMonths26Parent+$fy25Loss-$nineMonths25Loss) -135.489 'Vendor component of LTM loss'

$weightedValue = [decimal]0
$pTotal = [decimal]0
$weightedExact = [decimal]0
$json = foreach ($case in $values) {
    $old = $earlierModel | Where-Object ID -EQ $case.ID
    if ($null -eq $old) { throw "Missing original scenario $($case.ID)" }
    Check ([decimal]$old.Fair) ([decimal]$case.Baseline) "Original reconstructed value $($case.ID)"
    Check ([decimal]$old.HeldRatios) ([decimal]$case.BaselineHold) "Original held fade $($case.ID)"

    $p = [decimal]$case.Probability
    $pTotal += $p
    if (($p % [decimal]0.01) -ne 0 -or ($p -ge [decimal]0.10 -and ($p % [decimal]0.05) -ne 0)) { throw 'Probability increment' }
    $caseChanges = @($changeLog | Where-Object ID -EQ $case.ID | Sort-Object { [int]$_.Stage })
    $lastValue = [decimal]$case.Baseline
    foreach ($entry in $caseChanges) {
        Check ([decimal]$entry.Before) $lastValue 'Chained before and after values'
        Check ([decimal]$entry.WeightedEffect) ($p*([decimal]$entry.After-$lastValue)) 'Finding effect'
        $lastValue = [decimal]$entry.After
    }
    Check $lastValue ([decimal]$case.Fair) 'Change log matches fair value'

    $caseRows = @($rows | Where-Object ID -EQ $case.ID)
    if ($caseRows.Count -gt 0) {
        $pv = [decimal]0
        $factor = [decimal]1
        foreach ($line in $caseRows) {
            $factor *= [decimal]1 / (1+$r)
            Check ([decimal]$line.DF) $factor "Timing $($line.ID) $($line.P)"
            Check ([decimal]$line.Revenue) ([decimal]$line.Hardware+[decimal]$line.Cloud+[decimal]$line.Service) 'Revenue sum'
            Check ([decimal]$line.EBIT) ([decimal]$line.Revenue-([decimal]$line.HardwareCost+[decimal]$line.CloudCost+[decimal]$line.ServiceCost+[decimal]$line.RD+[decimal]$line.SalesCost+[decimal]$line.Admin+[decimal]$line.SBC+[decimal]$line.DA)) 'EBIT sum'
            Check ([decimal]$line.NI) ([decimal]$line.EBIT-[decimal]$line.Interest-[decimal]$line.Tax) 'NI sum'
            Check ([decimal]$line.OwnerCash) ([decimal]$line.NI+[decimal]$line.DA-[decimal]$line.Capex-[decimal]$line.DeltaWC-[decimal]$line.Other+[decimal]$line.NetBorrowing) 'Owner cash flow formula'
            Check ([decimal]$line.ValueCash) ([decimal]$line.OwnerCash+[decimal]$line.EquityFunding) 'Existing equity cash'
            Check ([decimal]$line.OpAssets) ([decimal]$line.OpLiabilities+[decimal]$line.Debt+[decimal]$line.Equity) 'Balance sheet'
            $pv += [decimal]$line.ValueCash*$factor
        }
        Check ([decimal]$case.PV) $pv 'Discounted explicit flow'
        Check ([decimal]$case.TerminalInvest) ($g / [decimal]$case.R * [decimal]$case.NOPAT) 'Terminal reinvestment'
        Check ([decimal]$case.TerminalCash) ([decimal]$case.TerminalNI-[decimal]$case.TerminalInvest+[decimal]$case.TerminalDebt) 'Terminal owner cash flow'
        Check ([decimal]$case.TerminalPV) ($factor*[decimal]$case.TerminalCash/($r-$g)) 'Terminal discount'
        Check ([decimal]$case.Fair) (($pv+[decimal]$case.TerminalPV+[decimal]$case.ShieldPV+$excess)/$equivalentShares) 'Refuted share value'
    } else {
        Check ([decimal]$case.Fair) 0 'Recovery floor'
    }
    $printed = [math]::Round([decimal]$case.Fair,2)
    $weightedValue += $p*$printed
    $weightedExact += $p*[decimal]$case.Fair
    '  {"name": "' + $case.Name + '", "probability": ' + $p.ToString('0.00',[cultureinfo]::InvariantCulture) + ', "fair_value": ' + $printed.ToString('0.00',[cultureinfo]::InvariantCulture) + '}'
}
Check $pTotal 1 'Probability sum'
Check ([math]::Round($weightedValue,2)) ([math]::Round($weightedExact,2)) 'Weighted printed values versus full precision'
$jsonText = "[`n" + ($json -join ",`n") + "`n]"
$parsed = @(ConvertFrom-Json -InputObject $jsonText)
if ($parsed.Count -eq 1 -and $parsed[0] -is [array]) { $parsed = @($parsed[0]) }
if ($parsed.Count -ne $values.Count) { throw 'JSON outcome count' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $actual = $parsed[$i]
    $expected = $values[$i]
    if (($actual.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $actual.name -cne $expected.Name) { throw 'JSON keys or name' }
    Check ([decimal]$actual.probability) ([decimal]$expected.Probability) 'JSON probability'
    Check ([decimal]$actual.fair_value) ([math]::Round([decimal]$expected.Fair,2)) 'JSON value'
}

$revenue28Q4 = $sales28-$sales28Q1toQ3
$ni28Q4 = $ni28-$ni28Q1toQ3
$conSales = @(
    $sales27 + $q4Weight*($sales26Q4-$sales27Q4)
    $sales28 + $q4Weight*($sales27Q4-$revenue28Q4)
)
$conIncome = @(
    $ni27 + $q4Weight*($ni26Q4-$ni27Q4)
    $ni28 + $q4Weight*($ni27Q4-$ni28Q4)
)
$consensusRows = foreach ($period in 1,2) {
    $forecastSales = $conSales[$period-1]
    $forecastIncome = $conIncome[$period-1]
    [pscustomobject]@{ Period=$period; Series='MarketScreener as labeled'; Revenue=$forecastSales; NI=$forecastIncome; EPS=$forecastIncome/$equivalentShares }

    $weightedRevenue = [decimal]0
    $weightedIncome = [decimal]0
    foreach ($line in ($rows | Where-Object P -EQ $period)) {
        $probability = [decimal](($values | Where-Object ID -EQ $line.ID).Probability)
        $weightedRevenue += $probability*[decimal]$line.Revenue
        $weightedIncome += $probability*[decimal]$line.NI
        if ($line.ID -in 'A','B','C') {
            [pscustomobject]@{ Period=$period; Series=$line.ID; Revenue=[decimal]$line.Revenue; NI=[decimal]$line.NI; EPS=[decimal]$line.NI/$equivalentShares }
        }
    }
    [pscustomobject]@{ Period=$period; Series='Weighted 93% contribution'; Revenue=$weightedRevenue; NI=$weightedIncome; EPS=$weightedIncome/$equivalentShares }
    [pscustomobject]@{ Period=$period; Series='Weighted conditional on going concern'; Revenue=$weightedRevenue/[decimal]0.93; NI=$weightedIncome/[decimal]0.93; EPS=$weightedIncome/[decimal]0.93/$equivalentShares }
}
$gapRows = foreach ($line in ($consensusRows | Where-Object Series -In 'A','B','C')) {
    $gap = $conIncome[$line.Period-1]-$line.NI
    $scale = ($conSales[$line.Period-1]-$line.Revenue)*$line.NI/$line.Revenue
    [pscustomobject]@{ Period=$line.Period; Series=$line.Series; RawGap=$gap; Basis='Not computable'; Scale=$scale; Margin='Not computable'; Unsplit=$gap-$scale }
}
$changedAnnualRows = foreach ($line in $rows) {
    $old = $earlierRows | Where-Object { $_.ID -eq $line.ID -and $_.Year -eq $line.P }
    if ([math]::Abs([decimal]$old.NI-[decimal]$line.NI) -le $epsilon -and [decimal]$line.EquityFunding -eq 0) { continue }
    [pscustomobject]@{ ID=$line.ID; P=$line.P; Tax=$line.Tax; NI=$line.NI; OwnerCash=$line.OwnerCash; EquityFunding=$line.EquityFunding; ValueCash=$line.ValueCash }
}

"Checked probability $pTotal; weighted full precision $weightedExact and printed precision $weightedValue; rounded $([math]::Round($weightedValue,2))"
"MarketScreener FY26 less filed consolidated 9M net = $($ni26-$nineMonths26Loss); standalone Q4 $ni26Q4. FY28 implied Q4 $revenue28Q4 sales, $ni28Q4 NI."
"Mirae same-denominator value $($miraeEquity/$equivalentShares), date-stub P5 sales $($miraeRevenue2031+(27/[decimal]365)*($miraeRevenue2030-$miraeRevenue2031)), date-stub P10 sales $($miraeRevenue2035*(1+$g)+(27/[decimal]366)*($miraeRevenue2035-$miraeRevenue2035*(1+$g)))"
$consensusRows | Format-Table Period,Series,@{n='Revenue';e={'{0:F3}' -f $_.Revenue}},@{n='NI';e={'{0:F3}' -f $_.NI}},@{n='EPS';e={'{0:F3}' -f $_.EPS}} -AutoSize
$gapRows | Format-Table Period,Series,@{n='Gap';e={'{0:F3}' -f $_.RawGap}},@{n='Scale';e={'{0:F3}' -f $_.Scale}},@{n='Unsplit';e={'{0:F3}' -f $_.Unsplit}} -AutoSize
$jsonText
if ($Save) {
    $consensusRows | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
    $gapRows | Export-Csv (Join-Path $PSScriptRoot '03-refute-consensus-gaps.csv') -NoTypeInformation
    $changedAnnualRows | Export-Csv (Join-Path $PSScriptRoot '03-refute-changed-annual.csv') -NoTypeInformation
    $jsonText | Set-Content (Join-Path $PSScriptRoot '03-refute-checked-outcomes.json') -Encoding Ascii
}
