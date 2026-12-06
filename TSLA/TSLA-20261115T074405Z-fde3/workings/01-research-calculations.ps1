# Tesla research-stage calculations. Monetary inputs are USD millions unless stated.
# Sources: Tesla 2025 Form 10-K and Tesla Q3 2026 Form 10-Q.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Decimal-arithmetic smoke test required by the analytical policy.
$smoke = [decimal]1 / [decimal]4
if ($smoke -ne [decimal]0.25) { throw "Decimal arithmetic smoke test failed: $smoke" }
Write-Output "Decimal smoke test: 1 / 4 = $smoke"

# Fiscal-year history from the 2025 Form 10-K, supplemented for 2021-2022 by the 2023 Form 10-K.
$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]53823; GrossProfit=[decimal]13606; OperatingIncome=[decimal]6523; NetIncomeCommon=[decimal]5519; DA=[decimal]2911; Capex=[decimal]6482; WCInvestment=[decimal]-667; SBC=[decimal]2121 }
    [pscustomobject]@{ Year=2022; Revenue=[decimal]81462; GrossProfit=[decimal]20853; OperatingIncome=[decimal]13656; NetIncomeCommon=[decimal]12556; DA=[decimal]3747; Capex=[decimal]7158; WCInvestment=[decimal]3712; SBC=[decimal]1560 }
    [pscustomobject]@{ Year=2023; Revenue=[decimal]96773; GrossProfit=[decimal]17660; OperatingIncome=[decimal]8891; NetIncomeCommon=[decimal]14997; DA=[decimal]4667; Capex=[decimal]8899; WCInvestment=[decimal]2248; SBC=[decimal]1812 }
    [pscustomobject]@{ Year=2024; Revenue=[decimal]97690; GrossProfit=[decimal]17450; OperatingIncome=[decimal]7076; NetIncomeCommon=[decimal]7091; DA=[decimal]5368; Capex=[decimal]11342; WCInvestment=[decimal]-81; SBC=[decimal]1999 }
    [pscustomobject]@{ Year=2025; Revenue=[decimal]94827; GrossProfit=[decimal]17094; OperatingIncome=[decimal]4355; NetIncomeCommon=[decimal]3794; DA=[decimal]6148; Capex=[decimal]8527; WCInvestment=[decimal]-642; SBC=[decimal]2825 }
)

Write-Output "`nFive-year history and ratios"
$history | ForEach-Object {
    [pscustomobject]@{
        Year = $_.Year
        Revenue = $_.Revenue
        GrossMarginPct = [math]::Round([decimal]100 * $_.GrossProfit / $_.Revenue, 2)
        OperatingMarginPct = [math]::Round([decimal]100 * $_.OperatingIncome / $_.Revenue, 2)
        NetMarginPct = [math]::Round([decimal]100 * $_.NetIncomeCommon / $_.Revenue, 2)
        DAPctRevenue = [math]::Round([decimal]100 * $_.DA / $_.Revenue, 2)
        CapexPctRevenue = [math]::Round([decimal]100 * $_.Capex / $_.Revenue, 2)
        WCInvestmentPctRevenue = [math]::Round([decimal]100 * $_.WCInvestment / $_.Revenue, 2)
        SBCPctRevenue = [math]::Round([decimal]100 * $_.SBC / $_.Revenue, 2)
    }
} | Format-Table -AutoSize

Write-Output "`nFive-year cumulative reinvestment"
[pscustomobject]@{
    CapitalExpenditures=($history | Measure-Object -Property Capex -Sum).Sum
    DAAndImpairment=($history | Measure-Object -Property DA -Sum).Sum
    StockBasedCompensation=($history | Measure-Object -Property SBC -Sum).Sum
    NetCapitalInvestment=(($history | Measure-Object -Property Capex -Sum).Sum - ($history | Measure-Object -Property DA -Sum).Sum)
} | Format-List

# TTM = fiscal 2025 + nine months 2026 - nine months 2025.
$ttmLines = @(
    [pscustomobject]@{ Line='Revenue'; FY2025=[decimal]94827; YTD2026=[decimal]78669; YTD2025=[decimal]69926 }
    [pscustomobject]@{ Line='Net income attributable to common'; FY2025=[decimal]3794; YTD2026=[decimal]2378; YTD2025=[decimal]2954 }
    [pscustomobject]@{ Line='D&A and impairment'; FY2025=[decimal]6148; YTD2026=[decimal]5061; YTD2025=[decimal]4505 }
    [pscustomobject]@{ Line='Capital expenditures'; FY2025=[decimal]8527; YTD2026=[decimal]13014; YTD2025=[decimal]6134 }
    [pscustomobject]@{ Line='Working-capital investment'; FY2025=[decimal]-642; YTD2026=[decimal]-4368; YTD2025=[decimal]-856 }
    [pscustomobject]@{ Line='Stock-based compensation'; FY2025=[decimal]2825; YTD2026=[decimal]3346; YTD2025=[decimal]1871 }
)

Write-Output "`nTrailing-twelve-month bridge"
$ttmResults = $ttmLines | ForEach-Object {
    [pscustomobject]@{
        Line=$_.Line
        FY2025=$_.FY2025
        YTD2026=$_.YTD2026
        YTD2025=$_.YTD2025
        TTM=$_.FY2025 + $_.YTD2026 - $_.YTD2025
    }
}
$ttmResults | Format-Table -AutoSize

# Working-capital investment is the negative of the filing's cash-flow contribution.
$wc2025Contribution = -[decimal]261 - [decimal]630 - [decimal]25 - [decimal]3181 + [decimal]4376 + [decimal]363
$wc2026YtdContribution = -[decimal]188 - [decimal]1976 + [decimal]300 - [decimal]2846 + [decimal]7332 + [decimal]1746
$wc2025YtdContribution = -[decimal]306 - [decimal]416 + [decimal]54 - [decimal]2280 + [decimal]2979 + [decimal]825
Write-Output "`nWorking-capital cross-check (cash contribution; investment is its negative)"
[pscustomobject]@{ Period='FY2025'; Contribution=$wc2025Contribution; Investment=-$wc2025Contribution },
[pscustomobject]@{ Period='9M2026'; Contribution=$wc2026YtdContribution; Investment=-$wc2026YtdContribution },
[pscustomobject]@{ Period='9M2025'; Contribution=$wc2025YtdContribution; Investment=-$wc2025YtdContribution } | Format-Table -AutoSize

# Net borrowing = debt issued less debt repaid. Leases are excluded because the filing groups them separately.
$fy2025NetBorrowing = [decimal]5586 - [decimal]5546
$ytd2026NetBorrowing = [decimal]5834 - [decimal]4954
$ytd2025NetBorrowing = [decimal]4232 - [decimal]4798
$ttmNetBorrowing = $fy2025NetBorrowing + $ytd2026NetBorrowing - $ytd2025NetBorrowing
$ttmRevenue = ($ttmResults | Where-Object Line -eq 'Revenue').TTM
$ttmNetIncome = ($ttmResults | Where-Object Line -eq 'Net income attributable to common').TTM
$ttmDA = ($ttmResults | Where-Object Line -eq 'D&A and impairment').TTM
$ttmCapex = ($ttmResults | Where-Object Line -eq 'Capital expenditures').TTM
$ttmWCInvestment = ($ttmResults | Where-Object Line -eq 'Working-capital investment').TTM
$ttmOwnerCashFlowBeforeNormalization = $ttmNetIncome + $ttmDA - $ttmCapex - $ttmWCInvestment + $ttmNetBorrowing
Write-Output "`nOwner-cash-flow bridge before one-off normalization and other identified reinvestment"
[pscustomobject]@{
    NetIncomeCommon=$ttmNetIncome
    PlusDA=$ttmDA
    LessCapex=$ttmCapex
    LessWCInvestment=$ttmWCInvestment
    PlusNetBorrowing=$ttmNetBorrowing
    OwnerCashFlow=$ttmOwnerCashFlowBeforeNormalization
} | Format-List

# TTM unusual-item arithmetic. These are identification aids, not automatic
# normalization adjustments; tax effects and recurrence must be assessed separately.
$ttmRestructuring = [decimal]494 + [decimal]0 - [decimal]332
$ttmFxLoss = [decimal]452 + [decimal]901 - [decimal]160
$ttmDigitalAssetLoss = [decimal]68 + [decimal]46 - ([decimal]-239)
$q3TariffNetBenefit = [decimal]526 + [decimal]260 - [decimal]339
Write-Output "`nIdentified TTM unusual or volatile items (USD millions)"
@(
    [pscustomobject]@{ Item='Restructuring and other expense'; Amount=$ttmRestructuring; Treatment='candidate normalization item' }
    [pscustomobject]@{ Item='Unrealized foreign-exchange loss'; Amount=$ttmFxLoss; Treatment='volatile; not assumed non-recurring' }
    [pscustomobject]@{ Item='Digital-asset fair-value loss'; Amount=$ttmDigitalAssetLoss; Treatment='volatile; non-operating' }
    [pscustomobject]@{ Item='Q3 2026 tariff refund net pretax benefit'; Amount=$q3TariffNetBenefit; Treatment='one-time benefit disclosed by management' }
    [pscustomobject]@{ Item='Nine-month SpaceX investment fair-value gain'; Amount=[decimal]863; Treatment='non-operating' }
    [pscustomobject]@{ Item='California deferred-tax valuation-allowance benefit'; Amount=[decimal]274; Treatment='tax one-off' }
    [pscustomobject]@{ Item='Nine-month CEO award SBC'; Amount=[decimal]802; Treatment='keep in net income; SBC is not added back' }
) | Format-Table -AutoSize

Write-Output "`nNine-month 2026 year-over-year changes"
[pscustomobject]@{
    RevenueGrowthPct=[math]::Round([decimal]100 * ([decimal]78669 / [decimal]69926 - [decimal]1), 2)
    OperatingIncomeGrowthPct=[math]::Round([decimal]100 * ([decimal]2057 / [decimal]2946 - [decimal]1), 2)
} | Format-List

# Point-in-time diluted share estimate, millions.
$coverShares = [decimal]3952.757946
$unearned2025CeoAward = [decimal]423.743904
$otherPotentialDilution = [decimal]17.000
$dilutedShares = $coverShares - $unearned2025CeoAward + $otherPotentialDilution
Write-Output "`nPoint-in-time diluted share estimate (millions)"
[pscustomobject]@{
    CoverShares=$coverShares
    LessUnearned2025CeoAward=$unearned2025CeoAward
    PlusOtherPotentialDilution=$otherPotentialDilution
    EstimatedDilutedShares=$dilutedShares
} | Format-List

# Excess cash and debt, September 30, 2026.
$cashAndShortInvestments = [decimal]45447
$minimumOperatingCash = [decimal]15000
$excessCash = $cashAndShortInvestments - $minimumOperatingCash
$restrictedCashExcluded = [decimal]1153
$debtPrincipal = [decimal]9284
$financeLeaseLiabilities = [decimal]256
Write-Output "`nBalance-sheet bridge (USD millions)"
[pscustomobject]@{
    CashAndShortTermInvestments=$cashAndShortInvestments
    MinimumOperatingCashJudgment=$minimumOperatingCash
    ExcessCash=$excessCash
    RestrictedCashExcluded=$restrictedCashExcluded
    DebtPrincipal=$debtPrincipal
    FinanceLeaseLiabilities=$financeLeaseLiabilities
    ExcessCashLessDebtAndLeases=$excessCash - $debtPrincipal - $financeLeaseLiabilities
} | Format-List

# Approximate unit economics. Vehicle figures use deliveries as the denominator; energy uses storage deployments.
$unitEconomics = @(
    [pscustomobject]@{ Period='FY2024 auto sales'; Revenue=[decimal]72480; Cost=[decimal]61870; Units=[decimal]1789226; UnitLabel='vehicle' }
    [pscustomobject]@{ Period='FY2025 auto sales'; Revenue=[decimal]65821; Cost=[decimal]56267; Units=[decimal]1636129; UnitLabel='vehicle' }
    [pscustomobject]@{ Period='9M2026 auto sales'; Revenue=[decimal]55573; Cost=[decimal]46052; Units=[decimal]1324681; UnitLabel='vehicle' }
)
Write-Output "`nApproximate automotive-sales unit economics (USD per delivery)"
$unitEconomics | ForEach-Object {
    [pscustomobject]@{
        Period=$_.Period
        RevenuePerDelivery=[math]::Round([decimal]1000000 * $_.Revenue / $_.Units, 0)
        CostPerDelivery=[math]::Round([decimal]1000000 * $_.Cost / $_.Units, 0)
        GrossProfitPerDelivery=[math]::Round([decimal]1000000 * ($_.Revenue-$_.Cost) / $_.Units, 0)
        GrossMarginPct=[math]::Round([decimal]100 * ($_.Revenue-$_.Cost) / $_.Revenue, 2)
    }
} | Format-Table -AutoSize

$energyEconomics = @(
    [pscustomobject]@{ Period='FY2025 energy'; Revenue=[decimal]12771; GrossProfit=[decimal]3802; GWh=[decimal]46.7 }
    [pscustomobject]@{ Period='9M2026 energy'; Revenue=[decimal]8428; GrossProfit=[decimal]2546; GWh=[decimal]36.0 }
)
Write-Output "`nApproximate energy unit economics (USD per kWh deployed)"
$energyEconomics | ForEach-Object {
    [pscustomobject]@{
        Period=$_.Period
        RevenuePerKWh=[math]::Round($_.Revenue / $_.GWh, 2)
        GrossProfitPerKWh=[math]::Round($_.GrossProfit / $_.GWh, 2)
        GrossMarginPct=[math]::Round([decimal]100 * $_.GrossProfit / $_.Revenue, 2)
    }
} | Format-Table -AutoSize

# Additional filing-based cross-checks used in the research narrative.
Write-Output "`nAdditional cross-checks"
[pscustomobject]@{
    TtmPurePpeDepreciation=[decimal]5030 + [decimal]4290 - [decimal]3650
    SpaceXShareOf9m2026EnergyRevenuePct=[math]::Round([decimal]100 * [decimal]626 / [decimal]8428, 2)
    SpaceX9m2026GrossMarginPct=[math]::Round([decimal]100 * ([decimal]626 - [decimal]478) / [decimal]626, 2)
    Byd2025GrossMarginPct=[math]::Round([decimal]100 * [decimal]142659797 / [decimal]803964958, 2)
    Byd2025NetMarginPct=[math]::Round([decimal]100 * [decimal]32619022 / [decimal]803964958, 2)
    Volkswagen2025GrossMarginPct=[math]::Round([decimal]100 * [decimal]51243 / [decimal]321913, 2)
    Volkswagen2025OperatingMarginPct=[math]::Round([decimal]100 * [decimal]8900 / [decimal]321913, 2)
} | Format-List

# Segment reconciliation: Tesla reports gross profit, not segment operating income.
Write-Output "`nSegment reconciliation (USD millions)"
@(
    [pscustomobject]@{ Line='Automotive'; Revenue2025=[decimal]82056; Revenue2024=[decimal]87604; Profit2025=[decimal]13292; Profit2024=[decimal]14810 }
    [pscustomobject]@{ Line='Energy generation and storage'; Revenue2025=[decimal]12771; Revenue2024=[decimal]10086; Profit2025=[decimal]3802; Profit2024=[decimal]2640 }
    [pscustomobject]@{ Line='Unallocated operating expenses'; Revenue2025=$null; Revenue2024=$null; Profit2025=[decimal]-12739; Profit2024=[decimal]-10374 }
    [pscustomobject]@{ Line='Consolidated operating income'; Revenue2025=[decimal]94827; Revenue2024=[decimal]97690; Profit2025=[decimal]4355; Profit2024=[decimal]7076 }
) | Format-Table -AutoSize
