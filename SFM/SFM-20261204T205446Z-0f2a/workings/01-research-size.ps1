$ErrorActionPreference = 'Stop'

# Periods are the years ending Dec 4, 2031 and Dec 4, 2036.
# Store equivalents are average open-store years. Productivity is nominal USD millions.
# Household count and Sprouts ticket are research judgments, not reported transactions.
$period10HouseholdsMillions = [decimal]140
$tripsPerHouseholdPerWeek = [decimal]2.8   # FMI, U.S. Grocery Shopper Trends 2026
$weeks = [decimal]52
$cases = @(
    @{ ID = 'A'; Probability = [decimal]0.20; Stores5 = 720; SalesPerStore5 = [decimal]21.5; Stores10 = 975; SalesPerStore10 = [decimal]23.6; Ticket10 = 56 },
    @{ ID = 'B'; Probability = [decimal]0.50; Stores5 = 665; SalesPerStore5 = [decimal]20.7; Stores10 = 850; SalesPerStore10 = [decimal]22.35; Ticket10 = 53 },
    @{ ID = 'C'; Probability = [decimal]0.25; Stores5 = 550; SalesPerStore5 = [decimal]19.3; Stores10 = 600; SalesPerStore10 = [decimal]20.3; Ticket10 = 50 },
    @{ ID = 'D'; Probability = [decimal]0.03; Stores5 = 460; SalesPerStore5 = [decimal]17.2; Stores10 = 500; SalesPerStore10 = [decimal]19.2; Ticket10 = 52 },
    @{ ID = 'E'; Probability = [decimal]0.02 }
)

$check = [decimal]100 / ([decimal]1.10 * [decimal]1.10)
if ([decimal]::Round($check, 6) -ne [decimal]82.644628) {
    throw 'Decimal arithmetic check failed.'
}

$marketTrips = $period10HouseholdsMillions * $tripsPerHouseholdPerWeek * $weeks
[decimal]$probabilityTotal = 0
"Period-10 US grocery purchase occasions, millions: $marketTrips"
'ID | Probability | Sales P5 USD bn | Sales P10 USD bn | P10 purchase occasions mm | P10 share percent'
foreach ($case in $cases) {
    $probabilityTotal += $case.Probability
    if ($case.ContainsKey('Stores5')) {
        $revenue5 = $case.Stores5 * $case.SalesPerStore5
        $revenue10 = $case.Stores10 * $case.SalesPerStore10
        $transactions = $revenue10 / $case.Ticket10
        $share = 100 * $transactions / $marketTrips
        '{0} | {1:N2} | {2:N3} | {3:N3} | {4:N1} | {5:N2}' -f $case.ID, $case.Probability, ($revenue5 / 1000), ($revenue10 / 1000), $transactions, $share
    } else {
        '{0} | {1:N2} | n/a | n/a | n/a | n/a' -f $case.ID, $case.Probability
    }
}
if ($probabilityTotal -ne [decimal]1) { throw "Probabilities sum to $probabilityTotal." }
"Combined probability: $probabilityTotal"
