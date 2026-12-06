# Judgment inputs. Revenue in USD billions, people in millions.
$outcomes = @(
    @{ ID='A'; Name='Ecosystem Compounds'; Probability=[decimal]'0.40'; Commerce5=44; Fintech5=35; Commerce10=76; Fintech10=59; People10=235; Market10=515; MainMarket='commerce' }
    @{ ID='B'; Name='Primary Banking'; Probability=[decimal]'0.20'; Commerce5=43; Fintech5=47; Commerce10=75; Fintech10=95; People10=220; Market10=450; MainMarket='finance' }
    @{ ID='C'; Name='Rival Density'; Probability=[decimal]'0.20'; Commerce5=33; Fintech5=27; Commerce10=50; Fintech10=42; People10=163; Market10=515; MainMarket='commerce' }
    @{ ID='D'; Name='Credit Retrenchment'; Probability=[decimal]'0.15'; Commerce5=42; Fintech5=23; Commerce10=72; Fintech10=33; People10=225; Market10=515; MainMarket='commerce' }
    @{ ID='E'; Name='Funding Failure'; Probability=[decimal]'0.05' }
)
$ttmRevenue = [decimal]'38.523'
$financeMarketPopulation = [decimal]553
$commerceMarketPopulation = [decimal]637
$adultShare = [decimal]'0.81'
$marketRoundingUnit = [decimal]5
$nineMonthGMV = [decimal]63694
$nineMonthItems = [decimal]2384
$nineMonthBuyers = [decimal]128
$nineMonthCommerce = [decimal]16771
$quarterFintech = [decimal]4609
$fintechMAU = [decimal]93

$known = [decimal]1
1..2 | ForEach-Object { $known *= [decimal]'1.10' }
if ($known -ne [decimal]'1.21') { throw 'Decimal multiplication check failed' }

function Get-RoundedAdultMarket([decimal]$population) {
    [decimal]::Round(($population * $adultShare / $marketRoundingUnit), 0) * $marketRoundingUnit
}
$computedCommerceMarket = Get-RoundedAdultMarket $commerceMarketPopulation
$computedFinanceMarket = Get-RoundedAdultMarket $financeMarketPopulation
Write-Output "Rounded adult market denominators in millions: commerce $computedCommerceMarket; finance $computedFinanceMarket"
Write-Output ("9M GMV per item = USD {0:N2}; items per buyer = {1:N2}; 9M Commerce revenue per buyer = USD {2:N2}" -f ($nineMonthGMV / $nineMonthItems), ($nineMonthItems / $nineMonthBuyers), ($nineMonthCommerce / $nineMonthBuyers))
Write-Output ("Q3 Fintech revenue per end-period Fintech MAU = USD {0:N2}, before allocating merchant revenue" -f ($quarterFintech / $fintechMAU))
$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    if (-not $outcome.ContainsKey('Commerce5')) {
        Write-Output ("{0} {1}: {2:P0}; no going-concern revenue targets" -f $outcome.ID,$outcome.Name,$outcome.Probability)
        continue
    }
    $period5 = [decimal]$outcome.Commerce5 + [decimal]$outcome.Fintech5
    $period10 = [decimal]$outcome.Commerce10 + [decimal]$outcome.Fintech10
    $estimatedMarket = if ($outcome.MainMarket -eq 'commerce') { $computedCommerceMarket } else { $computedFinanceMarket }
    if ([decimal]$outcome.Market10 -ne $estimatedMarket) { throw "Check the estimated market for $($outcome.ID)" }
    $share = [decimal]$outcome.People10 / $estimatedMarket
    $mainRevenue = if ($outcome.MainMarket -eq 'commerce') { [decimal]$outcome.Commerce10 } else { [decimal]$outcome.Fintech10 }
    $revenuePerPerson = $mainRevenue * [decimal]1000 / [decimal]$outcome.People10
    Write-Output ("{0} {1}: {2:P0}; P5 USD {3}bn; P10 USD {4}bn; market reach {5:P1}; main-market revenue per active USD {6:N0}; P10/TTM {7:N2}x" -f $outcome.ID,$outcome.Name,$outcome.Probability,$period5,$period10,$share,$revenuePerPerson,($period10 / $ttmRevenue))
}
if ($probabilitySum -ne [decimal]1) { throw "Probabilities sum to $probabilitySum" }
Write-Output "Probability sum = $probabilitySum"

