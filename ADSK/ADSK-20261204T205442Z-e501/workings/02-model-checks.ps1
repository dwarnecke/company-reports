$ErrorActionPreference='Stop'
$BentleyEBIT=[decimal]362.621
$BentleyTaxes=[decimal]72.977
$BentleyPretax=[decimal]350.733
$BentleyCapital2025=[decimal]1189.492+[decimal]1248.912-[decimal]123.278-[decimal]27.920
$BentleyCapital2024=[decimal]1041.120+[decimal]1388.088-[decimal]64.009-[decimal]25.764
$AdobeSales=[decimal]6488
$AdobeSBCInSales=[decimal]557
$AdobeRD=[decimal]4294
$AdobeSBCInRD=[decimal]1010
$AdobeSBC=[decimal]1942
$AdobeRevenue=[decimal]23769
$AdskH1Current=[decimal]3980
$AdskH1Prior=[decimal]3396
$Size = @{ A=@(11500,15500); B=@(14000,22000); C=@(8800,9500) }
function Rate([decimal]$Numerator,[decimal]$Denominator) { [decimal]::Round(100*$Numerator/$Denominator,2) }
"Bentley FY25 and FY24 invested capital $BentleyCapital2025 / $BentleyCapital2024; FY25 ROIC $(Rate ($BentleyEBIT*(1-$BentleyTaxes/$BentleyPretax)) (($BentleyCapital2025+$BentleyCapital2024)/2))%"
"Adobe FY25 ex-SBC sales/R&D and SBC: $(Rate ($AdobeSales-$AdobeSBCInSales) $AdobeRevenue)% / $(Rate ($AdobeRD-$AdobeSBCInRD) $AdobeRevenue)% / $(Rate $AdobeSBC $AdobeRevenue)%"
"Autodesk H1 FY27 ex-SBC sales/R&D and SBC: $(Rate (1209-107) $AdskH1Current)% / $(Rate (885-160) $AdskH1Current)% / $(Rate 339 $AdskH1Current)%"
"Autodesk H1 FY26 ex-SBC sales/R&D: $(Rate (1125-163) $AdskH1Prior)% / $(Rate (807-173) $AdskH1Prior)%"
foreach ($Id in @('A','B','C')) {
    $Data = Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-schedule-$Id.csv")
    if ($Data.Count -ne 10) { throw "Wrong count for $Id" }
    $P5Gap = (Rate ([decimal]$Data[4].Revenue - $Size[$Id][0]) $Size[$Id][0])
    $P10Gap = (Rate ([decimal]$Data[9].Revenue - $Size[$Id][1]) $Size[$Id][1])
    if ([Math]::Abs($P5Gap) -gt 25 -or [Math]::Abs($P10Gap) -gt 25) { throw "Size exceeded for $Id" }
    foreach ($Year in $Data) {
        if ([Math]::Abs([decimal]$Year.BalanceCheck) -gt [decimal]0.000001) { throw "Unbalanced $Id $($Year.P)" }
        $computed = [decimal]$Year.NI + [decimal]$Year.DA - [decimal]$Year.Capex - [decimal]$Year.WC - [decimal]$Year.Purchased - [decimal]$Year.HostingAdd - [decimal]$Year.Replacement + [decimal]$Year.Borrow
        if ([Math]::Abs($computed - [decimal]$Year.OwnerCF) -gt [decimal]0.000001) { throw "Wrong cash flow $Id $($Year.P)" }
    }
    "$Id P5/P10 research size differences: $P5Gap% / $P10Gap%; 10 checked balance sheets and owner cash flows"
}
