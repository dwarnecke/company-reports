$ErrorActionPreference = 'Stop'
$rawRows = Import-Csv -LiteralPath '03-refute-annual.csv'
$caseValues = Import-Csv -LiteralPath '03-refute-values.csv'
$terminalRows = Import-Csv -LiteralPath '03-refute-terminal.csv'
$modelShares = [decimal]155.912399
$discountRate = [decimal]0.096
$growth = [decimal]0.02
$tax = [decimal]0.20
$stub = [decimal]12/92
$fiscal27 = @{ Sales=3438; NetIncome=103.8; Q4Sales=1093; Q4NetIncome=107 }
$fiscal26 = @{ Q4Sales=1040; Q4NetIncome=78.32 }
$fiscal28 = @{ Sales=3591; NetIncome=172.5; Q1Sales=766.5; Q2Sales=908.3; Q3Sales=880.5 }
$caseTitles = [ordered]@{ A='Portfolio Reset'; B='Program Adoption'; C='Protection Bypassed'; E='India Retained'; F='Partner Refund' }
$fields = [ordered]@{
    'Sales / manufacturing' = 'Revenue Manufacturing'
    'EBITDA / EBIT margin' = 'EBITDA Margin'
    'Interest / cash tax / common NI' = 'Interest CashTax NI'
    'D&A / capex / working-capital investment' = 'DA Capex WorkingInvestment'
    'Other investment / net borrowing' = 'OtherInvestment Borrowing'
    'Owner cash flow / PV' = 'OwnerCF PV'
    'Closing working capital / PP&E / intangibles' = 'EndWC EndPPE EndIP'
    'Net operating assets / financing debt' = 'Assets EndDebt'
    'Other claims / residual capital' = 'OtherClaims OwnerCapital'
}

function SumGoing([object[]]$rows,[string]$field) {
    $weightedSum = [decimal]0
    foreach ($row in $rows) {
        $probability = [decimal]($caseValues | Where-Object ID -eq $row.ID).Probability
        $weightedSum += $probability*[decimal]$row.$field
    }
    return $weightedSum
}

$schedules = foreach ($id in $caseTitles.Keys) {
    $rows = @($rawRows | Where-Object ID -eq $id)
    '### ' + $id + ' - ' + $caseTitles[$id]
    ''
    '| Period | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |'
    '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($label in $fields.Keys) {
        $formatted = foreach ($row in $rows) {
            $numbers = foreach ($field in $fields[$label].Split(' ')) {
                switch ($field) {
                    'Margin' { '{0:0.0}%' -f (100*[decimal]$row.Margin) }
                    'OtherClaims' { '{0:0}' -f ([decimal]$row.Claims-[decimal]$row.EndDebt) }
                    default { '{0:0}' -f [decimal]$row.$field }
                }
            }
            $numbers -join ' / '
        }
        '| ' + $label + ' | ' + ($formatted -join ' | ') + ' |'
    }
    ''
}
$schedules | Set-Content -LiteralPath '03-refute-schedules.md' -Encoding utf8
$schedules

# Audit the originally printed tables only after reproducing the cash flows.
$originalRows = Import-Csv -LiteralPath '03-refute-original-annual.csv'
$printedFields = @{
    'Revenue'='Revenue'; 'Branded / partner'='Branded Partner'; 'New actives / other'='NewActives OtherRevenue';
    'New actives / other / India'='NewActives OtherRevenue India'; 'Manufacturing / selling'='Manufacturing Selling';
    'R&D / SBC'='RD SBC'; 'EBITDA / D&A'='EBITDA DA'; 'EBIT / margin'='EBIT Margin';
    'Interest / cash tax'='Interest CashTax'; 'Net income to common'='NI'; 'Capex / working-capital investment'='Capex WorkingInvestment';
    'Other investment / net borrowing'='OtherInvestment Borrowing'; 'Owner cash flow / PV'='OwnerCF PV';
    'Closing working capital / PP&E / intangibles'='EndWC EndPPE EndIP'; 'Net operating assets / debt'='Assets EndDebt';
    'Other liabilities / residual capital'='OtherClaims OwnerCapital';
}
$archivedId = ''
foreach ($line in Get-Content -LiteralPath '..\02-model.md' -Encoding utf8) {
    if ($line -match '^### ([ABCE])\s') { $archivedId = $Matches[1]; continue }
    if ($line.StartsWith('#')) { $archivedId = ''; continue }
    if ($archivedId -eq '' -or !$line.StartsWith('|')) { continue }
    $cells = $line.Split('|')
    $label = $cells[1].Trim()
    if (!$printedFields.ContainsKey($label) -or $cells.Count -ne 13) { continue }
    $rows = @($originalRows | Where-Object ID -eq $archivedId)
    $items = $printedFields[$label].Split(' ')
    for ($col=0; $col -lt 10; $col++) {
        $row = $rows[$col]
        $actual = $cells[$col+2].Trim().Replace([char]0x2212,'-').Split('/')
        for ($part=0; $part -lt $items.Count; $part++) {
            $item = $items[$part]
            if ($item -eq 'Margin') { $expected = '{0:0.0}%' -f (100*[decimal]$row.Margin) }
            elseif ($item -eq 'OtherClaims') { $expected = '{0:0}' -f ([decimal]$row.Claims-[decimal]$row.EndDebt) }
            else { $expected = '{0:0}' -f [decimal]$row.$item }
            if ($actual[$part].Trim() -ne $expected) {
                'Archived {0} P{1} {2} printed {3}, rebuilt {4}' -f $archivedId,($col+1),$item,$actual[$part].Trim(),$expected
            }
        }
    }
}

$marketQ428 = [decimal]$fiscal28.Sales-[decimal]$fiscal28.Q1Sales-[decimal]$fiscal28.Q2Sales-[decimal]$fiscal28.Q3Sales
$market = @{
    1=@{Revenue=[decimal]$fiscal27.Sales+$stub*([decimal]$fiscal26.Q4Sales-[decimal]$fiscal27.Q4Sales);
        Income=[decimal]$fiscal27.NetIncome+$stub*([decimal]$fiscal26.Q4NetIncome-[decimal]$fiscal27.Q4NetIncome)}
    2=@{Revenue=[decimal]$fiscal28.Sales+$stub*([decimal]$fiscal27.Q4Sales-$marketQ428);
        Income=[decimal]$fiscal28.NetIncome+$stub*[decimal]$fiscal27.Q4NetIncome-([decimal]12/366)*[decimal]$fiscal28.NetIncome}
}
$survivalWeight = [decimal]0
foreach ($value in $caseValues | Where-Object ID -ne 'D') { $survivalWeight += [decimal]$value.Probability }
$diagnostics = foreach ($year in 1..2) {
    $all = @($rawRows | Where-Object Period -eq $year)
    $mostLikely = $all | Where-Object ID -eq 'A'
    $published = $market[$year]
    $knownRevenue = SumGoing $all 'Revenue'
    $knownIncome = SumGoing $all 'NI'
    $gap = $published.Income-[decimal]$mostLikely.NI
    $scale = ($published.Revenue-[decimal]$mostLikely.Revenue)*[decimal]$mostLikely.NI/[decimal]$mostLikely.Revenue
    [pscustomobject]@{
        Period=$year; MarketRevenue=$published.Revenue; MarketNI=$published.Income; MarketEPS=$published.Income/$modelShares;
        CaseRevenue=[decimal]$mostLikely.Revenue; CaseNI=[decimal]$mostLikely.NI; CaseEPS=[decimal]$mostLikely.NI/$modelShares;
        KnownWeightedRevenue=$knownRevenue; KnownWeightedIncome=$knownIncome; KnownWeightedEPS=$knownIncome/$modelShares;
        ConditionalRevenue=$knownRevenue/$survivalWeight; ConditionalNI=$knownIncome/$survivalWeight;
        ConditionalEPS=$knownIncome/$survivalWeight/$modelShares;
        NetIncomeGap=$gap; Scale=$scale; UndecomposedBasisAndMargin=$gap-$scale;
    }
}
$diagnostics | Export-Csv '03-refute-consensus.csv' -NoTypeInformation
$diagnostics | Format-List
foreach ($id in $caseTitles.Keys) {
    $rows = @($rawRows | Where-Object ID -eq $id)
    $term = $terminalRows | Where-Object ID -eq $id
    $last = $rows[-1]
    $liability = [decimal]$last.PrepaymentBalance
    $period1EbitdaFiscal = ($( [decimal]$rows[0].EBITDA )-220*$stub)/(1-[decimal]12/365)
    $factor = [decimal]1
    $beforeFinancePV = [decimal]0
    foreach ($row in $rows) {
        $factor *= 1+$discountRate
        $operatingIncome = [decimal]$row.EBIT
        $cashOperatingTaxes = [math]::Max([decimal]0,$operatingIncome)*$tax
        $beforeFinancePV += ($operatingIncome-$cashOperatingTaxes+[decimal]$row.DA-[decimal]$row.Capex-
            [decimal]$row.WorkingInvestment-[decimal]$row.OtherInvestment)/$factor
    }
    $beforeFinancePV += ([decimal]$term.TerminalNOPAT-[decimal]$term.TerminalInvest-12)/($discountRate-$growth)/$factor
    $beforeFinancePV -= [decimal]$term.AdvancePV
    '{0} P1/R fiscal EBITDA {1:F2}; P10 margin {2:P2}; explicit PV {3:F2}; TV PV {4:F2}; finite claim PV {5:F2}; NI/NOPAT/netI/debt/CF {6:F2}/{7:F2}/{8:F2}/{9:F2}/{10:F2}, remaining Corteva {11:F2}' -f
        $id,$period1EbitdaFiscal,[decimal]$last.Margin,[decimal]$term.ExplicitPV,[decimal]$term.TerminalPV,
        [decimal]$term.AdvancePV,[decimal]$term.TerminalNI,[decimal]$term.TerminalNOPAT,[decimal]$term.TerminalInvest,
        [decimal]$term.TerminalBorrow,[decimal]$term.TerminalCash,$liability
    '{0} Operating PV before debt and interest {1:F2}' -f $id,$beforeFinancePV
}
