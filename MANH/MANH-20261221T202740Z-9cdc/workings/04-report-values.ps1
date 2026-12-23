$ErrorActionPreference = 'Stop'
[Threading.Thread]::CurrentThread.CurrentCulture = [cultureinfo]'en-US'
$outcomeReport=Join-Path $PSScriptRoot '../03-refute.md'
$financialInput=Join-Path $PSScriptRoot '01-research-financials.md'
$sensitivityInput=Join-Path $PSScriptRoot '03-refute-sensitivities.md'
$treasuryParYield=[decimal]0.0498  # December 18, 2026, Treasury daily nominal par yield
$equityRiskPremium=[decimal]0.0462  # December 1, 2026, Damodaran adjusted payout
$manhattanEquityBeta=[decimal]0.82  # Stock Analysis, MANH Statistics, Beta (5Y)
$marketRateIncrement=[decimal]0.005
$segmentFiscalYear=@(
    @{Name='Americas'; Sales=810.426; PriorSales=802.486; OperatingIncome=167.571; Description='Subscriptions, software and services across North, Central and South America.'},
    @{Name='EMEA'; Sales=215.796; PriorSales=190.523; OperatingIncome=88.073; Description='Subscriptions, software and services across Europe, the Middle East and Africa.'},
    @{Name='APAC'; Sales=55.170; PriorSales=49.343; OperatingIncome=24.156; Description='Subscriptions, software and services across Asia-Pacific.'}
)
$outcomeDescriptions=@{
    'Cloud Conversion'='Legacy customers migrate and renew, while new enterprise wins grow the warehouse franchise and customers add related products selectively.'
    'Suite Standardization'='Customers standardize warehouse, transportation and other workflows on Manhattan, while Editions gives smaller businesses an entry point onto the same platform.'
    'Switching Costs Erode'='Retailers and distributors adopt better-integrated alternatives, putting pressure on renewal prices and shrinking the installed base that Manhattan serves.'
    'Reliability Shock'='A prolonged product or hosting failure triggers customer credits, delays new sales and causes churn before service and renewals recover.'
    'Litigation Cash Loss'='Existing securities litigation generates a material uninsured or underinsured payment while subscriptions, implementations and ordinary customer renewals continue.'
    'Funding Failure'='Customer insolvencies impair collections and advance billings, exhausting cash and rescue funding despite cost cuts and efforts to find a buyer.'
    'Agent Subscription Scale'='Existing cloud customers pay for AI agents across more warehouse sites, growing subscription revenue without expanding into other core software modules.'
}
function FormatPrice([decimal]$amount) {
    $digits=0
    if([math]::Abs($amount) -lt 5){$digits=2}
    $display=[math]::Round($amount,$digits,[MidpointRounding]::AwayFromZero)
    '\'+[char]36+$display.ToString("F$digits")
}
function FormatNumber([decimal]$number) {
    $number.ToString('N1')
}
function FormatPercent([decimal]$ratio) {
    (100*$ratio).ToString('F1')+' percent'
}
function SaveTable($name,$content) {
    $content | Set-Content -LiteralPath (Join-Path $PSScriptRoot "04-report-$name.md") -Encoding UTF8
}
$refute=Get-Content -LiteralPath $outcomeReport -Encoding UTF8
$tableStart=[array]::IndexOf($refute,'## Outcome table')
if($tableStart -lt 0){throw 'Missing final outcome table.'}
$outcomeLines=$refute[($tableStart+1)..($refute.Length-1)] | Where-Object {$_ -match '^\| [A-Z] \|'}
$outcomeData=@(foreach($line in $outcomeLines) {
    $parts=$line.Split('|').Trim()
    [pscustomobject]@{ID=$parts[1]; Name=$parts[2]; Probability=[decimal]$parts[3]; Value=[decimal]($parts[4].TrimStart([char]36))}
})
if($outcomeData.Count -ne $outcomeDescriptions.Count){throw 'Wrong outcome count.'}
$total=[decimal]0
$fairValue=[decimal]0
$outcomes=@('| Outcome | Description | Probability | Value |','|---|---|---:|---:|')
foreach($row in $outcomeData) {
    $total+=$row.Probability
    $fairValue+=$row.Probability*$row.Value
    $outcomes+='| {0} | {1} | {2:F2} | {3} |' -f $row.Name,$outcomeDescriptions[$row.Name],$row.Probability,(FormatPrice $row.Value)
}
if($total -ne 1){throw 'Probabilities do not sum to one.'}
SaveTable 'outcomes' $outcomes

$marketRate=$treasuryParYield+$manhattanEquityBeta*$equityRiskPremium
$marketRateRounded=[math]::Round($marketRate/$marketRateIncrement,0,[MidpointRounding]::AwayFromZero)*$marketRateIncrement
Write-Output ('Weighted value {0:F4}, displayed {1}' -f $fairValue,(FormatPrice $fairValue))
Write-Output ('Market rate {0:F6}, displayed {1}' -f $marketRate,(FormatPercent $marketRateRounded))

$segmentTotal=($segmentFiscalYear | ForEach-Object {$_.Sales} | Measure-Object -Sum).Sum
$segments=@('| Segment | Description | Revenue share | Revenue growth | Operating income | Operating margin |','|---|---|---:|---:|---:|---:|')
foreach($s in $segmentFiscalYear) {
    $segments+='| {0} | {1} | {2} | {3} | {4} million | {5} |' -f $s.Name,$s.Description,(FormatPercent ($s.Sales/$segmentTotal)),(FormatPercent ($s.Sales/$s.PriorSales-1)),('\'+[char]36+(FormatNumber $s.OperatingIncome)),(FormatPercent ($s.OperatingIncome/$s.Sales))
}
$segments+='| Unallocated costs | Shared costs are reported in Americas. | — | — | '+('\'+[char]36+'0.0 million | — |')
SaveTable 'segments' $segments

$financials=@('| Line | Trailing twelve months to September 2026 | Fiscal 2025 | Fiscal 2024 | Fiscal 2023 |','|---|---:|---:|---:|---:|')
$financialLines=Get-Content -LiteralPath $financialInput -Encoding UTF8 | Where-Object {$_ -match '^\| ' -and $_ -notmatch '^\| Line'}
foreach($line in $financialLines) {
    $pieces=$line.Split('|').Trim()
    $lineItems=@(for($i=2;$i -le 5;$i++){
        $item=$pieces[$i].Replace([string][char]36,'').Replace('−','-').Replace(',','')
        $number=[decimal]0
        if([decimal]::TryParse($item,[ref]$number)){FormatNumber $number} else {$pieces[$i]}
    })
    $financials+='| {0} | {1} | {2} | {3} | {4} |' -f $pieces[1],$lineItems[0],$lineItems[1],$lineItems[2],$lineItems[3]
}
SaveTable 'financials' $financials

$sensitivities=@('| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |','|---|---:|---:|---:|---:|')
$sensitivityLines=Get-Content -LiteralPath $sensitivityInput -Encoding UTF8 | Where-Object {$_ -match '^\| [A-Z] \|'}
if($sensitivityLines.Count -ne $outcomeData.Count){throw 'Sensitivity outcome count mismatch.'}
foreach($line in $sensitivityLines) {
    $pieces=$line.Split('|').Trim()
    $name=($outcomeData | Where-Object ID -eq $pieces[1]).Name
    $peak='—'
    if($pieces[5] -ne '—'){
        $tokens=$pieces[5] -split ' '
        $peak=FormatPrice ([decimal]$tokens[0].TrimStart([char]36))
    }
    $sensitivities+='| {0} | {1} | {2} | {3} | {4} |' -f $name,(FormatPrice ([decimal]$pieces[2].TrimStart([char]36))),(FormatPrice ([decimal]$pieces[3].TrimStart([char]36))),(FormatPrice ([decimal]$pieces[4].TrimStart([char]36))),$peak
}
SaveTable 'sensitivities' $sensitivities

