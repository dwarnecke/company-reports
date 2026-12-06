$ErrorActionPreference = 'Stop'

# USD millions of principal, and cash price per $1,000 principal.
# Source: Humana Form 8-K dated November 16, 2026, Exhibit 99.2, final results table.
$tenderedSeries = @(
    @{ Maturity = '2027-02-03'; Before = 520.488; Accepted = 238.532; Price = 993.93 }
    @{ Maturity = '2027-03-15'; Before = 429.283; Accepted = 109.877; Price = 998.45 }
    @{ Maturity = '2028-03-01'; Before = 493.420; Accepted = 0; Price = 1005.77 }
    @{ Maturity = '2029-03-23'; Before = 528.559; Accepted = 388.310; Price = 965.64 }
    @{ Maturity = '2029-08-15'; Before = 339.623; Accepted = 172.052; Price = 945.78 }
    @{ Maturity = '2030-04-01'; Before = 500; Accepted = 210.634; Price = 982.91 }
    @{ Maturity = '2031-04-15'; Before = 1500; Accepted = 198.661; Price = 989.92 }
    @{ Maturity = '2032-02-03'; Before = 487.850; Accepted = 248.416; Price = 852.68 }
)
$septemberNotesCurrentCarrying = [decimal]949
$septemberNotesLongTermCarrying = [decimal]11555
$septemberFhlbAdvance = [decimal]100
$december2028OriginalPrincipal = [decimal]500

function Get-TenderCash([decimal]$principal, [decimal]$price) {
    return $principal * $price / [decimal]1000
}

if ((Get-TenderCash 10 990) -ne [decimal]9.9) {
    throw 'Known tender consideration calculation failed.'
}

$principalAccepted = [decimal]0
$tenderCash = [decimal]0
$results = foreach ($series in $tenderedSeries) {
    $accepted = [decimal]$series.Accepted
    $cash = Get-TenderCash $accepted $series.Price
    $principalAccepted += $accepted
    $tenderCash += $cash
    [pscustomobject]@{
        Maturity = $series.Maturity
        BeforePrincipal = [decimal]$series.Before
        AcceptedPrincipal = $accepted
        RemainingPrincipal = [decimal]$series.Before - $accepted
        CashBeforeAccruedInterest = $cash
    }
}
$results | Format-Table -AutoSize
[pscustomobject]@{
    SeptemberReportedDebt = $septemberNotesCurrentCarrying + $septemberNotesLongTermCarrying
    SeptemberDebtIncludingFhlb = $septemberNotesCurrentCarrying + $septemberNotesLongTermCarrying + $septemberFhlbAdvance
    TenderPrincipalAccepted = $principalAccepted
    TenderCashBeforeAccruedInterest = $tenderCash
    Remaining2027Principal = $results[0].RemainingPrincipal + $results[1].RemainingPrincipal
    Remaining2028PrincipalIncludingDecemberOriginalFace = $results[2].RemainingPrincipal + $december2028OriginalPrincipal
    Remaining2029Principal = $results[3].RemainingPrincipal + $results[4].RemainingPrincipal
} | Format-List
