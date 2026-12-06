# Micron Technology (MU) research-stage calculations
# Dollar inputs are USD millions except per-share/share-count data.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Known-value test required by the analytical policy.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw "Decimal arithmetic test failed" }
Write-Output "Known decimal test: 2 + 3 = $known"

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { return [decimal]0 }
    return [math]::Round(($Numerator / $Denominator) * [decimal]100, 2)
}

# Fiscal-year history. Working-capital investment is positive when cash is consumed:
# -(change in receivables + change in inventory + change in AP/accruals + change in other current liabilities).
$history = @(
    [pscustomobject]@{ FY=2021; Revenue=[decimal]27705; GrossProfit=[decimal]10423; OperatingIncome=[decimal]6283; NetIncome=[decimal]5861; DA=[decimal]6214; Capex=[decimal]10030; WCInvestment=[decimal]440;  SBCExpense=[decimal]395  },
    [pscustomobject]@{ FY=2022; Revenue=[decimal]30758; GrossProfit=[decimal]13898; OperatingIncome=[decimal]9702; NetIncome=[decimal]8687; DA=[decimal]7116; Capex=[decimal]12067; WCInvestment=[decimal]1255; SBCExpense=[decimal]496  },
    [pscustomobject]@{ FY=2023; Revenue=[decimal]15540; GrossProfit=[decimal]-1416; OperatingIncome=[decimal]-5745; NetIncome=[decimal]-5833; DA=[decimal]7756; Capex=[decimal]7676; WCInvestment=[decimal]2911; SBCExpense=[decimal]557  },
    [pscustomobject]@{ FY=2024; Revenue=[decimal]25111; GrossProfit=[decimal]5613; OperatingIncome=[decimal]1304; NetIncome=[decimal]778; DA=[decimal]7780; Capex=[decimal]8386; WCInvestment=[decimal]1165; SBCExpense=[decimal]821  },
    [pscustomobject]@{ FY=2025; Revenue=[decimal]37378; GrossProfit=[decimal]14873; OperatingIncome=[decimal]9770; NetIncome=[decimal]8539; DA=[decimal]8352; Capex=[decimal]15857; WCInvestment=[decimal]666; SBCExpense=[decimal]975  },
    [pscustomobject]@{ FY=2026; Revenue=[decimal]133188; GrossProfit=[decimal]107504; OperatingIncome=[decimal]99340; NetIncome=[decimal]84969; DA=[decimal]9503; Capex=[decimal]30712; WCInvestment=[decimal]15375; SBCExpense=[decimal]1282 }
)

Write-Output "`nFiscal history and ratios (%)"
$history | ForEach-Object {
    [pscustomobject]@{
        FY                = $_.FY
        Revenue           = $_.Revenue
        GrossMarginPct    = Pct $_.GrossProfit $_.Revenue
        OperatingMarginPct= Pct $_.OperatingIncome $_.Revenue
        NetMarginPct      = Pct $_.NetIncome $_.Revenue
        CapexPctRevenue   = Pct $_.Capex $_.Revenue
        DAPctRevenue      = Pct $_.DA $_.Revenue
        WCPctRevenue      = Pct $_.WCInvestment $_.Revenue
        SBCPctRevenue     = Pct $_.SBCExpense $_.Revenue
    }
} | Format-Table -AutoSize | Out-String | Write-Output

Write-Output "FY2026 economics per dollar of revenue"
$fy2026 = $history | Where-Object FY -eq 2026
[pscustomobject]@{
    GrossProfitPerRevenueDollar     = [math]::Round($fy2026.GrossProfit / $fy2026.Revenue, 4)
    OperatingIncomePerRevenueDollar = [math]::Round($fy2026.OperatingIncome / $fy2026.Revenue, 4)
    NetIncomePerRevenueDollar        = [math]::Round($fy2026.NetIncome / $fy2026.Revenue, 4)
    GrossCapexPerRevenueDollar       = [math]::Round($fy2026.Capex / $fy2026.Revenue, 4)
    WCInvestmentPerRevenueDollar     = [math]::Round($fy2026.WCInvestment / $fy2026.Revenue, 4)
    DAPerRevenueDollar               = [math]::Round($fy2026.DA / $fy2026.Revenue, 4)
    SBCExpensePerRevenueDollar       = [math]::Round($fy2026.SBCExpense / $fy2026.Revenue, 4)
} | Format-List | Out-String | Write-Output

# Formulaic TTM ending May 28, 2026: FY2025 + 9M FY2026 - 9M FY2025.
$ttmInputs = [ordered]@{
    Revenue      = @([decimal]37378, [decimal]78959, [decimal]26063)
    NetIncome    = @([decimal]8539,  [decimal]47268, [decimal]5338)
    DA           = @([decimal]8352,  [decimal]6862,  [decimal]6203)
    Capex        = @([decimal]15857, [decimal]19602, [decimal]10199)
    WCInvestment = @([decimal]666,   [decimal]14697, [decimal]618)
}

Write-Output "Formulaic TTM bridge: FY2025 + 9M FY2026 - 9M FY2025"
$ttmInputs.GetEnumerator() | ForEach-Object {
    $result = $_.Value[0] + $_.Value[1] - $_.Value[2]
    [pscustomobject]@{
        Line=$_.Key
        FY2025=$_.Value[0]
        NineMFY2026=$_.Value[1]
        NineMFY2025=$_.Value[2]
        TTMTo20260528=$result
    }
} | Format-Table -AutoSize | Out-String | Write-Output

# Check the working-capital source components used above.
$wcChecks = @(
    [pscustomobject]@{ Period='FY2025'; Receivables=[decimal]-1776; Inventory=[decimal]520; APAccrued=[decimal]862; OtherCurrentLiabilities=[decimal]-272 },
    [pscustomobject]@{ Period='9M FY2026'; Receivables=[decimal]-19953; Inventory=[decimal]-212; APAccrued=[decimal]3329; OtherCurrentLiabilities=[decimal]2139 },
    [pscustomobject]@{ Period='9M FY2025'; Receivables=[decimal]-123; Inventory=[decimal]148; APAccrued=[decimal]38; OtherCurrentLiabilities=[decimal]-681 },
    [pscustomobject]@{ Period='FY2026'; Receivables=[decimal]-25206; Inventory=[decimal]-2017; APAccrued=[decimal]8707; OtherCurrentLiabilities=[decimal]3141 }
)
Write-Output "Working-capital investment checks"
$wcChecks | ForEach-Object {
    $cashFlowEffect = $_.Receivables + $_.Inventory + $_.APAccrued + $_.OtherCurrentLiabilities
    [pscustomobject]@{Period=$_.Period; CashFlowEffect=$cashFlowEffect; WCInvestment=-$cashFlowEffect}
} | Format-Table -AutoSize | Out-String | Write-Output

# Audited FY2026 is the later, valuation-date baseline.
$auditedBaseline = [pscustomobject]@{
    Revenue=[decimal]133188; NetIncome=[decimal]84969; DA=[decimal]9503;
    GrossCapex=[decimal]30712; WCInvestment=[decimal]15375;
    DebtIssued=[decimal]0; DebtRepaid=[decimal]10043
}
$auditedBaseline | Format-List | Out-String | Write-Output

# Owner-cash bridge inputs under the supplied policy. SBC is already expensed in net income.
$ttmNetBorrowing = ([decimal]4430-[decimal]4619) + ([decimal]0-[decimal]9380) - ([decimal]4430-[decimal]3604)
$ttmOwnerCash = [decimal]50469 + [decimal]9011 - [decimal]25260 - [decimal]14745 + $ttmNetBorrowing
$fy2026NetBorrowing = $auditedBaseline.DebtIssued - $auditedBaseline.DebtRepaid
$fy2026OwnerCash = $auditedBaseline.NetIncome + $auditedBaseline.DA - $auditedBaseline.GrossCapex - $auditedBaseline.WCInvestment + $fy2026NetBorrowing
Write-Output "Owner-cash bridge (gross capex; no SBC add-back; no customer-deposit financing)"
[pscustomobject]@{ Period='TTM to 2026-05-28'; NetBorrowing=$ttmNetBorrowing; OwnerCash=$ttmOwnerCash },
[pscustomobject]@{ Period='FY2026 audited'; NetBorrowing=$fy2026NetBorrowing; OwnerCash=$fy2026OwnerCash } |
    Format-Table -AutoSize | Out-String | Write-Output

# Segment economics under the current four-business-unit presentation.
$segments = @(
    [pscustomobject]@{ Segment='CMBU'; Revenue=[decimal]43085; OperatingIncome=[decimal]31225 },
    [pscustomobject]@{ Segment='CDBU'; Revenue=[decimal]37592; OperatingIncome=[decimal]29539 },
    [pscustomobject]@{ Segment='MCBU'; Revenue=[decimal]36601; OperatingIncome=[decimal]29208 },
    [pscustomobject]@{ Segment='AEBU'; Revenue=[decimal]15886; OperatingIncome=[decimal]11217 }
)
Write-Output "FY2026 segment economics"
$segments | ForEach-Object {
    [pscustomobject]@{Segment=$_.Segment; Revenue=$_.Revenue; OperatingIncome=$_.OperatingIncome; OperatingMarginPct=Pct $_.OperatingIncome $_.Revenue}
} | Format-Table -AutoSize | Out-String | Write-Output

# Capital allocation history from the cash-flow statements.
$capitalAllocation = @(
    [pscustomobject]@{ FY=2021; Capex=[decimal]10030; DebtIssued=[decimal]1188; DebtRepaid=[decimal]1520; Buybacks=[decimal]1200; Dividends=[decimal]0 },
    [pscustomobject]@{ FY=2022; Capex=[decimal]12067; DebtIssued=[decimal]2000; DebtRepaid=[decimal]2032; Buybacks=[decimal]2432; Dividends=[decimal]461 },
    [pscustomobject]@{ FY=2023; Capex=[decimal]7676; DebtIssued=[decimal]6716; DebtRepaid=[decimal]761; Buybacks=[decimal]425; Dividends=[decimal]504 },
    [pscustomobject]@{ FY=2024; Capex=[decimal]8386; DebtIssued=[decimal]999; DebtRepaid=[decimal]1897; Buybacks=[decimal]300; Dividends=[decimal]513 },
    [pscustomobject]@{ FY=2025; Capex=[decimal]15857; DebtIssued=[decimal]4430; DebtRepaid=[decimal]4619; Buybacks=[decimal]0; Dividends=[decimal]522 },
    [pscustomobject]@{ FY=2026; Capex=[decimal]30712; DebtIssued=[decimal]0; DebtRepaid=[decimal]10043; Buybacks=[decimal]650; Dividends=[decimal]610 }
)
Write-Output "Capital allocation history"
$capitalAllocation | Format-Table -AutoSize | Out-String | Write-Output

# A reproducible operating-capital proxy, because Micron does not disclose per-bit capital.
# Net operating capital = net PP&E + receivables + inventory + other current assets
#                         - accounts payable/accruals - other current liabilities.
$operatingCapital = @(
    [pscustomobject]@{ FY=2023; NetPPE=[decimal]37928; AR=[decimal]2443; Inventory=[decimal]8387; OtherCurrentAssets=[decimal]820; APAccrued=[decimal]3958; OtherCurrentLiabilities=[decimal]529; OperatingIncome=[decimal]-5745 },
    [pscustomobject]@{ FY=2024; NetPPE=[decimal]39749; AR=[decimal]6615; Inventory=[decimal]8875; OtherCurrentAssets=[decimal]776; APAccrued=[decimal]7299; OtherCurrentLiabilities=[decimal]1518; OperatingIncome=[decimal]1304 },
    [pscustomobject]@{ FY=2025; NetPPE=[decimal]46590; AR=[decimal]9265; Inventory=[decimal]8355; OtherCurrentAssets=[decimal]914; APAccrued=[decimal]9649; OtherCurrentLiabilities=[decimal]1245; OperatingIncome=[decimal]9770 },
    [pscustomobject]@{ FY=2026; NetPPE=[decimal]63310; AR=[decimal]36197; Inventory=[decimal]10372; OtherCurrentAssets=[decimal]1067; APAccrued=[decimal]22605; OtherCurrentLiabilities=[decimal]4386; OperatingIncome=[decimal]99340 }
)
$capitalByYear = @{}
$operatingCapital | ForEach-Object {
    $capitalByYear[$_.FY] = $_.NetPPE + $_.AR + $_.Inventory + $_.OtherCurrentAssets - $_.APAccrued - $_.OtherCurrentLiabilities
}
Write-Output "Pre-tax operating return on average net operating capital (proxy, not company-reported)"
2024..2026 | ForEach-Object {
    $current = $operatingCapital | Where-Object FY -eq $_
    $averageCapital = ($capitalByYear[$_-1] + $capitalByYear[$_]) / [decimal]2
    [pscustomobject]@{ FY=$_; BeginningCapital=$capitalByYear[$_-1]; EndingCapital=$capitalByYear[$_]; AverageCapital=$averageCapital; OperatingIncome=$current.OperatingIncome; PretaxReturnPct=Pct $current.OperatingIncome $averageCapital }
} | Format-Table -AutoSize | Out-String | Write-Output

# Balance-sheet and share-count inputs.
$cash=[decimal]38364
$shortInvestments=[decimal]5070
$longInvestments=[decimal]30019
$customerDeposits=[decimal]12895
$incomeTaxesPayable=[decimal]9820
$minimumOperatingLiquidity=[decimal]10000 # judgment, not a sourced fact
$totalLiquidity=$cash+$shortInvestments+$longInvestments
$excessLiquidity=$totalLiquidity-$customerDeposits-$incomeTaxesPayable-$minimumOperatingLiquidity
$foreignCash=[decimal]5120
$foreignCashStressExcess=$excessLiquidity-$foreignCash

$coverShares=[decimal]1131.423212
$valuationShares=[decimal]1150 # current FQ1-2027 company guidance, approximately
$incrementalDilution=$valuationShares-$coverShares

Write-Output "Liquidity and shares"
[pscustomobject]@{
    CashAndMarketableInvestments=$totalLiquidity
    LessCustomerDeposits=$customerDeposits
    LessIncomeTaxesPayable=$incomeTaxesPayable
    LessMinimumOperatingLiquidity=$minimumOperatingLiquidity
    ExcessLiquidity=$excessLiquidity
    ForeignCashStressExcess=$foreignCashStressExcess
    CoverSharesMillions=$coverShares
    IncrementalDilutionMillions=$incrementalDilution
    ValuationSharesMillions=$valuationShares
} | Format-List | Out-String | Write-Output

$debt=[decimal]5179 # carrying value: notes payable 2,792 + finance leases 2,387
$netExcessAfterDebt=$excessLiquidity-$debt
Write-Output "Debt carrying value = $debt; excess liquidity less debt = $netExcessAfterDebt"
