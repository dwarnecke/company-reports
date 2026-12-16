$ErrorActionPreference = 'Stop'

# Filed USD thousands. Column order FY25 to FY18, followed by 9M26 and 9M25.
# Sources: TFIN FY25/FY22/FY21/FY20 Forms 10-K and Q3 FY26 Form 10-Q, income and cash flow statements.
$periods = 'FY25','FY24','FY23','FY22','FY21','FY20','FY19','FY18','9M26','9M25'
$inputs = [ordered]@{
    InterestIncome = 430467,422515,422421,419239,387555,322115,311153,262976,357862,320411
    NetInterestIncome = 350588,350456,368079,400492,369130,284728,255903,227050,288046,260894
    NoninterestIncome = 88412,65414,50173,84068,54501,60385,31569,22970,63668,58022
    Provision = 3148,18767,12203,6925,-8830,38329,7942,16167,7349,4912
    NoninterestExpense = 402861,376635,353234,340631,287507,222074,204084,167353,301858,304727
    PretaxIncome = 32991,20468,52815,137004,144954,84710,75446,66500,42507,9277
    NetIncome = 25359,16090,41081,102311,112974,64024,58544,51708,31154,6145
    CommonNetIncome = 22153,12884,37875,99105,109768,62323,58544,51130,28750,3741
    Depreciation = 14873,15510,13801,13302,12037,10720,8135,5720,8769,11600
    IntangibleAmortization = 11582,11992,11454,11922,10876,8330,9131,6980,7438,8756
    SoftwareAmortization = 10806,5846,4453,$null,$null,$null,$null,$null,10516,7725
    PropertyCapex = 16446,62803,23870,10912,14362,17574,21338,18776,9567,9261
    CapitalizedSoftware = 19205,21452,16863,$null,$null,$null,$null,$null,14949,14688
    CashFlowOtherAssets = -6330,-12578,-34450,-35176,-8684,12215,-14991,-8385,-10308,-13754
    CashFlowOtherLiabilities = 4007,-1817,-3645,-6252,12080,10003,3790,6138,4042,-2269
    LoanInvestmentAsFiled = 450588,380222,92109,-581599,-153946,632517,506816,388276,631153,449241
    StockCompensation = 14013,14519,13228,21176,20315,4618,3654,2735,11088,10274
    AcquisitionsNetCash = 137374,10000,0,0,96926,108375,0,141872,0,137517
    StandaloneIntangibles = 124,2920,3042,$null,$null,$null,$null,$null,315,124
}
$segmentNames = 'Banking','Factoring','Payments','Intelligence','Corporate and Other'
$segmentFY25NII = 207546,112632,36834,0,-6424
$segmentFY25Fees = 26287,6802,31340,6804,17179
$segmentFY24NII = 226030,101832,31638,0,-9044
$segmentFY24Fees = 28167,8683,24080,184,4300
$segmentFY25Income = 106599,48561,-2783,-14522,-104864

[decimal]$factor = 1
1..2 | ForEach-Object { $factor *= [decimal]1.10 }
if ($factor -ne [decimal]1.21) { throw 'Decimal factor check failed.' }

$data = [ordered]@{}
foreach ($line in $inputs.Keys) {
    $values = [ordered]@{}
    for ($i = 0; $i -lt $periods.Count; $i++) {
        $value = $inputs[$line][$i]
        $values[$periods[$i]] = if ($null -ne $value) { [decimal]$value / 1000 }
    }
    $values['TTM'] = $values['FY25'] + $values['9M26'] - $values['9M25']
    $data[$line] = $values
}

foreach ($line in 'GrossRevenue','NetRevenue','PPNR','DandA','OtherWorkingCapital','PretaxMargin') {
    $data[$line] = [ordered]@{}
}
foreach ($year in ($periods + 'TTM')) {
    $data.GrossRevenue[$year] = $data.InterestIncome[$year] + $data.NoninterestIncome[$year]
    $data.NetRevenue[$year] = $data.NetInterestIncome[$year] + $data.NoninterestIncome[$year]
    $data.PPNR[$year] = $data.NetRevenue[$year] - $data.NoninterestExpense[$year]
    $data.DandA[$year] = $data.Depreciation[$year] + $data.IntangibleAmortization[$year] + $data.SoftwareAmortization[$year]
    $data.OtherWorkingCapital[$year] = -($data.CashFlowOtherAssets[$year] + $data.CashFlowOtherLiabilities[$year])
    $data.PretaxMargin[$year] = 100 * $data.PretaxIncome[$year] / $data.NetRevenue[$year]
    if ($data.PPNR[$year] - $data.Provision[$year] -ne $data.PretaxIncome[$year]) { throw "Pretax income mismatch in $year." }
}

$outputPeriods = 'TTM','FY25','FY24','FY23','FY22','FY21','FY20','FY19','FY18'
foreach ($line in $data.Keys) {
    $cells = foreach ($year in $outputPeriods) { if ($null -ne $data[$line][$year]) { '{0:N3}' -f $data[$line][$year] } else { 'n/d' } }
    "$line | " + ($cells -join ' | ')
}

for ($i = 0; $i -lt $segmentNames.Count; $i++) {
    $fy25 = ([decimal]$segmentFY25NII[$i] + $segmentFY25Fees[$i]) / 1000
    $fy24 = ([decimal]$segmentFY24NII[$i] + $segmentFY24Fees[$i]) / 1000
    '{0} | {1:N3} | {2:N3} | {3:N3}' -f $segmentNames[$i], $fy25, $fy24, ([decimal]$segmentFY25Income[$i] / 1000)
}

$dilutedShares = [decimal]23921510 + (24145411 - 23911970)
$buybackPrice = [decimal]70000000 / (961373 + 247954)
$subInterest = [decimal]2666 + 4085 + 1959 + 2902 - 2004 - 3078
$coverage = 1 + $data.PretaxIncome['TTM'] * 1000 / $subInterest
$normalPretaxFY25 = $data.PretaxIncome['FY25'] - [decimal]14.890 - [decimal]11.5 + [decimal]2.0 + [decimal]2.4 + [decimal]3.2 + [decimal]1.3
'Diluted share estimate: {0:N0}; ASR average: {1:N2}; group pretax parent interest coverage: {2:N2}x; FY25 adjusted pretax before credit normalization: {3:N3}m' -f $dilutedShares,$buybackPrice,$coverage,$normalPretaxFY25
'FY25 adjusted pretax adding back $3.976m Greenscreens deal costs: {0:N3}m; after also removing $9.5m PCD recovery: {1:N3}m' -f ($normalPretaxFY25 + [decimal]3.976),($normalPretaxFY25 + [decimal]3.976 - [decimal]9.5)
