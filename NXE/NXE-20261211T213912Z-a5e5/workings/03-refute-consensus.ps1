$ErrorActionPreference = 'Stop'
# Canadian-dollar millions. S&P Global via Simply Wall St, December 10, 2026.
$fiscalRevenue = @([decimal]1.5, [decimal]0, [decimal]0)
$fiscalEarnings = @([decimal]-134.7, [decimal]-131.3, [decimal]-143.2)
$publishedEPS = @([decimal]-0.19, [decimal]-0.18, [decimal]-0.22)
# NexGen Q3 interim statement of loss, nine months ended September 30.
$yearToDateRevenue = [decimal]0
$yearToDateEarnings = [decimal]-103.751
$cadPerUsd = [decimal]1.4371
$sharesMillions = [decimal]734.504012
$valuationDate = [datetime]'2026-12-11'
$forecastStub = [decimal]([datetime]'2026-12-31' - $valuationDate).Days
$quarterDays = [decimal]([datetime]'2026-12-31' - [datetime]'2026-09-30').Days
$firstFull = [decimal]($valuationDate.AddYears(1) - [datetime]'2026-12-31').Days
$secondFull = [decimal]($valuationDate.AddYears(2) - [datetime]'2027-12-31').Days
$y2027 = [decimal]([datetime]'2027-12-31' - [datetime]'2026-12-31').Days
$y2028 = [decimal]([datetime]'2028-12-31' - [datetime]'2027-12-31').Days

if (([decimal]100 * [decimal]20 / [decimal]100) -ne [decimal]20) { throw 'Known proration failed.' }
if ($forecastStub + $firstFull -ne [decimal]365 -or $forecastStub + $secondFull -ne [decimal]366) { throw 'Date window failed.' }
$quarterWeight = $forecastStub / $quarterDays
$firstWeight = $firstFull / $y2027
$secondWeight = $secondFull / $y2028
$annualStubWeight = $forecastStub / $y2027

function Convert-Period($fiscal, [decimal]$ytd) {
    $first = (($fiscal[0] - $ytd) * $quarterWeight + $fiscal[1] * $firstWeight) / $cadPerUsd
    $second = ($fiscal[1] * $annualStubWeight + $fiscal[2] * $secondWeight) / $cadPerUsd
    $first, $second
}

$revenue = @(Convert-Period $fiscalRevenue $yearToDateRevenue)
$netIncome = @(Convert-Period $fiscalEarnings $yearToDateEarnings)
$operating = [ordered]@{a=[decimal]0.55;b=[decimal]0.10;c=[decimal]0.15;d=[decimal]0.10;e=[decimal]0.05}
$schedules = @{}
foreach ($id in $operating.Keys) {
    $schedules[$id] = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-case-$id.csv"))
}
for ($i=0; $i -lt 2; $i++) {
    $a = [decimal]$schedules.a[$i].NI
    $weighted = [decimal]0
    foreach ($id in $operating.Keys) { $weighted += $operating[$id] * [decimal]$schedules[$id][$i].NI }
    $values = @(($i+1),$revenue[$i],$netIncome[$i],($netIncome[$i]/$sharesMillions),$a,($a/$sharesMillions),$weighted,($weighted/$sharesMillions),($netIncome[$i]-$a))
    'P{0} | S&P revenue {1:F6} | S&P earnings {2:F6} | S&P fixed-count EPS {3:F6} | A NI {4:F6} | A EPS {5:F6} | five-path weighted NI {6:F6} | partial EPS {7:F6} | S&P less A {8:F6}' -f $values
}
'Annual native consensus EPS from publisher | ' + ($publishedEPS -join ' / ')
