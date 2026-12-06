param([switch]$Save)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# MarketScreener > Finances > Projected Income Statement and quarterly rows.
# Retrieved 2026-12-04. USD billions, estimates as displayed on the date.
$fiscal27 = @{Revenue=[decimal]29.037; Income=[decimal]8.204; FCF=[decimal]11.280; EPS=[decimal]21.43}
$fiscal28 = @{Revenue=[decimal]31.232; Income=[decimal]9.129; FCF=[decimal]12.239; EPS=[decimal]24.36}
$firstQuarter27 = @{Revenue=[decimal]7.070; Income=[decimal]2.028; Days=98}
$firstQuarter28 = @{Revenue=[decimal]7.571; Income=[decimal]2.157; Days=91}
# FY29 Q1 is undisclosed. For three days only, carry forward the FY28 Q1 daily rate.
$firstQuarter29 = $firstQuarter28
$commonShares = [decimal]0.3897
$cashTaxCredit = [decimal]0.035
$p1Date = [datetime]'2027-12-04'
$p2Date = [datetime]'2028-12-04'
$fiscal27End = [datetime]'2027-12-03'
$fiscal28End = [datetime]'2028-12-01'
$auditDate = [datetime]'2026-12-04'
$fiscal26End = [datetime]'2026-11-27'
$dropped27 = ($auditDate-$fiscal26End).Days
$added28 = ($p1Date-$fiscal27End).Days
$added29 = ($p2Date-$fiscal28End).Days
if ($dropped27 -ne 7 -or $added28 -ne 1 -or $added29 -ne 3) { throw 'Date stub check' }
if (([decimal]100 / 50) -ne 2) { throw 'Arithmetic control' }

$periodConsensus = @(
    [pscustomobject]@{
        P=1
        Revenue=$fiscal27.Revenue - $dropped27*$firstQuarter27.Revenue/$firstQuarter27.Days + $added28*$firstQuarter28.Revenue/$firstQuarter28.Days
        Income=$fiscal27.Income - $dropped27*$firstQuarter27.Income/$firstQuarter27.Days + $added28*$firstQuarter28.Income/$firstQuarter28.Days
    }
    [pscustomobject]@{
        P=2
        Revenue=$fiscal28.Revenue - $added28*$firstQuarter28.Revenue/$firstQuarter28.Days + $added29*$firstQuarter29.Revenue/$firstQuarter29.Days
        Income=$fiscal28.Income - $added28*$firstQuarter28.Income/$firstQuarter28.Days + $added29*$firstQuarter29.Income/$firstQuarter29.Days
    }
)
$cases = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$annual = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-annual.csv')
$gaps = [System.Collections.Generic.List[object]]::new()
$series = foreach ($estimate in $periodConsensus) {
    $period = $estimate.P
    $weightedRevenue = [decimal]0
    $weightedNI = [decimal]0
    $weightedOwner = [decimal]0
    foreach ($case in $cases) {
        if ($case.ID -eq 'F') { continue }
        $line = $annual | Where-Object { $_.ID -eq $case.ID -and [int]$_.P -eq $period }
        $weightedRevenue += [decimal]$line.Revenue * [decimal]$case.Probability
        $weightedNI += [decimal]$line.NI * [decimal]$case.Probability
        $weightedOwner += [decimal]$line.Owner * [decimal]$case.Probability
    }
    $modal = $annual | Where-Object { $_.ID -eq 'B' -and [int]$_.P -eq $period }
    $gap = $estimate.Income - [decimal]$modal.NI
    $scale = ($estimate.Revenue - [decimal]$modal.Revenue) * ([decimal]$modal.NI / [decimal]$modal.Revenue)
    $disclosedBasis = -$cashTaxCredit
    $unresolved = $gap - $scale - $disclosedBasis
    $gaps.Add([pscustomobject]@{P=$period; Gap=$gap; KnownBasis=$disclosedBasis; Scale=$scale; MarginPlusUnknownBasis=$unresolved})

    [pscustomobject]@{P=$period; Series='MarketScreener rebased'; Revenue=$estimate.Revenue; NetIncome=$estimate.Income; EPS=$estimate.Income/$commonShares; Owner=$null}
    [pscustomobject]@{P=$period; Series='Probability-weighted A-E contribution'; Revenue=$weightedRevenue; NetIncome=$weightedNI; EPS=$weightedNI/$commonShares; Owner=$weightedOwner}
    [pscustomobject]@{P=$period; Series='Professional Toolkit'; Revenue=[decimal]$modal.Revenue; NetIncome=[decimal]$modal.NI; EPS=[decimal]$modal.NI/$commonShares; Owner=[decimal]$modal.Owner}
}

if ($Save) {
    $series | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-consensus.csv')
    $gaps | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-gaps.csv')
}

$series | Format-Table -AutoSize
$gaps | Format-Table -AutoSize
