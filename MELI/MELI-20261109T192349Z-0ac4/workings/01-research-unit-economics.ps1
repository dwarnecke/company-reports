$ErrorActionPreference = 'Stop'

# USD millions except users/items/transactions (millions) and per-unit values.
[decimal]$known = [decimal]6 / [decimal]3
if ($known -ne [decimal]2) { throw 'Decimal arithmetic self-test failed.' }
Write-Output "Decimal self-test: 6 / 3 = $known"

$periods = @(
    [pscustomobject]@{ Period = 'FY2023'; CommerceRevenue = [decimal]8201; FintechRevenue = [decimal]6906; GMV = [decimal]44749; TPV = [decimal]146738; Items = [decimal]1404; Buyers = [decimal]85; FintechMAU = [decimal]46; Transactions = [decimal]7595 },
    [pscustomobject]@{ Period = 'FY2024'; CommerceRevenue = [decimal]12159; FintechRevenue = [decimal]8618; GMV = [decimal]51467; TPV = [decimal]196660; Items = [decimal]1787; Buyers = [decimal]100; FintechMAU = [decimal]61; Transactions = [decimal]11355 },
    [pscustomobject]@{ Period = 'FY2025'; CommerceRevenue = [decimal]16294; FintechRevenue = [decimal]12599; GMV = [decimal]65037; TPV = [decimal]277823; Items = [decimal]2429; Buyers = [decimal]121; FintechMAU = [decimal]78; Transactions = [decimal]15470 },
    [pscustomobject]@{ Period = '9M2025'; CommerceRevenue = [decimal]11316; FintechRevenue = [decimal]8818; GMV = [decimal]45131; TPV = [decimal]194129; Items = [decimal]1677; Buyers = [decimal]107; FintechMAU = [decimal]72; Transactions = [decimal]10964 },
    [pscustomobject]@{ Period = '9M2026'; CommerceRevenue = [decimal]16771; FintechRevenue = [decimal]12993; GMV = [decimal]63694; TPV = [decimal]296939; Items = [decimal]2384; Buyers = [decimal]128; FintechMAU = [decimal]93; Transactions = [decimal]15477 }
)

Write-Output "`nOperating-unit proxies:"
foreach ($row in $periods) {
    $commerceMonetization = [decimal]100 * $row.CommerceRevenue / $row.GMV
    $fintechMonetization = [decimal]100 * $row.FintechRevenue / $row.TPV
    $gmvPerItem = $row.GMV / $row.Items
    $gmvPerBuyer = $row.GMV / $row.Buyers
    $itemsPerBuyer = $row.Items / $row.Buyers
    $tpvPerMAU = $row.TPV / $row.FintechMAU
    $transactionsPerMAU = $row.Transactions / $row.FintechMAU
    Write-Output ("{0}: commerce revenue/GMV={1:N4}%; fintech revenue/TPV={2:N4}%; GMV/item=USD {3:N4}; GMV/buyer=USD {4:N4}; items/buyer={5:N4}; TPV/fintech MAU=USD {6:N4}; transactions/MAU={7:N4}" -f $row.Period, $commerceMonetization, $fintechMonetization, $gmvPerItem, $gmvPerBuyer, $itemsPerBuyer, $tpvPerMAU, $transactionsPerMAU)
}

$credit = @(
    [pscustomobject]@{ Period = '9M2025'; GrossLoans = [decimal]12508; Allowance = [decimal]3143; CreditRevenue = [decimal]4007; Provision = [decimal]2108; NIMAL = [decimal]22.0 },
    [pscustomobject]@{ Period = '9M2026'; GrossLoans = [decimal]17884; Allowance = [decimal]4844; CreditRevenue = [decimal]6710; Provision = [decimal]3862; NIMAL = [decimal]19.7 }
)

Write-Output "`nCredit-book unit proxies:"
foreach ($row in $credit) {
    $allowanceRate = [decimal]100 * $row.Allowance / $row.GrossLoans
    $provisionShare = [decimal]100 * $row.Provision / $row.CreditRevenue
    Write-Output ("{0}: allowance/gross loans={1:N4}%; provision/credit revenue={2:N4}%; NIMAL={3:N1}%" -f $row.Period, $allowanceRate, $provisionShare, $row.NIMAL)
}

Write-Output "`nCurrent margin and rival-context checks:"
[decimal]$meliDcMargin2026 = [decimal]100 * [decimal]4431 / [decimal]29764
[decimal]$meliDcMargin2025 = [decimal]100 * [decimal]4345 / [decimal]20134
[decimal]$meliOpMargin2026 = [decimal]100 * [decimal]1970 / [decimal]29764
[decimal]$meliOpMargin2025 = [decimal]100 * [decimal]2312 / [decimal]20134
[decimal]$shopeeAdjustedEbitdaMargin = [decimal]100 * [decimal]255.4 / [decimal]5600
[decimal]$amazonInternationalOpMargin = [decimal]100 * [decimal]1580 / [decimal]43108
Write-Output ("MELI 9M direct-contribution margin: 2026={0:N4}%; 2025={1:N4}%" -f $meliDcMargin2026, $meliDcMargin2025)
Write-Output ("MELI 9M operating margin: 2026={0:N4}%; 2025={1:N4}%" -f $meliOpMargin2026, $meliOpMargin2025)
Write-Output ("Shopee Q2 2026 adjusted EBITDA/revenue proxy: {0:N4}%" -f $shopeeAdjustedEbitdaMargin)
Write-Output ("Amazon International Q3 2026 operating margin: {0:N4}%" -f $amazonInternationalOpMargin)
