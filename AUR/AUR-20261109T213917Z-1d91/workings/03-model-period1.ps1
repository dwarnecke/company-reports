# Aurora Stage 03 period-1 component and comparison calculations.
# USD millions; dates are actual calendar days from the 2026-11-09 valuation date.
$ErrorActionPreference='Stop'
function D([string]$x){[decimal]$x}

$sanity=((D '6')+(D '4'))/(D '2')
if($sanity-ne(D '5')){throw 'Decimal sanity failed'}

$q4Days=(D '92')
$daysBeforeValuation=(D '40')
$daysAfterValuation=(D '52')
$days2027ThroughP1=(D '313')
$daysYear=(D '365')
$q4Revenue=(D '3') # FY26 guidance 9 less 9M revenue 6
$revenueTarget2027=(D '200')
$capexTarget2027=(D '185')
$q3CapexAnnualized=(D '144')
$q4CashUse=(D '250')

$remainingQ4Revenue=$q4Revenue*$daysAfterValuation/$q4Days
$periodTargetRevenue=$remainingQ4Revenue+$revenueTarget2027*$days2027ThroughP1/$daysYear
$periodTargetCapex=$capexTarget2027*$days2027ThroughP1/$daysYear+$q3CapexAnnualized*$daysAfterValuation/$daysYear
$preValuationCashUse=$q4CashUse*$daysBeforeValuation/$q4Days
$futureQ4CashUse=$q4CashUse*$daysAfterValuation/$q4Days

$modeled=[ordered]@{O1=(D '190.3125');O2=(D '138.84715035465116274944567627');O3=(D '61.696068002955237485389178505');O4=(D '36')}

Write-Output "Decimal sanity=$sanity"
Write-Output "Remaining Q4 revenue=$remainingQ4Revenue"
Write-Output "P1-equivalent 2027 >200 target=$periodTargetRevenue"
Write-Output "P1-equivalent capex target/run-rate blend=$periodTargetCapex"
Write-Output "Q4 cash use before valuation=$preValuationCashUse; after valuation=$futureQ4CashUse"
foreach($e in $modeled.GetEnumerator()){
    $difference=($e.Value/$periodTargetRevenue)-(D '1')
    $implied2027=($e.Value-$remainingQ4Revenue)*$daysYear/$days2027ThroughP1
    Write-Output ("{0}: P1 revenue={1}; vs target={2:P3}; implied FY27 pace={3}" -f $e.Key,$e.Value,$difference,$implied2027)
}
