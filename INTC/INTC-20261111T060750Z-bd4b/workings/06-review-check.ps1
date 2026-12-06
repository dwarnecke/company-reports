$ErrorActionPreference = 'Stop'

# Intel review-stage validation. USD millions except per-share data.
# Re-runs the refute-stage driver build, then independently validates the
# corrected share divisor, weighted value, dates, partition flags, and JSON.
$reviewSource = Join-Path $PSScriptRoot '04-refute-recompute.ps1'
$compareSource = Join-Path $PSScriptRoot '05-compare-diagnostics.ps1'
$reviewNoise = . $reviewSource

function Assert-Review([bool]$Condition, [string]$Message) {
    if (-not $Condition) { throw "Review assertion failed: $Message" }
}

function Near([decimal]$Actual, [decimal]$Expected, [decimal]$Tolerance) {
    $difference = $Actual - $Expected
    if ($difference -lt 0) { $difference = -$difference }
    $difference -le $Tolerance
}

Assert-Review (((D '9') * (D '7')) -eq (D '63')) 'decimal smoke test'
Assert-Review ((Get-FileHash $reviewSource -Algorithm SHA256).Hash -eq '8F2EDEC8376C80489F3EC80AC4F538C765E99C874AC0557424D0C80DF37AC972') 'refute driver file changed'
Assert-Review ((Get-FileHash $compareSource -Algorithm SHA256).Hash -eq '85EAC971472487BD3ABB324E93F2162C6A0477A186F85164180E58FBCF7FC350') 'compare diagnostic file changed'

$expected = [ordered]@{
    O1 = [pscustomobject]@{Name='Foundry platform'; Probability=(D '.32'); FairValue=(D '27.37'); Description='Intel retains control while external designs on Intel 18A-P and Intel 14A reach volume, absorb fabrication costs, and make Foundry profitable.'}
    O2 = [pscustomobject]@{Name='Product-led IDM'; Probability=(D '.34'); FairValue=(D '21.39'); Description='Intel keeps manufacturing mainly for its own products, limits unsupported nodes, and restores owner cash through product profit and lower capital intensity.'}
    O3 = [pscustomobject]@{Name='Strategic separation'; Probability=(D '.15'); FairValue=(D '25.82'); Description='Intel deconsolidates manufacturing assets or transfers their capital risk to a joint venture, leaving the retained products business fab-light after transition.'}
    O4 = [pscustomobject]@{Name='Integrated erosion'; Probability=(D '.16'); FairValue=(D '4.90'); Description='Intel retains Foundry but fails to achieve external scale while product volume and margin erode, with asset sales and capital raising avoiding formal restructuring.'}
    O5 = [pscustomobject]@{Name='Financial restructuring'; Probability=(D '.03'); FairValue=(D '5.02'); Description='Operating losses and capital needs exhaust ordinary funding and trigger restructuring, liquidation, or another qualifying common-equity recovery process.'}
}

$recomputed = [ordered]@{}
$weightedExact = D '0'
$weightedRoundedTable = D '0'
$oldWeightedExact = D '0'

foreach ($c in $cfgs) {
    $model = BuildAudit $c $false $false
    $oldValue = ValueAudit $model $c $oldShares
    $newValue = ValueAudit $model $c $correctedShares
    $rounded = R2 $newValue.PerShare
    Assert-Review ($expected.Contains($c.ID)) "unexpected outcome $($c.ID)"
    Assert-Review ($rounded -eq $expected[$c.ID].FairValue) "$($c.ID) per-share mismatch"
    Assert-Review ((R2 $model.MaxBalanceError) -eq (D '0')) "$($c.ID) balance sheet does not balance"
    for ($period = 1; $period -le 10; $period++) {
        $expectedEnd = $valuationDate.AddYears($period).ToString('yyyy-MM-dd')
        Assert-Review ($model.Rows[$period - 1].End -eq $expectedEnd) "$($c.ID) period $period end-date mismatch"
    }
    $recomputed[$c.ID] = [pscustomobject]@{Config=$c; Model=$model; Old=$oldValue; New=$newValue}
    $weightedExact += $expected[$c.ID].Probability * $newValue.PerShare
    $weightedRoundedTable += $expected[$c.ID].Probability * $rounded
    $oldWeightedExact += $expected[$c.ID].Probability * $oldValue.PerShare
}

$probabilityTotal = [decimal](($expected.Values.Probability | Measure-Object -Sum).Sum)
Assert-Review (Near $probabilityTotal (D '1') (D '.000000001')) 'probabilities do not sum to one'
Assert-Review ((R2 $weightedExact) -eq (D '20.84')) 'full-precision weighted value mismatch'
Assert-Review ((R2 $weightedRoundedTable) -eq (D '20.84')) 'displayed-table weighted value mismatch'
Assert-Review ((R2 $oldWeightedExact) -eq (D '21.08')) 'pre-R1 weighted value mismatch'
Assert-Review ((R2 ($weightedExact - $oldWeightedExact)) -eq (D '-.24')) 'R1 weighted effect mismatch'

# R2 baseline correction.
Assert-Review ($ttm.FinanceLeaseRepayment -eq (D '953')) 'TTM finance-lease repayment mismatch'
Assert-Review ($correctedCashCapitalReinvestment -eq (D '16808')) 'corrected cash capital reinvestment mismatch'
Assert-Review ($reportedMechanicalOCF -eq (D '-12896')) 'pre-R2 owner cash mismatch'
Assert-Review ($correctedMechanicalOCF -eq (D '-13849')) 'post-R2 owner cash mismatch'

# Ordered partition checks on each representative path at P10.
$partitionAssignments = [ordered]@{}
foreach ($id in $expected.Keys) {
    $last = $recomputed[$id].Model.Rows[9]
    $assignment = if ($last.Rest) {'O5'} elseif ($last.Sep) {'O3'} elseif ($last.O1) {'O1'} elseif ($last.O2) {'O2'} else {'O4'}
    $partitionAssignments[$id] = $assignment
    Assert-Review ($assignment -eq $id) "$id representative path is assigned to $assignment"
}
Assert-Review ((@($partitionAssignments.Values | Select-Object -Unique).Count) -eq 5) 'representative paths do not cover all outcomes'

# Literal final JSON, so its textual two-decimal fair values can be checked too.
$json = @'
[
  {"id":"O1","name":"Foundry platform","description":"Intel retains control while external designs on Intel 18A-P and Intel 14A reach volume, absorb fabrication costs, and make Foundry profitable.","probability":0.32,"fair_value":27.37},
  {"id":"O2","name":"Product-led IDM","description":"Intel keeps manufacturing mainly for its own products, limits unsupported nodes, and restores owner cash through product profit and lower capital intensity.","probability":0.34,"fair_value":21.39},
  {"id":"O3","name":"Strategic separation","description":"Intel deconsolidates manufacturing assets or transfers their capital risk to a joint venture, leaving the retained products business fab-light after transition.","probability":0.15,"fair_value":25.82},
  {"id":"O4","name":"Integrated erosion","description":"Intel retains Foundry but fails to achieve external scale while product volume and margin erode, with asset sales and capital raising avoiding formal restructuring.","probability":0.16,"fair_value":4.90},
  {"id":"O5","name":"Financial restructuring","description":"Operating losses and capital needs exhaust ordinary funding and trigger restructuring, liquidation, or another qualifying common-equity recovery process.","probability":0.03,"fair_value":5.02}
]
'@

$parsed = $json | ConvertFrom-Json
Assert-Review ($parsed.Count -eq $expected.Count) 'JSON outcome count mismatch'
Assert-Review ((@($parsed.id | Select-Object -Unique).Count) -eq $parsed.Count) 'JSON IDs are not unique'
foreach ($item in $parsed) {
    Assert-Review ($expected.Contains($item.id)) "JSON has unexpected ID $($item.id)"
    Assert-Review (($item.probability -is [ValueType]) -and -not ($item.probability -is [bool])) "$($item.id) JSON probability is not numeric"
    Assert-Review (($item.fair_value -is [ValueType]) -and -not ($item.fair_value -is [bool])) "$($item.id) JSON fair value is not numeric"
    Assert-Review ($item.name -eq $expected[$item.id].Name) "$($item.id) JSON name mismatch"
    Assert-Review ([decimal]$item.probability -eq $expected[$item.id].Probability) "$($item.id) JSON probability mismatch"
    Assert-Review ([decimal]$item.fair_value -eq $expected[$item.id].FairValue) "$($item.id) JSON fair value mismatch"
    Assert-Review ($item.description -eq $expected[$item.id].Description) "$($item.id) JSON description mismatch"
}

Write-Output 'CHANGED VALUATION SCHEDULES (R1 share-divisor correction; USD millions except shares and per-share)'
Write-Output 'ID | PV owner cash | PV terminal | Excess assets | Equity | Shares before | Shares after | Value before | Value after | Effect'
foreach ($id in $expected.Keys) {
    $x = $recomputed[$id]
    Write-Output ("{0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} | {8} | {9}" -f $id,(R2 $x.New.PVOCF),(R2 $x.New.PVTV),(R2 $excessAssets),(R2 $x.New.Equity),(R2 $oldShares),(R2 $correctedShares),(R2 $x.Old.PerShare),(R2 $x.New.PerShare),(R2 ($x.New.PerShare-$x.Old.PerShare)))
}

Write-Output 'TOUCHED BASELINE (R2; USD millions)'
Write-Output ("Finance-lease repayments FY2025 {0} + 9M2026 {1} - 9M2025 {2} = TTM {3}" -f $baseline.FinanceLeaseRepayment[0],$baseline.FinanceLeaseRepayment[1],$baseline.FinanceLeaseRepayment[2],$ttm.FinanceLeaseRepayment)
Write-Output ("Cash capital reinvestment {0}; mechanical owner cash before {1}; after {2}" -f $correctedCashCapitalReinvestment,$reportedMechanicalOCF,$correctedMechanicalOCF)

Write-Output 'PARTITION AND DATA CHECKS'
Write-Output ("Assignments: {0}" -f (($partitionAssignments.GetEnumerator() | ForEach-Object { "$($_.Key)->$($_.Value)" }) -join ', '))
Write-Output ("Probability total {0}; weighted exact {1}; weighted from displayed table {2}; rounded final {3}" -f $probabilityTotal,$weightedExact,$weightedRoundedTable,(R2 $weightedExact))
Write-Output ("R1 weighted before {0}; after {1}; effect {2}" -f (R2 $oldWeightedExact),(R2 $weightedExact),(R2 ($weightedExact-$oldWeightedExact)))
Write-Output ("Period ends P1 {0}; P10 {1}" -f $valuationDate.AddYears(1).ToString('yyyy-MM-dd'),$valuationDate.AddYears(10).ToString('yyyy-MM-dd'))
Write-Output 'JSON parse PASS; IDs unique PASS; numeric fields PASS; table match PASS'
Write-Output 'FINAL JSON'
Write-Output $json
