# Lennar Corporation (LEN) research-stage baseline calculations
# Units are $ millions except per-share, per-home, share and ratio data.
# Positive working-capital values mean investment/use of cash.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Pct([decimal]$n, [decimal]$d) {
    if ($d -eq 0) { return [decimal]0 }
    return $n / $d * 100
}

function Show-Bridge($name, [decimal]$fy, [decimal]$cytd, [decimal]$pytd) {
    $ttm = $fy + $cytd - $pytd
    Write-Host ('{0,-24} FY={1,12:N3}  CYTD={2,12:N3}  PYTD={3,12:N3}  TTM={4,12:N3}' -f $name,$fy,$cytd,$pytd,$ttm)
    return $ttm
}

# Small known check requested by the analytical policy.
$decimalCheck = [decimal]1.2 + [decimal]3.4
if ($decimalCheck -ne [decimal]4.6) { throw 'Decimal arithmetic check failed.' }
'Decimal test: 1.2 + 3.4 = {0:N1}' -f $decimalCheck
''
'TTM bridges ($m): FY2025 + 9M2026 - 9M2025'

$ttmRevenue = Show-Bridge 'Revenue' 34186.934 22605.467 24819.325
$ttmNetIncome = Show-Bridge 'Net income attributable' 2078.179 818.031 1587.942
$ttmDA = Show-Bridge 'D&A' 134.310 104.610 99.326
$ttmCapex = Show-Bridge 'Capital expenditures' 188.629 40.829 103.424
$ttmSBC = Show-Bridge 'Stock compensation' 163.494 117.907 138.363

# Cash-flow statement working-capital components. Positive values below are
# reported cash inflows; working-capital investment is the negative of the sum.
$wc = @(
    [pscustomobject]@{Line='Receivables'; FY=[decimal]66.764; CYTD=[decimal]333.172; PYTD=[decimal]-10.286},
    [pscustomobject]@{Line='Inventories'; FY=[decimal]-150.921; CYTD=[decimal]-1738.751; PYTD=[decimal]-1314.933},
    [pscustomobject]@{Line='Land-option deposits and pre-acquisition costs'; FY=[decimal]-1549.664; CYTD=[decimal]-794.939; PYTD=[decimal]-1248.390},
    [pscustomobject]@{Line='Other assets'; FY=[decimal]-186.071; CYTD=[decimal]-103.469; PYTD=[decimal]-209.892},
    [pscustomobject]@{Line='Loans held for sale'; FY=[decimal]123.733; CYTD=[decimal]392.267; PYTD=[decimal]240.394},
    [pscustomobject]@{Line='Accounts payable and other liabilities'; FY=[decimal]-690.751; CYTD=[decimal]-371.236; PYTD=[decimal]-978.048}
)
$wcFyCash = ($wc | Measure-Object FY -Sum).Sum
$wcCytdCash = ($wc | Measure-Object CYTD -Sum).Sum
$wcPytdCash = ($wc | Measure-Object PYTD -Sum).Sum
$wcTtmCash = $wcFyCash + $wcCytdCash - $wcPytdCash
$wcFyInvestment = -$wcFyCash
$wcCytdInvestment = -$wcCytdCash
$wcPytdInvestment = -$wcPytdCash
$wcTtmInvestment = -$wcTtmCash
foreach ($row in $wc) {
    $rowTtm = $row.FY + $row.CYTD - $row.PYTD
    '  {0,-46} {1,12:N3}' -f $row.Line,$rowTtm
}
'Working-capital investment FY={0:N3} CYTD={1:N3} PYTD={2:N3} TTM={3:N3}' -f $wcFyInvestment,$wcCytdInvestment,$wcPytdInvestment,$wcTtmInvestment

# Conventional debt cash flows; land-option obligations are in working capital,
# not counted again as debt here.
$debt = @(
    [pscustomobject]@{Line='Revolver/term-loan proceeds'; FY=[decimal]1710.000; CYTD=[decimal]650.000; PYTD=[decimal]1140.000},
    [pscustomobject]@{Line='Warehouse facilities, net'; FY=[decimal]-140.648; CYTD=[decimal]-205.861; PYTD=[decimal]-67.111},
    [pscustomobject]@{Line='Senior-note issuance'; FY=[decimal]700.000; CYTD=[decimal]0; PYTD=[decimal]700.000},
    [pscustomobject]@{Line='Senior-note repayment/repurchase'; FY=[decimal]-500.000; CYTD=[decimal]-400.000; PYTD=[decimal]-500.000},
    [pscustomobject]@{Line='Other notes, net'; FY=[decimal]-57.860; CYTD=[decimal]-33.853; PYTD=[decimal]-48.659}
)
$debtFy = ($debt | Measure-Object FY -Sum).Sum
$debtCytd = ($debt | Measure-Object CYTD -Sum).Sum
$debtPytd = ($debt | Measure-Object PYTD -Sum).Sum
$debtTtm = $debtFy + $debtCytd - $debtPytd
'Net conventional borrowing FY={0:N3} CYTD={1:N3} PYTD={2:N3} TTM={3:N3}' -f $debtFy,$debtCytd,$debtPytd,$debtTtm
$reportedOwnerCash = $ttmNetIncome + $ttmDA - $ttmCapex - $wcTtmInvestment + $debtTtm
'Unnormalized TTM owner cash flow = NI + D&A - capex - WC investment + net borrowing = {0:N3}' -f $reportedOwnerCash

''
'TTM one-off bridges ($m; positive = gain/benefit, negative = loss/expense):'
$ttmTechMtm = [decimal]130.166 + [decimal]-61.749 - [decimal]7.280
$ttmHomeImpair = ([decimal]185.204 + [decimal]4.891 + [decimal]23.082) + ([decimal]211.481 + [decimal]0.549 + [decimal]7.686) - ([decimal]118.273 + [decimal]0.057 + [decimal]17.847)
'Technology-investment mark-to-market gain: {0:N3}' -f $ttmTechMtm
'Millrose exchange loss:                     {0:N3}' -f ([decimal]-156.076)
'Technology-investment write-off:            {0:N3}' -f ([decimal]-33.000)
'Financial Services litigation reversal:     {0:N3}' -f ([decimal]39.200)
'Home/land/deposit valuation losses:          {0:N3}' -f (-$ttmHomeImpair)

''
'Five-year history and ratios:'
$history = @(
    [pscustomobject]@{Year=2021; Revenue=[decimal]27130.676; NetIncome=[decimal]4430.111; DA=[decimal]85.954; Capex=[decimal]65.172; WC=[decimal]1650.902; SBC=[decimal]134.621; HomeGross=[decimal]26.8},
    [pscustomobject]@{Year=2022; Revenue=[decimal]33671.010; NetIncome=[decimal]4614.125; DA=[decimal]87.075; Capex=[decimal]57.214; WC=[decimal]2321.356; SBC=[decimal]184.086; HomeGross=[decimal]27.5},
    [pscustomobject]@{Year=2023; Revenue=[decimal]34233.366; NetIncome=[decimal]3938.511; DA=[decimal]110.164; Capex=[decimal]99.799; WC=[decimal]-571.536; SBC=[decimal]160.720; HomeGross=[decimal]23.3},
    [pscustomobject]@{Year=2024; Revenue=[decimal]35441.452; NetIncome=[decimal]3932.533; DA=[decimal]115.528; Capex=[decimal]171.503; WC=[decimal]1997.379; SBC=[decimal]176.676; HomeGross=[decimal]22.3},
    [pscustomobject]@{Year=2025; Revenue=[decimal]34186.934; NetIncome=[decimal]2078.179; DA=[decimal]134.310; Capex=[decimal]188.629; WC=[decimal]2386.910; SBC=[decimal]163.494; HomeGross=[decimal]17.7}
)
foreach ($h in $history) {
    '{0}: net margin={1,6:N2}% home gross={2,5:N1}% capex/rev={3,5:N2}% D&A/rev={4,5:N2}% WC/rev={5,6:N2}% SBC/rev={6,5:N2}%' -f $h.Year,(Pct $h.NetIncome $h.Revenue),$h.HomeGross,(Pct $h.Capex $h.Revenue),(Pct $h.DA $h.Revenue),(Pct $h.WC $h.Revenue),(Pct $h.SBC $h.Revenue)
}

''
'Segment revenue and operating-margin history:'
$segments = @{
    Homebuilding = @(
        @{Y=2021;R=25545.242;O=5031.762}, @{Y=2022;R=31951.335;O=6777.317}, @{Y=2023;R=32660.987;O=5527.707}, @{Y=2024;R=33906.426;O=5342.252}, @{Y=2025;R=32266.680;O=3015.252}
    )
    FinancialServices = @(
        @{Y=2021;R=898.745;O=490.400}, @{Y=2022;R=809.680;O=381.900}, @{Y=2023;R=976.859;O=507.100}, @{Y=2024;R=1109.263;O=574.200}, @{Y=2025;R=1198.197;O=609.900}
    )
    Multifamily = @(
        @{Y=2021;R=665.232;O=21.500}, @{Y=2022;R=865.603;O=69.500}, @{Y=2023;R=573.485;O=-50.600}, @{Y=2024;R=411.537;O=43.000}, @{Y=2025;R=680.627;O=-75.000}
    )
    LennarOther = @(
        @{Y=2021;R=21.457;O=733.000}, @{Y=2022;R=44.392;O=-735.600}, @{Y=2023;R=22.035;O=-211.200}, @{Y=2024;R=14.226;O=-46.900}, @{Y=2025;R=41.430;O=-19.100}
    )
}
foreach ($name in @('Homebuilding','FinancialServices','Multifamily','LennarOther')) {
    $text = foreach ($s in $segments[$name]) {
        '{0} R={1:N1} O={2:N1} M={3:N1}%' -f $s.Y,$s.R,$s.O,(Pct ([decimal]$s.O) ([decimal]$s.R))
    }
    '{0}: {1}' -f $name,($text -join '; ')
}

''
'Home-delivery unit economics:'
$fyHomeRevenue = [decimal]32097.245
$fyHomeGross = [decimal]5673.640
$fyHomeOperating = [decimal]3015.252
$fyDeliveries = [decimal]82583
$ttmHomeRevenue = [decimal]32097.245 + [decimal]21601.549 - [decimal]23242.401
$prior9mGross = [decimal]23242.401 - [decimal]19070.239
$ttmHomeGross = [decimal]5673.640 + [decimal]3355.056 - $prior9mGross
$ttmHomeOperating = [decimal]3015.252 + [decimal]1364.361 - [decimal]2297.292
$ttmDeliveries = [decimal]82583 + [decimal]58222 - [decimal]59549
'FY2025: revenue/home=${0:N0}, gross/home=${1:N0}, operating/home=${2:N0}' -f (($fyHomeRevenue*1000000)/$fyDeliveries),(($fyHomeGross*1000000)/$fyDeliveries),(($fyHomeOperating*1000000)/$fyDeliveries)
'TTM: deliveries={0:N0}, revenue/home=${1:N0}, gross/home=${2:N0}, operating/home=${3:N0}' -f $ttmDeliveries,(($ttmHomeRevenue*1000000)/$ttmDeliveries),(($ttmHomeGross*1000000)/$ttmDeliveries),(($ttmHomeOperating*1000000)/$ttmDeliveries)

# Analytical Homebuilding operating-capital proxy: owned inventory + deposits +
# consolidated inventory less matching liability. This is not company-reported ROIC.
$capital2025 = [decimal]9921.232 + [decimal]6383.633 + ([decimal]1696.401 - [decimal]1476.376)
$capital2026Q3 = [decimal]11535.403 + [decimal]7327.193 + ([decimal]1408.036 - [decimal]1250.439)
$averageCapital = ($capital2025 + $capital2026Q3) / [decimal]2
$returnOnCapitalProxy = Pct $ttmHomeOperating $averageCapital
$capitalPerDelivery = $averageCapital * [decimal]1000000 / $ttmDeliveries
'Homebuilding operating-capital proxy: FY25={0:N3}, Q3FY26={1:N3}, average={2:N3}' -f $capital2025,$capital2026Q3,$averageCapital
'TTM pre-tax operating return on average proxy={0:N2}%; average capital/delivery=${1:N0}' -f $returnOnCapitalProxy,$capitalPerDelivery

''
'Balance sheet ($m):'
$unrestrictedCash = [decimal]1150.115 + [decimal]225.506 + [decimal]23.527 + [decimal]27.303
$restrictedCash = [decimal]34.093 + [decimal]38.346
$minimumCash = [decimal]1200.000
$excessCash = $unrestrictedCash - $minimumCash
$homeDebt = [decimal]650.000 + [decimal]1705.202 + [decimal]350.302 + [decimal]699.279 + [decimal]695.104 + [decimal]197.364
$fsDebt = [decimal]1448.949 + [decimal]20.600 + [decimal]114.899
'Unrestricted cash={0:N3}; restricted cash excluded={1:N3}; minimum operating cash judgment={2:N3}; excess={3:N3}' -f $unrestrictedCash,$restrictedCash,$minimumCash,$excessCash
'Homebuilding debt={0:N3}; Financial Services debt={1:N3}; total carrying debt={2:N3}' -f $homeDebt,$fsDebt,($homeDebt+$fsDebt)

''
'Approximate 2025 U.S. new-home share (fiscal timing and scope differ):'
$industrySales = [decimal]678000
$builders = @(
    @{Name='D.R. Horton';Closings=[decimal]84863},
    @{Name='Lennar';Closings=[decimal]82583},
    @{Name='PulteGroup';Closings=[decimal]29572},
    @{Name='NVR';Closings=[decimal]21915},
    @{Name='KB Home';Closings=[decimal]12902}
)
$topFive = [decimal]0
foreach ($b in $builders) {
    $share = Pct $b.Closings $industrySales
    $topFive += $share
    '{0,-12} {1,7:N0} / {2:N0} = {3:N2}%' -f $b.Name,$b.Closings,$industrySales,$share
}
'Top-five rough total={0:N2}%' -f $topFive

''
'Capital returns and shares:'
$repurchases = [decimal]1.430 + [decimal]1.039 + [decimal]1.183 + [decimal]2.256 + [decimal]1.808
$dividends = [decimal]0.310 + [decimal]0.438 + [decimal]0.431 + [decimal]0.549 + [decimal]0.521
$shares2021 = [decimal]261373994 + [decimal]37505788
$shares2026 = [decimal]207876222 + [decimal]30024017
$shareReduction = ([decimal]1 - $shares2026/$shares2021) * [decimal]100
'FY2021-25 repurchases={0:N3}bn; dividends={1:N3}bn; total={2:N3}bn' -f $repurchases,$dividends,($repurchases+$dividends)
'Point shares: 2021={0:N0}; Aug-2026={1:N0}; reduction={2:N2}%' -f $shares2021,$shares2026,$shareReduction
