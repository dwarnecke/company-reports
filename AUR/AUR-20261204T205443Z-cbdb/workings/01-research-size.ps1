$usCombinationMiles2024 = [decimal]'192520000000'
$annualGrowthFactor = [decimal]'1.013'
$yearsFromMarketBase = 12
$cases = @(
    @{ Id='A'; Period=5; Trucks=24000; Miles=180000; TransportMix='0'; Loaded='0'; TransportRate='0'; DriverRate='0.72' }
    @{ Id='A'; Period=10; Trucks=85000; Miles=195000; TransportMix='0'; Loaded='0'; TransportRate='0'; DriverRate='0.68' }
    @{ Id='B'; Period=5; Trucks=9000; Miles=160000; TransportMix='0'; Loaded='0'; TransportRate='0'; DriverRate='0.54' }
    @{ Id='B'; Period=10; Trucks=42000; Miles=180000; TransportMix='0'; Loaded='0'; TransportRate='0'; DriverRate='0.43' }
    @{ Id='C'; Period=5; Trucks=1250; Miles=110000; TransportMix='0.60'; Loaded='0.84'; TransportRate='2.15'; DriverRate='0.55' }
    @{ Id='C'; Period=10; Trucks=3500; Miles=125000; TransportMix='0.60'; Loaded='0.84'; TransportRate='2.25'; DriverRate='0.53' }
)
$probabilities = @('0.20','0.40','0.20','0.20')
$managementTaasRunRate = [decimal]'80000000'
$managementTaasFleetReference = [decimal]'200'

if (([decimal]'0.1' + [decimal]'0.2') -ne [decimal]'0.3') { throw 'Decimal check failed.' }
$probabilityTotal = [decimal]0
foreach ($probability in $probabilities) { $probabilityTotal += [decimal]$probability }
if ($probabilityTotal -ne 1) { throw 'Probabilities must sum to one.' }
$usCombinationMiles2036 = $usCombinationMiles2024
for ($year = 0; $year -lt $yearsFromMarketBase; $year++) { $usCombinationMiles2036 *= $annualGrowthFactor }
"2036 U.S. combination-truck market, billion miles: " + ($usCombinationMiles2036 / [decimal]'1000000000')
"Total probability: $probabilityTotal"
"Prior management TaaS run-rate illustration, USD per truck: " + ($managementTaasRunRate / $managementTaasFleetReference)
$cases | ForEach-Object {
    $case = $_
    $miles = [decimal]$case.Trucks * [decimal]$case.Miles
    $transportMix = [decimal]$case.TransportMix
    $transportRevenue = $miles * $transportMix * [decimal]$case.Loaded * [decimal]$case.TransportRate
    $driverRevenue = $miles * (1 - $transportMix) * [decimal]$case.DriverRate
    [pscustomobject]@{
        ID = $case.Id
        Period = $case.Period
        TruckMilesMillions = $miles / [decimal]'1000000'
        RevenueUsdMillions = ($transportRevenue + $driverRevenue) / [decimal]'1000000'
        ShareOfPeriodTenMarketPercent = if ($case.Period -eq 10) { 100 * $miles / $usCombinationMiles2036 }
    }
} | Format-Table -AutoSize
