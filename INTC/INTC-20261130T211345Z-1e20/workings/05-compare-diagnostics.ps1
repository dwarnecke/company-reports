$ErrorActionPreference = 'Stop'

# External consensus is used only for the comparisons below.
# MarketScreener, Projected Income Statement, 30 Nov 2026, USD billions.
$marketQuarters = [ordered]@{
    Q426=@(15.619,.9795); Q127=@(15.373,1.009); Q227=@(16.348,1.517)
    Q327=@(17.918,2.199); Q427=@(19.089,2.569); Q128=@(18.878,2.326)
    Q228=@(19.954,2.777); Q328=@(21.332,3.388)
}
$marketAnnual = @{ FY26=@(61.721,-10.596); FY27=@(69.075,7.331); FY28=@(83.573,12.920) }
$q3FY28 = [datetime]'2028-09-30' # Intel allocated the extra week to Q1 in the last analogous 53-week year.
$q4FY28 = [datetime]'2028-12-30'

# Only disclosed method conventions, never outside earnings, targets or prices.
$vertexRate = [decimal]0.05
$vertexTaxAtEnd = [decimal]0.15
$vertexShares = [decimal]5.505
$vertexNetCash = [decimal]12.669
$moschRate = [decimal]0.07
$moschExitShares = [decimal]6.0
$dalalExitMultiple = [decimal]20
$dalalShares = [decimal]5.315

. "$PSScriptRoot/04-refute-recompute.ps1" | Out-Null
if ([decimal]121/(Get-Factor 0.10 2) -ne 100) { throw 'Known discount calculation failed.' }
$frozenBase = @($corrected)
[decimal]$weightsContinuing = 1-[decimal]$distress.P
[decimal]$startingWeighted = $bridge[-1].Weighted

[decimal]$q426Tail = ($fy26Close-$valuationDate).Days / [decimal]91
[decimal]$q427Tail = ($fy27Close-$valuationDate.AddYears(1)).Days / [decimal]91
[decimal]$q428Included = ($valuationDate.AddYears(2)-$q3FY28).Days / [decimal]($q4FY28-$q3FY28).Days
$marketQuarters.Q428 = @(
    ([decimal]$marketAnnual.FY28[0]-[decimal]$marketQuarters.Q128[0]-[decimal]$marketQuarters.Q228[0]-[decimal]$marketQuarters.Q328[0]),
    ([decimal]$marketAnnual.FY28[1]-[decimal]$marketQuarters.Q128[1]-[decimal]$marketQuarters.Q228[1]-[decimal]$marketQuarters.Q328[1])
)

function Get-MarketPeriodTotal {
    param([string[]]$Quarters, [decimal[]]$Weights, [int]$Metric)
    [decimal]$sum=0
    for ($index=0; $index -lt $Quarters.Count; $index++) { $sum += $Weights[$index]*[decimal]$marketQuarters[$Quarters[$index]][$Metric] }
    $sum
}

$qP1 = @('Q426','Q127','Q227','Q327','Q427')
$qP2 = @('Q427','Q128','Q228','Q328','Q428')
[decimal[]]$wP1 = @($q426Tail,1,1,1,(1-$q427Tail))
[decimal[]]$wP2 = @($q427Tail,1,1,1,$q428Included)
$consensusRows = for ($period=1; $period -le 2; $period++) {
    $periodQuarters = $qP1
    $portion = $wP1
    if ($period -eq 2) { $periodQuarters=$qP2; $portion=$wP2 }
    [decimal]$streetSales = Get-MarketPeriodTotal $periodQuarters $portion 0
    [decimal]$streetIncome = Get-MarketPeriodTotal $periodQuarters $portion 1
    [decimal]$weightedSales=0
    [decimal]$weightedIncome=0
    foreach ($run in $frozenBase) {
        $weightedSales += $run.Weight*$run.Rows[$period-1].Sales
        $weightedIncome += $run.Weight*$run.Rows[$period-1].NI
    }
    $lead = $frozenBase[1].Rows[$period-1]
    [decimal]$gap = $streetIncome-$lead.NI
    [decimal]$scale = ($streetSales-$lead.Sales)*$lead.NI/$lead.Sales
    [pscustomobject][ordered]@{
        Period=$period; ConsensusSales=$streetSales; ConsensusNI=$streetIncome; ConsensusEPS=$streetIncome/$independentShares
        ModelWeightedSalesSubtotal=$weightedSales; ModelWeightedIncomeSubtotal=$weightedIncome
        ModelConditionalSales=$weightedSales/$weightsContinuing; ModelConditionalNI=$weightedIncome/$weightsContinuing
        ModelConditionalEPS=$weightedIncome/$weightsContinuing/$independentShares
        BSales=$lead.Sales; BNI=$lead.NI; BEPS=$lead.NI/$independentShares; BNetMargin=$lead.NI/$lead.Sales
        IncomeGap=$gap; Scale=$scale; BasisPlusMargin=$gap-$scale
    }
}
$consensusRows | Format-List
[pscustomobject]@{ Q426Tail=$q426Tail; Q427Tail=$q427Tail; Q428Included=$q428Included; Q428Sales=$marketQuarters.Q428[0]; Q428Income=$marketQuarters.Q428[1] } | Format-List

function Measure-Convention {
    param(
        [object[]]$Runs, [decimal]$Rate,
        [ValidateSet('Equity','Firm')][string]$Basis='Equity',
        [ValidateSet('Gordon','FlatP10','ExitOnly','EarlyMultiple')][string]$TerminalMode='Gordon',
        [decimal]$ShareCount=$independentShares,
        [switch]$UseVertexNetCash,
        [switch]$UseVertexTaxAtEnd,
        [decimal]$ExitShares=0
    )
    [decimal]$total=0
    foreach ($run in $Runs) {
        $spec = $case[$run.ID]
        [decimal]$g = $spec.G
        [decimal]$explicitPV=0
        [decimal]$finalFlow=0
        foreach ($row in $run.Rows) {
            [decimal]$flow = $row.Owner
            if ($Basis -eq 'Firm') {
                [decimal]$unleveredTax=[math]::Max([decimal]$spec.TaxFloor[$row.P-1],$row.EBIT*[decimal]$spec.TaxRate[$row.P-1]-[decimal]$spec.Credit[$row.P-1])
                if ($UseVertexTaxAtEnd -and $row.P -eq 10) { $unleveredTax=$row.EBIT*$vertexTaxAtEnd }
                $flow=$row.EBIT-$unleveredTax-[decimal]$spec.Nci[$row.P-1]-$row.Investment
            }
            $finalFlow=$flow
            if ($TerminalMode -eq 'ExitOnly' -or ($TerminalMode -eq 'EarlyMultiple' -and $row.P -gt 3)) { continue }
            $explicitPV += $flow/(Get-Factor $Rate $row.P)
        }
        [decimal]$cashAtStart = $run.Excess
        if ($Basis -eq 'Firm') { $cashAtStart -= $independentDebt }
        if ($UseVertexNetCash) { $cashAtStart=$vertexNetCash }
        [decimal]$terminalFlow = $run.P11Owner
        if ($Basis -eq 'Firm') {
            [decimal]$ebit11=$run.Rows[-1].EBIT*(1+$g)
            [decimal]$operatingTax=$spec.TaxRate[-1]
            if ($UseVertexTaxAtEnd) { $operatingTax=$vertexTaxAtEnd }
            [decimal]$unleveredNI=$ebit11*(1-$operatingTax)-[decimal]$spec.Nci[-1]*(1+$g)
            $terminalFlow=$unleveredNI-($g/$run.R)*$ebit11*(1-$operatingTax)
        }
        [decimal]$terminal = $terminalFlow/($Rate-$g)
        $terminalYear=10
        if ($TerminalMode -eq 'FlatP10') { $terminal=$finalFlow/$Rate }
        if ($TerminalMode -eq 'EarlyMultiple') { $terminal=$run.Rows[2].NI*$dalalExitMultiple; $terminalYear=3 }
        [decimal]$denomTerminal=$ShareCount
        if ($ExitShares -gt 0) { $denomTerminal=$ExitShares }
        [decimal]$unfloored=($explicitPV+$cashAtStart)/$ShareCount+$terminal/(Get-Factor $Rate $terminalYear)/$denomTerminal
        $total += $run.Weight*[math]::Max([decimal]0,$unfloored)
    }
    $total
}

# Keep the corrected Altera schedule while re-discounting it in the rate-only steps.
function Get-RepricedCash {
    param([decimal]$Rate)
    [decimal]$oldPV=([decimal]0.500-$changes.AlteraLongPayable)/(Get-Factor $discount 2)-$changes.AlteraCurrentPayable/(Get-Factor $discount 1)
    [decimal]$newPV=([decimal]0.500-$changes.AlteraLongPayable)/(Get-Factor $Rate 2)-$changes.AlteraCurrentPayable/(Get-Factor $Rate 1)
    foreach ($run in $frozenBase) {
        $copied = $run.PSObject.Copy()
        $copied.Excess += $newPV-$oldPV
        $copied
    }
}

if ([math]::Abs((Measure-Convention $frozenBase $discount)-$startingWeighted) -gt [decimal]0.000000001) { throw 'Compare bridge starting point failed.' }
$vertex = @(Get-RepricedCash $vertexRate)
$mosch = @(Get-RepricedCash $moschRate)

# Diagnostic no-moat runs keep historical evidence, path margins, discount rate and weights.
$originalR=$changes.X86Return
$changes.X86Return=$discount
$morningstarNoMoat = @(foreach ($id in 'A','B','C','D') { Measure-IndependentCase $id $discount 5 })
$changes.X86Return=$originalR

$bridges = [ordered]@{
    Morningstar=[ordered]@{
        FirmBasis=(Measure-Convention $frozenBase $discount -Basis Firm)
        NoMoat=(Measure-Convention $morningstarNoMoat $discount -Basis Firm)
    }
    VertexUno=[ordered]@{
        Rate=(Measure-Convention $vertex $vertexRate)
        FirmBasis=(Measure-Convention $vertex $vertexRate -Basis Firm)
        NetCash=(Measure-Convention $vertex $vertexRate -Basis Firm -UseVertexNetCash)
        EndTax=(Measure-Convention $vertex $vertexRate -Basis Firm -UseVertexNetCash -UseVertexTaxAtEnd)
        FlatP10=(Measure-Convention $vertex $vertexRate -Basis Firm -UseVertexNetCash -UseVertexTaxAtEnd -TerminalMode FlatP10)
        Shares=(Measure-Convention $vertex $vertexRate -Basis Firm -UseVertexNetCash -UseVertexTaxAtEnd -TerminalMode FlatP10 -ShareCount $vertexShares)
    }
    Moschovakis=[ordered]@{
        Rate=(Measure-Convention $mosch $moschRate)
        ExitOnly=(Measure-Convention $mosch $moschRate -TerminalMode ExitOnly)
        DiluteAtExit=(Measure-Convention $mosch $moschRate -TerminalMode ExitOnly -ExitShares $moschExitShares)
    }
    DalalBytes=[ordered]@{
        ExitMultiple=(Measure-Convention $frozenBase $discount -TerminalMode EarlyMultiple)
        ExitShares=(Measure-Convention $frozenBase $discount -TerminalMode EarlyMultiple -ExitShares $dalalShares)
    }
}

foreach ($source in $bridges.GetEnumerator()) {
    [decimal]$prior=$startingWeighted
    foreach ($step in $source.Value.GetEnumerator()) {
        [pscustomobject][ordered]@{Source=$source.Key; Step=$step.Key; Effect=$step.Value-$prior; Diagnostic=$step.Value}
        $prior=$step.Value
    }
}
