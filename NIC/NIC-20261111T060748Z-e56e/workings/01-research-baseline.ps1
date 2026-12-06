# Nicolet Bankshares (NIC) research-stage calculations
# All monetary inputs are USD thousands unless explicitly stated otherwise.
# Primary inputs: Nicolet 2025 Form 10-K and 2026 Q3 Form 10-Q.

$ErrorActionPreference = 'Stop'

# Decimal arithmetic smoke test required by the analytical policy.
$decimalSmokeTest = ([decimal]100 + [decimal]20 - [decimal]10) / [decimal]2
if ($decimalSmokeTest -ne [decimal]55) {
    throw "Decimal arithmetic smoke test failed."
}

function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { return $null }
    return ($numerator / $denominator) * [decimal]100
}

function Fmt([decimal]$value) {
    return $value.ToString('0.000')
}

# TTM inputs: FY 2025 + nine months 2026 - nine months 2025.
# Revenue is net interest income plus noninterest income (net of interest expense).
$fy2025 = [ordered]@{
    NetInterestIncome = [decimal]306473
    NoninterestIncome = [decimal]85567
    NetIncome = [decimal]150686
    DAAmortAccretionNet = [decimal]14988
    PremisesEquipmentPurchases = [decimal]4092
    PremisesEquipmentSaleProceeds = [decimal]2324
    StockCompensation = [decimal]7340
}
$ytd2026 = [ordered]@{
    NetInterestIncome = [decimal]393260
    NoninterestIncome = [decimal]93773
    NetIncome = [decimal]135825
    DAAmortAccretionNet = [decimal]4501
    NetPremisesEquipmentInvestment = [decimal]10987
    StockCompensation = [decimal]12989
}
$ytd2025 = [ordered]@{
    NetInterestIncome = [decimal]225579
    NoninterestIncome = [decimal]62475
    NetIncome = [decimal]110362
    DAAmortAccretionNet = [decimal]10981
    NetPremisesEquipmentInvestment = [decimal]1003
    StockCompensation = [decimal]5278
}

$fyRevenue = $fy2025.NetInterestIncome + $fy2025.NoninterestIncome
$ytd2026Revenue = $ytd2026.NetInterestIncome + $ytd2026.NoninterestIncome
$ytd2025Revenue = $ytd2025.NetInterestIncome + $ytd2025.NoninterestIncome
$fyNetCapex = $fy2025.PremisesEquipmentPurchases - $fy2025.PremisesEquipmentSaleProceeds

$ttm = [ordered]@{
    Revenue = $fyRevenue + $ytd2026Revenue - $ytd2025Revenue
    NetIncome = $fy2025.NetIncome + $ytd2026.NetIncome - $ytd2025.NetIncome
    DAAmortAccretionNet = $fy2025.DAAmortAccretionNet + $ytd2026.DAAmortAccretionNet - $ytd2025.DAAmortAccretionNet
    NetPremisesEquipmentInvestment = $fyNetCapex + $ytd2026.NetPremisesEquipmentInvestment - $ytd2025.NetPremisesEquipmentInvestment
    StockCompensation = $fy2025.StockCompensation + $ytd2026.StockCompensation - $ytd2025.StockCompensation
}

'TTM RECONCILIATION (USD thousands)'
"Revenue: $(Fmt $fyRevenue) + $(Fmt $ytd2026Revenue) - $(Fmt $ytd2025Revenue) = $(Fmt $ttm.Revenue)"
"Net income: $(Fmt $fy2025.NetIncome) + $(Fmt $ytd2026.NetIncome) - $(Fmt $ytd2025.NetIncome) = $(Fmt $ttm.NetIncome)"
"D&A/amortization/accretion, net: $(Fmt $fy2025.DAAmortAccretionNet) + $(Fmt $ytd2026.DAAmortAccretionNet) - $(Fmt $ytd2025.DAAmortAccretionNet) = $(Fmt $ttm.DAAmortAccretionNet)"
"Net premises/equipment investment: $(Fmt $fyNetCapex) + $(Fmt $ytd2026.NetPremisesEquipmentInvestment) - $(Fmt $ytd2025.NetPremisesEquipmentInvestment) = $(Fmt $ttm.NetPremisesEquipmentInvestment)"
"Stock compensation: $(Fmt $fy2025.StockCompensation) + $(Fmt $ytd2026.StockCompensation) - $(Fmt $ytd2025.StockCompensation) = $(Fmt $ttm.StockCompensation)"

# Five-year history. Net capex is purchases less sale proceeds.
$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]225319; NetIncome=[decimal]60652; DA=[decimal]13857; NetCapex=[decimal]12791; SBC=[decimal]7307; NIM=[decimal]3.37 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]297881; NetIncome=[decimal]94260; DA=[decimal]21930; NetCapex=[decimal]12234; SBC=[decimal]7016; NIM=[decimal]3.40 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]277488; NetIncome=[decimal]61516; DA=[decimal]18403; NetCapex=[decimal]18202; SBC=[decimal]6438; NIM=[decimal]3.18 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]350332; NetIncome=[decimal]124059; DA=[decimal]16952; NetCapex=[decimal]16520; SBC=[decimal]6635; NIM=[decimal]3.47 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]392040; NetIncome=[decimal]150686; DA=[decimal]14988; NetCapex=[decimal]1768; SBC=[decimal]7340; NIM=[decimal]3.76 }
)

''
'FIVE-YEAR RATIOS'
$history | ForEach-Object {
    [pscustomobject]@{
        Year = $_.Year
        NetMarginPct = (Pct $_.NetIncome $_.Revenue).ToString('0.000')
        DAtoRevenuePct = (Pct $_.DA $_.Revenue).ToString('0.000')
        NetCapexToRevenuePct = (Pct $_.NetCapex $_.Revenue).ToString('0.000')
        SBCtoRevenuePct = (Pct $_.SBC $_.Revenue).ToString('0.000')
        NIMPct = $_.NIM.ToString('0.00')
    }
} | Format-Table -AutoSize | Out-String -Width 160

# TTM merger and other specifically identified nonrecurring items.
$oneOffs = [ordered]@{
    MergerExpenseTTM = [decimal]1956 + [decimal]52677 - [decimal]0
    AssetGainsTTM = [decimal]1163 + [decimal]911 - [decimal]741
    AcquisitionDay2ProvisionTTM = [decimal]0 + [decimal]4700 - [decimal]0
    DebtExtinguishmentLossTTM = [decimal]0 + [decimal]5377 - [decimal]0
    LoanPurchaseAccretionYTDIncrease = [decimal]20762 - [decimal]4324
}
''
'IDENTIFIED TTM / YTD TRANSIENT ITEMS (USD thousands)'
$oneOffs.GetEnumerator() | ForEach-Object { "{0} = {1}" -f $_.Key, (Fmt $_.Value) }

# Balance sheet / dilution calculations at September 30, 2026 unless noted.
$totalAssets = [decimal]15064808
$cash = [decimal]510531
$restrictedCash = [decimal]10000
$minimumOperatingCashPct = [decimal]0.02
$minimumOperatingCash = $totalAssets * $minimumOperatingCashPct
$unrestrictedCash = $cash - $restrictedCash
$excessCash = $unrestrictedCash - $minimumOperatingCash
$cash2022 = [decimal]154723
$assets2022 = [decimal]8763969
$cashToAssets2022Pct = Pct $cash2022 $assets2022

$coverShares = [decimal]20789055       # October 29, 2026
$quarterDilutiveIncrement = [decimal]608000 # Q3 2026 weighted-average increment
$estimatedDilutedShares = $coverShares + $quarterDilutiveIncrement

''
'BALANCE SHEET JUDGMENTS / SHARE COUNT'
"2022 year-end cash/assets reference: $(Fmt $cash2022) / $(Fmt $assets2022) = $($cashToAssets2022Pct.ToString('0.000'))%"
"Minimum operating cash judgment: $(Fmt $totalAssets) x 2.000% = $(Fmt $minimumOperatingCash) (USD thousands)"
"Unrestricted cash: $(Fmt $cash) - $(Fmt $restrictedCash) = $(Fmt $unrestrictedCash) (USD thousands)"
"Excess cash judgment: $(Fmt $unrestrictedCash) - $(Fmt $minimumOperatingCash) = $(Fmt $excessCash) (USD thousands)"
"Estimated current diluted shares: $(Fmt $coverShares) + $(Fmt $quarterDilutiveIncrement) = $(Fmt $estimatedDilutedShares) shares"

# Selected unit economics for Q3 2026.
$averageLoans = [decimal]10996000
$annualizedLoanYieldPct = [decimal]6.32
$averageCoreInterestBearingDeposits = [decimal]9499000
$coreDepositCostPct = [decimal]2.19
$averageBrokeredDeposits = [decimal]420000
$brokeredDepositCostPct = [decimal]4.15
$depositCostSpreadBps = ($brokeredDepositCostPct - $coreDepositCostPct) * [decimal]100
$purchaseAccretionNimBps = [decimal]23

''
'SELECTED Q3 2026 UNIT ECONOMICS'
"Average loans (USD thousands): $(Fmt $averageLoans); annualized yield: $(Fmt $annualizedLoanYieldPct)%"
"Interest-bearing core deposits (USD thousands): $(Fmt $averageCoreInterestBearingDeposits); cost: $(Fmt $coreDepositCostPct)%"
"Brokered deposits (USD thousands): $(Fmt $averageBrokeredDeposits); cost: $(Fmt $brokeredDepositCostPct)%"
"Brokered-minus-core funding cost spread: $(Fmt $depositCostSpreadBps) bps"
"Purchase-accounting accretion contribution to Q3 NIM: $(Fmt $purchaseAccretionNimBps) bps"

# Capital allocation cash outlays.
$allocation = @(
    [pscustomobject]@{ Year='2021'; Buybacks=[decimal]62583; Dividends=[decimal]0 },
    [pscustomobject]@{ Year='2022'; Buybacks=[decimal]61497; Dividends=[decimal]0 },
    [pscustomobject]@{ Year='2023'; Buybacks=[decimal]1521; Dividends=[decimal]11119 },
    [pscustomobject]@{ Year='2024'; Buybacks=[decimal]10137; Dividends=[decimal]16548 },
    [pscustomobject]@{ Year='2025'; Buybacks=[decimal]76561; Dividends=[decimal]18659 },
    [pscustomobject]@{ Year='9M 2026'; Buybacks=[decimal]102662; Dividends=[decimal]22169 }
)
$totalBuybacks = ($allocation | Measure-Object -Property Buybacks -Sum).Sum
$totalDividends = ($allocation | Measure-Object -Property Dividends -Sum).Sum
''
'CAPITAL ALLOCATION CASH OUTLAYS (USD thousands)'
$allocation | Format-Table -AutoSize | Out-String -Width 120
"Total buybacks: $(Fmt ([decimal]$totalBuybacks)); total dividends: $(Fmt ([decimal]$totalDividends))"

# Debt bridge for the owner-cash-flow framework. No debt issuance occurred in
# the periods below; deposits are operating funding and are not valuation debt.
$fy2025DebtIssued = [decimal]0
$fy2025DebtRepaid = [decimal]27400
$ytd2026DebtIssued = [decimal]0
$ytd2026DebtRepaid = [decimal]141106
$ytd2025DebtIssued = [decimal]0
$ytd2025DebtRepaid = [decimal]27400
$ttmNetBorrowing = ($fy2025DebtIssued - $fy2025DebtRepaid) +
    ($ytd2026DebtIssued - $ytd2026DebtRepaid) -
    ($ytd2025DebtIssued - $ytd2025DebtRepaid)
''
'TTM NET BORROWING (USD thousands)'
"(0 - $(Fmt $fy2025DebtRepaid)) + (0 - $(Fmt $ytd2026DebtRepaid)) - (0 - $(Fmt $ytd2025DebtRepaid)) = $(Fmt $ttmNetBorrowing)"
