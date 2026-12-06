# NBIS review-stage audit of the refute-stage corrections.
# Monetary values are USD millions except per-share figures.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D6([string]$x) { [decimal]::Parse($x,[Globalization.CultureInfo]::InvariantCulture) }
function N6([decimal]$x,[int]$places=4) { $x.ToString("F$places",[Globalization.CultureInfo]::InvariantCulture) }

$reviewDecimalTest=(D6 '1.25')+(D6 '2.75')
if ($reviewDecimalTest -ne (D6 '4')) { throw 'Decimal self-test failed.' }

# Load the driver arrays and independent refute functions while suppressing its report.
. "$PSScriptRoot\04-refute-recompute.ps1" | Out-Null

# Reproduce the published final context, then correct the one review-stage
# consistency issue: Oct. 1-Nov. 15 property depreciation must reduce in-service
# PP&E rather than construction in progress, while intangible amortization must
# reduce other invested capital rather than PP&E.
$published = $sets[3]
$reviewContext = New-AuditContext 'Review correction' $correctedStubWC 'PlacedInService' $customerFinanceRate
$stubTotalDA = (D6 '354.7')*((D6 '46')/(D6 '92'))
$stubPropertyDep = (D6 '344.7')*((D6 '46')/(D6 '92'))
$stubAmortization = $stubTotalDA-$stubPropertyDep
$reviewContext.OpeningPPE += $stubAmortization
$reviewContext.OpeningOther -= $stubAmortization
$reviewContext.InUsePPENet = ((D6 '8262.2')-(D6 '1420.7'))-$stubPropertyDep
$reviewContext.OpeningWIP = $reviewContext.OpeningPPE-$reviewContext.InUsePPENet
$reviewContext.OpeningIC = $reviewContext.OpeningPPE+$reviewContext.OpeningNWC+$reviewContext.OpeningOther
$review = Run-Set $reviewContext

# Structural and arithmetic checks.
$probabilities=@((D6 '0.24'),(D6 '0.46'),(D6 '0.22'),(D6 '0.08'))
$probabilityTotal=($probabilities | Measure-Object -Sum).Sum
if ([math]::Abs([double]($probabilityTotal-(D6 '1'))) -gt 1e-9) { throw 'Probability total failed.' }
if ($review.Values.Count -ne 4) { throw 'Outcome count failed.' }

# Balance and bridge checks are already exact inside Invoke-AuditDCF. Recheck
# discounting, terminal-value construction, and per-share conversion independently.
$df=D6 '1'
foreach ($v in $review.Values[0..2]) {
    [decimal]$pv=D6 '0'
    foreach ($row in $v.Rows) {
        $df=$df*((D6 '1')+$r)
        if ($row.PV -ne ($row.OwnerCash/$df)) { throw "$($v.Id) discounting failed." }
        $pv += $row.PV
    }
    if ($pv -ne $v.PVExplicit) { throw "$($v.Id) explicit PV failed." }
    $tvPV=($v.TerminalOwnerCash/($r-(@($o1,$o2,$o3) | Where-Object Id -eq $v.Id).TerminalGrowth))/$df
    if ([math]::Abs([double]($tvPV-$v.PVTerminal)) -gt 0.0000001) { throw "$($v.Id) terminal PV failed." }
    $expectedUnfloored=$v.PVExplicit+$v.PVTerminal+$review.Context.Excess
    if ($expectedUnfloored -ne $v.Unfloored) { throw "$($v.Id) equity sum failed." }
    if ($v.PerShare -ne ($v.Equity/$shares)) { throw "$($v.Id) per-share failed." }
    $df=D6 '1'
}

# Verify every sequential refute-stage effect against the rerun.
$expectedStageNames=@('Model reproduced','Correct prepayment stub','Correct depreciation start','Include customer financing cost')
for($i=0;$i -lt $sets.Count;$i++) {
    if($sets[$i].Context.Name -ne $expectedStageNames[$i]) { throw 'Change-log stage order failed.' }
}

$publishedValues=@($published.Values | ForEach-Object { $_.PerShare })
$reviewValues=@($review.Values | ForEach-Object { $_.PerShare })
$weightedFromOutcomes=D6 '0'
for($i=0;$i -lt 4;$i++) { $weightedFromOutcomes += $probabilities[$i]*$reviewValues[$i] }
if ($weightedFromOutcomes -ne $review.Weighted) { throw 'Weighted value failed.' }
$publishedWeighted=$published.Weighted
$weightedEffect=$review.Weighted-$publishedWeighted

# Independent O4 event-timing and recovery check from the stated drivers.
$o4Event=D6 '0.5'; $o4DA=D6 '1000'; $o4EBIT=(D6 '-600')-(D6 '180')-$o4DA
$o4CustomerCost=(D6 '9409.2')*$review.Context.CustomerFinanceRate*$o4Event
$o4NI=$o4EBIT-$o4CustomerCost-$review.Context.Debt*(D6 '0.045')*$o4Event
$o4OwnerCash=$o4NI+$o4DA-(D6 '6000')-(D6 '-2000')-(D6 '300')
$o4LiqPPE=$review.Context.OpeningPPE+(D6 '6000')-$o4DA
$o4Cash=(D6 '7425.6')+$review.Context.StubOwnerCash+(D6 '1215.5')
$o4AR=(D6 '4039.9')*(D6 '0.75'); $o4PPERecovery=$o4LiqPPE*(D6 '0.45'); $o4Invest=(D6 '1603.9')*(D6 '0.70')
$o4OtherBase=(D6 '38744.1')-(D6 '7425.6')-(D6 '1215.5')-(D6 '4039.9')-(D6 '19341.9')-(D6 '1603.9')
$o4OtherRecovery=($o4OtherBase+(D6 '300'))*(D6 '0.30')
$o4Gross=$o4Cash+$o4AR+$o4PPERecovery+$o4Invest+$o4OtherRecovery
$o4Claims=(D6 '16478')+((D6 '9409.2')-(D6 '-2000'))+(D6 '1768.8')+(D6 '779')+(D6 '228.7')+(D6 '68.4')+$o4Gross*(D6 '0.10')
$o4Unfloored=($o4OwnerCash+$o4Gross-$o4Claims)/(SqrtD ((D6 '1')+$r))
if ($o4Unfloored -ne $review.Values[3].Unfloored) { throw 'O4 event valuation failed.' }

# Baseline values touched by the applied findings still reproduce.
if (($ttm.Revenue -ne (D6 '2189.8')) -or ($ttm.NetIncome -ne (D6 '124.5')) -or
    ($ttm.DA -ne (D6 '1021.0')) -or ($ttm.Capex -ne (D6 '17486.7')) -or
    ($ttm.WCInvestment -ne (D6 '-4172.1')) -or ($ttm.SBC -ne (D6 '221.4'))) {
    throw 'TTM baseline failed.'
}

# Build and parse the exact final JSON form. Fair values are rounded to cents.
$fv=@($reviewValues | ForEach-Object { [decimal]::Round($_,2,[MidpointRounding]::AwayFromZero) })
$json = "[`n"+
    "  {`"name`": `"Platform scale`", `"probability`": 0.24, `"fair_value`": $($fv[0].ToString('F2',[Globalization.CultureInfo]::InvariantCulture))},`n"+
    "  {`"name`": `"Contracted build`", `"probability`": 0.46, `"fair_value`": $($fv[1].ToString('F2',[Globalization.CultureInfo]::InvariantCulture))},`n"+
    "  {`"name`": `"Capacity trap`", `"probability`": 0.22, `"fair_value`": $($fv[2].ToString('F2',[Globalization.CultureInfo]::InvariantCulture))},`n"+
    "  {`"name`": `"Delivery break`", `"probability`": 0.08, `"fair_value`": $($fv[3].ToString('F2',[Globalization.CultureInfo]::InvariantCulture))}`n"+
    "]"
$parsed=$json | ConvertFrom-Json
if($parsed.Count -ne 4) { throw 'JSON count failed.' }
$allowed=@('name','probability','fair_value')
for($i=0;$i -lt 4;$i++) {
    $names=@($parsed[$i].PSObject.Properties.Name)
    if(($names.Count -ne 3) -or (@($names | Where-Object {$_ -notin $allowed}).Count -ne 0)) { throw 'JSON shape failed.' }
    if([decimal]$parsed[$i].probability -ne $probabilities[$i]) { throw 'JSON probability mismatch.' }
    if([decimal]$parsed[$i].fair_value -ne $fv[$i]) { throw 'JSON fair-value mismatch.' }
}

"Decimal self-test: $(N6 $reviewDecimalTest 2)"
"Stub total D&A / property depreciation / amortization: $(N6 $stubTotalDA 4) / $(N6 $stubPropertyDep 4) / $(N6 $stubAmortization 4)"
"Published in-service / WIP: $(N6 $published.Context.InUsePPENet 4) / $(N6 $published.Context.OpeningWIP 4)"
"Corrected in-service / WIP: $(N6 $review.Context.InUsePPENet 4) / $(N6 $review.Context.OpeningWIP 4)"
"Probability total: $(N6 $probabilityTotal 10)"
"Published weighted: $(N6 $publishedWeighted 10); review weighted: $(N6 $review.Weighted 10); effect $(N6 $weightedEffect 10); rounded review $(N6 ([decimal]::Round($review.Weighted,2,[MidpointRounding]::AwayFromZero)) 2)"
"O4 independent event-value check: unfloored/share $(N6 ($o4Unfloored/$shares) 6); reported/share $(N6 $review.Values[3].PerShare 2)"
''
'|Outcome|Published reported|Review reported|Published unfloored|Review unfloored|Reported effect|Unfloored effect|'
'|---|---:|---:|---:|---:|---:|---:|'
for($i=0;$i -lt 4;$i++) {
    $a=$published.Values[$i];$b=$review.Values[$i]
    "|$($a.Id)|$(N6 $a.PerShare 6)|$(N6 $b.PerShare 6)|$(N6 $a.UnflooredPerShare 6)|$(N6 $b.UnflooredPerShare 6)|$(N6 ($b.PerShare-$a.PerShare) 6)|$(N6 ($b.UnflooredPerShare-$a.UnflooredPerShare) 6)|"
}
''
'|Finding|Outcome|Before|After|Effect|'
'|---|---|---:|---:|---:|'
for($s=1;$s -lt $sets.Count;$s++) {
    for($i=0;$i -lt 4;$i++) {
        $before=$sets[$s-1].Values[$i].UnflooredPerShare;$after=$sets[$s].Values[$i].UnflooredPerShare
        "|R$s|$($sets[$s].Values[$i].Id)|$(N6 $before 6)|$(N6 $after 6)|$(N6 ($after-$before) 6)|"
    }
}
''
'Corrected changed schedules:'
foreach($v in $review.Values[0..2]) {
    "## $($v.Id)"
    '|Period end|Revenue|D&A|Customer-funding cost|Debt interest|Net income|Capex|WC investment|Other reinvestment|Net borrowing|Owner cash|PV owner cash|Ending IC|Ending debt|'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach($x in $v.Rows) {
        $date=([datetime]'2026-11-15').AddYears($x.Period).ToString('yyyy-MM-dd')
        "|$date|$(N6 $x.Revenue 2)|$(N6 $x.DA 2)|$(N6 $x.CustomerFundingCost 2)|$(N6 $x.DebtInterest 2)|$(N6 $x.NetIncome 2)|$(N6 $x.Capex 2)|$(N6 $x.WCInvestment 2)|$(N6 $x.OtherReinvestment 2)|$(N6 $x.NetBorrowing 2)|$(N6 $x.OwnerCash 2)|$(N6 $x.PV 2)|$(N6 $x.EndingIC 2)|$(N6 $x.EndingDebt 2)|"
    }
    "Terminal: revenue $(N6 $v.TerminalRevenue 2); D&A $(N6 $v.TerminalDA 2); customer-funding cost $(N6 $v.TerminalCustomerFundingCost 2); capex $(N6 $v.TerminalCapex 2); WC investment $(N6 $v.TerminalWC 2); other reinvestment $(N6 $v.TerminalOther 2); net investment $(N6 $v.TerminalNetInvestment 2); owner cash $(N6 $v.TerminalOwnerCash 2); explicit PV $(N6 $v.PVExplicit 2); terminal PV $(N6 $v.PVTerminal 2); unfloored/share $(N6 $v.UnflooredPerShare 6); reported/share $(N6 $v.PerShare 6)."
}
''
'JSON:'
$json
