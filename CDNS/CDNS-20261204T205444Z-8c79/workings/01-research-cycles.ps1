$ErrorActionPreference = 'Stop'

# USD millions. Cadence 2008, 2010, 2019 and 2022 10-K, Item 8, plus 2023 10-K.
# Cash-flow working capital sums receivables, installment receivables where shown,
# inventory, prepaids, accounts payable/accruals and deferred revenue.
$rows = [ordered]@{
    FY2007 = @{ Sales=1615.013d; EBIT=317.9d; Net=286.8d; DA=130.649d; Capex=81.795d; SBC=101.415d; MAndA=80.725d; OtherSoftware=2.000d; WC=@(15.762d,-393.658d,6.197d,-0.603d,20.352d,44.775d) }
    FY2008 = @{ Sales=1038.614d; EBIT=-1573.268d; Net=-1856.715d; DA=126.489d; Capex=97.290d; SBC=81.274d; MAndA=20.931d; OtherSoftware=2.388d; WC=@(-31.205d,79.635d,2.584d,-4.618d,-42.882d,25.648d) }
    FY2009 = @{ Sales=852.632d; EBIT=-123.591d; Net=-149.871d; DA=93.139d; Capex=41.308d; SBC=54.706d; MAndA=14.126d; OtherSoftware=0.774d; WC=@(61.966d,114.346d,3.896d,-1.393d,-94.851d,-95.135d) }
    FY2010 = @{ Sales=935.954d; EBIT=-28.966d; Net=126.538d; DA=88.335d; Capex=34.782d; SBC=43.460d; MAndA=256.117d; OtherSoftware=2.706d; WC=@(-33.459d,104.834d,-26.528d,-22.392d,60.281d,62.531d) }
    FY2018 = @{ Sales=2138.022d; EBIT=396.209d; Net=345.777d; DA=118.721d; Capex=61.503d; SBC=167.715d; MAndA=0.000d; OtherSoftware=0.000d; WC=@(-87.083d,0.752d,-19.622d,1.553d,100.696d) }
    FY2019 = @{ Sales=2336.319d; EBIT=491.796d; Net=988.979d; DA=122.789d; Capex=74.605d; SBC=181.547d; MAndA=0.338d; OtherSoftware=0.000d; WC=@(-4.718d,-33.024d,-11.031d,33.915d,27.498d) }
    FY2020 = @{ Sales=2682.891d; EBIT=645.552d; Net=590.644d; DA=145.653d; Capex=94.813d; SBC=197.268d; MAndA=197.562d; OtherSoftware=0.000d; WC=@(-25.934d,-25.685d,-31.167d,18.394d,110.173d) }
    FY2021 = @{ Sales=2988.244d; EBIT=779.089d; Net=695.955d; DA=142.308d; Capex=65.298d; SBC=210.090d; MAndA=226.201d; OtherSoftware=1.583d; WC=@(2.014d,-39.027d,-34.342d,67.356d,100.731d) }
    FY2022 = @{ Sales=3561.718d; EBIT=1073.686d; Net=848.952d; DA=132.088d; Capex=123.215d; SBC=270.439d; MAndA=613.785d; OtherSoftware=1.000d; WC=@(-138.471d,-23.073d,-38.927d,113.945d,131.462d) }
    FY2023 = @{ Sales=4089.986d; EBIT=1251.225d }
    FY2024 = @{ Sales=4641.264d; EBIT=1350.763d }
}
$cycleYears = [ordered]@{ Recession=@('FY2007','FY2008','FY2009'); Memory2019=@('FY2018','FY2019'); Memory2023=@('FY2022','FY2023'); RecentRecovery2019=@('FY2018','FY2019','FY2020','FY2021'); RecentRecovery2023=@('FY2022','FY2023','FY2024') }
$impairments2008 = 1317.200d + 47.069d
$markets = [ordered]@{ EDA2009=@(5.8d,4.7d); Chips2019=@(468.8d,412.3d); Chips2023=@(574.1d,526.8d); FabTools2019=@(64.5d,59.8d); FabTools2023=@(107.6d,106.3d); Wafers2019=@(12541d,11677d) }

function Add-Decimals([decimal[]] $Values) {
    [decimal] $total = 0
    foreach ($value in $Values) { $total += $value }
    $total
}
if ((Add-Decimals @(0.1d,0.2d)) -ne 0.3d) { throw 'Known decimal calculation failed.' }
foreach ($year in $rows.Keys) {
    $row = $rows[$year]
    if ($row.ContainsKey('WC')) {
        '{0}: sales {1:N3}; EBIT {2:N3}; net {3:N3}; D&A {4:N3}; capex {5:N3}; SBC {6:N3}; M&A {7:N3}; other {8:N3}; WC {9:N3}' -f $year,$row.Sales,$row.EBIT,$row.Net,$row.DA,$row.Capex,$row.SBC,$row.MAndA,$row.OtherSoftware,(-(Add-Decimals $row.WC))
    }
    '{0} operating margin {1:P2}' -f $year, ($row.EBIT / $row.Sales)
}
foreach ($cycle in $cycleYears.Keys) {
    $years = $cycleYears[$cycle]
    [decimal[]] $margins = foreach ($year in $years) { $rows[$year].EBIT / $rows[$year].Sales }
    '{0} average EBIT margin {1:P2}' -f $cycle, ((Add-Decimals $margins) / $years.Length)
}
foreach ($market in $markets.Keys) { '{0} decline {1:P2}' -f $market, ($markets[$market][1] / $markets[$market][0] - 1) }
'FY2008 EBIT margin before asset impairment {0:P2}' -f (($rows.FY2008.EBIT + $impairments2008) / $rows.FY2008.Sales)
