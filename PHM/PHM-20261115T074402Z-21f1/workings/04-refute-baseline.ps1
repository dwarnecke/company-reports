# PHM refute-stage independent baseline recomputation.
# USD millions except shares and ratios. Inputs are transcribed from the
# 2025 Form 10-K and the September 30, 2026 Form 10-Q.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$x) { [decimal]$x }
function Show([decimal]$x) { $x.ToString('N3') }

[decimal]$test = (D '10') / (D '4')
if ($test -ne (D '2.5')) { throw 'Decimal arithmetic test failed' }
Write-Output "Decimal test: 10 / 4 = $test (PASS)"

$lines = [ordered]@{
    Revenue = [pscustomobject]@{ FY25=D '17311.953'; YTD26=D '11365.375'; YTD25=D '12701.205' }
    NetIncome = [pscustomobject]@{ FY25=D '2218.730'; YTD26=D '1294.726'; YTD25=D '1717.115' }
    DA = [pscustomobject]@{ FY25=D '112.507'; YTD26=D '76.626'; YTD25=D '75.549' }
    Capex = [pscustomobject]@{ FY25=D '122.716'; YTD26=D '78.221'; YTD25=D '91.401' }
    SBC = [pscustomobject]@{ FY25=D '54.823'; YTD26=D '44.718'; YTD25=D '43.221' }
}

Write-Output "`nTTM bridge"
Write-Output 'Line | FY2025 | YTD2026 | YTD2025 | TTM'
foreach ($name in $lines.Keys) {
    $x=$lines[$name]
    [decimal]$ttm=$x.FY25+$x.YTD26-$x.YTD25
    Write-Output ("{0} | {1} | {2} | {3} | {4}" -f $name,(Show $x.FY25),(Show $x.YTD26),(Show $x.YTD25),(Show $ttm))
}

# Working-capital cash investment is the negative of the aggregate cash-flow
# effects for inventory, mortgage loans AFS, other assets, and operating liabilities.
$wc = [ordered]@{
    FY25 = [pscustomobject]@{ Inventory=D '-213.372'; Mortgage=D '15.917'; OtherAssets=D '-293.904'; Liabilities=D '-239.713' }
    YTD26 = [pscustomobject]@{ Inventory=D '-1149.355'; Mortgage=D '179.718'; OtherAssets=D '-127.060'; Liabilities=D '244.207' }
    YTD25 = [pscustomobject]@{ Inventory=D '-635.860'; Mortgage=D '143.516'; OtherAssets=D '-203.007'; Liabilities=D '-161.132' }
}
foreach($k in $wc.Keys){
    $x=$wc[$k]
    $x | Add-Member -NotePropertyName Investment -NotePropertyValue (-($x.Inventory+$x.Mortgage+$x.OtherAssets+$x.Liabilities))
}
[decimal]$ttmWC=$wc.FY25.Investment+$wc.YTD26.Investment-$wc.YTD25.Investment
Write-Output "`nWorking capital"
Write-Output ("FY25={0}; YTD26={1}; YTD25={2}; TTM={3}" -f (Show $wc.FY25.Investment),(Show $wc.YTD26.Investment),(Show $wc.YTD25.Investment),(Show $ttmWC))

[decimal]$otherReinvestment = ((D '15.744')-(D '63.743')) + ((D '45.773')-(D '21.564')) - ((D '9.171')-(D '45.669'))
[decimal]$netBorrowing = (D '-19.076') + (D '33.000') - (D '-131.846')
[decimal]$ttmNI=$lines.NetIncome.FY25+$lines.NetIncome.YTD26-$lines.NetIncome.YTD25
[decimal]$ttmDA=$lines.DA.FY25+$lines.DA.YTD26-$lines.DA.YTD25
[decimal]$ttmCapex=$lines.Capex.FY25+$lines.Capex.YTD26-$lines.Capex.YTD25
[decimal]$ownerCash=$ttmNI+$ttmDA-$ttmCapex-$ttmWC-$otherReinvestment+$netBorrowing
Write-Output "`nOwner-cash bridge"
Write-Output ("{0} + {1} - {2} - {3} - {4} + {5} = {6}" -f (Show $ttmNI),(Show $ttmDA),(Show $ttmCapex),(Show $ttmWC),(Show $otherReinvestment),(Show $netBorrowing),(Show $ownerCash))

# Opening invested capital, after classifying the mortgage warehouse as an
# operating liability against mortgage loans and removing excess cash.
[decimal]$equity=D '13095.961'
[decimal]$homeDebt=D '1808.896'
[decimal]$cash=D '1369.902'
[decimal]$operatingCash=D '1000.000'
[decimal]$excessCash=$cash-$operatingCash
[decimal]$investedCapital=$equity+$homeDebt-$excessCash
[decimal]$leverage=$homeDebt/$investedCapital
[decimal]$netMortgage=(D '433.947')-(D '383.245')
Write-Output "`nOpening capital"
Write-Output ("Excess cash={0}; invested capital={1}; homebuilding debt share={2:P8}; net mortgage asset={3}" -f (Show $excessCash),$investedCapital,$leverage,(Show $netMortgage))

# Rate check from the policy-prescribed two terms.
[decimal]$treasury=D '0.0515'
[decimal]$erp=D '0.0441'
[decimal]$r=$treasury+$erp
Write-Output ("Rate: {0:P4} + {1:P4} = {2:P4}" -f $treasury,$erp,$r)

# Probability check.
[decimal[]]$probabilities=@((D '0.20'),(D '0.48'),(D '0.18'),(D '0.13'),(D '0.01'))
[decimal]$probabilitySum=0
foreach($p in $probabilities){$probabilitySum+=$p}
if ($probabilitySum -ne (D '1')) { throw "Probability sum failed: $probabilitySum" }
Write-Output "Probability sum=$probabilitySum (PASS)"
