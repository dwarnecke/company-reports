$ErrorActionPreference = 'Stop'

# USD millions. FY26 10-K Notes 3-5 and MD&A, FY27 Q1 10-Q Notes 3-5 and MD&A.
$mining = @(
    @{ Period = 'FY25'; Revenue = 484.629; DirectCost = 157.673; Coins = 5499 }
    @{ Period = 'FY26'; Revenue = 578.212; DirectCost = 202.774; Coins = 6075 }
    @{ Period = 'Sep25'; Revenue = 232.948; DirectCost = 79.945; Coins = 2039 }
    @{ Period = 'Sep26'; Revenue = 28; DirectCost = 18; Coins = 402 }
)
$aiCloud = @(
    @{ Period = 'FY25 total'; Revenue = 16.394; DirectCost = 1.319 }
    @{ Period = 'FY26 total'; Revenue = 128.795; DirectCost = 16.932 }
    @{ Period = 'Sep26 total'; Revenue = 200; DirectCost = 28 }
    @{ Period = 'Sep26 services'; Revenue = 135; DirectCost = 17 }
    @{ Period = 'Sep26 lease'; Revenue = 65; DirectCost = 11 }
)
$fy26OperatingLoss = [decimal]-1046.714
$fy26Impairment = [decimal]638.805
$fy26DisposalLoss = [decimal]24.908
$fy26UnallocatedExpense = [decimal]1534.014
$msContract = [decimal]9700
$msAverageYears = [decimal]5
$msItMegawatts = [decimal]200
$msEquipmentPurchase = [decimal]5800
$nvidiaContract = [decimal]3400
$nvidiaYears = [decimal]5
$nvidiaSiteMegawatts = [decimal]60  # Company describes existing data-center capacity.
$serviceRpo = [decimal]6347
$leaseContractValue = [decimal]13957
$largestCustomers = [decimal[]](28, 24, 18)
$dataCenterElectricity2024 = [decimal]425  # IEA World Energy Outlook 2026, Fig. 3.21, TWh
$dataCenterElectricity2025 = [decimal]495

if ((([decimal]10 - [decimal]2) / [decimal]10) -ne [decimal]0.8) { throw 'Gross margin check failed.' }

$mining | ForEach-Object {
    $revenue = [decimal]$_.Revenue
    $cost = [decimal]$_.DirectCost
    $coins = [decimal]$_.Coins
    [pscustomobject]@{
        Period = $_.Period
        RevenuePerCoinUsd = [decimal]::Round([decimal]1000000 * $revenue / $coins)
        DirectCostPerCoinUsd = [decimal]::Round([decimal]1000000 * $cost / $coins)
        GrossPerCoinUsd = [decimal]::Round([decimal]1000000 * ($revenue - $cost) / $coins)
        GrossProfitMillions = $revenue - $cost
        GrossMarginPercent = [decimal]::Round([decimal]100 * ($revenue - $cost) / $revenue, 1)
    }
} | Format-Table -AutoSize

$aiCloud | ForEach-Object {
    $revenue = [decimal]$_.Revenue
    $cost = [decimal]$_.DirectCost
    [pscustomobject]@{
        Period = $_.Period
        SegmentGrossProfitMillions = $revenue - $cost
        SegmentGrossMarginPercent = [decimal]::Round([decimal]100 * ($revenue - $cost) / $revenue, 1)
    }
} | Format-Table -AutoSize

$customerConcentration = [decimal]0
foreach ($share in $largestCustomers) { $customerConcentration += $share }
[pscustomobject]@{
    FY26UnallocatedNetOperatingExpenseMillions = $fy26UnallocatedExpense
    FY26OperatingIncomeBeforeImpairmentAndDisposalMillions = $fy26OperatingLoss + $fy26Impairment + $fy26DisposalLoss
    MicrosoftHeadlineAverageAnnualValueMillions = $msContract / $msAverageYears
    MicrosoftHeadlineAnnualValuePerItMwMillions = $msContract / $msAverageYears / $msItMegawatts
    MicrosoftOriginalEquipmentPurchasePerItMwMillions = $msEquipmentPurchase / $msItMegawatts
    NvidiaHeadlineAverageAnnualValueMillions = $nvidiaContract / $nvidiaYears
    NvidiaHeadlineAnnualValuePerSiteMwMillions = $nvidiaContract / $nvidiaYears / $nvidiaSiteMegawatts
    ServiceRpoPlusAggregateLeaseValueMillions = $serviceRpo + $leaseContractValue
    TopThreeQuarterlyCustomerRevenueSharePercent = $customerConcentration
    DataCenterElectricityAnnualGrowthPercent = [decimal]100 * ($dataCenterElectricity2025 - $dataCenterElectricity2024) / $dataCenterElectricity2024
} | Format-List
