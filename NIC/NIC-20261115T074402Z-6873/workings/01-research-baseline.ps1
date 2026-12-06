# Nicolet Bankshares research-stage baseline calculations.
# All monetary inputs are $000 unless stated otherwise.

# Required sanity check for decimal arithmetic.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw "Decimal arithmetic sanity check failed." }

$annual = @(
    [pscustomobject]@{ Year=2021; NII=[decimal]157955; NoninterestIncome=[decimal]67364; NetIncome=[decimal]60652; DA=[decimal](5000+3494+2245); DAAccretion=[decimal]13857; NetCapex=[decimal]12791; OtherAssetCashFlow=[decimal]-10531; OtherLiabilityCashFlow=[decimal]1024; SBC=[decimal]7307; Buybacks=[decimal]62583; Dividends=[decimal]0; DebtProceeds=[decimal]103953; DebtRepayments=[decimal]187961 },
    [pscustomobject]@{ Year=2022; NII=[decimal]239961; NoninterestIncome=[decimal]57920; NetIncome=[decimal]94260; DA=[decimal](7600+6616+2883+9016); DAAccretion=[decimal]21930; NetCapex=[decimal]12234; OtherAssetCashFlow=[decimal]73; OtherLiabilityCashFlow=[decimal]-283; SBC=[decimal]7016; Buybacks=[decimal]61497; Dividends=[decimal]0; DebtProceeds=[decimal]0; DebtRepayments=[decimal]20000 },
    [pscustomobject]@{ Year=2023; NII=[decimal]241516; NoninterestIncome=[decimal]35972; NetIncome=[decimal]61516; DA=[decimal](8200+8072+2965+2208); DAAccretion=[decimal]18403; NetCapex=[decimal]18202; OtherAssetCashFlow=[decimal]-5343; OtherLiabilityCashFlow=[decimal]-5236; SBC=[decimal]6438; Buybacks=[decimal]1521; Dividends=[decimal]11119; DebtProceeds=[decimal]0; DebtRepayments=[decimal]59000 },
    [pscustomobject]@{ Year=2024; NII=[decimal]268065; NoninterestIncome=[decimal]82267; NetIncome=[decimal]124059; DA=[decimal](8200+6876+4282); DAAccretion=[decimal]16952; NetCapex=[decimal](16919-399); OtherAssetCashFlow=[decimal]11737; OtherLiabilityCashFlow=[decimal]-6215; SBC=[decimal]6635; Buybacks=[decimal]10137; Dividends=[decimal]16548; DebtProceeds=[decimal]0; DebtRepayments=[decimal]5172 },
    [pscustomobject]@{ Year=2025; NII=[decimal]306473; NoninterestIncome=[decimal]85567; NetIncome=[decimal]150686; DA=[decimal](8100+5740+4336); DAAccretion=[decimal]14988; NetCapex=[decimal](4092-2324); OtherAssetCashFlow=[decimal]-5195; OtherLiabilityCashFlow=[decimal]3038; SBC=[decimal]7340; Buybacks=[decimal]76561; Dividends=[decimal]18659; DebtProceeds=[decimal]0; DebtRepayments=[decimal]27400 }
)

function Add-DerivedFields($row) {
    $revenue = [decimal]$row.NII + [decimal]$row.NoninterestIncome
    # Cash-flow statement signs: an increase in operating assets is negative cash;
    # an increase in operating liabilities is positive cash. Investment is the inverse
    # of their combined cash contribution.
    $wcInvestment = -([decimal]$row.OtherAssetCashFlow + [decimal]$row.OtherLiabilityCashFlow)
    [pscustomobject]@{
        Year = $row.Year
        Revenue = $revenue
        NetIncome = [decimal]$row.NetIncome
        NetMarginPct = [decimal]100 * [decimal]$row.NetIncome / $revenue
        DA = [decimal]$row.DA
        DAPct = [decimal]100 * [decimal]$row.DA / $revenue
        DAAccretion = [decimal]$row.DAAccretion
        DAAccretionPct = [decimal]100 * [decimal]$row.DAAccretion / $revenue
        NetCapex = [decimal]$row.NetCapex
        NetCapexPct = [decimal]100 * [decimal]$row.NetCapex / $revenue
        WorkingCapitalInvestment = $wcInvestment
        WorkingCapitalPct = [decimal]100 * $wcInvestment / $revenue
        SBC = [decimal]$row.SBC
        SBCPct = [decimal]100 * [decimal]$row.SBC / $revenue
    }
}

$history = $annual | ForEach-Object { Add-DerivedFields $_ }

# TTM = FY2025 + nine months ended 9/30/26 - nine months ended 9/30/25.
$fy = [pscustomobject]@{ NII=[decimal]306473; NoninterestIncome=[decimal]85567; NetIncome=[decimal]150686; DAAccretion=[decimal]14988; NetCapex=[decimal](4092-2324); OtherAssetCashFlow=[decimal]-5195; OtherLiabilityCashFlow=[decimal]3038; SBC=[decimal]7340 }
$ytd26 = [pscustomobject]@{ NII=[decimal]393260; NoninterestIncome=[decimal]93773; NetIncome=[decimal]135825; DAAccretion=[decimal]4501; NetCapex=[decimal]10987; OtherAssetCashFlow=[decimal]16608; OtherLiabilityCashFlow=[decimal]3157; SBC=[decimal]12989 }
$ytd25 = [pscustomobject]@{ NII=[decimal]225579; NoninterestIncome=[decimal]62475; NetIncome=[decimal]110362; DAAccretion=[decimal]10981; NetCapex=[decimal]1003; OtherAssetCashFlow=[decimal]-2254; OtherLiabilityCashFlow=[decimal]9829; SBC=[decimal]5278 }

function TTM-Line([string]$name) {
    return [decimal]$fy.$name + [decimal]$ytd26.$name - [decimal]$ytd25.$name
}

$ttmNII = TTM-Line 'NII'
$ttmNoninterest = TTM-Line 'NoninterestIncome'
$ttmRevenue = $ttmNII + $ttmNoninterest
$ttmNetIncome = TTM-Line 'NetIncome'
# The interim cash-flow statement discloses only one net line for depreciation,
# amortization and purchase-accounting accretion.  It is not standalone D&A.
# Keep it as a clearly labelled cash-flow proxy; do not treat it as sourced D&A.
$ttmDAAccretion = TTM-Line 'DAAccretion'
$ttmNetCapex = TTM-Line 'NetCapex'
$ttmOtherAssetCF = TTM-Line 'OtherAssetCashFlow'
$ttmOtherLiabilityCF = TTM-Line 'OtherLiabilityCashFlow'
$ttmWCInvestment = -($ttmOtherAssetCF + $ttmOtherLiabilityCF)
$ttmSBC = TTM-Line 'SBC'
$ttmNetBorrowing = [decimal]0 - [decimal]141106
$ttmOwnerCashProxy = $ttmNetIncome + $ttmDAAccretion - $ttmNetCapex - $ttmWCInvestment + $ttmNetBorrowing

'ANNUAL HISTORY ($000; percentages of revenue)'
$history | Format-Table Year,Revenue,NetIncome,@{L='NetMargin%';E={'{0:N2}' -f $_.NetMarginPct}},DA,@{L='D&A%';E={'{0:N2}' -f $_.DAPct}},DAAccretion,@{L='D&A+Accr%';E={'{0:N2}' -f $_.DAAccretionPct}},NetCapex,@{L='Capex%';E={'{0:N2}' -f $_.NetCapexPct}},WorkingCapitalInvestment,@{L='WCInv%';E={'{0:N2}' -f $_.WorkingCapitalPct}},SBC,@{L='SBC%';E={'{0:N2}' -f $_.SBCPct}} -AutoSize

'TTM BRIDGE ($000)'
[pscustomobject]@{ Line='Net interest income'; FY2025=$fy.NII; YTD2026=$ytd26.NII; YTD2025=$ytd25.NII; TTM=$ttmNII },
[pscustomobject]@{ Line='Noninterest income'; FY2025=$fy.NoninterestIncome; YTD2026=$ytd26.NoninterestIncome; YTD2025=$ytd25.NoninterestIncome; TTM=$ttmNoninterest },
[pscustomobject]@{ Line='Revenue'; FY2025=($fy.NII+$fy.NoninterestIncome); YTD2026=($ytd26.NII+$ytd26.NoninterestIncome); YTD2025=($ytd25.NII+$ytd25.NoninterestIncome); TTM=$ttmRevenue },
[pscustomobject]@{ Line='Net income'; FY2025=$fy.NetIncome; YTD2026=$ytd26.NetIncome; YTD2025=$ytd25.NetIncome; TTM=$ttmNetIncome },
[pscustomobject]@{ Line='Net D&A/accretion CF proxy'; FY2025=$fy.DAAccretion; YTD2026=$ytd26.DAAccretion; YTD2025=$ytd25.DAAccretion; TTM=$ttmDAAccretion },
[pscustomobject]@{ Line='Net capex'; FY2025=$fy.NetCapex; YTD2026=$ytd26.NetCapex; YTD2025=$ytd25.NetCapex; TTM=$ttmNetCapex },
[pscustomobject]@{ Line='WC investment'; FY2025=-($fy.OtherAssetCashFlow+$fy.OtherLiabilityCashFlow); YTD2026=-($ytd26.OtherAssetCashFlow+$ytd26.OtherLiabilityCashFlow); YTD2025=-($ytd25.OtherAssetCashFlow+$ytd25.OtherLiabilityCashFlow); TTM=$ttmWCInvestment },
[pscustomobject]@{ Line='SBC'; FY2025=$fy.SBC; YTD2026=$ytd26.SBC; YTD2025=$ytd25.SBC; TTM=$ttmSBC } |
    Format-Table -AutoSize

"TTM RATIOS"
[pscustomobject]@{
    NetMarginPct = [decimal]100*$ttmNetIncome/$ttmRevenue
    DAAccretionPct = [decimal]100*$ttmDAAccretion/$ttmRevenue
    NetCapexPct = [decimal]100*$ttmNetCapex/$ttmRevenue
    WCInvestmentPct = [decimal]100*$ttmWCInvestment/$ttmRevenue
    SBCPct = [decimal]100*$ttmSBC/$ttmRevenue
} | Format-List

'TTM UNNORMALIZED OWNER-CASH PROXY ($000; not owner cash because standalone TTM D&A is unavailable)'
[pscustomobject]@{
    NetIncome = $ttmNetIncome
    DAAccretionProxy = $ttmDAAccretion
    NetCapex = -$ttmNetCapex
    WorkingCapitalInvestment = -$ttmWCInvestment
    NetBorrowing = $ttmNetBorrowing
    OwnerCashProxy = $ttmOwnerCashProxy
} | Format-List

# TTM volatile/nonrecurring items = FY2025 + 9M2026 - 9M2025.
$ttmMergerExpense = [decimal]1956 + [decimal]52677 - [decimal]0
$ttmAssetGains = [decimal]1163 + [decimal]911 - [decimal]741
$ttmAcquiredUnfundedProvision = [decimal]0 + [decimal]4700 - [decimal]0
$ttmDebtExtinguishmentLoss = [decimal]0 + [decimal]5377 - [decimal]0
'TTM ONE-OFF / VOLATILE ITEMS ($000; pre-tax except where noted)'
[pscustomobject]@{
    MergerExpense=$ttmMergerExpense
    NetAssetGains=$ttmAssetGains
    AcquiredUnfundedCommitmentProvision=$ttmAcquiredUnfundedProvision
    DebtExtinguishmentLoss=$ttmDebtExtinguishmentLoss
} | Format-List

$buybacks = ($annual | Measure-Object Buybacks -Sum).Sum
$dividends = ($annual | Measure-Object Dividends -Sum).Sum
$debtProceeds = ($annual | Measure-Object DebtProceeds -Sum).Sum
$debtRepayments = ($annual | Measure-Object DebtRepayments -Sum).Sum
'FIVE-YEAR CAPITAL ALLOCATION ($000)'
[pscustomobject]@{ Buybacks=$buybacks; Dividends=$dividends; DebtProceeds=$debtProceeds; DebtRepayments=$debtRepayments; NetBorrowing=([decimal]$debtProceeds-[decimal]$debtRepayments) } | Format-List

# Valuation-date diluted share estimate: 10-Q cover shares at 10/29/26 plus
# Q3 diluted awards (diluted weighted average less basic weighted average).
$coverShares = [decimal]20789055
$q3Basic = [decimal]20934161
$q3Diluted = [decimal]21542491
$dilutiveAwards = $q3Diluted - $q3Basic
$valuationShares = $coverShares + $dilutiveAwards
"SHARE COUNT"
[pscustomobject]@{ CoverShares=$coverShares; Q3DilutiveAwards=$dilutiveAwards; ValuationDilutedShares=$valuationShares } | Format-List

# Cash floor judgment: 1.5% of 9/30/26 assets, informed by the 2022 trough
# cash ratio of about 1.8%; restricted cash is not available.
$cash = [decimal]510531
$restrictedCash = [decimal]10000
$assets = [decimal]15064808
$minimumCash = [decimal]0.015 * $assets
$nominalExcessCash = $cash - $restrictedCash - $minimumCash
$cash2022 = [decimal]154723
$assets2022 = [decimal]8763969
$cashRatio2022 = [decimal]100 * $cash2022 / $assets2022
'CASH FLOOR JUDGMENT ($000)'
[pscustomobject]@{ Cash=$cash; RestrictedCash=$restrictedCash; TotalAssets=$assets; Historical2022Cash=$cash2022; Historical2022Assets=$assets2022; Historical2022CashPct=$cashRatio2022; MinimumCashPct=[decimal]1.5; MinimumCash=$minimumCash; NominalExcessUnrestrictedCash=$nominalExcessCash } | Format-List

# Acquisition/tangible-capital and governance diagnostics.
$equity = [decimal]2234240
$goodwillIntangibles = [decimal]959659
$tangibleEquity = $equity - $goodwillIntangibles
$tangibleAssets = $assets - $goodwillIntangibles
$sayFor = [decimal]10078861
$sayAgainst = [decimal]4938131
'ACQUISITION / GOVERNANCE DIAGNOSTICS'
[pscustomobject]@{
    AcquisitionConsideration=[decimal]1031000
    NetAssetsAcquired=[decimal]560000
    GoodwillCreated=[decimal]471000
    GoodwillPctOfConsideration=[decimal]100*[decimal]471000/[decimal]1031000
    TotalGoodwillAndIntangibles=$goodwillIntangibles
    TangibleCommonEquity=$tangibleEquity
    TangibleCommonEquityRatioPct=[decimal]100*$tangibleEquity/$tangibleAssets
    SayOnPayAgainstPctOfForAndAgainst=[decimal]100*$sayAgainst/($sayFor+$sayAgainst)
} | Format-List
