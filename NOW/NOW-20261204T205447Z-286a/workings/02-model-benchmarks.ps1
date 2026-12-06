$ErrorActionPreference = 'Stop'

# Inputs in USD billions except for per-token prices and per-share recovery.
$adobeEBIT = [decimal]8.706
$taxForPeer = [decimal]0.21
$adobeCapital = @(
    @{ Equity=11.623; Debt=6.210; Cash=5.431; Investments=1.164 },
    @{ Equity=14.105; Debt=5.628; Cash=7.613; Investments=0.273 }
)
$autodeskRevenue = [decimal]7.206
$autodeskSBC = [decimal]0.788
$autodeskSbcAdjustment = [decimal]0.054
$autodeskSales = [decimal]2.373
$autodeskSalesSBC = [decimal]0.284
$fy25Pretax = [decimal]2.261
$fy25BookTax = [decimal]0.513
$nineMonthPretax = [decimal]1.481
$nineMonthBookTax = [decimal]0.437
$inputTokens = [decimal]20000
$outputTokens = [decimal]2000
$tokenPrices = @(
    @{ Model='Gemini Flash standard'; Input=1.5; Output=7.5 },
    @{ Model='GPT-6.2 Astra standard'; Input=8; Output=40 }
)
$distressRecoverables = [ordered]@{
    ResidualCash = [decimal]0.60
    NetReceivableCollections = [decimal]0.90
    EquipmentAndFixedAssets = [decimal]0.80
    TransferableContractsAndTechnology = [decimal]1.10
    StrategicPortfolio = [decimal]0.50
}
$distressDebt = [decimal]7.60
$administrationAndPriority = [decimal]0.60

if (([decimal]1 / [decimal]4) -ne [decimal]0.25) { throw 'Decimal check failed' }
$capital = [decimal]0
foreach ($snapshot in $adobeCapital) {
    $capital += [decimal]$snapshot.Equity + [decimal]$snapshot.Debt -
        [decimal]$snapshot.Cash - [decimal]$snapshot.Investments
}
$capital /= $adobeCapital.Count
'Adobe average book operating capitalization {0:N4}; EBIT less federal rate / opening/closing average {1:P2}' -f $capital,($adobeEBIT*(1-$taxForPeer)/$capital)
'Autodesk SBC/revenue {0:P2}; adjusted for cumulative ESPP charge {1:P2}; sales excluding its SBC {2:P2}' -f ($autodeskSBC/$autodeskRevenue),(($autodeskSBC-$autodeskSbcAdjustment)/$autodeskRevenue),(($autodeskSales-$autodeskSalesSBC)/$autodeskRevenue)
'NOW FY25 and 9M26 book effective rates {0:P2} and {1:P2}' -f ($fy25BookTax/$fy25Pretax),($nineMonthBookTax/$nineMonthPretax)
foreach ($model in $tokenPrices) {
    $cost = ($inputTokens*[decimal]$model.Input + $outputTokens*[decimal]$model.Output)/1000000
    '{0} illustrative token cost per interaction: USD {1:N3}' -f $model.Model,$cost
}
$gross = [decimal]0
foreach ($amount in $distressRecoverables.Values) { $gross += $amount }
$beforeCommon = $gross - $distressDebt - $administrationAndPriority
'Distress recoverables {0:N2}; creditor and administration claims {1:N2}; before common {2:N2}; equity recovery {3:N2}' -f $gross,($distressDebt+$administrationAndPriority),$beforeCommon,([Math]::Max([decimal]0,$beforeCommon))
