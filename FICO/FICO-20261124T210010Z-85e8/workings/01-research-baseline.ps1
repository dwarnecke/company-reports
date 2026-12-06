Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# All monetary inputs are USD millions unless explicitly labeled otherwise.
# Sources: Fair Isaac FY2026 Form 10-K, pp. 38-43, 57-60, 68-70, 74-89;
# FY2026 Q4 earnings release furnished with the November 4, 2026 Form 8-K.

# Small known decimal-arithmetic check required before the research calculations.
$knownLeft = [decimal]'1.20'
$knownRight = [decimal]'2.30'
$knownExpected = [decimal]'3.50'
$knownActual = $knownLeft + $knownRight
if ($knownActual -ne $knownExpected) {
    throw "Decimal arithmetic check failed: expected $knownExpected, got $knownActual"
}
Write-Output ("Decimal check: 1.20 + 2.30 = {0:N2} [PASS]" -f $knownActual)

$fy2026 = [ordered]@{
    Revenue = [decimal]'2534.873'
    OperatingIncome = [decimal]'1265.694'
    NetIncome = [decimal]'834.967'
    DepreciationAndAmortization = [decimal]'16.718'
    PropertyAndEquipmentPurchases = [decimal]'2.140'
    CapitalizedInternalUseSoftware = [decimal]'35.550'
    ShareBasedCompensation = [decimal]'185.457'
    ResearchAndDevelopment = [decimal]'209.307'
    OtherInvestments = [decimal]'12.810'
    LitigationSettlementAccrual = [decimal]'65.000'
    Restructuring = [decimal]'27.293'
    EquityInvestmentGain = [decimal]'47.927'
    EffectiveTaxRate = [decimal]'0.241'
    AccountsReceivableCashEffect = [decimal]'-62.346'
    PrepaidsAndOtherAssetsCashEffect = [decimal]'-1.496'
    AccountsPayableCashEffect = [decimal]'2.365'
    AccruedCompensationCashEffect = [decimal]'7.187'
    OtherLiabilitiesCashEffect = [decimal]'72.896'
    DeferredRevenueCashEffect = [decimal]'32.610'
    OperatingCashFlow = [decimal]'1072.065'
}

$fy2025 = [ordered]@{
    Revenue = [decimal]'1990.869'
    OperatingIncome = [decimal]'924.850'
    NetIncome = [decimal]'651.946'
    DepreciationAndAmortization = [decimal]'14.952'
    PropertyAndEquipmentPurchases = [decimal]'8.922'
    CapitalizedInternalUseSoftware = [decimal]'30.485'
    ShareBasedCompensation = [decimal]'156.667'
    ResearchAndDevelopment = [decimal]'188.347'
    OtherInvestments = [decimal]'0.000'
    LitigationSettlementAccrual = [decimal]'0.000'
    Restructuring = [decimal]'10.922'
    EquityInvestmentGain = [decimal]'0.000'
    EffectiveTaxRate = [decimal]'0.188'
    AccountsReceivableCashEffect = [decimal]'-100.377'
    PrepaidsAndOtherAssetsCashEffect = [decimal]'0.610'
    AccountsPayableCashEffect = [decimal]'9.849'
    AccruedCompensationCashEffect = [decimal]'10.065'
    OtherLiabilitiesCashEffect = [decimal]'31.566'
    DeferredRevenueCashEffect = [decimal]'29.740'
    OperatingCashFlow = [decimal]'778.807'
}

$fy2024 = [ordered]@{
    Revenue = [decimal]'1717.526'
    OperatingIncome = [decimal]'733.629'
    NetIncome = [decimal]'512.811'
    DepreciationAndAmortization = [decimal]'13.827'
    PropertyAndEquipmentPurchases = [decimal]'8.884'
    CapitalizedInternalUseSoftware = [decimal]'16.667'
    ShareBasedCompensation = [decimal]'149.439'
    ResearchAndDevelopment = [decimal]'171.940'
    OtherInvestments = [decimal]'0.000'
    LitigationSettlementAccrual = [decimal]'0.000'
    Restructuring = [decimal]'0.000'
    EquityInvestmentGain = [decimal]'0.000'
    EffectiveTaxRate = [decimal]'0.201'
    AccountsReceivableCashEffect = [decimal]'-34.144'
    PrepaidsAndOtherAssetsCashEffect = [decimal]'-14.034'
    AccountsPayableCashEffect = [decimal]'3.316'
    AccruedCompensationCashEffect = [decimal]'3.195'
    OtherLiabilitiesCashEffect = [decimal]'7.216'
    DeferredRevenueCashEffect = [decimal]'13.966'
    OperatingCashFlow = [decimal]'632.964'
}

function Get-WorkingCapitalCashEffect([System.Collections.IDictionary]$year) {
    return [decimal]$year.AccountsReceivableCashEffect +
        [decimal]$year.PrepaidsAndOtherAssetsCashEffect +
        [decimal]$year.AccountsPayableCashEffect +
        [decimal]$year.AccruedCompensationCashEffect +
        [decimal]$year.OtherLiabilitiesCashEffect +
        [decimal]$year.DeferredRevenueCashEffect
}

function Write-Year([string]$label, [System.Collections.IDictionary]$year) {
    $workingCapitalCashEffect = Get-WorkingCapitalCashEffect $year
    $workingCapitalInvestment = -$workingCapitalCashEffect
    $freeCashFlowAfterBothCapexTypes = [decimal]$year.OperatingCashFlow -
        [decimal]$year.PropertyAndEquipmentPurchases -
        [decimal]$year.CapitalizedInternalUseSoftware
    Write-Output ""
    Write-Output $label
    Write-Output ("  Revenue:                         {0:N3}" -f $year.Revenue)
    Write-Output ("  Operating income:                {0:N3}" -f $year.OperatingIncome)
    Write-Output ("  Net income:                      {0:N3}" -f $year.NetIncome)
    Write-Output ("  D&A:                             {0:N3}" -f $year.DepreciationAndAmortization)
    Write-Output ("  Property/equipment capex:        {0:N3}" -f $year.PropertyAndEquipmentPurchases)
    Write-Output ("  Capitalized internal software:   {0:N3}" -f $year.CapitalizedInternalUseSoftware)
    Write-Output ("  Working-capital cash effect:     {0:N3}" -f $workingCapitalCashEffect)
    Write-Output ("  Working-capital investment:      {0:N3}" -f $workingCapitalInvestment)
    Write-Output ("  Share-based compensation:        {0:N3}" -f $year.ShareBasedCompensation)
    Write-Output ("  Expensed R&D:                    {0:N3}" -f $year.ResearchAndDevelopment)
    Write-Output ("  Other investment purchases:      {0:N3}" -f $year.OtherInvestments)
    Write-Output ("  CFO less both capex types:        {0:N3}" -f $freeCashFlowAfterBothCapexTypes)
}

Write-Year 'FY2026 / TTM' $fy2026
Write-Year 'FY2025' $fy2025
Write-Year 'FY2024' $fy2024

$fy2026WcCashEffect = Get-WorkingCapitalCashEffect $fy2026
$fy2026NormalizedWcCashEffect = $fy2026WcCashEffect - $fy2026.LitigationSettlementAccrual
$fy2026NormalizedWcInvestment = -$fy2026NormalizedWcCashEffect
$fy2026NormalizedOperatingIncome = $fy2026.OperatingIncome +
    $fy2026.LitigationSettlementAccrual + $fy2026.Restructuring
$fy2026PreTaxNormalization = $fy2026.LitigationSettlementAccrual +
    $fy2026.Restructuring - $fy2026.EquityInvestmentGain
$fy2026AfterTaxNormalization = $fy2026PreTaxNormalization *
    ([decimal]'1.000' - $fy2026.EffectiveTaxRate)
$fy2026NormalizedNetIncome = $fy2026.NetIncome + $fy2026AfterTaxNormalization
$fy2025NormalizedOperatingIncome = $fy2025.OperatingIncome + $fy2025.Restructuring
$fy2025AfterTaxNormalization = $fy2025.Restructuring *
    ([decimal]'1.000' - $fy2025.EffectiveTaxRate)
$fy2025NormalizedNetIncome = $fy2025.NetIncome + $fy2025AfterTaxNormalization

Write-Output ""
Write-Output 'FY2026 normalization (derived, not company guidance)'
Write-Output ("  WC investment excluding 65m unpaid settlement accrual:  {0:N3}" -f $fy2026NormalizedWcInvestment)
Write-Output ("  Operating income ex settlement and restructuring:       {0:N3}" -f $fy2026NormalizedOperatingIncome)
Write-Output ("  Normalized operating margin:                             {0:P2}" -f ($fy2026NormalizedOperatingIncome / $fy2026.Revenue))
Write-Output ("  Net income ex three one-offs at reported ETR:            {0:N3}" -f $fy2026NormalizedNetIncome)
Write-Output ("  FY2025 operating income ex restructuring:                {0:N3}" -f $fy2025NormalizedOperatingIncome)
Write-Output ("  FY2025 net income ex restructuring at reported ETR:      {0:N3}" -f $fy2025NormalizedNetIncome)

$scoresRevenue2026 = [decimal]'1652.222'
$scoresOperatingIncome2026 = [decimal]'1489.862'
$softwareRevenue2026 = [decimal]'882.651'
$softwareOperatingIncome2026 = [decimal]'249.621'
$unallocatedCorporate2026 = [decimal]'261.039'
$unallocatedSbc2026 = [decimal]'185.457'
$unallocatedRestructuring2026 = [decimal]'27.293'
$unallocatedCosts2026 = $unallocatedCorporate2026 + $unallocatedSbc2026 + $unallocatedRestructuring2026

Write-Output ""
Write-Output 'FY2026 segment economics'
Write-Output ("  Scores operating margin:          {0:P2}" -f ($scoresOperatingIncome2026 / $scoresRevenue2026))
Write-Output ("  Software operating margin:        {0:P2}" -f ($softwareOperatingIncome2026 / $softwareRevenue2026))
Write-Output ("  Total unallocated costs:           {0:N3}" -f $unallocatedCosts2026)

$scoresRevenue2019 = [decimal]'421.177'
$scoresRevenue2026 = [decimal]'1652.222'
$craConcentration2019 = [decimal]'0.29'
$craConcentration2026 = [decimal]'0.60'
Write-Output ""
Write-Output 'Long-cycle context'
Write-Output ("  Scores revenue multiple, FY2019 to FY2026: {0:N2}x" -f ($scoresRevenue2026 / $scoresRevenue2019))
Write-Output ("  CRA concentration change, FY2019 to FY2026: {0:P0} to {1:P0}" -f $craConcentration2019, $craConcentration2026)

$debtFace = [decimal]'5285.000'
$cash = [decimal]'217.599'
$netDebtFace = $debtFace - $cash
$sharesSep2025 = [decimal]'23.764'
$sharesSep2026 = [decimal]'21.381'
$preferredPricePerBureauBorrower = [decimal]'10.00'
$triMergeBureaus = [decimal]'3'
$preferredTriMergeWholesale = $preferredPricePerBureauBorrower * $triMergeBureaus
Write-Output ""
Write-Output 'Capital structure'
Write-Output ("  Debt at face value:                {0:N3}" -f $debtFace)
Write-Output ("  Cash:                              {0:N3}" -f $cash)
Write-Output ("  Net debt at face value:            {0:N3}" -f $netDebtFace)
Write-Output ("  Basic shares change FY2025-FY2026: {0:P2}" -f (($sharesSep2026 / $sharesSep2025) - [decimal]'1.000'))
Write-Output ('  Preferred tri-merge wholesale bundle: ${0:N2} per borrower' -f $preferredTriMergeWholesale)
