# ADNT research-stage baseline calculations
# Units: USD millions except shares and percentages.
# Sources entered below:
#   Adient FY2025 Form 10-K (filed 2025-11-18)
#   Adient Q3 FY2026 Form 10-Q (filed 2026-08-05)
#   Adient FY2023 Form 10-K (filed 2023-11-17)
#   Adient FY2026 preliminary unaudited results, Exhibit 99.1 (furnished 2026-11-04)

$ErrorActionPreference = 'Stop'

# Required arithmetic sanity check.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic sanity check failed.' }
Write-Output "Sanity check: 2 + 3 = $known"

function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { return $null }
    return [decimal]100 * $numerator / $denominator
}

function FmtPct([decimal]$value) {
    return ('{0:N3}%' -f $value)
}

# Required filed TTM bridge: FY2025 + nine months FY2026 - nine months FY2025.
$fy25 = [ordered]@{
    Revenue = [decimal]14535
    NetIncomeAttributable = [decimal]-281
    Depreciation = [decimal]279
    Amortization = [decimal]46
    Capex = [decimal]245
    ReceivablesCashChange = [decimal]31
    InventoryCashChange = [decimal]75
    PayablesAccruedCashChange = [decimal]-69
    SBC = [decimal]32
    GrossProfit = [decimal]961
    AdjustedEBITDA = [decimal]881
}

$ytd26 = [ordered]@{
    Revenue = [decimal]11438
    NetIncomeAttributable = [decimal]30
    Depreciation = [decimal]211
    Amortization = [decimal]35
    Capex = [decimal]205
    ReceivablesCashChange = [decimal]-55
    InventoryCashChange = [decimal]-41
    PayablesAccruedCashChange = [decimal]60
    SBC = [decimal]26
    GrossProfit = [decimal]709
    AdjustedEBITDA = [decimal]655
}

$ytd25 = [ordered]@{
    Revenue = [decimal]10847
    NetIncomeAttributable = [decimal]-299
    Depreciation = [decimal]207
    Amortization = [decimal]35
    Capex = [decimal]166
    ReceivablesCashChange = [decimal]80
    InventoryCashChange = [decimal]44
    PayablesAccruedCashChange = [decimal]-134
    SBC = [decimal]20
    GrossProfit = [decimal]714
    AdjustedEBITDA = [decimal]655
}

# New debt less principal repayments. Financing fees, repurchases and NCI
# distributions are excluded from this definition.
$fy25NetBorrowing = [decimal]1 + [decimal]795 - [decimal]803
$ytd26NetBorrowing = [decimal]153 - [decimal]155 - [decimal]7
$ytd25NetBorrowing = [decimal]795 - [decimal]1 - [decimal]801

function TradeWCInvestment($period) {
    # Cash-flow statement signs show cash sources as positive. Investment is the inverse.
    return -([decimal]$period.ReceivablesCashChange +
             [decimal]$period.InventoryCashChange +
             [decimal]$period.PayablesAccruedCashChange)
}

$ttm = [ordered]@{}
foreach ($line in @('Revenue','NetIncomeAttributable','Depreciation','Amortization','Capex','SBC','GrossProfit','AdjustedEBITDA')) {
    $ttm[$line] = [decimal]$fy25[$line] + [decimal]$ytd26[$line] - [decimal]$ytd25[$line]
}
$ttm['DandA'] = $ttm.Depreciation + $ttm.Amortization
$fy25TradeWC = TradeWCInvestment $fy25
$ytd26TradeWC = TradeWCInvestment $ytd26
$ytd25TradeWC = TradeWCInvestment $ytd25
$ttm['TradeWCInvestment'] = $fy25TradeWC + $ytd26TradeWC - $ytd25TradeWC
$ttm['NetBorrowing'] = $fy25NetBorrowing + $ytd26NetBorrowing - $ytd25NetBorrowing
$ttm['MechanicalOwnerCashBeforeNormalizationAndOtherReinvestment'] =
    $ttm.NetIncomeAttributable + $ttm.DandA - $ttm.Capex -
    $ttm.TradeWCInvestment + $ttm.NetBorrowing

Write-Output ''
Write-Output 'Filed TTM bridge through June 30, 2026'
Write-Output ('{0,-28} {1,12} {2,12} {3,12} {4,12}' -f 'Line','FY2025','9M FY2026','9M FY2025','TTM')
Write-Output ('{0,-28} {1,12:N0} {2,12:N0} {3,12:N0} {4,12:N0}' -f 'Revenue',$fy25.Revenue,$ytd26.Revenue,$ytd25.Revenue,$ttm.Revenue)
Write-Output ('{0,-28} {1,12:N0} {2,12:N0} {3,12:N0} {4,12:N0}' -f 'Net income attributable',$fy25.NetIncomeAttributable,$ytd26.NetIncomeAttributable,$ytd25.NetIncomeAttributable,$ttm.NetIncomeAttributable)
Write-Output ('{0,-28} {1,12:N0} {2,12:N0} {3,12:N0} {4,12:N0}' -f 'D&A',($fy25.Depreciation+$fy25.Amortization),($ytd26.Depreciation+$ytd26.Amortization),($ytd25.Depreciation+$ytd25.Amortization),$ttm.DandA)
Write-Output ('{0,-28} {1,12:N0} {2,12:N0} {3,12:N0} {4,12:N0}' -f 'Capex',$fy25.Capex,$ytd26.Capex,$ytd25.Capex,$ttm.Capex)
Write-Output ('{0,-28} {1,12:N0} {2,12:N0} {3,12:N0} {4,12:N0}' -f 'Trade WC investment',$fy25TradeWC,$ytd26TradeWC,$ytd25TradeWC,$ttm.TradeWCInvestment)
Write-Output ('{0,-28} {1,12:N0} {2,12:N0} {3,12:N0} {4,12:N0}' -f 'SBC',$fy25.SBC,$ytd26.SBC,$ytd25.SBC,$ttm.SBC)
Write-Output ('{0,-28} {1,12:N0} {2,12:N0} {3,12:N0} {4,12:N0}' -f 'Net borrowing',$fy25NetBorrowing,$ytd26NetBorrowing,$ytd25NetBorrowing,$ttm.NetBorrowing)
Write-Output ('Mechanical owner cash before NI normalization and other identified reinvestment: {0:N0}' -f
    $ttm.MechanicalOwnerCashBeforeNormalizationAndOtherReinvestment)

# Five filed fiscal years. Trade working-capital investment is the inverse of the
# cash-flow-statement changes in receivables + inventory + AP/accruals.
$history = @(
    [pscustomobject]@{ Year=2021; Revenue=[decimal]13680; GrossProfit=[decimal]826; NetIncome=[decimal]1108; AdjustedEBITDA=[decimal]917; DandA=[decimal]330; Capex=[decimal]260; TradeWCInvestment=[decimal]168; SBC=[decimal]36 },
    [pscustomobject]@{ Year=2022; Revenue=[decimal]14121; GrossProfit=[decimal]807; NetIncome=[decimal]-120; AdjustedEBITDA=[decimal]675; DandA=[decimal]350; Capex=[decimal]227; TradeWCInvestment=[decimal]96; SBC=[decimal]29 },
    [pscustomobject]@{ Year=2023; Revenue=[decimal]15395; GrossProfit=[decimal]1033; NetIncome=[decimal]205; AdjustedEBITDA=[decimal]938; DandA=[decimal]340; Capex=[decimal]252; TradeWCInvestment=[decimal]-176; SBC=[decimal]34 },
    [pscustomobject]@{ Year=2024; Revenue=[decimal]14688; GrossProfit=[decimal]928; NetIncome=[decimal]18; AdjustedEBITDA=[decimal]880; DandA=[decimal]332; Capex=[decimal]266; TradeWCInvestment=[decimal]-195; SBC=[decimal]31 },
    [pscustomobject]@{ Year=2025; Revenue=[decimal]14535; GrossProfit=[decimal]961; NetIncome=[decimal]-281; AdjustedEBITDA=[decimal]881; DandA=[decimal]325; Capex=[decimal]245; TradeWCInvestment=[decimal]-37; SBC=[decimal]32 }
)

Write-Output ''
Write-Output 'Five-year filed history ratios'
Write-Output ('{0,6} {1,12} {2,10} {3,10} {4,12} {5,10} {6,10} {7,12} {8,10}' -f 'Year','Revenue','Gross %','Net %','Adj EBITDA %','D&A %','Capex %','Trade WC %','SBC %')
foreach ($h in $history) {
    Write-Output ('{0,6} {1,12:N0} {2,10} {3,10} {4,12} {5,10} {6,10} {7,12} {8,10}' -f
        $h.Year,$h.Revenue,
        (FmtPct (Pct $h.GrossProfit $h.Revenue)),
        (FmtPct (Pct $h.NetIncome $h.Revenue)),
        (FmtPct (Pct $h.AdjustedEBITDA $h.Revenue)),
        (FmtPct (Pct $h.DandA $h.Revenue)),
        (FmtPct (Pct $h.Capex $h.Revenue)),
        (FmtPct (Pct $h.TradeWCInvestment $h.Revenue)),
        (FmtPct (Pct $h.SBC $h.Revenue)))
}
Write-Output ('{0,6} {1,12:N0} {2,10} {3,10} {4,12} {5,10} {6,10} {7,12} {8,10}' -f
    'TTM',$ttm.Revenue,
    (FmtPct (Pct $ttm.GrossProfit $ttm.Revenue)),
    (FmtPct (Pct $ttm.NetIncomeAttributable $ttm.Revenue)),
    (FmtPct (Pct $ttm.AdjustedEBITDA $ttm.Revenue)),
    (FmtPct (Pct $ttm.DandA $ttm.Revenue)),
    (FmtPct (Pct $ttm.Capex $ttm.Revenue)),
    (FmtPct (Pct $ttm.TradeWCInvestment $ttm.Revenue)),
    (FmtPct (Pct $ttm.SBC $ttm.Revenue)))

$segments = @(
    [pscustomobject]@{ Name='Americas'; Revenue=[decimal](6856+5454-5070); EBITDA=[decimal](402+314-291) },
    [pscustomobject]@{ Name='EMEA'; Revenue=[decimal](4773+3688-3628); EBITDA=[decimal](124+93-93) },
    [pscustomobject]@{ Name='Asia'; Revenue=[decimal](2983+2363-2200); EBITDA=[decimal](440+314-334) },
    [pscustomobject]@{ Name='Corporate/eliminations'; Revenue=[decimal](-77-67+51); EBITDA=[decimal](-85-66+63) }
)

Write-Output ''
Write-Output 'Filed TTM segment bridge through June 30, 2026'
Write-Output ('{0,-24} {1,12} {2,12} {3,12}' -f 'Segment','Revenue','Adj EBITDA','Margin')
foreach ($s in $segments) {
    $margin = if ($s.Revenue -gt 0) { FmtPct (Pct $s.EBITDA $s.Revenue) } else { 'n/m' }
    Write-Output ('{0,-24} {1,12:N0} {2,12:N0} {3,12}' -f $s.Name,$s.Revenue,$s.EBITDA,$margin)
}
Write-Output ('{0,-24} {1,12:N0} {2,12:N0} {3,12}' -f 'Consolidated',$ttm.Revenue,$ttm.AdjustedEBITDA,(FmtPct (Pct $ttm.AdjustedEBITDA $ttm.Revenue)))

# Latest furnished unaudited FY2026 context and simple unit economics.
$fy26Prelim = [ordered]@{
    Revenue=[decimal]15168
    GrossProfit=[decimal]958
    AdjustedEBITDA=[decimal]884
    Depreciation=[decimal]286
    Amortization=[decimal]47
    Capex=[decimal]311
    Cash=[decimal]886
    TotalDebt=[decimal]2352
    PPENet=[decimal]1401
    PriorPPENet=[decimal]1409
    SharesOutstanding=[decimal]74.8
    Q4DilutiveAwards=[decimal]1.3
}
$minimumCashJudgment = [decimal]600
$excessCashJudgment = $fy26Prelim.Cash - $minimumCashJudgment
$spotDilutedShares = $fy26Prelim.SharesOutstanding + $fy26Prelim.Q4DilutiveAwards
$averagePPE = ($fy26Prelim.PPENet + $fy26Prelim.PriorPPENet) / [decimal]2

# Positive values below are expenses/losses; negative values are gains/benefits.
# Purchase-accounting amortization is presented because management identifies it,
# but it overlaps the D&A add-back and must not be counted twice in owner cash flow.
$oneOffFy25 = [ordered]@{
    RestructuringAndImpairment=[decimal]392
    PurchaseAccountingAmortization=[decimal]47
    RestructuringRelated=[decimal]11
    DisposalGainLoss=[decimal]-4
    OtherGainLoss=[decimal]9
    PensionMarkAndSettlement=[decimal]7
    DebtFinancingCharges=[decimal]2
}
$oneOffYtd26 = [ordered]@{
    RestructuringAndImpairment=[decimal]34
    PurchaseAccountingAmortization=[decimal]35
    RestructuringRelated=[decimal]21
    DisposalGainLoss=[decimal]0
    OtherGainLoss=[decimal]-3
    PensionMarkAndSettlement=[decimal]2
    DebtFinancingCharges=[decimal]0
}
$oneOffYtd25 = [ordered]@{
    RestructuringAndImpairment=[decimal]381
    PurchaseAccountingAmortization=[decimal]35
    RestructuringRelated=[decimal]13
    DisposalGainLoss=[decimal]-4
    OtherGainLoss=[decimal]8
    PensionMarkAndSettlement=[decimal]0
    DebtFinancingCharges=[decimal]2
}

Write-Output ''
Write-Output 'Filed TTM identified one-offs (expense/loss positive; gain/benefit negative)'
Write-Output ('{0,-38} {1,12} {2,12} {3,12} {4,12}' -f 'Line','FY2025','9M FY2026','9M FY2025','TTM')
foreach ($line in $oneOffFy25.Keys) {
    $ttmOneOff = [decimal]$oneOffFy25[$line] + [decimal]$oneOffYtd26[$line] - [decimal]$oneOffYtd25[$line]
    Write-Output ('{0,-38} {1,12:N0} {2,12:N0} {3,12:N0} {4,12:N0}' -f
        $line,$oneOffFy25[$line],$oneOffYtd26[$line],$oneOffYtd25[$line],$ttmOneOff)
}

Write-Output ''
Write-Output 'Latest preliminary FY2026 context (unaudited; not the filed TTM baseline)'
Write-Output ('Revenue: {0:N0}; gross margin: {1}; adjusted EBITDA margin: {2}; D&A/revenue: {3}; capex/revenue: {4}' -f
    $fy26Prelim.Revenue,
    (FmtPct (Pct $fy26Prelim.GrossProfit $fy26Prelim.Revenue)),
    (FmtPct (Pct $fy26Prelim.AdjustedEBITDA $fy26Prelim.Revenue)),
    (FmtPct (Pct ($fy26Prelim.Depreciation+$fy26Prelim.Amortization) $fy26Prelim.Revenue)),
    (FmtPct (Pct $fy26Prelim.Capex $fy26Prelim.Revenue)))
Write-Output ('Per $100 sales: gross profit ${0:N2}; adjusted EBITDA ${1:N2}; capex ${2:N2}' -f
    (Pct $fy26Prelim.GrossProfit $fy26Prelim.Revenue),
    (Pct $fy26Prelim.AdjustedEBITDA $fy26Prelim.Revenue),
    (Pct $fy26Prelim.Capex $fy26Prelim.Revenue))
Write-Output ('Sales / average net PP&E: {0:N2}x (not a full contract ROIC)' -f ($fy26Prelim.Revenue/$averagePPE))
Write-Output ('Net debt (company definition): {0:N0}' -f ($fy26Prelim.TotalDebt-$fy26Prelim.Cash))
Write-Output ('Minimum operating cash judgment: {0:N0}; excess cash judgment: {1:N0}' -f $minimumCashJudgment,$excessCashJudgment)
Write-Output ('Spot diluted share estimate: {0:N1} = {1:N1} period-end shares + {2:N1} Q4 dilutive awards' -f $spotDilutedShares,$fy26Prelim.SharesOutstanding,$fy26Prelim.Q4DilutiveAwards)
