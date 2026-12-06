# BABA report presentation calculations from the final corrected schedules.
# No forecast assumption is changed here.
$ErrorActionPreference='Stop'
function RepD([string]$s){[decimal]::Parse($s,[Globalization.CultureInfo]::InvariantCulture)}
$test=(RepD '25')*(RepD '0.04')
if($test-ne(RepD '1')){throw 'Decimal test failed'}
$null=. "$PSScriptRoot\06-review-final.ps1"

$weighted=RepD '0'
foreach($o in $global:BabaReview.Outcomes){$weighted += $o.probability*$o.fair_value}
if($weighted-ne(RepD '123.9365')){throw 'Final-table weighted value failed'}

"Known test: $test"
"Probability sum: $($global:BabaReview.ProbabilitySum)"
"Weighted from reported table: $weighted"
"Unrounded schedule weighted: $($global:BabaReview.UnroundedWeighted)"

foreach($x in $global:BabaReview.Results){
  $terminalNopat=$x.TerminalEBIT*(RepD '0.77')
  $reinvestmentRate=$x.TerminalNetInvestment/$terminalNopat
  "`n$($x.ID)|ReinvestmentRate=$reinvestmentRate|RONIC=$($x.TerminalRONIC)"
  foreach($index in @(0,4,9)){
    $q=$x.Schedule[$index]
    "$($q.T)|Revenue=$($q.Revenue)|Margin=$($q.OwnerCash/$q.Revenue)|OwnerCash=$($q.OwnerCash)|PV=$($q.PVCash)"
  }
  "T|Revenue=$($x.TerminalRevenue)|Margin=$($x.TerminalCash/$x.TerminalRevenue)|OwnerCash=$($x.TerminalCash)|PV=$($x.PVTerminal)"
}

"`nCorrect bridge from refute calculation"
$b=$global:BabaRefuteFinal
"NetInvestment=$($b.BridgeNetInvestment)|Borrowing=$($b.BridgeBorrowing)|OwnerCash=$($b.BridgeOwnerCash)|Debt=$($b.ValuationDebt)|IC=$($b.ValuationIC)|Excess=$($b.ValuationExcess)"
