Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Load the independently corrected schedules and common decimal helpers.
. "$PSScriptRoot\04-refute-audit.ps1" | Out-Null

# Outside inputs, USD millions except per-share values.
# S&P Global Market Intelligence consensus, displayed by Simply Wall St,
# data timestamp 2026-11-10 22:41 UTC.
$Consensus = @{
    FY27 = [pscustomobject]@{ End=[datetime]'2027-06-30'; Revenue=(D '2389'); NetIncome=(D '-955.16') }
    FY28 = [pscustomobject]@{ End=[datetime]'2028-06-30'; Revenue=(D '7325'); NetIncome=(D '-726') }
    FY29 = [pscustomobject]@{ End=[datetime]'2029-06-30'; Revenue=(D '14841'); NetIncome=(D '997') }
}
$Morningstar = [pscustomobject]@{
    FY27Revenue = D '2759.04'
    FY27NetIncome = D '-1583.52'
    ReportedEPS = D '-3.75'
    QuantFairValue = D '33.55'
}

function Prorate-FiscalYear {
    param([decimal]$Amount,[int]$Days,[int]$DaysInFiscalYear)
    $Amount * ([decimal]$Days / [decimal]$DaysInFiscalYear)
}

# Period 1: 2026-11-12 through 2027-11-11: 231 days of FY27 + 134 days of FY28.
# Period 2: 2027-11-12 through 2028-11-11: 232 days of FY28 + 134 days of FY29.
$Weights = @(
    [pscustomobject]@{ Period=1; End='2027-11-11'; A='FY27'; DaysA=231; DenA=365; B='FY28'; DaysB=134; DenB=366 },
    [pscustomobject]@{ Period=2; End='2028-11-11'; A='FY28'; DaysA=232; DenA=366; B='FY29'; DaysB=134; DenB=365 }
)

$Rebased = foreach ($w in $Weights) {
    $a = $Consensus[$w.A]
    $b = $Consensus[$w.B]
    $revenue = (Prorate-FiscalYear $a.Revenue $w.DaysA $w.DenA) + (Prorate-FiscalYear $b.Revenue $w.DaysB $w.DenB)
    $netIncome = (Prorate-FiscalYear $a.NetIncome $w.DaysA $w.DenA) + (Prorate-FiscalYear $b.NetIncome $w.DaysB $w.DenB)
    [pscustomobject]@{ Period=$w.Period; End=$w.End; Revenue=$revenue; NetIncome=$netIncome; EPS=($netIncome/$Shares) }
}

$WeightedModel = foreach ($periodIndex in 0,1) {
    $revenue = D '0'
    $netIncome = D '0'
    foreach ($o in $Outcomes) {
        $revenue += $o.Probability * $Corrected[$o.Id].Rows[$periodIndex].Revenue
        $netIncome += $o.Probability * $Corrected[$o.Id].Rows[$periodIndex].NetIncome
    }
    [pscustomobject]@{ Period=($periodIndex+1); Revenue=$revenue; NetIncome=$netIncome; EPS=($netIncome/$Shares) }
}

$S2Model = foreach ($periodIndex in 0,1) {
    $x = $Corrected['S2'].Rows[$periodIndex]
    [pscustomobject]@{ Period=($periodIndex+1); Revenue=$x.Revenue; NetIncome=$x.NetIncome; EPS=($x.NetIncome/$Shares); NetMargin=($x.NetIncome/$x.Revenue) }
}

$Gaps = foreach ($periodIndex in 0,1) {
    $c = $Rebased[$periodIndex]
    $m = $S2Model[$periodIndex]
    $gap = $c.NetIncome - $m.NetIncome
    $scale = ($c.Revenue - $m.Revenue) * $m.NetMargin
    $combinedBasisMargin = $gap - $scale
    [pscustomobject]@{
        Period=($periodIndex+1)
        Gap=$gap
        Scale=$scale
        CombinedBasisMargin=$combinedBasisMargin
        Check=($scale+$combinedBasisMargin-$gap)
    }
}

# Known arithmetic checks.
if ((D '1.25') + (D '2.75') -ne (D '4.00')) { throw 'Decimal arithmetic test failed.' }
foreach ($g in $Gaps) {
    if (Abs-Decimal $g.Check -gt (D '0.000000001')) { throw "Gap check failed for period $($g.Period)." }
}

Write-Output 'CONSENSUS REBASE (USD millions except EPS): Period|End|Revenue|Net income|EPS'
foreach ($x in $Rebased) { Write-Output "$($x.Period)|$($x.End)|$(F $x.Revenue 6)|$(F $x.NetIncome 6)|$(F $x.EPS 6)" }
Write-Output 'PROBABILITY-WEIGHTED MODEL: Period|Revenue|Net income|EPS'
foreach ($x in $WeightedModel) { Write-Output "$($x.Period)|$(F $x.Revenue 6)|$(F $x.NetIncome 6)|$(F $x.EPS 6)" }
Write-Output 'HIGHEST-PROBABILITY OUTCOME S2: Period|Revenue|Net income|EPS|Net margin'
foreach ($x in $S2Model) { Write-Output "$($x.Period)|$(F $x.Revenue 6)|$(F $x.NetIncome 6)|$(F $x.EPS 6)|$(F $x.NetMargin 9)" }
Write-Output 'CONSENSUS LESS S2 NET-INCOME GAP: Period|Gap|Scale|Combined basis-plus-margin residual|Check'
foreach ($x in $Gaps) { Write-Output "$($x.Period)|$(F $x.Gap 6)|$(F $x.Scale 6)|$(F $x.CombinedBasisMargin 6)|$(F $x.Check 12)" }
Write-Output "S&P FY27 EPS ON MODEL SHARES: $(F ($Consensus.FY27.NetIncome/$Shares) 6)"
Write-Output "MORNINGSTAR FY27 EPS ON MODEL SHARES: $(F ($Morningstar.FY27NetIncome/$Shares) 6); reported=$(F $Morningstar.ReportedEPS 2)"
Write-Output "MORNINGSTAR IMPLIED EPS DENOMINATOR: $(F ((-$Morningstar.FY27NetIncome)/(-$Morningstar.ReportedEPS)) 6) million; EPS rebase effect=$(F (($Morningstar.FY27NetIncome/$Shares)-$Morningstar.ReportedEPS) 6)"
Write-Output "MORNINGSTAR LESS S&P FY27: revenue=$(F ($Morningstar.FY27Revenue-$Consensus.FY27.Revenue) 3); net income=$(F ($Morningstar.FY27NetIncome-$Consensus.FY27.NetIncome) 3)"
Write-Output "MORNINGSTAR QUANT FAIR VALUE LESS CORRECTED SCENARIO VALUE: $(F ($Morningstar.QuantFairValue-$WeightedCorrected) 6)"
Write-Output "CORRECTED SCENARIO VALUE: $(F $WeightedCorrected 6)"
