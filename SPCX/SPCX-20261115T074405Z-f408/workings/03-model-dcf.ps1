$ErrorActionPreference = 'Stop'

# SPCX model stage. All money is USD billions except per-share amounts and driver units.
# Inputs: valuation-date constants and scenario paths. Calculations use [decimal].
[decimal]$Treasury10Y = 0.0515
[decimal]$ImpliedERP = 0.0441
[decimal]$R = $Treasury10Y + $ImpliedERP
[decimal]$G = (([decimal]1.02 * [decimal]1.02) - [decimal]1)
[decimal]$Shares = 14.114063709
[decimal]$ExcessAssets = 62.378
[decimal]$OpeningDebt = 38.844
[decimal]$OpeningInvestedCapital = 153.621
[decimal]$L = $OpeningDebt / $OpeningInvestedCapital
[decimal]$DebtRate = 0.063
[decimal]$TaxRate = 0.21

# Opening operating balance sheet, derived from the September 30, 2026 filing.
[decimal]$OpeningOperatingCash = 30.000
[decimal]$OpeningNWC = -18.533 # includes $0.555bn current restricted cash supporting operating letters of credit
[decimal]$OpeningProductiveAssets = 96.877 # PP&E/finance ROU plus finite-lived intangibles
[decimal]$OpeningGoodwill = 48.423
[decimal]$OpeningOtherNetOperatingAssets = -3.146 # includes $1.538bn long-term restricted cash

# Known-calculation test required by policy: 1.10 squared must equal 1.21.
[decimal]$KnownFactor = [decimal]1
1..2 | ForEach-Object { $KnownFactor = $KnownFactor * ([decimal]1 + [decimal]0.10) }
if ($KnownFactor -ne [decimal]1.21) { throw "Decimal arithmetic test failed: $KnownFactor" }

function D([string]$x) { return [decimal]$x }

function New-Outcome {
    param(
        [string]$Id,
        [string]$Name,
        [decimal[]]$SpaceRevenue,
        [decimal[]]$ConnectivityRevenue,
        [decimal[]]$SIRevenue,
        [decimal[]]$SpaceMargin,
        [decimal[]]$ConnectivityMargin,
        [decimal[]]$SIMargin,
        [decimal[]]$DA,
        [decimal[]]$Capex,
        [decimal[]]$WCInvestment,
        [decimal[]]$OtherReinvestment,
        [decimal[]]$SbcPct,
        [decimal[]]$CustomerLaunches,
        [decimal[]]$RevenuePerLaunchMillion,
        [decimal[]]$AverageConsumerLinesMillion,
        [decimal[]]$ConsumerArpuMonthly,
        [decimal[]]$ExternalComputeGW,
        [decimal[]]$ComputeRevenuePerWatt,
        [decimal[]]$OrbitalComputeRevenue,
        [decimal[]]$GoodwillImpairment = @((D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')),
        [decimal[]]$ProductiveAssetImpairment = @((D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))
    )
    return [ordered]@{
        Id=$Id; Name=$Name; SpaceRevenue=$SpaceRevenue; ConnectivityRevenue=$ConnectivityRevenue; SIRevenue=$SIRevenue
        SpaceMargin=$SpaceMargin; ConnectivityMargin=$ConnectivityMargin; SIMargin=$SIMargin
        DA=$DA; Capex=$Capex; WCInvestment=$WCInvestment; OtherReinvestment=$OtherReinvestment; SbcPct=$SbcPct
        CustomerLaunches=$CustomerLaunches; RevenuePerLaunchMillion=$RevenuePerLaunchMillion
        AverageConsumerLinesMillion=$AverageConsumerLinesMillion; ConsumerArpuMonthly=$ConsumerArpuMonthly
        ExternalComputeGW=$ExternalComputeGW; ComputeRevenuePerWatt=$ComputeRevenuePerWatt; OrbitalComputeRevenue=$OrbitalComputeRevenue
        GoodwillImpairment=$GoodwillImpairment; ProductiveAssetImpairment=$ProductiveAssetImpairment
    }
}

$Z10 = @((D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))

$O1 = New-Outcome -Id 'O1' -Name 'Integrated flywheel' `
    -SpaceRevenue @((D '6'),(D '7'),(D '9'),(D '11'),(D '13'),(D '15'),(D '17'),(D '18'),(D '19'),(D '20')) `
    -ConnectivityRevenue @((D '30'),(D '40'),(D '55'),(D '75'),(D '100'),(D '125'),(D '150'),(D '170'),(D '185'),(D '200')) `
    -SIRevenue @((D '124'),(D '153'),(D '176'),(D '194'),(D '207'),(D '215'),(D '223'),(D '227'),(D '228'),(D '230')) `
    -SpaceMargin @((D '-0.20'),(D '-0.10'),(D '0'),(D '0.05'),(D '0.10'),(D '0.14'),(D '0.17'),(D '0.19'),(D '0.21'),(D '0.23')) `
    -ConnectivityMargin @((D '0.40'),(D '0.42'),(D '0.44'),(D '0.45'),(D '0.45'),(D '0.44'),(D '0.43'),(D '0.42'),(D '0.41'),(D '0.40')) `
    -SIMargin @((D '0.15'),(D '0.20'),(D '0.24'),(D '0.27'),(D '0.29'),(D '0.30'),(D '0.31'),(D '0.31'),(D '0.30'),(D '0.30')) `
    -DA @((D '30'),(D '45'),(D '55'),(D '62'),(D '68'),(D '72'),(D '74'),(D '74'),(D '73'),(D '72')) `
    -Capex @((D '110'),(D '125'),(D '120'),(D '115'),(D '110'),(D '105'),(D '100'),(D '98'),(D '98'),(D '99')) `
    -WCInvestment @((D '5'),(D '4'),(D '4'),(D '4'),(D '4'),(D '4'),(D '4'),(D '4'),(D '4'),(D '4.5')) `
    -OtherReinvestment @((D '5'),(D '6'),(D '7'),(D '7'),(D '8'),(D '8'),(D '8'),(D '9'),(D '9'),(D '9')) `
    -SbcPct @((D '.12'),(D '.09'),(D '.07'),(D '.06'),(D '.05'),(D '.04'),(D '.035'),(D '.03'),(D '.03'),(D '.03')) `
    -CustomerLaunches @((D '50'),(D '55'),(D '62'),(D '70'),(D '78'),(D '86'),(D '94'),(D '100'),(D '105'),(D '110')) `
    -RevenuePerLaunchMillion @((D '85'),(D '88'),(D '92'),(D '96'),(D '100'),(D '105'),(D '110'),(D '115'),(D '120'),(D '125')) `
    -AverageConsumerLinesMillion @((D '16'),(D '20'),(D '25'),(D '31'),(D '38'),(D '46'),(D '53'),(D '58'),(D '62'),(D '65')) `
    -ConsumerArpuMonthly @((D '68'),(D '66'),(D '64'),(D '62'),(D '61'),(D '60'),(D '60'),(D '60'),(D '60'),(D '60')) `
    -ExternalComputeGW @((D '2.2'),(D '3.0'),(D '4.0'),(D '5.0'),(D '6.0'),(D '6.8'),(D '7.3'),(D '7.6'),(D '7.8'),(D '8.0')) `
    -ComputeRevenuePerWatt @((D '45'),(D '40'),(D '34'),(D '30'),(D '27'),(D '25'),(D '24'),(D '23'),(D '22.5'),(D '22')) `
    -OrbitalComputeRevenue @((D '0'),(D '0'),(D '0'),(D '3'),(D '8'),(D '15'),(D '25'),(D '35'),(D '43'),(D '50'))

$O2 = New-Outcome -Id 'O2' -Name 'Terrestrial platform' `
    -SpaceRevenue @((D '6'),(D '7'),(D '8'),(D '9'),(D '10'),(D '10.5'),(D '11'),(D '11.2'),(D '11.5'),(D '12')) `
    -ConnectivityRevenue @((D '28'),(D '36'),(D '47'),(D '58'),(D '68'),(D '77'),(D '85'),(D '90'),(D '95'),(D '100')) `
    -SIRevenue @((D '116'),(D '137'),(D '155'),(D '168'),(D '177'),(D '180.5'),(D '182'),(D '181.8'),(D '182'),(D '188')) `
    -SpaceMargin @((D '-0.20'),(D '-0.10'),(D '0'),(D '0.03'),(D '0.06'),(D '0.08'),(D '0.09'),(D '0.10'),(D '0.10'),(D '0.10')) `
    -ConnectivityMargin @((D '0.40'),(D '0.41'),(D '0.41'),(D '0.40'),(D '0.39'),(D '0.38'),(D '0.37'),(D '0.36'),(D '0.35'),(D '0.35')) `
    -SIMargin @((D '0.12'),(D '0.15'),(D '0.17'),(D '0.18'),(D '0.19'),(D '0.19'),(D '0.19'),(D '0.18'),(D '0.18'),(D '0.18')) `
    -DA @((D '30'),(D '44'),(D '54'),(D '60'),(D '64'),(D '65'),(D '64'),(D '62'),(D '61'),(D '60')) `
    -Capex @((D '110'),(D '120'),(D '110'),(D '95'),(D '85'),(D '80'),(D '75'),(D '72'),(D '72'),(D '78')) `
    -WCInvestment @((D '4'),(D '3'),(D '3'),(D '3'),(D '3'),(D '3'),(D '3'),(D '3'),(D '3'),(D '3')) `
    -OtherReinvestment @((D '4'),(D '4'),(D '4'),(D '4'),(D '3.5'),(D '3.5'),(D '3'),(D '3'),(D '3'),(D '3')) `
    -SbcPct @((D '.12'),(D '.09'),(D '.07'),(D '.06'),(D '.05'),(D '.045'),(D '.04'),(D '.04'),(D '.04'),(D '.04')) `
    -CustomerLaunches @((D '50'),(D '54'),(D '58'),(D '62'),(D '66'),(D '70'),(D '73'),(D '75'),(D '77'),(D '80')) `
    -RevenuePerLaunchMillion @((D '85'),(D '88'),(D '90'),(D '92'),(D '95'),(D '97'),(D '100'),(D '102'),(D '105'),(D '108')) `
    -AverageConsumerLinesMillion @((D '16'),(D '20'),(D '24'),(D '28'),(D '31'),(D '34'),(D '36'),(D '38'),(D '39'),(D '40')) `
    -ConsumerArpuMonthly @((D '68'),(D '65'),(D '62'),(D '60'),(D '58'),(D '57'),(D '56'),(D '55'),(D '55'),(D '55')) `
    -ExternalComputeGW @((D '2.2'),(D '3.2'),(D '4.4'),(D '5.5'),(D '6.5'),(D '7.2'),(D '7.6'),(D '7.8'),(D '7.9'),(D '8')) `
    -ComputeRevenuePerWatt @((D '45'),(D '38'),(D '31'),(D '26'),(D '23'),(D '21.5'),(D '20.5'),(D '20'),(D '20'),(D '20')) `
    -OrbitalComputeRevenue $Z10

$O3 = New-Outcome -Id 'O3' -Name 'Connectivity refuge' `
    -SpaceRevenue @((D '6'),(D '6.5'),(D '7'),(D '7.5'),(D '8'),(D '8.8'),(D '9.5'),(D '10.2'),(D '11.3'),(D '12')) `
    -ConnectivityRevenue @((D '28'),(D '35'),(D '43'),(D '52'),(D '62'),(D '72'),(D '80'),(D '87'),(D '94'),(D '100')) `
    -SIRevenue @((D '91'),(D '68.5'),(D '50'),(D '37.5'),(D '30'),(D '28'),(D '30'),(D '34'),(D '38'),(D '38')) `
    -SpaceMargin @((D '-0.20'),(D '-0.10'),(D '0'),(D '0.03'),(D '0.05'),(D '0.07'),(D '0.08'),(D '0.09'),(D '0.10'),(D '0.10')) `
    -ConnectivityMargin @((D '0.40'),(D '0.41'),(D '0.42'),(D '0.42'),(D '0.41'),(D '0.40'),(D '0.39'),(D '0.38'),(D '0.37'),(D '0.36')) `
    -SIMargin @((D '0.05'),(D '-0.05'),(D '-0.08'),(D '-0.05'),(D '0'),(D '0.03'),(D '0.05'),(D '0.06'),(D '0.07'),(D '0.08')) `
    -DA @((D '25'),(D '32'),(D '32'),(D '28'),(D '24'),(D '22'),(D '20'),(D '19'),(D '19'),(D '19.5')) `
    -Capex @((D '65'),(D '45'),(D '28'),(D '20'),(D '15'),(D '14'),(D '15'),(D '16'),(D '17'),(D '25.5')) `
    -WCInvestment @((D '3'),(D '-2'),(D '-2'),(D '-1'),(D '0'),(D '1'),(D '1'),(D '1'),(D '1.3'),(D '1.5')) `
    -OtherReinvestment @((D '3'),(D '2'),(D '1'),(D '1'),(D '.5'),(D '.5'),(D '.6'),(D '.65'),(D '.7'),(D '.75')) `
    -SbcPct @((D '.12'),(D '.09'),(D '.07'),(D '.06'),(D '.05'),(D '.04'),(D '.035'),(D '.03'),(D '.03'),(D '.03')) `
    -CustomerLaunches @((D '50'),(D '52'),(D '55'),(D '58'),(D '61'),(D '64'),(D '67'),(D '70'),(D '73'),(D '76')) `
    -RevenuePerLaunchMillion @((D '85'),(D '86'),(D '88'),(D '90'),(D '92'),(D '94'),(D '96'),(D '98'),(D '100'),(D '102')) `
    -AverageConsumerLinesMillion @((D '16'),(D '20'),(D '24'),(D '28'),(D '32'),(D '35'),(D '38'),(D '41'),(D '43'),(D '45')) `
    -ConsumerArpuMonthly @((D '68'),(D '65'),(D '62'),(D '60'),(D '58'),(D '57'),(D '56'),(D '55'),(D '55'),(D '55')) `
    -ExternalComputeGW @((D '2.2'),(D '1.8'),(D '1.4'),(D '1.1'),(D '1.0'),(D '1.0'),(D '1.1'),(D '1.2'),(D '1.4'),(D '1.5')) `
    -ComputeRevenuePerWatt @((D '35'),(D '30'),(D '25'),(D '22'),(D '20'),(D '19'),(D '18'),(D '18'),(D '18'),(D '18')) `
    -OrbitalComputeRevenue $Z10

$O5 = New-Outcome -Id 'O5' -Name 'Capital impairment' `
    -SpaceRevenue @((D '6'),(D '6'),(D '5.5'),(D '5.5'),(D '5.7'),(D '6'),(D '6.4'),(D '6.9'),(D '7.4'),(D '8')) `
    -ConnectivityRevenue @((D '28'),(D '34'),(D '37'),(D '40'),(D '43'),(D '46'),(D '49'),(D '51'),(D '53'),(D '55')) `
    -SIRevenue @((D '71'),(D '50'),(D '32.5'),(D '24.5'),(D '22.3'),(D '22'),(D '22.6'),(D '23.1'),(D '24.6'),(D '27')) `
    -SpaceMargin @((D '-0.20'),(D '-0.25'),(D '-0.20'),(D '-0.15'),(D '-0.12'),(D '-0.10'),(D '-0.10'),(D '-0.10'),(D '-0.10'),(D '-0.10')) `
    -ConnectivityMargin @((D '0.40'),(D '0.38'),(D '0.35'),(D '0.32'),(D '0.30'),(D '0.28'),(D '0.26'),(D '0.24'),(D '0.22'),(D '0.20')) `
    -SIMargin @((D '-0.25'),(D '-0.45'),(D '-0.50'),(D '-0.45'),(D '-0.40'),(D '-0.35'),(D '-0.30'),(D '-0.25'),(D '-0.22'),(D '-0.20')) `
    -DA @((D '25'),(D '35'),(D '34'),(D '30'),(D '26'),(D '23'),(D '21'),(D '19'),(D '18'),(D '18')) `
    -Capex @((D '55'),(D '30'),(D '20'),(D '14'),(D '14'),(D '14.5'),(D '15'),(D '16'),(D '17'),(D '20')) `
    -WCInvestment @((D '2'),(D '-3'),(D '-2'),(D '-1'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
    -OtherReinvestment @((D '3'),(D '2'),(D '1'),(D '.5'),(D '.4'),(D '.4'),(D '.4'),(D '.4'),(D '.4'),(D '.45')) `
    -SbcPct @((D '.12'),(D '.10'),(D '.08'),(D '.07'),(D '.06'),(D '.055'),(D '.05'),(D '.05'),(D '.05'),(D '.05')) `
    -CustomerLaunches @((D '50'),(D '48'),(D '46'),(D '45'),(D '45'),(D '46'),(D '48'),(D '50'),(D '52'),(D '54')) `
    -RevenuePerLaunchMillion @((D '85'),(D '84'),(D '82'),(D '82'),(D '83'),(D '84'),(D '85'),(D '86'),(D '88'),(D '90')) `
    -AverageConsumerLinesMillion @((D '16'),(D '19'),(D '21'),(D '23'),(D '25'),(D '26'),(D '27'),(D '28'),(D '29'),(D '30')) `
    -ConsumerArpuMonthly @((D '68'),(D '64'),(D '60'),(D '57'),(D '55'),(D '53'),(D '52'),(D '51'),(D '50'),(D '50')) `
    -ExternalComputeGW @((D '2.0'),(D '1.5'),(D '1.0'),(D '.7'),(D '.6'),(D '.6'),(D '.65'),(D '.7'),(D '.75'),(D '.8')) `
    -ComputeRevenuePerWatt @((D '30'),(D '25'),(D '20'),(D '18'),(D '17'),(D '17'),(D '17'),(D '17'),(D '18'),(D '18')) `
    -OrbitalComputeRevenue $Z10 `
    -GoodwillImpairment @((D '0'),(D '30'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0')) `
    -ProductiveAssetImpairment @((D '0'),(D '20'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'),(D '0'))

function Calculate-Outcome([hashtable]$O) {
    $rows = @()
    [decimal]$debt = $OpeningDebt
    [decimal]$debtZeroBorrow = $OpeningDebt
    [decimal]$nwc = $OpeningNWC
    [decimal]$productive = $OpeningProductiveAssets
    [decimal]$goodwill = $OpeningGoodwill
    [decimal]$otherNet = $OpeningOtherNetOperatingAssets
    [decimal]$discountFactor = 1
    [decimal]$pv = 0
    [decimal]$pvZeroBorrow = 0
    for ($i=0; $i -lt 10; $i++) {
        [decimal]$space = $O.SpaceRevenue[$i]
        [decimal]$conn = $O.ConnectivityRevenue[$i]
        [decimal]$si = $O.SIRevenue[$i]
        [decimal]$revenue = $space + $conn + $si
        [decimal]$ebit = ($space * $O.SpaceMargin[$i]) + ($conn * $O.ConnectivityMargin[$i]) + ($si * $O.SIMargin[$i])
        [decimal]$interest = $debt * $DebtRate
        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = if ($pretax -gt 0) { $pretax * $TaxRate } else { 0 }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$netInvestment = $O.Capex[$i] - $O.DA[$i] + $O.WCInvestment[$i] + $O.OtherReinvestment[$i]
        [decimal]$netBorrowing = $L * $netInvestment
        [decimal]$ownerCash = $netIncome + $O.DA[$i] - $O.Capex[$i] - $O.WCInvestment[$i] - $O.OtherReinvestment[$i] + $netBorrowing

        [decimal]$interestZeroBorrow = $debtZeroBorrow * $DebtRate
        [decimal]$pretaxZeroBorrow = $ebit - $interestZeroBorrow
        [decimal]$taxZeroBorrow = if ($pretaxZeroBorrow -gt 0) { $pretaxZeroBorrow * $TaxRate } else { 0 }
        [decimal]$netIncomeZeroBorrow = $pretaxZeroBorrow - $taxZeroBorrow
        [decimal]$ownerCashZeroBorrow = $netIncomeZeroBorrow + $O.DA[$i] - $O.Capex[$i] - $O.WCInvestment[$i] - $O.OtherReinvestment[$i]

        $nwc += $O.WCInvestment[$i]
        $productive += $O.Capex[$i] - $O.DA[$i] - $O.ProductiveAssetImpairment[$i]
        $goodwill -= $O.GoodwillImpairment[$i]
        $otherNet += $O.OtherReinvestment[$i]
        [decimal]$investedCapital = $OpeningOperatingCash + $nwc + $productive + $goodwill + $otherNet
        $debt += $netBorrowing

        $discountFactor *= ([decimal]1 + $R)
        [decimal]$pvOwnerCash = $ownerCash / $discountFactor
        [decimal]$pvOwnerCashZeroBorrow = $ownerCashZeroBorrow / $discountFactor
        $pv += $pvOwnerCash
        $pvZeroBorrow += $pvOwnerCashZeroBorrow

        [decimal]$consumerRevenue = $O.AverageConsumerLinesMillion[$i] * $O.ConsumerArpuMonthly[$i] * [decimal]12 / [decimal]1000
        [decimal]$connectivityOther = $conn - $consumerRevenue
        [decimal]$launchRevenue = $O.CustomerLaunches[$i] * $O.RevenuePerLaunchMillion[$i] / [decimal]1000
        [decimal]$spaceDevelopment = $space - $launchRevenue
        [decimal]$computeInfrastructure = $O.ExternalComputeGW[$i] * $O.ComputeRevenuePerWatt[$i]
        [decimal]$siSoftware = $si - $computeInfrastructure - $O.OrbitalComputeRevenue[$i]

        $rows += [pscustomobject]@{
            Period=$i+1; EndDate=(Get-Date '2026-11-15').AddYears($i+1).ToString('yyyy-MM-dd')
            Space=$space; Connectivity=$conn; SI=$si; Revenue=$revenue; EBIT=$ebit; EBITMargin=$ebit/$revenue
            Interest=$interest; Pretax=$pretax; Tax=$tax; NetIncome=$netIncome; DA=$O.DA[$i]; Capex=$O.Capex[$i]
            WC=$O.WCInvestment[$i]; Other=$O.OtherReinvestment[$i]; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing
            OwnerCash=$ownerCash; OwnerCashZeroBorrow=$ownerCashZeroBorrow; DiscountFactor=$discountFactor; PVOwnerCash=$pvOwnerCash
            OperatingCash=$OpeningOperatingCash; NWC=$nwc; ProductiveAssets=$productive; Goodwill=$goodwill; OtherNetOperatingAssets=$otherNet
            InvestedCapital=$investedCapital; Debt=$debt; EquityFunding=$investedCapital-$debt; SBC=$revenue*$O.SbcPct[$i]
            Launches=$O.CustomerLaunches[$i]; RevenuePerLaunch=$O.RevenuePerLaunchMillion[$i]; LaunchRevenue=$launchRevenue; SpaceDevelopment=$spaceDevelopment
            ConsumerLines=$O.AverageConsumerLinesMillion[$i]; ConsumerARPU=$O.ConsumerArpuMonthly[$i]; ConsumerRevenue=$consumerRevenue; ConnectivityOther=$connectivityOther
            ExternalGW=$O.ExternalComputeGW[$i]; ComputeRevenuePerWatt=$O.ComputeRevenuePerWatt[$i]; ComputeInfrastructure=$computeInfrastructure
            OrbitalCompute=$O.OrbitalComputeRevenue[$i]; SISoftware=$siSoftware
        }
    }

    $last = $rows[9]
    [decimal]$revenue11 = $last.Revenue * ([decimal]1 + $G)
    [decimal]$ebitMargin10 = $last.EBIT / $last.Revenue
    [decimal]$daPct10 = $last.DA / $last.Revenue
    [decimal]$capexPct10 = $last.Capex / $last.Revenue
    [decimal]$wcPct10 = $last.WC / $last.Revenue
    [decimal]$otherPct10 = $last.Other / $last.Revenue
    [decimal]$ebit11 = $revenue11 * $ebitMargin10
    [decimal]$da11 = $revenue11 * $daPct10
    [decimal]$capex11 = $revenue11 * $capexPct10
    [decimal]$wc11 = $revenue11 * $wcPct10
    [decimal]$other11 = $revenue11 * $otherPct10
    [decimal]$interest11 = $last.Debt * $DebtRate
    [decimal]$pretax11 = $ebit11 - $interest11
    [decimal]$tax11 = if ($pretax11 -gt 0) { $pretax11 * $TaxRate } else { 0 }
    [decimal]$netIncome11 = $pretax11 - $tax11
    [decimal]$netInvestment11 = $capex11 - $da11 + $wc11 + $other11
    [decimal]$netBorrowing11 = $L * $netInvestment11
    [decimal]$ownerCash11 = $netIncome11 + $da11 - $capex11 - $wc11 - $other11 + $netBorrowing11
    [decimal]$terminalValue = $ownerCash11 / ($R - $G)
    [decimal]$pvTerminal = $terminalValue / $last.DiscountFactor
    [decimal]$equityValueUnfloored = $pv + $pvTerminal + $ExcessAssets
    [decimal]$equityValue = if ($equityValueUnfloored -gt 0) { $equityValueUnfloored } else { 0 }
    [decimal]$perShare = $equityValue / $Shares

    # Zero-new-borrowing terminal: existing debt is sustainably refinanced at its opening principal.
    [decimal]$interest11ZeroBorrow = $OpeningDebt * $DebtRate
    [decimal]$pretax11ZeroBorrow = $ebit11 - $interest11ZeroBorrow
    [decimal]$tax11ZeroBorrow = if ($pretax11ZeroBorrow -gt 0) { $pretax11ZeroBorrow * $TaxRate } else { 0 }
    [decimal]$ni11ZeroBorrow = $pretax11ZeroBorrow - $tax11ZeroBorrow
    [decimal]$ownerCash11ZeroBorrow = $ni11ZeroBorrow + $da11 - $capex11 - $wc11 - $other11
    [decimal]$tvZeroBorrow = $ownerCash11ZeroBorrow / ($R - $G)
    [decimal]$equityValueZeroBorrow = $pvZeroBorrow + ($tvZeroBorrow / $last.DiscountFactor) + $ExcessAssets
    if ($equityValueZeroBorrow -lt 0) { $equityValueZeroBorrow = 0 }
    [decimal]$perShareZeroBorrow = $equityValueZeroBorrow / $Shares

    # Rate sensitivity uses unchanged cash flows and terminal growth.
    $rateSensitivity = [ordered]@{}
    foreach ($rate in @( ($R-[decimal]0.01), $R, ($R+[decimal]0.01) )) {
        [decimal]$df = 1
        [decimal]$pvcf = 0
        foreach ($row in $rows) { $df *= ([decimal]1+$rate); $pvcf += $row.OwnerCash/$df }
        [decimal]$tv = $ownerCash11 / ($rate-$G)
        [decimal]$ev = $pvcf + $tv/$df + $ExcessAssets
        if ($ev -lt 0) { $ev = 0 }
        $rateSensitivity[$rate.ToString('0.0000')] = $ev/$Shares
    }

    # Pre-fade sensitivity: period-10 revenue with period-5 operating/reinvestment ratios.
    $pre = $rows[4]
    [decimal]$preEbitPct = $pre.EBIT/$pre.Revenue
    [decimal]$preDaPct = $pre.DA/$pre.Revenue
    [decimal]$preCapexPct = $pre.Capex/$pre.Revenue
    [decimal]$preWcPct = $pre.WC/$pre.Revenue
    [decimal]$preOtherPct = $pre.Other/$pre.Revenue
    [decimal]$preEbit11 = $revenue11*$preEbitPct
    [decimal]$preDa11 = $revenue11*$preDaPct
    [decimal]$preCapex11 = $revenue11*$preCapexPct
    [decimal]$preWc11 = $revenue11*$preWcPct
    [decimal]$preOther11 = $revenue11*$preOtherPct
    [decimal]$prePretax11 = $preEbit11-$interest11
    [decimal]$preTax11 = if ($prePretax11 -gt 0) { $prePretax11*$TaxRate } else { 0 }
    [decimal]$preNI11 = $prePretax11-$preTax11
    [decimal]$preNetInv11 = $preCapex11-$preDa11+$preWc11+$preOther11
    [decimal]$preNB11 = $L*$preNetInv11
    [decimal]$preOCF11 = $preNI11+$preDa11-$preCapex11-$preWc11-$preOther11+$preNB11
    [decimal]$preFadeEquity = $pv + ($preOCF11/($R-$G))/$last.DiscountFactor + $ExcessAssets
    if ($preFadeEquity -lt 0) { $preFadeEquity = 0 }

    [decimal]$nopat11 = $ebit11*([decimal]1-$TaxRate)
    [decimal]$reinvestmentRate = if ($nopat11 -ne 0) { $netInvestment11/$nopat11 } else { 0 }
    [decimal]$newCapitalReturn = if ($reinvestmentRate -ne 0) { $G/$reinvestmentRate } else { 0 }
    [decimal]$ic11 = $last.InvestedCapital+$netInvestment11
    [decimal]$balanceSheetROIC = $nopat11/(($last.InvestedCapital+$ic11)/[decimal]2)

    return [ordered]@{
        Outcome=$O; Rows=$rows; PVExplicit=$pv; Revenue11=$revenue11; EBIT11=$ebit11; DA11=$da11; Capex11=$capex11
        WC11=$wc11; Other11=$other11; NetInvestment11=$netInvestment11; NetBorrowing11=$netBorrowing11; NetIncome11=$netIncome11
        OwnerCash11=$ownerCash11; TerminalValue=$terminalValue; PVTerminal=$pvTerminal; EquityValueUnfloored=$equityValueUnfloored
        EquityValue=$equityValue; PerShare=$perShare; PerShareZeroBorrow=$perShareZeroBorrow; RateSensitivity=$rateSensitivity
        PreFadePerShare=$preFadeEquity/$Shares; NOPAT11=$nopat11; ReinvestmentRate=$reinvestmentRate
        NewCapitalReturn=$newCapitalReturn; BalanceSheetROIC=$balanceSheetROIC
    }
}

$Results = @()
foreach ($o in @($O1,$O2,$O3,$O5)) { $Results += Calculate-Outcome $o }

# O4 current-SPCX-holder attributable schedule is O2. A fair-intrinsic-value exchange and zero synergy
# makes Tesla value exactly offset shares issued to Tesla holders; this avoids inventing an exchange ratio.
$O2Result = $Results | Where-Object { $_.Outcome.Id -eq 'O2' }
$TeslaRevenue = @((D '0'),(D '120'),(D '130'),(D '140'),(D '150'),(D '160'),(D '170'),(D '180'),(D '190'),(D '200'))
$TeslaOwnerMargin = @((D '0'),(D '.04'),(D '.045'),(D '.05'),(D '.055'),(D '.06'),(D '.065'),(D '.07'),(D '.075'),(D '.08'))

# O6 pre-reorganization mechanism. Common receives no distribution before the event and zero recovery.
$O6Revenue = @((D '105'),(D '80'))
$O6EBIT = @((D '-9.15'),(D '-12.225'))
$O6DA = @((D '25'),(D '34'))
$O6Capex = @((D '100'),(D '40'))
$O6WC = @((D '2'),(D '-3'))
$O6Other = @((D '3'),(D '1'))
[decimal]$o6Debt=$OpeningDebt
[decimal]$o6Pv=0
[decimal]$o6Df=1
$O6Rows=@()
for($i=0;$i -lt 2;$i++){
    [decimal]$interest=$o6Debt*$DebtRate
    [decimal]$pretax=$O6EBIT[$i]-$interest
    [decimal]$tax=if($pretax -gt 0){$pretax*$TaxRate}else{0}
    [decimal]$ni=$pretax-$tax
    [decimal]$netInv=$O6Capex[$i]-$O6DA[$i]+$O6WC[$i]+$O6Other[$i]
    [decimal]$nb=$L*$netInv
    [decimal]$ocf=$ni+$O6DA[$i]-$O6Capex[$i]-$O6WC[$i]-$O6Other[$i]+$nb
    $o6Debt+=$nb
    $o6Df*=([decimal]1+$R)
    $o6Pv+=$ocf/$o6Df
    $O6Rows += [pscustomobject]@{Period=$i+1;EndDate=(Get-Date '2026-11-15').AddYears($i+1).ToString('yyyy-MM-dd');Revenue=$O6Revenue[$i];EBIT=$O6EBIT[$i];Interest=$interest;Tax=$tax;NetIncome=$ni;DA=$O6DA[$i];Capex=$O6Capex[$i];WC=$O6WC[$i];Other=$O6Other[$i];NetBorrowing=$nb;OwnerCash=$ocf;Debt=$o6Debt}
}
[decimal]$O6Recovery=0
[decimal]$O6Unfloored=$ExcessAssets+$o6Pv
[decimal]$O6Equity=if($O6Unfloored -gt 0){$O6Unfloored}else{0}
[decimal]$O6PerShare=$O6Equity/$Shares

# Output compact, reproducible results for the report.
Write-Output ("DECIMAL TEST: 1.10^2 = {0:N2}" -f $KnownFactor)
Write-Output ("CONSTANTS: r={0:P4}; treasury={1:P2}; ERP={2:P2}; g={3:P2}; shares={4:N9}bn; excess={5:N3}; IC={6:N3}; debt={7:N3}; L={8:P4}" -f $R,$Treasury10Y,$ImpliedERP,$G,$Shares,$ExcessAssets,$OpeningInvestedCapital,$OpeningDebt,$L)
foreach($res in $Results){
    Write-Output ""
    Write-Output ("RESULT {0} {1}: explicitPV={2:N3}; terminalPV={3:N3}; equity={4:N3}; perShare={5:N2}; zeroBorrow={6:N2}; preFade={7:N2}; reinvestRate={8:P2}; newCapitalReturn={9:P2}; BSROIC={10:P2}" -f $res.Outcome.Id,$res.Outcome.Name,$res.PVExplicit,$res.PVTerminal,$res.EquityValue,$res.PerShare,$res.PerShareZeroBorrow,$res.PreFadePerShare,$res.ReinvestmentRate,$res.NewCapitalReturn,$res.BalanceSheetROIC)
    Write-Output ("RATE SENS: 8.56%={0:N2}; 9.56%={1:N2}; 10.56%={2:N2}" -f $res.RateSensitivity['0.0856'],$res.RateSensitivity['0.0956'],$res.RateSensitivity['0.1056'])
    Write-Output ("TERMINAL Y11: revenue={0:N3}; EBIT={1:N3}; NI={2:N3}; DA={3:N3}; capex={4:N3}; WC={5:N3}; other={6:N3}; netInv={7:N3}; netBorrow={8:N3}; OCF={9:N3}; NOPAT={10:N3}" -f $res.Revenue11,$res.EBIT11,$res.NetIncome11,$res.DA11,$res.Capex11,$res.WC11,$res.Other11,$res.NetInvestment11,$res.NetBorrowing11,$res.OwnerCash11,$res.NOPAT11)
    $res.Rows | Format-Table Period,EndDate,Space,Connectivity,SI,Revenue,EBIT,Interest,Tax,NetIncome,DA,Capex,WC,Other,NetBorrowing,OwnerCash,InvestedCapital,Debt,EquityFunding -AutoSize | Out-String -Width 360 | Write-Output
    Write-Output "DRIVERS"
    $res.Rows | Format-Table Period,Launches,RevenuePerLaunch,SpaceDevelopment,ConsumerLines,ConsumerARPU,ConnectivityOther,ExternalGW,ComputeRevenuePerWatt,OrbitalCompute,SISoftware,SBC -AutoSize | Out-String -Width 300 | Write-Output
}
Write-Output "O4 COMBINATION PRO FORMA (current-holder attributable value equals O2 under fair-value exchange)"
for($i=0;$i -lt 10;$i++){
    [decimal]$legacy=$O2Result.Rows[$i].Revenue
    [decimal]$tesla=$TeslaRevenue[$i]
    [decimal]$teslaOCF=$tesla*$TeslaOwnerMargin[$i]
    Write-Output ("P{0} {1}: legacy={2:N3}; Tesla={3:N3}; combined={4:N3}; legacy OCF={5:N3}; Tesla OCF={6:N3}" -f ($i+1),$O2Result.Rows[$i].EndDate,$legacy,$tesla,($legacy+$tesla),$O2Result.Rows[$i].OwnerCash,$teslaOCF)
}
Write-Output ("O4 PER SHARE (fair-value exchange, no synergy): {0:N2}; zero borrow={1:N2}" -f $O2Result.PerShare,$O2Result.PerShareZeroBorrow)
Write-Output "O6 FINANCING REORGANIZATION"
$O6Rows | Format-Table Period,EndDate,Revenue,EBIT,Interest,Tax,NetIncome,DA,Capex,WC,Other,NetBorrowing,OwnerCash,Debt -AutoSize | Out-String -Width 280 | Write-Output
Write-Output ("O6: PV pre-event owner funding/receipts={0:N3}; excess={1:N3}; recovery={2:N3}; unfloored={3:N3}; floored equity={4:N3}; perShare={5:N2}" -f $o6Pv,$ExcessAssets,$O6Recovery,$O6Unfloored,$O6Equity,$O6PerShare)

# Probability-weighted scenario value, using current-holder O4 value and floored O6 value.
[decimal]$Weighted = (($Results|Where-Object {$_.Outcome.Id -eq 'O1'}).PerShare*(D '.15')) +
    ($O2Result.PerShare*(D '.38')) +
    (($Results|Where-Object {$_.Outcome.Id -eq 'O3'}).PerShare*(D '.29')) +
    ($O2Result.PerShare*(D '.06')) +
    (($Results|Where-Object {$_.Outcome.Id -eq 'O5'}).PerShare*(D '.10')) +
    ($O6PerShare*(D '.02'))
Write-Output ("WEIGHTED PER SHARE: {0:N2}" -f $Weighted)
