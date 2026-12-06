# Opendoor research-stage calculations
# Dollar inputs are USD millions except per-home figures and share inputs.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Small known decimal-arithmetic check required by the common policy.
[decimal]$check = [decimal]2 + [decimal]3
if ($check -ne [decimal]5) { throw 'Decimal arithmetic check failed.' }

# FY 2025, 9M 2026 and 9M 2025 inputs from the respective SEC filings.
$fy25 = [ordered]@{
    Revenue = [decimal]4371; OperatingIncome = [decimal]-287; NetIncome = [decimal]-1300
    DA = [decimal]44; Capex = [decimal]12; SBC = [decimal]159
    InterestExpense = [decimal]131; DebtExtinguishmentLoss = [decimal]924; OtherIncome = [decimal]42
    InventoryValuationAdjustment = [decimal]57; MarketAwardSBC = [decimal]103; Restructuring = [decimal]10
    EscrowChange = [decimal]2; InventoryChange = [decimal]1172; OtherAssetsChange = [decimal]-9
    APAccruedChange = [decimal]-7; InterestPayableChange = [decimal]-2; LeaseLiabilityChange = [decimal]-1
    Acquisitions = [decimal]0; NonMarketableEquityPurchases = [decimal]6
    HomesSold = [decimal]11791; HomesPurchased = [decimal]8241; ContributionProfit = [decimal]150
    AdjustedEBITDA = [decimal]-83
}
$m9_26 = [ordered]@{
    Revenue = [decimal]2625; OperatingIncome = [decimal]-490; NetIncome = [decimal]-553
    DA = [decimal]24; Capex = [decimal]13; SBC = [decimal]347
    InterestExpense = [decimal]90; DebtExtinguishmentLoss = [decimal]1; OtherIncome = [decimal]29
    InventoryValuationAdjustment = [decimal]76; MarketAwardSBC = [decimal]301; Restructuring = [decimal]3
    EscrowChange = [decimal]-10; InventoryChange = [decimal]-1703; OtherAssetsChange = [decimal]38
    APAccruedChange = [decimal]-26; InterestPayableChange = [decimal]5; LeaseLiabilityChange = [decimal]-1
    Acquisitions = [decimal]10; NonMarketableEquityPurchases = [decimal]5
    HomesSold = [decimal]6988; HomesPurchased = [decimal]11717; ContributionProfit = [decimal]117
    AdjustedEBITDA = [decimal]-66
}
$m9_25 = [ordered]@{
    Revenue = [decimal]3635; OperatingIncome = [decimal]-137; NetIncome = [decimal]-204
    DA = [decimal]33; Capex = [decimal]9; SBC = [decimal]54
    InterestExpense = [decimal]103; DebtExtinguishmentLoss = [decimal]-9; OtherIncome = [decimal]28
    InventoryValuationAdjustment = [decimal]48; MarketAwardSBC = [decimal]14; Restructuring = [decimal]10
    EscrowChange = [decimal]-3; InventoryChange = [decimal]1054; OtherAssetsChange = [decimal]-15
    APAccruedChange = [decimal]4; InterestPayableChange = [decimal]6; LeaseLiabilityChange = [decimal]-1
    Acquisitions = [decimal]0; NonMarketableEquityPurchases = [decimal]6
    HomesSold = [decimal]9813; HomesPurchased = [decimal]6535; ContributionProfit = [decimal]143
    AdjustedEBITDA = [decimal]-40
}

$fy = [ordered]@{
    '2025' = $fy25
    '2024' = [ordered]@{
        Revenue = [decimal]5153; OperatingIncome = [decimal]-320; NetIncome = [decimal]-392
        DA = [decimal]48; Capex = [decimal]25; SBC = [decimal]114
        InterestExpense = [decimal]133; DebtExtinguishmentLoss = [decimal]2; OtherIncome = [decimal]64
        InventoryValuationAdjustment = [decimal]57; MarketAwardSBC = [decimal]0; Restructuring = [decimal]17
        EscrowChange = [decimal]3; InventoryChange = [decimal]-449; OtherAssetsChange = [decimal]-10
        APAccruedChange = [decimal]31; InterestPayableChange = [decimal]2; LeaseLiabilityChange = [decimal]-6
        Acquisitions = [decimal]0; NonMarketableEquityPurchases = [decimal]0
        HomesSold = [decimal]13593; HomesPurchased = [decimal]14684; ContributionProfit = [decimal]242
        AdjustedEBITDA = [decimal]-142
    }
    '2023' = [ordered]@{
        Revenue = [decimal]6946; OperatingIncome = [decimal]-386; NetIncome = [decimal]-275
        DA = [decimal]65; Capex = [decimal]37; SBC = [decimal]126
        InterestExpense = [decimal]211; DebtExtinguishmentLoss = [decimal]-216; OtherIncome = [decimal]107
        InventoryValuationAdjustment = [decimal]65; MarketAwardSBC = [decimal]-4; Restructuring = [decimal]14
        EscrowChange = [decimal]21; InventoryChange = [decimal]2613; OtherAssetsChange = [decimal]-19
        APAccruedChange = [decimal]-38; InterestPayableChange = [decimal]-10; LeaseLiabilityChange = [decimal]-10
        Acquisitions = [decimal]0; NonMarketableEquityPurchases = [decimal]0
        HomesSold = [decimal]18708; HomesPurchased = [decimal]11246; ContributionProfit = [decimal]-258
        AdjustedEBITDA = [decimal]-627
    }
}

function Get-TTM([string]$key) {
    return [decimal]$fy25[$key] + [decimal]$m9_26[$key] - [decimal]$m9_25[$key]
}

function Get-WorkingCapitalInvestment($period) {
    # Filing cash-flow convention: each component is its effect on cash.
    # Return positive for a use/investment of cash and negative for a release.
    [decimal]$cashEffect = $period.EscrowChange + $period.InventoryChange + $period.OtherAssetsChange +
        $period.APAccruedChange + $period.InterestPayableChange + $period.LeaseLiabilityChange
    return -$cashEffect
}

$ttm = [ordered]@{}
foreach ($key in @('Revenue','OperatingIncome','NetIncome','DA','Capex','SBC','InterestExpense','DebtExtinguishmentLoss','OtherIncome','InventoryValuationAdjustment','MarketAwardSBC','Restructuring','Acquisitions','NonMarketableEquityPurchases','HomesSold','HomesPurchased','ContributionProfit','AdjustedEBITDA')) {
    $ttm[$key] = Get-TTM $key
}
$ttmWC = (Get-WorkingCapitalInvestment $fy25) + (Get-WorkingCapitalInvestment $m9_26) - (Get-WorkingCapitalInvestment $m9_25)

Write-Output ('Decimal check: 2 + 3 = {0}' -f $check)
Write-Output 'Baseline, USD millions unless stated:'
Write-Output ('TTM revenue={0}; operating income={1}; net income={2}; D&A={3}; capex={4}; SBC={5}' -f $ttm.Revenue,$ttm.OperatingIncome,$ttm.NetIncome,$ttm.DA,$ttm.Capex,$ttm.SBC)
Write-Output ('TTM working-capital investment={0}; acquisitions={1}; non-marketable equity purchases={2}; other reinvestment total={3}' -f $ttmWC,$ttm.Acquisitions,$ttm.NonMarketableEquityPurchases,($ttm.Acquisitions+$ttm.NonMarketableEquityPurchases))
Write-Output ('TTM interest expense={0}; debt-extinguishment loss={1}; other income={2}; inventory valuation adjustment={3}; market-award SBC={4}; restructuring={5}' -f $ttm.InterestExpense,$ttm.DebtExtinguishmentLoss,$ttm.OtherIncome,$ttm.InventoryValuationAdjustment,$ttm.MarketAwardSBC,$ttm.Restructuring)
foreach ($year in $fy.Keys) {
    $p = $fy[$year]
    $wc = Get-WorkingCapitalInvestment $p
    Write-Output ('FY{0}: revenue={1}; op income={2}; net income={3}; D&A={4}; capex={5}; WC investment={6}; SBC={7}; acquisitions={8}; non-marketable equity purchases={9}' -f $year,$p.Revenue,$p.OperatingIncome,$p.NetIncome,$p.DA,$p.Capex,$wc,$p.SBC,$p.Acquisitions,$p.NonMarketableEquityPurchases)
}
Write-Output ('FY2025 vs FY2024: revenue change={0:P2}; homes-sold change={1:P2}; revenue/home change={2:P2}' -f (($fy25.Revenue/$fy['2024'].Revenue)-[decimal]1),(($fy25.HomesSold/$fy['2024'].HomesSold)-[decimal]1),((($fy25.Revenue/$fy25.HomesSold)/($fy['2024'].Revenue/$fy['2024'].HomesSold))-[decimal]1))
Write-Output ('FY2024 vs FY2023: revenue change={0:P2}; homes-sold change={1:P2}; revenue/home change={2:P2}' -f (($fy['2024'].Revenue/$fy['2023'].Revenue)-[decimal]1),(($fy['2024'].HomesSold/$fy['2023'].HomesSold)-[decimal]1),((($fy['2024'].Revenue/$fy['2024'].HomesSold)/($fy['2023'].Revenue/$fy['2023'].HomesSold))-[decimal]1))

# TTM working-capital investment components, positive for a use of cash.
Write-Output 'TTM working-capital investment components:'
foreach ($key in @('EscrowChange','InventoryChange','OtherAssetsChange','APAccruedChange','InterestPayableChange','LeaseLiabilityChange')) {
    [decimal]$componentInvestment = -(Get-TTM $key)
    Write-Output ('{0}={1}' -f $key,$componentInvestment)
}

Write-Output 'Operating metrics:'
Write-Output ('TTM homes sold={0}; homes purchased={1}; revenue/home=${2:N0}; contribution profit/home=${3:N0}; contribution margin={4:P2}; adjusted EBITDA={5}' -f $ttm.HomesSold,$ttm.HomesPurchased,(($ttm.Revenue*[decimal]1000000)/$ttm.HomesSold),(($ttm.ContributionProfit*[decimal]1000000)/$ttm.HomesSold),($ttm.ContributionProfit/$ttm.Revenue),$ttm.AdjustedEBITDA)
foreach ($year in $fy.Keys) {
    $p = $fy[$year]
    Write-Output ('FY{0}: revenue/home=${1:N0}; contribution profit/home=${2:N0}; contribution margin={3:P2}' -f $year,(($p.Revenue*[decimal]1000000)/$p.HomesSold),(($p.ContributionProfit*[decimal]1000000)/$p.HomesSold),($p.ContributionProfit/$p.Revenue))
}

# Gross end-period dilution. This is not a treasury-stock-method diluted count.
[decimal]$currentCommon = [decimal]930.238919
[decimal]$marketRSUs = [decimal]107.602
[decimal]$serviceRSUs = [decimal]27.591
[decimal]$options = [decimal]2.823
[decimal]$warrants = [decimal]99.587
[decimal]$espp = [decimal]1.124
[decimal]$convertA = ([decimal]62 * [decimal]637.105) / [decimal]1000
[decimal]$convertB = ([decimal]650 * [decimal]212.2466) / [decimal]1000
[decimal]$grossFullyDiluted = $currentCommon + $marketRSUs + $serviceRSUs + $options + $warrants + $espp + $convertA + $convertB
Write-Output ('Shares, millions: current common={0}; 2030-A underlying={1}; 2030-B underlying={2}; gross fully diluted before treasury method/capped calls={3}' -f $currentCommon,$convertA,$convertB,$grossFullyDiluted)

# September 30, 2026 debt and liquidity, USD millions.
$assetBackedPrincipal = [ordered]@{
    Revolver2018_3 = [decimal]433; Revolver2019_1 = [decimal]172
    Revolver2019_2 = [decimal]432; Revolver2019_3 = [decimal]255
    Senior2021_S1 = [decimal]100; Senior2021_S3 = [decimal]625
    Mezz2020_M1 = [decimal]200; Mezz2022_M1 = [decimal]150
}
[decimal]$assetBackedPrincipalTotal = [decimal]0
foreach ($amount in $assetBackedPrincipal.Values) { $assetBackedPrincipalTotal += [decimal]$amount }
[decimal]$convertiblePrincipalTotal = [decimal]62 + [decimal]650
[decimal]$debtPrincipalTotal = $assetBackedPrincipalTotal + $convertiblePrincipalTotal
[decimal]$debtCarryingTotal = [decimal]2016 + [decimal]348 + [decimal]59 + [decimal]639
[decimal]$cash = [decimal]910
[decimal]$restrictedCash = [decimal]98
Write-Output ('Debt and liquidity: asset-backed principal={0}; convertible principal={1}; total principal={2}; total carrying debt={3}; cash={4}; restricted cash={5}; carrying debt less unrestricted cash={6}' -f $assetBackedPrincipalTotal,$convertiblePrincipalTotal,$debtPrincipalTotal,$debtCarryingTotal,$cash,$restrictedCash,($debtCarryingTotal-$cash))

# Industry scale check using NAR 2025 existing-home sales and median price.
[decimal]$existingHomeSales2025Millions = [decimal]4.06
[decimal]$existingHomeMedianPrice2025 = [decimal]414300
[decimal]$existingHomeTransactionValue2025Billions = ($existingHomeSales2025Millions * $existingHomeMedianPrice2025) / [decimal]1000
Write-Output ('Industry scale check: 2025 existing-home sales={0}m; median price=${1}; implied gross transaction value=${2}bn' -f $existingHomeSales2025Millions,$existingHomeMedianPrice2025,$existingHomeTransactionValue2025Billions)
