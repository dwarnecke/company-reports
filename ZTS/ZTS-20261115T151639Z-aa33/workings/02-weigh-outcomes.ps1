$ErrorActionPreference = 'Stop'

# Zoetis weigh-stage outcome sizing. All money is USD millions.
# The growth and margin paths are disclosed judgments for FY2027-FY2036,
# anchored to the corrected, recast TTM baseline. They are not DCF schedules.

function D([string]$n) { [decimal]::Parse($n, [Globalization.CultureInfo]::InvariantCulture) }
function Pct([decimal]$n) { [math]::Round($n * (D '100'), 2) }

if ((D '2') + (D '3') -ne (D '5')) { throw 'Decimal arithmetic self-test failed.' }

$baselineRevenue = D '9380'
# Provisional: recast TTM net income of 2,417 plus the research-stage mixed-
# basis D&A of 479, less capex 493, working-capital investment 464 and other
# reinvestment 169. Zoetis has not published recast annual detail for all of
# those bridge components.
$baselineOwnerCashPreBorrowing = D '1770'
$baselineOwnerCashMargin = $baselineOwnerCashPreBorrowing / $baselineRevenue
$historyRevenue = D '43123'
$historyNetIncome = D '11654'
$historyDA = D '2388'
$historyCapex = D '3071'
$historyWorkingCapital = D '1883'
$historyOtherReinvestment = D '513'
$historyOwnerCash = $historyNetIncome + $historyDA - $historyCapex - $historyWorkingCapital - $historyOtherReinvestment
$historyOwnerCashMargin = $historyOwnerCash / $historyRevenue

$outcomes = @(
    [pscustomobject]@{
        ID='O1'; Name='Category Expansion'; Probability=D '0.22'
        Growth=@((D '0.01'),(D '0.04'),(D '0.07'),(D '0.08'),(D '0.08'),(D '0.06'),(D '0.06'),(D '0.06'),(D '0.06'),(D '0.06'))
        OwnerCashMargin=@((D '0.20'),(D '0.21'),(D '0.225'),(D '0.235'),(D '0.24'),(D '0.245'),(D '0.25'),(D '0.25'),(D '0.25'),(D '0.25'))
    },
    [pscustomobject]@{
        ID='O2'; Name='Portfolio Defense'; Probability=D '0.46'
        Growth=@((D '0.00'),(D '0.02'),(D '0.04'),(D '0.04'),(D '0.04'),(D '0.035'),(D '0.035'),(D '0.035'),(D '0.035'),(D '0.035'))
        OwnerCashMargin=@((D '0.195'),(D '0.20'),(D '0.205'),(D '0.21'),(D '0.21'),(D '0.21'),(D '0.21'),(D '0.21'),(D '0.21'),(D '0.21'))
    },
    [pscustomobject]@{
        ID='O3'; Name='Competitive Erosion'; Probability=D '0.26'
        Growth=@((D '-0.02'),(D '-0.01'),(D '0.00'),(D '0.01'),(D '0.01'),(D '0.02'),(D '0.02'),(D '0.02'),(D '0.02'),(D '0.02'))
        OwnerCashMargin=@((D '0.18'),(D '0.175'),(D '0.175'),(D '0.175'),(D '0.175'),(D '0.18'),(D '0.18'),(D '0.18'),(D '0.18'),(D '0.18'))
    },
    [pscustomobject]@{
        ID='O4'; Name='Safety Restriction'; Probability=D '0.06'
        Growth=@((D '-0.05'),(D '-0.03'),(D '-0.02'),(D '0.00'),(D '0.00'),(D '0.01'),(D '0.01'),(D '0.01'),(D '0.01'),(D '0.01'))
        OwnerCashMargin=@((D '0.15'),(D '0.14'),(D '0.14'),(D '0.15'),(D '0.16'),(D '0.17'),(D '0.17'),(D '0.17'),(D '0.17'),(D '0.17'))
    }
)

$probabilitySum = ($outcomes | Measure-Object Probability -Sum).Sum
if ([math]::Abs([double]($probabilitySum - (D '1'))) -gt 1e-9) {
    throw "Probabilities sum to $probabilitySum instead of 1."
}

$results = foreach ($o in $outcomes) {
    $revenue = $baselineRevenue
    for ($i = 0; $i -lt 10; $i++) {
        $revenue = $revenue * ((D '1') + $o.Growth[$i])
    }
    [pscustomobject]@{
        ID=$o.ID
        Name=$o.Name
        ProbabilityPct=Pct $o.Probability
        Year5Revenue=[math]::Round(($baselineRevenue * ((D '1')+$o.Growth[0]) * ((D '1')+$o.Growth[1]) * ((D '1')+$o.Growth[2]) * ((D '1')+$o.Growth[3]) * ((D '1')+$o.Growth[4])), 1)
        Year10Revenue=[math]::Round($revenue, 1)
        Year5OwnerCashMarginPct=Pct $o.OwnerCashMargin[4]
        Year10OwnerCashMarginPct=Pct $o.OwnerCashMargin[9]
        Year10OwnerCashPreBorrowing=[math]::Round($revenue * $o.OwnerCashMargin[9], 1)
    }
}

# Year-5 and Year-10 owner-cash bridges, as percentages of revenue.
$bridges = @(
    [pscustomobject]@{ID='O1';Year=5;NetIncome=D '29.0';DA=D '5.0';Capex=D '6.5';WorkingCapital=D '2.5';OtherReinvestment=D '1.0'},
    [pscustomobject]@{ID='O1';Year=10;NetIncome=D '29.5';DA=D '4.5';Capex=D '6.0';WorkingCapital=D '2.0';OtherReinvestment=D '1.0'},
    [pscustomobject]@{ID='O2';Year=5;NetIncome=D '27.0';DA=D '5.0';Capex=D '6.5';WorkingCapital=D '3.5';OtherReinvestment=D '1.0'},
    [pscustomobject]@{ID='O2';Year=10;NetIncome=D '27.0';DA=D '5.0';Capex=D '6.5';WorkingCapital=D '3.5';OtherReinvestment=D '1.0'},
    [pscustomobject]@{ID='O3';Year=5;NetIncome=D '23.0';DA=D '5.0';Capex=D '6.0';WorkingCapital=D '3.0';OtherReinvestment=D '1.5'},
    [pscustomobject]@{ID='O3';Year=10;NetIncome=D '23.5';DA=D '4.5';Capex=D '5.5';WorkingCapital=D '3.0';OtherReinvestment=D '1.5'},
    [pscustomobject]@{ID='O4';Year=5;NetIncome=D '20.0';DA=D '5.5';Capex=D '5.5';WorkingCapital=D '1.5';OtherReinvestment=D '2.5'},
    [pscustomobject]@{ID='O4';Year=10;NetIncome=D '22.0';DA=D '5.0';Capex=D '5.5';WorkingCapital=D '3.0';OtherReinvestment=D '1.5'}
) | ForEach-Object {
    $_ | Add-Member -NotePropertyName OwnerCashMargin -NotePropertyValue ($_.NetIncome + $_.DA - $_.Capex - $_.WorkingCapital - $_.OtherReinvestment) -PassThru
}

'DECIMAL SELF-TEST: 2 + 3 = 5 (passed)'
"Baseline owner-cash margin before net borrowing: $([math]::Round($baselineOwnerCashMargin * (D '100'), 2))%"
"Reported-basis FY2021-FY2025 aggregate owner-cash margin before net borrowing: $([math]::Round($historyOwnerCashMargin * (D '100'), 2))% ($historyOwnerCash / $historyRevenue)"
"Probability sum: $probabilitySum (tolerance 1e-9 passed)"
''
'OUTCOME ECONOMIC SIZING'
$results | Format-Table -AutoSize | Out-String -Width 240
'OWNER-CASH BRIDGES (% of revenue; before net borrowing)'
$bridges | Format-Table -AutoSize | Out-String -Width 240
