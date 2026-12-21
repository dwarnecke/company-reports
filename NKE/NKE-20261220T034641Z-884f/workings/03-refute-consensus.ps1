$ErrorActionPreference = 'Stop'

# Sourced inputs. MarketScreener, Nike Financial Data, annual and quarterly Income Statements,
# Financial Ratios table, retrieved 2026-12-20 CT. Dollars and shares in millions.
$shares = 1487.1
$elapsedDecember = 19
$annual = @{
    Revenue = @{ 2027=42463; 2028=41405; 2029=43296 }
    NetIncome = @{ 2027=1815; 2028=1872; 2029=2466 }
    EPS = @{ 2027=1.223; 2028=1.261; 2029=1.675 }
}
$quarter = @{
    Revenue = @{ 2027=@(11213,11023,10133,9983); 2028=@(10549,10656,10035,10025); 2029=@(11009) }
    NetIncome = @{ 2027=@(712,543,356.7,228.6); 2028=@(563.8,559.4,356.7,256.8); 2029=@(821.3) }
}
$industrySource = 'https://www.marketscreener.com/quote/stock/NIKE-INC-13739/finances/'

function Get-Sum($values) { [double](($values | Measure-Object -Sum).Sum) }
function Get-AnchoredQuarters($series) {
    $q27=$quarter[$series][2027]; $q28=$quarter[$series][2028]; $q29=$quarter[$series][2029]
    $h227=$annual[$series][2027]-$q27[0]-$q27[1]
    $q327=$h227*$q27[2]/(Get-Sum $q27[2..3])
    $scale28=$annual[$series][2028]/(Get-Sum $q28)
    $scale29=($annual[$series][2029]-$q29[0])/(Get-Sum $q28[1..3])
    @{
        P1=$h227-$elapsedDecember*$q327/90+$scale28*($q28[0]+$q28[1]+$elapsedDecember*$q28[2]/91)
        P2=$scale28*($q28[2]*(1-$elapsedDecember/91)+$q28[3])+$q29[0]+$scale29*($q28[1]+$elapsedDecember*$q28[2]/90)
    }
}

$model=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-valuations.csv')
$best=$model | Sort-Object { [decimal]$_.Probability } -Descending | Select-Object -First 1
$revenue=Get-AnchoredQuarters 'Revenue'; $profit=Get-AnchoredQuarters 'NetIncome'
$rows=for($period=1; $period -le 2; $period++) {
    $key="P$period"; $revName="Rev$period"; $profitName="NI$period"
    $weightedRev=Get-Sum ($model | ForEach-Object { [double]$_.$revName*[double]$_.Probability })
    $weightedProfit=Get-Sum ($model | ForEach-Object { [double]$_.$profitName*[double]$_.Probability })
    [pscustomobject]@{ Period=$period; Series='Consensus'; Revenue=$revenue[$key]; NetIncome=$profit[$key]; EPS=$profit[$key]/$shares }
    [pscustomobject]@{ Period=$period; Series='Weighted model'; Revenue=$weightedRev; NetIncome=$weightedProfit; EPS=$weightedProfit/$shares }
    [pscustomobject]@{ Period=$period; Series='A'; Revenue=[double]$best.$revName; NetIncome=[double]$best.$profitName; EPS=[double]$best.$profitName/$shares }
}

$rows | Format-Table -AutoSize
$table=@('| Period | Series | Revenue | Net income | EPS |','|---|---|---:|---:|---:|')
$table+= $rows | ForEach-Object { '| {0} | {1} | {2:N0} | {3:N0} | {4:F2} |' -f $_.Period,$_.Series,$_.Revenue,$_.NetIncome,$_.EPS }
$table+= ''; $table+= "MarketScreener, annual and quarterly forecast income statements and EPS, accessed 2026-12-20 CT. $industrySource"
Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.md') -Encoding UTF8 -Value $table
