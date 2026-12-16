[CmdletBinding()]
param([switch]$Save)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# December 16 MarketScreener annual forecasts, EURm, FY27/FY28/FY29.
# Firm annual and quarterly anchors are retained as EUR until translation.
$Sales = @(9343d,9550d,9817d)
$ParentIncome = @(1391d,1477d,1562d)
$VendorEPS = @(5.376d,5.709d,5.990d)
$VendorOrdinaryShares = 251.680d
$FY27Q1Actual = 2234d
$FY27Q2Consensus = 2857d
$HistoricRecurringH1 = 1274d+1018d
$HistoricRecurringYear = 1829d+1476d
$SignedHybridAnnualAccrual = 750d*(0.05625d+0.06125d)
$Fx = 1.0704d
$Shares = 5d*(258.403337d-0.397608d+0.578172d)
$Early = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-early-model.csv')
$FairValues = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')

$asOf = [datetime]'2026-12-16'
$daysRemainingQ2 = [decimal]([datetime]'2026-12-31'-$asOf).Days
$elapsedQ2Fraction = (92d-$daysRemainingQ2)/92d
$elapsedH1Fraction = (184d-$daysRemainingQ2)/184d
$salesToDate = ($FY27Q1Actual+$FY27Q2Consensus*$elapsedQ2Fraction)/$Sales[0]
$incomeToDate = ($HistoricRecurringH1/$HistoricRecurringYear)*$elapsedH1Fraction

function Calendarized([decimal[]]$Fiscal, [int]$Index, [decimal]$AccruedBeforeCut) {
    $Fiscal[$Index]*(1d-$AccruedBeforeCut)+$Fiscal[$Index+1]*$AccruedBeforeCut
}

$basis = $SignedHybridAnnualAccrual*$Fx
$gapRows = [System.Collections.Generic.List[object]]::new()
$consensusRows = foreach ($period in 1..2) {
    $index = $period-1
    $revenue = (Calendarized $Sales $index $salesToDate)*$Fx
    $income = (Calendarized $ParentIncome $index $incomeToDate)*$Fx
    $asCommon = $income-$basis
    $panelEPS = (Calendarized $VendorEPS $index $incomeToDate)*$Fx*$VendorOrdinaryShares/$Shares
    $model = $Early | Where-Object { $_.Period -eq "$period" -and $_.Series -eq 'Brand Recovery' }
    $modelRevenue = [decimal]$model.Revenue
    $modelNI = [decimal]$model.NetIncome
    $gap = $income-$modelNI
    $scale = ($revenue-$modelRevenue)*$modelNI/$modelRevenue
    $residual = $gap-$basis-$scale
    if ([Math]::Abs($gap-($basis+$scale+$residual)) -gt 0.000000001d) {
        throw "Gap decomposition fails in P$period."
    }
    $gapRows.Add([pscustomobject]@{
        Period=$period; NetIncomeGap=$gap; IdentifiedHybridBasis=$basis; Scale=$scale
        MarginAndUnidentifiedBasisResidual=$residual; OrdinaryGap=$asCommon-$modelNI
    })
    [pscustomobject]@{
        Period=$period; Series='Consensus parent-income basis'; Revenue=$revenue; NetIncome=$income
        EPS=$income/$Shares; PublishedPanelEPSRebased=$panelEPS
    }
    [pscustomobject]@{
        Period=$period; Series='Consensus common, after identified hybrid adjustment'; Revenue=$revenue; NetIncome=$asCommon
        EPS=$asCommon/$Shares; PublishedPanelEPSRebased=$null
    }
    foreach ($row in $Early | Where-Object Period -eq "$period") {
        [pscustomobject]@{
            Period=$period; Series=$row.Series; Revenue=[decimal]$row.Revenue; NetIncome=[decimal]$row.NetIncome
            EPS=[decimal]$row.EPS; PublishedPanelEPSRebased=$null
        }
    }
}

$Culture = [Globalization.CultureInfo]::InvariantCulture
$objects = foreach ($row in $FairValues) {
    $name = ConvertTo-Json -InputObject $row.Name -Compress
    $p = ([decimal]$row.Probability).ToString('0.00',$Culture)
    $fair = [decimal]::Round([decimal]$row.Corrected,2).ToString('0.00',$Culture)
    '  {"name": '+$name+', "probability": '+$p+', "fair_value": '+$fair+'}'
}
$jsonText = '['+"$([Environment]::NewLine)"+($objects -join (','+[Environment]::NewLine))+[Environment]::NewLine+']'
$parsed = ConvertFrom-Json -InputObject $jsonText
$weighted = 0d
$prob = 0d
if ($parsed.Count -ne 4 -or $parsed.Count -ne $FairValues.Count) { throw 'Outcome count check failed.' }
for ($index=0; $index -lt $parsed.Count; $index++) {
    $obj = $parsed[$index]
    $row = $FairValues[$index]
    if (($obj.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $obj.name -ne $row.Name -or [decimal]$obj.probability -ne [decimal]$row.Probability -or
        [decimal]$obj.fair_value -ne [decimal]::Round([decimal]$row.Corrected,2)) {
        throw 'Outcome field, order, value or probability check failed.'
    }
    $weighted += [decimal]$obj.probability*[decimal]$obj.fair_value
    $prob += [decimal]$obj.probability
}
if ([Math]::Abs($prob-1d) -gt 0.000000001d) { throw 'Final probability check failed.' }

"Sales cut-off share: $salesToDate"
"Profit cut-off share: $incomeToDate"
$consensusRows | Format-List | Out-String
$gapRows | Format-List | Out-String
"Fair value from verified outcome table: $([decimal]::Round($weighted,2))"
$jsonText

if ($Save) {
    $consensusRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
    $gapRows | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-gaps.csv') -NoTypeInformation
    [IO.File]::WriteAllText((Join-Path $PSScriptRoot '03-refute-verified-outcomes.json'),$jsonText)
}
