$ErrorActionPreference = 'Stop'

# Filed USD millions. Keys distinguish the operating and cash-flow presentations.
# 2025 Form 10-K, consolidated statements and Note 17; 2026 Q3 Form 10-Q, statements and Note 12.
$fy25 = @{Revenue=65179; Pretax=25731; OtherExpense=571; Tax=5091; NetIncome=20640; DA=1997; PPE=7841; LongLived=8672; WorkingCapital=8093; SBC=626; Research=13337; CashIPRD=3008; CashAcquisitions=661; IPRDCharge=2910; Special=484; OCF=16813; Buybacks=4108; Dividends=5384; Interest=895}
$fy24 = @{Revenue=45043; Pretax=12680; OtherExpense=219; Tax=2090; NetIncome=10590; DA=1767; PPE=5058; LongLived=5561; WorkingCapital=5384; SBC=646; Research=10991; CashIPRD=3346; CashAcquisitions=948; IPRDCharge=3280; Special=861; OCF=8818; Buybacks=2500; Dividends=4680; Interest=781}
$fy23 = @{Revenue=34124; Pretax=6554; OtherExpense=-97; Tax=1314; NetIncome=5240; DA=1527; PPE=3448; LongLived=3830; WorkingCapital=3055; SBC=629; Research=9313; CashIPRD=3944; CashAcquisitions=1044; IPRDCharge=3800; Special=68; OCF=4240; Buybacks=750; Dividends=4069; Interest=486}
$ytd26 = @{Revenue=67170; Pretax=26503; OtherExpense=-2; Tax=5561; NetIncome=20942; DA=1588; PPE=8437; LongLived=8983; WorkingCapital=1899; SBC=562; Research=11576; CashIPRD=7548; CashAcquisitions=10692; IPRDCharge=7541; Special=1285; OCF=27420; Buybacks=4334; Dividends=4635; Interest=1055}
$ytd25 = @{Revenue=45887; Pretax=17465; OtherExpense=462; Tax=3463; NetIncome=14002; DA=1411; PPE=5294; LongLived=5821; WorkingCapital=4419; SBC=490; Research=9536; CashIPRD=2584; CashAcquisitions=549; IPRDCharge=2381; Special=400; OCF=13588; Buybacks=2600; Dividends=4039; Interest=672}

$capital23 = @{Equity=10863.7; Debt=25228; Cash=2819}
$capital24 = @{Equity=14272; Debt=33644; Cash=3268}
$capital25 = @{Equity=26535; Debt=42503; Cash=7268}
$sep26 = @{Cash=4885; Debt=49503; CurrentDebt=2517; Undrawn=10100}
$oct26CoverShares = 940745031
$employeeTrustShares = 50000000
$q3NetIncome = 6451
$q3BasicEPS = 7.23
$q3DilutedEPS = 7.22

# Banque de France December 18, 2026, units per EUR.
$fx = @{USD=1.0704; DKK=7.4756; GBP=0.8365; CHF=0.9293; JPY=172.8700; EUR=1}
# Issuer's Debt Securities table, principal in original currency millions.
$bonds = @(
    @{Period='2027'; USD=2515.774}
    @{Period='2028'; USD=3500; CHF=400}
    @{Period='2029'; USD=4180.564; JPY=22921.5}
    @{Period='2030'; USD=1250; EUR=750}
    @{Period='2031-40'; USD=14360.378; EUR=1200; JPY=9277.75}
    @{Period='2041-50'; USD=2980.240; EUR=1000; JPY=7640.5; GBP=250}
    @{Period='2051-60'; USD=9441.286; EUR=500}
    @{Period='2061-66'; USD=6000; EUR=700}
)

$ttm = @{}
foreach ($key in $fy25.Keys) {
    $ttm[$key] = $fy25[$key] + $ytd26[$key] - $ytd25[$key]
}
function Get-OperatingIncome($period) { $period.Pretax + $period.OtherExpense }
function Get-NetBookCapital($period) { $period.Equity + $period.Debt - $period.Cash }

$rows = [ordered]@{
    'Revenue (S annual, D TTM)' = { param($p) $p.Revenue }
    'Operating income (D)' = { param($p) Get-OperatingIncome $p }
    'Net income (S annual, D TTM)' = { param($p) $p.NetIncome }
    'D&A (S annual, D TTM)' = { param($p) $p.DA }
    'Cash PP&E capex (S annual, D TTM)' = { param($p) $p.PPE }
    'Operating assets and liabilities investment proxy (D)' = { param($p) $p.WorkingCapital }
    'Stock-based compensation (S annual, D TTM)' = { param($p) $p.SBC }
    'Capitalized computer software (D)' = { param($p) $p.LongLived - $p.PPE }
    'Organic R&D expensed (S annual, D TTM)' = { param($p) $p.Research }
    'Cash purchases of in-process R&D (S annual, D TTM)' = { param($p) $p.CashIPRD }
    'Cash paid for business combinations, net (S annual, D TTM)' = { param($p) $p.CashAcquisitions }
    'Acquired IPR&D charge (S annual, D TTM)' = { param($p) $p.IPRDCharge }
    'Impairment, restructuring and other special charges (S annual, D TTM)' = { param($p) $p.Special }
    'Operating cash flow (S annual, D TTM)' = { param($p) $p.OCF }
}
Write-Output '| Financials, USD millions | TTM Sep. 2026 | FY2025 | FY2024 | FY2023 |'
Write-Output '|---|---:|---:|---:|---:|'
foreach ($name in $rows.Keys) {
    $formula = $rows[$name]
    $values = @($ttm, $fy25, $fy24, $fy23) | ForEach-Object { '{0:N0}' -f (& $formula $_) }
    Write-Output ('| {0} | {1} |' -f $name, ($values -join ' | '))
}

Write-Output ''
$dilutionMillions = $q3NetIncome * ((1 / $q3DilutedEPS) - (1 / $q3BasicEPS))
$valuationSharesMillions = ($oct26CoverShares - $employeeTrustShares) / 1e6 + $dilutionMillions
$roic24 = (Get-OperatingIncome $fy24) * (1 - $fy24.Tax / $fy24.Pretax) / (((Get-NetBookCapital $capital23) + (Get-NetBookCapital $capital24)) / 2)
$roic25 = (Get-OperatingIncome $fy25) * (1 - $fy25.Tax / $fy25.Pretax) / (((Get-NetBookCapital $capital24) + (Get-NetBookCapital $capital25)) / 2)
$fixedInvestment = $ttm.LongLived
$afterFixedInvestment = $ttm.OCF - $fixedInvestment
$afterDeals = $afterFixedInvestment - $ttm.CashIPRD - $ttm.CashAcquisitions
Write-Output ('Estimated dilution {0:N2}m; valuation shares {1:N2}m' -f $dilutionMillions, $valuationSharesMillions)
Write-Output ('Book ROIC 2024 {0:P1}, 2025 {1:P1}; average denominator {2:N0}m / {3:N0}m' -f $roic24, $roic25, (((Get-NetBookCapital $capital23) + (Get-NetBookCapital $capital24)) / 2), (((Get-NetBookCapital $capital24) + (Get-NetBookCapital $capital25)) / 2))
Write-Output ('Gross interest TTM {0:N0}; EBIT/interest {1:N1}x; net debt {2:N0}; cash plus undrawn {3:N0}' -f $ttm.Interest, ((Get-OperatingIncome $ttm) / $ttm.Interest), ($sep26.Debt - $sep26.Cash), ($sep26.Cash + $sep26.Undrawn))
Write-Output ('TTM after fixed investment {0:N0}; after cash external R&D and acquisitions {1:N0}; buybacks {2:N0}; dividends {3:N0}' -f $afterFixedInvestment, $afterDeals, $ttm.Buybacks, $ttm.Dividends)
foreach ($bond in $bonds) {
    $usd = 0
    foreach ($currency in $fx.Keys) { $usd += $bond[$currency] * $fx.USD / $fx[$currency] }
    Write-Output ('Bond maturities {0}: ${1:N0}m' -f $bond.Period, $usd)
}
