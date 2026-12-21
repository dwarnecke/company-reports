$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$annual = Import-Csv (Join-Path $PSScriptRoot '02-model-annual.csv')
$values = Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
$tolerance = [decimal]0.0000001
function Assert-Near([decimal]$actual,[decimal]$expected,[string]$label) {
    if ([Math]::Abs($actual-$expected) -gt $tolerance) { throw "$label is $actual, expected $expected" }
}
if ($values.Count -ne $cases.Count -or $annual.Count -ne 100) { throw 'Incomplete case schedules.' }
$weighted = [decimal]0
$totalProbability = [decimal]0
foreach ($value in $values) {
    $case = $cases[$value.ID]
    $caseRows = @($annual | Where-Object ID -eq $value.ID)
    $valueFromPV = ([decimal]$value.Explicit+[decimal]$value.PVTV+[decimal]$value.Excess)/$shares
    Assert-Near $value.Raw $valueFromPV "$($value.ID) raw equity value"
    Assert-Near $value.Floors ([Math]::Max([decimal]0,$valueFromPV)) "$($value.ID) equity floor"
    if ($value.ID -ne 'J') {
        if ($caseRows.Count -ne $case.Years) { throw "Incomplete case $($value.ID)." }
        $presentValue = [decimal]0
        $priorDebt = [decimal]$caseRows[0].DebtOpening
        $factor = [decimal]1
        foreach ($row in $caseRows) {
            $label = "$($value.ID) P$($row.Period)"
            $factor *= 1+$baseRate
            Assert-Near $row.Assets ([decimal]$row.OperatingLiab+[decimal]$row.Debt+[decimal]$row.Equity) "$label balance sheet"
            Assert-Near $row.CommonIncome (([decimal]$row.EBIT-[decimal]$row.Interest-[decimal]$row.Tax)*(1-$nci)) "$label common income"
            Assert-Near $row.Interest ($priorDebt*[decimal]$row.LoanRate) "$label opening debt interest"
            Assert-Near $row.Debt ($priorDebt+[decimal]$row.Borrowing) "$label borrowing bridge"
            $ownerFlow = [decimal]$row.CommonIncome+[decimal]$row.OwnerDA-[decimal]$row.OwnerCapex-[decimal]$row.OwnerWC-
                [decimal]$row.OwnerOther+[decimal]$row.OwnerBorrow+[decimal]$row.Sale*(1-$nci)-[decimal]$row.RestrictedFlow
            Assert-Near $row.OwnerFlow $ownerFlow "$label owner cash flow"
            $presentValue += $ownerFlow/$factor
            $priorDebt = [decimal]$row.Debt
        }
        Assert-Near $value.Explicit $presentValue "$($value.ID) explicit PV"
        Assert-Near $value.TerminalInvestment ($growth/[decimal]$value.TerminalR*[decimal]$value.TerminalNOPAT) "$($value.ID) terminal investment"
        Assert-Near $value.PVTV ([decimal]$value.TerminalFlow/($baseRate-$growth)/$factor) "$($value.ID) terminal PV"
        if ([Math]::Abs([decimal]$value.LastGrowth-$growth) -gt [decimal]0.02) { throw "Growth fade misses for $($value.ID)." }
        if ([Math]::Abs([decimal]$value.Five/[decimal]$case.Target5-1) -gt [decimal]0.25 -or
            [Math]::Abs([decimal]$value.Ten/[decimal]$case.Target10-1) -gt [decimal]0.25) { throw "Research size mismatch for $($value.ID)." }
        foreach ($assumption in @('Minus100','Plus100','NoNewDebt','HoldRatios')) {
            if ([string]::IsNullOrWhiteSpace($value.$assumption)) { throw "Missing $assumption for $($value.ID)." }
        }
    }
    $totalProbability += [decimal]$value.Probability
    $weighted += [decimal]$value.Probability*[decimal]$value.Floors
}
Assert-Near $totalProbability 1 'Total probability'
"Checked $($annual.Count) annual base-case balance sheets, opening debt, cash and value bridges. Weighted value $($weighted.ToString('F4'))."
