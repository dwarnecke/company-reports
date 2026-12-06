$ErrorActionPreference = 'Stop'

# USD millions unless stated. Inputs are from the Q3 2026 10-Q and 2024/2025 10-Ks.
$Q3Revenue = [decimal]'309.007'
$Q3OperatingIncome = [decimal]'24.196'
$Q3Acquisition = [decimal]'0.257'
$Q3Earnout = [decimal]'0.365'
$Q3Impairment = [decimal]'1.556'
$Q3LegalSettlement = [decimal]'5.000'
$Q3DA = [decimal]'4.280'
$Q3Capex = [decimal]'14.104'
$Q3Pretax = [decimal]'35.567'
$Q3Tax = [decimal]'8.402'
$TTMRevenue = [decimal]'1182.296'

$NormalizedQ3OperatingIncome = $Q3OperatingIncome + $Q3Acquisition + $Q3Earnout + $Q3Impairment + $Q3LegalSettlement
$NormalizedQ3OperatingMargin = $NormalizedQ3OperatingIncome / $Q3Revenue
$AnnualRevenue = $Q3Revenue * [decimal]'4'
$AnnualDA = $Q3DA * [decimal]'4'
$AnnualCapex = $Q3Capex * [decimal]'4'
$Q3TaxRate = $Q3Tax / $Q3Pretax

# Operating invested capital includes the research-stage $250m operating cash reserve,
# operating working capital, net PP&E/intangibles and goodwill; financial assets above
# the operating reserve and debt are excluded.
$FY2023NWC = [decimal]'88.975' + [decimal]'53.931' + [decimal]'7.282' - [decimal]'249.192' - [decimal]'2.447' - [decimal]'24.931'
$FY2024NWC = [decimal]'128.923' + [decimal]'80.162' + [decimal]'14.831' - [decimal]'372.884' - [decimal]'6.381' - [decimal]'36.375'
$FY2025NWC = [decimal]'162.827' + [decimal]'102.663' + [decimal]'16.582' - [decimal]'496.205' - [decimal]'7.998' - [decimal]'45.688'
$Sep2026NWC = [decimal]'142.056' + [decimal]'106.188' + [decimal]'29.582' - [decimal]'513.567' - [decimal]'13.740' - [decimal]'70.536'
$OperatingCash = [decimal]'250'
$FY2023IC = $OperatingCash + $FY2023NWC + [decimal]'15.995' + [decimal]'11.792' + [decimal]'4.050' + [decimal]'0.766'
$FY2024IC = $OperatingCash + $FY2024NWC + [decimal]'19.899' + [decimal]'18.943' + [decimal]'10.538' + [decimal]'0.675'
$FY2025IC = $OperatingCash + $FY2025NWC + [decimal]'28.309' + [decimal]'36.297' + [decimal]'35.335' + [decimal]'227.339'
$Sep2026IC = $OperatingCash + $Sep2026NWC + [decimal]'26.216' + [decimal]'53.020' + [decimal]'40.341' + [decimal]'203.605'
$TaxRate = [decimal]'0.24'
$FY2024NOPAT = [decimal]'62.595' * ([decimal]'1' - $TaxRate)
$FY2025NOPAT = [decimal]'135.570' * ([decimal]'1' - $TaxRate)
$TTMOperatingIncome = [decimal]'135.570' + [decimal]'102.668' - [decimal]'92.116'
$TTMNOPAT = $TTMOperatingIncome * ([decimal]'1' - $TaxRate)
$FY2024ROIC = $FY2024NOPAT / (($FY2023IC + $FY2024IC) / [decimal]'2')
$FY2025ROIC = $FY2025NOPAT / (($FY2024IC + $FY2025IC) / [decimal]'2')
$TTMROIC = $TTMNOPAT / (($FY2025IC + $Sep2026IC) / [decimal]'2')

# Period-one comparisons from the model.
$P1 = @(
    [pscustomobject]@{ID='O1'; Revenue=[decimal]'1406.465'; OpMargin=[decimal]'0.140'; CapexRatio=[decimal]'0.0360'; DARatio=[decimal]'0.0145'; TaxRate=$TaxRate},
    [pscustomobject]@{ID='O2'; Revenue=[decimal]'1370.081'; OpMargin=[decimal]'0.130'; CapexRatio=[decimal]'0.0330'; DARatio=[decimal]'0.0145'; TaxRate=$TaxRate},
    [pscustomobject]@{ID='O3'; Revenue=[decimal]'1306.014'; OpMargin=[decimal]'0.105'; CapexRatio=[decimal]'0.0300'; DARatio=[decimal]'0.0145'; TaxRate=$TaxRate},
    [pscustomobject]@{ID='O4'; Revenue=[decimal]'1245.562'; OpMargin=[decimal]'0.050'; CapexRatio=[decimal]'0.0260'; DARatio=[decimal]'0.0145'; TaxRate=$TaxRate}
)

$Known = [decimal]'100' + [decimal]'50' - [decimal]'25'
if ($Known -ne [decimal]'125') { throw 'Decimal arithmetic check failed.' }

Write-Output "KNOWN_DECIMAL_TEST=$Known"
Write-Output ("Q3_NORMALIZED_OP_INCOME={0:N3} Q3_NORMALIZED_OP_MARGIN={1:P4}" -f $NormalizedQ3OperatingIncome,$NormalizedQ3OperatingMargin)
Write-Output ("Q3_ANNUAL_REVENUE={0:N3} Q3_ANNUAL_DA={1:N3} Q3_ANNUAL_CAPEX={2:N3} Q3_TAX_RATE={3:P4}" -f $AnnualRevenue,$AnnualDA,$AnnualCapex,$Q3TaxRate)
Write-Output ("Q4_REMAINING_REVENUE_GUIDE={0:N3}" -f ([decimal]'322' * [decimal]'47' / [decimal]'92'))
Write-Output ("EXCESS_ASSETS_PER_SHARE={0:N4}" -f ([decimal]'1232.597' / [decimal]'50.8'))
Write-Output 'HISTORICAL OPERATING CAPITAL AND ROIC'
[pscustomobject]@{Period='FY2023'; NWC=$FY2023NWC; InvestedCapital=$FY2023IC; NOPAT=$null; ROIC=$null},
[pscustomobject]@{Period='FY2024'; NWC=$FY2024NWC; InvestedCapital=$FY2024IC; NOPAT=$FY2024NOPAT; ROIC=$FY2024ROIC},
[pscustomobject]@{Period='FY2025'; NWC=$FY2025NWC; InvestedCapital=$FY2025IC; NOPAT=$FY2025NOPAT; ROIC=$FY2025ROIC},
[pscustomobject]@{Period='TTM Sep-26'; NWC=$Sep2026NWC; InvestedCapital=$Sep2026IC; NOPAT=$TTMNOPAT; ROIC=$TTMROIC} |
    Format-Table Period,@{n='NWC';e={"{0:N3}" -f $_.NWC}},@{n='IC';e={"{0:N3}" -f $_.InvestedCapital}},@{n='NOPAT';e={if ($null -eq $_.NOPAT) {'-'} else {"{0:N3}" -f $_.NOPAT}}},@{n='ROIC%';e={if ($null -eq $_.ROIC) {'-'} else {"{0:N2}" -f ($_.ROIC*100)}}} -AutoSize | Out-String | Write-Output
Write-Output 'PERIOD ONE COMPARISON'
$P1 | Select-Object ID,
    @{n='Revenue';e={"{0:N3}" -f $_.Revenue}},
    @{n='VsQ3Annual%';e={"{0:N2}" -f (($_.Revenue/$AnnualRevenue-[decimal]'1')*100)}},
    @{n='OpMargin%';e={"{0:N2}" -f ($_.OpMargin*100)}},
    @{n='VsNormQ3%';e={"{0:N2}" -f (($_.OpMargin/$NormalizedQ3OperatingMargin-[decimal]'1')*100)}},
    @{n='CapexRatio%';e={"{0:N2}" -f ($_.CapexRatio*100)}},
    @{n='VsQ3CapexRatio%';e={"{0:N2}" -f (($_.CapexRatio/($Q3Capex/$Q3Revenue)-[decimal]'1')*100)}},
    @{n='DARatio%';e={"{0:N2}" -f ($_.DARatio*100)}},
    @{n='TaxRate%';e={"{0:N2}" -f ($_.TaxRate*100)}} | Format-Table -AutoSize | Out-String -Width 180 | Write-Output
