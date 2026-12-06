# Reddit research-stage baseline calculations.
# Source inputs are in USD millions unless labeled as shares.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---- Inputs: FY 2025 / FY 2024 / FY 2023 (Reddit 2025 Form 10-K) ----
$FY = [ordered]@{
    '2025' = [ordered]@{
        Revenue = [decimal]2202.506; OperatingIncome = [decimal]441.984; NetIncome = [decimal]529.721
        CostOfRevenue = [decimal]194.216; SalesAndMarketing = [decimal]503.863; GeneralAndAdministrative = [decimal]279.298
        DA = [decimal]15.948; Capex = [decimal]6.706; SBC = [decimal]343.180; RAndD = [decimal]783.145
        CFO = [decimal]690.875; AcquisitionsCash = [decimal]0
        ARChange = [decimal]-241.356; PrepaidOtherChange = [decimal]-37.082
        APChange = [decimal]18.166; AccruedOtherChange = [decimal]90.691
    }
    '2024' = [ordered]@{
        Revenue = [decimal]1300.205; OperatingIncome = [decimal]-560.568; NetIncome = [decimal]-484.276
        CostOfRevenue = [decimal]123.595; SalesAndMarketing = [decimal]350.579; GeneralAndAdministrative = [decimal]451.447
        DA = [decimal]15.643; Capex = [decimal]6.248; SBC = [decimal]801.646; RAndD = [decimal]935.152
        CFO = [decimal]222.068; AcquisitionsCash = [decimal]17.137
        ARChange = [decimal]-104.280; PrepaidOtherChange = [decimal]-19.485
        APChange = [decimal]-0.570; AccruedOtherChange = [decimal]59.264
    }
    '2023' = [ordered]@{
        Revenue = [decimal]804.029; OperatingIncome = [decimal]-140.161; NetIncome = [decimal]-90.824
        CostOfRevenue = [decimal]111.011; SalesAndMarketing = [decimal]230.175; GeneralAndAdministrative = [decimal]164.658
        DA = [decimal]13.702; Capex = [decimal]9.724; SBC = [decimal]47.598; RAndD = [decimal]438.346
        CFO = [decimal]-75.114; AcquisitionsCash = [decimal]0
        ARChange = [decimal]-53.318; PrepaidOtherChange = [decimal]3.878
        APChange = [decimal]12.470; AccruedOtherChange = [decimal]12.737
    }
}

# ---- Inputs: nine months ended September 30 (Reddit Q3 2026 Form 10-Q) ----
$NineMonths2026 = [ordered]@{
    Revenue = [decimal]2363.273; OperatingIncome = [decimal]676.214; NetIncome = [decimal]740.093
    CostOfRevenue = [decimal]202.362; SalesAndMarketing = [decimal]556.760; GeneralAndAdministrative = [decimal]225.884
    DA = [decimal]12.728; Capex = [decimal]3.453; SBC = [decimal]300.594; RAndD = [decimal]702.053
    CFO = [decimal]937.926; AcquisitionsCash = [decimal]0
    ARChange = [decimal]-139.278; PrepaidOtherChange = [decimal]-26.020
    APChange = [decimal]44.964; AccruedOtherChange = [decimal]14.611
}
$NineMonths2025 = [ordered]@{
    Revenue = [decimal]1476.899; OperatingIncome = [decimal]210.156; NetIncome = [decimal]278.118
    CostOfRevenue = [decimal]135.498; SalesAndMarketing = [decimal]340.011; GeneralAndAdministrative = [decimal]206.974
    DA = [decimal]11.797; Capex = [decimal]3.542; SBC = [decimal]258.002; RAndD = [decimal]584.260
    CFO = [decimal]424.068; AcquisitionsCash = [decimal]0
    ARChange = [decimal]-138.754; PrepaidOtherChange = [decimal]-23.424
    APChange = [decimal]26.940; AccruedOtherChange = [decimal]33.963
}

# Latest reported share inputs, September 30, 2026.
$ClassAShares = [decimal]146.964730
$ClassBShares = [decimal]46.151604
$Options = [decimal]9.611808
$RSUs = [decimal]3.564764
$CompanyReportedFDSO = [decimal]206.3

# Specific normalization inputs.
$IPOTriggeredSBC2024 = [decimal]534.7
$Restructuring2023 = [decimal]8.098

# ---- Decimal arithmetic self-check ----
$Known = [decimal]1.25 + [decimal]2.75
if ($Known -ne [decimal]4.00) { throw 'Decimal arithmetic self-check failed.' }
Write-Output ("Decimal self-check: 1.25 + 2.75 = {0:N2}" -f $Known)

function Get-TTM([string]$Key) {
    return [decimal]($FY['2025'][$Key] + $NineMonths2026[$Key] - $NineMonths2025[$Key])
}

function Get-WorkingCapitalInvestment($Period) {
    # Positive result is a cash investment/outflow. Lease ROU assets and lease
    # liabilities are excluded because this is conventional operating working capital.
    $CashContribution = [decimal]($Period.ARChange + $Period.PrepaidOtherChange + $Period.APChange + $Period.AccruedOtherChange)
    return [decimal](-$CashContribution)
}

$TTM = [ordered]@{}
foreach ($Key in @('Revenue','OperatingIncome','NetIncome','CostOfRevenue','SalesAndMarketing','GeneralAndAdministrative','DA','Capex','SBC','RAndD','CFO','AcquisitionsCash','ARChange','PrepaidOtherChange','APChange','AccruedOtherChange')) {
    $TTM[$Key] = Get-TTM $Key
}

$Rows = foreach ($Label in @('TTM Sep-2026','FY 2025','FY 2024','FY 2023')) {
    $P = switch ($Label) {
        'TTM Sep-2026' { $TTM }
        'FY 2025' { $FY['2025'] }
        'FY 2024' { $FY['2024'] }
        'FY 2023' { $FY['2023'] }
    }
    [pscustomobject]@{
        Period = $Label
        Revenue = $P.Revenue
        OperatingIncome = $P.OperatingIncome
        NetIncome = $P.NetIncome
        DA = $P.DA
        Capex = $P.Capex
        WorkingCapitalInvestment = Get-WorkingCapitalInvestment $P
        SBC = $P.SBC
        RAndD = $P.RAndD
        AcquisitionsCash = $P.AcquisitionsCash
        CFO = $P.CFO
        FCF = [decimal]($P.CFO - $P.Capex)
    }
}

Write-Output ''
Write-Output 'Baseline (USD millions):'
$Rows | Format-Table -AutoSize | Out-String -Width 300 | Write-Output
Write-Output 'Cash generation supplement (USD millions):'
foreach ($Row in $Rows) {
    Write-Output ("{0}: CFO={1:N3}; FCF=CFO-capex={2:N3}" -f $Row.Period,$Row.CFO,$Row.FCF)
}

$BasicShares = [decimal]($ClassAShares + $ClassBShares)
$Awards = [decimal]($Options + $RSUs)
$ComputedFDSO = [decimal]($BasicShares + $Awards)
Write-Output ("Shares (millions): basic={0:N3}; options+RSUs={1:N3}; computed fully diluted={2:N3}; company-reported FDSO={3:N1}" -f $BasicShares,$Awards,$ComputedFDSO,$CompanyReportedFDSO)

$Illustrative2024OpIncomeExIPOSBC = [decimal]($FY['2024'].OperatingIncome + $IPOTriggeredSBC2024)
$Illustrative2023OpIncomeExRestructuring = [decimal]($FY['2023'].OperatingIncome + $Restructuring2023)
Write-Output ('Illustrative normalization (USD millions): FY2024 operating income excluding $534.7 IPO-triggered SBC = {0:N3}' -f $Illustrative2024OpIncomeExIPOSBC)
Write-Output ('Illustrative normalization (USD millions): FY2023 operating income excluding $8.098 restructuring = {0:N3}' -f $Illustrative2023OpIncomeExRestructuring)

$TTMOpMargin = [decimal]($TTM.OperatingIncome / $TTM.Revenue)
$TTMSBCPctRevenue = [decimal]($TTM.SBC / $TTM.Revenue)
$TTMGrossProfit = [decimal]($TTM.Revenue - $TTM.CostOfRevenue)
$TTMGrossMargin = [decimal]($TTMGrossProfit / $TTM.Revenue)
$TTMRAndDPctRevenue = [decimal]($TTM.RAndD / $TTM.Revenue)
$TTMSalesAndMarketingPctRevenue = [decimal]($TTM.SalesAndMarketing / $TTM.Revenue)
$TTMGAndAPctRevenue = [decimal]($TTM.GeneralAndAdministrative / $TTM.Revenue)
$TTMFCF = [decimal]($TTM.CFO - $TTM.Capex)
Write-Output ("TTM ratios: GAAP operating margin={0:P2}; GAAP SBC/revenue={1:P2}; FCF={2:N3} million" -f $TTMOpMargin,$TTMSBCPctRevenue,$TTMFCF)
Write-Output ("TTM cost structure: gross profit={0:N3}; gross margin={1:P2}; R&D/revenue={2:P2}; S&M/revenue={3:P2}; G&A/revenue={4:P2}" -f $TTMGrossProfit,$TTMGrossMargin,$TTMRAndDPctRevenue,$TTMSalesAndMarketingPctRevenue,$TTMGAndAPctRevenue)
