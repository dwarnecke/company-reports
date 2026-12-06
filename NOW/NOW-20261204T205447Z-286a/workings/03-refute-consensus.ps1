param([switch]$Write)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# MarketScreener Projected Income Statement, December 4, 2026 retrieval.
# Annual net sales and net income, USD billions. Quarterly data are stub weights.
$annualSales = [decimal[]]@(16.225,19.257,22.772)
$annualIncome = [decimal[]]@(1.493,2.239,3.315)
$q4Sales = [decimal[]]@(4.371,5.137,0)
$q4Income = [decimal[]]@(0.4478,0.6359,0)
$q4Sales[2] = $annualSales[2] - [decimal]5.271 - [decimal]5.514 - [decimal]5.717
$q4Income[2] = $annualIncome[2] - [decimal]0.6889 - [decimal]0.6973 - [decimal]0.8575
$valuationDate = [datetime]'2026-12-04'
$shares = [decimal]1.045986
$prob = [ordered]@{ A=[decimal]0.50; B=[decimal]0.25; C=[decimal]0.20; D=[decimal]0.04; E=[decimal]0.01 }
$paths = @{}
if (([decimal]121 / ([decimal]1.10 * [decimal]1.10)) -ne 100) { throw 'Decimal test failed' }

foreach ($id in @('A','B','C','D')) {
    $paths[$id] = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$id.csv")
}
function Get-Rebased([decimal]$annual,[decimal]$oldQ4,[decimal]$newQ4,[decimal]$lateQ4) {
    $annual + $lateQ4*($oldQ4-$newQ4)
}
function New-Series([int]$period,[string]$name,[decimal]$revenue,[decimal]$netIncome) {
    [pscustomobject]@{ Period=$period; Series=$name; Revenue=$revenue; NetIncome=$netIncome; EPS=$netIncome/$shares }
}

$results = for ($period=1; $period -le 2; $period++) {
    $periodEnd = $valuationDate.AddYears($period)
    $lateQ4 = [decimal](([datetime]::new($periodEnd.Year,12,31)-$periodEnd).Days) /
        (([datetime]::new($periodEnd.Year,12,31)-[datetime]::new($periodEnd.Year,9,30)).Days)
    $consensusSales = Get-Rebased $annualSales[$period] $q4Sales[$period-1] $q4Sales[$period] $lateQ4
    $consensusIncome = Get-Rebased $annualIncome[$period] $q4Income[$period-1] $q4Income[$period] $lateQ4
    $weightedSales = [decimal]0
    $weightedIncome = [decimal]0
    foreach ($id in @('A','B','C','D')) {
        $weightedSales += [decimal]$paths[$id][$period-1].Revenue*$prob[$id]
        $weightedIncome += [decimal]$paths[$id][$period-1].NetIncome*$prob[$id]
    }
    $mostLikelySales = [decimal]$paths.A[$period-1].Revenue
    $mostLikelyIncome = [decimal]$paths.A[$period-1].NetIncome
    $aMargin = $mostLikelyIncome/$mostLikelySales
    $gap = $consensusIncome-$mostLikelyIncome
    $scale = ($consensusSales-$mostLikelySales)*$aMargin
    [pscustomobject]@{
        Period=$period
        Series=@(
            (New-Series $period 'MarketScreener consensus, rebased' $consensusSales $consensusIncome)
            (New-Series $period 'Weighted, conditional on going concern' ($weightedSales/(1-$prob.E)) ($weightedIncome/(1-$prob.E)))
            (New-Series $period 'Weighted contribution, A-D only' $weightedSales $weightedIncome)
            (New-Series $period 'A Embedded Workflows' $mostLikelySales $mostLikelyIncome)
        )
        NetIncomeGap=$gap; Scale=$scale; BasisPlusMargin=$gap-$scale
    }
}
foreach ($item in $results) {
    foreach ($s in $item.Series) {
        '{0} | {1} | {2:F5} | {3:F5} | {4:F5}' -f $s.Period,$s.Series,$s.Revenue,$s.NetIncome,$s.EPS
    }
    'P{0} net income gap={1:F5}, scale={2:F5}, residual basis plus margin={3:F5}' -f $item.Period,$item.NetIncomeGap,$item.Scale,$item.BasisPlusMargin
}
if ($Write) {
    $table = @(
        '| Period | Series | Revenue | Net income | EPS |'
        '|---|---|---:|---:|---:|'
        foreach ($item in $results) {
            foreach ($s in $item.Series) {
                '| {0} | {1} | {2:F3} | {3:F3} | {4:F3} |' -f $s.Period,$s.Series,$s.Revenue,$s.NetIncome,$s.EPS
            }
        }
        ''
        '| Period | Net income gap | Basis | Scale | Margin |'
        '|---|---:|---|---:|---|'
        foreach ($item in $results) {
            '| {0} | +{1:F5} | Not computable | +{2:F5} | Not computable, combined with basis +{3:F5} |' -f $item.Period,$item.NetIncomeGap,$item.Scale,$item.BasisPlusMargin
        }
    )
    $table | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.md') -Encoding UTF8
}
