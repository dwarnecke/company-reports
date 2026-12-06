$ErrorActionPreference = 'Stop'

# USD millions and millions of shares, except prices per share.
$revenue = [decimal[]]@(2363.673,3195.311)
$ebit = [decimal[]]@(429.334,916.369)
$normalizedFY26LegalCharge = [decimal]30.627
$bookEquity = [decimal[]]@(5832.373,7214.752)
$netIncomeFY26 = [decimal]908.906
$q3QuarterRevenueFY26 = [decimal]811.236
$fy21Revenue = [decimal]1465.069
$fy20Revenue = [decimal]1104.081
$fy26BasicEnd = [decimal]163.778271
$fy25BasicEnd = [decimal]162.583789
$julyBasicEnd = [decimal]161.834760
$q3BasicWeighted = [decimal]162.661
$q3DilutedWeighted = [decimal]167.650
$priorQ3BasicWeighted = [decimal]164.049
$priorQ3DilutedWeighted = [decimal]168.935
$latest13QBasic = [decimal]161.908850 # 10-Q cover count dated August 25
$fy26RepurchaseShares = [decimal]0.801735
$fy26RepurchaseContract = [decimal]179.930
$firstHalfRepurchaseShares = [decimal]2.663443
$firstHalfRepurchaseContract = [decimal]466.835
$q3RepurchaseSharesRounded = [decimal]0.3
$q3RepurchaseSpendRounded = [decimal]70
$medidataRevenue2013 = [decimal]276.8
$medidataRevenue2018 = [decimal]635.696

if (([decimal]125 + [decimal]50 - [decimal]40) / [decimal]5 -ne [decimal]27) {
    throw 'Known decimal bridge failed.'
}
$latterRunRate = ($revenue[1] - [decimal]2359.360) * 4
'FY20 and FY21 revenue: {0:F3}, {1:F3}. Jan 2026 annualized Q4 run rate: {2:F3}. Oct 2025 annualized Q3: {3:F3}.' -f $fy20Revenue, $fy21Revenue, $latterRunRate, ($q3QuarterRevenueFY26*4)
'FY26 share change {0:F3}m; July vs January {1:F3}m; Q3 basic and diluted YoY {2:P2}, {3:P2}.' -f ($fy26BasicEnd-$fy25BasicEnd), ($julyBasicEnd-$fy26BasicEnd), ($q3BasicWeighted/$priorQ3BasicWeighted-1), ($q3DilutedWeighted/$priorQ3DilutedWeighted-1)
'FY26 and H1 FY27 trade price {0:F2}, {1:F2}; Q3 rough price {2:F0}; Q3 diluted increment {3:F3}m.' -f ($fy26RepurchaseContract/$fy26RepurchaseShares), ($firstHalfRepurchaseContract/$firstHalfRepurchaseShares), ($q3RepurchaseSpendRounded/$q3RepurchaseSharesRounded), ($q3DilutedWeighted-$q3BasicWeighted)
'FY26 normalized EBIT margin {0:P2}; FY26 return on average book equity {1:P2}; normalized FY24 to FY26 incremental EBIT/sales {2:P2}.' -f (($ebit[1]+$normalizedFY26LegalCharge)/$revenue[1]), ($netIncomeFY26/(($bookEquity[0]+$bookEquity[1])/2)), (($ebit[1]+$normalizedFY26LegalCharge-$ebit[0])/($revenue[1]-$revenue[0]))
'Medidata 2013 to 2018 revenue multiple {0:F2}. August 25 actual basic shares {1:F6}m.' -f ($medidataRevenue2018/$medidataRevenue2013),$latest13QBasic
