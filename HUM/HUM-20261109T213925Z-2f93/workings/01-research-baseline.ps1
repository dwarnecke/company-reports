$ErrorActionPreference = 'Stop'

# Humana research-stage baseline. Dollar inputs are USD millions except per-share data.
# Sources: Humana 2025 Form 10-K, 2023 Form 10-K, and Q3 2026 Form 10-Q.

if (([decimal]1 + [decimal]2) -ne [decimal]3) { throw 'Decimal arithmetic test failed.' }

$years = @(
    [pscustomobject]@{ Year=2021; Revenue=83064; Premiums=79822; Benefits=69199; OperatingCosts=10121; InvestmentIncome=187; OperatingIncome=3148; NetIncome=2933; Depreciation=640; Amortization=73; Capex=1342; Receivables=-280; OtherAssets=-491; BenefitsPayable=104; OtherLiabilities=176; UnearnedRevenue=-65; OtherOperating=40; SBC=180; Acquisitions=4187; Buybacks=79; Dividends=354 }
    [pscustomobject]@{ Year=2022; Revenue=92870; Premiums=87712; Benefits=75690; OperatingCosts=12671; InvestmentIncome=382; OperatingIncome=3800; NetIncome=2806; Depreciation=749; Amortization=96; Capex=1137; Receivables=-54; OtherAssets=-463; BenefitsPayable=975; OtherLiabilities=44; UnearnedRevenue=32; OtherOperating=70; SBC=216; Acquisitions=337; Buybacks=2096; Dividends=392 }
    [pscustomobject]@{ Year=2023; Revenue=106374; Premiums=101272; Benefits=88394; OperatingCosts=13188; InvestmentIncome=1069; OperatingIncome=4013; NetIncome=2489; Depreciation=850; Amortization=67; Capex=1004; Receivables=-337; OtherAssets=-1318; BenefitsPayable=915; OtherLiabilities=841; UnearnedRevenue=-20; OtherOperating=113; SBC=175; Acquisitions=233; Buybacks=1573; Dividends=431 }
    [pscustomobject]@{ Year=2024; Revenue=117761; Premiums=112104; Benefits=100664; OperatingCosts=13696; InvestmentIncome=1226; OperatingIncome=2562; NetIncome=1207; Depreciation=908; Amortization=60; Capex=575; Receivables=-669; OtherAssets=1003; BenefitsPayable=199; OtherLiabilities=-373; UnearnedRevenue=-6; OtherOperating=108; SBC=207; Acquisitions=89; Buybacks=817; Dividends=431 }
    [pscustomobject]@{ Year=2025; Revenue=129664; Premiums=122825; Benefits=110812; OperatingCosts=15450; InvestmentIncome=1006; OperatingIncome=2704; NetIncome=1188; Depreciation=773; Amortization=51; Capex=546; Receivables=-570; OtherAssets=-2173; BenefitsPayable=-472; OtherLiabilities=1322; UnearnedRevenue=96; OtherOperating=0; SBC=241; Acquisitions=81; Buybacks=151; Dividends=430 }
)

Write-Output 'DECIMAL TEST: 1 + 2 = 3 (passed)'
Write-Output 'FIVE-YEAR HISTORY AND DERIVED RATIOS'
$historyOutput = foreach ($y in $years) {
    $da = [decimal]$y.Depreciation + [decimal]$y.Amortization
    $wcContribution = [decimal]$y.Receivables + [decimal]$y.OtherAssets + [decimal]$y.BenefitsPayable + [decimal]$y.OtherLiabilities + [decimal]$y.UnearnedRevenue + [decimal]$y.OtherOperating
    $wcInvestment = -$wcContribution
    [pscustomobject]@{
        Year = $y.Year
        Revenue = $y.Revenue
        OperatingMarginPct = [math]::Round(([decimal]$y.OperatingIncome / [decimal]$y.Revenue) * 100, 3)
        NetMarginPct = [math]::Round(([decimal]$y.NetIncome / [decimal]$y.Revenue) * 100, 3)
        BenefitRatioPct = [math]::Round(([decimal]$y.Benefits / [decimal]$y.Premiums) * 100, 3)
        OperatingCostRatioPct = [math]::Round(([decimal]$y.OperatingCosts / ([decimal]$y.Revenue - [decimal]$y.InvestmentIncome)) * 100, 3)
        DandA = $da
        DandAPctRevenue = [math]::Round(($da / [decimal]$y.Revenue) * 100, 3)
        GrossCapex = $y.Capex
        CapexPctRevenue = [math]::Round(([decimal]$y.Capex / [decimal]$y.Revenue) * 100, 3)
        WCContribution = $wcContribution
        WCInvestment = $wcInvestment
        WCInvestmentPctRevenue = [math]::Round(($wcInvestment / [decimal]$y.Revenue) * 100, 3)
        SBC = $y.SBC
        SBCPctRevenue = [math]::Round(([decimal]$y.SBC / [decimal]$y.Revenue) * 100, 3)
    }
}
$historyOutput | ConvertTo-Csv -NoTypeInformation

$fy2025 = [ordered]@{ Revenue=129664; NetIncome=1188; Depreciation=773; Amortization=51; Capex=546; Receivables=-570; OtherAssets=-2173; BenefitsPayable=-472; OtherLiabilities=1322; UnearnedRevenue=96; OtherOperating=0; SBC=241; DebtProceeds=1481; DebtRepayments=948; CommercialPaperRepayment=5; Acquisitions=81 }
$ytd2026 = [ordered]@{ Revenue=121670; NetIncome=2042; Depreciation=540; Amortization=29; Capex=390; Receivables=439; OtherAssets=-1274; BenefitsPayable=3160; OtherLiabilities=221; UnearnedRevenue=-86; OtherOperating=17; SBC=183; DebtProceeds=990; DebtRepayments=281; CommercialPaperRepayment=30; FHLBAdvance=100; Acquisitions=1007 }
$ytd2025 = [ordered]@{ Revenue=97149; NetIncome=1984; Depreciation=587; Amortization=43; Capex=344; Receivables=16; OtherAssets=-1374; BenefitsPayable=-351; OtherLiabilities=1317; UnearnedRevenue=5; OtherOperating=27; SBC=193; DebtProceeds=1481; DebtRepayments=771; CommercialPaperRepayment=5; FHLBAdvance=0; Acquisitions=5 }

function Get-WCContribution($period) {
    return [decimal]$period.Receivables + [decimal]$period.OtherAssets + [decimal]$period.BenefitsPayable + [decimal]$period.OtherLiabilities + [decimal]$period.UnearnedRevenue + [decimal]$period.OtherOperating
}
function Get-NetBorrowing($period) {
    $fhlb = if ($null -eq $period.FHLBAdvance) { [decimal]0 } else { [decimal]$period.FHLBAdvance }
    return [decimal]$period.DebtProceeds - [decimal]$period.DebtRepayments - [decimal]$period.CommercialPaperRepayment + $fhlb
}

$lines = @('Revenue','NetIncome','Capex','SBC','Acquisitions')
$result = @()
foreach ($line in $lines) {
    $result += [pscustomobject]@{ Line=$line; FY2025=[decimal]$fy2025[$line]; YTD2026=[decimal]$ytd2026[$line]; YTD2025=[decimal]$ytd2025[$line]; TTM=([decimal]$fy2025[$line]+[decimal]$ytd2026[$line]-[decimal]$ytd2025[$line]) }
}
$fyDA=[decimal]$fy2025.Depreciation+[decimal]$fy2025.Amortization
$curDA=[decimal]$ytd2026.Depreciation+[decimal]$ytd2026.Amortization
$priorDA=[decimal]$ytd2025.Depreciation+[decimal]$ytd2025.Amortization
$result += [pscustomobject]@{ Line='D&A'; FY2025=$fyDA; YTD2026=$curDA; YTD2025=$priorDA; TTM=$fyDA+$curDA-$priorDA }
$fyWC=Get-WCContribution $fy2025; $curWC=Get-WCContribution $ytd2026; $priorWC=Get-WCContribution $ytd2025
$result += [pscustomobject]@{ Line='Working-capital cash contribution'; FY2025=$fyWC; YTD2026=$curWC; YTD2025=$priorWC; TTM=$fyWC+$curWC-$priorWC }
$result += [pscustomobject]@{ Line='Working-capital investment'; FY2025=-$fyWC; YTD2026=-$curWC; YTD2025=-$priorWC; TTM=-($fyWC+$curWC-$priorWC) }
$fyBorrow=Get-NetBorrowing $fy2025; $curBorrow=Get-NetBorrowing $ytd2026; $priorBorrow=Get-NetBorrowing $ytd2025
$result += [pscustomobject]@{ Line='Net borrowing'; FY2025=$fyBorrow; YTD2026=$curBorrow; YTD2025=$priorBorrow; TTM=$fyBorrow+$curBorrow-$priorBorrow }

Write-Output 'TTM RECONCILIATION: FY2025 + 9M2026 - 9M2025'
$result | Format-Table -AutoSize

$ttmNI = ($result | Where-Object Line -eq 'NetIncome').TTM
$ttmDA = ($result | Where-Object Line -eq 'D&A').TTM
$ttmCapex = ($result | Where-Object Line -eq 'Capex').TTM
$ttmWCInvestment = ($result | Where-Object Line -eq 'Working-capital investment').TTM
$ttmAcquisitions = ($result | Where-Object Line -eq 'Acquisitions').TTM
$ttmBorrowing = ($result | Where-Object Line -eq 'Net borrowing').TTM
$ownerCashBeforeAcquisitions = $ttmNI + $ttmDA - $ttmCapex - $ttmWCInvestment + $ttmBorrowing
$ownerCashAfterAcquisitions = $ownerCashBeforeAcquisitions - $ttmAcquisitions
Write-Output 'MECHANICAL OWNER-CASH BRIDGE (not normalized)'
[pscustomobject]@{
    NetIncome = $ttmNI
    PlusDandA = $ttmDA
    LessCapex = -$ttmCapex
    LessWCInvestment = -$ttmWCInvestment
    PlusNetBorrowing = $ttmBorrowing
    BeforeAcquisitions = $ownerCashBeforeAcquisitions
    LessAcquisitions = -$ttmAcquisitions
    AfterAcquisitions = $ownerCashAfterAcquisitions
} | Format-List

Write-Output 'FIVE-YEAR CAPITAL DEPLOYMENT TOTALS'
[pscustomobject]@{
    Acquisitions = ($years | Measure-Object Acquisitions -Sum).Sum
    GrossCapex = ($years | Measure-Object Capex -Sum).Sum
    Buybacks = ($years | Measure-Object Buybacks -Sum).Sum
    Dividends = ($years | Measure-Object Dividends -Sum).Sum
} | Format-List
