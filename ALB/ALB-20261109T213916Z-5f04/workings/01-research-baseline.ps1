$ErrorActionPreference = 'Stop'

# All monetary inputs are USD millions unless stated otherwise.
# Sources: Albemarle 2025 Form 10-K, 2023 Form 10-K, and Q3 2026 Form 10-Q.

Write-Output 'DECIMAL TEST'
$decimalTest = [decimal]'0.1' + [decimal]'0.2'
Write-Output ("0.1 + 0.2 = {0}" -f $decimalTest)
if ($decimalTest -ne [decimal]'0.3') { throw 'Decimal arithmetic test failed.' }

$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]'3327.957'; Gross=[decimal]'997.971'; Operating=[decimal]'798.434'; CommonNI=[decimal]'123.672'; DA=[decimal]'254.000'; Capex=[decimal]'953.667'; WCCashFlow=[decimal]'111.722'; SBC=[decimal]'20.120'; CommonDividends=[decimal]'177.853' },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]'7320.104'; Gross=[decimal]'3074.587'; Operating=[decimal]'2470.061'; CommonNI=[decimal]'2689.816'; DA=[decimal]'300.841'; Capex=[decimal]'1261.646'; WCCashFlow=[decimal]'-1414.702'; SBC=[decimal]'30.474'; CommonDividends=[decimal]'184.429' },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]'9617.203'; Gross=[decimal]'1185.909'; Operating=[decimal]'251.881'; CommonNI=[decimal]'1573.476'; DA=[decimal]'429.944'; Capex=[decimal]'2154.542'; WCCashFlow=[decimal]'-905.982'; SBC=[decimal]'36.545'; CommonDividends=[decimal]'187.188' },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]'5377.526'; Gross=[decimal]'62.539'; Operating=[decimal]'-1776.545'; CommonNI=[decimal]'-1316.096'; DA=[decimal]'588.638'; Capex=[decimal]'1680.529'; WCCashFlow=[decimal]'852.905'; SBC=[decimal]'32.141'; CommonDividends=[decimal]'188.530' },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]'5142.733'; Gross=[decimal]'668.719'; Operating=[decimal]'-367.084'; CommonNI=[decimal]'-677.378'; DA=[decimal]'658.678'; Capex=[decimal]'589.801'; WCCashFlow=[decimal]'355.085'; SBC=[decimal]'40.271'; CommonDividends=[decimal]'190.530' }
)

Write-Output ''
Write-Output 'FIVE-YEAR HISTORY AND RATIOS'
foreach ($row in $history) {
    $wcInvestment = -$row.WCCashFlow
    $grossMargin = $row.Gross / $row.Revenue
    $operatingMargin = $row.Operating / $row.Revenue
    $netMargin = $row.CommonNI / $row.Revenue
    $daRatio = $row.DA / $row.Revenue
    $capexRatio = $row.Capex / $row.Revenue
    $wcRatio = $wcInvestment / $row.Revenue
    $sbcRatio = $row.SBC / $row.Revenue
    Write-Output ("{0}: revenue={1:N3}; gross margin={2:P2}; operating margin={3:P2}; common net margin={4:P2}; D&A/revenue={5:P2}; capex/revenue={6:P2}; WC investment/revenue={7:P2}; SBC/revenue={8:P2}" -f $row.Year,$row.Revenue,$grossMargin,$operatingMargin,$netMargin,$daRatio,$capexRatio,$wcRatio,$sbcRatio)
}

$fy = [pscustomobject]@{
    Revenue=[decimal]'5142.733'
    CommonNI=[decimal]'-677.378'
    DA=[decimal]'658.678'
    Capex=[decimal]'589.801'
    WCCashFlow=[decimal]'355.085'
    SBC=[decimal]'40.271'
    Borrowings=[decimal]'56.728'
    DebtRepayments=[decimal]'505.736'
    OtherDebtRepayments=[decimal]'5.657'
}
$ytd26 = [pscustomobject]@{
    Revenue=[decimal]'4725.141'
    CommonNI=[decimal]'970.747'
    DA=[decimal]'482.010'
    Capex=[decimal]'250.781'
    WCCashFlow=[decimal]'-135.859'
    SBC=[decimal]'24.220'
    Borrowings=[decimal]'53.032'
    DebtRepayments=[decimal]'1331.231'
    OtherDebtRepayments=[decimal]'13.394'
}
$ytd25 = [pscustomobject]@{
    Revenue=[decimal]'3714.702'
    CommonNI=[decimal]'-221.512'
    DA=[decimal]'494.968'
    Capex=[decimal]'434.416'
    WCCashFlow=[decimal]'46.478'
    SBC=[decimal]'28.048'
    Borrowings=[decimal]'38.332'
    DebtRepayments=[decimal]'47.947'
    OtherDebtRepayments=[decimal]'3.694'
}

function Get-TTM([decimal]$FullYear, [decimal]$CurrentYTD, [decimal]$PriorYTD) {
    return $FullYear + $CurrentYTD - $PriorYTD
}

$ttmRevenue = Get-TTM $fy.Revenue $ytd26.Revenue $ytd25.Revenue
$ttmCommonNI = Get-TTM $fy.CommonNI $ytd26.CommonNI $ytd25.CommonNI
$ttmDA = Get-TTM $fy.DA $ytd26.DA $ytd25.DA
$ttmCapex = Get-TTM $fy.Capex $ytd26.Capex $ytd25.Capex
$ttmWCCashFlow = Get-TTM $fy.WCCashFlow $ytd26.WCCashFlow $ytd25.WCCashFlow
$ttmWCInvestment = -$ttmWCCashFlow
$ttmSBC = Get-TTM $fy.SBC $ytd26.SBC $ytd25.SBC

$fyNetBorrowing = $fy.Borrowings - $fy.DebtRepayments - $fy.OtherDebtRepayments
$ytd26NetBorrowing = $ytd26.Borrowings - $ytd26.DebtRepayments - $ytd26.OtherDebtRepayments
$ytd25NetBorrowing = $ytd25.Borrowings - $ytd25.DebtRepayments - $ytd25.OtherDebtRepayments
$ttmNetBorrowing = Get-TTM $fyNetBorrowing $ytd26NetBorrowing $ytd25NetBorrowing
$ownerCashBeforeOtherReinvestmentAndDebt = $ttmCommonNI + $ttmDA - $ttmCapex - $ttmWCInvestment
$ownerCashBeforeOtherReinvestment = $ownerCashBeforeOtherReinvestmentAndDebt + $ttmNetBorrowing

Write-Output ''
Write-Output 'TRAILING TWELVE MONTHS: FY2025 + YTD2026 - YTD2025'
Write-Output ("Revenue: {0:N3} + {1:N3} - {2:N3} = {3:N3}" -f $fy.Revenue,$ytd26.Revenue,$ytd25.Revenue,$ttmRevenue)
Write-Output ("Net income attributable to common: {0:N3} + {1:N3} - ({2:N3}) = {3:N3}" -f $fy.CommonNI,$ytd26.CommonNI,$ytd25.CommonNI,$ttmCommonNI)
Write-Output ("D&A: {0:N3} + {1:N3} - {2:N3} = {3:N3}" -f $fy.DA,$ytd26.DA,$ytd25.DA,$ttmDA)
Write-Output ("Capex: {0:N3} + {1:N3} - {2:N3} = {3:N3}" -f $fy.Capex,$ytd26.Capex,$ytd25.Capex,$ttmCapex)
Write-Output ("Working-capital cash-flow effect: {0:N3} + ({1:N3}) - {2:N3} = {3:N3}; investment = {4:N3}" -f $fy.WCCashFlow,$ytd26.WCCashFlow,$ytd25.WCCashFlow,$ttmWCCashFlow,$ttmWCInvestment)
Write-Output ("SBC expense: {0:N3} + {1:N3} - {2:N3} = {3:N3}; it remains expensed and is not added back" -f $fy.SBC,$ytd26.SBC,$ytd25.SBC,$ttmSBC)
Write-Output ("Net borrowing FY2025={0:N3}; YTD2026={1:N3}; YTD2025={2:N3}; TTM={3:N3}" -f $fyNetBorrowing,$ytd26NetBorrowing,$ytd25NetBorrowing,$ttmNetBorrowing)
Write-Output ("Owner cash before other identified reinvestment and net borrowing: NI {0:N3} + D&A {1:N3} - capex {2:N3} - WC investment ({3:N3}) = {4:N3}" -f $ttmCommonNI,$ttmDA,$ttmCapex,$ttmWCInvestment,$ownerCashBeforeOtherReinvestmentAndDebt)
Write-Output ("Owner cash before other identified reinvestment, after net borrowing: {0:N3} + ({1:N3}) = {2:N3}" -f $ownerCashBeforeOtherReinvestmentAndDebt,$ttmNetBorrowing,$ownerCashBeforeOtherReinvestment)

$esTTMRevenue = Get-TTM ([decimal]'2710.035') ([decimal]'3286.644') ([decimal]'1950.976')
$esTTMEbitda = Get-TTM ([decimal]'697.215') ([decimal]'1834.619') ([decimal]'530.157')
$spTTMRevenue = Get-TTM ([decimal]'1366.435') ([decimal]'1170.508') ([decimal]'1017.534')
$spTTMEbitda = Get-TTM ([decimal]'275.739') ([decimal]'292.578') ([decimal]'207.187')

Write-Output ''
Write-Output 'TTM SEGMENTS'
Write-Output ("Energy Storage: revenue={0:N3}; adjusted EBITDA={1:N3}; margin={2:P2}" -f $esTTMRevenue,$esTTMEbitda,($esTTMEbitda/$esTTMRevenue))
Write-Output ("Specialties: revenue={0:N3}; adjusted EBITDA={1:N3}; margin={2:P2}" -f $spTTMRevenue,$spTTMEbitda,($spTTMEbitda/$spTTMRevenue))

$q3ESRevenue = [decimal]'1118.795'
$q3ESVolumeMillionKg = [decimal]'56'
$q3ESEbitda = [decimal]'559.806'
$q3SpecialtiesRevenue = [decimal]'388.611'
$q3SpecialtiesEbitda = [decimal]'98.729'
Write-Output ''
Write-Output 'Q3 2026 UNIT ECONOMICS'
Write-Output ("Energy Storage implied revenue/kg LCE=USD {0:N3}; disclosed realized price=USD 20.02/kg; adjusted EBITDA/kg LCE=USD {1:N3}; EBITDA margin={2:P2}" -f ($q3ESRevenue/$q3ESVolumeMillionKg),($q3ESEbitda/$q3ESVolumeMillionKg),($q3ESEbitda/$q3ESRevenue))
Write-Output ("Specialties adjusted EBITDA margin={0:P2}" -f ($q3SpecialtiesEbitda/$q3SpecialtiesRevenue))

$esAverageAssets2025 = ([decimal]'11086.694' + [decimal]'11285.847') / [decimal]2
$spAverageAssets2025 = ([decimal]'2067.191' + [decimal]'1843.564') / [decimal]2
Write-Output ("FY2025 Energy Storage adjusted EBITDA/average segment assets={0:P2} (USD 697.215m / USD {1:N3}m)" -f ([decimal]'697.215'/$esAverageAssets2025),$esAverageAssets2025)
Write-Output ("FY2025 Specialties adjusted EBITDA/average segment assets={0:P2} (USD 275.739m / USD {1:N3}m)" -f ([decimal]'275.739'/$spAverageAssets2025),$spAverageAssets2025)

$commonOutstanding = [decimal]'118.009849'
$preferredShares = [decimal]'2.299769'
$lowConversionRatio = [decimal]'7.618'
$highConversionRatio = [decimal]'9.140'
$q3IncrementalPreferred = [decimal]'18.591'
$q3IncrementalSBC = [decimal]'0.536'
$lowDiluted = $commonOutstanding + ($preferredShares * $lowConversionRatio) + $q3IncrementalSBC
$highDiluted = $commonOutstanding + ($preferredShares * $highConversionRatio) + $q3IncrementalSBC
$bestDiluted = $commonOutstanding + $q3IncrementalPreferred + $q3IncrementalSBC
Write-Output ''
Write-Output 'DILUTED SHARE COUNT (millions)'
Write-Output ("Low conversion bound: {0:N6} + ({1:N6} x {2:N3}) + {3:N3} = {4:N6}" -f $commonOutstanding,$preferredShares,$lowConversionRatio,$q3IncrementalSBC,$lowDiluted)
Write-Output ("High conversion bound: {0:N6} + ({1:N6} x {2:N3}) + {3:N3} = {4:N6}" -f $commonOutstanding,$preferredShares,$highConversionRatio,$q3IncrementalSBC,$highDiluted)
Write-Output ("Best-supported current diluted count: {0:N6} + {1:N3} + {2:N3} = {3:N6}" -f $commonOutstanding,$q3IncrementalPreferred,$q3IncrementalSBC,$bestDiluted)

$cash = [decimal]'1845.999'
$minimumOperatingCash = [decimal]'500.000'
$excessCash = $cash - $minimumOperatingCash
$debt = [decimal]'1881.352'
Write-Output ''
Write-Output 'BALANCE SHEET JUDGMENT'
Write-Output ("Cash={0:N3}; minimum operating cash judgment={1:N3}; excess cash={2:N3}; debt less all cash={3:N3}; debt less excess cash={4:N3}; excess cash/share on best diluted count={5:N3}" -f $cash,$minimumOperatingCash,$excessCash,($debt-$cash),($debt-$excessCash),($excessCash/$bestDiluted))

$capexTotal = [decimal]0
$dividendTotal = [decimal]0
foreach ($row in $history) {
    $capexTotal += $row.Capex
    $dividendTotal += $row.CommonDividends
}
Write-Output ''
Write-Output '2021-2025 CAPITAL ALLOCATION TOTALS'
Write-Output ("Capex total={0:N3}; common dividends total={1:N3}" -f $capexTotal,$dividendTotal)

$albemarleLithiumMetal = [decimal]'42'
$worldLithiumMetalExUS = [decimal]'290'
$albemarleLCE = $albemarleLithiumMetal / [decimal]'0.1878'
$upperBoundMineShare = $albemarleLithiumMetal / $worldLithiumMetalExUS
$sqmRevenue = [decimal]'2288.2'
$sqmVolume = [decimal]'257.9'
$sqmRevenuePerKg = $sqmRevenue / $sqmVolume
Write-Output ''
Write-Output 'INDUSTRY DERIVATIONS'
Write-Output ("Albemarle 2025 attributable lithium production: 42 kt lithium metal / 0.1878 = {0:N3} kt LCE" -f $albemarleLCE)
Write-Output ("Upper bound on Albemarle mine share: 42 / 290 = {0:P2}; denominator excludes undisclosed US production, so actual share is lower" -f $upperBoundMineShare)
Write-Output ("SQM 2025 lithium revenue per sales kg: USD 2,288.2m / 257.9m kg = USD {0:N3}/kg" -f $sqmRevenuePerKg)

$q4_2025 = [ordered]@{
    AcquisitionIntegration = [decimal]'8.303' - [decimal]'5.091'
    Restructuring = [decimal]'7.893' - [decimal]'5.772'
    GoodwillImpairment = [decimal]'181.070' - [decimal]'181.070'
    LongLivedImpairment = [decimal]'245.600' - [decimal]'0'
    NonOperatingPension = [decimal]'17.710' - [decimal]'0.978'
    PublicEquityGain = [decimal]'11.137' - [decimal]'3.144'
    OtherExpense = [decimal]'41.423' - [decimal]'13.038'
    DebtExtinguishmentLoss = [decimal]'7.471'
}
Write-Output ''
Write-Output 'Q4 2025 ONE-OFFS INSIDE THE TTM (FY2025 minus YTD2025; expense unless labeled gain)'
foreach ($item in $q4_2025.GetEnumerator()) {
    Write-Output ("{0}={1:N3}" -f $item.Key,$item.Value)
}
