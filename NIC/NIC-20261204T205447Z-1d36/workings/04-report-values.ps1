param([decimal]$ClosingPrice = 0d)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$outcomes = @(
    @{ Name = 'Regional Compounder'; Probability = 0.55d; Value = 148.77d; Sensitivities = 174.67d, 129.57d, 147.93d, 151.82d }
    @{ Name = 'Repeat Acquirer'; Probability = 0.25d; Value = 140.54d; Sensitivities = 173.22d, 116.91d, 139.90d, 148.26d }
    @{ Name = 'Franchise Erosion'; Probability = 0.15d; Value = 75.98d; Sensitivities = 85.02d, 68.69d, 75.43d, 78.80d }
    @{ Name = 'Forced Resolution'; Probability = 0.05d; Value = 0.00d; Sensitivities = 0.00d, 0.00d, 0.00d, 0.00d }
)

$financials = [ordered]@{
    'Net interest income' = 474.154d, 306.473d, 268.065d, 241.516d
    'Noninterest income' = 116.865d, 85.567d, 82.267d, 35.972d
    'Net revenue' = 591.019d, 392.040d, 350.332d, 277.488d
    'Noninterest expense' = 357.896d, 200.833d, 191.353d, 185.866d
    'Preprovision net revenue' = 233.123d, 191.207d, 158.979d, 91.622d
    'Credit loss provision' = 10.250d, 4.250d, 3.850d, 4.990d
    'Pretax operating income proxy' = 222.873d, 186.957d, 155.129d, 86.632d
    'Net income' = 176.149d, 150.686d, 124.059d, 61.516d
    'D&A and accretion, combined' = 8.508d, 14.988d, 16.952d, 18.403d
    'Intangible amortization' = 17.504d, 5.740d, 6.876d, 8.072d
    'Gross premises capex' = $null, 4.092d, 16.919d, 18.567d
    'Net premises capex' = 11.752d, 1.768d, 16.520d, 18.202d
    'Accrued asset and liability cash investment' = -10.033d, 2.157d, -5.522d, 10.579d
    'Net loan cash investment excluding deals' = -2.041d, 206.713d, 267.748d, 168.801d
    'Net deposit cash inflows excluding deals' = 42.000d, 327.087d, 205.884d, 19.045d
    'Stock-based compensation' = 15.051d, 7.340d, 6.635d, 6.438d
    'Capitalized mortgage servicing rights' = 5.489d, 3.771d, 2.750d, 1.540d
    'Gross AFS and other investment purchases' = 687.358d, 145.317d, 111.652d, 73.199d
    'Bank-owned life insurance purchases' = 0d, 0d, 11.500d, 0d
    'Stock consideration in business combinations' = 1031d, 0d, 0d, 0d
    'Acquired deposit and customer intangible additions' = 122.431d, 0d, 0d, 0d
}

$culture = [System.Globalization.CultureInfo]::InvariantCulture
function ReportAmount([decimal]$Value, [int]$Digits) {
    [decimal]::Round($Value, $Digits, [MidpointRounding]::AwayFromZero).ToString('N' + $Digits, $culture)
}
function PerShare([decimal]$Value) {
    $digits = if ([math]::Abs($Value) -lt 5d) { 2 } else { 0 }
    ReportAmount $Value $digits
}

if ((ReportAmount 4.25d 1) -ne '4.3') { throw 'Known rounding test failed.' }
$weighted = 0d
$probability = 0d
foreach ($outcome in $outcomes) {
    $weighted += $outcome.Probability * $outcome.Value
    $probability += $outcome.Probability
    $sensitivities = $outcome.Sensitivities | ForEach-Object { PerShare $_ }
    $outcome.Name + ' | ' + (PerShare $outcome.Value) + ' | ' + ($sensitivities -join ' | ')
}
if ($probability -ne 1d -or (ReportAmount $weighted 2) -ne '128.36') { throw 'Final outcome table did not reconcile.' }
'Weighted fair value | ' + (PerShare $weighted)
if ($ClosingPrice -gt 0d) {
    $aboveAllOutcomes = @($outcomes | Where-Object { $_.Value -ge $ClosingPrice }).Count -eq 0
    'Closing price | ' + (PerShare $ClosingPrice) + ' | Above every outcome: ' + $aboveAllOutcomes
}

foreach ($line in $financials.Keys) {
    $periods = foreach ($amount in $financials[$line]) {
        if ($null -eq $amount) { 'Unavailable' } else { ReportAmount $amount 1 }
    }
    '| ' + $line + ' | ' + ($periods -join ' | ') + ' |'
}
