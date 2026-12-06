param([switch]$WriteFiles)
$ErrorActionPreference = 'Stop'
# USD billions. AVGO FY2025 Form 10-K and Q3 FY2026 10-Q, TXN FY2025 earnings exhibit.
[decimal]$mainTax = .18
[decimal]$operatingCash = 4
[decimal]$avgo24Capital = [decimal]67.678 + [decimal]69.847 - [decimal]9.348 + $operatingCash
[decimal]$avgo25Capital = [decimal]81.292 + [decimal]67.120 - [decimal]16.178 + $operatingCash
[decimal]$avgoAugCapital = [decimal]99.690 + [decimal]61.079 - [decimal]23.975 + $operatingCash
[decimal]$avgo25EBIT = 25.484
[decimal]$avgoTtmEBIT = 42.814
[decimal]$ti24Capital = [decimal]16.903 + [decimal]13.596 - [decimal]7.580
[decimal]$ti25Capital = [decimal]16.273 + [decimal]14.048 - [decimal]4.881
[decimal]$ti25EBIT = 6.023
'Benchmarks: FY25 AVGO normalized ROIC {0:P2}; TTM AVGO FY25-to-Aug average-capital proxy {1:P2}; FY25 TI comparison {2:P2}' -f (
    $avgo25EBIT * (1-$mainTax) / (($avgo24Capital+$avgo25Capital)/2)), (
    $avgoTtmEBIT * (1-$mainTax) / (($avgo25Capital+$avgoAugCapital)/2)), (
    $ti25EBIT * (1-$mainTax) / (($ti24Capital+$ti25Capital)/2))

function N($value) {
    return '{0:0.0}' -f [decimal]$value
}
function P($value) {
    return '{0:0.0}%' -f ([decimal]$value * 100)
}
function Get-ItemRow($item) {
    $ai = [decimal]$item.XPU + [decimal]$item.Fabric
    $rd = [decimal]$item.ChipRD + [decimal]$item.SoftRD
    $netOther = [decimal]$item.Invested - [decimal]$item.WC - [decimal]$item.PPE - [decimal]$item.Acquired
    return ('| {0} | {1}/{2}/{3} | {4} | {5} | {6} | {7}/{8}/{9} | {10} | {11}/{12} | {13}/{14} | {15} | {16} | {17}/{18}/{19}/{20} | {21}={22}+{23} |' -f
        $item.Year,(N $ai),(N $item.OtherChip),(N $item.Software),(N $item.Sales),(P $item.Margin),
        (N $item.SBC),(N $item.Interest),(N $item.Tax),(N $item.CreditLoss),(N $item.NI),
        (N $item.DA),(N $item.Capex),(N $item.DeltaWC),(N $item.OtherInvest),(N $item.Borrow),(N $item.OCF),
        (N $item.WC),(N $item.PPE),(N $item.Acquired),(N $netOther),(N $item.Invested),(N $item.Debt),(N $item.Equity))
}
$ids = @('A','B','C','D','E','G')
$body = foreach ($id in $ids) {
    $file = Join-Path $PSScriptRoot "02-model-$id-schedule.csv"
    $schedule = Import-Csv -LiteralPath $file
    "### $id"
    ''
    '| P | AI/other chips/software | Sales | EBIT % | SBC | Interest/tax/credit | NI | D&A/capex | WC inv./other inv. | Borrow | Owner CF | End WC/PP&E/acquired intang./other net | End capital=debt+equity |'
    '|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
    foreach ($row in $schedule) { Get-ItemRow $row }
    ''
}
if ($WriteFiles) { $body | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.md') }
$body
