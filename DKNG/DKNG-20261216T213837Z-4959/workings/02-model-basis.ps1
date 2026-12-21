$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Filed stockholders' equity and gross principal. All currency inputs in US$ millions.
$capital2023 = 840.306d + 1265d
$capital2024 = 1010.626d + 1265d
$capital2025 = 631.461d + 1265d + 595.5d
$capitalSep2025 = 732.286d + 1265d + 597d
$ebit2024 = -608.999d
$ebit2025 = -15.817d
$ebitTtm = -403.696d
$ttmSbc = 337.085d
$marketing2025 = 1379.880d
$marketing2026Ytd = 1329.934d
$fy2025Sales = 6054.525d
$premiseSales = $Fiscal2026Revenue - $ReportedNineMonthRevenue
$netUser = $UserAndRestrictedAssets - $UserLiabilities
$operatingSeptember = $OpeningFixedNet + $CoreWcSeptember + $CashMinimum + $netUser
$operatingOpening = $OpeningFixedNet + $NetOpeningCoreWc + $CashMinimum + $netUser

function Get-AverageReturn([decimal]$Nopat, [decimal]$Open, [decimal]$Close) {
    $Nopat / (($Open + $Close) / 2d)
}
if ((Get-AverageReturn 10d 80d 120d) -ne .10d) { throw 'Historical return arithmetic check failed.' }

'| Period | Reported EBIT | Average gross invested capital | Operating return |'
'|---|---:|---:|---:|'
'| FY2024 | {0:F3} | {1:F3} | {2:P2} |' -f $ebit2024,(($capital2023+$capital2024)/2d),(Get-AverageReturn $ebit2024 $capital2023 $capital2024)
'| FY2025 | {0:F3} | {1:F3} | {2:P2} |' -f $ebit2025,(($capital2024+$capital2025)/2d),(Get-AverageReturn $ebit2025 $capital2024 $capital2025)
'| TTM Sep 2026 | {0:F3} | {1:F3} | {2:P2} |' -f $ebitTtm,(($capitalSep2025+$LatestGrossCapital)/2d),(Get-AverageReturn $ebitTtm $capitalSep2025 $LatestGrossCapital)
'| Opening bridge item | US$ million |'
'|---|---:|'
'| Estimated FY2026 Q4 revenue | {0:F3} |' -f $premiseSales
'| Estimated post-valuation FY2026 revenue | {0:F3} |' -f ($premiseSales*$RemainingQ4)
'| Estimated September-valuation cash change | {0:F3} |' -f $CashBridge
'| Valuation-date cash | {0:F3} |' -f $CashAtValuation
'| Minimum operating cash | {0:F3} |' -f $CashMinimum
'| Non-operating equity-method investments | {0:F3} |' -f $VentureInvestments
'| Excess assets | {0:F3} |' -f $ExcessAssets
'| Net operating assets at September 30 after excess separation | {0:F3} |' -f $operatingSeptember
'| Valuation-date net operating assets after estimated accrual changes | {0:F3} |' -f $operatingOpening
'| Opening operating common equity at gross principal | {0:F3} |' -f ($operatingOpening - $GrossDebtSeptember)
'Latest gross funding capital {0:F3}; debt share {1:P5}; debt / Sept net operating assets {2:P2}' -f $LatestGrossCapital,$DebtShare,($GrossDebtSeptember/$operatingSeptember)
'Historical FY2025 SBC to sales {0:P2}; TTM SBC to sales {1:P2}; FY2025 GAAP marketing to sales {2:P2}; 9M2026 GAAP marketing to sales {3:P2}' -f (339.311d/$fy2025Sales),($ttmSbc/6407.567d),($marketing2025/$fy2025Sales),($marketing2026Ytd/$ReportedNineMonthRevenue)
