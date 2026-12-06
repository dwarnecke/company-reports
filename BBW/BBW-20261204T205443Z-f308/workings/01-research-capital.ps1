$ErrorActionPreference = 'Stop'
$augOutstanding = [decimal]12467170
$q3Repurchases = [decimal]215391
$postQuarterRepurchases = [decimal]102430
$q3WeightedBasic = [decimal]12416490
$q3WeightedDiluted = [decimal]12433237
$janPriorShares = [decimal]13257131
$janShares = [decimal]12808954
$repurchases = @(
    @{ Period = 'FY24'; Cost = 31000000; Shares = 1021004 }
    @{ Period = 'FY25'; Cost = 27500000; Shares = 508945 }
    @{ Period = 'FY26 nine months'; Cost = 23400000; Shares = 618627 }
    @{ Period = 'FY26 Q3'; Cost = 6400000; Shares = 215391 }
    @{ Period = 'After Q3 through December 1'; Cost = 2900000; Shares = 102430 }
)
$fy25Ebit = [decimal]66426
$fy25Tax = [decimal]15024 / 67227
$startEquity = [decimal]139082
$endEquity = [decimal]155028
$startCash = [decimal]27758
$endCash = [decimal]26755
$leaseCurrent = [decimal]28211
$leaseLong = [decimal]101220
$equityCash = ($startEquity + $endEquity - $startCash - $endCash) / 2
$yearEndCashCostOfCapex = [decimal]25545

$estimatedIssued = $augOutstanding - $q3Repurchases - $postQuarterRepurchases
[pscustomobject]@{
    EstimatedIssued = $estimatedIssued
    EstimatedDiluted = $estimatedIssued + $q3WeightedDiluted - $q3WeightedBasic
    FY25ShareCountChangePct = 100 * ($janShares / $janPriorShares - 1)
    CashAfterRentROICProxyPct = 100 * $fy25Ebit * (1 - $fy25Tax) / $equityCash
    FY25CFOAfterCapexUSDThousands = [decimal]65052 - $yearEndCashCostOfCapex
    OctoberLeaseLiabilityUSDThousands = $leaseCurrent + $leaseLong
} | Format-List
foreach ($buyback in $repurchases) {
    '{0} average price: {1:N2}' -f $buyback.Period, ([decimal]$buyback.Cost / $buyback.Shares)
}

