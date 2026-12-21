# All source inputs in USD thousands except shares. FY columns are 2025, 2024,
# 2023. Interim columns are nine months to September 2026 and September 2025.
# Triumph 2025 Form 10-K, consolidated income and cash flow statements and Item 7.
# Triumph September 2026 Form 10-Q, consolidated income and cash flow and Note 13.
$inputs = [ordered]@{
    NetInterest = @(350588,350456,368079,288046,260894)
    Noninterest = @(88412,65414,50173,63668,58022)
    Pretax = @(32991,20468,52815,42507,9277)
    Provision = @(3148,18767,12203,7349,4912)
    NetIncome = @(25359,16090,41081,31154,6145)
    CommonIncome = @(22153,12884,37875,28750,3741)
    Depreciation = @(14873,15510,13801,8769,11600)
    IntangibleAmortization = @(11582,11992,11454,7438,8756)
    SoftwareAmortization = @(10806,5846,4453,10516,7725)
    PremisesCapex = @(16446,62803,23870,9567,9261)
    SoftwareInvestment = @(19205,21452,16863,14949,14688)
    OtherAssetCashEffect = @(-6330,-12578,-34450,-10308,-13754)
    OtherLiabilityCashEffect = @(4007,-1817,-3645,4042,-2269)
    StockComp = @(14013,14519,13228,11088,10274)
    AcquiredIntangibles = @(124,2920,3042,315,124)
    AcquisitionCash = @(137374,10000,0,0,137517)
    LoanCashEffect = @(-450588,-380222,-92109,-631153,-449241)
    LoanPurchases = @(34162,37197,18842,67442,22663)
    LoanSales = @(23893,23578,59196,845,18257)
    InterestExpense = @(79879,72059,54342,69816,59517)
}
$segmentInputs = [ordered]@{
    Banking = @(@(207546,26287,106599),@(226030,28167,114541))
    Factoring = @(@(112632,6802,48561),@(101832,8683,28727))
    Payments = @(@(36834,31340,-2783),@(31638,24080,-12475))
    Intelligence = @(@(0,6804,-14522),@(0,184,-1696))
    Corporate = @(@(-6424,17179,-104864),@(-9044,4300,-108629))
}
$quarterBasic = [decimal]23911970
$quarterDiluted = [decimal]24145411
$latestBasic = [decimal]23921510
$asrCost = [decimal]70000000
$asrShares = @([decimal]961373,[decimal]247954)
$yearEnd2023Basic = [decimal]23302414
$yearEnd2025Basic = [decimal]23765385
$parentNoteInterest = @(2666,1959,2004)
$juniorDebentureInterest = @(4085,2902,3078)
$uninsuredDeposits = [decimal]1709
$warehouseServicingDeposits = [decimal]'2639.810'
$totalDeposits = [decimal]'6467.973'
$factoringGrossRevenue = [decimal]158309000
$factoringInvoices = [decimal]6676166
$factoringPurchasedFace = [decimal]11698802000

if (([decimal]100 + [decimal]25 - [decimal]20) / [decimal]1000 -ne [decimal]'0.105') {
    throw 'Arithmetic check failed.'
}
$periods = @('LTM','FY2025','FY2024','FY2023')
$results = foreach ($period in $periods) {
    $resolved = [ordered]@{ Period = $period }
    foreach ($line in $inputs.Keys) {
        $values = $inputs[$line]
        if ($period -eq 'LTM') {
            $resolved[$line] = ([decimal]$values[0] + [decimal]$values[3] - [decimal]$values[4]) / [decimal]1000
        } else {
            $index = [array]::IndexOf($periods,$period) - 1
            $resolved[$line] = [decimal]$values[$index] / [decimal]1000
        }
    }
    $resolved.Revenue = $resolved.NetInterest + $resolved.Noninterest
    $resolved.OperatingDA = $resolved.Depreciation + $resolved.IntangibleAmortization + $resolved.SoftwareAmortization
    $resolved.OtherWorkingCapitalInvestment = -($resolved.OtherAssetCashEffect + $resolved.OtherLiabilityCashEffect)
    $resolved.PreProvisionProfit = $resolved.Pretax + $resolved.Provision
    $resolved.LoanInvestment = -$resolved.LoanCashEffect + $resolved.LoanPurchases - $resolved.LoanSales
    $resolved.PretaxMarginPct = [decimal]100 * $resolved.Pretax / $resolved.Revenue
    $resolved.InterestCoverageDiagnostic = ($resolved.Pretax + $resolved.InterestExpense) / $resolved.InterestExpense
    [pscustomobject]$resolved
}
$results | Format-List
foreach ($segment in $segmentInputs.Keys) {
    $current, $prior = $segmentInputs[$segment]
    [pscustomobject]@{
        Segment = $segment
        FY2025Revenue = ([decimal]$current[0] + [decimal]$current[1]) / [decimal]1000
        FY2024Revenue = ([decimal]$prior[0] + [decimal]$prior[1]) / [decimal]1000
        FY2025OperatingIncome = [decimal]$current[2] / [decimal]1000
    }
}
'Estimated current diluted shares: {0}' -f ($latestBasic + $quarterDiluted - $quarterBasic)
'2023 ASR price per common share: ${0:F2}' -f ($asrCost / ($asrShares[0] + $asrShares[1]))
'Basic shares YE2023 {0} -> YE2025 {1} -> October 2026 {2}, up {3:F2}% from YE2023' -f $yearEnd2023Basic,$yearEnd2025Basic,$latestBasic,([decimal]100 * ($latestBasic / $yearEnd2023Basic - 1))
$parentInterest = ([decimal]$parentNoteInterest[0] + $parentNoteInterest[1] - $parentNoteInterest[2] + [decimal]$juniorDebentureInterest[0] + $juniorDebentureInterest[1] - $juniorDebentureInterest[2]) / [decimal]1000
'LTM parent instruments interest ${0:F3}m. Consolidated pre-parent-interest coverage {1:F2}x' -f $parentInterest,(($results[0].Pretax + $parentInterest) / $parentInterest)
'Uninsured {0:F1}% and mortgage servicing deposits {1:F1}% of Sep 2026 deposits' -f ([decimal]100 * $uninsuredDeposits / $totalDeposits),([decimal]100 * $warehouseServicingDeposits / $totalDeposits)
'FY25 factoring revenue/invoice ${0:F2}, revenue/purchased face {1:F2}%' -f ($factoringGrossRevenue / $factoringInvoices),([decimal]100 * $factoringGrossRevenue / $factoringPurchasedFace)
'9M 2026 revenue growth {0:F2}%' -f ([decimal]100 * (([decimal]$inputs.NetInterest[3] + $inputs.Noninterest[3]) / ([decimal]$inputs.NetInterest[4] + $inputs.Noninterest[4]) - 1))
