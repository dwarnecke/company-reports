# Capacity is commissioned IT MW, with typical billable occupancy folded into price.
# Prices are effective millions of US dollars per installed IT MW-year.
# Market denominator is global installed data-center IT GW, including self-provision.
$cases = @(
    @{ID='A'; Probability=0.30; MW5=1600; Rate5=12; Host5=0; Rent5=0; MW10=3200; Rate10=11; Host10=0; Rent10=0; MarketGW=335},
    @{ID='B'; Probability=0.35; MW5=900; Rate5=10; Host5=0; Rent5=0; MW10=1200; Rate10=8; Host10=0; Rent10=0; MarketGW=245},
    @{ID='C'; Probability=0.20; MW5=220; Rate5=8; Host5=950; Rent5=1.5; MW10=180; Rate10=7; Host10=1450; Rent10=1.6; MarketGW=235},
    @{ID='D'; Probability=0.10; MW5=250; Rate5=8; Host5=0; Rent5=0; MW10=300; Rate10=7; Host10=0; Rent10=0; MarketGW=235},
    @{ID='E'; Probability=0.05}
)
$merchantRateLoss = [decimal]'0.30'
$merchantUtilizationLoss = [decimal]'0.15'
$protectedFractionForExample = [decimal]'0.50'

$ErrorActionPreference = 'Stop'
$probabilities = [decimal]0
foreach ($case in $cases) { $probabilities += [decimal]$case.Probability }
if ($probabilities -ne [decimal]1) { throw 'Probabilities must sum to one' }
$merchantFactor = (1 - $merchantRateLoss) * (1 - $merchantUtilizationLoss)
$blendedFactor = $protectedFractionForExample + (1 - $protectedFractionForExample) * $merchantFactor
"Probability sum: $probabilities"
"Merchant trough revenue relative to unchanged capacity and normal rates: $merchantFactor"
"Illustrative combined revenue factor for half protected capacity: $blendedFactor"
foreach ($case in $cases) {
    if ($case.ID -eq 'E') {
        'E: no going-concern endpoint'
        continue
    }
    $revenue5 = [decimal]$case.MW5 * [decimal]$case.Rate5 + [decimal]$case.Host5 * [decimal]$case.Rent5
    $revenue10 = [decimal]$case.MW10 * [decimal]$case.Rate10 + [decimal]$case.Host10 * [decimal]$case.Rent10
    $share = [decimal]100 * ([decimal]$case.MW10 + [decimal]$case.Host10) / ([decimal]1000 * $case.MarketGW)
    [pscustomobject]@{ID=$case.ID; Period5USDm=$revenue5; Period10USDm=$revenue10; Period10MarketGW=$case.MarketGW; Period10SharePct=[decimal]::Round($share,3)}
}
