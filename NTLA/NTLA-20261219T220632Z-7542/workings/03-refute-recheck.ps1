$ErrorActionPreference='Stop'

$shares=[decimal]'146.638568'
$excess=[decimal]'478.22378260869565217391304348'
$r=[decimal]'0.0960'
$g=[decimal]'0.0200'
$debtShare=[decimal]'0.6671522675449708639473017482'
$tolerance=[decimal]'0.000000001'
$printedWeighted=[decimal]'14.12'
$stages=@{1='F1';2='F2';3='F3';4='F4';5='F5';6='F8'}
$valuation=Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$annual=Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$changes=Import-Csv (Join-Path $PSScriptRoot '03-refute-changes.csv')
$json=Get-Content (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Raw | ConvertFrom-Json

function Confirm-Near([decimal]$actual,[decimal]$expected,[string]$check) {
    if ([math]::Abs($actual-$expected) -gt $tolerance) {throw "$check failed, actual $actual versus expected $expected"}
}

if ($json.Count -ne $valuation.Count -or $json.Count -ne 7 -or $annual.Count -ne 60) {throw 'Expected seven outcomes and sixty annual rows.'}
[decimal]$probability=0
[decimal]$weighted=0
foreach ($i in 0..6) {
    $case=$valuation[$i]
    $output=$json[$i]
    $id=$case.ID
    if (($output.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or $output.name -cne $case.Name) {throw "Output shape or name failed for $id"}
    Confirm-Near $output.probability $case.Probability "Probability for $id"
    Confirm-Near $output.fair_value ([math]::Round([decimal]$case.Value,2)) "Output value for $id"
    $probability+=[decimal]$output.probability
    $weighted+=[decimal]$output.probability*[decimal]$output.fair_value
    $log=@($changes | Where-Object ID -eq $id)
    if ($log.Count -eq 0) {
        Confirm-Near $case.Value $case.Original "Unchanged value for $id"
    } else {
        Confirm-Near $log[0].Before $case.Original "Initial change for $id"
        Confirm-Near $log[-1].After $case.Value "Final change for $id"
        Confirm-Near $log[-1].AfterP $case.Probability "Final change probability for $id"
        foreach ($j in 0..($log.Count-1)) {
            if (!$stages.ContainsKey([int]$log[$j].Stage)) {throw "Unknown finding index for $id"}
            if ($j -gt 0) {
                Confirm-Near $log[$j-1].After $log[$j].Before "Consecutive values for $id"
                Confirm-Near $log[$j-1].AfterP $log[$j].BeforeP "Consecutive probabilities for $id"
            }
        }
    }
    if ($id -eq 'G') {continue}
    $caseRows=@($annual | Where-Object ID -eq $id | Sort-Object {[int]$_.P})
    if ($caseRows.Count -ne 10) {throw "Period count failed for $id"}
    [decimal]$factor=1
    [decimal]$pv=0
    foreach ($line in $caseRows) {
        $factor*=1+$r
        $revenue=[decimal]$line.Hae+[decimal]$line.Cm+[decimal]$line.Pn+[decimal]$line.OtherRevenue
        $ebit=$revenue-[decimal]$line.Cogs-[decimal]$line.Rd-[decimal]$line.Ga-[decimal]$line.Partner
        $net=$ebit-[decimal]$line.Interest-[decimal]$line.Fees-[decimal]$line.Tax
        $ocf=$net+[decimal]$line.Dna-[decimal]$line.Capex-[decimal]$line.Working-[decimal]$line.Other+[decimal]$line.Borrowing
        Confirm-Near $revenue $line.Revenue "Revenue $id/$($line.P)"
        Confirm-Near $ebit $line.Ebit "EBIT $id/$($line.P)"
        Confirm-Near $net $line.Net "Net income $id/$($line.P)"
        Confirm-Near $ocf $line.OwnerCf "Owner cash flow $id/$($line.P)"
        Confirm-Near ([decimal]$line.Assets-[decimal]$line.Liabilities-[decimal]$line.Debt) $line.Equity "Balance sheet $id/$($line.P)"
        Confirm-Near ($ocf/$factor) $line.PV "Annual present value $id/$($line.P)"
        $pv+=$ocf/$factor
    }
    Confirm-Near $pv $case.PV "Explicit period present value $id"
    Confirm-Near (($g/$r)*[decimal]$case.Nopat) $case.TerminalInvestment "Terminal investment $id"
    Confirm-Near ($debtShare*[decimal]$case.TerminalInvestment) $case.TerminalBorrowing "Terminal borrowing $id"
    Confirm-Near ([decimal]$case.TerminalOwnerCf/($r-$g)/$factor+[decimal]$case.FinancingPV) $case.PVTerminal "Terminal value $id"
    Confirm-Near (($pv+[decimal]$case.PVTerminal+[decimal]$case.PVShield+$excess)/$shares) $case.Unfloored "Unfloored value $id"
}
Confirm-Near $probability 1 'Probability total'
Confirm-Near ([math]::Round($weighted,2)) $printedWeighted 'Weighted printed value'
"Verified 7 outcomes, 60 annual balances and cash flows, 6 terminal values, the changes, and the JSON. Printed weighted amount: $weighted, or $printedWeighted per share."
