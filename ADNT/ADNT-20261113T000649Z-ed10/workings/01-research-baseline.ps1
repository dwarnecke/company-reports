$ErrorActionPreference = 'Stop'

# Adient research-stage baseline calculations. Currency inputs are USD millions,
# except share counts (millions) and per-share amounts. Positive working-capital
# investment is a use of cash; a negative value is a release/source of cash.

# Sanity check that decimal arithmetic is behaving as expected.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic sanity check failed.' }

function Pct([decimal]$numerator, [decimal]$denominator) {
    if ($denominator -eq 0) { return [decimal]0 }
    return [math]::Round(($numerator / $denominator) * 100, 2)
}

$history = @(
    [pscustomobject]@{ FY=2021; Revenue=[decimal]13680; GrossProfit=[decimal]826; ReportedEBIT=[decimal]1726; AdjustedEBITDA=[decimal]917; NetIncomeCommon=[decimal]1108; Depreciation=[decimal]285; Amortization=[decimal]45; Capex=[decimal]260; SBC=[decimal]36; ARCash=[decimal]483; InventoryCash=[decimal]-263; OtherAssetCash=[decimal]82; APCash=[decimal]-388; TaxCash=[decimal]-5 },
    [pscustomobject]@{ FY=2022; Revenue=[decimal]14121; GrossProfit=[decimal]807; ReportedEBIT=[decimal]259; AdjustedEBITDA=[decimal]675; NetIncomeCommon=[decimal]-120; Depreciation=[decimal]298; Amortization=[decimal]52; Capex=[decimal]227; SBC=[decimal]29; ARCash=[decimal]-576; InventoryCash=[decimal]-62; OtherAssetCash=[decimal]32; APCash=[decimal]542; TaxCash=[decimal]12 },
    [pscustomobject]@{ FY=2023; Revenue=[decimal]15395; GrossProfit=[decimal]1033; ReportedEBIT=[decimal]523; AdjustedEBITDA=[decimal]938; NetIncomeCommon=[decimal]205; Depreciation=[decimal]290; Amortization=[decimal]50; Capex=[decimal]252; SBC=[decimal]34; ARCash=[decimal]16; InventoryCash=[decimal]126; OtherAssetCash=[decimal]-26; APCash=[decimal]34; TaxCash=[decimal]29 },
    [pscustomobject]@{ FY=2024; Revenue=[decimal]14688; GrossProfit=[decimal]928; ReportedEBIT=[decimal]343; AdjustedEBITDA=[decimal]880; NetIncomeCommon=[decimal]18; Depreciation=[decimal]285; Amortization=[decimal]47; Capex=[decimal]266; SBC=[decimal]31; ARCash=[decimal]12; InventoryCash=[decimal]93; OtherAssetCash=[decimal]-57; APCash=[decimal]90; TaxCash=[decimal]-63 },
    [pscustomobject]@{ FY=2025; Revenue=[decimal]14535; GrossProfit=[decimal]961; ReportedEBIT=[decimal]115; AdjustedEBITDA=[decimal]881; NetIncomeCommon=[decimal]-281; Depreciation=[decimal]279; Amortization=[decimal]46; Capex=[decimal]245; SBC=[decimal]32; ARCash=[decimal]31; InventoryCash=[decimal]75; OtherAssetCash=[decimal]-121; APCash=[decimal]-69; TaxCash=[decimal]39 }
)

Write-Output 'DECIMAL TEST'
Write-Output "2 + 3 = $known"
Write-Output ''
Write-Output 'FIVE-YEAR HISTORY AND RATIOS'
$historyResults = foreach ($h in $history) {
    $da = $h.Depreciation + $h.Amortization
    $wcCashEffect = $h.ARCash + $h.InventoryCash + $h.OtherAssetCash + $h.APCash + $h.TaxCash
    $wcInvestment = -$wcCashEffect
    [pscustomobject]@{
        FY = $h.FY
        Revenue = $h.Revenue
        GrossMarginPct = Pct $h.GrossProfit $h.Revenue
        ReportedEBITMarginPct = Pct $h.ReportedEBIT $h.Revenue
        AdjustedEBITDAMarginPct = Pct $h.AdjustedEBITDA $h.Revenue
        NetMarginPct = Pct $h.NetIncomeCommon $h.Revenue
        DA = $da
        DARatioPct = Pct $da $h.Revenue
        Capex = $h.Capex
        CapexRatioPct = Pct $h.Capex $h.Revenue
        WCCashEffect = $wcCashEffect
        WCInvestment = $wcInvestment
        WCInvestmentRatioPct = Pct $wcInvestment $h.Revenue
        SBC = $h.SBC
        SBCRatioPct = Pct $h.SBC $h.Revenue
    }
}
$historyResults | Format-Table -AutoSize | Out-String -Width 240 | Write-Output
Write-Output 'FIVE-YEAR REINVESTMENT AND SBC RATIOS'
$historyResults | Select-Object FY,DA,DARatioPct,Capex,CapexRatioPct,WCCashEffect,WCInvestment,WCInvestmentRatioPct,SBC,SBCRatioPct |
    Format-Table -AutoSize | Out-String -Width 220 | Write-Output

# Filing-based TTM: FY2025 + nine months ended June 30, 2026 - nine months ended June 30, 2025.
$fy = [ordered]@{ Revenue=[decimal]14535; NetIncomeCommon=[decimal]-281; Depreciation=[decimal]279; Amortization=[decimal]46; Capex=[decimal]245 }
$cytd = [ordered]@{ Revenue=[decimal]11438; NetIncomeCommon=[decimal]30; Depreciation=[decimal]211; Amortization=[decimal]35; Capex=[decimal]205 }
$pytd = [ordered]@{ Revenue=[decimal]10847; NetIncomeCommon=[decimal]-299; Depreciation=[decimal]207; Amortization=[decimal]35; Capex=[decimal]166 }

$fyWCCash = [decimal]31 + [decimal]75 - [decimal]121 - [decimal]69 + [decimal]39
$cytdWCCash = [decimal]-55 - [decimal]41 + [decimal]37 + [decimal]60 + [decimal]9
$pytdWCCash = [decimal]80 + [decimal]44 - [decimal]137 - [decimal]134 + [decimal]5
$fyWCInvestment = -$fyWCCash
$cytdWCInvestment = -$cytdWCCash
$pytdWCInvestment = -$pytdWCCash

$ttm = [ordered]@{
    Revenue = $fy.Revenue + $cytd.Revenue - $pytd.Revenue
    NetIncomeCommon = $fy.NetIncomeCommon + $cytd.NetIncomeCommon - $pytd.NetIncomeCommon
    DA = ($fy.Depreciation + $fy.Amortization) + ($cytd.Depreciation + $cytd.Amortization) - ($pytd.Depreciation + $pytd.Amortization)
    Capex = $fy.Capex + $cytd.Capex - $pytd.Capex
    WCInvestment = $fyWCInvestment + $cytdWCInvestment - $pytdWCInvestment
}

Write-Output 'TTM BRIDGE'
[pscustomobject]@{ Line='Revenue'; FY2025=$fy.Revenue; Current9M=$cytd.Revenue; Prior9M=$pytd.Revenue; TTM=$ttm.Revenue },
[pscustomobject]@{ Line='Net income attributable to Adient'; FY2025=$fy.NetIncomeCommon; Current9M=$cytd.NetIncomeCommon; Prior9M=$pytd.NetIncomeCommon; TTM=$ttm.NetIncomeCommon },
[pscustomobject]@{ Line='D&A'; FY2025=($fy.Depreciation+$fy.Amortization); Current9M=($cytd.Depreciation+$cytd.Amortization); Prior9M=($pytd.Depreciation+$pytd.Amortization); TTM=$ttm.DA },
[pscustomobject]@{ Line='Capital expenditures'; FY2025=$fy.Capex; Current9M=$cytd.Capex; Prior9M=$pytd.Capex; TTM=$ttm.Capex },
[pscustomobject]@{ Line='Working-capital investment'; FY2025=$fyWCInvestment; Current9M=$cytdWCInvestment; Prior9M=$pytdWCInvestment; TTM=$ttm.WCInvestment } |
    Format-Table -AutoSize | Out-String -Width 180 | Write-Output

Write-Output 'WORKING-CAPITAL COMPONENT CHECKS'
[pscustomobject]@{ Period='FY2025'; CashEffect=$fyWCCash; Investment=$fyWCInvestment },
[pscustomobject]@{ Period='9M FY2026'; CashEffect=$cytdWCCash; Investment=$cytdWCInvestment },
[pscustomobject]@{ Period='9M FY2025'; CashEffect=$pytdWCCash; Investment=$pytdWCInvestment } |
    Format-Table -AutoSize | Out-String -Width 120 | Write-Output

Write-Output 'TTM ONE-OFF CHECK'
$ttmRestructuringImpairment = [decimal]392 + [decimal]34 - [decimal]381
$ttmRestructuringRelated = [decimal]11 + [decimal]21 - [decimal]13
$ttmDisposalGain = [decimal]4 + [decimal]0 - [decimal]4
# Positive denotes expense; current-period net other benefit is entered as -3.
$ttmOtherExpense = [decimal]9 + [decimal]-3 - [decimal]8
[pscustomobject]@{
    RestructuringAndImpairmentExpense = $ttmRestructuringImpairment
    RestructuringRelatedExpense = $ttmRestructuringRelated
    DisposalGain = $ttmDisposalGain
    OtherExpense = $ttmOtherExpense
} | Format-List | Out-String | Write-Output

Write-Output 'UNIT ECONOMICS AND BALANCE-SHEET CHECKS'
$minimumOperatingCash = [decimal]700
$sep2026Cash = [decimal]886
$actualShares = [decimal]74.8
$incrementalAwards = [decimal]1.3
$estimatedDilutedShares = $actualShares + $incrementalAwards
$fy2025AdjustedEBIT = [decimal]881 - [decimal]279 - [decimal]32
$fy2025ClosingCapital = [decimal]2397 - [decimal]958 + [decimal]2063 + [decimal]95
[pscustomobject]@{
    FY2025GrossProfitPer100Sales = Pct ([decimal]961) ([decimal]14535)
    FY2025AdjustedEBITDAPer100Sales = Pct ([decimal]881) ([decimal]14535)
    FY2025CapexPer100Sales = Pct ([decimal]245) ([decimal]14535)
    FY2025DAPer100Sales = Pct ([decimal]325) ([decimal]14535)
    FY2025SBCPer100Sales = Pct ([decimal]32) ([decimal]14535)
    FY2025AdjustedEBIT = $fy2025AdjustedEBIT
    FY2025ClosingInvestedCapital = $fy2025ClosingCapital
    FY2025AdjustedPreTaxReturnOnClosingCapitalPct = Pct $fy2025AdjustedEBIT $fy2025ClosingCapital
    Sep2026Cash = $sep2026Cash
    MinimumOperatingCashJudgment = $minimumOperatingCash
    CandidateExcessCashUpperBound = $sep2026Cash - $minimumOperatingCash
    ActualSep2026Shares = $actualShares
    IncrementalDilutiveAwards = $incrementalAwards
    EstimatedDilutedShares = $estimatedDilutedShares
} | Format-List | Out-String | Write-Output

Write-Output 'FURNISHED FY2026 FRESHNESS CHECK (UNAUDITED)'
$fy2026Revenue = [decimal]15168
[pscustomobject]@{
    Revenue = $fy2026Revenue
    GrossProfit = [decimal]958
    GrossMarginPct = Pct ([decimal]958) $fy2026Revenue
    AdjustedEBITDA = [decimal]884
    AdjustedEBITDAMarginPct = Pct ([decimal]884) $fy2026Revenue
    DA = [decimal]286 + [decimal]47
    DARatioPct = Pct ([decimal]333) $fy2026Revenue
    Capex = [decimal]311
    CapexRatioPct = Pct ([decimal]311) $fy2026Revenue
    SBC = [decimal]34
    SBCRatioPct = Pct ([decimal]34) $fy2026Revenue
    OperatingCashFlow = [decimal]533
    FreeCashFlow = [decimal]222
    FreeCashFlowRatioPct = Pct ([decimal]222) $fy2026Revenue
    NetIncomeCommon = [decimal]-17
} | Format-List | Out-String | Write-Output

Write-Output 'LATEST TWO-YEAR SEGMENTS'
[pscustomobject]@{ Segment='Americas'; RevenueFY2025=[decimal]6856; RevenueFY2024=[decimal]6763; AdjustedEBITDAFY2025=[decimal]402; AdjustedEBITDAFY2024=[decimal]375 },
[pscustomobject]@{ Segment='EMEA'; RevenueFY2025=[decimal]4773; RevenueFY2024=[decimal]5029; AdjustedEBITDAFY2025=[decimal]124; AdjustedEBITDAFY2024=[decimal]155 },
[pscustomobject]@{ Segment='Asia Pacific'; RevenueFY2025=[decimal]2983; RevenueFY2024=[decimal]2989; AdjustedEBITDAFY2025=[decimal]440; AdjustedEBITDAFY2024=[decimal]439 },
[pscustomobject]@{ Segment='Corporate and eliminations'; RevenueFY2025=[decimal]-77; RevenueFY2024=[decimal]-93; AdjustedEBITDAFY2025=[decimal]-85; AdjustedEBITDAFY2024=[decimal]-89 },
[pscustomobject]@{ Segment='Consolidated'; RevenueFY2025=[decimal]14535; RevenueFY2024=[decimal]14688; AdjustedEBITDAFY2025=[decimal]881; AdjustedEBITDAFY2024=[decimal]880 } |
    Format-Table -AutoSize | Out-String -Width 180 | Write-Output
