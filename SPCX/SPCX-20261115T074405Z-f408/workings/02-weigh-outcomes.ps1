$ErrorActionPreference = 'Stop'

# Reproduction check required by the analytical policy.
$known = [decimal]2 + [decimal]3
if ($known -ne [decimal]5) { throw 'Decimal arithmetic check failed.' }

# All monetary inputs are USD millions unless stated otherwise.
# SpaceX source inputs: FY2025 prospectus and Q3 2026 Form 10-Q.
$spcx = [ordered]@{
    FY2025Revenue = [decimal]18674
    NineMonth2026Revenue = [decimal]27083
    NineMonth2025Revenue = [decimal]13714
    FY2025SpaceRevenue = [decimal]4086
    NineMonth2026SpaceRevenue = [decimal]3348
    NineMonth2025SpaceRevenue = [decimal]3277
    FY2025ConnectivityRevenue = [decimal]11387
    NineMonth2026ConnectivityRevenue = [decimal]12796
    NineMonth2025ConnectivityRevenue = [decimal]8159
    FY2025SIRevenue = [decimal]3201
    NineMonth2026SIRevenue = [decimal]10939
    NineMonth2025SIRevenue = [decimal]2278
}

$spcxTtm = [ordered]@{
    Revenue = $spcx.FY2025Revenue + $spcx.NineMonth2026Revenue - $spcx.NineMonth2025Revenue
    Space = $spcx.FY2025SpaceRevenue + $spcx.NineMonth2026SpaceRevenue - $spcx.NineMonth2025SpaceRevenue
    Connectivity = $spcx.FY2025ConnectivityRevenue + $spcx.NineMonth2026ConnectivityRevenue - $spcx.NineMonth2025ConnectivityRevenue
    SI = $spcx.FY2025SIRevenue + $spcx.NineMonth2026SIRevenue - $spcx.NineMonth2025SIRevenue
}
if (($spcxTtm.Space + $spcxTtm.Connectivity + $spcxTtm.SI) -ne $spcxTtm.Revenue) {
    throw 'SpaceX TTM segment revenue does not reconcile.'
}

# Current scale and concentration calculations used to weigh the branches.
$currentEvidence = [ordered]@{
    Q3Revenue = [decimal]14575
    Q3CustomerBShare = [decimal]0.345
    Backlog = [decimal]62959
    BacklogWithinOneYearShare = [decimal]0.67
    NineMonth2026Capex = [decimal]48069
    Q4CapexLow = [decimal]35000
    Q4CapexHigh = [decimal]40000
    NineMonth2026SIRevenue = [decimal]10939
    NineMonth2026SICapex = [decimal]39995
    Cash = [decimal]51294
    CurrentMarketableSecurities = [decimal]38561
    ExistingCommitments = [decimal]37840
    ApolloGPUPrincipal = [decimal]40000
}
$currentEvidence.Q3CustomerBRevenue = $currentEvidence.Q3Revenue * $currentEvidence.Q3CustomerBShare
$currentEvidence.BacklogWithinOneYear = $currentEvidence.Backlog * $currentEvidence.BacklogWithinOneYearShare
$currentEvidence.FY2026CapexLow = $currentEvidence.NineMonth2026Capex + $currentEvidence.Q4CapexLow
$currentEvidence.FY2026CapexHigh = $currentEvidence.NineMonth2026Capex + $currentEvidence.Q4CapexHigh
$currentEvidence.SICapexToRevenue = $currentEvidence.NineMonth2026SICapex / $currentEvidence.NineMonth2026SIRevenue
$currentEvidence.UnrestrictedLiquidity = $currentEvidence.Cash + $currentEvidence.CurrentMarketableSecurities
$currentEvidence.NearTermUsesLow = $currentEvidence.ExistingCommitments + $currentEvidence.Q4CapexLow
$currentEvidence.NearTermUsesHigh = $currentEvidence.ExistingCommitments + $currentEvidence.Q4CapexHigh

# Tesla source inputs for the live combination candidate: FY2025 Form 10-K
# plus 9M 2026 Form 10-Q less 9M 2025 Form 10-Q comparatives.
$tesla = [ordered]@{
    FY2025Revenue = [decimal]94827
    NineMonth2026Revenue = [decimal]78669
    NineMonth2025Revenue = [decimal]69926
    FY2025CommonNetIncome = [decimal]3794
    NineMonth2026CommonNetIncome = [decimal]2378
    NineMonth2025CommonNetIncome = [decimal]2954
    FY2025DA = [decimal]6148
    NineMonth2026DA = [decimal]5061
    NineMonth2025DA = [decimal]4505
    FY2025Capex = [decimal]8527
    NineMonth2026Capex = [decimal]13014
    NineMonth2025Capex = [decimal]6134
    FY2025WorkingCapitalCashContribution = [decimal]642
    NineMonth2026WorkingCapitalCashContribution = [decimal]4368
    NineMonth2025WorkingCapitalCashContribution = [decimal]856
    FY2025NetBorrowing = [decimal]-64
    NineMonth2026NetBorrowing = [decimal]817
    NineMonth2025NetBorrowing = [decimal]-651
}
$teslaTtm = [ordered]@{
    Revenue = $tesla.FY2025Revenue + $tesla.NineMonth2026Revenue - $tesla.NineMonth2025Revenue
    CommonNetIncome = $tesla.FY2025CommonNetIncome + $tesla.NineMonth2026CommonNetIncome - $tesla.NineMonth2025CommonNetIncome
    DA = $tesla.FY2025DA + $tesla.NineMonth2026DA - $tesla.NineMonth2025DA
    Capex = $tesla.FY2025Capex + $tesla.NineMonth2026Capex - $tesla.NineMonth2025Capex
    WorkingCapitalCashContribution = $tesla.FY2025WorkingCapitalCashContribution + $tesla.NineMonth2026WorkingCapitalCashContribution - $tesla.NineMonth2025WorkingCapitalCashContribution
    NetBorrowing = $tesla.FY2025NetBorrowing + $tesla.NineMonth2026NetBorrowing - $tesla.NineMonth2025NetBorrowing
}
$teslaTtm.OwnerCashFlow = $teslaTtm.CommonNetIncome + $teslaTtm.DA - $teslaTtm.Capex + $teslaTtm.WorkingCapitalCashContribution + $teslaTtm.NetBorrowing

# Outcome judgments for forecast year 10 (2036). These are operating-path anchors,
# not DCF schedules or fair values. Owner-cash margins follow the required bridge:
# net income + D&A - capex - WC investment - other reinvestment + net borrowing.
$outcomes = @(
    [ordered]@{ ID='O1'; Name='Integrated flywheel'; Probability=[decimal]0.15; Space=[decimal]20000; Connectivity=[decimal]200000; SI=[decimal]230000; NIMargin=[decimal]0.24; DAMargin=[decimal]0.16; CapexMargin=[decimal]0.22; WCMargin=[decimal]0.01; OtherReinvestmentMargin=[decimal]0.02; NetBorrowingMargin=[decimal]-0.02 },
    [ordered]@{ ID='O2'; Name='Terrestrial platform'; Probability=[decimal]0.38; Space=[decimal]12000; Connectivity=[decimal]100000; SI=[decimal]188000; NIMargin=[decimal]0.15; DAMargin=[decimal]0.20; CapexMargin=[decimal]0.23; WCMargin=[decimal]0.01; OtherReinvestmentMargin=[decimal]0.01; NetBorrowingMargin=[decimal]0.01 },
    [ordered]@{ ID='O3'; Name='Connectivity refuge'; Probability=[decimal]0.29; Space=[decimal]12000; Connectivity=[decimal]100000; SI=[decimal]38000; NIMargin=[decimal]0.17; DAMargin=[decimal]0.13; CapexMargin=[decimal]0.12; WCMargin=[decimal]0.01; OtherReinvestmentMargin=[decimal]0.005; NetBorrowingMargin=[decimal]-0.015 },
    [ordered]@{ ID='O4'; Name='Tesla combination'; Probability=[decimal]0.06; Space=[decimal]12000; Connectivity=[decimal]100000; SI=[decimal]188000; TeslaRevenue=[decimal]200000; TeslaNIMargin=[decimal]0.10; TeslaDAMargin=[decimal]0.07; TeslaCapexMargin=[decimal]0.08; TeslaWCMargin=[decimal]0.005; TeslaOtherReinvestmentMargin=[decimal]0; TeslaNetBorrowingMargin=[decimal]-0.005; NIMargin=[decimal]0.15; DAMargin=[decimal]0.20; CapexMargin=[decimal]0.23; WCMargin=[decimal]0.01; OtherReinvestmentMargin=[decimal]0.01; NetBorrowingMargin=[decimal]0.01 },
    [ordered]@{ ID='O5'; Name='Capital impairment'; Probability=[decimal]0.10; Space=[decimal]8000; Connectivity=[decimal]55000; SI=[decimal]27000; NIMargin=[decimal]0.01; DAMargin=[decimal]0.20; CapexMargin=[decimal]0.20; WCMargin=[decimal]0.00; OtherReinvestmentMargin=[decimal]0.005; NetBorrowingMargin=[decimal]0.015 },
    [ordered]@{ ID='O6'; Name='Financing reorganization'; Probability=[decimal]0.02; Space=[decimal]0; Connectivity=[decimal]0; SI=[decimal]0; NIMargin=[decimal]0; DAMargin=[decimal]0; CapexMargin=[decimal]0; WCMargin=[decimal]0; OtherReinvestmentMargin=[decimal]0; NetBorrowingMargin=[decimal]0 }
)

$probabilitySum = [decimal]0
foreach ($outcome in $outcomes) {
    $probabilitySum += $outcome.Probability
    $outcome.SpaceXRevenue = $outcome.Space + $outcome.Connectivity + $outcome.SI
    $outcome.Revenue = $outcome.SpaceXRevenue
    if ($outcome.ID -ne 'O6') {
        $outcome.OwnerCashMargin = $outcome.NIMargin + $outcome.DAMargin - $outcome.CapexMargin - $outcome.WCMargin - $outcome.OtherReinvestmentMargin + $outcome.NetBorrowingMargin
        $outcome.SpaceXOwnerCash = $outcome.SpaceXRevenue * $outcome.OwnerCashMargin
        $outcome.OwnerCash = $outcome.SpaceXOwnerCash
        if ($outcome.ID -eq 'O4') {
            $outcome.TeslaOwnerCashMargin = $outcome.TeslaNIMargin + $outcome.TeslaDAMargin - $outcome.TeslaCapexMargin - $outcome.TeslaWCMargin - $outcome.TeslaOtherReinvestmentMargin + $outcome.TeslaNetBorrowingMargin
            $outcome.Revenue += $outcome.TeslaRevenue
            $outcome.OwnerCash += $outcome.TeslaRevenue * $outcome.TeslaOwnerCashMargin
            $outcome.CombinedOwnerCashMargin = $outcome.OwnerCash / $outcome.Revenue
        }
        $outcome.RevenueMultipleOfTTM = $outcome.SpaceXRevenue / $spcxTtm.Revenue
    }
}
if ([math]::Abs([double]($probabilitySum - [decimal]1)) -gt 1e-9) {
    throw "Outcome probabilities sum to $probabilitySum, not 1."
}

Write-Output "Known decimal check: 2 + 3 = $known"
Write-Output "SpaceX TTM revenue: $($spcxTtm.Revenue)"
Write-Output "  Space: $($spcxTtm.Space)"
Write-Output "  Connectivity: $($spcxTtm.Connectivity)"
Write-Output "  SI: $($spcxTtm.SI)"
Write-Output "Q3 Customer B revenue implied by disclosed share: $($currentEvidence.Q3CustomerBRevenue)"
Write-Output "Backlog expected within one year: $($currentEvidence.BacklogWithinOneYear)"
Write-Output "FY2026 capex implied by 9M actual plus Q4 guidance: $($currentEvidence.FY2026CapexLow) to $($currentEvidence.FY2026CapexHigh)"
Write-Output "9M SI capex/revenue: $($currentEvidence.SICapexToRevenue)"
Write-Output "Cash plus current securities: $($currentEvidence.UnrestrictedLiquidity)"
Write-Output "Existing commitments plus Q4 capex guidance: $($currentEvidence.NearTermUsesLow) to $($currentEvidence.NearTermUsesHigh)"
Write-Output "Contemplated Apollo GPU principal payments: $($currentEvidence.ApolloGPUPrincipal)"
Write-Output "Tesla TTM revenue: $($teslaTtm.Revenue)"
Write-Output "Tesla TTM common net income: $($teslaTtm.CommonNetIncome)"
Write-Output "Tesla TTM D&A: $($teslaTtm.DA)"
Write-Output "Tesla TTM capex: $($teslaTtm.Capex)"
Write-Output "Tesla TTM working-capital cash contribution: $($teslaTtm.WorkingCapitalCashContribution)"
Write-Output "Tesla TTM net borrowing: $($teslaTtm.NetBorrowing)"
Write-Output "Tesla mechanical TTM owner cash flow: $($teslaTtm.OwnerCashFlow)"
Write-Output "Outcome probability sum: $probabilitySum"
foreach ($outcome in $outcomes) {
    if ($outcome.ID -eq 'O6') {
        Write-Output "$($outcome.ID) $($outcome.Name): probability=$($outcome.Probability); reorganization, no going-concern year-10 bridge"
    } else {
        if ($outcome.ID -eq 'O4') {
            Write-Output "$($outcome.ID) $($outcome.Name): probability=$($outcome.Probability); Y10 legacy SpaceX revenue=$($outcome.SpaceXRevenue); Tesla revenue=$($outcome.TeslaRevenue); combined revenue=$($outcome.Revenue); legacy SpaceX owner-cash margin=$($outcome.OwnerCashMargin); combined owner-cash margin=$($outcome.CombinedOwnerCashMargin); combined owner cash=$($outcome.OwnerCash)"
        } else {
            Write-Output "$($outcome.ID) $($outcome.Name): probability=$($outcome.Probability); Y10 revenue=$($outcome.Revenue); revenue/TTM=$([math]::Round([double]$outcome.RevenueMultipleOfTTM, 3)); owner-cash margin=$($outcome.OwnerCashMargin); owner cash=$($outcome.OwnerCash)"
        }
    }
}
