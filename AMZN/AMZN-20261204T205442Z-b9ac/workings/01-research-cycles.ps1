$ErrorActionPreference = 'Stop'

# Filed cash flow rows are in USD millions. Positive working capital means a cash investment.
$history = @(
    @{ Year=2007; Sales=14835; Ebit=655; Net=476; Da=246; Sbc=185; Capex=224; CashOther=75; WorkingCapital=@(-303,-255,928,429,244,-211) },
    @{ Year=2008; Sales=19166; Ebit=842; Net=645; Da=287; Sbc=275; Capex=333; CashOther=494; WorkingCapital=@(-232,-218,812,247,449,-344) },
    @{ Year=2009; Sales=24509; Ebit=1129; Net=902; Da=378; Sbc=341; Capex=373; CashOther=40; WorkingCapital=@(-531,-481,1859,300,1054,-589) },
    @{ Year=2010; Sales=34204; Ebit=1406; Net=1152; Da=568; Sbc=424; Capex=979; CashOther=352; WorkingCapital=@(-1019,-295,2373,740,687,-905) },
    @{ Year=2019; Sales=280522; Ebit=14541; Net=11588; Da=21789; Sbc=6864; Capex=16861; CashOther=2461; WorkingCapital=@(-3278,-7681,8193,-1383,1711) },
    @{ Year=2020; Sales=386064; Ebit=22899; Net=21331; Da=25180; Sbc=9208; Capex=40140; CashOther=2325; WorkingCapital=@(-2849,-8169,17480,5754,1265) },
    @{ Year=2021; Sales=469822; Ebit=24879; Net=33364; Da=34433; Sbc=12757; Capex=61053; CashOther=1985; WorkingCapital=@(-9487,-18163,3602,2123,2314) },
    @{ Year=2022; Sales=513983; Ebit=12248; Net=-2722; Da=41921; Sbc=19621; Capex=63645; CashOther=8316; WorkingCapital=@(-2592,-21897,2945,-1558,2216) }
)

# Seasonally adjusted monthly retail sales including food services. Real series uses 1982-84 CPI dollars.
$retailEpisodes = @(
    @{ Name='Financial crisis'; NominalPeak=368926; NominalTrough=322634; RealPeak=175862; RealTrough=151831 },
    @{ Name='Pandemic closure'; NominalPeak=516273; NominalTrough=402157; RealPeak=198959; RealTrough=157073 },
    @{ Name='Reopening adjustment'; NominalPeak=667984; NominalTrough=648305; RealPeak=229244; RealTrough=216027 }
)

if (([decimal]100 + [decimal]20) / [decimal]10 -ne [decimal]12) { throw 'Decimal check failed.' }
'| FY | Sales | EBIT | Net income | D&A | Gross cash capex | WC investment proxy | SBC | Acquisitions and other |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach ($row in $history) {
    $investment = [decimal]0
    foreach ($component in $row.WorkingCapital) { $investment -= [decimal]$component }
    $values = @($row.Sales, $row.Ebit, $row.Net, $row.Da, $row.Capex, $investment, $row.Sbc, $row.CashOther)
    $billions = $values | ForEach-Object { ([decimal]$_ / [decimal]1000).ToString('0.000') }
    '| ' + $row.Year + ' | ' + ($billions -join ' | ') + ' |'
}
foreach ($episode in $retailEpisodes) {
    $nominal = ([decimal]$episode.NominalTrough / [decimal]$episode.NominalPeak) - [decimal]1
    $real = ([decimal]$episode.RealTrough / [decimal]$episode.RealPeak) - [decimal]1
    '{0}: nominal {1:P1}; real {2:P1}' -f $episode.Name, $nominal, $real
}
