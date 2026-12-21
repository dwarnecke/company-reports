$legacy = [ordered]@{
    FY2014 = @{ Revenue=3258.7d; EBIT=414.8d; NetIncome=322.1d; DA=93.5d; Capex=182.2d; SBC=14.8d; Acquisitions=0d; OtherInvesting=-35.7d; RAndD=126.3d; WC=@(-274.7d,22.3d,36.2d,-16.2d,11.3d,34.3d) }
    FY2015 = @{ Revenue=3276.5d; EBIT=-50.2d; NetIncome=498.5d; DA=115.7d; Capex=108.5d; SBC=15.4d; Acquisitions=1205.1d; OtherInvesting=-40.2d; RAndD=143.7d; WC=@(140.9d,11.4d,78.3d,-292.5d,60.6d,11.0d) }
    FY2016 = @{ Revenue=3282.4d; EBIT=421.5d; NetIncome=211.7d; DA=137.1d; Capex=130.8d; SBC=20.2d; Acquisitions=0d; OtherInvesting=-10.0d; RAndD=141.5d; WC=@(-6.1d,55.0d,72.5d,-24.1d,-10.0d,-5.3d) }
}
foreach ($period in $legacy.GetEnumerator()) {
    $wcInvestment = 0d
    foreach ($cashChange in $period.Value.WC) {
        $wcInvestment -= $cashChange
    }
    '{0} WC investment {1}' -f $period.Key, $wcInvestment
}
'2014–16 US industry PPI {0:P2}; production {1:P2}; year-end factory inventory {2:P2}; FMC consolidated capex {3:P2}; revised global industry revenue {4:P2}' -f (202.2d/233.9d-1d),(115.2344d/117.5958d-1d),(4847d/4562d-1d),(130.8d/182.2d-1d),(55.9d/61.9d-1d)
'2022–25 US December inventory {0:P2}; from February 2023 peak {1:P2}' -f (6890d/6809d-1d),(6890d/7163d-1d)
$recentMarketPrevious = 74.806d
$recentMarketLatest = 69.4d
$earlyIndustry = @(40.5d,37.9d)
$earlyAgRevenue = @(1058.7d,1051.6d,1241.8d)
$earlyAgProfit = @(245.2d,289.0d,309.5d)
$earlyWC = [ordered]@{
    FY2008=@(-99.0d,-9.4d,-83.7d,52.0d,-1.8d)
    FY2009=@(-59.3d,29.2d,35.4d,-71.5d,13.7d)
    FY2010=@(-109.9d,-25.4d,-7.9d,106.6d,33.2d)
}
foreach ($period in $earlyWC.GetEnumerator()) {
    $investment = 0d
    foreach ($change in $period.Value) {
        $investment -= $change
    }
    '{0} legacy working capital investment: {1}' -f $period.Key,$investment
}
'2008–09 market {0:P2}; peak and trough FMC ag margins {1:P2} and {2:P2}; weighted {3:P2}' -f ($earlyIndustry[1]/$earlyIndustry[0]-1d),($earlyAgProfit[0]/$earlyAgRevenue[0]),($earlyAgProfit[1]/$earlyAgRevenue[1]),(($earlyAgProfit[0]+$earlyAgProfit[1])/($earlyAgRevenue[0]+$earlyAgRevenue[1]))
'2023–25 global market nominal change {0:P2}' -f ($recentMarketLatest/$recentMarketPrevious-1d)
