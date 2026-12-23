$ErrorActionPreference = 'Stop'

# Investomine 27 Sep valuation, DCF paragraphs. Mingyang 19 Mar report, pp. 6-7.
$bearCash = @(-80.0,-50.0,20.0,60.0,90.0,110.0)
$bearNetCash = 278.0
$bearRate = .13
$bearGrowth = .02
$bearAds = 19.2/8
$bullSotpTarget = 268.0
$bullAds = 2.4
$fx = 7.1782/1.0707
$runAds = 2.50409999525
$runRate = .096

function Get-OutsideBearValue($rate,$shares) {
    $pv = $bearNetCash
    for ($i=0; $i -lt $bearCash.Count; $i++) {
        $pv += $bearCash[$i]/[Math]::Pow(1+$rate,$i+1)
    }
    $pv += $bearCash[-1]*(1+$bearGrowth)/($rate-$bearGrowth)/[Math]::Pow(1+$rate,$bearCash.Count)
    $pv/$fx/$shares
}
function Fmt($value) { [string]::Format([cultureinfo]::InvariantCulture,'{0:0.00}',$value) }

$old = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-outcomes.csv')
$annual = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-corrected-annual.csv')
$new = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') | ConvertFrom-Json
$size = @{A1=@(225,320); A2=@(285,455); A3=@(191,246); A4=@(190,249); A5=@(204,273); A6=@(225,320)}
$largestDifference = 0.0
$weightedOld = [decimal]0

$details = @('| ID | P | EBIT | NI | Interest | Capex | D&A | WC | Other investment | Net investment | Net borrowing | Closing operating liabilities | Closing debt | Closing equity | Owner CF |','|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($row in $annual) {
    $investment = [double]$row.Capex - [double]$row.DA + [double]$row.WC + [double]$row.Other
    $owner = ([double]$row.NI - $investment + [double]$row.Borrow)*[double]$row.Rights
    $debt = [double]$row.Debt
    $gap = [double]$row.Assets - [double]$row.OpLiab - $debt - [double]$row.BookEquity
    if ([Math]::Abs($investment-[double]$row.Investment) -gt .000001 -or [Math]::Abs($owner-[double]$row.FCFE) -gt .000001 -or [Math]::Abs($gap) -gt .000001) {throw "Printed schedule fails for $($row.ID) P$($row.Year)"}
    if ($row.Year -in '5','10') {
        $index = if ($row.Year -eq '5') {0} else {1}
        $largestDifference = [Math]::Max($largestDifference,[Math]::Abs([double]$row.Revenue/$size[$row.ID][$index]-1))
    }
    $values=@($row.EBIT,$row.NI,$row.Interest,$row.Capex,$row.DA,$row.WC,$row.Other,$investment,$row.Borrow,$row.OpLiab,$debt,$row.BookEquity,$row.FCFE)
    $details += '| '+$row.ID+' | '+$row.Year+' | '+(($values | ForEach-Object { Fmt ([double]$_) }) -join ' | ')+' |'
}
foreach ($row in $old) { $weightedOld += [decimal]$row.P*[Math]::Round([decimal]$row.Value,2) }
$details | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-corrected-schedule.md')
"Number of reconciled annual rows: $($annual.Count). Largest revenue size difference: $largestDifference. Old displayed weighted: $weightedOld."
"External bear DCF at disclosed shares and rate, with run FX: $(Fmt (Get-OutsideBearValue $bearRate $bearAds)). Rebased shares: $(Fmt (Get-OutsideBearValue $bearRate $runAds)). Both shares and run discount rate, holding its g: $(Fmt (Get-OutsideBearValue $runRate $runAds))."
"External bull at unchanged equity value and the run share count: $(Fmt ($bullSotpTarget*$bullAds/$runAds))."
