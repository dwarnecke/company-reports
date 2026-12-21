$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$annual=Import-Csv (Join-Path $PSScriptRoot '02-model-valuation.csv')
$terminal=Import-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv')
$operating=Import-Csv (Join-Path $PSScriptRoot '02-model-operations.csv')
$sensitivities=Import-Csv (Join-Path $PSScriptRoot '02-model-sensitivities.csv')
$document = [System.Collections.Generic.List[string]]::new()

function Num($value,$digits=2) { ([double]$value).ToString("F$digits",[cultureinfo]::InvariantCulture) }
function Rate($value,$digits=1) { (Num (100*[double]$value) $digits)+'%' }
function Values($list,$digits=2) { ($list | ForEach-Object { Num $_ $digits }) -join '/' }
function Assert-Close($left,$right,$message) {
    if ([math]::Abs(([double]$left)-([double]$right)) -gt 0.000001) { throw $message }
}

$document.Add('### Annual schedules'); $document.Add('')
foreach ($id in $Scenario.Keys) {
    $rows=@($annual | Where-Object ID -eq $id)
    if ($rows.Count -ne $LastPeriod) { throw "Missing annual data for $id." }
    $document.Add("#### $id"+' - '+$Scenario[$id].Name); $document.Add('')
    $document.Add('| P | Sales M/F/O | EBIT M/F/O | EBIT margin | Interest/tax/NCI | Common NI | Capex/D&A/WC/other | Net investment | Borrowing | Owner CF | PV |')
    $document.Add('|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|')
    foreach ($row in $rows) {
        $p=[int]$row.Period
        $expectedDate=$ValuationDate.AddYears($p).ToString('yyyy-MM-dd')
        if ($row.EndDate -ne $expectedDate) { throw "Incorrect period end for $id P$p." }
        Assert-Close ([double]$row.M+[double]$row.F+[double]$row.Postage) $row.Revenue "Revenue roll failed for $id P$p."
        Assert-Close ([double]$row.MEbit+[double]$row.FEbit+[double]$row.CorpEbit) $row.EBIT "Segment EBIT roll failed for $id P$p."
        Assert-Close ([double]$row.Capex-[double]$row.DAndA+[double]$row.WCInvestment+[double]$row.OtherInvestment) $row.Investment "Investment roll failed for $id P$p."
        Assert-Close ([double]$row.EBIT-[double]$row.Interest-[double]$row.Tax-[double]$row.LegalPenalty-[double]$row.Minority) $row.NetIncome "Income roll failed for $id P$p."
        Assert-Close ([double]$row.NetIncome-[double]$row.Investment+[double]$row.NewDebt) $row.OwnerCash "Owner cash roll failed for $id P$p."
        Assert-Close ([double]$row.OwnerCash/[math]::Pow(1+$DiscountRate,$p)) $row.PV "Discounting failed for $id P$p."
        Assert-Close ([double]$row.Working+[double]$row.NetAdvances+[double]$row.LongAssets-[double]$row.LongOperatingLiabilities) $row.InvestedCapital "Operating capital failed for $id P$p."
        Assert-Close ([double]$row.ClosingDebt+[double]$row.EconomicCommon+[double]$row.MinorityEquity) $row.InvestedCapital "Financing capital failed for $id P$p."
        $document.Add("| $p | $(Values @($row.M,$row.F,$row.Postage)) | $(Values @($row.MEbit,$row.FEbit,$row.CorpEbit)) | $(Rate $row.Margin) | $(Values @($row.Interest,$row.Tax,$row.Minority) 3) | $(Num $row.NetIncome) | $(Values @($row.Capex,$row.DAndA,$row.WCInvestment,$row.OtherInvestment)) | $(Num $row.Investment) | $(Num $row.NewDebt) | $(Num $row.OwnerCash) | $(Num $row.PV) |")
    }
    $document.Add('')
}

$document.Add('### Operating balance sheets'); $document.Add('')
$document.Add('Within each cell, operating WC / net advances / gross of operating liabilities long assets / invested capital / financing debt / economic common book. Long operating liabilities are 2.652 and operating minority equity is 0.024 in every case.'); $document.Add('')
$document.Add('| P | A | B | C | D | E | F |'); $document.Add('|---:|---:|---:|---:|---:|---:|---:|')
for ($p=1; $p -le $LastPeriod; $p++) {
    $cells=foreach ($row in ($annual | Where-Object Period -eq $p)) {
        Values @($row.Working,$row.NetAdvances,$row.LongAssets,$row.InvestedCapital,$row.ClosingDebt,$row.EconomicCommon)
    }
    $document.Add("| $p | $($cells -join ' | ') |")
}
$document.Add(''); $document.Add('### Terminal year and value'); $document.Add('')
$document.Add('| ID | Sales/EBIT/NOPAT | Interest/tax/common NI | Capex/D&A/WC/other | Net investment/borrowing/owner CF | End capital/debt/common | Terminal value | PV explicit/terminal | Per share |')
$document.Add('|---|---:|---:|---:|---:|---:|---:|---:|---:|')
foreach ($v in $terminal) {
    Assert-Close ([double]$v.TerminalDebt+[double]$v.TerminalCommon+$September.MinorityEquity) $v.TerminalCapital "Terminal financing capital fails for $($v.ID)."
    Assert-Close ([double]$v.TerminalNOPAT*$TerminalGrowth/[double]$v.R) $v.TerminalInvestment "Required terminal investment fails for $($v.ID)."
    $document.Add("| $($v.ID) | $(Values @($v.TerminalRevenue,$v.TerminalEBIT,$v.TerminalNOPAT)) | $(Values @($v.TerminalInterest,$v.TerminalTax,$v.TerminalNI)) | $(Values @($v.TerminalCapex,$v.TerminalDAndA,$v.TerminalWCInvestment,$v.TerminalOtherInvestment)) | $(Values @($v.TerminalInvestment,$v.TerminalBorrow,$v.TerminalOwner)) | $(Values @($v.TerminalCapital,$v.TerminalDebt,$v.TerminalCommon)) | $(Num $v.TerminalValue) | $(Values @($v.CorePV,$v.TerminalPV)) | `$$((Num $v.PerShare)) |")
}

$document.Add(''); $document.Add('### Size comparison'); $document.Add('')
$document.Add('| ID | P5 / research / gap | P10 / research / gap | P10 growth | P10 Clover GPV / yield / VAS | Peak period / peak margin | Max financing debt / EBITDA | Max covenant proxy |')
$document.Add('|---|---:|---:|---:|---:|---:|---:|---:|')
foreach ($id in $Scenario.Keys) {
    $rows=@($annual | Where-Object ID -eq $id)
    $last=$rows[-1]; $p5=$rows[4]; $assumptions=$Scenario[$id]
    $lastOps=$operating | Where-Object { $_.ID -eq $id -and $_.Period -eq $LastPeriod }
    $peak=$terminal | Where-Object ID -eq $id
    $debtCheck=($rows | ForEach-Object {[double]$_.GrossDebtToEbitda} | Measure-Object -Maximum).Maximum
    $covenantCheck=($rows | ForEach-Object {[double]$_.CovenantProxy} | Measure-Object -Maximum).Maximum
    $gap5=[double]$p5.Revenue/$assumptions.Size[0]-1; $gap10=[double]$last.Revenue/$assumptions.Size[1]-1
    if ([math]::Abs($gap5) -gt .25 -or [math]::Abs($gap10) -gt .25) { throw "Review research size discrepancy for $id." }
    $document.Add("| $id | $(Num $p5.Revenue) / $(Num $assumptions.Size[0]) / $(Rate $gap5) | $(Num $last.Revenue) / $(Num $assumptions.Size[1]) / $(Rate $gap10) | $(Rate $last.Growth) | $(Num $lastOps.WorldwideCloverGPV) / $(Num (10000*[double]$lastOps.CloverNetProcessingYield) 1) bp / $(Num $lastOps.CloverVAS) | $($peak.Peak) / $(Rate $peak.PeakMargin) | $(Num $debtCheck)x | $(Num $covenantCheck)x |")
}

$document.Add(''); $document.Add('### Sensitivities and outcome values'); $document.Add('')
$document.Add('| ID | Name | Probability | Fair value | r - 100 bp | r + 100 bp | No new borrowing | Peak ratios |')
$document.Add('|---|---|---:|---:|---:|---:|---:|---:|')
$summaryWeighted=0.0; $weightedByColumn=@{ Minus100=0.0; Plus100=0.0; NoNewBorrowing=0.0; Peak=0.0 }
foreach ($s in $sensitivities) {
    $v=$terminal | Where-Object ID -eq $s.ID
    if ($s.ID -eq $Workout.ID) { $v=[pscustomobject]@{ Name=$Workout.Name; Weight=$Workout.Weight; PerShare=0.0 } }
    $summaryWeighted += [double]$v.Weight*[double]$v.PerShare
    foreach ($column in 'Minus100','Plus100','NoNewBorrowing','Peak') { $weightedByColumn[$column] += [double]$v.Weight*[double]$s.$column }
    $document.Add("| $($s.ID) | $($v.Name) | $(Num $v.Weight) | `$$((Num $v.PerShare)) | `$$((Num $s.Minus100)) | `$$((Num $s.Plus100)) | `$$((Num $s.NoNewBorrowing)) | `$$((Num $s.Peak)) |")
}
$document.Add("| | **Probability-weighted** | 1.00 | **`$$((Num $summaryWeighted))** | `$$((Num $weightedByColumn.Minus100)) | `$$((Num $weightedByColumn.Plus100)) | `$$((Num $weightedByColumn.NoNewBorrowing)) | `$$((Num $weightedByColumn.Peak)) |")
$document | Set-Content (Join-Path $PSScriptRoot '02-model-tables.md') -Encoding utf8
$document
