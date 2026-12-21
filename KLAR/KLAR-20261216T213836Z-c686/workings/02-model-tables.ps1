$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Format-Number([decimal]$value,[int]$digits=0) {
    $value.ToString("N$digits",[cultureinfo]::InvariantCulture)
}

function Format-Row($item,[string[]]$columns) {
    $cells=foreach ($column in $columns) {
        if ($column -eq 'Year') { $item.Year; continue }
        if ($column -in @('Growth','Margin','CET1')) {
            (Format-Number ([decimal]$item.$column*100) 1)+'%'
        } else {
            Format-Number $item.$column
        }
    }
    '| '+($cells -join ' | ')+' |'
}

function Format-TableRows($items,[string[]]$columns) {
    '| '+($columns -join ' | ')+' |'
    '| '+(($columns | ForEach-Object { '---:' }) -join ' | ')+' |'
    foreach ($item in $items) { Format-Row $item $columns }
}

$scheduleText=foreach ($id in @('A','B','C','D')) {
    $rows=Import-Csv (Join-Path $PSScriptRoot "02-model-schedule-$id.csv")
    "## $id $($cases[$id].Name)"
    ''
    '### Operations'
    ''
    Format-TableRows $rows @('Year','FullGMV','LaterGMV','TermGMV','FullRevenue','LaterRevenue','TermRevenue','Ads','ConsumerFees','Subscription','LiquidityIncome','Revenue','Growth')
    ''
    Format-TableRows $rows @('Year','Processing','Credit','Funding','TMD','Tech','Marketing','Service','Admin','SBC','DA','OperatingIncome','Margin','CorporateInterest','Tax','NCI','CommonIncome')
    ''
    '### Cash flow'
    ''
    Format-TableRows $rows @('Year','CommonIncome','DA','Capex','WorkingCapital','OtherInvestment','NetInvestment','NetBorrowing','FCFE','PV')
    ''
    '### Balance sheet'
    ''
    Format-TableRows $rows @('Year','Loans','Liquidity','SPV','Fixed','Goodwill','WorkingAssets','Assets','Deposits','AssetFunding','OperatingWorkingLiabs','Debt','NCIEquity','CommonEquity','InvestedCapital','RWA','CET1')
    ''
    $terminal=Import-Csv (Join-Path $PSScriptRoot "02-model-terminal-$id.csv")
    '### Terminal year'
    ''
    Format-TableRows @($terminal) @('Year','Revenue','OperatingIncome','CorporateInterest','Tax','NCI','CommonIncome','NOPAT','Investment','Borrowing','FCFE','TV','PV')
    ''
}
$scheduleText | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-schedules.md')

$summary=Import-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv')
$portfolioValue=[decimal]0
$summaryRows=foreach ($row in $summary) {
    $portfolioValue+=[decimal]$row.Probability*[decimal]$row.PerShare
    "| $($row.ID) | $($row.Name) | $($row.Probability) | $(Format-Number $row.PVPeriods 1) | $(Format-Number $row.PVTerminal 1) | $(Format-Number $row.Unfloored 2) | $(Format-Number $row.PerShare 2) | $(Format-Number $row.Minus100bp 2) | $(Format-Number $row.Plus100bp 2) | $(Format-Number $row.WithoutBorrowing 2) | $(Format-Number $row.PreFadeRatios 2) |"
}
@(
    '| ID | Outcome | Probability | PV of periods | PV of terminal | Unfloored | Per share | Minus 100 bp | Plus 100 bp | No new borrowing | Pre-fade ratios |'
    '| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |'
    $summaryRows
    ''
    "Probability-weighted value per share: $(Format-Number $portfolioValue 2)"
) | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '02-model-valuation.md')
