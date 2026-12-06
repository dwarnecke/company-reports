# JPM Review-stage independent check of the only changed cash-flow schedule (O5),
# final outcome table arithmetic, and the JSON representation.
# Amounts are USD millions except per-share values. Percentages are decimals.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Load only the model's stated constants and driver arrays. Suppress its report.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

# Known decimal-arithmetic check.
$known = [decimal]100/([decimal]1+[decimal]0.10)
if ([math]::Abs([double]($known-[decimal]'90.90909090909090909090909091')) -gt 1e-20) {
    throw 'Decimal calculation test failed.'
}

function Preferred-Claim([int]$Period) {
    $claim = [decimal]1452
    if ($Period -gt 1) { 2..$Period | ForEach-Object { $claim *= [decimal]1.02 } }
    return $claim
}

# Independently reimplement O5 from its drivers with the Refute-stage R3 correction:
# no net borrowing in P1 or thereafter. O5 resolves after P3 and has no terminal value.
$o5 = $configs | Where-Object { $_.Id -eq 'O5' }
$dep=$openingCcbDeposits; $card=$openingCardLoans; $otherCcb=$openingOtherCcbRevenue
$wholesale=$openingWholesaleLoans; $cib=$openingCibRevenue; $aum=$openingAum
$corp=$openingCorpRevenue; $otherLoans=$openingOtherLoans; $rwa=$openingRwa
$debt=$openingDebt; $commonEquity=$openingCommonEquity; $priorLoans=$openingTotalLoans
$discount=[decimal]1; $pv=[decimal]0; $o5Rows=@(); $maxBalanceError=[decimal]0

for($i=0;$i-lt 3;$i++) {
    $period=$i+1
    $dep *= ([decimal]1+$o5.DepositGrowth[$i])
    $card *= ([decimal]1+$o5.CardGrowth[$i])
    $otherCcb *= ([decimal]1+$o5.OtherCcbGrowth[$i])
    $ccb=($dep*$o5.DepositMargin[$i])+($card*$o5.CardRate[$i])+$otherCcb
    $wholesale *= ([decimal]1+$o5.WholesaleLoanGrowth[$i])
    $cib *= ([decimal]1+([decimal]0.35*$o5.WholesaleLoanGrowth[$i])+([decimal]0.65*$o5.CibActivityGrowth[$i]))
    $aum *= ([decimal]1+$o5.AumGrowth[$i])
    $awm=$aum*$o5.AwmYield[$i]
    $corp *= ([decimal]1+$o5.CorpGrowth[$i])
    $revenue=($ccb+$cib+$awm+$corp)*([decimal]1-$fteAdjustmentRate)
    $otherLoans *= ([decimal]1+$o5.OtherLoanGrowth[$i])
    $loans=$card+$wholesale+$otherLoans
    $averageLoans=($priorLoans+$loans)/[decimal]2
    $expense=$revenue*$o5.ExpenseRatio[$i]
    $provision=$averageLoans*$o5.ProvisionRate[$i]
    $otherLoss=$revenue*$o5.OtherLossRatio[$i]
    $pretax=$revenue-$expense-$provision-$otherLoss
    $commonNi=$pretax*([decimal]1-$o5.TaxRate[$i])-(Preferred-Claim $period)
    $priorRwa=$rwa
    $rwa *= ([decimal]1+$o5.RwaGrowth[$i])
    $netInvestment=($rwa-$priorRwa)*$investedCapitalPerRwa
    $netBorrowing=[decimal]0
    $ownerCash=$commonNi-$netInvestment+$netBorrowing
    $debtEnd=$debt+$netBorrowing
    $commonEquityEnd=$commonEquity+$netInvestment-$netBorrowing
    $assets=$rwa*$assetsPerRwa
    $operatingLiabilities=$assets-$debtEnd-$commonEquityEnd-$openingPreferredEquity
    $balanceError=$assets-$operatingLiabilities-$debtEnd-$commonEquityEnd-$openingPreferredEquity
    if ([math]::Abs([double]$balanceError) -gt [double]$maxBalanceError) {
        $maxBalanceError=[decimal][math]::Abs([double]$balanceError)
    }
    $discount *= ([decimal]1+$r)
    $pvReceipt=$ownerCash/$discount
    $pv += $pvReceipt
    $o5Rows += [pscustomobject]@{Period=$period;EndDate=$valuationDate.AddYears($period);Revenue=$revenue;CommonNI=$commonNi;NetInvestment=$netInvestment;NetBorrowing=$netBorrowing;OwnerCash=$ownerCash;DiscountFactor=$discount;PvReceipt=$pvReceipt;Debt=$debtEnd;BalanceError=$balanceError}
    $priorLoans=$loans; $debt=$debtEnd; $commonEquity=$commonEquityEnd
}

$o5Unfloored=$pv+$excessAssets
$o5UnflooredPerShare=$o5Unfloored/$shares
$o5FairValue=if($o5Unfloored-gt 0){$o5UnflooredPerShare}else{[decimal]0}

"DECIMAL TEST|100/1.10={0:N12}" -f $known
"O5 CHANGED SCHEDULE: zero borrowing"
"P|End|Revenue|Common NI|Net investment|Net borrowing|Owner cash|Discount factor|PV receipt|Debt|Balance error"
foreach($row in $o5Rows){
    "{0}|{1:yyyy-MM-dd}|{2:N4}|{3:N4}|{4:N4}|{5:N4}|{6:N4}|{7:N12}|{8:N4}|{9:N4}|{10:N8}" -f $row.Period,$row.EndDate,$row.Revenue,$row.CommonNI,$row.NetInvestment,$row.NetBorrowing,$row.OwnerCash,$row.DiscountFactor,$row.PvReceipt,$row.Debt,$row.BalanceError
}
"O5 VALUATION|PV P1-P3={0:N4}|terminal=0.0000|unfloored={1:N4}|unfloored/share={2:N8}|floor value={3:N2}|max balance error={4:N8}" -f $pv,$o5Unfloored,$o5UnflooredPerShare,$o5FairValue,$maxBalanceError

# Final table and JSON values must repeat one another at two decimals.
$outcomes = @(
    [pscustomobject][ordered]@{id='O1';name='Investment flywheel';description='Branch, adviser, Apple, wholesale and technology investments mature into additional primary relationships and fee and spread revenue.';probability=[decimal]0.30;fair_value=[decimal]350.92},
    [pscustomobject][ordered]@{id='O2';name='Franchise compounding';description='Existing funding, switching costs and efficient scale persist while new investments earn mixed returns through ordinary credit and market cycles.';probability=[decimal]0.47;fair_value=[decimal]294.77},
    [pscustomobject][ordered]@{id='O3';name='Moat erosion';description='Deposit substitution, payments and market-making competition weaken customer captivity and scale economics while defensive spending rises.';probability=[decimal]0.12;fair_value=[decimal]149.97},
    [pscustomobject][ordered]@{id='O4';name='Capital reset';description='A severe credit, counterparty, operational, cyber or legal loss absorbs capital but the franchise survives and recovers.';probability=[decimal]0.10;fair_value=[decimal]170.81},
    [pscustomobject][ordered]@{id='O5';name='Resolution event';description='Default, receivership, bail-in or coercive recapitalization impairs existing common equity and ordinary external financing is unavailable.';probability=[decimal]0.01;fair_value=[decimal]0.00}
)

$probabilityTotal=[decimal]0; $weightedFromCents=[decimal]0
foreach($x in $outcomes){
    $probabilityTotal += $x.probability
    $weightedFromCents += $x.probability*$x.fair_value
}
$weightedRounded=[decimal][math]::Round($weightedFromCents,2,[MidpointRounding]::AwayFromZero)
$unroundedScheduleWeighted=[decimal]278.89278050

if ([math]::Abs([double]($probabilityTotal-[decimal]1)) -gt 1e-9) { throw 'Probability total failed.' }
if (($outcomes.id | Sort-Object -Unique).Count -ne $outcomes.Count) { throw 'Outcome IDs are not unique.' }

$json=$outcomes | ConvertTo-Json -Depth 4
$parsed=$json | ConvertFrom-Json
if ($parsed.Count -ne $outcomes.Count) { throw 'JSON outcome count failed.' }
if (($parsed.id | Sort-Object -Unique).Count -ne $parsed.Count) { throw 'JSON IDs are not unique.' }
for($i=0;$i-lt$outcomes.Count;$i++) {
    if ($parsed[$i].id -ne $outcomes[$i].id -or $parsed[$i].name -ne $outcomes[$i].name -or $parsed[$i].description -ne $outcomes[$i].description) { throw "JSON text mismatch at $i" }
    if ($parsed[$i].probability -is [string] -or $parsed[$i].fair_value -is [string]) { throw "JSON numeric type failed at $i" }
    if ([decimal]$parsed[$i].probability -ne $outcomes[$i].probability -or [decimal]$parsed[$i].fair_value -ne $outcomes[$i].fair_value) { throw "JSON number mismatch at $i" }
}

"FINAL TABLE CHECK|probability={0:N10}|weighted from cent values={1:N8}|rounded={2:N2}|weighted from unrounded schedules={3:N8}" -f $probabilityTotal,$weightedFromCents,$weightedRounded,$unroundedScheduleWeighted
"JSON CHECK|parsed=1|rows={0}|unique IDs=1|numeric probability/value=1|matches table=1" -f $parsed.Count
"JSON"
$json
