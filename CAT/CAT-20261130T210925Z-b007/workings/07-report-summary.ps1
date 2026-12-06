$ErrorActionPreference = 'Stop'

# Market-rate components set before retrieving the quote.
$requiredOwnerCashYield = [decimal]0.075
$matureCashGrowth = [decimal]0.025
$completedClose = [decimal]572.28
$closeSession = '2026-11-30'
$nineMonthTariffRecovery = [decimal]520
$trailingRestructuring = [decimal]603
$trailingReportedOperatingProfit = [decimal]14254
$ordinaryDebt = [decimal]43941
$investedCapital = [decimal]59749
$trailingWorkingCapital = [decimal]1220
$trailingCustomerAdvances = [decimal]4286

# CAT March 2026 Form 8-K Exhibit 99.2, reported segment amounts in USD millions.
$segments = @(
    @{Name='Construction Industries'; Sales=25060; Prior=25455; Profit=4675}
    @{Name='Resource Industries'; Sales=15920; Prior=15745; Profit=2151}
    @{Name='Power & Energy'; Sales=28624; Prior=25506; Profit=6256}
    @{Name='Financial Products'; Sales=4220; Prior=4053; Profit=966}
)
$unallocated = [decimal]-2889
$culture = [cultureinfo]::InvariantCulture

function Nearest {
    param([decimal]$Value,[int]$Digits)
    [math]::Round($Value,$Digits,[MidpointRounding]::AwayFromZero)
}
function Display-Dollars {
    param([decimal]$Value)
    $digits = 0
    if ([math]::Abs($Value) -lt [decimal]5) { $digits = 2 }
    (Nearest $Value $digits).ToString(('F'+$digits),$culture)
}
function Display-Billions {
    param([decimal]$Value)
    (Nearest ($Value/[decimal]1000) 2).ToString('F2',$culture)
}
function Display-Percent {
    param([decimal]$Value,[int]$Digits=1)
    (Nearest ($Value*[decimal]100) $Digits).ToString(('F'+$Digits),$culture) + '%'
}

if ((Nearest ([decimal]4.675) 2) -ne [decimal]4.68 -or
    (Nearest (([decimal]0.6*80)+([decimal]0.4*[decimal]12.5)) 2) -ne [decimal]53) {
    throw 'Known rounding or weighted-value example failed.'
}

$review = Get-Content (Join-Path $PSScriptRoot '..\06-review.md') -Raw -Encoding UTF8
$json = [regex]::Match($review,'(?s)[\x60]{3}json\s*(\[.*?\])\s*[\x60]{3}').Groups[1].Value
$outcomes = ConvertFrom-Json -InputObject $json
if ($outcomes.Length -ne 4) { throw 'Review outcome array is incomplete.' }
$sum = [decimal]0
$weighted = [decimal]0
$maximum = [decimal]0
foreach ($outcome in $outcomes) {
    $p = [decimal]$outcome.probability
    $v = [decimal]$outcome.fair_value
    $sum += $p
    $weighted += $p*$v
    if ($v -gt $maximum) { $maximum = $v }
    Write-Output ($outcome.name+' | '+$p.ToString('F2',$culture)+' | '+(Display-Dollars $v))
}
if ($sum -ne [decimal]1 -or (Nearest $weighted 2) -ne [decimal]406.07 -or $completedClose -le $maximum) {
    throw 'Final outcomes or quote comparison do not reconcile.'
}
$marketRate = (Nearest (($requiredOwnerCashYield+$matureCashGrowth)*[decimal]200) 0)/[decimal]200
Write-Output ('Weighted full value | '+$weighted.ToString('F4',$culture)+' | Display | '+(Display-Dollars $weighted))
Write-Output ('Market rate | '+(Display-Percent $marketRate))
Write-Output ('Regular session close | '+$closeSession+' | '+(Display-Dollars $completedClose))

$totalSegmentSales = [decimal]0
foreach ($segment in $segments) { $totalSegmentSales += [decimal]$segment.Sales }
foreach ($segment in $segments) {
    $sales = [decimal]$segment.Sales
    $income = [decimal]$segment.Profit
    Write-Output (@($segment.Name,(Display-Percent ($sales/$totalSegmentSales)),(Display-Percent ($sales/$segment.Prior-1)),
        (Display-Billions $income),(Display-Percent ($income/$sales))) -join ' | ')
}
Write-Output ('Unallocated | '+(Display-Billions $unallocated))
Write-Output ('Comparable operating profit | '+(Display-Billions ($trailingReportedOperatingProfit+$trailingRestructuring-$nineMonthTariffRecovery)))
Write-Output ('Debt share | '+(Display-Percent ($ordinaryDebt/$investedCapital)))
Write-Output ('Working-capital use before advances | '+(Display-Billions ($trailingWorkingCapital+$trailingCustomerAdvances)))

$compare = Get-Content (Join-Path $PSScriptRoot '..\05-compare.md') -Raw -Encoding UTF8
$sensitivity = [regex]::Match($compare,'(?ms)^## Sensitivities\r?$\n(.*?)(?=^## )').Groups[1].Value
$count = 0
foreach ($match in [regex]::Matches($sensitivity,'(?m)^\|\s*(W[1-4])\s*\|\s*\$([0-9.]+)\s*\|\s*\$([0-9.]+)\s*\|\s*\$([0-9.]+)\s*\|\s*\$([0-9.]+)\s*\|')) {
    $display = foreach ($group in 2..5) { Display-Dollars ([decimal]::Parse($match.Groups[$group].Value,$culture)) }
    Write-Output ($match.Groups[1].Value+' | '+($display -join ' | '))
    $count++
}
if ($count -ne $outcomes.Length) { throw 'Sensitivity rows are incomplete.' }

$research = Get-Content (Join-Path $PSScriptRoot '..\01-research.md') -Raw -Encoding UTF8
$baseline = [regex]::Match($research,'(?ms)^## Baseline\r?$\n(.*?)(?=^## )').Groups[1].Value
foreach ($line in $baseline -split '\r?\n') {
    if ($line -notmatch '^\|\s*([^|]+?)\s*\|\s*([\d,()]+)\s*\|\s*([\d,()]+)\s*\|\s*([\d,()]+)\s*\|\s*([\d,()]+)\s*\|$') { continue }
    $name = $Matches[1]
    $figures = foreach ($i in 2..5) {
        Display-Billions ([decimal]::Parse($Matches[$i],[Globalization.NumberStyles]::Any,$culture))
    }
    Write-Output ($name+' | '+($figures -join ' | '))
}

