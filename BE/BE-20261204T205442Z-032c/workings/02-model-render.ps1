$ErrorActionPreference = 'Stop'
$directory = $PSScriptRoot
$culture = [Globalization.CultureInfo]::InvariantCulture
function Bn([decimal]$Amount) { return ($Amount/[decimal]1000).ToString('0.000', $culture) }
function Percent([decimal]$Value) { return $Value.ToString('0.0%', $culture) }
function Unit([decimal]$Value) { return $Value.ToString('0.00', $culture) }
function Line($Values) { return '| ' + ($Values -join ' | ') + ' |' }
$text = @()
foreach ($id in @('A','B','C')) {
    $forecast = Import-Csv -LiteralPath (Join-Path $directory "02-model-schedule-$id.csv")
    $text += "### $id", ''
    $text += '| P | GW | Product | Install | Service | Power | Sales | EBIT % | EBIT | SBC | Interest | Tax | NI common |'
    $text += '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($p in $forecast) {
        $text += Line @($p.Year,(Unit $p.GW),(Bn $p.Product),(Bn $p.Install),(Bn $p.Service),(Bn $p.Power),(Bn $p.Sales),(Percent $p.Margin),(Bn $p.EBIT),(Bn $p.SBC),(Bn $p.Interest),(Bn $p.Tax),(Bn $p.NetIncome))
    }
    $text += ''
    $text += '| P | D&A | Capex | WC use | Other reinvestment | Net borrowing | Owner cash | PV |'
    $text += '|---|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($p in $forecast) {
        $text += Line @($p.Year,(Bn $p.DA),(Bn $p.Capex),(Bn $p.WC),(Bn $p.Other),(Bn $p.NetBorrow),(Bn $p.FCFE),(Bn $p.PV))
    }
    $text += ''
    $text += '| P | Operating cash and gross working assets | Operating working liabilities | Plant | Net operating leases, JV and warrant | Invested capital | Funded debt | Operating equity |'
    $text += '|---|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($p in $forecast) {
        $cashAndWorkingAssets = [decimal]$p.OpCash + [decimal]$p.TradeAssets
        $leasesJVWarrant = [decimal]$p.ROUNet + [decimal]$p.JV + [decimal]$p.Warrant
        $text += Line @($p.Year,(Bn $cashAndWorkingAssets),(Bn $p.TradeLiab),(Bn $p.PPE),(Bn $leasesJVWarrant),(Bn $p.IC),(Bn $p.Debt),(Bn $p.Equity))
    }
    $text += ''
    $p4 = $forecast[3]; $p5 = $forecast[4]; $p7 = $forecast[6]; $p9 = $forecast[8]; $p10 = $forecast[9]
    $cycleProfit = [decimal]0
    $cycleSales = [decimal]0
    $cycleCapex = [decimal]0
    foreach ($p in $forecast[4..9]) {
        $cycleProfit += [decimal]$p.EBIT
        $cycleSales += [decimal]$p.Sales
        $cycleCapex += [decimal]$p.Capex
    }
    $growth = [decimal]$p10.Sales / [decimal]$p9.Sales - 1
    $opex = ([decimal]$p10.RD + [decimal]$p10.SG + [decimal]$p10.SBC) / [decimal]$p10.Sales
    $grossProduct = 1 - [decimal]$p10.ProductCOGS / [decimal]$p10.Product
    $grossService = 1 - [decimal]$p10.ServiceCOGS / [decimal]$p10.Service
    $capexRatio = [decimal]$p10.Capex / [decimal]$p10.Sales
    $text += "In P10 $id grows $(Percent $growth). Cycle EBIT and capex margins $(Percent ($cycleProfit/$cycleSales)) and $(Percent ($cycleCapex/$cycleSales)); P10 capex ratio $(Percent $capexRatio); P10 gross product $(Percent $grossProduct), service $(Percent $grossService), opex $(Percent $opex)."
    $text += ''
}
$text | Set-Content -LiteralPath (Join-Path $directory '02-model-schedules.md') -Encoding UTF8
$text

