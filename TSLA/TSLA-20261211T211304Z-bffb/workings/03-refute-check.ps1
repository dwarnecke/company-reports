$ErrorActionPreference = 'Stop'

$tolerance = .000000001d
$rate = .0955d
$growth = .0325d
$debtShare = 6.224d/44.931d
$shares = 3.543585269d
$reportedMarkBasis = 33.596306939130434782608695652d
$spaceXDelta = (18990195d*144.76d/1000000000d)-2.865d
$bitcoinDelta = 11509d*(46622.27d-83553.85d)/1000000000d
$excess = $reportedMarkBasis+$spaceXDelta+$bitcoinDelta
$culture = [Globalization.CultureInfo]::InvariantCulture
$fields = [ordered]@{
    Revenue='Revenue'; COGS='COGS'; SBC='SBC'; EBIT='EBIT'; Margin='Margin'; Interest='Interest'; Tax='Tax'; NI='NetCommon';
    Impairment='Impairment'; DA='DA'; Capex='Capex'; WCInvestment='WCInvestment'; Other='OtherReinvestment';
    Investment='NetInvestment'; Borrowing='Borrow'; OwnerCF='OwnerCF'; PV='PV'; Assets='Assets';
    OperatingLiabilities='OpLiabilities'; Debt='Debt'; CommonEquity='Equity'; NCI='NCI'
}
$appliedFindings = @{A='F2'; B='F2'; C='F2'; D='F2'; E='F1,F2'}

function Read-Rows([string]$File) {
    Import-Csv -LiteralPath (Join-Path $PSScriptRoot $File)
}
function Number($Value) {
    [decimal]::Parse($Value,$culture)
}
function Assert-Equal([decimal]$Actual,[decimal]$Expected,[string]$Label) {
    if ([math]::Abs($Actual-$Expected) -gt $tolerance) { throw "$Label differs ($Actual / $Expected)" }
}

Assert-Equal (121d/(1.1d*1.1d)) 100d 'decimal arithmetic control'
$original = Read-Rows '03-refute-original-values.csv'
$impairmentOnly = Read-Rows '03-refute-impairment-only-values.csv'
$corrected = Read-Rows '03-refute-corrected-values.csv'
$published = Read-Rows '02-model-valuation.csv'
$weighted = 0d
$beforeWeighted = 0d
$impairmentWeighted = 0d
$finalRawWeighted = 0d
$probabilityTotal = 0d
$rowsChecked = 0
$changes = [System.Collections.Generic.List[object]]::new()
$jsonRows = foreach ($case in $corrected) {
    $id = $case.ID
    $before = $original | Where-Object ID -eq $id
    $between = $impairmentOnly | Where-Object ID -eq $id
    $model = $published | Where-Object ID -eq $id
    foreach ($column in 'Probability','Raw','Value','Minus100','Plus100','NoNewDebt','HoldRatios') {
        Assert-Equal (Number $before.$column) (Number $model.$column) "$id original $column"
    }
    $p = Number $case.Probability
    if ($p -lt 0d -or $p -gt 1d -or ($p * 100d) % 1d -ne 0d -or ($p -ge .10d -and ($p * 20d) % 1d -ne 0d)) { throw "$id probability step" }
    if ((Number $case.Value) -ne (Number $before.Value) -and !$appliedFindings.ContainsKey($id)) { throw "$id absent from change log" }
    $probabilityTotal += $p
    $printed = [decimal]::Round((Number $case.Value),2)
    $weighted += $p*$printed
    $beforeWeighted += $p*(Number $before.Value)
    $impairmentWeighted += $p*(Number $between.Value)
    $finalRawWeighted += $p*(Number $case.Value)
    if ((Number $between.Value) -ne (Number $before.Value)) {
        $changes.Add([pscustomobject]@{Finding='F1'; ID=$id; Probability=$p; Before=[decimal]::Round((Number $before.Value),2); After=[decimal]::Round((Number $between.Value),2)})
    }
    if ((Number $case.Value) -ne (Number $between.Value)) {
        $changes.Add([pscustomobject]@{Finding='F2'; ID=$id; Probability=$p; Before=[decimal]::Round((Number $between.Value),2); After=$printed})
    }
    if ($id -ne 'F') {
        $oldRows = @(Read-Rows "03-refute-original-$id.csv")
        $publishedRows = @(Read-Rows "02-model-schedule-$id.csv")
        $newRows = @(Read-Rows "03-refute-corrected-$id.csv")
        if ($oldRows.Count -ne $publishedRows.Count -or $newRows.Count -ne $publishedRows.Count) { throw "$id schedule length" }
        $factor = 1d
        $pv = 0d
        for ($index = 0; $index -lt $oldRows.Count; $index++) {
            $old = $oldRows[$index]
            $new = $newRows[$index]
            foreach ($source in $fields.Keys) {
                Assert-Equal (Number $old.$source) (Number ($publishedRows[$index].($fields[$source]))) "$id $($old.P) original $source"
            }
            $investment = (Number $new.Capex)-(Number $new.DepreciationForCash)+(Number $new.WCInvestment)+(Number $new.Other)
            $annualFlow = (Number $new.NormalizedNI)-$investment+(Number $new.Borrowing)
            Assert-Equal $investment (Number $new.Investment) "$id $($new.P) corrected investment"
            Assert-Equal $annualFlow (Number $new.OwnerCF) "$id $($new.P) corrected owner cash flow"
            Assert-Equal ((Number $new.Assets)-(Number $new.OperatingLiabilities)-(Number $new.Debt)-(Number $new.CommonEquity)-(Number $new.NCI)) 0d "$id $($new.P) corrected balance"
            $factor *= 1d+$rate
            Assert-Equal ($annualFlow/$factor) (Number $new.PV) "$id $($new.P) corrected discounting"
            $pv += $annualFlow/$factor
            $rowsChecked++
        }
        $last = $newRows[-1]
        $terminalRevenue = (Number $last.Revenue)*(1d+$growth)
        $terminalEBIT = (Number $last.EBIT)*(1d+$growth)
        $terminalNOPAT = $terminalEBIT*.76d
        $terminalEBT = $terminalEBIT-.047d*(Number $last.Debt)
        $terminalTax = [math]::Max(.24d*$terminalEBT,.002d*$terminalRevenue)
        $terminalNetIncome = $terminalEBT-$terminalTax-.00053d*$terminalRevenue
        $terminalInvestment = $terminalNOPAT*$growth/$rate
        $terminalOwner = $terminalNetIncome-$terminalInvestment+$debtShare*$terminalInvestment
        $terminalPV = $terminalOwner/($rate-$growth)/$factor
        Assert-Equal $terminalInvestment (Number $case.TerminalInvestment) "$id terminal investment"
        Assert-Equal $terminalPV (Number $case.TerminalPV) "$id terminal present value"
        Assert-Equal $pv (Number $case.ExplicitPV) "$id explicit present value"
        Assert-Equal (($pv+$terminalPV+$excess)/$shares) (Number $case.Raw) "$id equity per share"
        Assert-Equal (((Number $between.Raw)-(Number $case.Raw))*$shares) ($reportedMarkBasis-$excess) "$id change in asset marks"
    }
    '  {{"name": "{0}", "probability": {1}, "fair_value": {2}}}' -f $case.Name,$p.ToString('F2',$culture),$printed.ToString('F2',$culture)
}
Assert-Equal $probabilityTotal 1d 'probability total'
$payload = "[`n"+($jsonRows -join ",`n")+"`n]"
$parsed = ConvertFrom-Json -InputObject $payload
if ($parsed.Count -ne $corrected.Count) { throw 'JSON row count' }
for ($index=0; $index -lt $parsed.Count; $index++) {
    $row = $parsed[$index]
    $case = $corrected[$index]
    if (($row.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or $row.name -cne $case.Name) { throw 'JSON schema or name mismatch' }
    Assert-Equal $row.probability (Number $case.Probability) 'JSON probability'
    Assert-Equal $row.fair_value ([decimal]::Round((Number $case.Value),2)) 'JSON fair value'
}
$recalculated = 0d
foreach ($row in $parsed) { $recalculated += [decimal]$row.probability*[decimal]$row.fair_value }
Assert-Equal $recalculated $weighted 'JSON/table weighted value'
$payload | Set-Content -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding Ascii
$changes | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-change-log.csv') -NoTypeInformation
'{0} annual rows checked, total probability {1:F2}, weighted value from table {2:F4} -> {3:F2}, original weighted full precision {4:F8}' -f $rowsChecked,$probabilityTotal,$weighted,[decimal]::Round($weighted,2),$beforeWeighted
'Excess assets {0:F9}; F1 impact {1:F8}; F2 impact {2:F8}; final full precision {3:F8}' -f $excess,($impairmentWeighted-$beforeWeighted),($finalRawWeighted-$impairmentWeighted),$finalRawWeighted
