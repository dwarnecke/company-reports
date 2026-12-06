$ErrorActionPreference = 'Stop'

# USD billions, except capacity in GW. Filed inputs and project presentation data.
$fy24 = @{ Debt = [decimal]7.926; FinanceLeases = [decimal]0.092; EquityIncludingPreferred = [decimal]1.308 }
$fy25 = @{ Debt = [decimal]21.373; FinanceLeases = [decimal]0.254; EquityIncludingPreferred = [decimal]3.335; EBIT = [decimal]-0.046 }
$aws = @{ Ebit2023 = [decimal]24.631; Ebit2025 = [decimal]45.606; Ppe2023 = [decimal]72.701; Ppe2025 = [decimal]190.055; Tax = [decimal]0.24 }
$appliedPF1 = @{ LeaseValue = [decimal]10.71; Gw = [decimal]0.4; Years = [decimal]15 }
$appliedDF1 = @{ LeaseValue = [decimal]7.5; Gw = [decimal]0.3; Years = [decimal]15; SiteNoi = [decimal]0.85; CapexPerGw = [decimal]12 }
$iren = @{ Hardware = [decimal]5.8; Contract = [decimal]9.7; Gw = [decimal]0.2; Term = [decimal]5; Prepayment = [decimal]0.20; GPUFinancing = [decimal]3.6 }
if (([decimal]5 / [decimal]2) -ne [decimal]2.5) { throw 'Known division failed.' }

$startCapital = $fy24.Debt + $fy24.FinanceLeases + $fy24.EquityIncludingPreferred
$endCapital = $fy25.Debt + $fy25.FinanceLeases + $fy25.EquityIncludingPreferred
[pscustomobject]@{
    FY24ClosingCapital = $startCapital
    FY25ClosingCapital = $endCapital
    FY25HistoricalROIC = $fy25.EBIT / (($startCapital + $endCapital) / 2)
    AWSIncrementalNOPATOverDeltaPPE = ($aws.Ebit2025 - $aws.Ebit2023) * (1 - $aws.Tax) / ($aws.Ppe2025 - $aws.Ppe2023)
    PF1AverageRentPerGw = $appliedPF1.LeaseValue / $appliedPF1.Gw / $appliedPF1.Years
    DF1OpeningProjectNOIYield = $appliedDF1.LeaseValue / $appliedDF1.Gw / $appliedDF1.Years * $appliedDF1.SiteNoi / $appliedDF1.CapexPerGw
    IRENEquipmentPerGw = $iren.Hardware / $iren.Gw
    IRENContractAveragePerGwYear = $iren.Contract / $iren.Gw / $iren.Term
    IRENHardwareAdvanceRate = $iren.GPUFinancing / $iren.Hardware
    IRENContractPrepay = $iren.Contract * $iren.Prepayment
} | Format-List
