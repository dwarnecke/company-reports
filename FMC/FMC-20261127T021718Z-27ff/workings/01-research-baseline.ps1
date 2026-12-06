# FMC research-stage baseline calculations
# Units: USD millions, except per-share data and share counts where noted.
# TTM = FY 2025 + nine months ended 2026-09-30 - nine months ended 2025-09-30.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---------------- Inputs ----------------
$FY2025 = [ordered]@{
    Revenue             = [decimal]3467.4
    OperatingIncome     = [decimal]-1628.3
    NetIncomeToFMC      = [decimal]-2238.9
    DepreciationAmort   = [decimal]173.6
    ResearchDevelopment = [decimal]266.1
    Capex               = [decimal]96.3
    StockCompensation   = [decimal]24.0
    AcquisitionCash     = [decimal]2.5
    CashFlowReceivables = [decimal]228.4
    CashFlowGuarantees  = [decimal]-39.8
    CashFlowAdvances    = [decimal]-1.8
    CashFlowRebates     = [decimal]-58.9
    CashFlowInventory   = [decimal]-156.3
    CashFlowPayables    = [decimal]20.1
}

$FY2024 = [ordered]@{
    Revenue             = [decimal]4246.1
    OperatingIncome     = [decimal]506.5
    NetIncomeToFMC      = [decimal]341.1
    DepreciationAmort   = [decimal]176.3
    ResearchDevelopment = [decimal]278.0
    Capex               = [decimal]67.9
    StockCompensation   = [decimal]23.8
    AcquisitionCash     = [decimal]4.8
    CashFlowReceivables = [decimal]-348.8
    CashFlowGuarantees  = [decimal]15.9
    CashFlowAdvances    = [decimal]-26.5
    CashFlowRebates     = [decimal]30.7
    CashFlowInventory   = [decimal]475.8
    CashFlowPayables    = [decimal]171.7
}

$FY2023 = [ordered]@{
    Revenue             = [decimal]4486.8
    OperatingIncome     = [decimal]555.6
    NetIncomeToFMC      = [decimal]1321.5
    DepreciationAmort   = [decimal]184.3
    ResearchDevelopment = [decimal]328.8
    Capex               = [decimal]133.9
    StockCompensation   = [decimal]25.9
    AcquisitionCash     = [decimal]16.5
    CashFlowReceivables = [decimal]192.4
    CashFlowGuarantees  = [decimal]-72.4
    CashFlowAdvances    = [decimal]-199.1
    CashFlowRebates     = [decimal]16.0
    CashFlowInventory   = [decimal]-72.8
    CashFlowPayables    = [decimal]-626.0
}

# Added to show the pre-destocking cycle peak and the preceding year.
$FY2022 = [ordered]@{
    Revenue             = [decimal]5802.3
    OperatingIncome     = [decimal]1144.3
    NetIncomeToFMC      = [decimal]736.5
    DepreciationAmort   = [decimal]169.4
    ResearchDevelopment = [decimal]314.2
    Capex               = [decimal]142.3
    StockCompensation   = [decimal]24.2
    AcquisitionCash     = [decimal]198.2
    CashFlowReceivables = [decimal]-443.9
    CashFlowGuarantees  = [decimal]-64.2
    CashFlowAdvances    = [decimal]52.1
    CashFlowRebates     = [decimal]69.6
    CashFlowInventory   = [decimal]-182.3
    CashFlowPayables    = [decimal]165.3
}

$FY2021 = [ordered]@{
    Revenue             = [decimal]5045.2
    OperatingIncome     = [decimal]1034.5
    NetIncomeToFMC      = [decimal]739.6
    DepreciationAmort   = [decimal]170.9
    ResearchDevelopment = [decimal]304.7
    Capex               = [decimal]100.1
    StockCompensation   = [decimal]17.8
    AcquisitionCash     = [decimal]5.2
    CashFlowReceivables = [decimal]-241.1
    CashFlowGuarantees  = [decimal]65.6
    CashFlowAdvances    = [decimal]283.6
    CashFlowRebates     = [decimal]108.7
    CashFlowInventory   = [decimal]-320.7
    CashFlowPayables    = [decimal]144.4
}

$NineMonths2026 = [ordered]@{
    Revenue             = [decimal]1731.6
    OperatingIncome     = [decimal]-1312.9
    NetIncomeToFMC      = [decimal]-2534.8
    DepreciationAmort   = [decimal]124.0
    ResearchDevelopment = [decimal]183.6
    Capex               = [decimal]29.7
    StockCompensation   = [decimal]18.0
    AcquisitionCash     = [decimal]0.6
    CashFlowReceivables = [decimal]193.4
    CashFlowGuarantees  = [decimal]5.8
    CashFlowAdvances    = [decimal]-452.6
    CashFlowRebates     = [decimal]93.8
    CashFlowInventory   = [decimal]-194.3
    CashFlowPayables    = [decimal]-60.7
}

$NineMonths2025 = [ordered]@{
    Revenue             = [decimal]2384.1
    OperatingIncome     = [decimal]-211.7
    NetIncomeToFMC      = [decimal]-518.1
    DepreciationAmort   = [decimal]130.5
    ResearchDevelopment = [decimal]198.4
    Capex               = [decimal]70.3
    StockCompensation   = [decimal]17.9
    AcquisitionCash     = [decimal]2.1
    CashFlowReceivables = [decimal]-311.6
    CashFlowGuarantees  = [decimal]-42.8
    CashFlowAdvances    = [decimal]-453.8
    CashFlowRebates     = [decimal]342.5
    CashFlowInventory   = [decimal]-146.6
    CashFlowPayables    = [decimal]-28.2
}

$BalanceSheet20260930 = [ordered]@{
    ShortTermDebt = [decimal]222.8
    LongTermDebt  = [decimal]3954.9
    Cash          = [decimal]735.8
}

$ActualSharesOutstandingMillions = [decimal]155.558399
$GuidanceDilutedSharesMillions   = [decimal]156.0
$AdjustedEbitdaFY2025            = [decimal]842.7
$AdjustedEbitdaFY2024            = [decimal]902.6
$AdjustedEbitdaFY2023            = [decimal]978.0
$AdjustedEbitdaFY2022            = [decimal]1406.8
$AdjustedEbitdaFY2021            = [decimal]1313.8
$AdjustedEbitdaNineMonths2026    = [decimal]-333.9
$AdjustedEbitdaNineMonths2025    = [decimal]562.3

# ---------------- Calculation helpers ----------------
function Assert-DecimalEqual {
    param([decimal]$Actual, [decimal]$Expected, [string]$Label)
    if ($Actual -ne $Expected) {
        throw "$Label failed: expected $Expected, received $Actual"
    }
    Write-Output "CHECK PASS: $Label = $Actual"
}

function Get-WorkingCapitalInvestment {
    param([System.Collections.IDictionary]$Period)
    $cashFlow = (
        $Period.CashFlowReceivables +
        $Period.CashFlowGuarantees +
        $Period.CashFlowAdvances +
        $Period.CashFlowRebates +
        $Period.CashFlowInventory +
        $Period.CashFlowPayables
    )
    # Positive output is cash invested; negative output is a source/release of cash.
    return -$cashFlow
}

function Get-TTM {
    param([decimal]$FullYear, [decimal]$CurrentNineMonths, [decimal]$PriorNineMonths)
    return $FullYear + $CurrentNineMonths - $PriorNineMonths
}

# ---------------- Known arithmetic check ----------------
Assert-DecimalEqual -Actual ([decimal]1.20 + [decimal]2.30) -Expected ([decimal]3.50) -Label 'decimal addition'

# ---------------- Results ----------------
$periods = [ordered]@{
    'FY2025' = $FY2025
    'FY2024' = $FY2024
    'FY2023' = $FY2023
    'FY2022' = $FY2022
    'FY2021' = $FY2021
    '9M2026' = $NineMonths2026
    '9M2025' = $NineMonths2025
}

$ttm = [ordered]@{}
foreach ($line in @('Revenue','OperatingIncome','NetIncomeToFMC','DepreciationAmort','ResearchDevelopment','Capex','StockCompensation','AcquisitionCash')) {
    $ttm[$line] = Get-TTM -FullYear $FY2025[$line] -CurrentNineMonths $NineMonths2026[$line] -PriorNineMonths $NineMonths2025[$line]
}
$ttm['WorkingCapitalInvestment'] = Get-TTM `
    -FullYear (Get-WorkingCapitalInvestment $FY2025) `
    -CurrentNineMonths (Get-WorkingCapitalInvestment $NineMonths2026) `
    -PriorNineMonths (Get-WorkingCapitalInvestment $NineMonths2025)
$ttm['AdjustedEbitdaNonGaap'] = Get-TTM `
    -FullYear $AdjustedEbitdaFY2025 `
    -CurrentNineMonths $AdjustedEbitdaNineMonths2026 `
    -PriorNineMonths $AdjustedEbitdaNineMonths2025

Write-Output ''
Write-Output 'PERIOD RESULTS (USD millions; working-capital investment: use positive / release negative)'
foreach ($periodName in $periods.Keys) {
    $period = $periods[$periodName]
    Write-Output ("{0}: Revenue={1}; OperatingIncome={2}; NetIncomeToFMC={3}; D&A={4}; R&D={5}; Capex={6}; WCInvestment={7}; SBC={8}; AcquisitionCash={9}" -f `
        $periodName, $period.Revenue, $period.OperatingIncome, $period.NetIncomeToFMC, `
        $period.DepreciationAmort, $period.ResearchDevelopment, $period.Capex, (Get-WorkingCapitalInvestment $period), `
        $period.StockCompensation, $period.AcquisitionCash)
}

Write-Output ''
Write-Output 'TTM THROUGH 2026-09-30 (USD millions)'
foreach ($line in $ttm.Keys) {
    Write-Output ("{0}={1}" -f $line, $ttm[$line])
}

Write-Output ''
Write-Output 'ADJUSTED EBITDA CYCLE VIEW (company non-GAAP; USD millions)'
Write-Output ("FY2025={0}; FY2024={1}; FY2023={2}; FY2022={3}; FY2021={4}" -f `
    $AdjustedEbitdaFY2025, $AdjustedEbitdaFY2024, $AdjustedEbitdaFY2023, $AdjustedEbitdaFY2022, $AdjustedEbitdaFY2021)

$grossDebt = $BalanceSheet20260930.ShortTermDebt + $BalanceSheet20260930.LongTermDebt
$netDebt = $grossDebt - $BalanceSheet20260930.Cash
Write-Output ''
Write-Output 'BALANCE SHEET AT 2026-09-30 (USD millions)'
Write-Output ("GrossDebt={0}; Cash={1}; NetDebt={2}" -f $grossDebt, $BalanceSheet20260930.Cash, $netDebt)
Write-Output ("ActualSharesOutstandingMillions={0}; GuidanceDilutedSharesMillions={1}" -f $ActualSharesOutstandingMillions, $GuidanceDilutedSharesMillions)

# Cross-check the central outputs used in the research document.
Assert-DecimalEqual -Actual $ttm.Revenue -Expected ([decimal]2814.9) -Label 'TTM revenue'
Assert-DecimalEqual -Actual $ttm.WorkingCapitalInvestment -Expected ([decimal]-217.6) -Label 'TTM working-capital investment'
Assert-DecimalEqual -Actual $ttm.AdjustedEbitdaNonGaap -Expected ([decimal]-53.5) -Label 'TTM adjusted EBITDA (non-GAAP)'
Assert-DecimalEqual -Actual $netDebt -Expected ([decimal]3441.9) -Label 'net debt'
