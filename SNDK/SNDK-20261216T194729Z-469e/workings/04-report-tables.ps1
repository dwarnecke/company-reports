
$ErrorActionPreference = 'Stop'
$paths = Import-Csv -LiteralPath '03-refute-valuations.csv'
$descriptions = @{
    A='New fabs and denser chips meet growing demand, bringing mature NAND prices back to the full cost of adding capacity.'
    B='Enterprise demand outgrows qualified capacity, keeping higher-cost new fabs necessary and sustaining stronger NAND prices through the cycle.'
    C='Rapid node transitions and low-cost suppliers bring enough qualified output to push mature NAND prices toward the cash costs of existing producers.'
    D='High-bandwidth flash gains production accelerator sockets and adds material sales while conventional NAND prices normalize as capacity catches up.'
    E='Sandisk loses economical access to joint-venture wafers and continues as a smaller supplier buying wafers and dies at merchant prices.'
    F='Correlated wafer disruptions and customer failures exhaust liquidity before Sandisk can refinance, leaving asset-sale proceeds to cover creditor claims.'
}
function Format-ShareValue([decimal]$amount) {
    if ($amount -lt 5) { return ('\${0:0.00}' -f ([decimal]::Round($amount,2,[MidpointRounding]::AwayFromZero))) }
    '\${0:0}' -f ([decimal]::Round($amount,0,[MidpointRounding]::AwayFromZero))
}
if ((Format-ShareValue ([decimal]'4.215')) -ne '\$4.22') { throw 'Known report money format failed' }
$weighted = [decimal]0
$probabilities = [decimal]0
$summary = @('| Outcome | Description | Probability | Value |','|---|---|---:|---:|')
$sensitivity = @('| Outcome | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |','|---|---:|---:|---:|---:|')
foreach ($path in $paths) {
    $weight = [decimal]$path.Probability
    $shareValue = [decimal]$path.Final
    $weighted += $weight*$shareValue
    $probabilities += $weight
    $summary += '| {0} | {1} | {2:0.00} | {3} |' -f $path.Name,$descriptions[$path.ID],$weight,(Format-ShareValue $shareValue)
    $sensitivity += '| {0} | {1} | {2} | {3} | {4} |' -f $path.Name,(Format-ShareValue $path.Minus),
        (Format-ShareValue $path.Plus),(Format-ShareValue $path.NoBorrow),(Format-ShareValue $path.Hold)
}
if ($probabilities -ne 1 -or [decimal]::Round($weighted,2) -ne [decimal]'137.30') { throw 'The outcome table does not reconcile' }
$summary | Set-Content -LiteralPath '04-report-valuation-summary.md' -Encoding UTF8
$sensitivity | Set-Content -LiteralPath '04-report-sensitivities.md' -Encoding UTF8
Format-ShareValue $weighted
Format-ShareValue ([decimal]'82.25')
$summary
$sensitivity


