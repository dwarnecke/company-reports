# Netflix research-stage baseline calculations
# All financial statement inputs are USD millions except shares and per-member figures.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known decimal-arithmetic check required by the common policy.
[decimal]$KnownNumerator = 100
[decimal]$KnownDenominator = 4
[decimal]$KnownResult = $KnownNumerator / $KnownDenominator
if ($KnownResult -ne [decimal]25) { throw "Decimal arithmetic check failed." }

# Audited fiscal-year inputs from Netflix 2025 Form 10-K (years ended December 31).
$FY = [ordered]@{
    '2025' = [ordered]@{
        Revenue = [decimal]45183.036; OperatingIncome = [decimal]13326.603; NetIncome = [decimal]10981.201
        ContentAmortization = [decimal]16422.166; OtherDA = [decimal]333.389; SBC = [decimal]368.449
        Capex = [decimal]688.220; Acquisitions = [decimal]17.194; ContentAdditions = [decimal]17096.617
        ContentLiabilityChange = [decimal]-610.838; CFO = [decimal]10149.273
        OtherCurrentAssetsChange = [decimal]-790.661; AccountsPayableChange = [decimal]-8.039
        AccruedLiabilitiesChange = [decimal]881.218; DeferredRevenueChange = [decimal]254.917
        OtherNonCurrentNetChange = [decimal]-793.655
    }
    '2024' = [ordered]@{
        Revenue = [decimal]39000.966; OperatingIncome = [decimal]10417.614; NetIncome = [decimal]8711.631
        ContentAmortization = [decimal]15301.517; OtherDA = [decimal]328.914; SBC = [decimal]272.588
        Capex = [decimal]439.538; Acquisitions = [decimal]0; ContentAdditions = [decimal]16223.617
        ContentLiabilityChange = [decimal]-779.135; CFO = [decimal]7361.364
        OtherCurrentAssetsChange = [decimal]22.180; AccountsPayableChange = [decimal]121.353
        AccruedLiabilitiesChange = [decimal]191.899; DeferredRevenueChange = [decimal]77.844
        OtherNonCurrentNetChange = [decimal]-446.351
    }
    '2023' = [ordered]@{
        Revenue = [decimal]33723.297; OperatingIncome = [decimal]6954.003; NetIncome = [decimal]5407.990
        ContentAmortization = [decimal]14197.437; OtherDA = [decimal]356.947; SBC = [decimal]339.368
        Capex = [decimal]348.552; Acquisitions = [decimal]0; ContentAdditions = [decimal]12554.703
        ContentLiabilityChange = [decimal]-585.602; CFO = [decimal]7274.301
        OtherCurrentAssetsChange = [decimal]-181.003; AccountsPayableChange = [decimal]93.502
        AccruedLiabilitiesChange = [decimal]103.565; DeferredRevenueChange = [decimal]178.708
        OtherNonCurrentNetChange = [decimal]-310.920
    }
}

# Unaudited interim inputs from Netflix Q3 2026 Form 10-Q (nine months ended September 30).
$NineMonth2026 = [ordered]@{
    Revenue = [decimal]37683.871; OperatingIncome = [decimal]12608.207; NetIncome = [decimal]12348.132
    ContentAmortization = [decimal]12764.663; OtherDA = [decimal]306.205; SBC = [decimal]405.440
    Capex = [decimal]693.540; Acquisitions = [decimal]585.744; ContentAdditions = [decimal]14934.230
    ContentLiabilityChange = [decimal]-43.070; CFO = [decimal]10196.296
    OtherCurrentAssetsChange = [decimal]-729.342; AccountsPayableChange = [decimal]-111.032
    AccruedLiabilitiesChange = [decimal]131.620; DeferredRevenueChange = [decimal]3.903
    OtherNonCurrentNetChange = [decimal]-699.372
}
$NineMonth2025 = [ordered]@{
    Revenue = [decimal]33132.274; OperatingIncome = [decimal]10369.940; NetIncome = [decimal]8562.680
    ContentAmortization = [decimal]11657.930; OtherDA = [decimal]247.406; SBC = [decimal]233.825
    Capex = [decimal]448.885; Acquisitions = [decimal]0; ContentAdditions = [decimal]12039.405
    ContentLiabilityChange = [decimal]-601.043; CFO = [decimal]8037.631
    OtherCurrentAssetsChange = [decimal]-477.647; AccountsPayableChange = [decimal]-125.929
    AccruedLiabilitiesChange = [decimal]746.329; DeferredRevenueChange = [decimal]203.862
    OtherNonCurrentNetChange = [decimal]-550.473
}

# Latest balance-sheet and share inputs.
[decimal]$CashAndEquivalentsSep2026 = 8194.275
[decimal]$ShortTermInvestmentsSep2026 = 28.678
[decimal]$DebtCarryingValueSep2026 = 15132.394
[decimal]$DilutedSharesQ3Millions = 4195.127
[decimal]$ActualSharesSep30Millions = 4106.325903

# Geographic revenue inputs from the 2025 10-K and Q3 2026 10-Q.
$RegionalRevenueFY2025 = [ordered]@{ UCAN=[decimal]19957.152; EMEA=[decimal]14514.646; LATAM=[decimal]5357.521; APAC=[decimal]5353.717 }
$RegionalRevenueNineMonth2026 = [ordered]@{ UCAN=[decimal]16305.180; EMEA=[decimal]12138.506; LATAM=[decimal]4683.951; APAC=[decimal]4556.234 }
$RegionalRevenueNineMonth2025 = [ordered]@{ UCAN=[decimal]14617.882; EMEA=[decimal]10641.903; LATAM=[decimal]3939.582; APAC=[decimal]3932.907 }

# Separately identified normalization inputs.
[decimal]$WBDTerminationFeePretax = 2800
[decimal]$WBDAcceleratedDebtCostPretax = 85
[decimal]$NineMonth2026EffectiveTaxRate = 0.17
[decimal]$BrazilNonRoutineCashPayment2026 = 729
[decimal]$BrazilOperatingCharge2025 = 619

# Last period with complete unit data (FY2024); membership inputs are in millions.
[decimal]$AveragePaidMemberships2024 = 277.730
[decimal]$EndingPaidMemberships2024 = 301.626
[decimal]$EndingPaidMemberships2023 = 260.276

function Get-TTM([string]$Name) {
    return [decimal]$FY['2025'][$Name] + [decimal]$NineMonth2026[$Name] - [decimal]$NineMonth2025[$Name]
}

function Get-CurrentWorkingCapitalInvestment($Period) {
    # Positive means a use of cash. Content liabilities are excluded and handled with content investment.
    [decimal]$CashFlowEffect = [decimal]$Period.OtherCurrentAssetsChange + [decimal]$Period.AccountsPayableChange +
        [decimal]$Period.AccruedLiabilitiesChange + [decimal]$Period.DeferredRevenueChange
    return -$CashFlowEffect
}

function Get-BroadOperatingAssetInvestment($Period) {
    # Adds the cash-flow statement's net change in other non-current operating assets/liabilities.
    return (Get-CurrentWorkingCapitalInvestment $Period) - [decimal]$Period.OtherNonCurrentNetChange
}

function Get-CashContentSpend($Period) {
    # CFO presentation: -additions to content assets + change in content liabilities.
    return [decimal]$Period.ContentAdditions - [decimal]$Period.ContentLiabilityChange
}

$TTM = [ordered]@{}
foreach ($Name in @('Revenue','OperatingIncome','NetIncome','ContentAmortization','OtherDA','SBC','Capex','Acquisitions','ContentAdditions','ContentLiabilityChange','CFO')) {
    $TTM[$Name] = Get-TTM $Name
}
$TTM.CurrentWorkingCapitalInvestment = (Get-CurrentWorkingCapitalInvestment $FY['2025']) +
    (Get-CurrentWorkingCapitalInvestment $NineMonth2026) - (Get-CurrentWorkingCapitalInvestment $NineMonth2025)
$TTM.BroadOperatingAssetInvestment = (Get-BroadOperatingAssetInvestment $FY['2025']) +
    (Get-BroadOperatingAssetInvestment $NineMonth2026) - (Get-BroadOperatingAssetInvestment $NineMonth2025)
$TTM.CashContentSpend = $TTM.ContentAdditions - $TTM.ContentLiabilityChange
$TTM.TotalDAIncludingContent = $TTM.ContentAmortization + $TTM.OtherDA
$TTM.FCF = $TTM.CFO - $TTM.Capex

Write-Output ("Known decimal check: 100 / 4 = {0:N0}" -f $KnownResult)
Write-Output ""
Write-Output "Baseline (USD millions; positive working-capital number is investment/use of cash)"
foreach ($Year in $FY.Keys) {
    $P = $FY[$Year]
    [decimal]$CurrentWC = Get-CurrentWorkingCapitalInvestment $P
    [decimal]$BroadInvestment = Get-BroadOperatingAssetInvestment $P
    [decimal]$CashContent = Get-CashContentSpend $P
    Write-Output ("{0}: Revenue {1:N3}; OpInc {2:N3}; NetInc {3:N3}; Content amort {4:N3}; Other D&A {5:N3}; Capex {6:N3}; Current WC invest {7:N3}; Broad operating-asset invest {8:N3}; SBC {9:N3}; Content additions {10:N3}; Cash content spend {11:N3}; Acquisitions {12:N3}; CFO {13:N3}; FCF {14:N3}" -f
        $Year,$P.Revenue,$P.OperatingIncome,$P.NetIncome,$P.ContentAmortization,$P.OtherDA,$P.Capex,$CurrentWC,$BroadInvestment,$P.SBC,$P.ContentAdditions,$CashContent,$P.Acquisitions,$P.CFO,($P.CFO-$P.Capex))
}
Write-Output ("TTM through 2026-09-30: Revenue {0:N3}; OpInc {1:N3}; NetInc {2:N3}; Content amort {3:N3}; Other D&A {4:N3}; total D&A incl content {5:N3}; Capex {6:N3}; Current WC invest {7:N3}; Broad operating-asset invest {8:N3}; SBC {9:N3}; Content additions {10:N3}; Cash content spend {11:N3}; Acquisitions {12:N3}; CFO {13:N3}; FCF {14:N3}" -f
    $TTM.Revenue,$TTM.OperatingIncome,$TTM.NetIncome,$TTM.ContentAmortization,$TTM.OtherDA,$TTM.TotalDAIncludingContent,$TTM.Capex,$TTM.CurrentWorkingCapitalInvestment,$TTM.BroadOperatingAssetInvestment,$TTM.SBC,$TTM.ContentAdditions,$TTM.CashContentSpend,$TTM.Acquisitions,$TTM.CFO,$TTM.FCF)
Write-Output ("TTM operating margin: {0:P2}" -f ($TTM.OperatingIncome/$TTM.Revenue))
Write-Output ("Illustrative TTM net income excluding WBD fee and accelerated debt cost, using 17% YTD effective tax rate: {0:N3}" -f
    ($TTM.NetIncome-($WBDTerminationFeePretax*([decimal]1-$NineMonth2026EffectiveTaxRate))+($WBDAcceleratedDebtCostPretax*([decimal]1-$NineMonth2026EffectiveTaxRate))))
Write-Output ("Cash-normalized TTM FCF excluding WBD fee and adding back non-routine Brazil payment: {0:N3}" -f
    ($TTM.FCF-$WBDTerminationFeePretax+$BrazilNonRoutineCashPayment2026))
Write-Output ("FY2025 operating income excluding Brazil charge: {0:N3}" -f ($FY['2025'].OperatingIncome+$BrazilOperatingCharge2025))

Write-Output ""
Write-Output "TTM regional revenue (USD millions)"
foreach ($Region in $RegionalRevenueFY2025.Keys) {
    [decimal]$RegionalTTM = $RegionalRevenueFY2025[$Region] + $RegionalRevenueNineMonth2026[$Region] - $RegionalRevenueNineMonth2025[$Region]
    Write-Output ("{0}: {1:N3} ({2:P1} of TTM revenue)" -f $Region,$RegionalTTM,($RegionalTTM/$TTM.Revenue))
}

Write-Output ""
Write-Output ("Sep. 30, 2026 net debt: {0:N3} = debt {1:N3} - cash {2:N3} - short-term investments {3:N3}" -f
    ($DebtCarryingValueSep2026-$CashAndEquivalentsSep2026-$ShortTermInvestmentsSep2026),$DebtCarryingValueSep2026,$CashAndEquivalentsSep2026,$ShortTermInvestmentsSep2026)
Write-Output ("Q3 2026 diluted weighted-average shares: {0:N3} million; actual shares outstanding Sep. 30: {1:N6} million" -f $DilutedSharesQ3Millions,$ActualSharesSep30Millions)

Write-Output ""
Write-Output "FY2024 unit economics (last complete membership period)"
Write-Output ("Revenue per average paid membership per month: {0:N2}" -f ($FY['2024'].Revenue/$AveragePaidMemberships2024/[decimal]12))
Write-Output ("Cost of revenue per average paid membership per month: {0:N2}" -f ([decimal]21038.464/$AveragePaidMemberships2024/[decimal]12))
Write-Output ("Gross profit per average paid membership per month: {0:N2}" -f (([decimal]39000.966-[decimal]21038.464)/$AveragePaidMemberships2024/[decimal]12))
Write-Output ("Cash content spend per average paid membership per month: {0:N2}" -f ((Get-CashContentSpend $FY['2024'])/$AveragePaidMemberships2024/[decimal]12))
Write-Output ("Year-end paid membership growth 2024: {0:P1}" -f (($EndingPaidMemberships2024/$EndingPaidMemberships2023)-[decimal]1))
