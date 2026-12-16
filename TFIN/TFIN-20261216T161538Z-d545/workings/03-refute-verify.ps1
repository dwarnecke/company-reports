$ErrorActionPreference='Stop'
$shares=[decimal]24.154951
$rate=[decimal]0.0946
$growth=[decimal]0.035
$tax=[decimal]0.245
$L=[decimal]113.491/([decimal]113.491+[decimal]978.560)
$preferredDividend=[decimal]45*[decimal]0.07125
$expected = @(
    [pscustomobject][ordered]@{name='Embedded Freight Network';probability=[decimal]0.40;fair_value=[decimal]54.89}
    [pscustomobject][ordered]@{name='Competitive Freight Services';probability=[decimal]0.55;fair_value=[decimal]1.54}
    [pscustomobject][ordered]@{name='Capital Impairment';probability=[decimal]0.05;fair_value=[decimal]0.00}
)

function Assert-Near([decimal]$a,[decimal]$b,[string]$test) {
    if ([math]::Abs($a-$b) -gt [decimal]0.00000001) { throw "$test $a != $b" }
}
function Fields-Sum($row,[string[]]$fields) {
    [decimal]$sum=0
    foreach ($field in $fields) { $sum += [decimal]$row.$field }
    $sum
}
function Table($rows,$fields,$formats) {
    '| '+($fields -join ' | ')+' |'
    '| '+(($fields | ForEach-Object { '---:' }) -join ' | ')+' |'
    foreach ($row in $rows) {
        $items=for ($i=0; $i -lt $fields.Count; $i++) {
            $value=$row.($fields[$i])
            if ($formats[$i]) { ([decimal]$value).ToString($formats[$i],[cultureinfo]::InvariantCulture) }
            else { $value }
        }
        '| '+($items -join ' | ')+' |'
    }
}

Assert-Near ([decimal]110/([decimal]1+[decimal]0.10)) 100 'Known one-year check'
$document = foreach ($id in 'A','B') {
    $rows=Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-outcome-$($id.ToLower()).csv")
    [decimal]$factor=1
    [decimal]$pv=0
    [decimal]$openDebt=113.491
    foreach ($row in $rows) {
        $p=$row.Period
        Assert-Near (Fields-Sum $row @('Bank','Factoring','Payments','Intelligence','Corporate')) $row.NetRevenue "$id $p revenue"
        Assert-Near (([decimal]$row.OperatingRevenue)-([decimal]$row.NonInterestExpense)-([decimal]$row.Provision)) $row.EBIT "$id $p operating income"
        Assert-Near ([decimal]$row.EBIT-[decimal]$row.Interest-[decimal]$row.Tax-$preferredDividend) $row.CommonNI "$id $p common earnings"
        Assert-Near ($openDebt*[decimal]0.0675) $row.Interest "$id $p opening-debt interest"
        $openDebt=[decimal]$row.Debt
        $invest=(Fields-Sum $row @('Capex','WC','CreditInvestment','DataRights'))-[decimal]$row.DA
        Assert-Near $invest $row.NetInvestment "$id $p investment"
        Assert-Near ($invest*$L) $row.Borrow "$id $p borrowing"
        $owner=[decimal]$row.CommonNI-$invest+[decimal]$row.Borrow
        Assert-Near $owner $row.OwnerCF "$id $p owner cash flow"
        $factor*=1+$rate
        Assert-Near ($owner/$factor) $row.PV "$id $p discounted cash flow"
        $pv+=$owner/$factor
        $assets=(Fields-Sum $row @('BankLoans','FactLoans','PayLoans','HFS','Cash','Securities','PPE','Software','Intangibles','Goodwill','OtherAssets'))-[decimal]$row.Allowance
        Assert-Near $assets $row.Assets "$id $p asset components"
        Assert-Near $assets (Fields-Sum $row @('Deposits','OtherLiabilities','Debt','Equity')) "$id $p balance sheet"
    }
    $last=$rows[-1]
    $ebit=[decimal]$last.EBIT*(1+$growth)
    $interest=[decimal]$last.Debt*[decimal]0.0675
    $common=($ebit-$interest)*(1-$tax)-$preferredDividend
    $nopat=$ebit*(1-$tax)
    $retained=$growth*$nopat/$rate
    $perpetuity=($common-(1-$L)*$retained)/($rate-$growth)
    if ($id -eq 'B') {
        $bDebitDifference=[decimal]$last.CardSpend*([decimal]0.0147-[decimal]0.0040)*(1-[decimal]0.018)*(1-$tax)
        $cfDifference=$bDebitDifference*(1-(1-$L)*$growth/$rate)
        [decimal]$year3=1
        1..3 | ForEach-Object { $year3*=(1+$growth)/(1+$rate) }
        $perpetuity-=$cfDifference*$year3*([decimal]169/365+(1+$growth)/($rate-$growth))
    }
    $raw=($pv+$perpetuity/$factor)/$shares
    $index=if ($id -eq 'A') { 0 } else { 1 }
    Assert-Near ([math]::Round($raw,2)) $expected[$index].fair_value "$id certified table value"
    "## Outcome $id revised schedules"
    ''
    '### Earnings and revised unit inputs'
    ''
    Table $rows @('Period','Bank','Factoring','Payments','Intelligence','Corporate','NetRevenue','NonInterestExpense','SBC','Provision','EBIT','Margin','Interest','Tax','CommonNI','DirectFee','Interchange','FactoringDays') @('', 'F2','F2','F2','F2','F2','F2','F2','F2','F2','F2','P2','F2','F2','F2','F3','P2','')
    ''
    '### Owner cash flow'
    ''
    Table $rows @('Period','DA','Capex','WC','CreditInvestment','DataRights','NetInvestment','Borrow','OwnerCF','Discount','PV') @('','F2','F2','F2','F2','F2','F2','F2','F2','F4','F2')
    ''
    '### Operating balance sheet'
    ''
    Table $rows @('Period','BankLoans','FactLoans','PayLoans','Allowance','Cash','Securities','PPE','Software','Intangibles','OtherAssets','Assets','Deposits','OtherLiabilities','Debt','Equity','CET1') @('','F2','F2','F2','F2','F2','F2','F2','F2','F2','F2','F2','F2','F2','F2','F2','P2')
    ''
}
$arrayText=ConvertTo-Json -InputObject $expected
$parsed=ConvertFrom-Json -InputObject $arrayText
if ($parsed.Count -ne 3) { throw 'Invalid final array size' }
[decimal]$weight=0
[decimal]$weighted=0
foreach ($record in $parsed) {
    if (($record.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value') { throw 'Invalid outcome schema' }
    $probability=[decimal]$record.probability
    if ($probability -lt [decimal]0.10) {
        if ($probability*100 -ne [math]::Truncate($probability*100)) { throw 'Invalid rare-outcome probability step' }
    } elseif ($probability*20 -ne [math]::Truncate($probability*20)) {
        throw 'Invalid ordinary-outcome probability step'
    }
    $weight+=$probability
    $weighted+=$probability*[decimal]$record.fair_value
}
if ([math]::Abs($weight-1) -gt [decimal]0.000000001) { throw 'Weights fail 1e-9 tolerance' }
Assert-Near ([math]::Round($weighted,2)) 22.80 'Printed weighted result'
$document | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-schedules.md') -Encoding UTF8
$arrayText | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding UTF8
'Certified both going concerns and printed outcome JSON. Probabilities {0:F9}, weighted value {1:F6}.' -f $weight,$weighted
