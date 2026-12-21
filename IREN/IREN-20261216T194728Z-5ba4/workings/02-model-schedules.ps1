param([ValidateSet('All','Income','Cash','Audit')][string]$Section = 'All', [switch]$WriteFiles)

$ErrorActionPreference = 'Stop'
$minimumReserve = [decimal]0.600
$returnInputs = @{
    FY25Equity=[decimal]1.817488; FY25Debt=[decimal]0.962765; FY25Cash=[decimal]0.564526;
    FY25FinAssets=[decimal]0.339473; FY26Equity=[decimal]4.185613; FY26Debt=[decimal]7.836740;
    FY26Cash=[decimal]5.895591; FY26Derivatives=[decimal]0.415641;
    FY26Ebit=[decimal](-1.046714); MiningImpairment=[decimal]0.638805; DisposalLoss=[decimal]0.024908
}
$valuationDate = [datetime]'2026-12-16'
$p1FirstDays = ([datetime]'2027-06-30' - $valuationDate).Days
$p1Days = ($valuationDate.AddYears(1) - $valuationDate).Days
$p1Z = @(.265, .272, .265, .185)
$p1H2 = @(.448, .461, .430, .370)
$nominalSettledDebt = [decimal]10.596
$startingEquity = [decimal]2.896

if (([decimal]123.45 - [decimal]23.45) -ne [decimal]100) { throw 'Schedule decimal check failed.' }
$fy25WorkingCash = $returnInputs.FY25Cash
$fy26WorkingCash = $minimumReserve
$fy25IC = $returnInputs.FY25Equity + $returnInputs.FY25Debt - $returnInputs.FY25Cash + $fy25WorkingCash - $returnInputs.FY25FinAssets
$fy26IC = $returnInputs.FY26Equity + $returnInputs.FY26Debt - $returnInputs.FY26Cash + $fy26WorkingCash - $returnInputs.FY26Derivatives
$avgIC = ($fy25IC + $fy26IC) / 2
$historicalRoc = $returnInputs.FY26Ebit / $avgIC
$normalizedRoc = ($returnInputs.FY26Ebit + $returnInputs.MiningImpairment + $returnInputs.DisposalLoss) / $avgIC
if ($Section -in 'All','Audit') {
    'Historical FY26 EBIT / average IC | {0:F3} | {1:F3} | {2:P2} | adjusted {3:P2}' -f $fy25IC,$fy26IC,$historicalRoc,$normalizedRoc
    'P1 first and second fiscal segment days | {0} | {1}' -f $p1FirstDays,($p1Days-$p1FirstDays)
}

$caseIndex = -1
foreach ($id in 'A','B','C','D') {
    $caseIndex++
    $rows = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot ('02-model-' + $id + '.csv')))
    $final = $rows[-1]
    $openingDebt = $nominalSettledDebt
    $openingEquity = $startingEquity
    $maxResidual = [decimal]0
    foreach ($row in $rows) {
        $expectedDebt = $openingDebt + [decimal]$row.Borrowing
        $expectedEquity = $openingEquity + [decimal]$row.NI - [decimal]$row.FCFE
        $expectedCapital = [decimal]$row.Fixed + [decimal]$row.NWC
        foreach ($residual in @(($expectedDebt - [decimal]$row.Debt), ($expectedEquity - [decimal]$row.Equity), ($expectedCapital - [decimal]$row.Capital), ($expectedCapital - $expectedDebt - $expectedEquity))) {
            $magnitude = [decimal]0
            if ($residual -lt 0) { $magnitude = -$residual } else { $magnitude = $residual }
            if ($magnitude -gt $maxResidual) { $maxResidual = $magnitude }
        }
        $openingDebt = [decimal]$row.Debt
        $openingEquity = [decimal]$row.Equity
    }
    if ($maxResidual -gt [decimal]0.000001) { throw "Independent balance or financing check failed on $id." }

    if ($Section -in 'All','Audit') {
        '{0} opening dispatch {1}/{2} IT GW; ending capex / sales {3:P1}, D&A / sales {4:P1}, net investment {5:F3}, max balance residual {6:F9}' -f $id,$p1Z[$caseIndex],$p1H2[$caseIndex],([decimal]$final.Capex/[decimal]$final.Revenue),([decimal]$final.DA/[decimal]$final.Revenue),[decimal]$final.NIvestment,$maxResidual
    }
    $lines = [System.Collections.Generic.List[string]]::new()
    $lines.Add("## $id")
    $lines.Add('')
    if ($Section -in 'All','Income') {
        $lines.Add('| P | Services | Lease | Mining | Revenue | Power / Support / Overhead / SBC | D&A | EBIT | Margin | Interest | Tax | NI |')
        $lines.Add('|---:|---:|---:|---:|---:|---|---:|---:|---:|---:|---:|---:|')
        foreach ($row in $rows) {
            $lines.Add(('| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} / {6:F2} / {7:F2} / {8:F2} | {9:F2} | {10:F2} | {11:P1} | {12:F2} | {13:F2} | {14:F2} |' -f $row.Year,[decimal]$row.Services,[decimal]$row.Lease,[decimal]$row.Mining,[decimal]$row.Revenue,[decimal]$row.Power,[decimal]$row.Support,[decimal]$row.Overhead,[decimal]$row.SBC,[decimal]$row.DA,[decimal]$row.EBIT,[decimal]$row.Margin,[decimal]$row.Interest,[decimal]$row.Tax,[decimal]$row.NI))
        }
        $lines.Add('')
    }
    if ($Section -in 'All','Cash') {
        $lines.Add('| P | Capex | WC change | Other | Debt change | Owner CF | PV | Fixed assets | Net WC | Debt | Equity |')
        $lines.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
        foreach ($row in $rows) {
            $lines.Add(('| {0} | {1:F2} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} |' -f $row.Year,[decimal]$row.Capex,[decimal]$row.WCInvestment,[decimal]$row.Other,[decimal]$row.Borrowing,[decimal]$row.FCFE,[decimal]$row.PV,[decimal]$row.Fixed,[decimal]$row.NWC,[decimal]$row.Debt,[decimal]$row.Equity))
        }
    }
    if ($Section -ne 'Audit') { $lines.ToArray() }
    if ($WriteFiles) { $lines.ToArray() | Set-Content -LiteralPath (Join-Path $PSScriptRoot ('02-model-' + $id + '-schedules.md')) -Encoding utf8 }
}
