$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '03-refute-rebuild.ps1')

# Consensus is a separate diagnostic. MarketScreener, annual income statement and EPS,
# 18 December 2026 snapshot, retrieved 21 December. Amounts USD millions.
$consRevenue = @(4526.0,7231.0,10629.0)
$consNetIncome = @(830.7,1510.0,2235.0)
$consVendorEps = @(2.649,4.665,6.883)
$filedNineMonthCommon = 517.214
$q3Revenue = 1235.837
$newAProbability = [decimal]0.30
$newHProbability = [decimal]0.05
$penmarkValues = @(22.52,76.63,160.98,81.48)
$penmarkRollRate = .1532
$penmarkDate = [datetime]'2026-11-20'
$bullBaseEps = 7.04
$bullShares = 330.0
$bullMultiple = 30.0
$bullDiscount = .10
$bullDate = [datetime]'2026-12-01'
$centralMarketTwh10 = 1350.0
$historicalTtmRevenue = 3830.0
$nineMonthCfo = 272.895
$nineMonthCapex = 231.310
$nineMonthDeferredRevenueAndDepositFlow = 610.565

function Money([double]$amount) {
    return [decimal][Math]::Round($amount,2,[MidpointRounding]::AwayFromZero)
}

function Write-Table([string]$filename,[string[]]$headers,$rows) {
    $lines = [System.Collections.Generic.List[string]]::new()
    $lines.Add('| ' + ($headers -join ' | ') + ' |')
    $lines.Add('| ' + (($headers | ForEach-Object {'---'}) -join ' | ') + ' |')
    foreach ($row in $rows) { $lines.Add('| ' + ($row -join ' | ') + ' |') }
    $lines | Set-Content -LiteralPath (Join-Path $PSScriptRoot $filename) -Encoding utf8
}

$old = @{}
foreach ($row in (Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-outcome-values.csv'))) { $old[$row.ID]=$row }
$values = [ordered]@{}
foreach ($state in $states) {
    $case=$state.Case
    $p0=[decimal]0
    $v0=$null
    if ($old.ContainsKey($case.ID)) {
        $p0=[decimal]$old[$case.ID].Probability
        $v0=Money ([double]$old[$case.ID].Value)
        if ([Math]::Abs([double]$old[$case.ID].Value-$state.Previous.Value) -gt .02) {
            throw "Rebuild differs unexpectedly at $($case.ID)."
        }
    }
    $p=$p0
    if ($case.ID -eq 'A') { $p=$newAProbability }
    if ($case.ID -eq 'H') { $p=$newHProbability }
    $values[[string]$case.ID]=[pscustomobject]@{ID=$case.ID;Name=$case.Name;P0=$p0;P=$p;Old=$v0;Numeric=(Money $state.Previous.Value);AfterF1=(Money $state.Interest.Value);Final=(Money $state.Corrected.Value);State=$state}
}
$distress=Liquidation $rate
$values['G']=[pscustomobject]@{ID='G';Name=$restructuring.Name;P0=[decimal]0.05;P=[decimal]0.05;Old=[decimal]0;Numeric=[decimal]0;AfterF1=[decimal]0;Final=(Money $distress.Value);State=$null}
$display=@($values.Values | Sort-Object ID)
$probabilities=[decimal]0
$before=[decimal]0
$numericFix=[decimal]0
$terminalFix=[decimal]0
$taxFix=[decimal]0
$final=[decimal]0
$logging=[System.Collections.Generic.List[object]]::new()
foreach ($row in $display) {
    $probabilities+=$row.P
    $before+=$row.P0*$row.Old
    $numericFix+=$row.P0*$row.Numeric
    $terminalFix+=$row.P0*$row.AfterF1
    $taxFix+=$row.P0*$row.Final
    $final+=$row.P*$row.Final
    if ($row.P0 -gt 0 -and $row.Old -ne $row.Numeric) {
        $logging.Add(@('F3',$row.ID,('{0:0.00} → {0:0.00}' -f $row.P0),('${0:0.00} → ${1:0.00}' -f $row.Old,$row.Numeric)))
    }
}
foreach ($row in $display) {
    if ($row.P0 -gt 0 -and $row.Numeric -ne $row.AfterF1) {
        $logging.Add(@('F1',$row.ID,('{0:0.00} → {0:0.00}' -f $row.P0),('${0:0.00} → ${1:0.00}' -f $row.Numeric,$row.AfterF1)))
    }
}
foreach ($row in $display) {
    if ($row.P0 -gt 0 -and $row.AfterF1 -ne $row.Final) {
        $logging.Add(@('F10',$row.ID,('{0:0.00} → {0:0.00}' -f $row.P0),('${0:0.00} → ${1:0.00}' -f $row.AfterF1,$row.Final)))
    }
}
foreach ($row in $display) {
    if ($row.P0 -ne $row.P) {
        $priceBefore='—'
        if ($row.P0 -gt 0) { $priceBefore='${0:0.00}' -f $row.Final }
        $logging.Add(@('F2',$row.ID,('{0:0.00} → {1:0.00}' -f $row.P0,$row.P),('{0} → ${1:0.00}' -f $priceBefore,$row.Final)))
    }
}
if ($probabilities -ne 1) { throw "Probability sum $probabilities from $($display | ForEach-Object { '{0}={1}' -f $_.ID,$_.P })" }
$numbersDelta=$numericFix-$before
$terminalDelta=$terminalFix-$numericFix
$taxDelta=$taxFix-$terminalFix
$scenarioDelta=$final-$taxFix
if ($numbersDelta+$terminalDelta+$taxDelta+$scenarioDelta -ne $final-$before) { throw 'Effects do not reconcile.' }
$outcomePath=Join-Path $PSScriptRoot '03-refute-outcomes.json'
$jsonLines=@($display | ForEach-Object { '  {{"name": "{0}", "probability": {1:0.00}, "fair_value": {2:0.00}}}' -f $_.Name,$_.P,$_.Final })
('[' + [Environment]::NewLine + ($jsonLines -join (','+[Environment]::NewLine)) + [Environment]::NewLine + ']') |
    Set-Content -LiteralPath $outcomePath -Encoding utf8
$check=Get-Content -LiteralPath $outcomePath -Raw | ConvertFrom-Json
$jsonValue=[decimal]0
for ($i=0; $i -lt $check.Count; $i++) {
    $item=$check[$i]
    $row=$display[$i]
    if ($item.name -ne $row.Name -or [decimal]$item.probability -ne $row.P -or [decimal]$item.fair_value -ne $row.Final) {
        throw 'JSON and outcome row disagree.'
    }
    $jsonValue+=[decimal]$item.probability*[decimal]$item.fair_value
}
if ($jsonValue -ne $final) { throw 'Weighted JSON and table value disagree.' }

$consP1Revenue=($consRevenue[0]-$nineMonthRevenue)*$stub+$consRevenue[1]*$fy27Weight
$consP1Ni=($consNetIncome[0]-$filedNineMonthCommon)*$stub+$consNetIncome[1]*$fy27Weight
$last27=[datetime]'2027-12-31'
$last28=[datetime]'2028-12-31'
$p2Fy27=($last27-$asOf.AddYears(1)).Days/($last27-$fiscalEnd).Days
$p2Fy28=($asOf.AddYears(2)-$last27).Days/($last28-$last27).Days
$consP2Revenue=$consRevenue[1]*$p2Fy27+$consRevenue[2]*$p2Fy28
$consP2Ni=$consNetIncome[1]*$p2Fy27+$consNetIncome[2]*$p2Fy28
$continuing=1-$values.G.P
$comparisons = for ($p=1; $p -le 2; $p++) {
    $consRev=@($consP1Revenue,$consP2Revenue)[$p-1]
    $consNi=@($consP1Ni,$consP2Ni)[$p-1]
    @($p,'Rebased consensus',('{0:N1}' -f $consRev),('{0:N1}' -f $consNi),('${0:0.00}' -f ($consNi/$shares)))
    $modelRev=0.0
    $modelNi=0.0
    foreach ($r in $display) {
        if ($null -eq $r.State) { continue }
        $annual=$r.State.Corrected.Rows[$p-1]
        $modelRev+=[double]($r.P/$continuing)*($annual.Rev-$annual.Oracle)
        $modelNi+=[double]($r.P/$continuing)*$annual.GAAP
    }
    @($p,'Weighted going concerns',('{0:N1}' -f $modelRev),('{0:N1}' -f $modelNi),('${0:0.00}' -f ($modelNi/$shares)))
    $a=$values.A.State.Corrected.Rows[$p-1]
    @($p,'A Recurring Bridge',('{0:N1}' -f ($a.Rev-$a.Oracle)),('{0:N1}' -f $a.GAAP),('${0:0.00}' -f ($a.GAAP/$shares)))
}
# Keep the rows as arrays when collecting them from the pipeline.
$comparisons = @(for ($i=0; $i -lt $comparisons.Count; $i+=5) { ,$comparisons[$i..($i+4)] })
Write-Table '03-refute-consensus.md' @('Period','Series','Revenue','Net income','EPS') $comparisons
$outcomes=@(foreach ($row in $display) { ,@($row.ID,$row.Name,('{0:0.00}' -f $row.P),('${0:0.00}' -f $row.Final)) })
Write-Table '03-refute-outcome-table.md' @('ID','Name','Probability','Per-share value') $outcomes
$markdownRows=Get-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcome-table.md') | Select-Object -Skip 2
$displayWeighted=[decimal]0
foreach ($line in $markdownRows) {
    $fields=$line.Trim('|').Split('|')
    $displayWeighted+=[decimal]$fields[2].Trim()*[decimal]$fields[3].Trim().TrimStart('$')
}
$weightedToCents=[Math]::Round($final,2,[MidpointRounding]::ToEven)
if ($displayWeighted -ne $jsonValue) { throw 'Printed Markdown and JSON weights differ.' }
$underlyingWeighted=0.0
foreach ($row in $display) {
    if ($null -ne $row.State) { $underlyingWeighted+=[double]$row.P*$row.State.Corrected.Value }
}
Write-Table '03-refute-change-log.md' @('Finding','ID','Probability before → after','Value before → after') $logging
$workings=@(foreach ($row in $display) {
    $reported='—'
    $replica='—'
    if ($row.P0 -gt 0) { $reported='${0:0.00}' -f $row.Old; $replica='${0:0.00}' -f $row.Numeric }
    ,@($row.ID,$reported,$replica,('${0:0.00}' -f $row.Final))
})
Write-Table '03-refute-workings-table.md' @('Outcome','Modeled value','Rebuilt on original terms','Recomputed value') $workings
$sensitivities=@(foreach ($row in $display) {
    $x=$row.State
    if ($null -eq $x) { ,@($row.ID,'$0.00','$0.00','$0.00','$0.00');continue }
    ,@($row.ID,('${0:0.00}' -f (Money $x.Lower.Value)),('${0:0.00}' -f (Money $x.Higher.Value)),
      ('${0:0.00}' -f (Money $x.NoDraw.Value)),('${0:0.00}' -f (Money $x.Peak.Value)))
})
Write-Table '03-refute-sensitivities.md' @('ID','Base −100 bp','Base +100 bp','Without new borrowing','Ratios held at the peak margin') $sensitivities

$schedule=@(foreach ($row in $display) {
    if ($null -eq $row.State) { continue }
    $t=$row.State.Corrected
    ,@($row.ID,($t.Rows.Count+1),('{0:N0}' -f $t.TerminalRevenue),('{0:N0}' -f $t.TerminalEBIT),('{0:N0}' -f $t.TerminalNOPAT),
    ('{0:N0}' -f $t.TerminalDebt),('{0:N0}' -f $t.TerminalInterest),('{0:N0}' -f $t.TerminalIncome),('{0:N0}' -f $t.TerminalInvestment),
    ('{0:N0}' -f $t.TerminalDraw),('{0:N0}' -f $t.TerminalOwner),('{0:N0}' -f $t.DebtCorrection),('{0:N0}' -f $t.OtherCorrection),('{0:N0}' -f $t.TaxCorrection),('{0:N0}' -f $t.ExplicitPV),('{0:N0}' -f $t.TerminalPV))
})
Write-Table '03-refute-terminal.md' @('ID','Terminal year','Revenue','EBIT','NOPAT','Opening debt','First interest','Common NI','Net investment','Draw','First FCFE','Debt interest PV Δ','JV/fee PV Δ','Tax PV Δ','Explicit PV','Terminal PV') $schedule

$mix=@(foreach ($row in $display) {
    if ($null -eq $row.State) { continue }
    $x=$row.State.Corrected.Rows
    $cs=$row.State.Case
    ,@($row.ID,('{0:N0}' -f ($x[0].Rev-$x[0].Oracle)),('{0:N0}' -f $x[0].MW),
      ('{0:N0} / {1:N0} ({2:+0.0%;-0.0%;0.0%})' -f $x[4].Rev,$cs.Size5,($x[4].Rev/$cs.Size5-1)),
      ('{0:N0} / {1:N0} ({2:+0.0%;-0.0%;0.0%})' -f $x[9].Rev,$cs.Size10,($x[9].Rev/$cs.Size10-1)),
      ('{0:P1}' -f $x[-1].Margin),('{0:P1}' -f $x[-1].Growth))
})
Write-Table '03-refute-size-check.md' @('ID','P1 reported revenue proxy','P1 MW','P5 revenue / size (gap)','P10 revenue / size (gap)','Last EBIT margin','Last growth') $mix

$precision=1
$h=@($values.H.State.Corrected.Rows)
$h | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-H-schedule.csv') -NoTypeInformation
function Write-Schedule([string]$filename,$rows,[string[]]$properties) {
    $rendered=@(foreach ($row in $rows) {
        $line=@(foreach ($property in $properties) {
            $point=$row.$property
            if ($property -in 'Margin','Growth') { '{0:P1}' -f $point }
            elseif ($property -eq 'P') { [string]$point }
            else { ('{0:N'+$precision+'}') -f $point }
        })
        ,$line
    })
    Write-Table $filename $properties $rendered
}
Write-Schedule '03-refute-H-operations.md' $h @('P','MW','ASP','Product','Install','Service','Power','Rev','PC','IC','SC','EC','RD','Sales','GA','SBC','EBIT','Margin')
Write-Schedule '03-refute-H-cash.md' $h @('P','Interest','Tax','NCI','Income','Capex','DA','WC','JVUse','Investment','Borrowing','Owner','PV')
Write-Schedule '03-refute-H-balance.md' $h @('P','NWC','PPE','JV','Debt','Assets','Liabilities','Equity')
Write-Schedule '03-refute-F-cash.md' $values.F.State.Corrected.Rows @('P','Accrual','Interest','Tax','Income','WC','Investment','Borrowing','Owner','Debt','NWC','Assets','Liabilities','Equity')

'Baseline {0:0.0000}. F3 {1:+0.0000;-0.0000;0.0000} F1 {2:+0.0000;-0.0000;0.0000} F10 {3:+0.0000;-0.0000;0.0000} F2 {4:+0.0000;-0.0000;0.0000}. Final {5:0.0000} => {6:0.00} (unrounded scenarios {7:0.0000000}).' -f $before,$numbersDelta,$terminalDelta,$taxDelta,$scenarioDelta,$final,$weightedToCents,$underlyingWeighted
$states | ForEach-Object { 'Terminal {0}: Section 163(j) PV {1:N3}, residual combined NOL {2:N3}' -f $_.Case.ID,$_.Corrected.TaxCorrection,$_.Corrected.ResidualNols }
'Annualized Q3 revenue {0:N2}, implied Q4 at midpoint annualized {1:N2}. Continuing weight {2:P0}.' -f ($q3Revenue*4),($q4Revenue*4),$continuing
'Penmark indicative roll {0} days at {1:P2}: {2}' -f ($asOf-$penmarkDate).Days,$penmarkRollRate,(($penmarkValues | ForEach-Object {'{0:0.00}' -f ($_*[Math]::Pow(1+$penmarkRollRate,($asOf-$penmarkDate).Days/365))}) -join ', ')
'Beating the Bull indicative base at run shares and date: {0:0.00}' -f ($bullBaseEps*$bullShares/$shares*$bullMultiple/(1+$bullDiscount)*[Math]::Pow(1+$bullDiscount,($asOf-$bullDate).Days/365))
'Fiscal consensus vendor EPS readings: {0}' -f ($consVendorEps -join ', ')
'9M cash flow after cash capex {0:N3}; excluding the full deferred revenue and deposit flow {1:N3}.' -f ($nineMonthCfo-$nineMonthCapex),($nineMonthCfo-$nineMonthCapex-$nineMonthDeferredRevenueAndDepositFlow)
'H P10 operating data-center GW {0:N2}, estimated market share {1:P2}, P0-P5 and P5-P10 CAGR {2:P2} and {3:P2}.' -f ($h[-1].LiveDC/1000),($h[-1].LiveDC*.85*8760/1e6/$centralMarketTwh10),([Math]::Pow($h[4].Rev/$historicalTtmRevenue,.2)-1),([Math]::Pow($h[-1].Rev/$h[4].Rev,.2)-1)
Get-Content -LiteralPath $outcomePath
