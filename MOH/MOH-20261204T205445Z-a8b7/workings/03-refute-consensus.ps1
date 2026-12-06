$ErrorActionPreference = 'Stop'

# All flow inputs in USDm. Source: MarketScreener Projected Income Statement
# Annual and Quarterly, retrieved December 4, and Molina Q3 2026 Form 10-Q.
$valuation = [datetime]'2026-12-04'
$shares = [decimal]'52.5'
$annualSales = [decimal[]](44742,47629,50939)
$annualIncome = [decimal[]]('160.6','504.4','678')
$nineMonthsSales = [decimal]32752
$nineMonthsIncome = [decimal]112
$quarterSales = [decimal[]](11939,11760,11908,11936,12022,12229,12687,12944)
$quarterIncome = [decimal[]]('16.39','155','139.4','115.3','94.48','191.3','170.7','148.2')
$probability = [ordered]@{A=[decimal]'0.50';B=[decimal]'0.20';C=[decimal]'0.20';D=[decimal]'0.08'}
$excessCash = [decimal]108
$modelOperatingYield = [decimal[]]('0.045','0.044')
$modelTax = [decimal[]]('0.28','0.26')

$dec26 = [datetime]'2026-12-31'
$dec27 = [datetime]'2027-12-31'
$dec28 = [datetime]'2028-12-31'
$sep26 = [datetime]'2026-09-30'
$q4Weight = [decimal]($dec26-$valuation).Days/[decimal]($dec26-$sep26).Days
$fy27Weight = [decimal]($valuation.AddYears(1)-$dec26).Days/[decimal]($dec27-$dec26).Days
$fy28Weight = [decimal]($valuation.AddYears(2)-$dec27).Days/[decimal]($dec28-$dec27).Days
if (($dec26-$valuation).Days -ne 27 -or ($valuation.AddYears(1)-$dec26).Days -ne 338 -or
    ($valuation.AddYears(2)-$dec27).Days -ne 339) {
    throw 'Calendar check failed'
}

function Rebase ([decimal[]]$Annual,[decimal]$Reported9M,[decimal[]]$Quarter) {
    $q42026 = $Annual[0]-$Reported9M
    $p1 = $q42026*$q4Weight+$Annual[1]*$fy27Weight
    $p2 = $Annual[1]*(1-$fy27Weight)+$Annual[2]*$fy28Weight
    $q42028 = $Annual[2]-$Quarter[5]-$Quarter[6]-$Quarter[7]
    $quarterP1 = $Quarter[0]*$q4Weight+$Quarter[1]+$Quarter[2]+$Quarter[3]+$Quarter[4]*(1-$q4Weight)
    $quarterP2 = $Quarter[4]*$q4Weight+$Quarter[5]+$Quarter[6]+$Quarter[7]+$q42028*(1-$q4Weight)
    [pscustomobject]@{AnnualRebased=@($p1,$p2);QuarterRebased=@($quarterP1,$quarterP2);AnnualImpliedQ4=$q42026}
}

$sales = Rebase $annualSales $nineMonthsSales $quarterSales
$income = Rebase $annualIncome $nineMonthsIncome $quarterIncome
$schedule = @{}
foreach ($id in $probability.Keys) {
    $schedule[$id] = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-schedule-$id.csv")
}

$consensus = foreach ($i in 0..1) {
    $a = $schedule.A[$i]
    $weightedSales = [decimal]0
    $weightedIncome = [decimal]0
    foreach ($id in $probability.Keys) {
        $weightedSales += $probability[$id]*[decimal]$schedule[$id][$i].Revenue
        $weightedIncome += $probability[$id]*[decimal]$schedule[$id][$i].NI
    }
    $baseSales = [decimal]$a.Revenue
    $baseIncome = [decimal]$a.NI
    $rawGap = $income.AnnualRebased[$i]-$baseIncome
    $scale = ($sales.AnnualRebased[$i]-$baseSales)*$baseIncome/$baseSales
    [pscustomobject]@{Period=$i+1; StreetSales=$sales.AnnualRebased[$i]; StreetIncome=$income.AnnualRebased[$i]
        StreetEPS=$income.AnnualRebased[$i]/$shares; AlternativeSales=$sales.QuarterRebased[$i]
        AlternativeIncome=$income.QuarterRebased[$i]; ModelSales=$weightedSales; ModelIncome=$weightedIncome
        ModelEPS=$weightedIncome/$shares; RateRepairSales=$baseSales; RateRepairIncome=$baseIncome
        RateRepairEPS=$baseIncome/$shares; NetIncomeGap=$rawGap; Scale=$scale; BasisAndMargin=$rawGap-$scale
        ImputedExcessCashAfterTax=$excessCash*$modelOperatingYield[$i]*(1-$modelTax[$i]) }
}
$consensus | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv')
$consensus | ForEach-Object { $_ | Format-List }
