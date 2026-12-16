$ErrorActionPreference = 'Stop'

# Inputs in USD thousands, unless stated. Columns FY25, FY24, FY23, 9M26, 9M25.
# 2025 Form 10-K F-4, F-8, Notes 9 and 15, EBITDA bridge, and segment note.
# 2026 Q3 Form 10-Q pp. 3-4, 9, Notes 2 and 6, and EBITDA bridge.
$data = [ordered]@{
    'Revenue' = @(3696277,3504981,2806785,3020672,2848285)
    'Operating income' = @(1226542,1434698,1209322,978025,983794)
    'Consolidated net income' = @(860769,971343,910359,592933,645230)
    'Parent net income' = @(759221,885322,846074,526900,566674)
    'DD&A' = @(1195358,974300,716688,950809,889847)
    'Operating cash flow' = @(2425015,2246885,1867828,2002106,1950566)
    'Working capital investment' = @(-176189,-13080,-50027,27019,-177127)
    'DCE capex' = @(1542253,1222831,1192800,1177707,1093010)
    'Midstream capex' = @(297746,283881,165719,96033,237436)
    'Other PP&E capex' = @(4246,5691,3636,3697,3047)
    'Acquisition of oil and gas properties' = @(339126,454443,187655,1277510,261831)
    'Named acquisition and other midstream cash' = @(0,1831214,1676132,830908,0)
    'Expensed equity-based SBC' = @(18327,14982,13661,17529,14641)
    'Liability awards recognized per supplemental disclosure' = @(11451,13565,11380,15849,8795)
    'Interest expense' = @(208520,171687,121520,192326,153475)
    'Unrealized derivative result' = @(18084,13299,-1261,-237744,-12290)
    'Realized derivative result' = @(21679,12724,-9575,-247151,13607)
}
$common = [decimal]123747774
$quarterlyDilution = [decimal]80000
$parentRevolverNov = [decimal]2250
$parentCommitment = [decimal]2750
$parentLettersSep = [decimal]53.1
$parentNotes = [decimal]2400
$grossDebtSeptember = [decimal]5003
$acquisitionDebtNetChange = [decimal]1299
$yearEndCapital = @(
    @{ Equity=[decimal]5457.432; Debt=[decimal]3325.408; Cash=[decimal]23.033 },
    @{ Equity=[decimal]5996.652; Debt=[decimal]3402.102; Cash=[decimal]15.314 }
)
$normalizedTax = [decimal]0.25

# Earlier filing figures in millions. Capex is bundled with acreage purchases
# through 2017; the acquisitions column in that period is separate M&A cash.
# Source: Forms 10-K 2016 F-4/F-8 and note 8; 2019 F-4/F-8 and EBITDA bridge;
# 2020 and 2022 F-4/F-8 and EBITDA bridges.
$older = @(
    @(2014,432.249,180.331,110.754,134.737,560.849,0,9.152,6.0,5.5,0,0),
    @(2015,318.033,-806.662,-679.524,178.847,432.715,0,64.499,-8.980,9.5,24.028,0),
    @(2016,264.422,-177.167,-97.057,122.048,379.067,0,74.845,-1.809,12.362,0,0),
    @(2017,544.276,160.841,138.007,177.502,699.445,115.128,5.688,25.058,16.654,0,0),
    @(2018,899.599,363.271,299.764,265.142,704.947,163.222,2.562,-64.429,17.200,652.855,0),
    @(2019,983.670,235.480,122.982,350.540,679.395,192.035,3.701,34.517,18.505,50.766,0),
    @(2020,862.126,-521.499,-553.560,361.831,471.087,234.359,2.200,23.078,13.625,72.809,0),
    @(2021,1662.981,793.076,640.636,344.905,431.136,63.359,0.376,0.982,9.039,238.609,0),
    @(2022,3058.025,1759.270,1286.317,466.348,771.830,80.051,1.213,117.935,15.123,155.074,75.816)
)

if (([decimal]0.1 + [decimal]0.2) -ne [decimal]0.3) { throw 'Decimal check failed.' }
function Get-TotalRows($first, $second, $third) {
    for ($i = 0; $i -lt $first.Count; $i++) {
        [decimal]$first[$i] + [decimal]$second[$i] + [decimal]$third[$i]
    }
}
$data['Cash capex'] = @(Get-TotalRows $data['DCE capex'] $data['Midstream capex'] $data['Other PP&E capex'])
$data['Cash acquisitions'] = @(Get-TotalRows $data['Acquisition of oil and gas properties'] $data['Named acquisition and other midstream cash'] @(0,0,0,0,0))
$data['Reported revenue ex derivatives'] = for ($i=0; $i -lt 5; $i++) {
    [decimal]$data['Revenue'][$i] - [decimal]$data['Unrealized derivative result'][$i] - [decimal]$data['Realized derivative result'][$i]
}
$data['CFO less cash capex'] = for ($i=0; $i -lt 5; $i++) {
    [decimal]$data['Operating cash flow'][$i] - [decimal]$data['Cash capex'][$i]
}
$data['Operating income ex unrealized hedges'] = for ($i=0; $i -lt 5; $i++) {
    [decimal]$data['Operating income'][$i] - [decimal]$data['Unrealized derivative result'][$i]
}
$rows = foreach ($line in $data.Keys) {
    $values = $data[$line]
    [pscustomobject]@{
        Line=$line
        TTM=([decimal]$values[0] + [decimal]$values[3] - [decimal]$values[4]) / 1000
        FY25=[decimal]$values[0]/1000
        FY24=[decimal]$values[1]/1000
        FY23=[decimal]$values[2]/1000
        '9M26'=[decimal]$values[3]/1000
        '9M25'=[decimal]$values[4]/1000
    }
}
$rows | Format-Table -AutoSize
$ttmOp = ($rows | Where-Object Line -eq 'Operating income').TTM
$ttmExMarks = ($rows | Where-Object Line -eq 'Operating income ex unrealized hedges').TTM
$ttmInterest = ($rows | Where-Object Line -eq 'Interest expense').TTM
'TTM reported EBIT/interest {0:F2}x, EBIT ex unrealized marks/interest {1:F2}x' -f ($ttmOp/$ttmInterest),($ttmExMarks/$ttmInterest)
'Estimated diluted common shares {0}' -f ($common + $quarterlyDilution)
'November parent gross principal {0:F1}m, unused parent commitment with September LCs {1:F1}m' -f ($parentRevolverNov+$parentNotes),($parentCommitment-$parentRevolverNov-$parentLettersSep)
'Illustrative consolidated gross principal with November parent draw and September JV, before JV refinancing effects {0:F1}m' -f ($grossDebtSeptember+$acquisitionDebtNetChange)
'Segment gross revenues (millions) E&P FY25 {0:F3} FY24 {1:F3}; midstream FY25 {2:F3} FY24 {3:F3}' -f ((3227055+99346+21679+18084)/[decimal]1000),((3129598+22186+12724+13299)/[decimal]1000),((11695+549865+153685)/[decimal]1000),((14236+453464+171911)/[decimal]1000)
$capitalSum = [decimal]0
foreach ($snapshot in $yearEndCapital) { $capitalSum += $snapshot.Equity + $snapshot.Debt - $snapshot.Cash }
$averageCapital = $capitalSum / $yearEndCapital.Count
$unhedgedEbit = ([decimal]$data['Operating income'][0] - [decimal]$data['Unrealized derivative result'][0]) / 1000
'FY25 average funding basis {0:F3}m, after-tax ex-mark book return {1:P2}' -f $averageCapital, ($unhedgedEbit * (1-$normalizedTax) / $averageCapital)
$olderRows = foreach ($row in $older) {
   [pscustomobject]@{ FY=$row[0]; Revenue=$row[1]; EBIT=$row[2]; NetIncome=$row[3]; DDA=$row[4]; CashCapex=([decimal]$row[5]+[decimal]$row[6]+[decimal]$row[7]); WC=$row[8]; SBC=$row[9]; Acquisitions=([decimal]$row[10]+[decimal]$row[11]) }
}
$olderRows | Format-Table -AutoSize
