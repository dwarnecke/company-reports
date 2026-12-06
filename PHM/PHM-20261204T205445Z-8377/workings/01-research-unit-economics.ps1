[decimal]$fy25HomeRevenue = 16743.522
[decimal]$fy25HomeCost = 12341.421
[decimal]$fy25HomeClosings = 29572
[decimal]$fy25NewUSClosingsProxy = 678000
[decimal]$mortgageRevenue = 283.799
[decimal]$financeRevenue = 388.667
[decimal]$financeExpense = 231.887
[decimal]$loanPrincipal = 8229.007
[decimal]$loanCount = 18977
[decimal[]]$netOrders = 6208,6638
[decimal[]]$communities = 1077,1002
[decimal[]]$landOptioned = 122515,133528
[decimal[]]$landControlled = 224275,234632
[decimal]$equity2025 = 12985.442
[decimal]$equity2024 = 12121.964
[decimal]$net2025 = 2218.730
[decimal]$revolverCommitment = 1750
[decimal]$lettersOfCredit = 368.3
[decimal]$unrestrictedCash = 1369.902

"Home sales, cost, gross profit per closing (USD): $($fy25HomeRevenue * 1000000 / $fy25HomeClosings), $($fy25HomeCost * 1000000 / $fy25HomeClosings), $(($fy25HomeRevenue-$fy25HomeCost) * 1000000 / $fy25HomeClosings)"
"Census national new-sales unit comparison: $(100 * $fy25HomeClosings / $fy25NewUSClosingsProxy)%"
"Financial Services revenue, expense per mortgage (USD): $($financeRevenue * 1000000 / $loanCount), $($financeExpense * 1000000 / $loanCount)"
"Average originated principal (USD): $($loanPrincipal * 1000000 / $loanCount)"
"Mortgage revenue yield: $(100 * $mortgageRevenue / $loanPrincipal)%"
"Quarterly net orders per community, current and prior: $($netOrders[0] / $communities[0]), $($netOrders[1] / $communities[1])"
"Optioned lots %, current and FY25: $(100 * $landOptioned[0] / $landControlled[0]), $(100 * $landOptioned[1] / $landControlled[1])"
"FY25 ROE using two year-end balances: $(100 * $net2025 / (($equity2025 + $equity2024) / 2))%"
"Remaining revolver capacity (USD millions): $($revolverCommitment - $lettersOfCredit)"
"Unrestricted cash and remaining revolver (USD millions): $($unrestrictedCash + $revolverCommitment - $lettersOfCredit)"
