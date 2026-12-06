$ErrorActionPreference = 'Stop'

# $bn. FY25 combined 13.186 + 10.181 − 9.718 pro forma nine-month bridge.
# Rough current revenue by line uses analytical allocations and reflects the prepaid exit.
$fiscal2025ProForma = [decimal]13.186
$ytd2026ProForma = [decimal]10.181
$ytd2025ProForma = [decimal]9.718
$startingLegacyBanking = [decimal]7.40
$startingIssuer = [decimal]2.63
$startingCapitalMarkets = [decimal]3.28
$corporateP5 = [decimal]0.10
$corporateP10 = [decimal]0.05

# Market proxies: U.S. insured institutions and global end-user payments, including cash.
# Banks are from FDIC Q3 via FRED; credit unions are from NCUA Q2.
# The cash share is a judgment, not a global count.
$banksAndCreditUnions2026 = [decimal]4205 + [decimal]4214
$charterChange = [decimal](-0.026)
$noncashPayments2029 = [decimal]3540 # billion, Capgemini World Payments Report 2026, Figure 2
$laterNoncashGrowth = [decimal]0.05
$cashShareP10 = [decimal]0.20
$issuerServicesMarket2026 = [decimal]28 # FIS January 2026 release, USD bn, definition limited
$issuerServicesMarketGrowth = [decimal]0.04

$outcomes = @(
    @{ID='A'; Probability=0.55; Legacy1=0.038; Legacy2=0.035; Issuer1=0.05; Issuer2=0.04; Capital1=0.05; Capital2=0.04; CoreShare=0.065; IssuerTransactions=64}
    @{ID='B'; Probability=0.20; Legacy1=0.06; Legacy2=0.05; Issuer1=0.08; Issuer2=0.06; Capital1=0.05; Capital2=0.04; CoreShare=0.09; IssuerTransactions=77}
    @{ID='C'; Probability=0.15; Legacy1=-0.02; Legacy2=0.00; Issuer1=0.05; Issuer2=0.04; Capital1=0.05; Capital2=0.04; CoreShare=0.035; IssuerTransactions=64}
    @{ID='D'; Probability=0.08; Legacy1=0.038; Legacy2=0.035; Issuer1=-0.05; Issuer2=0.01; Capital1=0.05; Capital2=0.04; CoreShare=0.065; IssuerTransactions=34}
)
$restructuringProbability = [decimal]0.02

function Get-GrownAmount([decimal]$amount, [decimal]$rate, [int]$years) {
    for ($year = 1; $year -le $years; $year++) {
        $amount *= ([decimal]1 + $rate)
    }
    return $amount
}

if ((Get-GrownAmount 100 0.10 2) -ne [decimal]121) { throw 'Compounding check failed.' }
$marketInstitutions = Get-GrownAmount $banksAndCreditUnions2026 $charterChange 10
$marketNoncash = Get-GrownAmount $noncashPayments2029 $laterNoncashGrowth 7
$marketPayments = $marketNoncash / ([decimal]1 - $cashShareP10)
$issuerServicesMarket = Get-GrownAmount $issuerServicesMarket2026 $issuerServicesMarketGrowth 10
"Pro forma September 2026 TTM revenue (USD bn): $($fiscal2025ProForma + $ytd2026ProForma - $ytd2025ProForma)"
"P10 institutions: $([decimal]::Round($marketInstitutions))"
"P10 global noncash payments (bn): $([decimal]::Round($marketNoncash))"
"P10 global payments inclusive of cash (bn): $([decimal]::Round($marketPayments))"
"P10 issuer services market (USD bn): $([decimal]::Round($issuerServicesMarket,1))"

$sum = $restructuringProbability
foreach ($outcome in $outcomes) {
    $sum += [decimal]$outcome.Probability
    $legacy5 = Get-GrownAmount $startingLegacyBanking $outcome.Legacy1 5
    $issuer5 = Get-GrownAmount $startingIssuer $outcome.Issuer1 5
    $capital5 = Get-GrownAmount $startingCapitalMarkets $outcome.Capital1 5
    $legacy10 = Get-GrownAmount $legacy5 $outcome.Legacy2 5
    $issuer10 = Get-GrownAmount $issuer5 $outcome.Issuer2 5
    $capital10 = Get-GrownAmount $capital5 $outcome.Capital2 5
    [pscustomobject]@{
        ID=$outcome.ID; Probability=$outcome.Probability
        Period5=[decimal]::Round($legacy5 + $issuer5 + $capital5 + $corporateP5,2)
        Period10=[decimal]::Round($legacy10 + $issuer10 + $capital10 + $corporateP10,2)
        LegacyP10=[decimal]::Round($legacy10,2)
        IssuerP10=[decimal]::Round($issuer10,2)
        CapitalP10=[decimal]::Round($capital10,2)
        CoreSitesP10=[decimal]::Round($marketInstitutions * [decimal]$outcome.CoreShare)
        CoreSharePct=100 * [decimal]$outcome.CoreShare
        IssuerVolumeBn=$outcome.IssuerTransactions
        IssuerSharePct=[decimal]::Round(([decimal]100 * [decimal]$outcome.IssuerTransactions) / $marketPayments,2)
        IssuerServicesDollarSharePct=[decimal]::Round(([decimal]100 * $issuer10) / $issuerServicesMarket,1)
    } | Format-List | Out-String
}
if ($sum -ne [decimal]1) { throw "Probabilities sum to $sum." }
"Probability sum: $sum"
