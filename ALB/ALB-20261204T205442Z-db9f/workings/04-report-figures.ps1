$ErrorActionPreference = 'Stop'
$closeQuote = [decimal]'84.76'
$revenue = [decimal]'5142.733'
$segments = @(
    [pscustomobject]@{Name='Energy Storage'; Sales=[decimal]'2710.035'; Prior=[decimal]'3015.121'; Earnings=[decimal]'-65.941'}
    [pscustomobject]@{Name='Specialties'; Sales=[decimal]'1366.435'; Prior=[decimal]'1325.983'; Earnings=[decimal]'215.767'}
    [pscustomobject]@{Name='Ketjen'; Sales=[decimal]'1066.263'; Prior=[decimal]'1036.422'; Earnings=[decimal]'77.665'}
)
$outcomes = @(
    [pscustomobject]@{Name='Brownfield Growth'; Probability=[decimal]'.60'; Value=[decimal]'103.41'; Sens=@('126.01','86.93','98.25','102.69')}
    [pscustomobject]@{Name='Contracted Expansion'; Probability=[decimal]'.20'; Value=[decimal]'133.93'; Sens=@('165.81','110.79','125.67','133.14')}
    [pscustomobject]@{Name='Sodium Substitution'; Probability=[decimal]'.10'; Value=[decimal]'29.54'; Sens=@('36.11','24.83','27.73','25.54')}
    [pscustomobject]@{Name='Chile Curtailment'; Probability=[decimal]'.07'; Value=[decimal]'58.91'; Sens=@('73.31','48.51','55.05','57.71')}
    [pscustomobject]@{Name='Financial Restructuring'; Probability=[decimal]'.03'; Value=[decimal]0; Sens=@('0','0','0','0')}
)
$reportRoot = $PSScriptRoot
function ReportPrice([decimal]$Amount) {
    $decimals = if ($Amount -lt 5) { 2 } else { 0 }
    $rounded = [decimal]::Round($Amount,$decimals,[MidpointRounding]::AwayFromZero)
    return $rounded.ToString("F$decimals",[Globalization.CultureInfo]::InvariantCulture)
}
if (([decimal]'.1'+[decimal]'.2') -ne [decimal]'.3') { throw 'Decimal test failed' }
$weightSum = [decimal]0
$weightedValue = [decimal]0
foreach ($outcome in $outcomes) {
    $weightSum += $outcome.Probability
    $weightedValue += $outcome.Probability*$outcome.Value
    $roundedSens = $outcome.Sens | ForEach-Object { ReportPrice ([decimal]$_) }
    '{0} {1:P0} {2} | {3}' -f $outcome.Name,$outcome.Probability,(ReportPrice $outcome.Value),($roundedSens -join ' | ')
}
if ($weightSum -ne 1 -or $weightedValue -ne [decimal]'95.90970') { throw 'Value cross-check failed' }
'Weighted per share {0:F5} -> {1}' -f $weightedValue,(ReportPrice $weightedValue)
'NYSE close {0:F2} -> {1}' -f $closeQuote,(ReportPrice $closeQuote)
foreach ($segment in $segments) {
    '{0} | revenue share {1:P1} | growth {2:P1} | operating income {3:F1} | margin {4:P1}' -f $segment.Name,($segment.Sales/$revenue),($segment.Sales/$segment.Prior-1),$segment.Earnings,($segment.Earnings/$segment.Sales)
}

