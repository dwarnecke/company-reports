param([switch]$WriteFiles)
$ErrorActionPreference = 'Stop'
$exportDiagnostics = $WriteFiles.IsPresent

# MarketScreener public net sales and net income, projected annual and quarterly statements.
$fy27Sales = [decimal]'271'
$fy28Sales = [decimal]'313.7'
$fy27Income = [decimal]'72.39'
$q426Sales = [decimal]'61.7'
$q427Sales = [decimal]'75.7'
$q426Income = [decimal]'18.12'
$q427Income = [decimal]'21.93'
$fy25HistoricalGross = [decimal]'381.352'
$fy25InterestIncome = [decimal]'266.894'
$fy25InterestExpense = [decimal]'174.917'
$fy25OtherIncome = [decimal]'123.397'
$q326InterestIncome = [decimal]'80.446'
$q326InterestExpense = [decimal]'51.616'
$q326OtherIncome = [decimal]'90.074'

. (Join-Path $PSScriptRoot '03-refute-recompute.ps1') | Out-Null

function Get-ComparableSales($row) {
    # Q3 filer classified real-estate interest as an expense below revenue. Other filed income includes JV income.
    $row.Revenue - $row.AssetInterest - $row.CorporateInterest + $row.PropertyInterest + $row.JVIncome
}

$insideQ4 = [decimal]([datetime]'2026-12-31' - $ForecastDate).Days / 92
$fy28Weight = [decimal]([datetime]'2028-12-16' - [datetime]'2027-12-31').Days / [decimal]366
$markets = @(
    @{P=1; Sales=$fy27Sales + $insideQ4 * ($q426Sales - $q427Sales); Income=$fy27Income + $insideQ4 * ($q426Income - $q427Income)}
    @{P=2; Sales=$insideQ4 * $q427Sales + $fy28Weight * $fy28Sales; Income=$null}
)
$consensus = foreach ($outside in $markets) {
    $p = $outside.P
    $a = $corrected.A.Rows[$p-1]
    $aSales = Get-ComparableSales $a
    [decimal]$netRevenueSum = 0
    [decimal]$grossRevenueSum = 0
    [decimal]$incomeSum = 0
    [decimal]$coverage = 0
    foreach ($id in @('A','B','C','E')) {
        $path = if ($id -eq 'E') { $corrected.E.PriorOperation } else { $corrected[$id].Rows }
        $coverage += $probabilities[$id]
        $grossRevenueSum += $probabilities[$id] * $path[$p-1].Revenue
        $netRevenueSum += $probabilities[$id] * (Get-ComparableSales $path[$p-1])
        $incomeSum += $probabilities[$id] * $path[$p-1].Income
    }
    $margin = $a.Income / $aSales
    $scale = ($outside.Sales - $aSales) * $margin
    $totalGap = $null
    $residual = $null
    $outsideEPS = $null
    if ($null -ne $outside.Income) {
        $totalGap = $outside.Income - $a.Income
        $residual = $totalGap - $scale
        $outsideEPS = $outside.Income / $Shares
    }
    [pscustomobject]@{P=$p; OutsideRevenue=$outside.Sales; OutsideIncome=$outside.Income; OutsideEPS=$outsideEPS
        MostLikelyGross=$a.Revenue; MostLikelyComparableSales=$aSales; MostLikelyIncome=$a.Income; MostLikelyEPS=$a.Income/$Shares
        Coverage=$coverage; WeightedGrossContribution=$grossRevenueSum; WeightedNetContribution=$netRevenueSum; WeightedIncomeContribution=$incomeSum
        WeightedEPSContribution=$incomeSum/$Shares; CoveredNetRevenue=$netRevenueSum/$coverage; CoveredIncome=$incomeSum/$coverage
        CoveredEPS=$incomeSum/$coverage/$Shares; NetIncomeGap=$totalGap; DiagnosticScale=$scale; BasisPlusMargin=$residual}
}
$changes = foreach ($id in @('A','B','C')) {
    for ($i=0; $i -lt 10; $i++) {
        $old = $original[$id].Rows[$i]
        $new = $corrected[$id].Rows[$i]
        [pscustomobject]@{ID=$id; P=$new.P; RevenueDelta=$new.Revenue-$old.Revenue; IncomeDelta=$new.Income-$old.Income
            WCDelta=$new.WCInvestment-$old.WCInvestment; InvestmentDelta=$new.Investment-$old.Investment
            BorrowingDelta=$new.Borrowing-$old.Borrowing; AssetDelta=$new.Assets-$old.Assets; LiabilitiesDelta=$new.OtherClaims-$old.OtherClaims
            CorpDebtDelta=$new.Corporate-$old.Corporate; EquityDelta=$new.Common-$old.Common; OwnerCashDelta=$new.OwnerCash-$old.OwnerCash}
    }
}
$stats = foreach ($id in @('A','B','C')) {
    $path = $corrected[$id]
    $p6 = $path.Rows[5]
    $p10 = $path.Rows[9]
    [pscustomobject]@{ID=$id; Revenue5=$path.Rows[4].Revenue; Revenue10=$p10.Revenue; Margin6=$p6.OpIncome/$p6.Revenue
        Margin10=$p10.OpIncome/$p10.Revenue; SalesIncrement=$p10.Revenue-$p6.Revenue; OpIncrement=$p10.OpIncome-$p6.OpIncome
        IncrementalMargin=($p10.OpIncome-$p6.OpIncome)/($p10.Revenue-$p6.Revenue)
        Investment10=$p10.Investment; Investment11=$path.TerminalInvestment; TerminalNOPAT=$path.TerminalNOPAT
        PVInterim=$path.PVPeriods; PVTerminal=$path.PVTerminal}
}
"FY25 filed net interest plus other income $($fy25InterestIncome-$fy25InterestExpense+$fy25OtherIncome), versus gross operating $fy25HistoricalGross. Q3 FY26 filed pre-credit net interest plus other income $($q326InterestIncome-$q326InterestExpense+$q326OtherIncome)."
$consensus | Format-List
$changes | Where-Object { $_.P -le 3 } | Format-Table -AutoSize
$stats | Format-List
$corrected.E.Rows | Select-Object P,Gross,NetCarry,LinkedPaydown,OtherClaimsPaid,CorpPaydown,Costs,HeldCash,CashToOwners,PV,EndAssets,AttachedDebt,CorporateDebt,OtherClaims,Equity | Format-List
if ($exportDiagnostics) {
    $consensus | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-consensus.csv')
    $changes | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-schedule-deltas.csv')
    $stats | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-persistence-check.csv')
    $corrected.E.Rows | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-runoff-schedule.csv')
}
