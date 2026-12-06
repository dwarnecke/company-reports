$ErrorActionPreference = 'Stop'

$reviewPath = Join-Path $PSScriptRoot '..\06-review.md'
$refutePath = Join-Path $PSScriptRoot '..\04-refute.md'
$culture = [Globalization.CultureInfo]::InvariantCulture
# Benzinga regular-session closing quote, November 30, 2026, USD per Class A share.
$closingQuote = 44.65d

function Format-ShareValue([decimal]$value) {
    $precision = 0
    if ([Math]::Abs($value) -lt 5d) { $precision = 2 }
    return '\$'+[decimal]::Round($value,$precision,[MidpointRounding]::AwayFromZero).ToString("F$precision",$culture)
}

if ((Format-ShareValue 4.126d) -ne '\$4.13' -or (Format-ShareValue 47.8975d) -ne '\$48') {
    throw 'Known rounding check failed.'
}

$outcomePattern = '^\| ([A-E]) \| ([^|]+?) \| (0\.\d+) \| \$([\d.]+) \|$'
$outcomes = [ordered]@{}
$weighted = 0d
$weight = 0d
$minimum = [decimal]::MaxValue
$maximum = [decimal]::MinValue
foreach ($line in Get-Content -LiteralPath $reviewPath -Encoding utf8) {
    if ($line -match $outcomePattern) {
        $id,$name,$probability,$value = $Matches[1],$Matches[2],[decimal]$Matches[3],[decimal]$Matches[4]
        if ($outcomes.Contains($id)) { throw 'Duplicate outcome.' }
        $outcomes[$id] = $name
        $weight += $probability
        $weighted += $probability*$value
        $minimum = [Math]::Min($minimum,$value)
        $maximum = [Math]::Max($maximum,$value)
        "$name | $($probability.ToString('0.00',$culture)) | $(Format-ShareValue $value)"
    }
}
if ($outcomes.Count -ne 5 -or $weight -ne 1d -or [decimal]::Round($weighted,2) -ne 47.90d) {
    throw 'Review result failed to tie.'
}
"Weighted before report rounding: $weighted"
"Weighted report value: $(Format-ShareValue $weighted)"
"Quote and range: $(Format-ShareValue $closingQuote) | $(Format-ShareValue $minimum) to $(Format-ShareValue $maximum)"
"Quote within range: $($closingQuote -ge $minimum -and $closingQuote -le $maximum)"

$sensitivityPattern = '^\| ([A-E]) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \| \$([\d.]+) \|$'
$sensitivityCount = 0
foreach ($line in Get-Content -LiteralPath $refutePath -Encoding utf8) {
    if ($line -match $sensitivityPattern) {
        $sensitivityCount++
        $cells = @($outcomes[$Matches[1]])
        foreach ($i in 2..5) { $cells += Format-ShareValue ([decimal]$Matches[$i]) }
        $cells -join ' | '
    }
}
if ($sensitivityCount -ne 5) { throw 'Missing sensitivities.' }
