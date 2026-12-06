# USD millions and millions of INTC common shares.
# Intel Q3 2026 10-Q cover and Notes 2-4, 8-11, and Intel FY2025 10-K Notes 3 and 13.
$issuedOctober = [decimal]5315
$escrowNonContingent = [decimal]66
$escrowContingent = [decimal]66
$quarterlyDilutiveIncrement = [decimal]63
$quarterlyEscrowIncrement = [decimal]5
$cash = [decimal]21846
$shortTermInvestments = [decimal]32159
$shortTermDebt = [decimal]3817
$longTermDebt = [decimal]46317
$fy25Principal = [ordered]@{'2026'=2500; '2027'=3826; '2028'=3173; '2029'=3288; '2030'=2750; '2031 and later'=31698}
$paid2026Notes = [decimal]1500 + 1000
$newSeniorNotes = [ordered]@{'2031'=1000; '2033'=1000; '2036'=2200; '2056'=1800; '2066'=500}
$financeLeasePayments = @{FY25=105; NineMonths26=951; NineMonths25=103}

# For each segment, the entries are FY25, 9M26 and 9M25.
$segments = @(
    @{Name='Client'; Revenue=@(32228,24701,24035); Income=@(9317,7144,7108)}
    @{Name='Data Center'; Revenue=@(16919,18632,12182); Income=@(3422,7055,2172)}
    @{Name='Foundry'; Revenue=@(17826,17883,13319); Income=@(-10318,-6379,-7809)}
    @{Name='All Other'; Revenue=@(3563,2021,2989); Income=@(264,511,272)}
    @{Name='Corporate Unallocated'; Revenue=@(0,0,0); Income=@(-5518,-7554,-4797)}
    @{Name='Intersegment Eliminations'; Revenue=@(-17683,-17019,-13346); Income=@(619,405,260)}
)
$fy25ExternalFoundry = [decimal]307
$nineMonths26ExternalFoundry = [decimal]878
$nineMonths25ExternalFoundry = [decimal]85
$nineMonths26AlteraFoundry = [decimal]446
$fy25OtherInvesting = [decimal]352
$nineMonths26OtherInvesting = [decimal]-590
$nineMonths25OtherInvesting = [decimal]494

[decimal]$newNotesTotal = 0
foreach ($principal in $newSeniorNotes.Values) { $newNotesTotal += [decimal]$principal }
$maturities = [ordered]@{}
[decimal]$rolledPrincipal = 0
foreach ($bucket in $fy25Principal.Keys) {
    $maturities[$bucket] = [decimal]$fy25Principal[$bucket]
    $rolledPrincipal += $maturities[$bucket]
}
$maturities['2026'] -= $paid2026Notes
$maturities['2031 and later'] += $newNotesTotal
$rolledPrincipal = $rolledPrincipal - $paid2026Notes + $newNotesTotal

[pscustomobject][ordered]@{
    LatestReportedCommonShares = $issuedOctober
    IllustrativeBasicIncludingNonContingentEscrow = $issuedOctober + $escrowNonContingent
    IllustrativeDilutedIncludingNonContingentEscrow = $issuedOctober + $escrowNonContingent + $quarterlyDilutiveIncrement - $quarterlyEscrowIncrement
    IllustrativeDilutedIfRemainingEscrowAllReleases = $issuedOctober + $escrowNonContingent + $quarterlyDilutiveIncrement - $quarterlyEscrowIncrement + $escrowContingent
    TotalCashAndShortTermInvestments = $cash + $shortTermInvestments
    ReportedDebtCarryingValue = $shortTermDebt + $longTermDebt
    CashAndShortTermInvestmentsLessDebt = $cash + $shortTermInvestments - $shortTermDebt - $longTermDebt
    EstimatedDebtPrincipal = $rolledPrincipal
    TTMFinanceLeasePayments = [decimal]$financeLeasePayments.FY25 + $financeLeasePayments.NineMonths26 - $financeLeasePayments.NineMonths25
    TTMFoundryExternalRevenue = $fy25ExternalFoundry + $nineMonths26ExternalFoundry - $nineMonths25ExternalFoundry
    NineMonths26FoundryExternalExcludingAltera = $nineMonths26ExternalFoundry - $nineMonths26AlteraFoundry
    TTMOtherInvestingNetCashFlow = $fy25OtherInvesting + $nineMonths26OtherInvesting - $nineMonths25OtherInvesting
} | Format-List
$maturities | Format-Table -AutoSize

[decimal]$totalRevenue = 0
[decimal]$totalIncome = 0
$bridge = foreach ($segment in $segments) {
    [decimal]$revenue = [decimal]$segment.Revenue[0] + $segment.Revenue[1] - $segment.Revenue[2]
    [decimal]$income = [decimal]$segment.Income[0] + $segment.Income[1] - $segment.Income[2]
    $totalRevenue += $revenue
    $totalIncome += $income
    [pscustomobject]@{
        Segment = $segment.Name
        TTMRevenue = $revenue
        TTMOperatingIncome = $income
        FY25OperatingMarginPercent = if ($segment.Revenue[0] -gt 0) {
            [decimal]100 * $segment.Income[0] / $segment.Revenue[0]
        }
    }
}
$bridge | Format-Table -AutoSize
"TTM consolidated segment bridge: revenue $totalRevenue, operating income $totalIncome"
