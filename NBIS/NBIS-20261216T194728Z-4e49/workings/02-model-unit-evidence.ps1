$ErrorActionPreference = 'Stop'
# IREN December 2025 10-Q, AIB Sept 2026 deck, Core Scientific Form 8-K exhibit,
# NVIDIA licensing guide and HGX reference architecture, ADOM S-1.
$irenContractBn = [decimal]9.7
$irenGpuBn = [decimal]5.8
$irenMW = [decimal]200
$irenYears = [decimal]5
$aibContractBn = [decimal]1.32
$aibYears = [decimal]12
$aibMW = [decimal]50
$licenseAnnual = [decimal]4500
$licenseFiveYears = [decimal]18000
$gpuDensity = [decimal]520
$channelEligibleAnnual = [decimal]1125
$utilization = [decimal]0.75
$hardwareQuote = [decimal[]](472000,720000)
$gpuPerSystem = [decimal]8
$densityForOEM = [decimal]400

if ([decimal]100 / [decimal]4 -ne [decimal]25) { throw 'Unit conversion check failed.' }
'IREN annual revenue and GPU cost, $m per IT MW: {0:N2}, {1:N2}' -f ($irenContractBn*1000/$irenYears/$irenMW),($irenGpuBn*1000/$irenMW)
'AIB implied annual charge, $m per critical IT MW: {0:N2}' -f ($aibContractBn*1000/$aibYears/$aibMW)
'Core Scientific quoted $m/MW-year: {0:N2} to {1:N2}' -f ([decimal]100 * 1000 * 12 / 1000000),([decimal]115 * 1000 * 12 / 1000000)
'HGX B300 indicative $m/MW at 400 GPUs/MW: {0:N2} to {1:N2}' -f ($hardwareQuote[0]/$gpuPerSystem*$densityForOEM/1000000),($hardwareQuote[1]/$gpuPerSystem*$densityForOEM/1000000)
'NVIDIA license $m/MW-year annual, 5-year, eligible, and usage equivalents: {0:N2}, {1:N2}, {2:N2}, {3:N2}' -f ($licenseAnnual*$gpuDensity/1000000),($licenseFiveYears/5*$gpuDensity/1000000),($channelEligibleAnnual*$gpuDensity/1000000),($gpuDensity*8760*$utilization/1000000)
