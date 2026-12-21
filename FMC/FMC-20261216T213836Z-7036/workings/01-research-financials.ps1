$periods = [ordered]@{
    FY2022 = @{ Revenue=5802.3d; EBIT=1144.3d; NetIncome=741.5d; CommonIncome=736.5d; DA=169.4d; Capex=142.3d; SBC=24.2d; Acquisitions=198.2d; OtherInvesting=23.6d; CFO=660.0d; RAndD=314.2d; Interest=151.8d; WC=@(-443.9d,52.1d,69.6d,-182.3d,165.3d,-64.2d) }
    FY2023 = @{ Revenue=4486.8d; EBIT=555.6d; NetIncome=1321.0d; CommonIncome=1321.5d; DA=184.3d; Capex=133.9d; SBC=25.9d; Acquisitions=16.5d; OtherInvesting=-9.8d; CFO=-300.3d; RAndD=328.8d; Interest=237.2d; WC=@(192.4d,-199.1d,16.0d,-72.8d,-626.0d,-72.4d) }
    FY2024 = @{ Revenue=4246.1d; EBIT=506.5d; NetIncome=341.6d; CommonIncome=341.1d; DA=176.3d; Capex=67.9d; SBC=23.8d; Acquisitions=4.8d; OtherInvesting=-3.7d; CFO=736.7d; RAndD=278.0d; Interest=235.8d; WC=@(-348.8d,-26.5d,30.7d,475.8d,171.7d,15.9d) }
    FY2025 = @{ Revenue=3467.4d; EBIT=-1628.3d; NetIncome=-2237.4d; CommonIncome=-2238.9d; DA=173.6d; Capex=96.3d; SBC=24.0d; Acquisitions=2.5d; OtherInvesting=11.2d; CFO=-6.2d; RAndD=266.1d; Interest=239.6d; WC=@(228.4d,-1.8d,-58.9d,-156.3d,20.1d,-39.8d) }
    YTD2025 = @{ Revenue=2384.1d; EBIT=-211.7d; NetIncome=-516.4d; CommonIncome=-518.1d; DA=130.5d; Capex=70.3d; SBC=17.9d; Acquisitions=2.1d; OtherInvesting=-1.2d; CFO=-663.3d; RAndD=198.4d; Interest=175.2d; WC=@(-311.6d,-453.8d,342.5d,-146.6d,-28.2d,-42.8d) }
    YTD2026 = @{ Revenue=1731.6d; EBIT=-1312.9d; NetIncome=-2532.8d; CommonIncome=-2534.8d; DA=124.0d; Capex=29.7d; SBC=18.0d; Acquisitions=0.6d; OtherInvesting=12.3d; CFO=-231.3d; RAndD=183.6d; Interest=209.7d; WC=@(193.4d,-452.6d,93.8d,-194.3d,-60.7d,5.8d) }
}
$annualIndiaAdj = -421.9d
$ytd2025IndiaAdj = -419.1d
$ytd2026India = 21.9d
$resetRevenue = 639d
$resetEbitda = 672d
$annual2025Ebitda = 842.7d
$ytd2025Ebitda = 562.3d
$ytd2026Ebitda = -333.9d
$cash = 735.8d
$debt = 4177.7d
$unusedCredit = 1661.4d
$shares = 155.558399d
$issued = 30.319166d
$potential = 5.5d
$buybacks2022 = 100d
$sharesBought2022 = 0.875480d

foreach ($data in $periods.Values) {
    $investment = 0d
    foreach ($cashChange in $data.WC) {
        $investment -= $cashChange
    }
    $data.WCInvestment = $investment
}
$fields = @('Revenue','EBIT','NetIncome','CommonIncome','DA','Capex','SBC','Acquisitions','OtherInvesting','CFO','RAndD','Interest','WCInvestment')
$ltm = @{}
foreach ($field in $fields) {
    $ltm[$field] = $periods.FY2025[$field] + $periods.YTD2026[$field] - $periods.YTD2025[$field]
    '{0}: {1} | {2} | {3} | {4} | FY2022 {5}' -f $field,$ltm[$field],$periods.FY2025[$field],$periods.FY2024[$field],$periods.FY2023[$field],$periods.FY2022[$field]
}
$cleanRevenue = $ltm.Revenue - ($annualIndiaAdj + $ytd2026India - $ytd2025IndiaAdj) + $resetRevenue
$cleanEbitda = $annual2025Ebitda + $ytd2026Ebitda - $ytd2025Ebitda + $resetEbitda
'Comparable revenue {0}; reported EBITDA {1}; charge-adjusted EBITDA {2}; diagnostic EBITDA margin {3:P2}' -f $cleanRevenue,($cleanEbitda-$resetEbitda),$cleanEbitda,($cleanEbitda/$cleanRevenue)
'Net debt {0}; cash + credit {1}; GAAP EBIT/interest {2:N2}; all-awards count {3}; issue % of current {4:P2}; implied increase in share count at issue {5:P2}; 2022 buyback price {6:N2}' -f ($debt-$cash),($cash+$unusedCredit),($ltm.EBIT/$ltm.Interest),($shares+$potential),($issued/$shares),($issued/($shares-$issued)),($buybacks2022/$sharesBought2022)
'2022-24 sales decline {0:P2}; 2022-25 reported sales decline {1:P2}; 2022-24 cycle EBIT margin {2:P2}; 2022-25 cycle EBIT margin {3:P2}; 2022 EBIT margin {4:P2}; 2024 EBIT margin {5:P2}; 2025 EBIT margin {6:P2}' -f ($periods.FY2024.Revenue/$periods.FY2022.Revenue-1d),($periods.FY2025.Revenue/$periods.FY2022.Revenue-1d),(($periods.FY2022.EBIT+$periods.FY2023.EBIT+$periods.FY2024.EBIT)/($periods.FY2022.Revenue+$periods.FY2023.Revenue+$periods.FY2024.Revenue)),(($periods.FY2022.EBIT+$periods.FY2023.EBIT+$periods.FY2024.EBIT+$periods.FY2025.EBIT)/($periods.FY2022.Revenue+$periods.FY2023.Revenue+$periods.FY2024.Revenue+$periods.FY2025.Revenue)),($periods.FY2022.EBIT/$periods.FY2022.Revenue),($periods.FY2024.EBIT/$periods.FY2024.Revenue),($periods.FY2025.EBIT/$periods.FY2025.Revenue)
'Old cycle: {0:P2} | {1:P2} | {2:P2} | weighted {3:P2} | market {4:P2}' -f (536d/3399.5d),(383.8d/2614.9d),(399.9d/2274.8d),((536d+383.8d+399.9d)/(3399.5d+2614.9d+2274.8d)),(53.1d/60.5d-1d)
'Recent market 2023-25 {0:P2}' -f (69.36d/74.806d-1d)
'Historical capex reductions 2022 to 2024 {0:P2}; 2014–16 pro forma segment sales change {1:P2}' -f ($periods.FY2024.Capex/$periods.FY2022.Capex-1d),(2274.8d/3399.5d-1d)
'2023–25 company-defined free cash flow cumulative {0}' -f (-524.3d+613.5d-165.3d)
'Example sector premium math 2025 Crop Protection spend 69.36bn, clean FMC {0:P2}' -f ($cleanRevenue/69360d)


