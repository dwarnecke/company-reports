$ErrorActionPreference = 'Stop'

# Filed amounts in USD millions, except shares in millions.
# Columns are FY25, FY24, FY23, nine months 2026, nine months 2025.
$financials = [ordered]@{
    'GAAP net revenue' = 182447, 177556, 158104, 157355, 136649
    'Net interest income' = 95443, 92583, 89267, 77913, 70448
    'Interest expense' = 97898, 101350, 81321, 74958, 74085
    'Noninterest expense' = 95640, 91797, 87172, 81461, 71657
    'Provision for credit losses' = 14212, 10678, 9320, 7765, 9557
    'Income before income taxes' = 72595, 75081, 61612, 68129, 55435
    'Net income' = 57048, 58471, 49552, 52954, 44023
    'Net income applicable to common' = 55681, 56868, 47760, 51837, 42991
    'Depreciation and amortization' = 8821, 7938, 7512, 7584, 6509
    'Share-based compensation' = 3614, 3504, 3117, 3446, 2922
    'Other investing cash uses, net' = 12665, 2146, 16740, 5554, 9393
    'Mortgage servicing rights purchases' = 624, 601, 1028, 41, 526
    'First Republic cash used, separately presented' = 0, 2362, 9920, 0, 0
    'Other net changes in loans, cash use' = 188497, 83176, 88343, 147350, 124402
    'HFI loan sales and securitization proceeds' = 57565, 57921, 47312, 45455, 40946
    'Deposits, cash source' = 153168, 3299, -32196, 222927, 139554
}
$segmentData = @(
    @{ Name='CCB'; FY25=76029; FY24=71507; Expense=40267; Provision=11493 },
    @{ Name='CIB'; FY25=78454; FY24=70114; Expense=38216; Provision=2615 },
    @{ Name='AWM'; FY25=24073; FY24=21578; Expense=15332; Provision=97 },
    @{ Name='Corporate'; FY25=7025; FY24=17394; Expense=1825; Provision=7 }
)
$buybacks = @(
    @{ Period='FY25'; Amount=31640; Shares=[decimal]114.4 },
    @{ Period='FY24'; Amount=18841; Shares=[decimal]91.7 },
    @{ Period='FY23'; Amount=9898; Shares=[decimal]69.5 },
    @{ Period='9M26'; Amount=16088; Shares=[decimal]52.344480 }
)
$basicShares = [decimal]2655.609509
$recentIncrement = [decimal]4.4
$fy23Shares = [decimal]2876.6
$valuationOneOffGains = [decimal]5600

$factor = [decimal]1
for ($i=1; $i -le 2; $i++) { $factor = $factor * [decimal]1.10 }
if ([decimal]121 / $factor -ne [decimal]100) { throw 'Decimal check failed' }

function Get-Trailing([array]$values) {
    return [decimal]$values[0] + [decimal]$values[3] - [decimal]$values[4]
}

$financials['Pre-provision profit'] = @(0) * 5
for ($i=0; $i -lt 5; $i++) {
    $financials['Pre-provision profit'][$i] = [decimal]$financials['GAAP net revenue'][$i] - $financials['Noninterest expense'][$i]
}
'Line | TTM | FY25 | FY24 | FY23 (USD billions)'
foreach ($line in $financials.Keys) {
    $values = $financials[$line]
    '{0} | {1:F3} | {2:F3} | {3:F3} | {4:F3}' -f $line, ((Get-Trailing $values)/1000), ([decimal]$values[0]/1000), ([decimal]$values[1]/1000), ([decimal]$values[2]/1000)
}
foreach ($segment in $segmentData) {
    '{0} | {1:F3} | {2:F3} | {3:F3}' -f $segment.Name, ([decimal]$segment.FY25/1000), ([decimal]$segment.FY24/1000), (([decimal]$segment.FY25-$segment.Expense-$segment.Provision)/1000)
}
foreach ($buyback in $buybacks) {
    '{0} average buyback price: ${1:F2}' -f $buyback.Period, ([decimal]$buyback.Amount/$buyback.Shares)
}
$interestExpense = Get-Trailing $financials['Interest expense']
$pretax = Get-Trailing $financials['Income before income taxes']
'Diluted period-end proxy (millions): {0:F3}' -f ($basicShares + $recentIncrement)
'Share reduction since FY23: {0:P2}' -f (1 - $basicShares/$fy23Shares)
'Illustrative gross interest coverage: {0:F2}x' -f (1 + $pretax/$interestExpense)
'Revenue less Visa and specified equity gains (USD billions): {0:F3}' -f (((Get-Trailing $financials['GAAP net revenue']) - $valuationOneOffGains)/1000)

