# Molina Healthcare (MOH) research-stage baseline calculations.
# All dollar inputs are USD millions unless stated otherwise.
# Sources: 2025 Form 10-K and Q3 2026 Form 10-Q; see research document for citations.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Sanity check required before the substantive calculations.
$knownCheck = [decimal]2 + [decimal]3
if ($knownCheck -ne [decimal]5) { throw 'Decimal arithmetic sanity check failed.' }

# Consolidated reported financials.
$fy2025 = @{
    Revenue = [decimal]45426; OperatingIncome = [decimal]781; NetIncome = [decimal]472
    DA = [decimal]195; Capex = [decimal]101; SBC = [decimal]47; Acquisitions = [decimal]245
    PremiumRevenue = [decimal]43052; MedicalCost = [decimal]39488
}
$fy2024 = @{
    Revenue = [decimal]40650; OperatingIncome = [decimal]1707; NetIncome = [decimal]1179
    DA = [decimal]186; Capex = [decimal]100; SBC = [decimal]116; Acquisitions = [decimal]344
    PremiumRevenue = [decimal]38627; MedicalCost = [decimal]34428
}
$fy2023 = @{
    Revenue = [decimal]34072; OperatingIncome = [decimal]1573; NetIncome = [decimal]1091
    DA = [decimal]171; Capex = [decimal]84; SBC = [decimal]115; Acquisitions = [decimal]3
    PremiumRevenue = [decimal]32529; MedicalCost = [decimal]28669
}
$ytd2026 = @{
    Revenue = [decimal]32752; OperatingIncome = [decimal]334; NetIncome = [decimal]112
    DA = [decimal]117; Capex = [decimal]94; SBC = [decimal]85; Acquisitions = [decimal]0
    PremiumRevenue = [decimal]30873; MedicalCost = [decimal]28429
}
$ytd2025 = @{
    Revenue = [decimal]34051; OperatingIncome = [decimal]943; NetIncome = [decimal]632
    DA = [decimal]151; Capex = [decimal]102; SBC = [decimal]27; Acquisitions = [decimal]245
    PremiumRevenue = [decimal]32337; MedicalCost = [decimal]29352
}

# Other reinvestment disclosures. Acquired identifiable intangibles are included in acquisition
# cash outlays; changes in gross capitalized-software balances are a memo item, not cash flow.
$acquiredIntangibles = @{ TTM = [decimal]0; FY2025 = [decimal]61; FY2024 = [decimal]141; FY2023 = [decimal]18 }
$grossCapitalizedSoftwareIncrease = @{ FY2025 = [decimal]88; FY2024 = [decimal]101; FY2023 = [decimal]72 }

function Get-Ttm([string]$metric) {
    return [decimal]$fy2025[$metric] + [decimal]$ytd2026[$metric] - [decimal]$ytd2025[$metric]
}

# Operating working-capital convention: investment is the negative of cash-flow-statement
# changes in receivables, prepaids, medical claims payable, amounts due government agencies,
# accounts payable/accruals, and deferred revenue. Income taxes and acquisition effects are excluded.
# Positive result = cash invested; negative result = cash source.
$wcCashContribution = @{
    FY2025 = @([decimal]-145, [decimal]52, [decimal]-132, [decimal]-591, [decimal]-221, [decimal]-51)
    FY2024 = @([decimal]-78, [decimal]-57, [decimal]-40, [decimal]-453, [decimal]115, [decimal]-367)
    FY2023 = @([decimal]-778, [decimal]-69, [decimal]580, [decimal]196, [decimal]328, [decimal]59)
    YTD2026 = @([decimal]174, [decimal]11, [decimal]101, [decimal]-185, [decimal]88, [decimal]16)
    YTD2025 = @([decimal]-118, [decimal]-25, [decimal]-157, [decimal]-467, [decimal]-195, [decimal]-44)
}
function Sum-Decimal([decimal[]]$values) {
    $sum = [decimal]0
    foreach ($value in $values) { $sum += $value }
    return $sum
}
function Get-WcInvestment([string]$period) {
    return -1 * (Sum-Decimal $wcCashContribution[$period])
}
$ttmWcInvestment = (Get-WcInvestment 'FY2025') + (Get-WcInvestment 'YTD2026') - (Get-WcInvestment 'YTD2025')

# Approximate segment unit economics. Average membership is the arithmetic mean of beginning-
# and end-period membership; this is only an approximation, especially for seasonal Marketplace.
$segments2025 = @(
    @{ Name = 'Medicaid'; Revenue = [decimal]32240; MedicalCost = [decimal]29588; Margin = [decimal]2652; BeginMembersM = [decimal]4.890; EndMembersM = [decimal]4.568; Months = [decimal]12 },
    @{ Name = 'Medicare'; Revenue = [decimal]6235; MedicalCost = [decimal]5760; Margin = [decimal]475; BeginMembersM = [decimal]0.242; EndMembersM = [decimal]0.262; Months = [decimal]12 },
    @{ Name = 'Marketplace'; Revenue = [decimal]4487; MedicalCost = [decimal]4064; Margin = [decimal]423; BeginMembersM = [decimal]0.403; EndMembersM = [decimal]0.655; Months = [decimal]12 }
)
$segmentsYtd2026 = @(
    @{ Name = 'Medicaid'; Revenue = [decimal]24175; MedicalCost = [decimal]22382; Margin = [decimal]1793; BeginMembersM = [decimal]4.568; EndMembersM = [decimal]4.372; Months = [decimal]9 },
    @{ Name = 'Medicare'; Revenue = [decimal]4698; MedicalCost = [decimal]4285; Margin = [decimal]413; BeginMembersM = [decimal]0.262; EndMembersM = [decimal]0.222; Months = [decimal]9 },
    @{ Name = 'Marketplace'; Revenue = [decimal]1994; MedicalCost = [decimal]1761; Margin = [decimal]233; BeginMembersM = [decimal]0.655; EndMembersM = [decimal]0.267; Months = [decimal]9 }
)

function Get-UnitEconomics($segment) {
    $averageMembersM = ([decimal]$segment.BeginMembersM + [decimal]$segment.EndMembersM) / [decimal]2
    return [pscustomobject]@{
        Segment = $segment.Name
        AverageMembersM = [decimal]::Round($averageMembersM, 3)
        PremiumPMPM = [decimal]::Round(([decimal]$segment.Revenue / $averageMembersM / [decimal]$segment.Months), 2)
        MedicalCostPMPM = [decimal]::Round(([decimal]$segment.MedicalCost / $averageMembersM / [decimal]$segment.Months), 2)
        MedicalMarginPMPM = [decimal]::Round(([decimal]$segment.Margin / $averageMembersM / [decimal]$segment.Months), 2)
    }
}

# Rough national enrollment shares; denominator dates/definitions differ and are shown in the report.
$nationalEnrollment = @(
    @{ Segment = 'Medicaid'; MolinaMembersM = [decimal]4.372; NationalMembersM = [decimal]67.9 },
    @{ Segment = 'Medicare'; MolinaMembersM = [decimal]0.222; NationalMembersM = [decimal]34.9 },
    @{ Segment = 'Marketplace'; MolinaMembersM = [decimal]0.267; NationalMembersM = [decimal]23.1 }
)

Write-Output "Known decimal check: 2 + 3 = $knownCheck"
Write-Output ""
Write-Output 'Baseline (USD millions; working-capital investment positive = use of cash):'
foreach ($metric in @('Revenue','OperatingIncome','NetIncome','DA','Capex','SBC','Acquisitions','PremiumRevenue','MedicalCost')) {
    [pscustomobject]@{
        Line = $metric; TTM = Get-Ttm $metric; FY2025 = $fy2025[$metric]
        FY2024 = $fy2024[$metric]; FY2023 = $fy2023[$metric]
    }
}
[pscustomobject]@{
    Line = 'AcquiredIdentifiableIntangiblesMemo'; TTM = $acquiredIntangibles.TTM
    FY2025 = $acquiredIntangibles.FY2025; FY2024 = $acquiredIntangibles.FY2024; FY2023 = $acquiredIntangibles.FY2023
}
[pscustomobject]@{
    Line = 'GrossCapitalizedSoftwareIncreaseMemo'; TTM = 'not disclosed'
    FY2025 = $grossCapitalizedSoftwareIncrease.FY2025; FY2024 = $grossCapitalizedSoftwareIncrease.FY2024; FY2023 = $grossCapitalizedSoftwareIncrease.FY2023
}

Write-Output ''
Write-Output 'Derived consolidated margins:'
foreach ($period in @(
    @{ Name = 'TTM'; Data = @{ Revenue = Get-Ttm 'Revenue'; OperatingIncome = Get-Ttm 'OperatingIncome'; PremiumRevenue = Get-Ttm 'PremiumRevenue'; MedicalCost = Get-Ttm 'MedicalCost' } },
    @{ Name = 'FY2025'; Data = $fy2025 }, @{ Name = 'FY2024'; Data = $fy2024 }, @{ Name = 'FY2023'; Data = $fy2023 }
)) {
    [pscustomobject]@{
        Period = $period.Name
        OperatingMarginPct = [decimal]::Round(([decimal]$period.Data.OperatingIncome / [decimal]$period.Data.Revenue * [decimal]100), 2)
        ConsolidatedMcrPct = [decimal]::Round(([decimal]$period.Data.MedicalCost / [decimal]$period.Data.PremiumRevenue * [decimal]100), 2)
    }
}
[pscustomobject]@{
    Line = 'OperatingWorkingCapitalInvestment'; TTM = $ttmWcInvestment
    FY2025 = Get-WcInvestment 'FY2025'; FY2024 = Get-WcInvestment 'FY2024'; FY2023 = Get-WcInvestment 'FY2023'
}

Write-Output ""
Write-Output 'Approximate segment PMPM unit economics for FY2025:'
$segments2025 | ForEach-Object { Get-UnitEconomics $_ } | Format-Table -AutoSize
Write-Output 'Approximate segment PMPM unit economics for nine months ended September 2026:'
$segmentsYtd2026 | ForEach-Object { Get-UnitEconomics $_ } | Format-Table -AutoSize

Write-Output 'Rough national enrollment shares (not like-for-like dates/definitions):'
foreach ($item in $nationalEnrollment) {
    [pscustomobject]@{
        Segment = $item.Segment
        MolinaMembersM = $item.MolinaMembersM
        NationalMembersM = $item.NationalMembersM
        SharePct = [decimal]::Round(($item.MolinaMembersM / $item.NationalMembersM * [decimal]100), 2)
    }
}

# Segment margin reconciliation to consolidated FY2025 operating income.
$segmentMargin2025 = [decimal]2652 + [decimal]475 + [decimal]423 + [decimal]14 + [decimal]9
$unallocatedOperatingContribution2025 = [decimal]2287 - [decimal]5079
$reconciledOperatingIncome2025 = $segmentMargin2025 + $unallocatedOperatingContribution2025
Write-Output ""
Write-Output "FY2025 segment margin total: $segmentMargin2025"
Write-Output "FY2025 unallocated operating contribution: $unallocatedOperatingContribution2025"
Write-Output "FY2025 reconciled operating income: $reconciledOperatingIncome2025"
if ($reconciledOperatingIncome2025 -ne [decimal]781) { throw 'Segment reconciliation failed.' }
