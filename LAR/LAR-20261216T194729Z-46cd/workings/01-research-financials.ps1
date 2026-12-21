$ErrorActionPreference = 'Stop'

# Figures in USD millions except share counts, benchmark USD/t and lithium volumes.
$exar = [ordered]@{
    Revenue = @([decimal]271.467, [decimal]197.685, [decimal]34.521, [decimal]526.797, [decimal]179.942)
    OperatingIncome = @([decimal]1.532, [decimal]-2.055, [decimal]-0.369, ([decimal]325.081-40.356-3.756+2.757), ([decimal]5.913-13.994-5.596+0.116))
    NetIncome = @([decimal]-38.761, [decimal]-32.835, [decimal]129.543, [decimal]113.061, [decimal]-69.951)
    Depreciation = @([decimal]54.252, [decimal]20.196, [decimal]1.776, [decimal]47.7, [decimal]38.9)
    CashPpeNetAdditions = @([decimal]10.158, [decimal]-24.510, [decimal]163.793, [decimal]6.5, [decimal]9.6)
    CapitalizedInterestPaid = @([decimal]14.994, [decimal]0, [decimal]23.639, [decimal]36.1, [decimal]0)
    OperatingCashFlow = @([decimal]10.771, [decimal]-79.798, [decimal]-121.981, [decimal]272.552, [decimal]-33.688)
    FinanceCosts = @([decimal]133.320, [decimal]35.154, [decimal]0, [decimal]77.324, [decimal]109.513)
}
$parent = [ordered]@{
    OperatingIncome = @(-([decimal]6.689+15.712+15.055), -([decimal]10.078+14.654+7.229), -([decimal]21.214+21.401+8.399), -([decimal]0.661+14.732+13.183), -([decimal]1.924+11.391+11.792))
    OperatingSubtotalWithEquity = @([decimal]-77.478, [decimal]-60.369, [decimal]-36.346, [decimal]22.500, [decimal]-78.529)
    NetIncome = @([decimal]-76.880, [decimal]-15.240, [decimal]1288.369, [decimal]21.723, [decimal]-75.744)
    Depreciation = @([decimal]0.489, [decimal]0.758, [decimal]1.067, [decimal]0.260, [decimal]0.262)
    CashPpe = @([decimal]0, [decimal]0.971, [decimal]5.291, [decimal]0, [decimal]0)
    WorkingCapital = @(([decimal]2.938-1.668),([decimal]16.458-20.342-4.351),([decimal]1.018-3.009+4.353),([decimal]34.751-33.919),(-[decimal]0.498+5.478))
    ShareCompensation = @([decimal]15.055, [decimal]7.229, [decimal]8.399, [decimal]13.183, [decimal]11.792)
}

[decimal]$exarWc2025 = [decimal]9.779 + 27.680 + 1.519 + 5.290
[decimal]$exarWc2024 = [decimal]40.459 + 18.850 + 38.779 - 15.033 + 9.879
[decimal]$exarWc2023 = [decimal]125.858 - 1.929 - 7.064 - 9.879
[decimal]$oldNote = 258.750
[decimal]$oldNoteRetired = 200
[decimal]$newNote = 180
[decimal]$newConversion = 12.5
[decimal]$reportedDilutedShares = 173.1
[decimal]$cashSeptember = 312.332
[decimal]$repurchaseCash = [decimal]198.400 + 0.943
[decimal]$laterExarPayment = 13.692
[decimal]$stageOneCapital = 979
[decimal]$originalStageOneCapital = 565
[decimal]$lceConversion = 5.323
[decimal]$peak2022ProductionKt = 146
[decimal]$trough2024ProductionKt = 222
[decimal]$trough2025ProductionKt = 290
[decimal]$peak2022Price = 63700
[decimal]$trough2024Price = 11800
[decimal]$trough2025Price = 9000
[decimal]$peak2018Price = 17000
[decimal]$trough2020Price = 8000
[decimal]$peak2018ProductionKt = 95
[decimal]$trough2020ProductionKt = 82

function Show-History {
    param($Data)
    foreach ($line in $Data.GetEnumerator()) {
        $figures = $line.Value
        '{0,-28} LTM {1,9:N3}  FY25 {2,9:N3}  FY24 {3,9:N3}  FY23 {4,9:N3}' -f $line.Key, ($figures[0] + $figures[3] - $figures[4]), $figures[0], $figures[1], $figures[2]
    }
}

[decimal]$testDiscount = 1.10
$testDiscount *= [decimal]1.10
if ($testDiscount -ne [decimal]1.21) { throw 'Unexpected decimal multiplication result.' }
Show-History $parent
Show-History $exar
'Exar annual WC investment FY25/FY24/FY23 M: {0:N3} / {1:N3} / {2:N3}' -f $exarWc2025, $exarWc2024, $exarWc2023
[decimal]$ltmExarEbit = $exar.OperatingIncome[0] + $exar.OperatingIncome[3] - $exar.OperatingIncome[4]
[decimal]$ltmExarFinance = $exar.FinanceCosts[0] + $exar.FinanceCosts[3] - $exar.FinanceCosts[4]
'Exar FY25/LTM EBIT to accrued finance costs: {0:N3}x / {1:N3}x' -f ($exar.OperatingIncome[0] / $exar.FinanceCosts[0]), ($ltmExarEbit / $ltmExarFinance)
'Stage 1 cost overrun {0:P1}; FY25/LTM EBIT divided by build capital {1:P2} / {2:P2}' -f ($stageOneCapital / $originalStageOneCapital - 1), ($exar.OperatingIncome[0] / $stageOneCapital), ($ltmExarEbit / $stageOneCapital)
'USD cash bridge after known events {0:N3}; after old principal at par {1:N3}; principal remaining now {2:N3}; new if-converted shares M {3:N1}' -f ($cashSeptember - $repurchaseCash + $laterExarPayment), ($cashSeptember - $repurchaseCash + $laterExarPayment - ($oldNote - $oldNoteRetired)), ($oldNote - $oldNoteRetired + $newNote), ($reportedDilutedShares + $newNote / $newConversion)
'Exar sales-weighted FY23-25 operating margin {0:P2}; FY25 margin {1:P2}; LTM margin {2:P2}' -f (($exar.OperatingIncome[0]+$exar.OperatingIncome[1]+$exar.OperatingIncome[2])/($exar.Revenue[0]+$exar.Revenue[1]+$exar.Revenue[2])), ($exar.OperatingIncome[0]/$exar.Revenue[0]), ($ltmExarEbit/($exar.Revenue[0]+$exar.Revenue[3]-$exar.Revenue[4]))
[decimal]$peak2018Value = $peak2018ProductionKt * $lceConversion * $peak2018Price / 1000000
[decimal]$trough2020Value = $trough2020ProductionKt * $lceConversion * $trough2020Price / 1000000
[decimal]$peak2022Value = $peak2022ProductionKt * $lceConversion * $peak2022Price / 1000000
[decimal]$trough2024Value = $trough2024ProductionKt * $lceConversion * $trough2024Price / 1000000
[decimal]$trough2025Value = $trough2025ProductionKt * $lceConversion * $trough2025Price / 1000000
'Mine output at carbonate benchmark B. 2018 {0:N2}, 2020 {1:N2} ({2:P1}); 2022 {3:N2}, 2024 {4:N2} ({5:P1}), 2025 {6:N2} ({7:P1} vs peak)' -f $peak2018Value,$trough2020Value,($trough2020Value/$peak2018Value-1),$peak2022Value,$trough2024Value,($trough2024Value/$peak2022Value-1),$trough2025Value,($trough2025Value/$peak2022Value-1)

# Physical investment hurdle illustration, not the equity discount rate.
[decimal]$projectHurdle = 0.12
[decimal]$productiveYears = 25
[decimal]$discountFactor = 1
[decimal]$annuity = 0
for ($year = 1; $year -le $productiveYears; $year++) {
    $discountFactor *= 1 + $projectHurdle
    $annuity += 1 / $discountFactor
}
[decimal]$exarCapitalPerTonne = 1000000000 / [decimal]45000
[decimal]$rinconCapitalPerTonne = 2500000000 / [decimal]57000
[decimal]$cashTax = 0.25
[decimal]$deductions = 0.04
[decimal]$exarOpexAndSustain = 6500
[decimal]$rinconOpexAndSustain = 7200
'Illustrative project incentives before ramp/contingencies USD/t. Brownfield {0:N0}; Rincon-type {1:N0}' -f (($exarOpexAndSustain + $exarCapitalPerTonne / $annuity / (1-$cashTax))/(1-$deductions)), (($rinconOpexAndSustain + $rinconCapitalPerTonne / $annuity / (1-$cashTax))/(1-$deductions))
