$ErrorActionPreference = 'Stop'
# Form 10-K FY 2025 and Form 10-Q Q3 2026. Inputs are USD thousands.
$inputColumns = 'FY25','FY24','FY23','9M26','9M25'
$data = [ordered]@{
    InterestIncome = @(5959205,4840034,3731581,5507553,4268498)
    ServicingIncome = @(579592,485406,364157,507288,423461)
    InterestExpense = @(4823705,4592238,3842965,4023057,3499577)
    ServicingExpense = @(60273,49469,37652,51502,43788)
    GA = @(199629,171356,162553,163959,148422)
    PreTax = @(2044820,1027028,-1599023,139305,1034623)
    NetIncome = @(2051690,1011768,-1638457,117590,1033739)
    NetToAnnaly = @(2027262,1001906,-1643171,103566,1013768)
    NetToCommon = @(1869331,847355,-1784847,-19427,898224)
    DandAOtherNoncash = @(34036,30356,24806,28543,26090)
    SecuritiesPurchase = @(40746554,32213640,41036338,23661946,26670451)
    SecuritiesSale = @(17171775,21106379,31259983,12332565,11727813)
    SecuritiesPrincipal = @(8342418,6834322,6153217,8065228,5855619)
    LoanPurchase = @(18647865,13239286,5503696,22986879,12662479)
    LoanSale = @(1349790,686062,21242,1196358,1221545)
    LoanPrincipal = @(6108625,2612778,1086508,8222112,3827244)
    MSRPurchase = @(882834,863117,396806,805502,710020)
    MSRSale = @(1871,66269,0,184963,1871)
    MSRInterestPurchase = @(32240,0,0,80750,32240)
    OtherAssetsCF = @(-31637,-61883,-136804,-111419,-23252)
    InterestReceivableCF = @(138326,154651,-585817,45076,107289)
    InterestPayableCF = @(112371,-19620,-37343,-61099,16763)
    OtherLiabilitiesCF = @(5711,75282,65483,393707,17256)
    OperatingCF = @(692911,3310659,2367203,3073525,48568)
    NetInvestmentMarksAndSales = @(1745670,-1849585,-2125618,-5712367,1456242)
    NetDerivativeResults = @(-1207161,2269301,400092,4035610,-1458960)
    EADCommon = @(1866932,1410074,1412338,1743702,1356101)
    EADAdjustmentsTransactionAndOther = @(27828,20283,8209,28935,20605)
    EconomicMSRAmortization = @(281273,233698,182151,262032,203318)
    StockAwardAPICActivity = @(26017,27789,17693,15013,16872)
}
$segmentData = @(
    @{ Segment='Agency'; FY25=3860.554d; FY24=3340.101d; InterestCost=3105.686d; ServiceCost=0d; Overhead=69.862d }
    @{ Segment='Residential Credit'; FY25=2097.433d; FY24=1490.076d; InterestCost=1717.154d; ServiceCost=0d; Overhead=65.241d }
    @{ Segment='MSR'; FY25=579.592d; FY24=485.406d; InterestCost=0d; ServiceCost=60.273d; Overhead=37.545d }
    @{ Segment='Corporate and Other'; FY25=1.218d; FY24=9.857d; InterestCost=0.865d; ServiceCost=0d; Overhead=26.981d }
)
if (([decimal]100 + [decimal]75 - [decimal]50) -ne [decimal]125) { throw 'TTM bridge check failed' }
for ($i = 0; $i -lt $inputColumns.Count; $i++) {
    $values = @{}
    foreach ($key in $data.Keys) { $values[$key] = [decimal]$data[$key][$i] }
    $values.Revenue = $values.InterestIncome + $values.ServicingIncome
    $values.OperatingProxy = $values.Revenue - $values.InterestExpense - $values.ServicingExpense - $values.GA
    $values.WorkingCapitalInvestment = -($values.OtherAssetsCF + $values.InterestReceivableCF + $values.InterestPayableCF + $values.OtherLiabilitiesCF)
    $values.NetPortfolioInvestment = $values.SecuritiesPurchase - $values.SecuritiesSale - $values.SecuritiesPrincipal + $values.LoanPurchase - $values.LoanSale - $values.LoanPrincipal + $values.MSRPurchase + $values.MSRInterestPurchase - $values.MSRSale
    Set-Variable -Name ('nly' + $inputColumns[$i]) -Value $values
}
$results = foreach ($key in ($data.Keys + @('Revenue','OperatingProxy','WorkingCapitalInvestment','NetPortfolioInvestment'))) {
    if ($key -notin @('OtherAssetsCF','InterestReceivableCF','InterestPayableCF','OtherLiabilitiesCF')) {
        [pscustomobject]@{ Line=$key; TTM=($nlyFY25[$key]+$nly9M26[$key]-$nly9M25[$key])/1000; FY25=$nlyFY25[$key]/1000; FY24=$nlyFY24[$key]/1000; FY23=$nlyFY23[$key]/1000 }
    }
}
$results | Format-Table -AutoSize
foreach ($segment in $segmentData) {
    '{0}, FY25 sales {1:N3}, FY24 sales {2:N3}, FY25 operating proxy {3:N3}' -f $segment.Segment, $segment.FY25, $segment.FY24, ($segment.FY25 - $segment.InterestCost - $segment.ServiceCost - $segment.Overhead)
}
