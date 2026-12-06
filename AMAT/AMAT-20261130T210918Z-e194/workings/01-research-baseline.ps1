$ErrorActionPreference = 'Stop'

# Applied Materials FY2020, FY2022 and FY2025 Forms 10-K and FY2026 Form 8-K Exhibit 99.1.
# Money and shares are in millions. Cash expenses are entered positive.
# Operating balance changes use the cash-flow signs and line order from the filings:
# receivables, inventory, other assets, payables and accruals, contract liabilities, taxes, other liabilities.
$annual = @(
    @{ Year = 2018; Revenue = 16705; Gross = 7517; EBIT = 4491; NetIncome = 3038; Pretax = 4396; Tax = 1358; DA = 457; Capex = 622; SBC = 258; RDE = 2022; Acquisitions = 6; CFO = 3787; Diluted = 1026; OperatingChanges = @(16, -1014, -199, 170, 75, 886, 25) }
    @{ Year = 2019; Revenue = 14608; Gross = 6386; EBIT = 3350; NetIncome = 2706; Pretax = 3269; Tax = 563; DA = 363; Capex = 441; SBC = 263; RDE = 2054; Acquisitions = 28; CFO = 3247; Diluted = 945; OperatingChanges = @(-207, 248, -86, -247, 135, 44, -2) }
    @{ Year = 2020; Revenue = 17202; Gross = 7692; EBIT = 4365; NetIncome = 3619; Pretax = 4166; Tax = 547; DA = 376; Capex = 422; SBC = 307; RDE = 2234; Acquisitions = 107; CFO = 3804; Diluted = 923; OperatingChanges = @(-427, -421, -161, 327, -16, -10, 70) }
    @{ Year = 2021; Revenue = 23063; Gross = 10914; EBIT = 6889; NetIncome = 5888; Pretax = 6771; Tax = 883; DA = 394; Capex = 668; SBC = 346; RDE = 2485; Acquisitions = 12; CFO = 5442; Diluted = 919; OperatingChanges = @(-1989, -405, -602, 465, 755, 396, 36) }
    @{ Year = 2022; Revenue = 25785; Gross = 11993; EBIT = 7788; NetIncome = 6525; Pretax = 7599; Tax = 1074; DA = 444; Capex = 787; SBC = 413; RDE = 2771; Acquisitions = 441; CFO = 5399; Diluted = 877; OperatingChanges = @(-1109, -1590, -16, 390, 1039, -541, 35) }
    @{ Year = 2023; Revenue = 26517; Gross = 12384; EBIT = 7654; NetIncome = 6856; Pretax = 7716; Tax = 860; DA = 515; Capex = 1106; SBC = 490; RDE = 3102; Acquisitions = 25; CFO = 8700; Diluted = 845; OperatingChanges = @(903, 207, -48, -138, -167, -20, 38) }
    @{ Year = 2024; Revenue = 27176; Gross = 12897; EBIT = 7867; NetIncome = 7177; Pretax = 8152; Tax = 975; DA = 392; Capex = 1190; SBC = 577; RDE = 3233; Acquisitions = 0; CFO = 8677; Diluted = 834; OperatingChanges = @(-69, 304, 287, 281, -126, 389, 51) }
    @{ Year = 2025; Revenue = 28368; Gross = 13808; EBIT = 8289; NetIncome = 6998; Pretax = 9271; Tax = 2273; DA = 435; Capex = 2260; SBC = 668; RDE = 3570; Acquisitions = 29; CFO = 7958; Diluted = 808; OperatingChanges = @(49, -494, -119, 307, -283, 250, 90) }
    @{ Year = 2026; Revenue = 34446; Gross = 17219; EBIT = 11087; NetIncome = 10088; Pretax = 11537; Tax = 1449; DA = 571; Capex = 2672; SBC = 719; RDE = 4184; Acquisitions = 258; CFO = 8868; Diluted = 799; OperatingChanges = @(-1936) }
)

# FY2026 annual 8-K Exhibit 99.1, using its FY2025 recast.
$segments = @(
    @{ Name = 'Semiconductor Systems'; Revenue = 26142; PriorRevenue = 21441; EBIT = 9277; PriorEBIT = 6909; GrossMargin = [decimal]'54.9' }
    @{ Name = 'Applied Global Services'; Revenue = 6901; PriorRevenue = 5742; EBIT = 2039; PriorEBIT = 1547; GrossMargin = [decimal]'35.0' }
    @{ Name = 'Other before unallocated restructuring'; Revenue = 1403; PriorRevenue = 1185; EBIT = -221; PriorEBIT = 14 }
)
$mix = @(
    @{ Name = 'Foundry and logic'; Current = 63; Prior = 68 }
    @{ Name = 'DRAM'; Current = 30; Prior = 26 }
    @{ Name = 'Flash memory'; Current = 7; Prior = 6 }
)
$otherRestructuring = [decimal]8
$priorOtherRestructuring = [decimal]181
$reportedOtherEBIT = [decimal]-229
$reportedPriorOtherEBIT = [decimal]-167
$settlement = [decimal]253
$priorGoodwillImpairment = [decimal]41
$q4Basic = [decimal]793
$q4Diluted = [decimal]798
$lastBasicCount = [decimal]'793.597443'
$q4Sales = [decimal]10409
$priorQ4Sales = [decimal]6800
$q4Buybacks = [decimal]2000
$buybacks = [decimal]3177
$dividends = [decimal]1571
$cash = [decimal]7239
$shortInvestments = [decimal]2100
$longInvestments = [decimal]4756
$shortDebt = [decimal]1299
$longDebt = [decimal]5233
$debtMaturities = [ordered]@{ '2027' = 1200; '2029' = 700; '2030' = 750; '2031' = 550; '2035' = 500; '2036' = 450; '2041' = 600; '2047' = 1000; '2050' = 750 }
$commercialPaperJuly = [decimal]100
$yearEndOperatingBalances = @{ Receivables = 8998; Inventory = 6889; PayablesAccruals = 6696; Contracts = 3585 }
$priorYearEndOperatingBalances = @{ Receivables = 5185; Inventory = 5915; PayablesAccruals = 5333; Contracts = 2566 }
$nineMonthOperatingChanges = @(-2508, -609, -333, 412, 698, 462, 1)
$geo = @(
    @{ Name = 'China'; Current = 9330; Prior = 8529 }
    @{ Name = 'Taiwan'; Current = 8818; Prior = 6857 }
    @{ Name = 'Korea'; Current = 6362; Prior = 5608 }
)

function Get-DecimalSum($values) {
    $total = [decimal]0
    foreach ($value in $values) { $total += [decimal]$value }
    return $total
}

function Get-Percent([decimal]$numerator, [decimal]$denominator) {
    return [decimal]100 * $numerator / $denominator
}

$discountFactor = [decimal]1
for ($period = 0; $period -lt 2; $period++) { $discountFactor *= [decimal]'1.10' }
if ([decimal]121 / $discountFactor -ne [decimal]100) { throw 'Decimal arithmetic check failed.' }
Write-Output 'Decimal arithmetic check: 121 discounted twice at 10% = 100.'

$workingCapital = @{}
$previous = $null
foreach ($year in $annual) {
    $wcInvestment = -(Get-DecimalSum $year.OperatingChanges)
    $workingCapital[$year.Year] = $wcInvestment
    $growth = 'n/a'
    if ($null -ne $previous) { $growth = '{0:F2}%' -f (Get-Percent ($year.Revenue - $previous.Revenue) $previous.Revenue) }
    Write-Output ('FY{0}: Revenue {1} ({2}); EBIT {3} ({4:F2}%); gross margin {5:F2}%; net income {6}; tax rate {7:F2}%; D&A {8}; capex {9} ({10:F2}%); SBC {11}; RD&E {12}; cash acquisitions {13}; broad WC investment {14}; CFO {15}; CFO less capex {16}; diluted WA shares {17}.' -f $year.Year, $year.Revenue, $growth, $year.EBIT, (Get-Percent $year.EBIT $year.Revenue), (Get-Percent $year.Gross $year.Revenue), $year.NetIncome, (Get-Percent $year.Tax $year.Pretax), $year.DA, $year.Capex, (Get-Percent $year.Capex $year.Revenue), $year.SBC, $year.RDE, $year.Acquisitions, $wcInvestment, $year.CFO, ($year.CFO - $year.Capex), $year.Diluted)
    $previous = $year
}

$latest = $annual[-1]
$prior = $annual[-2]
if ($workingCapital[2025] -ne 200) { throw 'FY2025 operating balance changes do not tie to the FY2026 comparative.' }
if ((Get-DecimalSum $segments.Revenue) -ne $latest.Revenue -or (Get-DecimalSum $segments.PriorRevenue) -ne $prior.Revenue) { throw 'Segment revenue does not tie.' }
if (((Get-DecimalSum $segments.EBIT) - $otherRestructuring) -ne $latest.EBIT -or ((Get-DecimalSum $segments.PriorEBIT) - $priorOtherRestructuring) -ne $prior.EBIT) { throw 'Segment operating profit does not tie.' }
if ($segments[-1].EBIT - $otherRestructuring -ne $reportedOtherEBIT -or $segments[-1].PriorEBIT - $priorOtherRestructuring -ne $reportedPriorOtherEBIT) { throw 'Other operating profit does not tie.' }
foreach ($segment in $segments) {
    Write-Output ('{0}: revenue growth {1:F2}%; operating margin {2:F2}% vs {3:F2}%.' -f $segment.Name, (Get-Percent ($segment.Revenue - $segment.PriorRevenue) $segment.PriorRevenue), (Get-Percent $segment.EBIT $segment.Revenue), (Get-Percent $segment.PriorEBIT $segment.PriorRevenue))
    if ($segment.ContainsKey('GrossMargin')) {
        Write-Output ('  Estimated cost of sales per $100 of revenue: ${0:F2}.' -f ([decimal]100 - $segment.GrossMargin))
    }
}
foreach ($application in $mix) {
    Write-Output ('{0}: approximate FY2026 revenue {1:F0}, FY2025 revenue {2:F0} (rounded source mix).' -f $application.Name, ([decimal]$segments[0].Revenue * $application.Current / 100), ([decimal]$segments[0].PriorRevenue * $application.Prior / 100))
}

$debt = $shortDebt + $longDebt
$seniorPrincipal = Get-DecimalSum $debtMaturities.Values
$balanceChange = [decimal]($yearEndOperatingBalances.Receivables - $priorYearEndOperatingBalances.Receivables) + ($yearEndOperatingBalances.Inventory - $priorYearEndOperatingBalances.Inventory) - ($yearEndOperatingBalances.PayablesAccruals - $priorYearEndOperatingBalances.PayablesAccruals) - ($yearEndOperatingBalances.Contracts - $priorYearEndOperatingBalances.Contracts)
$nineMonthInvestment = -(Get-DecimalSum $nineMonthOperatingChanges)
$quarterlyInvestment = $workingCapital[2026] - $nineMonthInvestment
Write-Output ('Year-end debt book value {0}; disclosed senior principal {1}; principal including July CP {2}; cash plus short-term investments less debt {3}; including long-term investments {4} before valuation adjustments.' -f $debt, $seniorPrincipal, ($seniorPrincipal + $commercialPaperJuly), ($cash + $shortInvestments - $debt), ($cash + $shortInvestments + $longInvestments - $debt))
Write-Output ('FY2026 broad WC investment {0}, first nine months {1}, Q4 {2}; selected balance sheet accounts net increase {3}.' -f $workingCapital[2026], $nineMonthInvestment, $quarterlyInvestment, $balanceChange)
Write-Output ('FY2026 revenue growth {0:F2}%; Q4 revenue growth {1:F2}%; Q4 dilution spread {2}; last exact basic count {3}.' -f (Get-Percent ($latest.Revenue - $prior.Revenue) $prior.Revenue), (Get-Percent ($q4Sales - $priorQ4Sales) $priorQ4Sales), ($q4Diluted - $q4Basic), $lastBasicCount)
Write-Output ('FY2026 EBIT plus settlement and restructuring {0} ({1:F2}%); FY2025 EBIT plus restructuring and goodwill impairment {2} ({3:F2}%).' -f ($latest.EBIT + $settlement + $otherRestructuring), (Get-Percent ($latest.EBIT + $settlement + $otherRestructuring) $latest.Revenue), ($prior.EBIT + $priorOtherRestructuring + $priorGoodwillImpairment), (Get-Percent ($prior.EBIT + $priorOtherRestructuring + $priorGoodwillImpairment) $prior.Revenue))
Write-Output ('FY2026 CFO less capex and plus settlement only {0}; buybacks and dividends {1}, Q4 buybacks {2}.' -f ($latest.CFO - $latest.Capex + $settlement), ($buybacks + $dividends), $q4Buybacks)
foreach ($region in $geo) {
    Write-Output ('{0}: FY2026 sales {1}, FY2025 sales {2}, FY2026 mix {3:F2}%.' -f $region.Name, $region.Current, $region.Prior, (Get-Percent $region.Current $latest.Revenue))
}
Write-Output ('China, Taiwan and Korea aggregate share {0:F2}%.' -f (Get-Percent (Get-DecimalSum $geo.Current) $latest.Revenue))
