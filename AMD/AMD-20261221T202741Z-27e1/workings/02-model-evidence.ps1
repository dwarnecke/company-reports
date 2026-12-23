# Small evidence bridges for the model memo. Run after 02-model-dcf.ps1.
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')
$Q3Revenue = 13.377d
$Revenue26Guide = 52.166d
$NetIncomeTaxInputs = @(@('FY25',4.140d,.884d,-.103d),@('9M26',6.023d,.833d,-.065d))
$HeliosGpuCount = 72
$ReferenceGpuKw = 1.4d
$AnchorMarketedGw = 1d
$ServerModelUnits = .05d
$Hours = 8760
$CloudUtilization = .70d
$CloudPublicHourlyRate = 8.60d
$CashRecoveryHold = 2.20d

$data = Import-Csv (Join-Path $PSScriptRoot '02-model-annual.csv')
$terminal = Import-Csv (Join-Path $PSScriptRoot '02-model-terminal.csv')
$outcomes = Import-Csv (Join-Path $PSScriptRoot '02-model-outcomes.csv')
foreach ($case in $ScenarioInputs) {
    $first = $data | Where-Object {$_.ID -eq $case.ID -and $_.Period -eq '1'}
    $terminalRow = $terminal | Where-Object ID -eq $case.ID
    $outcome = $outcomes | Where-Object ID -eq $case.ID
    $periodOne = [double]$first.Revenue
    $unblended = ($periodOne-17*$SpotDaysFY26/$QuarterLength)/(1-$FY27Q4Fraction*$SpotDaysFY26/$QuarterLength)
    '{0} FY27 underlying {1:N2} and growth {2:P1}; P1 DC mix {3:P1}; P5/P10 shape delta {4:P1}/{5:P1}; terminal PV share {6:P1}' -f $case.ID,$unblended,($unblended/$Revenue26Guide-1),([double]$first.DC/$periodOne),([double]$outcome.Revenue5/$case.Research[0]-1),([double]$outcome.Revenue10/$case.Research[1]-1),([double]$terminalRow.TerminalPV/[double]$terminalRow.Equity)
}
'Q3 annualized revenue {0:N3}; FY26 estimate {1:N3}; FY27 at 80 percent growth {2:N3}' -f ($Q3Revenue*4),$Revenue26Guide,($Revenue26Guide*1.8)
'One GW at reference GPU-only draw implies {0:N3} million GPUs; Oracle announced quantity is {1:N0} 72-GPU rack equivalents' -f ($AnchorMarketedGw/$ReferenceGpuKw),($ServerModelUnits*1000000/$HeliosGpuCount)
'List rent reference at 70 percent utilization is {0:N1} thousand USD per accelerator-year' -f ($CloudPublicHourlyRate*$Hours*$CloudUtilization/1000)
foreach ($taxInput in $NetIncomeTaxInputs) { '{0}: cash/pretax {1:P1}; filed provision/pretax {2:P1}' -f $taxInput[0],($taxInput[2]/$taxInput[1]),($taxInput[3]/$taxInput[1]) }
