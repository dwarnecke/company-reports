$ErrorActionPreference = 'Stop'
# SAP's reported buyback costs, in euros. November 30, 2026 information cutoff.
$ledger = @'
Date,Shares,CostEur
2026-10-01,10000,1866261.00
2026-10-02,10000,1862771.00
2026-10-05,10000,1863214.00
2026-10-06,10000,1888545.00
2026-10-07,10000,1873055.00
2026-10-08,10000,1877576.00
2026-10-09,10000,1913519.00
2026-10-12,10000,1938202.00
2026-10-13,10000,1960188.00
2026-10-14,10000,1976736.00
2026-10-15,8222,1638980.88
2026-10-16,10000,2020080.00
2026-10-19,10000,1993506.00
2026-10-20,10000,2015686.00
2026-10-21,10000,2058571.00
2026-10-22,2848,590704.82
2026-10-23,10000,2134734.00
2026-10-26,10000,2148032.00
2026-10-27,10000,2140349.00
2026-10-28,10000,2119346.00
2026-10-29,10000,2093269.00
2026-10-30,10000,2124310.00
2026-11-02,10000,2095977.00
2026-11-03,429395,87766835.12
2026-11-04,6017,1266715.69
2026-11-05,10000,2176284.00
2026-11-06,10000,2102437.00
2026-11-09,10000,2136296.00
2026-11-10,10000,2106190.00
2026-11-11,10000,2102819.00
2026-11-12,10000,2106310.00
2026-11-13,10000,2135620.00
2026-11-16,10000,2134827.00
2026-11-17,419163,84955663.43
2026-11-18,495000,97994358.00
2026-11-19,506700,95396561.01
2026-11-20,507300,93339750.36
'@ | ConvertFrom-Csv
$priorRepurchaseEur = [decimal]'521907322.30'
$fx = [decimal]'1.0894'
$dilutedAdrMillions = [decimal]'1149.609469'
$affectedProbability = [decimal]'.99'
$fy26RevenueEurM = [decimal]40454
$yearToDateRevenueEurM = [decimal]29703
$displayedQuarterRevenueEurM = [decimal]10749
$fy26LicensesEurM = [decimal]733
$yearToDateLicensesEurM = [decimal]395
$displayedQuarterLicensesEurM = [decimal]337
$currentTaxClaimEurM = [decimal]1571
$noncurrentTaxClaimEurM = [decimal]581
$platformEquityEurBn = [decimal]'371.4'

if (([decimal]100 * $fx) -ne [decimal]'108.94') { throw 'Known currency check failed.' }
[decimal]$currentRepurchaseEur = 0
[decimal]$postSeptemberShares = 0
foreach ($entry in $ledger) {
    $currentRepurchaseEur += [decimal]$entry.CostEur
    $postSeptemberShares += [decimal]$entry.Shares
}
$perShareChange = ($priorRepurchaseEur - $currentRepurchaseEur) * $fx / (1000000 * $dilutedAdrMillions)
$q4RevenueEurM = $fy26RevenueEurM - $yearToDateRevenueEurM
$q4LicensesEurM = $fy26LicensesEurM - $yearToDateLicensesEurM
$rebasingEffectUsdM = (($q4RevenueEurM - $displayedQuarterRevenueEurM) / 3 +
    ($q4LicensesEurM - $displayedQuarterLicensesEurM) / 6) * $fx

'R1: {0} rows, {1} shares, gross cost EUR {2:F2}' -f $ledger.Count,$postSeptemberShares,$currentRepurchaseEur
'R1: opening asset delta USD {0:F8}, each A-D USD/ADR {1:F12}, weighted USD/ADR {2:F12}' -f
    (($priorRepurchaseEur - $currentRepurchaseEur) * $fx),$perShareChange,($perShareChange * $affectedProbability)
'R2: both standalone tax claim lines USDm {0:F4}' -f (($currentTaxClaimEurM + $noncurrentTaxClaimEurM) * $fx)
'C1: source-backed Q4 residual revenue EURm {0}, licenses EURm {1}, diagnostic P1 difference USDm {2:F8}' -f
    $q4RevenueEurM,$q4LicensesEurM,$rebasingEffectUsdM
'Compare bridge source equity USD billion {0:F5}' -f ($platformEquityEurBn * $fx)

