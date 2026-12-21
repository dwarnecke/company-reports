$ErrorActionPreference = 'Stop'

# MarketScreener UK projected income statement, annual and quarterly, retrieved December 20, 2026.
# USD billions; FY and Q4 rows for FY2026 Q4, FY2027 and FY2028. Calendar EPS is quoted only for comparison.
$calendar = @(
    @{Year=2026; Revenue=51.126; NI=15.174; EPS=3.585; Q4Revenue=13.446; Q4NI=2.808}
    @{Year=2027; Revenue=56.529; NI=15.489; EPS=3.756; Q4Revenue=14.852; Q4NI=3.503}
    @{Year=2028; Revenue=62.028; NI=17.934; EPS=4.470; Q4Revenue=$null; Q4NI=$null}
)
$calendar[2].Q4Revenue = $calendar[2].Revenue-(14.955+15.240+15.584)
$calendar[2].Q4NI = $calendar[2].NI*$calendar[1].Q4NI/$calendar[1].NI
$stub = 12/92
$shareCount = 4.106325903 + 0.060664000 - (4.222162150-4.106325903)*80/273
$baseRate = .096
$model = Import-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-values.csv')
$goingConcern = @($model | Where-Object { $_.ID -ne 'F' })
$weight = ($goingConcern | Measure-Object -Property Probability -Sum).Sum

$diagnostics = @()
for ($period=1;$period -le 2;$period++) {
    $fy = $calendar[$period]
    $prev = $calendar[$period-1]
    $rebasedRevenue = $fy.Revenue+$stub*($prev.Q4Revenue-$fy.Q4Revenue)
    $rebasedNI = $fy.NI+$stub*($prev.Q4NI-$fy.Q4NI)
    $revField = "P${period}Revenue"
    $niField = "P${period}NetIncome"
    $weightedRevenue = 0
    $weightedNI = 0
    foreach ($row in $goingConcern) {
        $weightedRevenue += [double]$row.Probability*[double]$row.$revField/$weight
        $weightedNI += [double]$row.Probability*[double]$row.$niField/$weight
    }
    $values = @(
        @('Rebased consensus',$rebasedRevenue,$rebasedNI),
        @('Weighted going concerns',$weightedRevenue,$weightedNI),
        @('A, most likely',[double]$model[0].$revField,[double]$model[0].$niField)
    )
    foreach ($item in $values) {
        $diagnostics += [pscustomobject][ordered]@{
            Period=$period; Series=$item[0]; Revenue=$item[1]; NetIncome=$item[2]; EPS=$item[2]/$shareCount
        }
    }
}
$diagnostics | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-consensus.csv') -NoTypeInformation
$diagnostics | Format-Table -AutoSize | Out-String -Width 150
'2028 Q4 residual sales {0:F6}; projected Q4 NI {1:F6}; share denominator {2:F9}bn' -f (
    $calendar[2].Q4Revenue,$calendar[2].Q4NI,$shareCount)

# Third Moment's end-2027 EPS multiple cases. Indicative date/share normalization, before any buyback cash adjustment.
$tmHorizon = ([datetime]'2027-12-31' - [datetime]'2026-12-19').Days/365.0
$tmShareMidpoint = 3.95
$tmValues = @(44,80,115)
$tmComparable = @($tmValues | ForEach-Object { $_*$tmShareMidpoint/$shareCount/[math]::Pow(1+$baseRate,$tmHorizon) })
'Third Moment date/share comparison {0:F2} / {1:F2} / {2:F2}' -f $tmComparable

# Frontier framework as disclosed. This compares terminal cash economics only.
$frontierP10Revenue = 101
$frontierTerminalMargin = .37
$frontierG = .035
$frontierTax = .17
$frontierConversion = .88
$terminalFlow = $frontierP10Revenue*(1+$frontierG)*$frontierTerminalMargin*(1-$frontierTax)*$frontierConversion
'Frontier implied terminal marginal ROC {0:P2}; terminal after-tax operating cash proxy {1:F2}bn' -f (
    ($frontierG/(1-$frontierConversion)),$terminalFlow)

# TTM September 2026 reported cash, normalized for merger receipt and prior-period Brazil cash.
$cashOperations = 10.149273 + 10.196296 - 8.037631
$ppeCash = .688220 + .693540 - .448885
$stockCost = .368449 + .405440 - .233825
$reportedFcf = $cashOperations-$ppeCash
$cleanBeforeFeeTax = $reportedFcf-2.800+.729
'TTM reported FCF {0:F6}; before fee income-tax effects {1:F6}; further after treating SBC as cash {2:F6}' -f (
    $reportedFcf,$cleanBeforeFeeTax,($cleanBeforeFeeTax-$stockCost))
