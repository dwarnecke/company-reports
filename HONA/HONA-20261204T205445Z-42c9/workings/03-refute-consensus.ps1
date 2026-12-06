param()
$ErrorActionPreference = 'Stop'

# MarketScreener annual consensus as of December 3, 2026, USD billions.
$annualSales = [decimal[]]@(18.453,19.772,21.292)
$annualNI = [decimal[]]@(2.362,2.739,3.142)
$actualNineMonthsSales = [decimal]13.518
$actualNineMonthsNI = [decimal]1.606
$shares = [decimal]0.317731836
$firstFiscalStub = [decimal]27/96
$firstNextYear = [decimal]338/365
$secondFiscalStub = [decimal]27/365
$secondNextYear = [decimal]339/366

function Num([decimal]$number,[string]$format = '0.000') {
    $number.ToString($format,[cultureinfo]::InvariantCulture)
}
function Bundle($numbers) {
    (@($numbers | ForEach-Object { Num $_ }) -join ' / ')
}

$verification = Import-Csv (Join-Path $PSScriptRoot '03-refute-checks.csv')
$financials = @{}
foreach ($item in $verification) {
    if ($item.Id -ne 'E') {
        $financials[$item.Id] = Import-Csv (Join-Path $PSScriptRoot ('03-refute-' + $item.Id + '.csv'))
    }
}
$sales = @([decimal](($annualSales[0]-$actualNineMonthsSales)*$firstFiscalStub+$annualSales[1]*$firstNextYear),[decimal]($annualSales[1]*$secondFiscalStub+$annualSales[2]*$secondNextYear))
$netIncome = @([decimal](($annualNI[0]-$actualNineMonthsNI)*$firstFiscalStub+$annualNI[1]*$firstNextYear),[decimal]($annualNI[1]*$secondFiscalStub+$annualNI[2]*$secondNextYear))

$series = foreach ($idx in 0,1) {
    $case = $financials['A'][$idx]
    $caseSales = [decimal]$case.Revenue
    $caseNI = [decimal]$case.NI
    $weightedSales = [decimal]0
    $weightedNI = [decimal]0
    foreach ($item in $verification) {
        if ($item.Id -ne 'E') {
            $record = $financials[$item.Id][$idx]
            $weightedSales += [decimal]$item.Prob*[decimal]$record.Revenue
            $weightedNI += [decimal]$item.Prob*[decimal]$record.NI
        }
    }
    $gap = $netIncome[$idx]-$caseNI
    $scale = ($sales[$idx]-$caseSales)*($caseNI/$caseSales)
    $residual = $gap-$scale
    if ($gap -ne $scale+$residual) { throw 'Consensus gap bridge does not reconcile.' }
    [pscustomobject]@{
        Period=$idx+1; ConsensusSales=$sales[$idx]; ConsensusNI=$netIncome[$idx]; ConsensusEPS=$netIncome[$idx]/$shares
        WeightedSales=$weightedSales; WeightedNI=$weightedNI; WeightedEPS=$weightedNI/$shares
        AR=$caseSales; ANI=$caseNI; AEPS=$caseNI/$shares; Gap=$gap; Scale=$scale; Unallocated=$residual
    }
}
$series | Export-Csv -NoTypeInformation (Join-Path $PSScriptRoot '03-refute-consensus.csv')

$tables = @(
    '| Period | Series | Revenue | Net income | EPS |'
    '|---|---|---:|---:|---:|'
    foreach ($row in $series) {
        "| $($row.Period) | Rebased annual consensus | $(Num $row.ConsensusSales) | $(Num $row.ConsensusNI) | $(Num $row.ConsensusEPS '0.00') |"
        "| $($row.Period) | Probability-weighted model | $(Num $row.WeightedSales) | $(Num $row.WeightedNI) | $(Num $row.WeightedEPS '0.00') |"
        "| $($row.Period) | A Backlog Conversion | $(Num $row.AR) | $(Num $row.ANI) | $(Num $row.AEPS '0.00') |"
    }
    ''
    '| Period | Net income gap | Basis | Scale | Margin |'
    '|---|---:|---|---:|---|'
    foreach ($row in $series) {
        $sign = '+0.000;-0.000;0.000'
        "| $($row.Period) | $(Num $row.Gap $sign) | Not computable | $(Num $row.Scale $sign) | Not computable separately. Basis plus margin $(Num $row.Unallocated $sign). |"
    }
    ''
    '| ID | P5 sales | P10 sales | P8–10 incremental EBIT margin | P10 growth | P8 EBIT margin | P10 EBIT margin | P10 debt |'
    '|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($item in $verification) {
        if ($item.Id -eq 'E') { continue }
        $rows = $financials[$item.Id]
        $five = $rows[4]
        $eight = $rows[7]
        $last = $rows[9]
        $m = ([decimal]$last.EBIT-[decimal]$eight.EBIT)/([decimal]$last.Revenue-[decimal]$eight.Revenue)
        "| $($item.Id) | $(Num $five.Revenue) | $(Num $last.Revenue) | $(Num $m '0.0%') | $(Num $last.Growth '0.0%') | $(Num $eight.Margin '0.0%') | $(Num $last.Margin '0.0%') | $(Num $last.Debt) |"
    }
    ''
    foreach ($item in $verification) {
        if ($item.Id -eq 'E') { continue }
        "#### $($item.Id) $($item.Name)"
        ''
        '| P | Segment sales | Sales | EBIT | Interest / tax / NCI | Common NI | D&A / capex / WC / other | Net borrowing | FCFE / PV | Assets / operating liabilities / debt / common equity |'
        '|--:|---|---:|---:|---|---:|---|---:|---|---|'
        foreach ($row in $financials[$item.Id]) {
            $other = [decimal]$row.Engineering+[decimal]$row.LegacyCash
            "| $($row.P) | $(Bundle ($row.ES,$row.EPSegment,$row.CS)) | $(Num $row.Revenue) | $(Num $row.EBIT) | $(Bundle ($row.Interest,$row.Tax,$row.NCI)) | $(Num $row.NI) | $(Bundle ($row.DA,$row.Capex,$row.WC,$other)) | $(Num $row.NewDebt) | $(Bundle ($row.OwnerCF,$row.PV)) | $(Bundle ($row.Assets,$row.Liabilities,$row.Debt,$row.Equity)) |"
        }
        ''
    }
    '| ID | R | Terminal NOPAT | Terminal investment | Common NI | Net borrowing | FCFE | Terminal value | PV of terminal | PV of P1–10 | Unfloored $/share |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($item in $verification) {
        if ($item.Id -eq 'E') { continue }
        "| $($item.Id) | $(Num $item.R '0.0%') | $(Num $item.NOPAT) | $(Num $item.TerminalReinvest) | $(Num $item.TerminalNI) | $(Num $item.TerminalBorrow) | $(Num $item.TerminalCF) | $(Num $item.TV) | $(Num $item.TVPV) | $(Num $item.ExplicitPV) | $(Num $item.Raw '0.00') |"
    }
)
$tables | Set-Content -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-tables.md')
$tables
