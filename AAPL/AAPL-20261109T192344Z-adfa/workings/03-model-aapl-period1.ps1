# Period-1 component and latest-quarter run-rate checks for the AAPL model.
# USD billions except percentages.
[decimal]$FY26Q1Revenue=143.756
[decimal]$FY26Q2Revenue=111.184
[decimal]$FY26Q3Revenue=109.417
[decimal]$FY26Q4Revenue=114.477
[decimal]$FY26Q4Capex=9.041-6.799
[decimal]$FY26Q4Da=13.423-9.973
[decimal]$FY26Q4Tax=27.062-21.638
[decimal]$FY26Q4Pretax=159.237-123.102
[decimal]$FY26Q4GrossMarginExRefund=0.47886-0.01
[decimal]$GuidedRevenueLow=$FY26Q1Revenue*1.07
[decimal]$GuidedRevenueHigh=$FY26Q1Revenue*1.10
[decimal]$GuidedServicesLow=30.013*1.08
[decimal]$GuidedServicesHigh=30.013*1.09

$Cases=@(
    @('O1',[decimal]520.1955,[decimal]0.10,[decimal]0.09),
    @('O2',[decimal]510.879555,[decimal]0.085,[decimal]0.06),
    @('O3',[decimal]506.70772,[decimal]0.07,[decimal]0.03),
    @('O4',[decimal]509.755875,[decimal]0.075,[decimal]0.05),
    @('O5',[decimal]506.70772,[decimal]0.07,[decimal]-0.01)
)

'RUN_RATE revenue={0:N3} capex={1:N3} da={2:N3} tax_rate={3:P3} normalized_gm={4:P3}' -f ($FY26Q4Revenue*4),($FY26Q4Capex*4),($FY26Q4Da*4),($FY26Q4Tax/$FY26Q4Pretax),$FY26Q4GrossMarginExRefund
'GUIDE dec_revenue_low={0:N3} high={1:N3} services_low={2:N3} high={3:N3} gm_low=45.0% gm_high=46.0% tax=17.0%' -f $GuidedRevenueLow,$GuidedRevenueHigh,$GuidedServicesLow,$GuidedServicesHigh

[decimal]$SeasonalThreeQuarterBase=$FY26Q2Revenue+$FY26Q3Revenue+$FY26Q4Revenue
foreach($c in $Cases){
    [decimal]$CurrentQuarter=$FY26Q1Revenue*(1+$c[2])
    [decimal]$NextQuarter=$CurrentQuarter*(1+$c[3])
    [decimal]$RemainCurrent=[decimal]7/13*$CurrentQuarter
    [decimal]$FirstNext=[decimal]6/13*$NextQuarter
    [decimal]$RemainingThree=[decimal]$c[1]-$RemainCurrent-$FirstNext
    [decimal]$Scale=$RemainingThree/$SeasonalThreeQuarterBase
    '{0} current_q={1:N3} remain_current={2:N3} mar_q={3:N3} jun_q={4:N3} sep_q={5:N3} first_next={6:N3} p1={7:N3}' -f $c[0],$CurrentQuarter,$RemainCurrent,($FY26Q2Revenue*$Scale),($FY26Q3Revenue*$Scale),($FY26Q4Revenue*$Scale),$FirstNext,[decimal]$c[1]
}
