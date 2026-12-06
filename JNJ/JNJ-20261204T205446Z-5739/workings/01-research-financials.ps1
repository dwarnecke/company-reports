# All financial inputs are USD millions, except share counts in millions and tax rates.
# JNJ FY2025 10-K consolidated earnings and cash flows, Note 12 and Note 17.
# JNJ Q3 2026 10-Q same statements, Notes 8 and 9 and cover.
$ErrorActionPreference = 'Stop'
$annual = @(
    @{ Period='FY2025'; Sales=94193; Gross=63937; Sga=23676; Rd=14665; Impair=81; Restructure=228; Pretax=32581; InterestExpense=971; InterestIncome=1056; Net=26804; ContNet=26804; DA=7503; Capex=4832; AR=-1781; Inventory=-1450; AP=2377; OtherAssets=-6167; OtherLiabilities=-5697; SBC=1354; Mna=17541; Iprd=385; OtherInvesting=162; CFO=24530; BuybackCash=5953; BuybackBooked=5953; BuybackShares=33.903 }
    @{ Period='FY2024'; Sales=88821; Gross=61350; Sga=22869; Rd=17232; Impair=211; Restructure=234; Pretax=16687; InterestExpense=755; InterestIncome=1332; Net=14066; ContNet=14066; DA=7339; Capex=4424; AR=-406; Inventory=-1128; AP=1621; OtherAssets=1717; OtherLiabilities=33; SBC=1176; Mna=15146; Iprd=1783; OtherInvesting=174; CFO=24266; BuybackCash=2432; BuybackBooked=2407; BuybackShares=15.183 }
    @{ Period='FY2023'; Sales=85159; Gross=58606; Sga=21512; Rd=15085; Impair=313; Restructure=489; Pretax=15062; InterestExpense=772; InterestIncome=1261; Net=35153; ContNet=13326; DA=7486; Capex=4543; AR=-624; Inventory=-1323; AP=2346; OtherAssets=-3480; OtherLiabilities=5588; SBC=1162; Mna=0; Iprd=470; OtherInvesting=-12; CFO=22791; BuybackCash=5054; BuybackBooked=5079; BuybackShares=31.085 }
)
$nine26 = @{ Sales=74771; Gross=50517; Sga=18751; Rd=11832; Impair=375; Restructure=247; Pretax=12771; InterestExpense=770; InterestIncome=634; Net=10979; ContNet=10979; DA=6080; Capex=3732; AR=-1759; Inventory=-1152; AP=1449; OtherAssets=1421; OtherLiabilities=1084; SBC=1115; Mna=352; Iprd=995; OtherInvesting=199; CFO=18850; BuybackCash=5958 }
$nine25 = @{ Sales=69629; Gross=47341; Sga=16923; Rd=10413; Impair=0; Restructure=144; Pretax=27615; InterestExpense=757; InterestIncome=819; Net=21688; ContNet=21688; DA=5492; Capex=2995; AR=-2172; Inventory=-1404; AP=1111; OtherAssets=-7653; OtherLiabilities=-6196; SBC=1045; Mna=14459; Iprd=385; OtherInvesting=99; CFO=17221; BuybackCash=4029 }
$recent = @{ CommonShares=2407.310266; LatestQBasic=2409.6; LatestQDiluted=2448.6; ShortDebt=8852; LongDebt=35799; Cash=16910; Securities=318 }
$segmentSales = @{ PharmaFY=60401; Pharma26=48567; Pharma25=44638; DevicesFY=33792; Devices26=26204; Devices25=24991 }

if (([decimal]94 + [decimal]75 - [decimal]70) -ne [decimal]99) { throw 'Known TTM calculation failed' }
$ttm = @{ Period='TTM Sep 2026' }
foreach ($key in $nine26.Keys) {
    $ttm[$key] = [decimal]$annual[0][$key] + [decimal]$nine26[$key] - [decimal]$nine25[$key]
}
foreach ($period in @($ttm) + $annual) {
    $ebit = [decimal]$period.Pretax + [decimal]$period.InterestExpense - [decimal]$period.InterestIncome
    $op = [decimal]$period.Gross - [decimal]$period.Sga - [decimal]$period.Rd - [decimal]$period.Impair - [decimal]$period.Restructure
    $wc = -([decimal]$period.AR + [decimal]$period.Inventory + [decimal]$period.AP)
    "PERIOD $($period.Period)"
    foreach ($key in @('Sales','Net','ContNet','DA','Capex','SBC','Rd','Mna','Iprd','OtherInvesting','CFO','BuybackCash','InterestExpense')) {
        "$key = $($period[$key])"
    }
    "Operating subtotal = $op. EBIT including other = $ebit. Core WC investment = $wc."
    "AP, AR, inventory cash effects = $($period.AP), $($period.AR), $($period.Inventory)."
    "Other assets and other liabilities combined cash effect = $([decimal]$period.OtherAssets + [decimal]$period.OtherLiabilities)."
    "CFO less PP&E = $([decimal]$period.CFO - [decimal]$period.Capex)."
    "EBIT & operating-subtotal gross interest coverage = $([decimal]::Round($ebit / [decimal]$period.InterestExpense,2))x & $([decimal]::Round($op / [decimal]$period.InterestExpense,2))x."
    if ($period.ContainsKey('BuybackShares')) {
        "Average repurchase price (treasury stock disclosure) = $([decimal]::Round([decimal]$period.BuybackBooked / [decimal]$period.BuybackShares,2))."
    }
}
"Diluted common-equivalent estimate = $([decimal]$recent.CommonShares + [decimal]$recent.LatestQDiluted - [decimal]$recent.LatestQBasic) million."
"Subtotal debt = $([decimal]$recent.ShortDebt + [decimal]$recent.LongDebt) million."
"TTM Innovative Medicine = $([decimal]$segmentSales.PharmaFY + [decimal]$segmentSales.Pharma26 - [decimal]$segmentSales.Pharma25)."
"TTM MedTech = $([decimal]$segmentSales.DevicesFY + [decimal]$segmentSales.Devices26 - [decimal]$segmentSales.Devices25)."

