$ErrorActionPreference = 'Stop'

# Stage 07: presentation calculations from the corrected valuation schedules.
# Units are USD millions except shares and per-share values.

[decimal]$test = 100
[decimal]$testFactor = 1
1..2 | ForEach-Object { $testFactor *= (1 + [decimal]0.10) }
if (($test*$testFactor) -ne [decimal]121) { throw 'Decimal test failed.' }

. .\05-compare-consensus.ps1 | Out-Null

function Get-TerminalYear {
    param($case,$corrected)
    if ($case.Default) { return $null }
    [int]$j = $corrected.Rows.Count-1
    [decimal]$revenue = $corrected.Rows[$j].Revenue*(1+$g)
    [decimal]$da = $revenue*$case.DaRatio[$j]
    [decimal]$ebit = $revenue*($case.EbitdaMargin[$j]-$case.DaRatio[$j])
    [decimal]$interest = $corrected.Rows[$j].Debt*$case.InterestRate[$j]
    [decimal]$pretax = $ebit-$interest
    [decimal]$tax = if($pretax -gt 0){$pretax*[decimal]0.25}else{0}
    [decimal]$ni = $pretax-$tax
    [decimal]$capex = $revenue*$case.CapexRatio[$j]
    [decimal]$wc = ($revenue-$corrected.Rows[$j].Revenue)*$case.WcRate[$j]
    [decimal]$other = $revenue*$case.OtherRatio[$j]
    [decimal]$netInvestment = $capex-$da+$wc+$other
    [decimal]$borrow = $case.L*$netInvestment
    [decimal]$ownerCash = $ni+$da-$capex-$wc-$other+$borrow
    [decimal]$df = 1
    1..($corrected.Rows.Count+1) | ForEach-Object { $df *= (1+$r) }
    [pscustomobject]@{Revenue=$revenue;OwnerCash=$ownerCash;Margin=$ownerCash/$revenue;PV=$ownerCash/$df;NetInvestment=$netInvestment;Borrow=$borrow}
}

[decimal]$lowRate = $r-[decimal]0.01
[decimal]$highRate = $r+[decimal]0.01
[decimal]$weighted = 0
[decimal]$weightedLow = 0
[decimal]$weightedHigh = 0
[decimal]$weightedNoBorrowing = 0
$reportRows = @()
foreach ($bundle in $bundles) {
    $case = $bundle.Case
    $corrected = Invoke-Recompute -case $case -Corrected $true
    [decimal]$savedL = $case.L
    $case.L = 0
    $withoutBorrowing = Invoke-Recompute -case $case -Corrected $true
    $case.L = $savedL

    [decimal]$lowValue = Get-CaseValueFromRowsAtRate $case $corrected $lowRate
    [decimal]$highValue = Get-CaseValueFromRowsAtRate $case $corrected $highRate
    $terminal = Get-TerminalYear $case $corrected

    [decimal]$allocatedExplicit = $corrected.ExplicitPv*$corrected.Ownership
    [decimal]$allocatedTail = $corrected.TailPv0*$corrected.Ownership
    [decimal]$allocatedExcess = $corrected.Excess*$corrected.Ownership
    [decimal]$equity = $corrected.Value*$shares
    [decimal]$unflooredEquity = $corrected.Unfloored*$shares
    $weighted += $case.Probability*$corrected.Value
    $weightedLow += $case.Probability*$lowValue
    $weightedHigh += $case.Probability*$highValue
    $weightedNoBorrowing += $case.Probability*$withoutBorrowing.Value

    $reportRows += [pscustomobject]@{
        Case=$case; Result=$corrected; Terminal=$terminal
        LowValue=$lowValue; HighValue=$highValue; WithoutBorrowing=$withoutBorrowing.Value
        AllocatedExplicit=$allocatedExplicit; AllocatedTail=$allocatedTail
        AllocatedExcess=$allocatedExcess; Equity=$equity; UnflooredEquity=$unflooredEquity
    }
}

Write-Output ('Decimal test={0:F2}; rates={1:P2}/{2:P2}/{3:P2}; weighted={4:F9}' -f ($test*$testFactor),$lowRate,$r,$highRate,$weighted)
Write-Output ('Weighted sensitivities|minus100bp={0:F9}|plus100bp={1:F9}|noNewBorrowing={2:F9}' -f $weightedLow,$weightedHigh,$weightedNoBorrowing)
Write-Output 'BRIDGE'
foreach ($x in $reportRows) {
    Write-Output ('{0}|explicit={1:F6}|tail={2:F6}|excess={3:F6}|equity={4:F6}|unflooredEquity={5:F6}|value={6:F6}' -f $x.Case.Id,$x.AllocatedExplicit,$x.AllocatedTail,$x.AllocatedExcess,$x.Equity,$x.UnflooredEquity,$x.Result.Value)
}
Write-Output 'SENSITIVITIES'
foreach ($x in $reportRows) {
    Write-Output ('{0}|minus100bp={1:F6}|plus100bp={2:F6}|noNewBorrowing={3:F6}' -f $x.Case.Id,$x.LowValue,$x.HighValue,$x.WithoutBorrowing)
}
Write-Output 'KEY YEARS'
foreach ($x in $reportRows) {
    $periodIndices = @(0,4,9)
    $cells = @()
    foreach ($i in $periodIndices) {
        if ($i -lt $x.Result.Rows.Count) {
            $row=$x.Result.Rows[$i]
            $cells += ('P{0}:rev={1:F6},margin={2:P6},ocf={3:F6},pv={4:F6}' -f ($i+1),$row.Revenue,($row.OwnerCash/$row.Revenue),$row.OwnerCash,$row.PV)
        } else {
            $cells += ('P{0}:NA' -f ($i+1))
        }
    }
    if ($null -eq $x.Terminal) {
        $cells += 'Terminal:NA'
    } else {
        $cells += ('Terminal:rev={0:F6},margin={1:P6},ocf={2:F6},pv={3:F6}' -f $x.Terminal.Revenue,$x.Terminal.Margin,$x.Terminal.OwnerCash,$x.Terminal.PV)
    }
    Write-Output ($x.Case.Id+'|'+($cells -join '|'))
}

if ([math]::Abs([double]($weighted-[decimal]6.742059965)) -gt 0.000001) { throw 'Weighted value mismatch.' }
