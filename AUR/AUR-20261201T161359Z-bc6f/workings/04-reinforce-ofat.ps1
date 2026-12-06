param(
    [ValidateSet('Screen','Baseline','Final','Delta','Evidence')]
    [string]$Mode = 'Screen'
)
$ErrorActionPreference = 'Stop'

$annualOperatingMilesA = [decimal]250
$annualOperatingMilesB = [decimal]225
$billableFractionA = [decimal]0.86
$billableFractionB = [decimal]0.8533
$carrierDriverWages2024 = [decimal]0.798
$carrierDriverBenefits2024 = [decimal]0.197
$mobileyeResearch9M = [decimal]814
$mobileyeResearchGrant9M = [decimal]162
$mobileyeResearchSBC9M = [decimal]216
$mobileyeResearchAcquiredDA9M = [decimal]2

$knownDiscountFactor = [decimal]1
foreach ($year in 1..2) { $knownDiscountFactor *= [decimal]1.10 }
if ([math]::Round([decimal]100 / $knownDiscountFactor, 6) -ne [decimal]82.644628) {
    throw 'Decimal discount check failed.'
}

$paidMilesA = [math]::Round($annualOperatingMilesA * $billableFractionA)
$paidMilesB = [math]::Round($annualOperatingMilesB * $billableFractionB)
if ($Mode -eq 'Evidence') {
    [pscustomobject]@{
        PaidMilesPerTruckThousandsA = $paidMilesA
        PaidMilesPerTruckThousandsB = $paidMilesB
        CarrierWagesAndBenefitsPerMile = $carrierDriverWages2024 + $carrierDriverBenefits2024
        MobileyeAnnualizedResearchProxy = ($mobileyeResearch9M + $mobileyeResearchGrant9M - $mobileyeResearchSBC9M - $mobileyeResearchAcquiredDA9M) * [decimal]4 / [decimal]3
    }
    return
}

# Phased change after P2, with the full endpoint shift in P8 through P10.
function Set-Tail {
    param($Scenario, [string]$Key, [decimal]$Endpoint)
    $values = $Scenario[$Key]
    $change = $Endpoint - [decimal]$values[9]
    for ($i = 2; $i -lt 10; $i++) {
        $weight = [math]::Min([decimal]1, [decimal]($i - 1) / [decimal]6)
        $values[$i] = [decimal]$values[$i] + $weight * $change
    }
}

function Set-Volume {
    param($Scenario, [string]$Key, [decimal]$P5, [decimal]$P10)
    $values = $Scenario[$Key]
    $five = $P5 / [decimal]$values[4]
    $ten = $P10 / [decimal]$values[9]
    for ($i = 1; $i -lt 10; $i++) {
        if ($i -le 4) { $factor = 1 + ($five - 1) * [decimal]$i / 4 }
        elseif ($i -le 7) { $factor = $five + ($ten - $five) * [decimal]($i - 4) / 3 }
        else { $factor = $ten }
        $values[$i] = [decimal]$values[$i] * $factor
    }
}

# Each test changes one driver across every affected case. Absolute bounds
# were selected from the prior-stage market, operating and accounting evidence.
$tests = [ordered]@{
    DaaSActiveTrucks = @(
        @{ Label = 'P5/P10 A 9,000/32,000; B 2,800/13,000'; Change = { Set-Volume $scenarios.A DriverTrucks 9000 32000; Set-Volume $scenarios.B DriverTrucks 2800 13000 } },
        @{ Label = 'P5/P10 A 27,000/82,000; B 8,000/38,000'; Change = { Set-Volume $scenarios.A DriverTrucks 27000 82000; Set-Volume $scenarios.B DriverTrucks 8000 38000 } }
    )
    DaaSFee = @(
        @{ Label = 'P10 A $0.72; B $0.58'; Change = { Set-Tail $scenarios.A DriverFee 0.72; Set-Tail $scenarios.B DriverFee 0.58 } },
        @{ Label = 'P10 A $0.99; B $0.82'; Change = { Set-Tail $scenarios.A DriverFee 0.99; Set-Tail $scenarios.B DriverFee 0.82 } }
    )
    DaaSUnitCashCost = @(
        @{ Label = 'P10 A $0.24; B $0.29'; Change = { Set-Tail $scenarios.A DriverCost 0.24; Set-Tail $scenarios.B DriverCost 0.29 } },
        @{ Label = 'P10 A $0.44; B $0.48'; Change = { Set-Tail $scenarios.A DriverCost 0.44; Set-Tail $scenarios.B DriverCost 0.48 } }
    )
    LongRunGrowth = @(
        @{ Label = 'A 2.5%; B 2.25%; C 2.0%'; Change = { $scenarios.A.Growth = [decimal]0.025; $scenarios.B.Growth = [decimal]0.0225; $scenarios.C.Growth = [decimal]0.02 } },
        @{ Label = 'A 4.3%; B 3.9%; C 3.7%'; Change = { $scenarios.A.Growth = [decimal]0.043; $scenarios.B.Growth = [decimal]0.039; $scenarios.C.Growth = [decimal]0.037 } }
    )
    DaaSBilledUtilization = @(
        @{ Label = 'P10 A 200k; B 160k'; Change = { Set-Tail $scenarios.A DriverMiles 200; Set-Tail $scenarios.B DriverMiles 160 } },
        @{ Label = 'P10 A 250k; B 230k'; Change = { Set-Tail $scenarios.A DriverMiles 250; Set-Tail $scenarios.B DriverMiles 230 } }
    )
    CashResearch = @(
        @{ Label = 'P10 A 1,150; B 370; C 32'; Change = { Set-Tail $scenarios.A CashResearch 1150; Set-Tail $scenarios.B CashResearch 370; Set-Tail $scenarios.C CashResearch 32 } },
        @{ Label = 'P10 A 2,050; B 720; C 80'; Change = { Set-Tail $scenarios.A CashResearch 2050; Set-Tail $scenarios.B CashResearch 720; Set-Tail $scenarios.C CashResearch 80 } }
    )
    MoatReturn = @(
        @{ Label = 'A 11%'; Change = { $scenarios.A.MoatReturn = [decimal]0.11 } },
        @{ Label = 'A 20%'; Change = { $scenarios.A.MoatReturn = [decimal]0.20 } }
    )
    CashAdmin = @(
        @{ Label = 'P10 A 680; B 190; C 28'; Change = { Set-Tail $scenarios.A CashSales 680; Set-Tail $scenarios.B CashSales 190; Set-Tail $scenarios.C CashSales 28 } },
        @{ Label = 'P10 A 1,070; B 380; C 56'; Change = { Set-Tail $scenarios.A CashSales 1070; Set-Tail $scenarios.B CashSales 380; Set-Tail $scenarios.C CashSales 56 } }
    )
    SBC = @(
        @{ Label = 'P10 A 300; B 100; C 9'; Change = { Set-Tail $scenarios.A ResearchSBC 200; Set-Tail $scenarios.A SalesSBC 100; Set-Tail $scenarios.B ResearchSBC 65; Set-Tail $scenarios.B SalesSBC 35; Set-Tail $scenarios.C ResearchSBC 5; Set-Tail $scenarios.C SalesSBC 4 } },
        @{ Label = 'P10 A 650; B 220; C 26'; Change = { Set-Tail $scenarios.A ResearchSBC 430; Set-Tail $scenarios.A SalesSBC 220; Set-Tail $scenarios.B ResearchSBC 145; Set-Tail $scenarios.B SalesSBC 75; Set-Tail $scenarios.C ResearchSBC 14; Set-Tail $scenarios.C SalesSBC 12 } }
    )
    NetworkCost = @(
        @{ Label = 'P10 A 120; B 65; C 20'; Change = { Set-Tail $scenarios.A FixedNetwork 120; Set-Tail $scenarios.B FixedNetwork 65; Set-Tail $scenarios.C FixedNetwork 20 } },
        @{ Label = 'P10 A 320; B 195; C 45'; Change = { Set-Tail $scenarios.A FixedNetwork 320; Set-Tail $scenarios.B FixedNetwork 195; Set-Tail $scenarios.C FixedNetwork 45 } }
    )
    CarrierTrucks = @(
        @{ Label = 'P5/P10 A 225/40; B 250/100; C 650/1,100'; Change = { Set-Volume $scenarios.A CarrierTrucks 225 40; Set-Volume $scenarios.B CarrierTrucks 250 100; Set-Volume $scenarios.C CarrierTrucks 650 1100 } },
        @{ Label = 'P5/P10 A 500/160; B 500/340; C 1,250/2,600'; Change = { Set-Volume $scenarios.A CarrierTrucks 500 160; Set-Volume $scenarios.B CarrierTrucks 500 340; Set-Volume $scenarios.C CarrierTrucks 1250 2600 } }
    )
    CarrierMiles = @(
        @{ Label = 'P10 160k each'; Change = { foreach ($case in $scenarios.Values) { Set-Tail $case CarrierMiles 160 } } },
        @{ Label = 'P10 220k each'; Change = { foreach ($case in $scenarios.Values) { Set-Tail $case CarrierMiles 220 } } }
    )
    CarrierFee = @(
        @{ Label = 'P10 $1.80 each'; Change = { foreach ($case in $scenarios.Values) { Set-Tail $case CarrierFee 1.80 } } },
        @{ Label = 'P10 $2.50 each'; Change = { foreach ($case in $scenarios.Values) { Set-Tail $case CarrierFee 2.50 } } }
    )
    CarrierUnitCashCost = @(
        @{ Label = 'P10 $1.30 each'; Change = { foreach ($case in $scenarios.Values) { Set-Tail $case CarrierCost 1.30 } } },
        @{ Label = 'P10 $1.95 each'; Change = { foreach ($case in $scenarios.Values) { Set-Tail $case CarrierCost 1.95 } } }
    )
    InitialDaaSDeployment = @(
        @{ Label = 'P1/P2 A 100/650; B 40/250'; Change = { $scenarios.A.DriverTrucks[0]=100; $scenarios.A.DriverTrucks[1]=650; $scenarios.B.DriverTrucks[0]=40; $scenarios.B.DriverTrucks[1]=250 } },
        @{ Label = 'P1/P2 A 350/1,700; B 210/950'; Change = { $scenarios.A.DriverTrucks[0]=350; $scenarios.A.DriverTrucks[1]=1700; $scenarios.B.DriverTrucks[0]=210; $scenarios.B.DriverTrucks[1]=950 } }
    )
    Capex = @(
        @{ Label = 'P1/P10 A 150/105; B 120/90; C 100/65'; Change = { Set-Tail $scenarios.A Capex 105; Set-Tail $scenarios.B Capex 90; Set-Tail $scenarios.C Capex 65; $scenarios.A.Capex[0]=150; $scenarios.B.Capex[0]=120; $scenarios.C.Capex[0]=100 } },
        @{ Label = 'P1/P10 A 240/365; B 210/215; C 175/125'; Change = { Set-Tail $scenarios.A Capex 365; Set-Tail $scenarios.B Capex 215; Set-Tail $scenarios.C Capex 125; $scenarios.A.Capex[0]=240; $scenarios.B.Capex[0]=210; $scenarios.C.Capex[0]=175 } }
    )
    PhysicalDA = @(
        @{ Label = 'Mature A/B 11%; C 15%'; Change = { Set-Tail $scenarios.A PhysicalDARate 0.11; Set-Tail $scenarios.B PhysicalDARate 0.11; Set-Tail $scenarios.C PhysicalDARate 0.15 } },
        @{ Label = 'Mature A/B 19%; C 23%'; Change = { Set-Tail $scenarios.A PhysicalDARate 0.19; Set-Tail $scenarios.B PhysicalDARate 0.19; Set-Tail $scenarios.C PhysicalDARate 0.23 } }
    )
    AcquiredTechnology = @(
        @{ Label = 'C P2 impairment 300'; Change = { $scenarios.C.TechnologyImpairment=300 } },
        @{ Label = 'C P2 impairment 590'; Change = { $scenarios.C.TechnologyImpairment=590 } }
    )
    ReceivablesDays = @(
        @{ Label = '24 days'; Change = { $arDays=[decimal]24 } },
        @{ Label = '45 days'; Change = { $arDays=[decimal]45 } }
    )
    OperatingAccrualDays = @(
        @{ Label = '15 days'; Change = { $operatingAccrualDays=[decimal]15 } },
        @{ Label = '45 days'; Change = { $operatingAccrualDays=[decimal]45 } }
    )
    OtherOperatingAssets = @(
        @{ Label = '15 and 0.5% of revenue'; Change = { $otherOperatingAssetBase=[decimal]15; $otherOperatingAssetRatio=[decimal]0.005 } },
        @{ Label = '40 and 3% of revenue'; Change = { $otherOperatingAssetBase=[decimal]40; $otherOperatingAssetRatio=[decimal]0.03 } }
    )
    CashBurnBridge = @(
        @{ Label = 'Quarter cash use 206'; Change = { $cashBurnQ4=[decimal]206 } },
        @{ Label = 'Quarter cash use 290'; Change = { $cashBurnQ4=[decimal]290 } }
    )
    Reserve = @(
        @{ Label = '60'; Change = { $minCash=[decimal]60 } },
        @{ Label = '160'; Change = { $minCash=[decimal]160 } }
    )
    DecemberRevenue = @(
        @{ Label = '1.0'; Change = { $decemberRevenue=[decimal]1.0 } },
        @{ Label = '2.2'; Change = { $decemberRevenue=[decimal]2.2 } }
    )
    NetStateTax = @(
        @{ Label = '2%'; Change = { $netStateRate=[decimal]0.02 } },
        @{ Label = '6%'; Change = { $netStateRate=[decimal]0.06 } }
    )
    UsableLegacyTaxPool = @(
        @{ Label = '0% of legacy NOLs and credits'; Change = { $legacyUsability=[decimal]0 } },
        @{ Label = '100% of legacy NOLs and credits'; Change = { $legacyUsability=[decimal]1 } }
    )
    Incremental2026TaxLoss = @(
        @{ Label = '727'; Change = { $estimatedPreValuation2026Nols=[decimal]727 } },
        @{ Label = '970'; Change = { $estimatedPreValuation2026Nols=[decimal]970 } }
    )
    DistressProceeds = @(
        @{ Label = 'Equipment/IP 25/0'; Change = { $distressEquipmentProceeds=[decimal]25; $distressIpProceeds=[decimal]0 } },
        @{ Label = 'Equipment/IP 100/75'; Change = { $distressEquipmentProceeds=[decimal]100; $distressIpProceeds=[decimal]75 } }
    )
    DistressClaims = @(
        @{ Label = 'Lease/vendor/wind-down 35/45/30'; Change = { $distressLeaseSettlement=[decimal]35; $distressVendors=[decimal]45; $distressWindDown=[decimal]30 } },
        @{ Label = 'Lease/vendor/wind-down 80/108/75'; Change = { $distressLeaseSettlement=[decimal]80; $distressVendors=[decimal]108; $distressWindDown=[decimal]75 } }
    )
    DistressCash = @(
        @{ Label = '10'; Change = { $distressCash=[decimal]10 } },
        @{ Label = '100'; Change = { $distressCash=[decimal]100 } }
    )
}

# Invoke the stage 03 calculation, with scoped input changes and typed results.
$modelPath = Join-Path $PSScriptRoot '03-model-dcf.ps1'
$source = Get-Content -LiteralPath $modelPath -Raw
$inputMarker = '$liquidAssetsStart = $cashAndInvestmentsSep'
$rowMarker = '    Write-Output "----- $identifier $($scenario.Name) -----"'
$totalMarker = 'Write-Output "Preliminary weighted value=$weighted"'
$typedRow = @'
    [pscustomobject]@{
        ReinforceResult = $identifier
        Base = $base
        Low = $low
        High = $high
        NoBorrow = $noBorrow
        Held = $held
        Rows = $rows
        Scenario = $scenario
    }
'@
$typedTotal = @'
[pscustomobject]@{
    ReinforceResult = 'Total'
    Weighted = $weighted
    Distress = $distressValues
}
'@
foreach ($marker in @($inputMarker, $rowMarker, $totalMarker)) {
    if ([regex]::Matches($source, [regex]::Escape($marker)).Count -ne 1) { throw "Model marker not found exactly once: $marker" }
}
$newline = [Environment]::NewLine
$source = $source.Replace($inputMarker, '. $inputOverrides' + $newline + $inputMarker)
$source = $source.Replace($rowMarker, $typedRow + $newline + $rowMarker)
$source = $source.Replace($totalMarker, $typedTotal + $newline + $totalMarker)
$model = [scriptblock]::Create($source)

function Invoke-Model {
    param([scriptblock]$InputOverrides, [switch]$FullOutput)
    $output = & $model
    if ($FullOutput) { $output; return }
    $output | Where-Object { $null -ne $_.PSObject.Properties['ReinforceResult'] }
}

$noChanges = {}
$finalChanges = {
    # N4. Annual paid-equivalent DaaS miles per active truck, in thousands.
    Set-Tail $scenarios.A DriverMiles $paidMilesA
    Set-Tail $scenarios.B DriverMiles $paidMilesB
}
$baseline = @(Invoke-Model $noChanges)
if ($baseline[-1].Weighted -ne [decimal]'1.4320934230062878431215863358') { throw "Stage 03 baseline mismatch: $($baseline[-1].Weighted)" }
if ($Mode -eq 'Baseline') { Invoke-Model $noChanges -FullOutput; return }
if ($Mode -eq 'Final') { Invoke-Model $finalChanges -FullOutput; return }
if ($Mode -eq 'Delta') {
    $new = @(Invoke-Model $finalChanges)
    foreach ($id in 0..1) {
        $before = $baseline[$id]
        $after = $new[$id]
        for ($i = 0; $i -lt 10; $i++) {
            $result = [ordered]@{ Id = $before.ReinforceResult; Period = $i + 1 }
            foreach ($key in @('DriverMiles','DaaS','Sales','Growth','GrossProfit','EBIT','Margin','Tax','NetIncome','DA','WcInvestment','OwnerCF','WcAssets','WcLiabilities','WC','Tech','Assets','Liabilities','Equity','NOL','Credits','NOLUsed','CreditUsed','Contribution','Distribution')) {
                if ($null -ne $before.Rows[$i].$key) {
                    $result[$key] = $after.Rows[$i].$key - $before.Rows[$i].$key
                }
            }
            $result['CostOfSales'] = $result['Sales'] - $result['GrossProfit']
            $result['CashDirectCost'] = $result['CostOfSales'] - $result['DA']
            $result['PV'] = $after.Base.FlowPVs[$i] - $before.Base.FlowPVs[$i]
            $result['PerTruckMilesK'] = $after.Scenario.DriverMiles[$i]
            [pscustomobject]$result
        }
    }
    return
}

$results = foreach ($test in $tests.Keys) {
    $endpoints = $tests[$test]
    $low = @(Invoke-Model $endpoints[0].Change)
    $high = @(Invoke-Model $endpoints[1].Change)
    [pscustomobject][ordered]@{
        Assumption = $test
        LowerEndpoint = $endpoints[0].Label
        UpperEndpoint = $endpoints[1].Label
        WeightedAtLower = $low[-1].Weighted
        WeightedAtUpper = $high[-1].Weighted
        Swing = [math]::Abs([decimal]($high[-1].Weighted - $low[-1].Weighted))
    }
}
$results | Sort-Object -Property Swing -Descending | ConvertTo-Csv -NoTypeInformation
