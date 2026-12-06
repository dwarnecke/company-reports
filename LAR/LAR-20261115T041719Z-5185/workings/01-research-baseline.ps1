# Lithium Argentina AG (LAR) research-stage baseline calculations
# All monetary inputs are US$ thousands unless a variable name says otherwise.
# Sources: 2025 Form 20-F, 9M 2026 interim financial statements and MD&A,
# the 2023/2022 recast financial statements, and the 2022/2021 predecessor statements.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Known-value decimal arithmetic test required by the analytical policy.
$known = [decimal]1.25 + [decimal]2.75
if ($known -ne [decimal]4.00) { throw 'Decimal arithmetic test failed' }

# TTM = FY 2025 + 9M 2026 - 9M 2025.
$ttmInputs = [ordered]@{
    Revenue = [ordered]@{ FY2025 = [decimal]0; YTD2026 = [decimal]0; YTD2025 = [decimal]0 }
    NetIncomeAttributableCommon = [ordered]@{ FY2025 = [decimal]-75449; YTD2026 = [decimal]23268; YTD2025 = [decimal]-75711 }
    Depreciation = [ordered]@{ FY2025 = [decimal]489; YTD2026 = [decimal]260; YTD2025 = [decimal]262 }
    PPandECapex = [ordered]@{ FY2025 = [decimal]875; YTD2026 = [decimal]0; YTD2025 = [decimal]273 }
    WorkingCapitalInvestment = [ordered]@{ FY2025 = [decimal]1270; YTD2026 = [decimal]832; YTD2025 = [decimal]4980 }
    ShareBasedCompensation = [ordered]@{ FY2025 = [decimal]15055; YTD2026 = [decimal]13183; YTD2025 = [decimal]11792 }
}

$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]0; NetIncome=[decimal]-38488; DA=[decimal]925; Capex=[decimal]3478; WCInvestment=[decimal]-1894; SBC=[decimal]5393; Exploration=[decimal]35961; GAndA=[decimal]10386; Comparability='Pre-separation predecessor; includes Thacker Pass' }
    [pscustomobject]@{ Year=2022; Revenue=[decimal]0; NetIncome=[decimal]-93568; DA=[decimal]222; Capex=[decimal]353; WCInvestment=[decimal]-4531; SBC=[decimal]2602; Exploration=[decimal]4733; GAndA=[decimal]13339; Comparability='2022 continuing-business D&A/capex/SBC; net income includes discontinued Thacker Pass' }
    [pscustomobject]@{ Year=2023; Revenue=[decimal]0; NetIncome=[decimal]1288369; DA=[decimal]1067; Capex=[decimal]5348; WCInvestment=[decimal]2362; SBC=[decimal]8399; Exploration=[decimal]21214; GAndA=[decimal]21401; Comparability='Net income includes noncash separation gain in discontinued operations' }
    [pscustomobject]@{ Year=2024; Revenue=[decimal]0; NetIncome=[decimal]-15234; DA=[decimal]758; Capex=[decimal]971; WCInvestment=[decimal]-8235; SBC=[decimal]7229; Exploration=[decimal]10078; GAndA=[decimal]14654; Comparability='Post-separation' }
    [pscustomobject]@{ Year=2025; Revenue=[decimal]0; NetIncome=[decimal]-75449; DA=[decimal]489; Capex=[decimal]875; WCInvestment=[decimal]1270; SBC=[decimal]15055; Exploration=[decimal]6689; GAndA=[decimal]15712; Comparability='Post-separation' }
)

# Minera Exar, 100% project basis.
$projectPeriods = @(
    [pscustomobject]@{ Period='FY2023'; Sales=[decimal]34521; CostOfSales=[decimal]27799 }
    [pscustomobject]@{ Period='FY2024'; Sales=[decimal]197685; CostOfSales=[decimal]177980 }
    [pscustomobject]@{ Period='FY2025'; Sales=[decimal]271467; CostOfSales=[decimal]238513 }
    [pscustomobject]@{ Period='9M2025'; Sales=[decimal]179942; CostOfSales=[decimal]174029 }
    [pscustomobject]@{ Period='9M2026'; Sales=[decimal]526797; CostOfSales=[decimal]201716 }
)

# TTM normalization flags; signed income is positive, signed expense is negative.
$ttmOneOffs = [ordered]@{
    TransactionCostsExpense = [ordered]@{ FY2025=[decimal]4030; YTD2026=[decimal]2526; YTD2025=[decimal]3174 }
    FairValueFinancialInstrumentsSignedIncome = [ordered]@{ FY2025=[decimal]-2416; YTD2026=[decimal]5448; YTD2025=[decimal]111 }
    JEMSEReceivableLossExpense = [ordered]@{ FY2025=[decimal]9261; YTD2026=[decimal]0; YTD2025=[decimal]9261 }
    ForeignExchangeSignedIncome = [ordered]@{ FY2025=[decimal]-693; YTD2026=[decimal]119; YTD2025=[decimal]82 }
}

Write-Output "Decimal arithmetic test: $known"
Write-Output "`nTTM baseline (US`$000):"
foreach ($line in $ttmInputs.Keys) {
    $v = $ttmInputs[$line]
    $ttm = $v.FY2025 + $v.YTD2026 - $v.YTD2025
    [pscustomobject]@{ Line=$line; FY2025=$v.FY2025; YTD2026=$v.YTD2026; YTD2025=$v.YTD2025; TTM=$ttm }
}

Write-Output "`nFive-year parent history (US`$000; all revenue-based ratios are not meaningful because reported revenue is zero):"
foreach ($h in $history) {
    $overhead = $h.Exploration + $h.GAndA + $h.SBC
    $sbcOverheadPct = if ($overhead -ne 0) { [decimal]100 * $h.SBC / $overhead } else { [decimal]0 }
    [pscustomobject]@{
        Year=$h.Year; Revenue=$h.Revenue; NetIncome=$h.NetIncome; DA=$h.DA; Capex=$h.Capex
        WCInvestment=$h.WCInvestment; SBC=$h.SBC
        SBCPercentOfExplorationGAndAAndSBC=[math]::Round($sbcOverheadPct,2)
        Comparability=$h.Comparability
    }
}

Write-Output "`nMinera Exar project margins (100% basis):"
foreach ($p in $projectPeriods) {
    $gross = $p.Sales - $p.CostOfSales
    $margin = [decimal]100 * $gross / $p.Sales
    [pscustomobject]@{ Period=$p.Period; Sales=$p.Sales; CostOfSales=$p.CostOfSales; GrossProfit=$gross; GrossMarginPct=[math]::Round($margin,2) }
}

Write-Output "`nTTM normalization flags (US`$000):"
foreach ($line in $ttmOneOffs.Keys) {
    $v = $ttmOneOffs[$line]
    $ttm = $v.FY2025 + $v.YTD2026 - $v.YTD2025
    [pscustomobject]@{ Line=$line; FY2025=$v.FY2025; YTD2026=$v.YTD2026; YTD2025=$v.YTD2025; TTM=$ttm }
}

# Q3 2026 unit economics and capital productivity indicators.
$q3PricePerTonne = [decimal]17580
$q3C1CostPerTonne = [decimal]5801
$q3Sales = [decimal]184375
$q3TonnesShipped = [decimal]10488
$stage1HistoricalCapitalMillions = [decimal]979
$stage1CapacityTonnes = [decimal]40000
$exar9mCFOmillions = [decimal]272.6
$exar9mCapexMillions = [decimal]6.5
$exar9mCapitalizedInterestMillions = [decimal]36.1
$cashSpread = $q3PricePerTonne - $q3C1CostPerTonne
$cashMarginPct = [decimal]100 * $cashSpread / $q3PricePerTonne
$capitalPerAnnualTonne = [decimal]1000000 * $stage1HistoricalCapitalMillions / $stage1CapacityTonnes
$fcfOperations = $exar9mCFOmillions - $exar9mCapexMillions
$fcfAfterCapitalizedInterest = $fcfOperations - $exar9mCapitalizedInterestMillions
Write-Output "`nQ3 2026 unit economics and capital productivity:"
[pscustomobject]@{
    RevenuePerTonneDerivedUSD=[decimal]1000*$q3Sales/$q3TonnesShipped
    ReportedAveragePricePerTonne=$q3PricePerTonne
    C1CashCostPerTonne=$q3C1CostPerTonne
    CashSpreadPerTonne=$cashSpread
    CashOperatingMarginPct=[math]::Round($cashMarginPct,2)
    HistoricalCapitalPerAnnualTonne=$capitalPerAnnualTonne
    NineMonthFCFFromOperationsMillions=$fcfOperations
    NineMonthFCFAfterCapitalizedInterestMillions=$fcfAfterCapitalizedInterest
    NineMonthFCFFromOperationsPctOfHistoricalCapital=[math]::Round([decimal]100*$fcfOperations/$stage1HistoricalCapitalMillions,2)
    NineMonthFCFAfterCapitalizedInterestPctOfHistoricalCapital=[math]::Round([decimal]100*$fcfAfterCapitalizedInterest/$stage1HistoricalCapitalMillions,2)
}

# Valuation-date cash bridge based only on disclosed subsequent events.
$cashSep30 = [decimal]312332
$octNoteRepurchaseCash = [decimal]198400
$octAccruedInterest = [decimal]943
$postQuarterExarReceipt = [decimal]13692
$minimumOperatingCash = [decimal]50000 # Judgment, not a sourced fact.
$proFormaCash = $cashSep30 - $octNoteRepurchaseCash - $octAccruedInterest + $postQuarterExarReceipt
$excessCash = $proFormaCash - $minimumOperatingCash
Write-Output "`nCash and debt bridge (US`$000):"
[pscustomobject]@{
    Sep30Cash=$cashSep30; LessOctRepurchase=$octNoteRepurchaseCash; LessAccruedInterest=$octAccruedInterest
    AddPostQuarterExarReceipt=$postQuarterExarReceipt; ProFormaKnownCash=$proFormaCash
    MinimumOperatingCashJudgment=$minimumOperatingCash; ExcessCashJudgment=$excessCash
    PostRepurchase2021NoteFace=[decimal]58750; GFLDebentureFace=[decimal]180000; TotalCorporateDebtFace=[decimal]238750
}

# Share counts: management's November 10, 2026 current-share table.
$basicSharesMillions = [decimal]164.2
$rsuMillions = [decimal]7.6
$dsuMillions = [decimal]1.1
$dilutedOptionsMillions = [decimal]0.1
$psuMillions = [decimal]0.1
$managementFullyDilutedMillions = $basicSharesMillions + $rsuMillions + $dsuMillions + $dilutedOptionsMillions + $psuMillions
$gflConversionMillions = [decimal]14.4
$remaining2021NoteConversionMillions = ([decimal]58750 / [decimal]1000) * [decimal]52.6019 / [decimal]1000
Write-Output "`nShare-count bridge (millions):"
[pscustomobject]@{
    Basic=$basicSharesMillions; RSUs=$rsuMillions; DSUs=$dsuMillions; DilutedOptions=$dilutedOptionsMillions; PSUs=$psuMillions
    FullyDilutedExcludingConvertibles=$managementFullyDilutedMillions
    GFLConversionIncrement=$gflConversionMillions
    Remaining2021NoteConversionIncrement=$remaining2021NoteConversionMillions
    FullyDilutedIfBothNotesConvert=$managementFullyDilutedMillions+$gflConversionMillions+$remaining2021NoteConversionMillions
}

# Approximate industry share: USGS reports lithium content, while LAR reports LCE.
$lceToLithiumFactor = [decimal]5.323
$cauchari2025LCE = [decimal]34100
$cauchariLithiumContent = $cauchari2025LCE / $lceToLithiumFactor
$world2025Lithium = [decimal]290000
$argentina2025Lithium = [decimal]23000
Write-Output "`nApproximate 2025 production shares (derived by LCE / 5.323):"
[pscustomobject]@{
    CauchariLithiumContentTonnes=$cauchariLithiumContent
    CauchariPctWorld=[math]::Round([decimal]100*$cauchariLithiumContent/$world2025Lithium,2)
    CauchariPctArgentina=[math]::Round([decimal]100*$cauchariLithiumContent/$argentina2025Lithium,2)
    LAREquitySharePctWorld=[math]::Round([decimal]100*$cauchariLithiumContent*[decimal]0.448/$world2025Lithium,2)
    LAROfftakeSharePctWorld=[math]::Round([decimal]100*$cauchariLithiumContent*[decimal]0.49/$world2025Lithium,2)
}

# Acquisition record and 2024 third-party project price signal.
$millennialConsideration = [decimal]359729
$arenaConsideration = [decimal]185805
$ganfengPGCoInvestment = [decimal]70000
$ganfengPGCoStake = [decimal]0.149
Write-Output "`nAcquisition and project price signals (US`$000):"
[pscustomobject]@{
    MillennialAccountingConsideration=$millennialConsideration
    ArenaAccountingConsideration=$arenaConsideration
    CombinedAccountingConsideration=$millennialConsideration+$arenaConsideration
    Ganfeng2024PGCoInvestment=$ganfengPGCoInvestment
    ImpliedPGCoEquityValueAtTransaction=$ganfengPGCoInvestment/$ganfengPGCoStake
}
