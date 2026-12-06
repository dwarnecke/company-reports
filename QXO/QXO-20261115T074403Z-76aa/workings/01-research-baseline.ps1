# QXO research-stage baseline calculations
# All dollar inputs are USD millions unless otherwise stated.
# Sources: QXO 2025 Form 10-K; QXO 2026 Q3 Form 10-Q; Beacon 2024 and 2022 Forms 10-K.

$ErrorActionPreference = 'Stop'

function Pct([decimal]$Numerator, [decimal]$Denominator) {
    if ($Denominator -eq 0) { return $null }
    return [math]::Round([double](($Numerator / $Denominator) * 100), 2)
}

function Sum-Decimal([decimal[]]$Values) {
    [decimal]$Total = 0
    foreach ($Value in $Values) { $Total += $Value }
    return $Total
}

Write-Output ('Known decimal test: 2 + 3 = ' + ([decimal]2 + [decimal]3))

# TTM = FY2025 + nine months 2026 - nine months 2025.
$ttmInputs = @(
    [pscustomobject]@{ Line='Revenue'; FY2025=[decimal]6842.2; YTD2026=[decimal]9871; YTD2025=[decimal]4648 }
    [pscustomobject]@{ Line='Net income (loss)'; FY2025=[decimal]-279.4; YTD2026=[decimal]-405; YTD2025=[decimal]-189 }
    [pscustomobject]@{ Line='D&A'; FY2025=[decimal]423.1; YTD2026=[decimal]733; YTD2025=[decimal]265 }
    [pscustomobject]@{ Line='Capex'; FY2025=[decimal]78.2; YTD2026=[decimal]111; YTD2025=[decimal]50 }
    [pscustomobject]@{ Line='Working-capital investment'; FY2025=[decimal]124.4; YTD2026=[decimal]601; YTD2025=[decimal]269 }
    [pscustomobject]@{ Line='SBC expense'; FY2025=[decimal]144.5; YTD2026=[decimal]147; YTD2025=[decimal]116 }
)
$ttm = foreach ($Row in $ttmInputs) {
    [pscustomobject]@{
        Line=$Row.Line
        FY2025=$Row.FY2025
        YTD2026=$Row.YTD2026
        YTD2025=$Row.YTD2025
        TTM=($Row.FY2025 + $Row.YTD2026 - $Row.YTD2025)
    }
}
Write-Output "`nTTM bridge"
$ttm | Format-Table -AutoSize | Out-String | Write-Output

# Working-capital investment is the negative of the cash-flow-statement changes
# in operating assets and liabilities. Positive output means cash was invested.
$wc2025Changes = [decimal[]]@(159.8,287.8,-186.8,-11.0,19.9,-326.4,-67.7)
$wc2026YtdChanges = [decimal[]]@(-503,-317,-151,17,-29,473,-91)
$wc2025YtdChanges = [decimal[]]@(-229,162,-257,-78,13,177,-57)
$wcCheck = [pscustomobject]@{
    FY2025CashChange=(Sum-Decimal $wc2025Changes)
    FY2025Investment=-(Sum-Decimal $wc2025Changes)
    YTD2026CashChange=(Sum-Decimal $wc2026YtdChanges)
    YTD2026Investment=-(Sum-Decimal $wc2026YtdChanges)
    YTD2025CashChange=(Sum-Decimal $wc2025YtdChanges)
    YTD2025Investment=-(Sum-Decimal $wc2025YtdChanges)
    TTMInvestment=(-(Sum-Decimal $wc2025Changes)) + (-(Sum-Decimal $wc2026YtdChanges)) - (-(Sum-Decimal $wc2025YtdChanges))
}
Write-Output "Working-capital cross-check"
$wcCheck | Format-List | Out-String | Write-Output

# TTM non-recurring items. SBC is intentionally not included here because the
# owner-cash policy treats it as compensation expense and does not add it back.
$oneOffs = @(
    [pscustomobject]@{ Item='Restructuring'; FY2025=[decimal]59.6; YTD2026=[decimal]33; YTD2025=[decimal]43 }
    [pscustomobject]@{ Item='Transaction costs'; FY2025=[decimal]83.7; YTD2026=[decimal]111; YTD2025=[decimal]80 }
    [pscustomobject]@{ Item='Transformation costs'; FY2025=[decimal]44.9; YTD2026=[decimal]64; YTD2025=[decimal]35 }
    [pscustomobject]@{ Item='Inventory fair-value step-up'; FY2025=[decimal]131.7; YTD2026=[decimal]17; YTD2025=[decimal]131 }
    [pscustomobject]@{ Item='Debt extinguishment'; FY2025=[decimal]49.7; YTD2026=[decimal]0; YTD2025=[decimal]46 }
)
$oneOffTtm = foreach ($Row in $oneOffs) {
    [pscustomobject]@{ Item=$Row.Item; FY2025=$Row.FY2025; YTD2026=$Row.YTD2026; YTD2025=$Row.YTD2025; TTM=($Row.FY2025+$Row.YTD2026-$Row.YTD2025) }
}
Write-Output "TTM identified one-offs"
$oneOffTtm | Format-Table -AutoSize | Out-String | Write-Output

# Reported owner-cash bridge, before normalization. Acquisition cash outlays are
# identified reinvestment; net borrowing includes revolvers, term loans, notes,
# equipment financing and finance leases, but excludes debt issuance costs.
$netBorrowFY2025 = [decimal]841.9 - [decimal]842.0 + [decimal]2250 - [decimal]1400 + [decimal]2250 - [decimal]30.3
$netBorrowYTD2026 = [decimal]26 - [decimal]26 + [decimal]2993 + [decimal]3000 - [decimal]41
$netBorrowYTD2025 = [decimal]720 - [decimal]677 + [decimal]2250 - [decimal]1400 + [decimal]2250 - [decimal]18
$netBorrowTTM = $netBorrowFY2025 + $netBorrowYTD2026 - $netBorrowYTD2025
$acquisitionTTM = [decimal]10556.5 + [decimal]10933 - [decimal]10557
$commonNetIncomeFY2025 = [decimal]-279.4 - [decimal]90.0 - [decimal]18.9
$commonNetIncomeYTD2026 = [decimal]-555
$commonNetIncomeYTD2025 = [decimal]-267
$commonNetIncomeTTM = $commonNetIncomeFY2025 + $commonNetIncomeYTD2026 - $commonNetIncomeYTD2025
$reportedOwnerCash = $commonNetIncomeTTM + [decimal]891.1 - [decimal]139.2 - [decimal]456.4 - $acquisitionTTM + $netBorrowTTM
$ownerBridge = [pscustomobject]@{
    TTMConsolidatedNetIncome=[decimal]-495.4
    TTMPreferredDividends=([decimal]90.0 + [decimal]18.9 + [decimal]150 - [decimal]78)
    TTMNetIncomeAttributableToCommon=$commonNetIncomeTTM
    PlusDA=[decimal]891.1
    LessCapex=[decimal]139.2
    LessWorkingCapital=[decimal]456.4
    LessAcquisitionReinvestment=$acquisitionTTM
    PlusNetBorrowing=$netBorrowTTM
    ReportedOwnerCash=$reportedOwnerCash
}
Write-Output "Reported owner-cash bridge (not normalized)"
$ownerBridge | Format-List | Out-String | Write-Output

# Balance sheet and shares.
$cash = [decimal]528
$minimumOperatingCash = [decimal]300
$excessCash = $cash - $minimumOperatingCash
$coverCommon = [decimal]1039.958653
$preFundedWarrants = [decimal]42.0
$potentialDilution = [decimal]635.2
$grossFullyDiluted = $coverCommon + $preFundedWarrants + $potentialDilution
$capital = [pscustomobject]@{
    Cash=$cash
    MinimumOperatingCashJudgment=$minimumOperatingCash
    ExcessCash=$excessCash
    RestrictedCashExcluded=[decimal]26
    GrossDebtPrincipal=[decimal]9100
    NetDebtCarrying=[decimal]8978
    CoverCommonShares=$coverCommon
    PreFundedWarrants=$preFundedWarrants
    OtherPotentialDilution=$potentialDilution
    GrossFullyDilutedShares=$grossFullyDiluted
}
Write-Output "Capital and share baseline"
$capital | Format-List | Out-String | Write-Output

# Legal issuer history. Working-capital investment is negative of the reported
# operating-asset/liability cash changes, excluding income-tax balances.
$legalHistory = @(
    [pscustomobject]@{ Year='2021'; Revenue=[decimal]41.701380; GrossProfit=[decimal]17.208058; OperatingIncome=[decimal]-0.230986; NetIncome=[decimal]-0.134434; DA=[decimal]0.877304; Capex=[decimal]0.114761; WCInvestment=[decimal]0.909194; SBC=[decimal]0.441310 }
    [pscustomobject]@{ Year='2022'; Revenue=[decimal]44.985276; GrossProfit=[decimal]17.960736; OperatingIncome=[decimal]-0.385379; NetIncome=[decimal]-0.282219; DA=[decimal]1.119399; Capex=[decimal]0.038742; WCInvestment=[decimal]-0.409245; SBC=[decimal]0.180260 }
    [pscustomobject]@{ Year='2023'; Revenue=[decimal]54.517; GrossProfit=[decimal]21.614; OperatingIncome=[decimal]-1.311; NetIncome=[decimal]-1.070; DA=[decimal]1.001; Capex=[decimal]0.121; WCInvestment=[decimal]-0.709; SBC=[decimal]0.041 }
    [pscustomobject]@{ Year='2024'; Revenue=[decimal]56.873; GrossProfit=[decimal]22.932; OperatingIncome=[decimal]-71.000; NetIncome=[decimal]27.969; DA=[decimal]1.122; Capex=[decimal]0.102; WCInvestment=[decimal]-22.125; SBC=[decimal]34.513 }
    [pscustomobject]@{ Year='2025'; Revenue=[decimal]6842.2; GrossProfit=[decimal]1572.7; OperatingIncome=[decimal]-245.2; NetIncome=[decimal]-279.4; DA=[decimal]423.1; Capex=[decimal]78.2; WCInvestment=[decimal]124.4; SBC=[decimal]144.5 }
)
$legalRatios = foreach ($Row in $legalHistory) {
    [pscustomobject]@{
        Year=$Row.Year
        GrossMarginPct=(Pct $Row.GrossProfit $Row.Revenue)
        OperatingMarginPct=(Pct $Row.OperatingIncome $Row.Revenue)
        NetMarginPct=(Pct $Row.NetIncome $Row.Revenue)
        DAPct=(Pct $Row.DA $Row.Revenue)
        CapexPct=(Pct $Row.Capex $Row.Revenue)
        WCInvestmentPct=(Pct $Row.WCInvestment $Row.Revenue)
        SBCPct=(Pct $Row.SBC $Row.Revenue)
    }
}
Write-Output "Legal issuer history ratios"
$legalRatios | Format-Table -AutoSize | Out-String | Write-Output

# Beacon operating-predecessor history. 2020 is the fiscal year ended Sep. 30;
# 2021 is the company's unaudited calendar-year recast; 2022-24 are calendar FY.
$beaconHistory = @(
    [pscustomobject]@{ Year='2020 FY Sep'; Revenue=[decimal]5916.7; GrossProfit=[decimal]1420.5; OperatingIncome=[decimal]35.0; NetIncome=[decimal]-80.9; DA=[decimal]391.1; Capex=[decimal]48.5; WCInvestment=[decimal]-159.9; SBC=[decimal]17.2 }
    [pscustomobject]@{ Year='2021 CY'; Revenue=[decimal]6820.4; GrossProfit=[decimal]1819.6; OperatingIncome=[decimal]468.1; NetIncome=[decimal]243.0; DA=[decimal]161.6; Capex=[decimal]71.8; WCInvestment=[decimal]296.7; SBC=[decimal]20.5 }
    [pscustomobject]@{ Year='2022'; Revenue=[decimal]8429.7; GrossProfit=[decimal]2235.5; OperatingIncome=[decimal]703.4; NetIncome=[decimal]458.4; DA=[decimal]159.2; Capex=[decimal]90.1; WCInvestment=[decimal]275.3; SBC=[decimal]27.6 }
    [pscustomobject]@{ Year='2023'; Revenue=[decimal]9119.8; GrossProfit=[decimal]2342.7; OperatingIncome=[decimal]712.2; NetIncome=[decimal]435.0; DA=[decimal]176.2; Capex=[decimal]122.9; WCInvestment=[decimal]-134.7; SBC=[decimal]28.0 }
    [pscustomobject]@{ Year='2024'; Revenue=[decimal]9763.2; GrossProfit=[decimal]2504.8; OperatingIncome=[decimal]665.4; NetIncome=[decimal]361.7; DA=[decimal]201.8; Capex=[decimal]126.6; WCInvestment=[decimal]191.1; SBC=[decimal]31.0 }
)
$beaconRatios = foreach ($Row in $beaconHistory) {
    [pscustomobject]@{
        Year=$Row.Year
        GrossMarginPct=(Pct $Row.GrossProfit $Row.Revenue)
        OperatingMarginPct=(Pct $Row.OperatingIncome $Row.Revenue)
        NetMarginPct=(Pct $Row.NetIncome $Row.Revenue)
        DAPct=(Pct $Row.DA $Row.Revenue)
        CapexPct=(Pct $Row.Capex $Row.Revenue)
        WCInvestmentPct=(Pct $Row.WCInvestment $Row.Revenue)
        SBCPct=(Pct $Row.SBC $Row.Revenue)
    }
}
Write-Output "Beacon operating-predecessor history ratios"
$beaconRatios | Format-Table -AutoSize | Out-String | Write-Output

# Simple unit/industry checks.
$unitChecks = [pscustomobject]@{
    Beacon2024RevenuePerBranch=([decimal]9763.2 / [decimal]586)
    Beacon2024OperatingIncomePerBranch=([decimal]665.4 / [decimal]586)
    Beacon2024CapexPerBranch=([decimal]126.6 / [decimal]586)
    Beacon2024DeliveriesPerBranch=([decimal]1400000 / [decimal]586)
    Beacon2024RevenueAsPctOfAddressableMarket=(Pct ([decimal]9763.2) ([decimal]60000))
    QXOQ3AnnualizedRevenuePerBranch=(([decimal]4895 * [decimal]4) / [decimal]1150)
    MinimumCashPctOfQ3AnnualizedSales=(Pct ([decimal]300) ([decimal]4895 * [decimal]4))
    AcquiredGoodwillAndIntangiblesPctOfAssets=(Pct ([decimal]14536 + [decimal]10767) ([decimal]34470))
    TotalNetPurchasePrice=([decimal]10644 + [decimal]2225 + [decimal]14355)
    TTMCashFromOperations=([decimal]261.4 - [decimal]145 - [decimal]75)
}
Write-Output "Unit and balance-sheet checks"
$unitChecks | Format-List | Out-String | Write-Output
