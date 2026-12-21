$ErrorActionPreference = 'Stop'
$modelRows = Import-Csv (Join-Path $PSScriptRoot '02-model-annual.csv')
$terminalRows = Import-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv')
$names = [ordered]@{A='Portfolio Reset'; B='Program Adoption'; C='Protection Bypassed'; E='India Retained'}
$researchSize = @{A=@(3500,4250); B=@(4200,5550); C=@(2700,2950); E=@(3650,4450)}
$normalizedSales = [decimal]3434.8
$fiscalStub = [decimal]12/92
$fiscalWeight = 1-([decimal]12/365)
$q4Revenue = [decimal]1090
$q4Ebitda = [decimal]220
$coverageRequired = @([decimal]2.25,[decimal]2.50,[decimal]3.50)
$dealerBranded = [decimal]279.95
$dealerAlternate = [decimal]219.95
$marketAtTen = [decimal]85300
$labels = [ordered]@{
    'Revenue'='Revenue'
    'Branded / partner'='Brand Partner'
    'New actives / other / India'='NewActives OtherRevenue India'
    'Manufacturing / selling'='Manufacturing Selling'
    'R&D / SBC'='RD SBC'
    'EBITDA / D&A'='EBITDA DA'
    'EBIT / margin'='EBIT Margin'
    'Interest / tax'='Interest Tax'
    'Net income to common'='NI'
    'Capex / working capital investment'='Capex ChangeWC'
    'Other investment, net / borrowing'='OtherInvestment Borrowing'
    'Owner cash flow / PV'='OwnerCF PV'
    'End working capital / PP&E / intangibles'='WC PPE Intangibles'
    'Net operating assets / financing debt'='OperatingAssets Debt'
    'Other liabilities / residual capital'='OtherLiabilities Equity'
}
$lines = foreach ($id in $names.Keys) {
    $rows = @($modelRows | Where-Object ID -eq $id)
    if ($rows.Count -ne 10 -or @($rows | Where-Object { [decimal]$_.BalanceCheck -gt .0001 -or [decimal]$_.BalanceCheck -lt -.0001 }).Count -ne 0) {
        throw "Invalid forecast for $id"
    }
    '### ' + $id + ' · ' + $names[$id]
    ''
    '| Period | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($label in $labels.Keys) {
        $fields = $labels[$label].Split(' ')
        $values = foreach ($row in $rows) {
            $numbers = foreach ($field in $fields) {
                if ($field -eq 'Margin') { '{0:0.0}%' -f (100*[decimal]$row.Margin) }
                elseif ($field -eq 'OtherLiabilities') {
                    '{0:0}' -f ([decimal]$row.EnvironmentalLiability+[decimal]$row.PensionLiability+[decimal]$row.PrepaymentLiability+[decimal]$row.CreditLiability)
                } else { '{0:0}' -f ([decimal]$row.$field) }
            }
            $numbers -join ' / '
        }
        '| ' + $label + ' | ' + ($values -join ' | ') + ' |'
    }
    ''
}
$lines | Set-Content (Join-Path $PSScriptRoot '02-model-schedules.md') -Encoding utf8
$lines
foreach ($id in $names.Keys) {
    $rows = @($modelRows | Where-Object ID -eq $id)
    $terminal = $terminalRows | Where-Object ID -eq $id
    $ends = $researchSize[$id]
    $sales = [decimal]$rows[0].Revenue
    if ($id -eq 'E') { $sales -= [decimal]$rows[0].India }
    $ebitda = [decimal]$rows[0].EBITDA
    $fiscalRev = ($sales-$fiscalStub*$q4Revenue)/$fiscalWeight
    $fiscalEbitda = ($ebitda-$fiscalStub*$q4Ebitda)/$fiscalWeight
    $secondCover = [decimal]$rows[1].EBITDA/[decimal]$rows[1].Interest
    $firstCover = [decimal]$rows[0].EBITDA/[decimal]$rows[0].Interest
    $negatives = [decimal]0
    foreach ($row in $rows) { if ([decimal]$row.OwnerCF -lt 0) { $negatives -= [decimal]$row.OwnerCF } }
    '{0} fiscal 27 ex-India sales {1:0.0} and fiscal 27 group EBITDA {2:0.0}, size delta {3:P1}/{4:P1}, P1/P2 proxy cover {5:0.00}/{6:0.00}, summed owner calls {7:0.0}, unlevered cash PV {8:0.0}, P1/TM sales {9:P1}' -f $id,$fiscalRev,$fiscalEbitda,([decimal]$rows[4].Revenue/$ends[0]-1),([decimal]$rows[9].Revenue/$ends[1]-1),$firstCover,$secondCover,$negatives,([decimal]$terminal.OperatingPV),([decimal]$rows[0].Revenue/$normalizedSales-1)
    $coverageGaps = for ($i=0; $i -lt $coverageRequired.Count; $i++) {
        $gap = $coverageRequired[$i]*[decimal]$rows[$i].Interest-[decimal]$rows[$i].EBITDA
        if ($gap -lt 0) { $gap = [decimal]0 }
        '{0:0}' -f $gap
    }
    'Coverage addbacks or equivalent relief required on the proxy in P1/P2/P3, {0}.' -f ($coverageGaps -join ' / ')
    $cycleEbit = [decimal]0
    $cycleRevenue = [decimal]0
    foreach ($row in $rows[3..9]) {
        $cycleEbit += [decimal]$row.EBIT
        $cycleRevenue += [decimal]$row.Revenue
    }
    'P4–P10 average EBIT margin {0:P2}, P10 market share {1:P2}' -f ($cycleEbit/$cycleRevenue),([decimal]$rows[-1].Revenue/$marketAtTen)
}
'Dealer posted-price discount {0:P2}.' -f (1-$dealerAlternate/$dealerBranded)
