# Salesforce (CRM) period-one anchor comparison. USD millions except ratios.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
function D([object]$x) { [decimal]$x }
function P([decimal]$x) { ($x*100).ToString('N2',[Globalization.CultureInfo]::InvariantCulture)+'%' }
function F([decimal]$x) { $x.ToString('N2',[Globalization.CultureInfo]::InvariantCulture) }

# Filed and guided inputs
$FY27RevenueMid = D '46250'
$FY27H1Revenue = D '22478'
$FY27Q3RevenueMid = D '11460'
$FY27Q4Implied = $FY27RevenueMid-$FY27H1Revenue-$FY27Q3RevenueMid
$Q4FutureDays = D '78'; $Q4Days = D '92'; $FY28Days = D '287'; $YearDays = D '365'
$QuarterRevenue = D '11345'; $QuarterOpIncome = D '2331'; $QuarterRestructuring = D '94'
$QuarterCapex = D '171'; $QuarterDA = D '966'
$QuarterTax = D '1026'; $QuarterPretax = D '4552'; $StrategicGain = D '2613'; $StrategicGainTaxRate = D '.235'
$RunRevenue = $QuarterRevenue*4
$QuarterOpMargin = ($QuarterOpIncome+$QuarterRestructuring)/$QuarterRevenue
$RunCapexPct = ($QuarterCapex*4)/$RunRevenue
$RunDAPct = ($QuarterDA*4)/$RunRevenue
$RunTax = ($QuarterTax-$StrategicGain*$StrategicGainTaxRate)/($QuarterPretax-$StrategicGain)
$BrazeQuarterRevenue = D '227.230'; $BrazeQuarterOpLoss = D '18.123'

$cases = @(
 [pscustomobject]@{Id='W1'; FY28Growth=(D '.125'); Margin=(D '.22'); Capex=(D '.015'); DA=(D '.095'); Tax=(D '.223')},
 [pscustomobject]@{Id='W2'; FY28Growth=(D '.065'); Margin=(D '.21'); Capex=(D '.015'); DA=(D '.095'); Tax=(D '.223')},
 [pscustomobject]@{Id='W3'; FY28Growth=(D '.08'); Margin=(D '.18'); Capex=(D '.015'); DA=(D '.105'); Tax=(D '.235')},
 [pscustomobject]@{Id='W4'; FY28Growth=(D '-.015'); Margin=(D '.14'); Capex=(D '.014'); DA=(D '.095'); Tax=(D '.223')}
)

"ANCHORS run_revenue=$(F $RunRevenue) run_margin=$(P $QuarterOpMargin) run_capex=$(P $RunCapexPct) run_DA=$(P $RunDAPct) run_tax=$(P $RunTax)"
"GUIDANCE revenue_mid=$(F $FY27RevenueMid) margin=20.10% capex=1.50% tax=22.30%"
"SIGNED_BRAZE annualized_revenue=$(F ($BrazeQuarterRevenue*4)) op_margin=$(P (-$BrazeQuarterOpLoss/$BrazeQuarterRevenue)) cash_price=5660.00"
"ID|P1Revenue|vsGuide|vsRun|Margin|vsRunMargin|Capex|DA|vsRunDA|Tax"
foreach($c in $cases){
 $fy28=$FY27RevenueMid*((D '1')+$c.FY28Growth)
 $p1=$FY27Q4Implied*$Q4FutureDays/$Q4Days + $fy28*$FY28Days/$YearDays
 "$($c.Id)|$(F $p1)|$(P ($p1/$FY27RevenueMid-(D '1')))|$(P ($p1/$RunRevenue-(D '1')))|$(P $c.Margin)|$(P ($c.Margin/$QuarterOpMargin-(D '1')))|$(P $c.Capex)|$(P $c.DA)|$(P ($c.DA/$RunDAPct-(D '1')))|$(P $c.Tax)"
}
