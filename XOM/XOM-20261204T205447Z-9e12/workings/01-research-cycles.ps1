# USD millions, except Brent dollars per barrel and world demand million barrels/day.
# Sources: XOM annual reports FY16, FY20, FY22, FY25, EIA Brent and oil balances.
# WC is receivables + inventories + other current assets + payables on the cash flow statement.
$history = @(
    @{ Year=2014; Sales=394105; RemovedSalesTax=29342; Pretax=51630; Interest=286; Equity=13323; Other=4511; Net=32520; DDA=17297; CashPPE=32952; WCCash=3118-1343-68-6639; SBC=780; Advances=1631; InvestingInflows=3346; OperatingCash=45116; Brent=98.97; Demand=93 }
    @{ Year=2015; Sales=259488; RemovedSalesTax=22678; Pretax=21966; Interest=311; Equity=7644; Other=1750; Net=16150; DDA=18048; CashPPE=26490; WCCash=4692-379+45-7471; SBC=828; Advances=607; InvestingInflows=842; OperatingCash=30344; Brent=52.32; Demand=95 }
    @{ Year=2016; Sales=218608; RemovedSalesTax=21090; Pretax=7969; Interest=453; Equity=4806; Other=2680; Net=7840; DDA=22308; CashPPE=16163; WCCash=-2090-388+171+915; SBC=796; Advances=1417; InvestingInflows=902; OperatingCash=22082; Brent=43.64; Demand=97 }
    @{ Year=2017; Sales=237162; RemovedSalesTax=0; Pretax=18674; Interest=601; Equity=5380; Other=1821; Net=19710; DDA=19893; CashPPE=15402; WCCash=-3954-1682-117+5104; SBC=801; Advances=5507; InvestingInflows=2076; OperatingCash=30066; Brent=54.13; Demand=98 }
    @{ Year=2018; Sales=279332; RemovedSalesTax=0; Pretax=30953; Interest=766; Equity=7355; Other=3525; Net=20840; DDA=18745; CashPPE=19574; WCCash=-545-3107-25+2321; SBC=758; Advances=1981; InvestingInflows=986; OperatingCash=36014; Brent=71.34; Demand=100 }
    @{ Year=2019; Sales=255583; RemovedSalesTax=0; Pretax=20056; Interest=830; Equity=5441; Other=3914; Net=14340; DDA=18998; CashPPE=24361; WCCash=-2640+72-234+3725; SBC=697; Advances=3905; InvestingInflows=1490; OperatingCash=29716; Brent=64.30; Demand=101 }
    @{ Year=2020; Sales=178574; RemovedSalesTax=0; Pretax=-28883; Interest=1158; Equity=1732; Other=1196; Net=-22440; DDA=46009; CashPPE=17282; WCCash=5384-315+420-7142; SBC=696; Advances=4857; InvestingInflows=2681; OperatingCash=14668; Brent=41.96; Demand=92 }
    @{ Year=2021; Sales=276692; RemovedSalesTax=0; Pretax=31234; Interest=947; Equity=6657; Other=2291; Net=23040; DDA=20607; CashPPE=12076; WCCash=-12098-489-71+16820; SBC=534; Advances=2817; InvestingInflows=1482; OperatingCash=48129; Brent=70.86; Demand=97 }
    @{ Year=2022; Sales=398675; RemovedSalesTax=0; Pretax=77753; Interest=798; Equity=11463; Other=3542; Net=55740; DDA=24040; CashPPE=18407; WCCash=-11019-6947-688+18460; SBC=481; Advances=3090; InvestingInflows=1508; OperatingCash=76797; Brent=100.93; Demand=100 }
    @{ Year=2023; Sales=334697; RemovedSalesTax=0; Pretax=52783; Interest=849; Equity=6385; Other=3500; Brent=82.49; Demand=102 }
    @{ Year=2024; Sales=339247; RemovedSalesTax=0; Pretax=48873; Interest=996; Equity=6194; Other=4144; Brent=80.52; Demand=103 }
    @{ Year=2025; Sales=323905; RemovedSalesTax=0; Pretax=41268; Interest=603; Equity=5064; Other=3269; Brent=69.14; Demand=104.4 }
)
$cycles = @( @{ Peak=2014; Trough=2016; End=2016 }, @{ Peak=2018; Trough=2020; End=2021 }, @{ Peak=2022; Trough=2025; End=2025 } )
$liquidity = @{ DatedBasic=4079.222444; SeptemberDiluted=4123.611222; FYRepurchasePlan=20000; NineMonthRepurchaseCash=15110; PastDaysQ4=65; CalendarDaysQ4=92; Q3BuybackPrice=155.87 }
$byYear = @{}
'Year | Sales on comparable basis | EBIT proxy | Operating margin % | Net | DDA | Cash PP&E | WC investment | SBC | Advances | Other investing inflows | Operating cash | Brent times volume USD bn'
foreach ($h in $history) {
    $sales = [decimal]$h.Sales - [decimal]$h.RemovedSalesTax
    $op = [decimal]$h.Pretax + [decimal]$h.Interest - [decimal]$h.Equity - [decimal]$h.Other
    $margin = $op / $sales
    $oilProxy = [decimal]$h.Brent * [decimal]$h.Demand * [decimal]0.365
    $byYear[$h.Year] = @{ Margin=$margin; OilProxy=$oilProxy }
    "$($h.Year) | $sales | $op | $([decimal]::Round($margin * [decimal]100,2)) | $($h.Net) | $($h.DDA) | $($h.CashPPE) | $(-[decimal]$h.WCCash) | $($h.SBC) | $($h.Advances) | $($h.InvestingInflows) | $($h.OperatingCash) | $([decimal]::Round($oilProxy,1))"
}
foreach ($cycle in $cycles) {
    $marginSum = [decimal]0
    foreach ($year in $cycle.Peak..$cycle.End) { $marginSum += $byYear[$year].Margin }
    $average = $marginSum / [decimal]($cycle.End - $cycle.Peak + 1)
    $draw = $byYear[$cycle.Trough].OilProxy / $byYear[$cycle.Peak].OilProxy - [decimal]1
    "$($cycle.Peak) to $($cycle.Trough) | revenue proxy change: $([decimal]::Round($draw * [decimal]100,1))% | mean operating margin through $($cycle.End): $([decimal]::Round($average * [decimal]100,2))%"
}
$remainingBuybacks = [decimal]$liquidity.FYRepurchasePlan - [decimal]$liquidity.NineMonthRepurchaseCash
$shareMovement = $remainingBuybacks * [decimal]$liquidity.PastDaysQ4 / [decimal]$liquidity.CalendarDaysQ4 / [decimal]$liquidity.Q3BuybackPrice
"Estimated December diluted shares: $([decimal]::Round([decimal]$liquidity.SeptemberDiluted - $shareMovement,2)) million"


$gasolineAndWti = @{ 2014=@(2.485,93.17); 2016=@(1.335,43.29); 2018=@(1.887,65.23); 2020=@(1.124,39.16); 2022=@(2.949,94.90); 2025=@(2.017,65.39) }
foreach ($year in ($gasolineAndWti.Keys | Sort-Object)) {
    $prices = $gasolineAndWti[$year]
    "$year gasoline less WTI (USD/bbl): $([decimal]::Round([decimal]$prices[0] * [decimal]42 - [decimal]$prices[1], 2))"
}
